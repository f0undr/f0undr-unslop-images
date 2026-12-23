# f0undr-unslop-images

A portable [Agent Skill](https://agentskills.io/) for creating polished, original-looking images and GIFs with deliberate art direction. It helps avoid generic results while following the user's requested style.

## What it helps with

- Image concepts and assets such as banners, thumbnails, posters, profile images, social posts, and GIFs
- Choosing an appropriate image generation, editing, or layout approach
- Keeping composition, text, platform crops, and supplied brand assets in view
- Reviewing the actual output and refining only what needs work

The skill guides the workflow; the image and editing tools available depend on the AI product where you install it. It does not claim that generated work was made without AI.

## Install

### Codex

With GitHub CLI and the skill installer available, run:

```sh
gh skill install f0undr/f0undr-unslop-images f0undr-unslop-images --agent codex --scope user
```

See `gh skill install --help` for other agent names and installation options.

### Other agents that support Agent Skills

Install or copy the folder `skills/f0undr-unslop-images` into the agent's skill directory. Check that agent's documentation for the right location and whether it loads skills from a GitHub repository directly.

### ChatGPT

If Skills are available on your account and workspace, open **Skills → Add → Upload from your computer** and upload a ZIP containing the `f0undr-unslop-images` folder and its `SKILL.md`. A public GitHub URL does not automatically install it. See [OpenAI's ChatGPT Skills guide](https://help.openai.com/en/articles/20001066-skills-in-chatgpt).

## Use

Ask for the visual you want and include the purpose, audience, style, platform, dimensions, and exact copy when you know them. The skill asks only when missing details would materially change the result.

Example:

> Make a YouTube thumbnail for my cooking channel. Warm editorial photography, 1280×720, headline “One Pan Dinner”. Keep the text inside the safe area.

## Files

- [Skill instructions](skills/f0undr-unslop-images/SKILL.md)
- [MIT license](LICENSE)

## License

This project is released under the MIT License. See [LICENSE](LICENSE).
