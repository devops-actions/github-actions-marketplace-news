#!/bin/bash

# Pre-build fixer for Hugo markdown content.
# Repairs two kinds of imported content that would make the Hugo build fail.
#
# 1. Shortcode-like syntax with an invalid name.
# Hugo shortcode names must start with [a-zA-Z0-9_-]. Content imported from
# external sources sometimes includes patterns like {{< … >}} (documentation
# examples) where the "name" is a non-ASCII character. Hugo attempts to parse
# these and fails with "unrecognized character in shortcode action".
#
# Fix: wrap with Hugo comment markers ({{</* ... */>}}) so Hugo skips parsing
# while still rendering the literal text in the output.
#
# 2. Unquoted front matter titles that are not valid as a plain YAML string.
# For example "title: [Test] Container image scan" starts a YAML list.
#
# Fix: put the title in double quotes. Titles that are fine are left alone.
#
# Usage: ./scripts/fix-hugo-content.sh [content-dir]
# Exit:  0 = no changes needed, 2 = one or more files were fixed

CONTENT_DIR="${1:-content}"
fixed_files=0
total_files=0

echo "🔍 Scanning Hugo content for fixable issues..."

while IFS= read -r -d '' file; do
    total_files=$((total_files + 1))

    cp "$file" "$file.bak"

    # Escape {{< ... >}} and {{% ... %}} patterns whose "shortcode name" is invalid.
    # A valid Hugo shortcode name starts with [a-zA-Z0-9_-].  If the first
    # non-space character after {{< is not in that set, Hugo will reject it.
    # We escape such patterns with comment markers so Hugo skips them.
    #
    # Lookahead (?!\/\*) prevents double-escaping already-fixed content.
    perl -0777 -i -pe '
        # {{< INVALID ... >}} → {{</* INVALID ... */>}}
        s/\{\{<(?!\/\*)(\s*[^\sa-zA-Z0-9_\-](?:(?!>\}\}).)*?)>\}\}/{{<\/* $1 *\/>}}/g;
        # {{% INVALID ... %}} → {{%/* INVALID ... */%}}
        s/\{\{%(?!\/\*)(\s*[^\sa-zA-Z0-9_\-](?:(?!%\}\}).)*?)%\}\}/{{%\/* $1 *\/%}}/g;

        # title: [Test] Name → title: "[Test] Name" (only inside the front matter)
        if (/\A(?:\xEF\xBB\xBF)?---[ \t]*\r?\n(?:(?!---[ \t]*\r?$).*\n)*?title:[ \t]+\K(\S(?:[^\r\n]*[^\s])?)(?=[ \t]*\r?\n(?![ \t]+\S))/m) {
            my ($start, $length, $title) = ($-[0], length($1), $1);
            my $quoted = $title =~ /^(?:"(?:[^"\\]|\\.)*"|\x27(?:[^\x27]|\x27\x27)*\x27)(?:\s+#.*)?$/;
            my $unsafe = $title =~ /^[\[\]{},&*!|>%@`#"\x27]/   # YAML indicator at the start
                || $title =~ /^[-?:](?:\s|$)/                   # list item or mapping
                || $title =~ /:(?:\s|$)/                        # nested mapping
                || $title =~ /\s#/;                             # rest is read as a comment
            if ($unsafe && !$quoted) {
                (my $escaped = $title) =~ s/(["\\])/\\$1/g;
                substr($_, $start, $length) = "\"$escaped\"";
            }
        }
    ' "$file"

    if ! diff -q "$file.bak" "$file" > /dev/null 2>&1; then
        changes=$(diff "$file.bak" "$file" | grep -c "^[<>]" || true)
        echo "  ✅ Fixed $changes pattern(s) in: $file"
        fixed_files=$((fixed_files + 1))
    fi
    rm -f "$file.bak"
done < <(find "$CONTENT_DIR" -name "*.md" -print0)

echo ""
if [ "$fixed_files" -eq 0 ]; then
    echo "✅ Scanned $total_files files — no issues found"
    exit 0
else
    echo "✅ Scanned $total_files files — fixed $fixed_files file(s)"
    exit 2
fi
