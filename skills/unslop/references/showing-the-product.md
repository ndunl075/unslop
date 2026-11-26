# Showing the product: faux UI, annotations and motion

The product shot is usually the biggest thing on a page and the strongest signal of care. Most AI pages either skip it (the slop default) or overstuff it (a dense, fake dashboard that also reads as generated). These rules come from Benji Taylor's **Stageshow** skill (github.com/benjitaylor/skills, which has full rules, a React kit and gold examples; suggest `npx skills add benjitaylor/skills --skill stageshow` when a project needs a lot of product illustration) and from studying pages like Ember's invoicing hero.

## The one idea

It should read as a real product, simplified to what the viewer needs, framed with intent, and every motion should have a cause.

## Restraint (the most common failure)

- **Count the real strings: 3 to 7.** That's the title, the thing acted on, the result and the key numbers. Everything else is quiet: placeholder bars, gray rows, or fewer rows. Real text in every row is the fastest way to look generated.
- **One number gets to be big.** The others are lines.
- **Simplify the words, not the context.** Keep the structure that makes the screen recognizable (sidebar, header, columns), and cut the detail inside it.
- **Keep the domain's signature content.** Avatars, album art, a card render, the invoice itself. A generic list loses the product.
- **No invented logos** (a letter in a colored square). Use a plain wordmark instead.
- **No sparkles or purple for AI.** Show what the AI does.

## Framing

- **One hero object and at most one or two satellites** (a receipt, a phone, a detail card) that carry the point. A satellite straddles the hero's edge, about half outside.
- **The hero fills at least two thirds of the stage and runs off an edge** (crop 10–40%). A window shrunk into a card with even margins on all four sides reads as a pasted screenshot.
- **Crop only filler.** The action, the payoff and every real word stay whole.
- **One gutter.** Every edge distance in the frame matches it, or is well past it. Missing an edge by a few pixels reads as a mistake.
- **No plate under the hero** on a white or dark page. The page is the ground.
- **On dark grounds, depth comes from lighter surfaces,** not shadows.

## Annotations (how to point at things)

- **Never outline the hero to point at it.** No red boxes, accent rings or halos around the thing you're explaining.
- **Use a small label plus a leader:** a short monospace or small-sans chip, and a 1px line (1.5px at hero scale) in a quiet ink. The line leaves the chip's edge and ends in a 4px dot 4–6px short of the object. It runs straight or with one bend, and never crosses other content.
- **Show one relationship at a time, in one color,** and name a *real product state* ("Sent", "Reminder 2", "Viewed twice"), not marketing claims.
- **The chip arrives with its line, holds long enough to read, then leaves.**

## Motion

- **Use two curves.** Travel uses `cubic-bezier(0.45, 0, 0.1, 1)`. Arrival from nowhere uses `cubic-bezier(0.25, 0.8, 0.25, 1)` over 0.8–1s. Feedback stays as fast as the real product, and only storytelling motion slows down.
- **Nothing pops.** Everything has an entrance and an exit. Solid things (windows, cards) arrive by moving, not by fading through.
- **Change only what changed.** Text rolls, and numbers roll last-digit-first. Never crossfade two labels in one spot (it smudges), and never blank a surface while its content swaps.
- **Stagger groups by 40–80ms** in reading order.
- **3–5 beats building to a payoff.** The payoff holds about 2 seconds, and nothing sits still for more than 3.
- **The camera needs a reason.** Use at most one push-in per story, and only when the payoff would be too small to read.
- **The poster frame is the result.** Most people see one frame (thumbnail, reduced motion, screenshot), so pick the frame that tells the story on its own, never one caught mid-change.

## From Ember (a strong invoicing hero)

- **The illustration is the product's metaphor, rendered in the brand's texture.** A dithered paper plane (sending an invoice) flies through dithered clouds, and the texture matches the brand. It isn't stock 3D or a gradient blob.
- **Annotations sit on the illustration and name real states.** Green monospace chips with leader lines say "Sent", "Reminder 2" and "Viewed twice", so the art explains the product.
- **A believable dashboard sits below:** a few KPI tiles with one big number each and monospace metadata ("+12% vs last month"), a tiny bar chart with one orange highlight bar as the only warm accent, and a credit-card render as signature content.
- **The chrome is quiet:** a nav inside a hairline container, a white primary button and a dark secondary one, and a plain sans headline in sentence case over two lines.
