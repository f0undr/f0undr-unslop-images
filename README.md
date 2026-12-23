# f0undr-unslop-images

A portable [Agent Skill](https://agentskills.io/) for planning and refining polished images and GIFs. It gives an AI agent a repeatable art direction workflow while keeping the user's brief, assets, and chosen tools in control.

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

## Install by giving your AI the GitHub URL

If your coding agent can access GitHub and run commands, send it this request:

> Install https://github.com/f0undr/f0undr-unslop-images as the f0undr-unslop-images skill for this agent at user scope. Use the agent's native skill installer or the Vercel Skills CLI. Confirm the install by locating the installed SKILL.md, then tell me the exact phrase or command to invoke it. If this agent cannot install from a GitHub URL, say what it supports instead of claiming success.

The agent may need permission to run the installer. This URL prompt cannot add a skill to a product that has no importer or installer.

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

> Create a 16:9 thumbnail for a small-batch coffee roaster. Use a close editorial product photo, soft window light, natural shadows, deep brown and cream colors, and leave clear space on the left for the exact headline “GOOD COFFEE, SLOW MORNING”. Keep the headline readable at phone size.

**GIF**

> Make a short looping GIF concept for a weather app: a small cloud moves across a calm blue sky and releases three raindrops. Keep the motion smooth, the loop seamless, and the shapes simple enough to read at 320 pixels wide.

**Refinement**

> Review this image for awkward details, weak hierarchy, and text readability. Keep the parts that already work, then suggest or make the smallest useful corrections.

## ChatGPT and other consumer AI apps

Where ChatGPT Skills are available, follow the current [ChatGPT Skills guide](https://help.openai.com/en/articles/20001066-skills-in-chatgpt) to import a skill. Availability depends on the account and workspace. Other consumer apps may have their own import method. The public GitHub URL does not install the skill into an app that has no importer.

## Files

- [Skill instructions](skills/f0undr-unslop-images/SKILL.md)
- [MIT license](LICENSE)

## License

MIT. See [LICENSE](LICENSE).
