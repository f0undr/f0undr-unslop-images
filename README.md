# f0undr-unslop-images

A portable [Agent Skill](https://agentskills.io/) for creating polished, original-looking images and GIFs with deliberate art direction. It helps avoid generic results while following the user's requested style.

## What it helps with

- Image concepts and assets such as banners, thumbnails, posters, profile images, social posts, and GIFs
- Choosing an appropriate image generation, editing, or layout approach
- Keeping composition, text, platform crops, and supplied brand assets in view
- Reviewing the actual output and refining only what needs work

The skill provides instructions. The image-generation and editing tools available depend on the AI product and model you use; it does not claim that generated work was made without AI.

## Supported AI agents

The skill uses the open Agent Skills format. Documented compatible coding agents include:

- Codex and Claude Code
- Gemini CLI and Google Antigravity
- GitHub Copilot
- Cursor
- OpenCode
- Muse Code

Compatibility means the agent can read the skill format. Installation options and image tools still vary by product. It does not mean every chat app can install a skill from a GitHub URL.

## Install by asking your AI

If your AI agent can access GitHub and run an installer, send it this request:

> Install the f0undr-unslop-images skill from https://github.com/f0undr/f0undr-unslop-images for this agent at user scope. Use the native skill installer or the Vercel Skills CLI, then verify the skill is installed and tell me how to invoke it. If this agent cannot install skills from a GitHub URL, explain the limitation instead of claiming it is installed.

The agent needs GitHub access and permission to run the selected installer. This URL request cannot add a skill to a product that has no skill installer or import feature.

## Install with one command

The [Vercel Skills CLI](https://skills.sh/) can install a skill from this GitHub repository for the coding agents it supports. Run:

```sh
npx skills add f0undr/f0undr-unslop-images --skill f0undr-unslop-images -g
```

Choose the agent or agents offered by the installer. It installs the skill into the selected agent's user-level skill directory.

Gemini CLI also has its own installer:

```sh
gemini skills install https://github.com/f0undr/f0undr-unslop-images.git --path skills/f0undr-unslop-images
```

## ChatGPT and consumer AI apps

ChatGPT Skills availability depends on the account and workspace. Where available, use **Skills → Add → Upload from your computer** and select a skill ZIP. The public GitHub URL alone does not install it. The [ChatGPT Skills guide](https://help.openai.com/en/articles/20001066-skills-in-chatgpt) has current details.

Other consumer chat apps may not expose an Agent Skills installer. Use their supported skill or instruction import feature if available. A public GitHub repo cannot make an app install the skill automatically when that app has no importer.

## Use

Ask for the visual you want and include the purpose, audience, style, platform, dimensions, and exact copy when you know them. The skill asks only when missing details would materially change the result.

Example:

> Make a YouTube thumbnail for my cooking channel. Warm editorial photography, 1280×720, headline “One Pan Dinner”. Keep the text inside the safe area.

## Files

- [Skill instructions](skills/f0undr-unslop-images/SKILL.md)
- [MIT license](LICENSE)

## License

This project is released under the MIT License. See [LICENSE](LICENSE).
