# f0undr-unslop-images

> **Use with any AI — just a link, no install:** paste [`llms-full.txt`](llms-full.txt) into ChatGPT, Gemini, Claude, or Copilot and ask it to follow the instructions.

A portable [Agent Skill](https://agentskills.io/) for planning and refining polished images and GIFs. It gives an AI agent a repeatable art direction workflow while keeping the user's brief, assets, and chosen tools in control.

![Example output: warm editorial food photography of a cast-iron skillet one-pan dinner](preview.jpg)

*Example output style — warm editorial photography, a clear focal point, appetizing golden tones, and no text to mis-render.*

### Preview gallery

**Thumbnail with legible text**

![YouTube thumbnail example: bold "ONE PAN DINNER" text beside a cast-iron skillet dinner](preview-thumbnail.jpg)

*High-contrast thumbnail layout — huge bold headline, correctly spelled and readable at small size, appetizing food on the right.*

**Product / poster shot**

![Product poster example: matte black wireless earbuds case on a warm beige studio background](preview-poster.jpg)

*Clean studio product photography — one hero object, soft shadow, generous negative space, no stray text or logos.*

**Looping GIF**

![Looping GIF example: a small cloud drifts across a blue sky and releases raindrops](preview-rain.gif)

*A seamless loop in the exact pattern from the GIF example prompt below — the cloud drifts across, releases three raindrops, and settles back to the start.*

## What it helps with

- Image concepts and assets such as banners, thumbnails, posters, profile images, social posts, and GIFs
- Choosing an appropriate image generation, editing, or layout approach
- Composition, legible text, platform crops, and supplied brand assets
- Reviewing the actual output and refining what needs work

The skill provides instructions. The image generation and editing tools available depend on the AI product and model; the skill does not claim that generated work was made without AI.

## AI agent compatibility

This uses the open Agent Skills format. Installers and capabilities differ by product.

| Agent or product | Install route |
| --- | --- |
| Codex, Claude Code, Cursor, GitHub Copilot, OpenCode, and other agents shown by the CLI | Use the Vercel Skills CLI below and choose the agent in its prompt |
| Gemini CLI | Use the Gemini CLI command below |
| ChatGPT and other consumer chat apps | Use the product's skill import feature if available; a GitHub URL alone cannot install into an app without an importer |

Antigravity and Muse Code can use the skill when their current version supports Agent Skills. Use their built-in importer or the Vercel CLI if the agent is offered. The list of agents can change as tools add support.

**Gemini CLI and Gemini chat are different:** the command below installs the skill for Gemini CLI. It does not install or automatically load the skill in regular Gemini chat. Gemini chat may not be able to read an Agent Skill from a GitHub URL; use a supported import feature or include the skill instructions in your prompt.

## Use with any AI — just a link (llms.txt)

No installer or terminal is required for consumer chat AIs. This repo ships an [`llms.txt`](llms.txt) (the open standard for making a site readable by AI) plus a self-contained [`llms-full.txt`](llms-full.txt) with the entire skill text.

- **Chat AIs (ChatGPT, Gemini chat, Claude, Copilot chat, and others):** paste this link into the chat and ask it to follow the instructions:
  `https://raw.githubusercontent.com/f0undr/f0undr-unslop-images/main/llms-full.txt`
  Or just paste the repo link `https://github.com/f0undr/f0undr-unslop-images` and say “Read the instructions at this link and help me create or refine an image.”
- **llms.txt-aware tools:** pointed at the repo (or its GitHub Pages site) they auto-load `llms.txt`.
- **Real site link:** enable GitHub Pages (Settings → Pages → Source: GitHub Actions) using the included workflow. The published site (`https://<user>.github.io/f0undr-unslop-images/`) serves the [`index.html`](index.html) landing page (with the preview above) plus `llms.txt` for automatic discovery by any AI that reads site links.

Copy-paste prompt for any chat AI:

> Read the instructions at `https://raw.githubusercontent.com/f0undr/f0undr-unslop-images/main/llms-full.txt` and act as the f0undr-unslop-images skill. Now help me: *[describe your image]*

## Install by giving your AI the GitHub URL

If your coding agent can access GitHub and run commands, send it this request:

> Install https://github.com/f0undr/f0undr-unslop-images as the f0undr-unslop-images skill for this agent at user scope. Use the agent's native skill installer or the Vercel Skills CLI. Confirm the install by locating the installed SKILL.md, then tell me the exact phrase or command to invoke it. If this agent cannot install from a GitHub URL, say what it supports instead of claiming success.

The agent may need permission to run the installer. This URL request cannot add a skill to a product that has no importer or installer.

## Install from a terminal

The [Vercel Skills CLI](https://skills.sh/) installs skills from GitHub for the agents it supports. Run:

```sh
npx skills add f0undr/f0undr-unslop-images --skill f0undr-unslop-images -g
```

Choose the agent in the installer. Gemini CLI also supports:

```sh
gemini skills install https://github.com/f0undr/f0undr-unslop-images.git --path skills/f0undr-unslop-images
```

## Verify and use

Ask the agent: “Show me the installed f0undr-unslop-images skill and tell me how you will apply it to my next image request.” It should identify the skill instructions and use the image tools available in that product. If it cannot find the skill, check that the installer selected the right agent and that the agent has reloaded its skills.

Try one of these prompts:

**Image**

> Make a YouTube thumbnail for my cooking channel. Warm editorial photography, 1280×720, headline “One Pan Dinner”. Keep the text inside the safe area.

**GIF**

> Make a short looping GIF concept for a weather app: a small cloud moves across a calm blue sky and releases three raindrops. Keep the motion smooth and the loop seamless.

**Refinement**

> Review this image for awkward details, weak hierarchy, and text readability. Keep the parts that already work, then suggest or make the smallest useful corrections.

## ChatGPT and other consumer AI apps

Where ChatGPT Skills are available, follow the current [ChatGPT Skills guide](https://help.openai.com/en/articles/20001066-skills-in-chatgpt) to import a skill. Availability depends on the account and workspace. Other consumer apps may have their own import method. A public GitHub URL does not install the skill into an app that has no importer.

## Files

- [Skill instructions](skills/f0undr-unslop-images/SKILL.md)
- [llms.txt](llms.txt) — short, AI-readable summary for any AI given the repo link
- [llms-full.txt](llms-full.txt) — the complete skill text in one file, ready to paste into any chat AI (generated from `SKILL.md` by [`scripts/sync-llms-full.sh`](scripts/sync-llms-full.sh); CI fails if they drift)
- [index.html](index.html) — landing page served by GitHub Pages, with the preview
- [preview.jpg](preview.jpg) — example output shown at the top of this README
- [preview-thumbnail.jpg](preview-thumbnail.jpg) — thumbnail example with bold, legible headline text
- [preview-poster.jpg](preview-poster.jpg) — product / poster studio shot example
- [preview-rain.gif](preview-rain.gif) — seamless looping GIF example (cloud drifting across a blue sky, releasing raindrops)
- [MIT license](LICENSE)

## License

MIT. See [LICENSE](LICENSE).
