# Building the system: type, color, space, components, motion

Concrete rules and numbers. Sources these draw on are listed at the bottom. Use them as defaults to deviate from *on purpose*, not as a new template.

---

## Typography

### Choosing faces

- **Pick from the direction, not from popularity.** Ask what the type would look like on the domain artifacts from [direction.md](direction.md). A form wants a grotesk with clear numerals, a magazine wants a text serif with optical sizes, a terminal wants a mono.
- **Pairing principle**: contrast on one dimension (serif vs. sans, or geometric vs. grotesk) and harmony on another (similar x-height and proportions). Or skip pairing: one superfamily with several widths or weights (e.g. Archivo with its width axis, IBM Plex, Source Sans/Serif) is the most reliable choice.
- **Maximum two families**, plus a mono only if the product shows code or tabular data.
- **Check the numerals.** For any product showing money, stats or tables: tabular figures, a clear 1/l/I, and a 0 distinct from O.

**Overused by AI (don't use unless the direction specifically demands it):** Inter, Geist, Space Grotesk, DM Sans, Manrope, Plus Jakarta Sans, Outfit, Poppins, Satoshi, Instrument Serif, Fraunces, Playfair Display, Bricolage Grotesque, JetBrains Mono, Space Mono. They're all good fonts, but they're the ones every generator reaches for, so letting one of them carry the *identity* reads as unchosen. Using Inter or Geist as the quiet body/UI face under a distinctive display face is fine; ElevenLabs and Unfair both do it (see [benchmarks.md](benchmarks.md)).

**Free (OFL / Google Fonts) faces with real character, by voice:**

| Voice | Display / headline | Text | Mono |
|---|---|---|---|
| Swiss / utilitarian | Archivo (wdth axis), Schibsted Grotesk, Hanken Grotesk, Familjen Grotesk | Public Sans, IBM Plex Sans, Archivo | IBM Plex Mono |
| Editorial | Newsreader (opsz), Source Serif 4 (opsz), Literata, Young Serif | Newsreader, Literata, Source Serif 4 | — |
| Technical / instrument | Martian Grotesk, Chivo, Red Hat Display | Red Hat Text, Chivo, IBM Plex Sans | Martian Mono, Commit Mono, Red Hat Mono, Spline Sans Mono |
| Friendly / humanist | Recursive (casual axis), Gabarito, Rethink Sans | Atkinson Hyperlegible, Source Sans 3, Fira Sans | Recursive Mono |
| Expressive / branded | Anybody (wdth), Big Shoulders Display, Syne, Unbounded, Darker Grotesque | pair with a neutral text face | — |
| Civic / accessible | Atkinson Hyperlegible, Public Sans | Atkinson Hyperlegible, Public Sans | — |

If the project has budget, commercial foundries (Klim, Commercial Type, Grilli Type, Dinamo, Pangram Pangram, Production Type, OH no Type) are the fastest route to not looking like everyone else. Suggest one when appropriate, but never ship paid fonts without the user's license.

### Scale

- Use a **modular scale** and pick the ratio by density:
  - 1.125–1.2 for dense apps and dashboards
  - 1.25 for general product UI
  - 1.333–1.5 for marketing and editorial
- Base 16px for reading and 14px for dense tools (never under 12px for anything a user must read).
- Round to whole pixels and snap line-heights to a 4px grid.
- 5–7 sizes total. If you need an 8th, the hierarchy is wrong.

### Setting

- **Measure**: 45–75 characters per line, 60–70 ideal (`max-width: 65ch`).
- **Leading**: body 1.4–1.6, subheads 1.2–1.3, display 0.95–1.1. Tighten as size goes up.
- **Tracking**: display −0.01 to −0.03em, body 0, ALL-CAPS labels +0.04 to +0.1em. Never track lowercase body text.
- **Hierarchy with as few levers as possible**: size, weight and color. Change one or two per level, not all three. De-emphasizing secondary text (lighter color) usually beats emphasizing primary text (bigger, bolder).
- **Real typographic features**: `font-variant-numeric: tabular-nums` in tables and figures, `font-optical-sizing: auto`, real quotes and apostrophes (“ ” ’), en dashes for ranges, `text-wrap: balance` on headings and `pretty` on paragraphs, `hyphens: auto` for narrow columns.
- Use 2–3 weights (e.g. 400/500/700), not 5.

---

## Color

### Build ramps in OKLCH, not by eyeballing hex

OKLCH lightness is perceptually even, so steps look even. For each hue:

1. Fix hue (H).
2. Step lightness in even perceptual increments: e.g. L = 0.98, 0.95, 0.90, 0.83, 0.74, 0.64, 0.54, 0.45, 0.36, 0.27, 0.20.
3. Let chroma (C) peak in the middle steps (0.10–0.20 for an accent) and taper toward both ends, or the light and dark steps go garish or out of gamut.
4. **Neutrals**: same idea, with C = 0.004–0.02 at a hue taken from the accent or the direction's temperature. Pure gray (C = 0) looks dead and default.

```css
--n-50:  oklch(0.98 0.005 250);  /* surface */
--n-900: oklch(0.22 0.015 250);  /* text */
--accent: oklch(0.52 0.17 262);  /* one hue, used sparingly */
```

### Where the hue comes from

From the domain artifacts and the competitor sweep in [direction.md](direction.md), never from "what looks modern." Write down the source: "ballpoint-pen blue, because duplicate invoice books are filled in with ballpoint."

### Proportion

- Roughly **60 / 30 / 10**: neutral surfaces, secondary surfaces and text, accent. The accent should cover about 10% of pixels or less. If it's everywhere, it's not an accent.
- **One brand accent.** Semantic colors (danger, warning, success, info) are separate from it, are used only for state, and aren't decoration.
- The primary action is usually the most saturated thing on screen. If something else is louder, fix the hierarchy.

### Contrast (check, don't guess)

- **WCAG 2.2 AA**: 4.5:1 for body text, 3:1 for large text (≥24px, or ≥18.66px bold), 3:1 for UI component boundaries and focus indicators (SC 1.4.11).
- **APCA** (the candidate method for WCAG 3, better for dark mode and thin fonts): Lc 90 preferred for body, Lc 75 minimum for body, Lc 60 for large or secondary text, Lc 45 for large bold headlines and icons, Lc 30 minimum for placeholder or disabled text, Lc 15 for dividers.
- Check every text/background pair you defined. Don't assume.

### Dark mode

- Not an inversion. Surfaces get *lighter* as they elevate (base L≈0.16, raised L≈0.20, overlay L≈0.24) instead of using shadows.
- No pure black (#000) backgrounds and no pure white (#fff) text. Use tinted near-black and L≈0.90–0.94 text.
- Lower the accent's chroma a step or two, or it vibrates against dark surfaces.
- Re-check contrast. APCA matters most here.

---

## Space & layout

- **Base unit 4px.** Spacing scale: 4, 8, 12, 16, 24, 32, 48, 64, 96, 128. Use nothing off-scale.
- **Proximity (Gestalt)**: space inside a group must be clearly smaller than the space between groups. Most "cluttered" UIs fail this, not color.
- **Grid**: for marketing, 12 columns, 1200–1280px max, 24–32px gutters. For apps, a fixed sidebar (240–280px) and fluid content. Keep reading content at 640–720px.
- **Asymmetry on purpose.** A strong left edge (flush-left text, Swiss-style) creates hierarchy for free. Center only singular things.
- **Squint test**: blur the screen. You should see one dominant element, then a clear second level. If everything is the same gray mush, the hierarchy failed.
- **Density follows the job**: tools use 32–40px table rows and 13–14px text, marketing uses big type and big space. Don't give a tool marketing density (the classic AI dashboard of giant cards with one number each).
- **One primary action per view.** Everything else is secondary (outline/ghost) or tertiary (text link).

---

## Components

- **Buttons**: heights 32/36/40/44. Touch targets ≥44×44 (Apple HIG), with an absolute minimum of 24×24 CSS px (WCAG 2.2 SC 2.5.8). Labels are verbs plus objects ("Send invoice"), not "Submit" or "Get started."
- **Inputs**: visible labels above the field, never placeholder-as-label. Helper and error text sits below. Errors say what to do.
- **Focus**: always visible, ≥2px, ≥3:1 against its surroundings. `:focus-visible`, never `outline: none` without a replacement.
- **Tables**: left-align text, right-align numbers, tabular figures, headers aligned with their data. Use hairline row dividers *or* zebra stripes, not both, and no cards around rows.
- **Elevation**: use borders and surface shifts for structure, and shadows only for things that truly float (menus, dialogs, toasts). Good shadows are layered (a tight dark one plus a soft wide one) and tinted with the background hue, never `shadow-xl` gray.
- **Radius**: one personality across all components. Nested radius = outer radius − padding, so nested corners look concentric.
- **Icons**: icons, never emoji, in UI. Use one real library across the whole product and match its stroke weight to the text weight next to it (regular for 400 text, bold for 600+). Size icons to the text they sit next to (usually 1em–1.25em) and align them optically, not just by bounding box. Pair every meaningful icon with a visible label or an `aria-label`. Decorative icons get `aria-hidden="true"`. Use fewer icons than you think you need.
  - **Libraries with real range**: Phosphor (6 weights, including duotone, good for matching type weight), Tabler (5,000+ consistent 24px stroke icons), Heroicons (made by the Tailwind team, outline/solid/mini), Iconoir, Remix Icon, Material Symbols (variable fill, weight, grade and optical size).
  - **Lucide** is excellent but it's the shadcn/AI default. Use it only if the project already does, and consider a heavier or lighter weight than its default 2px.
  - Import icons individually as SVG components (tree-shaken), not a whole icon font, in production.
- **Empty, loading and error states**: design all three for every data view. An empty state says what goes here and offers the first action.

---

## Copy

Visual design can't save slop copy, and copy is the fastest thing to fix.

- **Full sentences for anything that explains.** Descriptions, empty states, errors and onboarding need a subject and a verb. Fragments are for buttons, labels, nav and table cells.
- **No rule of three.** Don't force lists, adjectives or features into threes. Count the real items. One clear claim beats three vague ones.
- **Specific over impressive.** Use real nouns, real numbers and what the product literally does. "Sends a reminder when an invoice is 3 days late" beats "Smart automated follow-ups."
- **Eyebrows (overlines) are rare.** A small label above a heading must add information the heading lacks. Never use one to restate the section name ("FEATURES" above a features heading). Use one or two per page at most.
- **Headings say something.** "How it works" is a label, while "From invoice to paid, mostly without you" is a heading. Write the second kind for anything above the fold.
- **Buttons are verb + object**: "Send invoice", "Export CSV". Avoid "Get started", "Learn more" and "Submit".
- **Sentence case everywhere**, and no exclamation marks in UI.

---

## Motion

- **Durations**: 100–150ms for micro feedback (hover, press), 200–300ms for component transitions, 300–500ms for large or page-level transitions. Nothing decorative over 500ms.
- **Easing**: ease-out for things entering, ease-in for things leaving, ease-in-out for things moving from A to B. No linear motion except progress indicators and loaders.
- Animate only `transform` and `opacity` (GPU-cheap, no layout thrash).
- Motion must *explain* something (where an item went, what changed, what caused what). If it explains nothing, delete it.
- `@media (prefers-reduced-motion: reduce)`: replace movement with fades or nothing.

---

## Sources worth knowing

These are where the rules above come from. Point the user to them, and apply the principles. Don't quote them at length.

- *Refactoring UI* (Wathan & Schoger): hierarchy through de-emphasis, spacing systems, shadows, color ramps
- *Practical Typography* (Butterick) and *The Elements of Typographic Style* (Bringhurst): measure, leading, tracking, typographic details
- *Grid Systems in Graphic Design* (Müller-Brockmann) and *The Vignelli Canon*: grids, restraint, the Swiss method
- WCAG 2.2 and APCA (Myndex): contrast and target size
- Apple Human Interface Guidelines and Material Design 3: interaction patterns, touch targets, motion
- GOV.UK Design System: plain language, accessible forms, "one thing per page"
- Evil Martians' and others' write-ups on OKLCH color: perceptual ramps
- Laws of UX (Yablonski): Hick, Fitts, Jakob, proximity
