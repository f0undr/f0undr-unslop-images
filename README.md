# f0undr-unslop-images

A portable [Agent Skill](https://agentskills.io/) for creating polished, original-looking images and GIFs with deliberate art direction. It helps avoid generic results while following the user's requested style.

## What it helps with

- Image concepts and assets such as banners, thumbnails, posters, profile images, social posts, and GIFs
- Choosing an appropriate image generation, editing, or layout approach
- Keeping composition, text, platform crops, and supplied brand assets in view
- Reviewing the actual output and refining only what needs work

The skill provides instructions. The image-generation and editing tools available depend on the AI product and model you use; it does not claim that generated work was made without AI.

## AI tool support

The same `SKILL.md` file uses the open Agent Skills format. These tools document support for this format, though setup and available image tools differ by product:

- **Codex** and **Claude Code**
- **Gemini CLI** and **Google Antigravity**
- **GitHub Copilot** (Copilot CLI, cloud agent, code review, and supported IDE surfaces)
- **Cursor** (editor and CLI)
- **OpenCode**
- **Muse Code**
- **ChatGPT Skills**, where the feature is enabled for the account or workspace

This does not mean every product can install directly from this repository URL or that every consumer chat app can load skills automatically. Use the native installation route below when available; otherwise follow the manual setup steps.

## Install

### GitHub CLI: Codex, Claude Code, Copilot, and other supported agents

With GitHub CLI 2.90.0 or later, preview the skill and install it interactively:

```sh
gh skill preview f0undr/f0undr-unslop-images f0undr-unslop-images
gh skill install f0undr/f0undr-unslop-images
```

During installation, choose the target agent and scope. GitHub CLI's `gh skill` feature is currently in public preview; see `gh skill --help` for supported targets and current options.

### Gemini CLI

```sh
gemini skills install https://github.com/f0undr/f0undr-unslop-images.git --path skills/f0undr-unslop-images
```

### Cursor, OpenCode, Antigravity, Muse Code, or another Agent Skills-compatible tool

If your tool does not offer a direct installer for this repository:

1. Download or clone this repository.
2. Copy the `skills/f0undr-unslop-images` folder into a skill directory the tool scans. Common project locations include `.agents/skills/f0undr-unslop-images/`; personal skill paths vary by tool.
3. Start a new session or reload skills using the tool's documented command.

For exact paths and any product-specific restrictions, check the tool's current skill documentation. For Muse's consumer chat app, if there is no native skill importer, paste the `SKILL.md` text into its instructions and ask it to use those instructions; that is manual use, not automatic installation.

### ChatGPT Skills

Where Skills are available, open **Skills → Add → Upload from your computer** and upload a ZIP containing the `f0undr-unslop-images` folder and its `SKILL.md`. The public GitHub URL does not install it automatically. See [OpenAI's ChatGPT Skills guide](https://help.openai.com/en/articles/20001066-skills-in-chatgpt).

## Use

Ask for the visual you want and include the purpose, audience, style, platform, dimensions, and exact copy when you know them. The skill asks only when missing details would materially change the result.

Example:

> Make a YouTube thumbnail for my cooking channel. Warm editorial photography, 1280×720, headline “One Pan Dinner”. Keep the text inside the safe area.

## Files

- [Skill instructions](skills/f0undr-unslop-images/SKILL.md)
- [MIT license](LICENSE)

## License

This project is released under the MIT License. See [LICENSE](LICENSE).
