---
name: unslop
description: Audit and redesign web/mobile app UIs that look AI-generated ("AI slop") so they look intentionally designed by a human with taste. Use when the user says an app looks generic, AI-made, templated, "slop", "vibe-coded", like every other v0/Lovable/Bolt app, or asks to unslop, de-slop, give it personality, make it look less AI, or make it look designed. Also use proactively before shipping a UI you generated yourself.
---

# Unslop

AI-generated UIs converge on the same average: indigo→purple gradients, centered hero with gradient headline, three feature cards with emoji or Lucide icons, `rounded-2xl shadow-xl` on everything, glassmorphism, "Unlock the power of…" copy. Each choice is fine alone; together they read as "nobody decided anything." Unslopping means **making decisions** and removing the defaults that stand in for them.

The goal is not "make it fancier." The goal is that every visual choice has a reason that comes from *this* product.

## Workflow

### 1. Scan (find the tells)

Run the scanner from the project root to get a quick tell count:

```bash
bash <this skill's folder>/scripts/scan.sh [path]   # default: current dir
```

It greps for the common code-level tells (gradient text, purple gradients, blur blobs, buzzword copy, emoji headings, etc.) and prints hits by category. It's a starting point, not a verdict: low hit counts don't mean the design is good.

Then **look at the running app** (screenshot it with the browser tools if available). Many tells are only visible in composition: everything centered, every section the same height, no hierarchy. Read [references/tells.md](references/tells.md) for the full catalog and check each section against it.

### 2. Diagnose: write a short slop report

Before changing anything, give the user a short report: the **top 5 tells**, worst first, each with file:line and a one-line "why it reads as AI."

### 3. Find a direction (derive, don't default)

Follow [references/direction.md](references/direction.md). Its 5 steps, all required:

1. **Product brief**: who, job, context of use, 3 adjectives + 1 "not", the proof.
2. **Domain artifact inventory**: 5–8 real objects from the product's world, and the colors, type and marks you can take from them.
3. **Competitor sweep**: differ from the category on at least 2 axes.
4. **Axis positions**: density, temperature, contrast, shape, type voice, ornament, color volume. Commit to the extremes on at least two.
5. **2–3 written directions** with token sketches and one signature element each. **The user picks.**

Never skip to a "tasteful" look. Cream + serif + terracotta, black + Geist + grid lines and neo-brutalism are second-order slop (see the end of [references/tells.md](references/tells.md)). Every choice must trace back to the brief, an artifact or an axis.

### 3a. Set the craft bar with a reference teardown

Not tripping the tells only gets you to "not bad." Read [references/benchmarks.md](references/benchmarks.md) for what good sites actually do (product-as-hero at high fidelity, one display voice at extreme scale, motion that demonstrates the product, a brand world, light/dark section rhythm). If the user has sites they admire, tear them down with `scripts/teardown.js` in the browser tools and write down the transferable *moves*. Borrow moves, never looks.

### 3b. Build the system before touching components

Use [references/systems.md](references/systems.md) for the actual numbers: faces chosen by voice (and the list of fonts AI overuses), a modular scale with the ratio picked by density, OKLCH color ramps with tinted neutrals, a 60/30/10 accent budget, WCAG 2.2 and APCA contrast targets, a 4px spacing scale, a grid, and component and motion rules. Write everything as tokens (CSS variables / Tailwind theme), and check the contrast of every text/background pair.

### 4. Fix in this order (highest impact first)

1. **Copy.** Replace buzzwords with specific, concrete claims and real nouns from the product. "Unlock seamless collaboration" → "Comment on any line. Your team sees it instantly." Write full sentences for anything that explains (fragments only for buttons, labels and table cells). Don't force things into groups of three: count the real items. Replace emoji with icons from one real library. Delete eyebrow labels that restate the heading. Kill fake stats/testimonials, or mark them clearly as placeholders. See "Copy" in [references/systems.md](references/systems.md).
2. **Layout and hierarchy.** Break the centered-stack-of-sections pattern. Left-align most text. Give the one most important thing on each screen clear dominance. Use asymmetric grids, varying section structures, and real content density where users work (tables, lists) instead of cards around everything.
3. **Remove decoration.** Delete blur blobs, glow orbs, gradient borders, sparkle icons, decorative grid backgrounds, floating badges ("✨ New"), and gratuitous hover-scale/fade-in-on-scroll. Keep only decoration that encodes meaning.
4. **Apply tokens.** Swap all ad-hoc colors, radii, shadows, and font sizes for the system from step 3b.
5. **Details that signal care.** Real empty states, real loading states, real error copy, focus styles, `tabular-nums` for numbers, proper text-wrap balance on headings, icons from one set at one stroke weight (and fewer of them), and a real favicon and page title.
6. **Product as hero.** Replace any abstract hero visual with a mock of the actual product, built to [references/showing-the-product.md](references/showing-the-product.md): 3–7 real strings, the rest quiet, the window filling the frame and running off an edge, one satellite, and annotations as small labels with leader lines (never boxes or rings around the hero).
7. **The signature element, grown into a brand world.** Build the element chosen in step 3, then reuse it consistently in 3–4 places (hero, section transitions, empty states, favicon).
8. **Motion that demonstrates.** Add one hero animation showing the core action happening, and consider scroll-driven steps that change the product mock. Use two easing curves, change text by rolling it rather than swapping it, use at most one camera push-in, and hold the payoff (see showing-the-product.md). Cut any motion that doesn't explain something.

### 5. Verify

- Re-run the scanner and compare counts, including the second-order checks (Claude look, overused fonts).
- Screenshot before/after side by side if browser tools are available, and show the user.
- Do the **swap test**: if you could swap this app's logo for a competitor's and nothing would feel wrong, it's still generic. Iterate on the signature element.
- **Costume test**: does the result match any second-order slop look? If so, go back to step 3.
- **Bar test**: put a screenshot next to the reference sites. Is the product shown as well? Is the type as confident? Is there a brand world? If not, keep going.
- **Trace test**: for 5 random choices (a color, a font, a radius, a spacing value, a layout), name the brief line, artifact or axis that produced each.

## Rules

- Don't stack a *new* trendy aesthetic on top just to look different (brutalism, bento grids, neon-on-black, or the cream-serif "tasteful" look). That's slop with a different costume. The direction must come from the product.
- Preserve functionality and accessibility. Contrast ≥ 4.5:1 for body text, and never remove focus states.
- Change tokens and shared components first so fixes propagate. Don't hand-edit 40 call sites.
- Keep diffs reviewable: commit (or at least report) copy, layout, decoration, and tokens as separate steps when the change is large.
- When unsure whether something is slop, ask: "Did someone *decide* this, or is it what the generator does by default?"
