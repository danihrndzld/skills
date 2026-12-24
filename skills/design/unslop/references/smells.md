# Smells

Go through every group and note each smell you find, one line each, with the file and line or the place on the screen where it lives. Each line pairs the smell with its fix. The first eight groups are the core taxonomy. The groups after them cover the craft details that the core groups do not name.

The test for every item is the same question: does this element tell the user what the tool does, where they are, what state it is in or what to do next? If not, it is unmotivated and it goes.

## 1. Monospace eyebrows and tactical furniture

- A tiny uppercase, tracked, monospace label above every heading or card, like `01 // FUNCTION, NOT FORM`, `// SYSTEM STATUS: OPTIMAL` or `ACTIVE | 37 UNITS` → remove it, the heading says what the section is
- Section numbers like `01`, `02`, `03` on sections that have no real order → remove
- Corner brackets, crosshairs, coordinates, serial numbers or fake version tags used as decoration → remove
- Monospace is kept only for real terminal output, code, IDs, keyboard shortcuts and figures that must line up

## 2. Context leakage

The interface explains its own build, architecture or brief instead of the user's task.

- Build notes, like `Built with Hugo. Written from Neovim.` or `Powered by React 19` → remove
- Architecture claims the user did not ask about, like `All files processed locally in your browser` on an internal tool or `100% client side WebAssembly` in a header → remove, unless privacy is the product's real selling point and the user confirms it
- Phrases lifted from the brief or prompt, like `One campus. One app.` or `Real services, no mocks.` in test names → write what the screen or test does
- The server's state shown as the person's state, like `Your upload is in the queue` or `Not processed yet` → say what the person can expect, like `Ready in about 2 minutes`, or show nothing until it matters
- Database fields turned into labels, like `[Save 3 contacts as known people]` from `relation: known` → the words the user would use, like `Save 3 contacts`
- Placeholder or instruction text left from generation, like `TODO`, `Lorem ipsum`, `Add your content here` → real content or remove

Read every string as the user. If the person using this screen does not care about it, delete it.

## 3. Pulsing badges and fake telemetry

- A pulsing green or blue dot next to a label that never changes, like `ACTIVE` on a profile that is always active while logged in → remove
- `LIVE`, `SYNCED`, `SYSTEM READY`, `ONLINE` or `VERIFIED` on static pages or internal tools → remove
- Fake live counters, tickers or dashboards on a landing page that show invented numbers → remove or show the real product with plausible data
- `animate-pulse` or `animate-ping` on anything that is not an in-flight background process → static

Badges are for exceptional states, like `Disconnected`, `Error` or `Syncing, 3 items left`. A normal and permanent state gets no badge. A status pill on every row of a list, like green `Delivered` and blue `On time` next to a red `Delayed`, hides the one that matters, so keep only `Delayed` and leave the rest in the row's text. A badge moves only while a process is running.

## 4. Purple and aurora monoculture

- An indigo or violet primary nobody chose, like `#6366f1`, `#8b5cf6` or `#7c3aed` → one accent from the product's world or brand
- 135 degree diagonal gradients from one hue to another on backgrounds, cards, buttons or the active nav item → one flat surface
- Blurred aurora blobs, radial color washes or nebulas behind content → remove
- Gradient text in headings, numbers or the logo → solid text color
- Colored glows and colored shadows, like `shadow-[0_0_20px_rgba(139,92,246,0.5)]` → remove, depth comes from surface steps and hairlines
- Neon or bright colored borders → hairline at 6 to 10% of the text color
- A colored stripe on the left edge of rows, cards, callouts or quotes, like `border-l-4 border-blue-500` or `border-s-4`, often a different color per row → remove it, and say a real state in words
- Glassmorphism, `backdrop-blur` cards with a white inner highlight → plain raised surface with a hairline
- Many near identical tints for text, like five lavenders → three text roles from one neutral ramp
- Everything highlighted so nothing stands out → one accent used once or twice per screen

## 5. Fingernail cards and card inception

- Cards with a notch, tab or colored pill sticking out of the top edge → remove the tab, put the label in the card's own heading if it needs one
- Cards inside cards inside cards → one level of container, separate the rest with space, dividers and type
- Every block wrapped in `border rounded-xl p-4 shadow-sm` → group with spacing and hairline dividers, keep containers for things that are truly separate objects
- Twelve identical cards on a `repeat(auto-fit, minmax(280px, 1fr))` grid → a hierarchy: a large primary workspace, compact secondary details, varied widths
- Equal cards side by side, each with the same chart or layout → one main chart, compact stats, varied widths
- Every element a full pill, from search to buttons to cards → radius by size, with nested radius math

## 6. Emoji and icon over-decoration

- Emoji in headings, nav links, buttons, bullets or status, like `🚀 Fast performance`, `✨ Smart workflows`, `💡 Pro tip`, 🏠 📥 💰 ⚠️ 📈 🔥 → remove, or a line icon from one set where the icon adds clarity
- Emoji inside pills and counts, like `18 👤` → plain number
- A sparkle for anything AI → remove, or a plain icon only where it explains something
- Icons in many sizes, strokes and colors → one set, one size, one stroke, text role color
- An icon on every card title and section label → keep icons only where they help someone scan or recognize an action
- Icons nudged off the column → the same icon box width in every row

## 7. Performative marketing copy

- Hype verbs: elevate, supercharge, unleash, streamline, empower, unlock, transform, revolutionize, seamless, intuitive, magic, game-changing, cutting-edge, next-generation → what the thing actually does, like `Assign bugs, track progress and ship updates`
- Empty formulas, like `It's not just a dashboard, it's your command center` → one plain sentence about the product
- Greeting headlines, like `Welcome back, Alex! ✨ Ready to unleash today's potential?` → the page or period as the title, like `Projects`, `Open tasks` or `October 2026`
- A login screen with several slogans → the product name, the form and one line at most
- A hint next to a button that repeats the button, like `[Add a reference]` plus `Add a reference to something whose value you know` → a clearer label, like `[Add a known value]`, and no hint
- A disabled button labelled with an instruction, like `[Select items to import]` → the real action, like `[Import]`, disabled, with the reason near the list if needed
- Text that explains a clear control, like `Choose the account you would like to export from` under `Account`, or `Clicking this button will start your export` → remove, unless it prevents a mistake or states a cost, a limit or a format
- Slogans as row or section names, like `Room to breathe`, `Sleep well tonight` or `Better together, not apart` → the thing itself, like `Storage`, `Backups` or `Shared folders`
- Cheerful buttons, like `Let's go!` → the action, like `Upload files`
- Exclamation marks and `!!` in interface text → plain statement
- Changes without a reference, like `+12%!!` → `+12% vs last month`
- Wordy placeholders, like `Search anything...` → `Search`
- Trailing periods on labels, buttons and headings → none
- `AI-powered` on everything → remove, or say what the AI produces
- Claims nobody can check, like `Trusted by 10,000+ teams`, `10x faster`, avatar rows or five stars without a source → ask the user, then keep them quiet and specific or remove them
- Fake looking data, like `$123,456` or `[X]` → plausible numbers and names
- `PRO`, `New ✨` or `Beta 🚀` badges everywhere → remove, or one quiet text badge where the product needs it

## 8. The second order "tasteful AI" trap

This is what a model produces when it is told to avoid purple. It is also a statistical average.

- Warm oatmeal or cream paper background, like `#FBF9F5`, on a product that has nothing to do with paper → a neutral ramp that fits the product's world
- A high contrast editorial serif, like Fraunces, Playfair or Cormorant, paired with JetBrains Mono, on a dashboard or tool → a family chosen for the character of this product
- Terracotta, clay or sage accents with no reason in the product → an accent from this product's world or brand
- Decorative double slashes on headings, like `// Overview` → plain headings
- Grain, noise, risograph or film texture added to look crafted → remove

Match the design language to the medium and the problem. An inventory tracker should look like a fast, exact tool, not an apothecary catalogue.

## Spacing

- Arbitrary values, like `mt-[13px]`, `ml-[7px]` or `h-[31px]` → steps on the 4px scale
- Rows in one list with different heights or gaps → one height, one gap
- Groups that sit closer to their neighbours than to their own items → smaller gaps inside groups, bigger between them
- Uneven padding inside sibling cards → one padding
- Big empty gaps above a section and cramped space below it → balanced rhythm

## Type

- Headings at weight 700 to 900 → 400 to 500, with size for hierarchy
- Uppercase labels with wide tracking, like `NAVIGATION` or `PAID THIS MONTH` → sentence case at normal tracking
- Too many sizes and weights on one screen → a few sizes from the scale, weights 400 and 500
- Numbers in mixed formats, like `$48,210` next to `$124,860.40` → one format, tabular figures
- Negative letter spacing on small text → zero or slightly positive
- Italic for emphasis → color or size instead

## Components and charts

- Glowing pills for counts, plans, shortcuts or status → quiet text, mono when it must align, or a keycap
- Charts with rainbow bars, glowing bars, pill shaped bars or uppercase day labels → muted grid, mono labels, one accent on the thing that matters
- Sparklines, tallies or mini bars added to every stat card → the number, its label and its change
- Logo as a gradient tile with a sparkle, a glossy orb or a gradient wordmark → the product name as text plus a simple flat mark
- No hover, focus or pressed states → states inside the palette, with a visible focus ring
- A row where only a small `View` link opens the item → the whole row opens it, with a chevron and a hover surface
- Three summary figures above a list, a filter bar over a handful of rows and a third line of meta on each row → keep what the screen's main job needs, and ask before removing any of them

## Modals and loading

- A modal that opens a modal, like `New event`, then `Add guests`, then `Create group`, then `Discard this group?` → one modal with the task done inline, like a guest field with suggestions
- An image or late block that pushes the content down when it arrives → its space reserved from the first paint
- A skeleton that does not match the content, like four big tiles before a message list → the shape of the real rows
- Several loading states in a row, like tiles, then `No messages yet`, then bars, then the messages → one skeleton until the data arrives, and the empty message only once loading has finished with no results

## Landing pages and heroes

- A pill above the headline, like `✨ Introducing X 2.0` → remove, or a quiet text link if it is real news
- A headline that would fit any product → what this product does for whom, with its own nouns
- Everything stacked and centered, headline, text, buttons and a picture below → an asymmetric split or text over a large product view
- Three or more buttons, or chips and avatars under the buttons → one primary and at most one secondary action
- Feature cards with an emoji, a bold title and a vague line each → fewer features, concrete copy, line icons or none
- A visual on every section → one visual where it helps, usually only the hero

## Visuals

- Glossy 3D blobs, orbs, liquid chrome, floating cubes, glowing grids → the product itself or one concrete subject from its world
- Robots, glowing brains, circuit lines or holograms for anything AI → remove, or show what the AI produces
- Text, fake buttons or a fake logo baked into an image → real text in the page, an image without text
- An image with a hard edge and a different black than the page → background matched to the page and a soft mask at the edges

## Motion

- Scroll parallax, floating loops and elements that move on scroll → static layout
- Shimmer on headings, breathing glows, animated gradient borders → remove
- `transition-all` and `hover:scale` on cards and buttons → a color or surface step on hover, a tiny scale down on press
- Bouncy springs and overshoot on simple UI → one ease-out curve
- Everything flying in on load from different directions → one short fade and rise with a small stagger, or nothing
- Animating width, height, top or left → transform and opacity

## Right to left

The fixes are in [rtl.md](rtl.md).

- Arabic or Hebrew text aligned left, or a page without `dir="rtl"` and `lang` → set both on the root
- The sidebar, logo and back arrow still on the left → mirror the layout with logical properties
- `ml-*`, `mr-*`, `left-*` and `text-left` → `ms-*`, `me-*`, `start-*` and `text-start`
- Letter spacing on Arabic → 0
- Western and Arabic-Indic digits mixed on one screen → one digit system

## Template look

These are not smells, but they are what a cleaned screen falls back to when nobody made a decision. Check for them after the passes.

- Pure grey page, Inter, white text and the old brand color on one button, on a product whose world is warm or bright → a ramp tinted toward the world and an accent from it
- A headline that would fit another product if you swapped the name → say what this product does
- A key element in an unusual place, like the total at the top of a checkout and the pay button at the bottom → where three real apps put it
- A hero visual that is an empty box or a generic picture → a product preview in code or an image from the world
- Every product getting the same layout, type and palette → let the direction choose

---

Groups 1 to 8 come from "LLM UI smells and how to avoid them". The craft groups after them are adapted from unslop by Damir Sokolovsky ([@heydamir](https://x.com/heydamir)), CC BY 4.0. Keep this credit in copies and adaptations. The entries on left borders, extra text, slogans, rows, modals, loading and misplaced key elements follow "How to unslop your UI, part 1" by @gkurttech.
