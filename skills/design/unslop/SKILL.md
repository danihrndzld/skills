---
name: unslop
description: Removes AI UI smells and rebuilds the screen so every element has a reason to exist. Audits for monospace eyebrows, context leakage in copy, pulsing badges and fake telemetry, purple and aurora gradients, fingernail and nested cards, colored left borders, stacked modals, emoji decoration, marketing copy and the cream-serif "tasteful AI" look, then fixes spacing, color, icons, copy, type, layout, details, visuals and motion in that order. Use when the user asks to unslop, deslop, polish, clean up or redesign a screen that looks AI-generated, when reviewing UI an agent produced, or when building a new screen that must not look generated. Works on React, Tailwind, HTML and CSS for apps, dashboards and landing pages.
license: CC-BY-4.0
metadata:
  author: Daniel Hernández
  based-on: "unslop by Damir Sokolovsky (https://heydamir.design/unslop), CC BY 4.0"
---

# Unslop

In film, a camera move with nothing to follow is a director showing off. In software, the same thing is a glow, a gradient border, a pulsing dot or a monospace eyebrow that tells the user nothing. Interface elements exist to orient the user, show state and lower the effort of the next action. Anything that does none of these is unmotivated and gets cut.

> If a design choice only exists to announce that the creator knew how to make it, delete it.

The process and craft rules here are adapted from unslop by Damir Sokolovsky ([@heydamir](https://x.com/heydamir)), CC BY 4.0. Keep this credit in any copy or adaptation. The rules on left borders, extra text, modals, second cuts, layout shift, clickable rows, real apps and loading states follow "How to unslop your UI, part 1" by @gkurttech.

## The one question

Ask it of every element, string, color, border and animation on the screen:

**Does this tell the user what the tool does, where they are, what state it is in or what to do next?**

If the answer is no, remove it. "It looked too plain without it" is not a reason. A plain screen that works is the starting point, and richness is added back only in one or two places that carry content.

## Why models produce these smells

Knowing the cause tells you where to look.

1. **The statistical mean.** Without a direction, a model picks the most common choice from the templates it was trained on: indigo buttons, rounded cards, Inter, a three column feature grid.
2. **Rewarded flash.** Fast human ratings reward output that looks like effort. Badges, gradients and enthusiastic copy score better at a glance than quiet function.
3. **Context leakage.** The model cannot separate the instructions it was given from what the user should read. "Make it run in the browser" becomes "100% client side processing" in the header.
4. **The second order trap.** Told to avoid purple, the model falls into the next average: cream paper, a serif, a mono and terracotta.

When you build a new screen yourself, these are the four habits to watch in your own output.

## Run it

1. **Look at the screen.** Find the files that render it. Run the app or open the file in a browser and take a screenshot when you can, so you judge what people see. With only a screenshot, rebuild the screen as one static HTML file first and treat that as the original. With only a URL, save the page and work on a copy.
2. **Audit.** Go through [references/smells.md](references/smells.md) and list every smell you find, one line each, with where it lives. Read every user facing string on its own for context leakage and marketing copy, because these hide in tooltips, empty states, button labels, test names and alt text. For Arabic, Persian, Urdu or Hebrew screens, read [references/rtl.md](references/rtl.md) first, its rules win.
3. **Decide how much to change.**
   - **Heavy**, smells across color, type, icons and copy: run all nine passes.
   - **Light**, a mostly designed screen with a few smells: fix only what the audit found, keep the palette, type, layout and visual, and put bigger ideas in the report as suggestions.
   - **None**: say so and suggest at most three small refinements with exact values. Never change a good screen just to make it different.
4. **Study real apps.** Do this when the run is heavy or the audit found a layout problem. Find the same kind of screen, like a checkout, an inbox or a booking list, in three shipping products. Use a browser or web search when you have one, otherwise work from memory and say so. Write one line on what all three do the same way, like "the total sits directly above the pay button", and use it in the layout pass. Take the structure, never the look.
5. **Set the direction and stop.** Write the five lines below. Show the audit, the direction and any control or data you want to cut, and wait for an answer before editing. Use a question tool if you have one. Skip the wait only when the user already said to just do it.
6. **Fix in nine passes, in order**, each across the whole screen before the next. When almost every line changes, plan the passes and write the new screen in one go, as long as every pass is applied.
7. **Critique it, then delete more.** Look at the fixed screen as if someone else made it, name the one job people open it for, and go through what is left. Cut greetings, intro lines, repeated text and leftover decoration without asking, then look once more and cut again. Filters, actions, summary figures and extra meta lines that do not help with that job go only if the user agreed to it, otherwise they become suggestions in the report. On a light run, everything the audit did not list is a suggestion.
8. **Check.** Run the checklist at the end, render again and compare with the audit list. Anything still on it gets fixed. Render at most three times per run.
9. **Report** the direction, what the critique cut, a few lines per pass about what changed, every string you removed for leakage or hype, and every claim you need the user to confirm.

Exact values for every pass live in [references/tokens.md](references/tokens.md).

## Direction

Five short lines, derived from what the product does and who uses it, never from what is trending.

- **Product.** What it does and for whom, in one plain sentence.
- **Character.** Two or three concrete words, like `calm, exact, a little warm`. Clean, modern, sleek, minimal and premium are not allowed, because they describe every template.
- **World.** The place or material the product belongs to. A note app lives near paper and ink, a monitoring tool near instruments and night shifts. The world sets the tint of the neutrals, the accent and any visual.
- **Moments.** One or two places where the screen gets rich color and detail, chosen from the content, like a chart where each color means a series or a rendered object from the product's world.
- **Signature.** One small detail only this product would have, used consistently, like keycaps in a developer tool or a route line in a delivery app. One detail, not five.

Match the medium. A dashboard used for hours looks like a precise tool. An editorial product may look editorial. Never pick the cream and serif look as a safe default after removing purple.

If the product has a real brand, keep it and build the direction around it. A violet to blue gradient, sparkles and glow are not brand unless the user says so.

## 1. Spacing

- Everything on a 4px grid. A 2px step is fine for nudges inside small controls.
- Same thing, same size: one row height and gap per list, one padding per row of cards.
- Space shows grouping: smaller inside a group than between groups. This replaces most borders and cards.
- Things line up: icons in one column, labels on one line, numbers right aligned.
- Padding follows density: sidebars around 16, cards 20 to 24, page edges 24 to 32. Navigation rows 32 to 36 tall with 2 to 4 between them.
- Replace one-off values like `mt-[13px]` with steps from the scale.

## 2. Color

- One neutral ramp. In apps and dashboards surfaces stay nearly grey, and the content carries the color. Landing pages may tint surfaces toward the world.
- Three text roles: primary, secondary and muted.
- One accent in the chrome, used rarely, for the primary action, the selection or the one number that matters. Take it from the brand or the world, not from the purple to blue family.
- Inside the moments, color can be rich as long as each color means something.
- Accent with text on it reaches 4.5 to 1 contrast.
- Semantic colors only carry meaning and are toned to the palette.
- Remove hue gradients, gradient text, glows, colored shadows, color washes, blobs, glass and neon borders. Borders are hairlines at 6 to 10% of the text color.
- No colored stripe on the left or start edge of rows, cards, callouts or quotes. If the color means nothing, delete it. If it means a state, say the state in words, with a badge only when it is an exception.
- Depth on dark themes comes from surface steps and hairlines, on light themes from small neutral shadows.

## 3. Icons

- No emoji in controls, headings, labels or status. Replace them with line icons from one set, the project's own or lucide, or with nothing.
- One size and stroke, 16 or 18px at 1.5.
- Icons take the color of their text role, never their own colors.
- Keep an icon only where it helps someone scan or recognize an action. A category that needs color gets a small dot.

## 4. Copy

- Write for the user's task, never about the stack, the architecture, the brief or the prompt. Delete build notes, privacy claims nobody asked for, phrases from the brief and database field names used as labels.
- Describe the user's situation, not the server's. `Ready in about 2 minutes`, not `Your upload is in the queue`.
- Headlines say what the product does for whom with its own nouns. Use facts already on the page and invent none.
- Titles name the context, like `Projects` or `October 2026`. No greetings.
- Labels are literal and short: `Search`, `Import`, `Add a known value`. A button that needs a sentence to explain it needs a better label instead.
- No hint that repeats its button, and no disabled button labelled with an instruction.
- Delete text that explains what the control already shows: the intro under a dialog title, the helper line under a clear label, the note under a button about what clicking does. Keep a helper line only when it prevents a mistake or states a cost, a limit or a required format.
- Rows and sections are named after the thing they hold, not after a benefit: `Storage`, not `Room to breathe`. Buttons say the action: `Upload files`, not `Let's go!`
- No hype words, no `AI-powered` on everything, no exclamation marks, no trailing periods on short strings.
- A change says what it compares to: `+12% vs last month`.
- Unverifiable claims are confirmed with the user and made specific, or removed.
- Mock data looks real.
- Badges only for exceptional states. A normal permanent state gets no badge. In a list, `Delayed` gets one, while `On time` and `Delivered` stay in the row's plain text.

## 5. Type

- Choose type for the character, from the families in the tokens. Keep a real brand font. A default nobody chose may be swapped.
- One family for the interface plus at most one partner: a mono for figures, code and IDs, or a display face for large headlines when the product is editorial.
- A few sizes, weights 400 and 500, 600 at most for rare emphasis. Hierarchy from size and color.
- Sentence case everywhere. No uppercase tracked labels, no monospace eyebrows above headings, no section numbers without real order, no `//` on headings.
- No negative letter spacing on small text, no italic for emphasis.
- Numbers in one format with `tabular-nums`.

## 6. Layout

- Keep the sections and their order. Proportions and alignment inside a section may change.
- Make the primary workspace large and secondary details compact. Asymmetry shows priority, identical tiles hide it.
- One level of container. Separate the rest with space, hairline dividers and type. No cards inside cards, no tabs sticking out of card tops.
- One modal at a time. A modal never opens another modal. Do the second task inside the first one, like a guest field with suggestions instead of an `Add guests` dialog, or give a long flow its own page. Replace a discard confirmation with undo or a saved draft.
- Where the studied apps agree on a place for something, put it there, like the total directly above `Place order`. This is the one reason to move an element out of its section.
- Apps keep real proportions: the shell fills the viewport, a sidebar of 240 to 280 and fluid content capped around 1440 to 1600.
- A landing hero is a scene with the headline on its calm part, or an asymmetric split with the visual at least half the width. Stacked and centered is only for a short hero with no visual.
- One primary action and at most one secondary action in a hero.
- Quiet navigation: logo, the existing links, one button.
- On small screens everything stacks in reading order, and dense previews get simpler, not smaller.

## 7. Details

- Nested radius: inner equals outer minus the padding, never below 4. Controls 8 to 10, cards 12 to 16, panels 14 to 20. Not everything is a pill.
- Counts and meta become quiet text instead of pills. Shortcuts become small keycaps.
- One main chart, clearly the largest, on a muted grid with one accent on the thing that matters. Other data is smaller and different in kind, like a ranked list or a short table.
- Stat cards are a label, a figure and a change. No sparklines or icons added to fill them.
- Hover, focus and pressed states exist and stay in the palette, with a visible focus ring.
- When a row opens something, the whole row is the target. Replace a `View` link at the end with a quiet chevron and a hover surface across the full row. Keep one real link or button per row and stretch it over the row, so keyboard and screen readers still work. Other controls in the row sit above it and keep their own click.
- Nothing moves after it is painted. Images, embeds, ads and late data get their space reserved with `width` and `height`, `aspect-ratio` or a minimum height, so a button never slides away under the pointer.
- One loading state per view: a single skeleton with the shape of the real content, the same row height, avatar and line positions, held until the data arrives. No chain of different skeletons, and no empty message before loading has finished.
- The logo is the product name plus a simple flat mark. No gradient tile, orb or sparkle.
- The signature detail appears where it belongs and nowhere else.

## 8. Visuals

- Remove decorative filler: blobs, orbs, nebulas, cubes, glowing grids, robots, brains, circuits.
- Apps and dashboards rarely need images. Their moments come from the product: a careful chart, figures set well, real content.
- A landing hero gets a visual that shows something true: a scene from the world when an image tool is available, otherwise a preview of the product built in code with plausible data.
- How to pick the subject, the prompt recipe and how to place the image are in [references/visuals.md](references/visuals.md). Ask before generating, since it can cost money.

## 9. Motion

- Motion must follow something that matters, like a state change, an opened menu or an updated number. A camera move with nothing to follow is cut.
- Remove scroll parallax, floating loops, shimmer, breathing glows, animated gradient borders and `animate-pulse` or `animate-ping` on anything that is not an in-flight process.
- Remove `transition-all`, bouncy springs and `hover:scale` on cards.
- Keep a quick color or surface change on hover, a tiny scale down on press, a short fade and rise for menus, and a tween on changed numbers.
- Transition only color, background, border, opacity and transform. One easing curve and a few durations from the tokens.
- At most one entrance on load.
- Respect `prefers-reduced-motion`.

## Do not

- Do not rename the product or change what it does. Keep its features, its data and its section order, apart from cuts the user agreed to and an element moved to where the studied apps agree.
- Do not replace removed decoration with new decoration, and do not swap one trend for another, like glass, grain, neon, bento grids or cream and serif.
- Do not invent features, claims or data.
- Do not give every product the same look. The direction decides.

## Checklist

- [ ] The direction is written and every pass follows it
- [ ] Every element passes the one question: it orients, shows state or guides the next action
- [ ] No monospace eyebrows, section numbers or `//` on headings; mono only for code, IDs, shortcuts and figures
- [ ] No string mentions the stack, the architecture, the brief, the prompt or a database field
- [ ] Badges only for exceptional states, and nothing pulses unless a process is running
- [ ] No purple default, hue gradients, gradient text, glows, glass, color blobs or neon borders
- [ ] One level of container, no fingernail tabs, varied widths that show priority
- [ ] No colored left borders on rows, cards or callouts
- [ ] No modal opens another modal
- [ ] No text explains a control that is already clear, and rows and buttons are named literally
- [ ] The finished screen was critiqued and cut a second time
- [ ] Rows that open something are clickable across their full width and work from the keyboard
- [ ] Nothing shifts while loading, and each view has one skeleton shaped like its content
- [ ] No emoji in the interface; one icon set at one size and stroke
- [ ] No hype words, greetings, exclamation marks, repeated hints, instruction labels on disabled buttons or unverified claims
- [ ] Not the cream, serif, mono and terracotta look unless the product is editorial
- [ ] Spacing on the 4px scale, equal things equal, icons, labels and numbers aligned
- [ ] One neutral ramp, three text roles, one accent with enough contrast
- [ ] Type chosen for the character, weights 400 to 600, sentence case, tabular numbers
- [ ] Nested radii add up and states exist for hover, focus and press
- [ ] No looping, parallax or bouncy motion; one easing curve; reduced motion respected
- [ ] Right to left screens follow [references/rtl.md](references/rtl.md)
- [ ] Template check: swap in another product's name. If the screen still fits, push the direction harder in the copy, the visual and the signature detail
