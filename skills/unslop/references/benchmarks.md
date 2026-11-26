# What good looks like (the craft bar)

Avoiding tells only gets a page to "not bad." Good sites are distinguished by **craft and conviction**, not by avoiding particular fonts or radii. Three sites the user picked as the bar (torn down in Nov 2026 with `scripts/teardown.js`):

| | ElevenLabs (elevenlabs.io) | Grok Bot (x.ai/bot) | Unfair (unfair.so) |
|---|---|---|---|
| Display face | Waldenburg (custom), **weight 300**, h1 44px, h2 32px, −2% tracking | xVf (custom), weight 500, h1 60/60, h2 48/48, −1% tracking | newPixel (custom pixel serif), **122px**, line-height 0.96, **−4% tracking** |
| Body/UI face | Inter 15px, slight +1% tracking, warm-gray secondary text | same custom face, 18px body, gray #7d8187 | Inter 16–18px |
| Background | near-white #fdfcfc, product areas on soft gray panels | near-black #0a0a0a | #f4f4f4, then dark sections via a dithered pixel transition |
| Buttons | 36px black pills, 14px, weight 400 | 36px pills, white primary + dark secondary | small and quiet |
| Hero | headline left, one sentence right, then a **live, playable product carousel** (voice orbs) | centered headline, then a **full app window with believable content** | headline **types itself in**, then a real-customer logo marquee |
| Signature | colored voice orbs | colorful bot-face characters | pixel-art clouds, dithered transitions, pixel display type |
| Motion | interactive demos you can play | product UI that looks alive | 13 canvas effects, **sticky scroll-driven steps synced to a product mock** |

## The patterns, and what to take from them

1. **One display voice, used at extreme scale.** Each site has one display face with strong character (custom or rare) and pushes it hard: very large (unfair's 122px) or very light (ElevenLabs' 300). Everything else is deliberately small and quiet: 14px nav, 36px buttons, 15–18px gray body. The *contrast* between the two is the hierarchy. → Pick one expressive display face and give it 4–8× the body size somewhere. Keep the UI chrome small.

2. **Neutral body text is fine.** All three use Inter or a neutral sans for body and UI. The "overused fonts" rule in [systems.md](systems.md) is about letting a default carry the *identity*. A default as a body face under a distinctive display face is normal and good.

3. **Pills, centered heroes and rounded corners aren't the problem.** They're fine when executed precisely and paired with real product content. Slop is the *absence of decisions*, not the presence of a particular shape.

4. **The product is the hero, at high fidelity.** Real app windows, real-looking messages, real numbers, real names, real states (unread, late, typing). No abstract illustration, no blob, no stock photo. → Build the hero mock with the same care as the real app: realistic sidebar, believable data, at least one "live" state.

5. **Motion that demonstrates the product.** Text typing in, a demo that plays, steps that advance as you scroll while the product mock changes to match. Motion answers "what does it do?" → Use scroll-driven storytelling (a sticky product mock and steps that swap its state) and one hero animation that shows the core action happening.

6. **A brand world, not a logo.** Bot characters, voice orbs, pixel clouds: a recurring visual motif that comes from the product's idea and shows up in several places (hero, section transitions, empty states, the favicon). → The signature element from [direction.md](direction.md) should grow into a small world, used three or four times, consistently.

7. **Section rhythm via surface changes.** Light → dark → light, with a *designed* transition (dither, a hard cut, a color field), instead of every section on the same background with `py-24`.

8. **Copy is specific and in full sentences.** "AI teammates you can give real work to." "Creator marketing that ends in revenue." "Bots take initiative and get work done." Headings make claims, and the supporting copy is one or two plain sentences.

9. **Precision in the details.** Tight negative tracking on big type, generous but *consistent* spacing, aligned edges, crisp 1px borders, real logos (or none), small type set well.

## Doing a teardown yourself

When the user names sites they like (ask for 2–3 if they haven't), or before designing in an unfamiliar category:

1. Open each site at a 1440px viewport in the browser tools. Decline non-essential cookies.
2. Run `scripts/teardown.js` in the page and record the numbers: display face, sizes, weights, tracking, backgrounds, button sizes, and motion counts (canvases, sticky elements, video).
3. Screenshot the hero and two or three scroll positions. Note the signature element, how the product is shown, and how sections change.
4. Write 5–8 bullets about **what makes it work**, as principles you can transfer, not things to copy. Never copy a brand's assets, fonts, characters or layout wholesale. Borrow the *move* (e.g. "sticky steps synced to a product mock"), never the *look*.
