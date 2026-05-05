#!/bin/bash
# build-prompt.sh
# Concatenates config files with the base template to generate your system prompt

set -e

CONFIG_DIR="${CONFIG_DIR:-config}"
TEMPLATE="${TEMPLATE:-templates/system-prompt-base.md}"
OUTPUT="${OUTPUT:-your-system-prompt.md}"

if [ ! -d "$CONFIG_DIR" ]; then
  echo "❌ Config directory not found: $CONFIG_DIR"
  echo "   Run: cp -r examples/saas-feedback-tool/config/* config/"
  exit 1
fi

if [ ! -f "$TEMPLATE" ]; then
  echo "❌ Template not found: $TEMPLATE"
  exit 1
fi

# Verify all 5 config files exist
for f in 01-company.md 02-icp.md 03-verticals.md 04-competitors.md 05-priorities.md; do
  if [ ! -f "$CONFIG_DIR/$f" ]; then
    echo "❌ Missing config file: $CONFIG_DIR/$f"
    exit 1
  fi
done

echo "📝 Building system prompt from $CONFIG_DIR..."

# Substitute INCLUDE comments with actual file contents (portable, no gawk needed)
TEMP_OUTPUT=$(mktemp)
while IFS= read -r line; do
  if [[ "$line" =~ \<!--\ INCLUDE:\ ([^\ ]+)\ --\> ]]; then
    include_file="$CONFIG_DIR/${BASH_REMATCH[1]}"
    if [ -f "$include_file" ]; then
      cat "$include_file" >> "$TEMP_OUTPUT"
      echo "" >> "$TEMP_OUTPUT"
    else
      echo "⚠️  Include file not found: $include_file" >&2
    fi
  else
    echo "$line" >> "$TEMP_OUTPUT"
  fi
done < "$TEMPLATE"

mv "$TEMP_OUTPUT" "$OUTPUT"

echo "✅ Wrote $OUTPUT ($(wc -l < "$OUTPUT") lines)"
echo ""
echo "Next steps:"
echo "  1. Open $OUTPUT and verify your config is correctly embedded"
echo "  2. Copy the entire file content"
echo "  3. Paste into Claude Project at claude.ai/projects → Custom Instructions"
echo "  4. Optionally upload reference docs to Project knowledge"
echo "  5. Test with: 'Find me 5 new events for next quarter'"
