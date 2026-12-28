#!/usr/bin/env bash
#
# Regenerate llms-full.txt from the canonical skill file so the two never drift.
# Usage: bash scripts/sync-llms-full.sh
#
# llms-full.txt is the self-contained skill text that any chat AI can read from a
# single link. Its source of truth is skills/f0undr-unslop-images/SKILL.md. This
# script strips the YAML frontmatter and wraps the body with a short header,
# the skill description, and example prompts.
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
SKILL="$ROOT/skills/f0undr-unslop-images/SKILL.md"
OUT="$ROOT/llms-full.txt"

if [[ ! -f "$SKILL" ]]; then
  echo "Skill file not found: $SKILL" >&2
  exit 1
fi

# Strip the leading YAML frontmatter: drop everything up to and including the
# second '---' delimiter, then emit the remaining body.
body=$(awk 'BEGIN{f=0} /^---[[:space:]]*$/{ if (f==0){f=1; next} else {f=2; next} } f==2{print}' "$SKILL")

cat > "$OUT" <<'HEADER'
# f0undr-unslop-images — full skill instructions

This is the complete, self-contained text of the f0undr-unslop-images skill. It is a portable [Agent Skill](https://agentskills.io/) for planning and refining polished images and GIFs. It gives an AI agent a repeatable art-direction workflow while keeping the user's brief, assets, and chosen tools in control.

The skill provides instructions. The image generation and editing tools available depend on the AI product and model; the skill does not claim that generated work was made without AI.

---

## Skill description

Create polished, original images and GIFs with clear art direction. Use when the user requests a visual asset, image concept, or help improving an image that feels generic or AI-made.

"Unslop" means avoiding generic, overdecorated, or visibly broken results; it does not mean forcing every image into one house style.

---

HEADER

printf '%s\n' "$body" >> "$OUT"

cat >> "$OUT" <<'FOOTER'

---

## Example prompts to try

**Image**

> Make a YouTube thumbnail for my cooking channel. Warm editorial photography, 1280×720, headline "One Pan Dinner". Keep the text inside the safe area.

**GIF**

> Make a short looping GIF concept for a weather app: a small cloud moves across a calm blue sky and releases three raindrops. Keep the motion smooth and the loop seamless.

**Refinement**

> Review this image for awkward details, weak hierarchy, and text readability. Keep the parts that already work, then suggest or make the smallest useful corrections.

License: MIT. Source repo: https://github.com/f0undr/f0undr-unslop-images
FOOTER

echo "Wrote $OUT"
