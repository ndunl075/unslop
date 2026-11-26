# unslop

unslop is a Claude Code skill that takes an app or site that looks AI-generated and redesigns it so it looks like a person with taste made it.

Generated UIs drift toward the same average: purple gradients, a gradient headline over a centered hero, a row of emoji feature cards, glass badges and copy like "Unlock seamless productivity." None of these is wrong on its own. Together they say that nobody decided anything. unslop removes those defaults and replaces them with decisions that come from your product.

## Install

As a Claude Code plugin:

```bash
claude plugin marketplace add ndunl075/unslop
claude plugin install unslop@ndunl075
```

With the skills CLI:

```bash
npx skills add ndunl075/unslop --skill unslop
```

Or copy it by hand into your personal skills folder:

```bash
git clone https://github.com/ndunl075/unslop
mkdir -p ~/.claude/skills && cp -r unslop/skills/unslop ~/.claude/skills/
```

Start a new Claude Code session after installing so it picks the skill up.

## Use

Type `/unslop` followed by what you want changed, or ask in your own words and Claude will reach for the skill.

```
/unslop this landing page
/unslop the dashboard in src/app/dashboard
```

It never jumps straight to editing. It scans the code for known tells, looks at the running app, and gives you a short report of the worst offenders with file and line. Then it writes a product brief, inventories real objects from your product's world and checks what competitors look like. From that it proposes a few written directions, each with its own type, color and one signature element, and you pick one. Only then does it build a token system and fix the screen in a fixed order: copy first, then layout, decoration, tokens, details, the product shot, the brand world and finally motion.

Before calling the work done, it runs a few tests on the result. The swap test asks whether a competitor's logo would look out of place on the page. The costume test checks that it hasn't just traded one trendy look for another, such as cream and serif or neo-brutalism. The trace test asks it to name where each color, font and spacing value came from.

## What's inside

`skills/unslop/SKILL.md` holds the workflow. The `references` folder holds the detail it draws on: a catalog of slop tells, a method for finding a direction, the numbers for type, color, spacing and contrast, a teardown of sites that set the bar, and notes on showing the product itself instead of an abstract hero. The `scripts` folder has a grep-based scanner you can run on any codebase and a small script that pulls design tokens from a live page.

You can run the scanner on its own:

```bash
bash skills/unslop/scripts/scan.sh path/to/your/app
```

## License

MIT
