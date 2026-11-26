# Finding a direction (derive, don't default)

Slop is what you get when no one chooses. "Tasteful" defaults are still defaults: if you skip this process, you'll land on the cream-serif-terracotta look, the black-Geist-grid look, or the neo-brutalist look, and it'll be slop in a different costume (see "Second-order slop" in [tells.md](tells.md)).

Do all five steps. Write the output down, because it's what you'll justify every later choice against.

## 1. Product brief (5 lines)

- **Who**: the specific user, not "teams" ("solo freelance designers billing 3–10 clients").
- **Job**: the one thing they come to do ("find out who hasn't paid and nudge them").
- **Context of use**: device, session length, glance vs. deep work, lighting, stress level.
- **Register**: 3 adjectives it *should* feel like + 1 it must *not* ("exact, calm, a bit dry. Not cute.").
- **Proof**: the single most convincing thing the product can show (real data, the output, a before/after).

If you can't fill these from the code and README, ask the user. Every later decision depends on them.

## 2. Domain artifact inventory

List 5–8 physical or cultural objects that already exist in this domain, then extract usable design material from each. This is where an original palette and type voice come from: the world of the product, not the world of SaaS templates.

| Domain | Artifacts | What you can extract |
|---|---|---|
| Invoicing | carbon-copy invoice books, rubber stamps, bank checks, ledger paper | ballpoint blue, stamp red, form-field labels, hairline rules, MICR-style numerals |
| Climbing app | topo guides, chalk, rope, trail signs | contour-line patterns, grade typography, high-vis orange/yellow |
| Developer tool | terminals, man pages, oscilloscopes, datasheets | mono type, phosphor green/amber, dense tables, spec-sheet layout |
| Recipe app | handwritten cards, enamel cookware, market chalkboards | warm enamel colors, hand-lettered accents, index-card layout |
| Health | lab reports, pill packaging, hospital wayfinding | clinical white, color-coded categories, big clear numerals |
| Finance/trading | stock tables, Bloomberg-style terminals, banknotes | data density, guilloche patterns, red/green semantics |

The test: could you point at a real object and say "the palette came from that"? If the answer is "from Tailwind's default palette," start over.

## 3. Competitor sweep

Look at 3–5 products in the same category (screenshots, landing pages). Note each one's background, accent, type and shape. Then **differ on at least two axes** (step 4). Looking like the category leader makes you forgettable, and looking like the category's AI clone makes you slop.

## 4. Place it on the axes

Pick a position on each axis, and give a reason from steps 1–3:

| Axis | ← | → |
|---|---|---|
| Density | airy, marketing | dense, tool-like |
| Temperature | cool (blue-grays) | warm (red/yellow-grays) |
| Contrast | soft, low-contrast | stark, high-contrast |
| Shape | sharp (0–2px) | round (8px+, pills) |
| Type voice | neutral, invisible | expressive, branded |
| Ornament | none, pure structure | illustrative, textured |
| Color volume | monochrome + 1 accent | multi-color, saturated |

Most slop sits dead center on every axis. Commit to the ends on at least two.

## 5. Write the direction, then get sign-off

Produce **2–3 directions** that differ meaningfully, not three shades of the same idea. Each one gets:

- a name and one sentence ("Duplicate book: the app feels like a well-kept carbon-copy invoice pad")
- its source artifacts (from step 2)
- its axis positions
- a token sketch: background, text, accent, semantic colors, display and text font, radius, density
- a single signature element (see below)

Let the user choose. Then build the system from [systems.md](systems.md).

## The signature element

Every direction gets **exactly one** memorable, product-specific element that a competitor couldn't copy without it feeling wrong for them. Derive it from the artifacts, for example:

- Invoicing: a rotated rubber-stamp "OVERDUE" mark on late rows
- Climbing: contour-line texture behind route grades
- Dev tool: a live, real terminal session as the hero
- Recipe: ingredient quantities that rescale as you drag a servings control

One, not five. The rest of the interface stays quiet so this element can carry the identity.

## Vocabulary, not presets

These established design traditions are useful words for describing a direction. Name the tradition you're borrowing *principles* from, never copy a specific brand's look.

- **International Typographic Style (Swiss)**: grid-first, asymmetric layouts, grotesk type, flush-left/ragged-right, color as signal. Good for: tools, data, anything that wants authority without ornament.
- **Editorial / print**: strong typographic hierarchy, real column measure, pull quotes, serif or contrasty sans, generous margins. Good for: content, long reads, storytelling marketing.
- **Instrument / industrial (Rams-style functionalism)**: every element has a job, labels like a control panel, restrained color with one signal hue, tactile controls. Good for: hardware companions, pro tools, dashboards.
- **Civic / service design** (GOV.UK Design System is the canonical reference): plain language, big type, one thing per page, accessibility first. Good for: forms, onboarding, anything stressful.
- **Vernacular / material**: borrows the look of physical artifacts from the domain (forms, tickets, labels, packaging). Good for: products with a strong real-world counterpart.
- **Playful / toy-like**: saturated color, chunky shapes, motion with personality, illustration. Good for: consumer, kids, games, social. Easy to overdo.
- **Luxury / quiet**: lots of space, small type, high contrast between few elements, slow motion. Good for: premium goods, hospitality. Hard to do well.

Mix at most two traditions, and name which one leads.
