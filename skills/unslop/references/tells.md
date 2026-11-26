# Catalog of AI-slop tells

Grouped by category. Each tell lists what it looks like, then what to do instead. Severity: 🔴 instantly reads as AI, 🟡 suspicious in combination, ⚪ minor polish.

## Color

- 🔴 **Indigo/violet/purple gradients** (`from-indigo-500 to-purple-600`, `#6366f1 → #a855f7`), the single most recognizable tell. → Pick a hue that comes from the product or brand. Use flat color.
- 🔴 **Gradient text headlines** (`bg-clip-text text-transparent bg-gradient-to-r`). → Solid ink color, with weight/size/typeface doing the work.
- 🟡 **Pure grays** (`gray-500`, `slate-*` straight from defaults) and pure `#000`/`#fff`. → Tint the neutral ramp slightly toward the accent or a warm/cool bias.
- 🟡 **Multiple accent colors** with no meaning (blue buttons, green badges, purple icons, orange highlights). → One accent. Reserve semantic colors (red/amber/green) for state only.
- 🟡 **Dark mode with neon glows** (`shadow-[0_0_40px_rgba(139,92,246,0.5)]`). → Dark surfaces separated by subtle lightness steps, with no glow.

## Typography

- 🟡 **Inter (or system-ui) for everything**, all at medium weight. → A display face with character for headings. Inter is fine as the quiet body face underneath it.
- 🔴 **Huge centered hero headline + gray subtitle + two buttons** ("Get started" / "Learn more"). → Lead with the product itself (a screenshot, the actual input, live data) or a specific claim.
- 🟡 **Too many sizes and weights**, with nothing clearly dominant. → A 5–6 step scale. One element per screen is clearly the biggest.
- ⚪ Unbalanced headline wraps and orphans. → `text-wrap: balance` on headings, `pretty` on paragraphs.
- ⚪ Proportional numerals in tables or stats. → `font-variant-numeric: tabular-nums`.

## Layout

- 🔴 **Everything centered**, section after section. → Left-align body content. Center only what's deliberately singular.
- 🔴 **The three-card feature grid** (icon in tinted circle, bold title, two-line description), often repeated. → Show the feature working, vary structure per section, or use a plain list.
- 🔴 **Everything comes in threes**: three features, three steps, three pricing tiers, three stats, three testimonials. Real products rarely have exactly three of everything. → Count the actual content. Two strong points beat three padded ones, and a real four-step flow beats a fake three-step one.
- 🔴 **An eyebrow on every block** (small uppercase tracked label above each heading: "FEATURES", "HOW IT WORKS", "TESTIMONIALS"). → Delete eyebrows that restate the heading or the obvious. Keep one only where it adds information the heading doesn't (a category, a date, a step count), and at most once or twice per page.
- 🟡 **Every section identical height and padding** (`py-24` everywhere). → Vary rhythm: dense where there's information, open where there's emphasis.
- 🟡 **Cards wrapping everything**, including cards inside cards. → Use cards only for discrete, movable or clickable objects. Use whitespace and dividers otherwise.
- 🟡 **Bento grid** used for no reason. → Only when the content genuinely has different weights.
- 🟡 **Dashboard = 4 stat cards with % change pills + a line chart + a table.** → Ask what decision the user makes here and design around that.

## Surface & decoration

- 🔴 **Blurred color blobs/orbs** behind the hero (`absolute blur-3xl opacity-30 rounded-full`). → Delete them.
- 🔴 **Glassmorphism** (`backdrop-blur bg-white/10 border-white/20`) on non-overlay elements. → Solid surfaces.
- 🟡 **`rounded-2xl shadow-xl` on everything.** → One radius personality, borders over shadows.
- 🟡 **Gradient borders / animated border beams / shimmer.** → Delete them, or keep one for a real highlight.
- 🟡 **Dot or grid pattern backgrounds** with radial fade masks. → Delete, unless it's a canvas/tool where a grid means something.
- 🟡 **"✨ New" / "🚀 Now in beta" pill above the headline.** → Delete, or make it a real, linked announcement.

## Iconography & imagery

- 🔴 **Emoji as icons or in headings** (🚀 ⚡ ✨ 🎯 💡 🔒). → Replace with icons from one real icon library at one stroke weight (see Icons in [systems.md](systems.md)), or remove them if they add nothing. Never use emoji as UI icons.
- 🟡 **A Lucide icon on every bullet, card and button.** → Icons only where they speed recognition (nav, actions).
- 🟡 **Sparkles icon for "AI."** → Name what it does.
- 🟡 **Generic 3D blobs, isometric illustrations, stock "diverse team at laptop" images, random Unsplash photos.** → Product screenshots, real photography, or nothing.
- 🟡 **Avatar stacks from pravatar/randomuser** with "Join 10,000+ users." → Real or nothing.

## Copy

- 🔴 **Buzzwords**: unlock, unleash, empower, elevate, seamless, effortless, supercharge, revolutionize, next-generation, cutting-edge, game-changer, harness, streamline, leverage, robust, all-in-one, "at your fingertips", "like never before", "take X to the next level". → Specific verbs and nouns from the product. Say what it does, for whom, in numbers when possible.
- 🔴 **Fake social proof**: "Trusted by 10,000+ teams", made-up testimonials from "Sarah J., CEO", logo walls of fake companies. → Remove, or keep it as an obvious placeholder until real.
- 🟡 **Title Case Every Heading.** → Sentence case, which reads more human.
- 🟡 **Feature names as abstract nouns** ("Lightning Fast", "Secure by Default", "Built for Scale"). → Concrete benefits ("Loads in 200 ms on 3G").
- 🔴 **Rule-of-three phrasing**: triplet adjectives and lists everywhere ("Fast, simple, and secure", "Create. Send. Get paid.", "for teams, creators, and businesses"). It's the most recognizable LLM writing rhythm. → Say the one or two things that matter. If you list, list the real number of items.
- 🔴 **Fragment copy**: staccato noun phrases and clipped imperatives where a sentence is needed ("Pick a client, add line items, hit send." "One list. Zero stress."). → Write full sentences with a subject and a verb for anything that explains. Fragments are fine for buttons, labels and table cells, not for descriptions.
- 🟡 **Exclamation-heavy microcopy** ("Awesome! You're all set! 🎉"). → Calm and specific ("Saved. You can close this tab.").
- ⚪ Lorem ipsum, "John Doe", "Acme Inc." left in. → Plausible, domain-specific sample data.

## Motion

- 🟡 **Fade-up on scroll for every section.** → Remove. Content should just be there.
- 🟡 **hover:scale-105 on cards and buttons.** → Subtle color/border change. Reserve motion for state changes.
- 🟡 **Animated gradient backgrounds, typing-effect headlines, number count-ups.** → Delete.
- ⚪ No `prefers-reduced-motion` handling. → Add it.

## Missing care (the absence of decisions)

- 🟡 Default favicon and "Vite + React" / "Create Next App" title.
- 🟡 Empty states that say "No data" and loading that's just a spinner.
- 🟡 Missing or removed focus rings, and placeholder text used as labels.
- 🟡 Footer with four columns of dead links and "© 2024 YourCompany. All rights reserved."
- ⚪ Inconsistent button sizes and paddings between screens.

## Second-order slop (the "tasteful AI" looks)

What generators produce when you tell them to make it "less AI," "tasteful," "bold" or "like Linear." Each is a recognizable costume. If your redesign lands on one of these without the direction process justifying it, you've swapped one default for another.

- 🔴 **The Claude look**: oat/cream background (`#faf9f5`, `#f0eee6`, `#f5f1e8`), terracotta/clay accent (`#d97757`, `#c15f3c`, `#cc785c`), a serif display with italics, warm-gray text. → Don't use it unless the domain artifacts actually point there.
- 🔴 **Editorial cream**: Instrument Serif or Fraunces italic headline on beige, plus a mono for labels. This is what "make it tasteful" produces. → A real editorial direction uses a text serif with optical sizes, real column measure and real content hierarchy, not just a serif headline.
- 🔴 **The Linear look**: near-black background, indigo glow, gradient borders, Inter Display, "magic" light beams. → Covered by the first-order tells, but beware a "refined" version of it.
- 🟡 **The Vercel look**: pure black and white, Geist and Geist Mono, faint grid lines, mono uppercase labels, triangle motifs.
- 🟡 **shadcn default**: zinc neutrals, `rounded-md`, Inter, every section in a `<Card>`, unmodified default components. → shadcn is a great base, but customize the tokens (radius, colors, font, density) before shipping.
- 🟡 **Neo-brutalism on request**: thick black borders, hard offset shadows, yellow/pink/lime blocks, rotated stickers. This is what "make it bold" produces.
- 🟡 **Bento-everything**: a grid of mixed-size rounded tiles as the answer to every layout.
- 🟡 **Gradient-mesh hero**: an animated blurred multi-color mesh behind the headline.

**The check:** for each choice in the redesign, can you point to the step in [direction.md](direction.md) that produced it (an artifact, an axis position, the brief)? If the honest answer is "it looked nice," it's probably one of these.
