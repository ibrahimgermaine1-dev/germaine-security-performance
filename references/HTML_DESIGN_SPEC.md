# HTML design specification — Germaine rules distilled

This file is a **complete, own-words distillation** of the Germaine UI/UX skill's
`references/DESIGN_RULES.md` (5,783 lines, 14 categories). Every number, threshold,
state, behavior, intent, variant, and flagged ambiguity from that corpus is retained
here. It is written to be directly implementable in one self-contained HTML file with
inline CSS and minimal vanilla JS, so that even a weak model produces a clean, coherent,
world-class report.

Load this file before writing any HTML in this skill. Apply the rules; do not replace
them with generic design advice from memory. Where the corpus gives variants or
conflicting numbers, keep the variant, use the flagged interpretation guidance, and do
not silently invent a compromise.

---

## 0. How to read this document

The source is a verbatim corpus of spoken narration and written social captions. Its own
header states: "Every line below is copied exactly... nothing is paraphrased, corrected,
summarised or invented. Categories are an index of the source language only; a statement
may mention more than one topic." Therefore:

- The rules below are **restated in my own words**, but every number, threshold, value,
  state, behavior, and intent from the corpus is preserved.
- Because a statement can touch multiple topics, the same micro-rule legitimately
  appears in more than one category. Cross-references are given instead of silent deletion.
- Numbers that conflict or wording that is garbled in the source are **flagged in §4**
  and quoted there verbatim. Nothing was silently "fixed."
- Marketing/pricing numerals that are not design rules are retained in the numeric index
  (§3) but labelled as non-design corpus content.

## 1. Complete list of category headings found (all 14)

1. **Type scale & typography** (line 6)
2. **Spacing grid & layout geometry** (line 693)
3. **Easing curves & motion timing** (line 1239)
4. **Color contrast & lightness** (line 1688)
5. **UI geometry, surfaces & depth** (line 2023)
6. **Interaction states & feedback** (line 2278)
7. **Loading, speed & perception** (line 2845)
8. **Hierarchy, attention & clarity** (line 2992)
9. **Responsive, mobile & touch** (line 3027)
10. **Accessibility & legibility** (line 3084)
11. **Documents, wireframes & composition** (line 3099)
12. **Systems, algorithms & explainers** (line 3234)
13. **Craft, process & critique** (line 3287)
14. **Other verbatim statements** (line 4058)

---

## 2. Category-by-category specification

### 2.1 Type scale & typography

**Font choice and identity**

- Perceived weight is read as "shorter" — weight changes perceived size. Choose a font from the product's own world: a repair shop should not sound like a bank; an editorial font suits calm notes/reading tools; Geist (Vercel) is tighter and more technical and pairs with Geist Mono so IDs and code match the screen; IBM Plex Sans has more character and stays distinct at small sizes in dense enterprise tables; Satoshi is geometric and gives a premium landing-page feel (free for commercial use on Fontshare, but the files may not be redistributed); Manrope is rounder/friendlier for consumer products. Check the numbers in your own table before choosing.
- Most generated apps ship the same default font stack and therefore look "AI-made"; swapping one font changes the whole dashboard. Avoid this by making an explicit font decision.
- Own-machine testing hides problems because the font is installed locally; simulate the fallback that ships to visitors, where every browser downloads the same font.
- Use one font family. Keep one family with two "ways" (e.g., regular + mono for copied strings). Monospace appears **only** on strings the user copies.
- Icons must be from one set with one stroke matched to the font weight so icons and labels look drawn by the same hand. "One set, one stroke." Six icon-weight variants / duo-tone exist for one family; use regular in the app and duo-tone on the landing page.

**Scale (two corpus variants — both preserved)**

- Do not pick random sizes. Use a **modular scale**: each step is a fixed ratio. Named steps: Display, Heading, Body, Caption / Small. One font family, **four sizes**. Another statement says **five sizes max**, with a single ratio of **1.25**, and that **11 hand-picked sizes collapse to five**. A third statement says "four or five sizes per screen are enough."
- Base body text on the web is **16px**; anything smaller is only for labels and captions, never paragraphs.
- Ratio variants: **1.2** from a 16px base (caption), **1.25** from 16px → **20, 25, 31, 39** (spoken and caption), and the golden ratio **1.618** applied to type (13, 21, 34; Display 68; "each step times 1.618"). Start spacing from 8px with 1.618.
- Concrete scale variants: body **16**, subheading **26**, heading **42**; or headline **twice** the body size; heading at least **1.5×** body — **24 over 16, never 18 over 16**; 16 under 24 is correct, 16 under 18 is not; **12 next to 14 reads sloppy**; two sizes one pixel apart do not read as hierarchy. Make two things very different, or one twice the other.

**Weights**

- **Rule: three weights maximum** — **800** headings, **400** body, **300** captions.
- Alternative: **two weights** do all the work — **400** (regular for reading) and **600** (semi-bold for scanning). When everything is bold, nothing is.
- Bold headings next to light body: the bigger the difference between two elements, the more intentional it reads. Weight alone creates reading order. Build the hierarchy from **size and weight together**; "size ranks between blocks."
- Apple reduces font weight by one step in dark mode to compensate.

**Line height, tracking, measure**

- Line height shrinks as size grows: about **1.5 for body**, about **1.2 for headings**, **1.1 for big titles**. Using the same value everywhere is the AI-made tell. At 75 characters, go from **1.4 to 1.6** so the eye finds the next line again. "At 1.1 the text was suffocating" — i.e., 1.1 belongs on headings, not body.
- Letter spacing tightens above **24px**: **−0.02em / −2%** on big headings; small uppercase labels open up: **+0.05em / +5%**; body tracking **0**. One corpus line notes "32 pixel rows, letterspacing pulled in 1%," and another notes a "two pixel nudge up" for optically centering text in a button (CSS centers the full line box including the space below the baseline).
- Body lines must stay between **45 and 75 characters**; "about 65 is the sweet spot"; cap the measure at **65ch**, or **50ch ≈ 70 characters in our font**, **on the text element**, not the whole page — the layout stays wide, the paragraph stays readable. Past 75 characters the eye loses its way back. A paragraph stretched across **1,400px** is unreadable. Longer lines need more line height.
- Align body text left; justified web text stretches spaces and opens rivers of white. On mobile keep **16px padding on each side** so lines never touch the edge.
- No 13, no 15: "12px text" is called out as a tell; "Decision 1: 13 pixel text" is an AI tell.

**Per-element type decisions (from the "seven decisions" / "five tells" narratives)**

- Balance is the largest text on screen so money is checked first; every transaction below sits in smaller type.
- "One primary metric big, three secondary small" — hierarchy you can feel.
- Three text colors (primary, secondary, muted) do more than ten sizes; color ranks *inside* a line.
- Label the ambiguous: a dollar amount needs no label, but ambiguous values do. "Say what it does, say for whom" — e.g., "Close the month in one afternoon," not "supercharge your workflow."
- Social proof: "trusted by 10,000+ users" with five gray logos is a number nobody can check and logos nobody recognizes. Replace with one quote, a name, a role, and a result with a unit, pointing at real UI.
- "12 checkmarks" across three tiers is a wall, not a comparison; "silence is what makes the label work." Only one tier gets a highlight/badge; a badge on every card is a badge on none; the rest get nothing, not a smaller badge.
- Plain text, not gradient text, for body; gradients on headlines only. Gradient on text done wrong is unreadable; keep body text solid.

**Accessibility numbers (also in color/interaction categories)**

- Body text **4.5:1**, large text **3:1** where large = **24px or 19px bold**; placeholder text is still text (4.5:1). Text on artwork needs a dark scrim; check the ratio at the brightest spot. Gray text that passes "the eye test" fails contrast.

**Micro-rules from the type section not yet grouped**

- One illustration changes an empty state entirely.
- Error copy should not sound corporate; write like a person, not a server — never "operation failed" or "invalid entry."
- Users only remember the error; "the peak moment and the end" are what memory keeps.
- Label outside the field, helper text below; never hide a label in a placeholder — it vanishes the moment the user types. Placeholder copy is the first onboarding, but it is not a label.
- Chunk forms: **12 fields in one row** = a wall triggering scroll fatigue; **four steps** = one path; the brain reads **three fields** without effort. Progress = linear bar, numbered dots, or step labels — pick one.
- Group them 4 by 4 as a card number is typed; **16 digits** become a readable card; "forgive while they type."
- **200 results, three taps, 12 left** — pagination must show position and count.
- Copy feedback: border, glow, copy shift — three signals; flip the copy icon to a check instantly; a stuck check means the next copy gives no signal. Copy the raw value, not the formatted span with line breaks and hidden zero-width characters; fall back to a copy command; "a silent button lies."
- Right-align numbers, left-align text. Default fonts give every digit its own width; turn on tabular figures so a column of amounts reads like a receipt. Keep the currency symbol out of the number column; align decimals, not dollar signs. An empty cell is a question — use a dash for missing/zero/loading. Long text wraps and explodes the row; truncate with tooltip on hover; numbers never truncate.
- Avatar sizes: **24 and under**, **32 in headers**, **40 in profiles** (flagged ambiguous: quoted verbatim in §4). Avatar/group spacing: **12 outside, 8 of padding, 4 inside**; one group = one avatar with a **4px gap inside** and **16px between groups** so the reader scans people, not lines.
- Card media keeps one aspect ratio across the grid: **16:9 on every card**. A card is one entity, one title, one subject, one place to go.
- Four colors for four numbers is decoration, not information.
- Keep the label visible above the field while typing; after one digit the Visa logo appears inside the field. Recent searches appear before typing. A new page opens with the cursor already in the title and no Create button.
- Slash shortcut: one gray line teaches it; pressing `/` opens every block type in a menu — no tutorial needed; the hint disappears when you type so the field never looks filled.
- **12 icons feel slow before anyone taps** — stop showing every tool; keep **four**; move rare tools (rotate, flip, stickers) behind "more." A label turns a guess into a glance.
- **16px checkbox alone gets missed by every thumb** (separate from the 44px target rule).
- **15 minutes still gets a title**; "height is duration" (calendar/audio).
- Move by the body, resize by the bottom edge only; the time label updates while dragging, not after.
- A flex child refuses to shrink below its own text, so a name shoves the button off the card — set the shrink behavior explicitly.
- Same font, same size, same padding across screens; every value comes from a token, never typed by hand. Nothing carries between generations, so every screen must decide type, color, space, and finish rather than shipping a default.
- "12 flat actions read as noise": group by intent, split with dividers; rename with duplicate, share with copy link, delete alone at the bottom in red; one menu system, two triggers.
- Deletion: bordered, labeled, last position on the page; deletion scheduled with **14 days to cancel**; delete moves behind type-confirmation. **Gmail holds email for 10 seconds** after send (undo window). "Undo punishes nobody": the action happens instantly and regret gets a second chance; "earn the irreversible" — GitHub makes you type the repo name before deleting.
- Select-all honesty: a header checkbox selects all **247 rows**; "select all" grabbing the six visible rows while 247 exist is a lie — say the number out loud and read it live as the filter changes; "select all 247 matching." Deleting 247 rows needs no confirm modal: echo the count inside the button, run it, then offer undo.
- Jump links need `scroll-margin-top` or the heading tucks under the sticky bar and the anchor lands with the title invisible.
- Resize/cursor: set the resize cursor on the whole body, not the handle alone, or an iframe/text selection eats the mouse and the panel freezes mid-drag.
- "Negative spread on the soft layer trims the halo" belongs to shadows (§2.5); "Eight down with 24 of blur for lift" is flagged in §4.

### 2.2 Spacing grid & layout geometry

**The unit and the scale**

- Spacing runs on one unit: **8 pixels**, applied to every gap and padding; random spacing feels off, an 8px grid feels intentional. Another statement says every gap is a multiple of **four**; base unit **4px** with scale **4, 8, 12, 16, 24, 32, 48, 64**. Another scale: **4, 8, 16, 24, 32, 48**.
- Only **3 spacing values per screen** are needed: type, default, section = **8, 16, 32**. Every new gap invented is noise. "No 13, no 15" and "never 12 next to 14."
- **Closer means related**: **8px inside a group**, **24px between groups**; **32px between sections** so groups are seen without a single divider. "Space inside a group is smaller than space between groups." Two gaps on one screen should be equal, or one twice the other. "If two things are not the same, make them very different, or one is twice the other." Give each property **three or four clearly distinct levels** — small, medium, large — nothing in between.
- One gap per role, repeated: list items always **16px** apart. Let the parent own the space — use `gap`, not margins on children. "Every margin, padding, and gap is a multiple."
- A **48px title gets 32px of air**; check with an 8px grid overlay — every edge should land on the scale. Card example: **16px padding, 8px gaps**, then double it for a premium feel. Padding follows the type: a **16px label gets 8–12px of padding**.
- White space is not empty: micro white space = padding inside a button; macro = margins between sections; "active white space" = intentionally large gaps that draw the eye. Double the padding around important elements. An equally spaced toolbar gives the eye nowhere to land.

**Grids, columns, breakpoints**

- The grid is not 12 equal columns; it is a ratio system. **12 becomes 6**; **24 feels balanced**. Layout split at **61.8 to 38.2** (golden ratio). Multiply by **1.618**: 13, 21, 34.
- Grid: **12 columns on desktop, 4 on mobile** (12 splits into halves, thirds, quarters, sixths). Gutters stay fixed — **16px mobile, 24px desktop** — only outer margins flex. **Cap the container, not the page**: grid stops growing at **1200px**. Card lists reflow with `repeat(auto-fit, minmax(min(100%, 16rem), 1fr))`.
- "Every breakpoint is a grid decision"; when the screen shrinks the grid does not disappear. Enable with one container query (supported "every browser since 2023"), not per-element media queries. Layout follows the DOM; reordering columns with CSS makes tabs teleport visually — visual order and DOM order must match.
- Tables: **5 columns, not 12**; **6 columns need 700px**; **six columns, three fit on one line**; **12 columns the screen shows six**. Under **640px each row becomes a card**; "the breakpoint belongs to the table, not the screen." Ten chips never fit a phone (see §2.9).
- **Card number below with more space = a separate section, zero dividers needed.** A form section is not a card.
- Edge cases: a hero image bleeds full width; a pull quote spans the margin — the grid is not a constraint. "Fade the edge so users feel there is more."

**Optical alignment and nested geometry**

- Center the play triangle to its bounding box and it looks off — shift it **1/6 of its width to the right**, aligning to the visual centroid. A circle needs about **11% more size than a square to look equal (20 vs 18)** — "the brain reads area, not pixels," the irradiation illusion. Check icons against the cap height of their label, then nudge in `em`. Tabular figures keep changing numbers from jittering. "Centered by the numbers is not centered to the eye."
- Inner radius = outer radius minus padding; borders count, subtract them too; an edge-to-edge image takes the card's radius only on the corners it touches; controls inside controls follow the same rule. "Same radius inside and out is the fastest way to make a card look AI-made." An inner corner bulges when radii match; make corners concentric. A chip in a modal should not share a corner.
- Corners are a system: radius follows size — small **4**, medium **8**; full radius is a shape, not a number. On a card, over-large corners swallow the content.
- "Edges need a hairline" — one pixel between rows; zebra stripes fight the content, every other row screams; stripes earn their place on wide rows only. Hover lights the row. Alignment is invisible when right and loud when wrong.
- Outer = inner + padding; inner = outer − padding; a corner means space beyond it; touching an edge → outer = inner + gap. "A real divider is 1px; the grab target has to be 12px" (flagged, but numeric).

**Tables, lists, row geometry**

- Row height is a decision, not padding: **Compact 40, Default 48, Comfortable 56** — three modes, one toggle; **three presets (comfortable, compact, dense), no slider** — nobody wants to drag a slider to find a readable table. Density changes three things at once (row height, padding, font size) and they must move together; shrinking only the font leaves empty air around tiny text. "Dense for ops, airy for review." Density belongs to tables and lists, never forms; save the choice per user and per view; pick the default from the pointer (touch starts comfortable, mouse starts compact).
- Pin the first column on horizontal scroll; pin the header on vertical scroll — otherwise a sticky header hides the row you land on. "Action column on every row is noise — 50 rows, 50 pencils": reveal on hover/focus; touch gets a kebab. Sort arrows only on the active column.
- Tabular figures lock digits to one width so decimals snap into a straight column and values stop wobbling; keep the currency symbol out of the number column; align decimals, not dollar signs. Amounts centered means the eye cannot compare.
- Overlap avatars to show a group, cap the row and spill the rest into "**+3**." A list of cards is still a column of numbers — no header row on a card; tap the row; the whole row is the target, at least **44px tall**. Two lines per row, thumb-sized.
- Sel/all state lives in app state, not visible rows; graying it out throws the user's place away. Header checkbox has three states — checked, empty, partial; clicking partial selects everything, never clears. Shift-click picks a range.
- Pagination: **10,000 rows, jump straight to page 500**; do not render 500 page links — truncate to first, gap, current pages, gap, last, keeping first and last reachable. **Offset pagination hides a bug** when a row is added at the top — paginate by "after this ID," not "skip 500," so the list stays stable as data changes. Numbered = jumping, Load more = control, infinite = endless. Hit back from a detail page and land on the row you left: restore scroll, offsetting by the sticky header's height, or you land close but wrong. Save scroll position per history entry.
- Skeleton matches the final layout; when data lands, every block fills its exact slot — never let the layout jump.
- "One transaction wraps every row." "Match the height to avoid layout shift." "Browser validates the form, no network yet." "The browser already knows the email is wrong."
- **32px rows, letterspacing pulled in 1%**; a week with **40 events, 0 overlap, 6 layout rules**; calendar **7 columns, 24 rows, 1 hour each**; drag on empty space to draw an event; all-day events in a pinned row above the grid that stays while hours scroll; **one hour = 60px**; red line marks now and the view opens scrolled to it, not midnight. Two events in the same hour: side by side, half width each; three, a third each — never stacked, never hidden behind "+1."
- File tree: as you write, the field grows upward and a thin guideline drops from every open folder; **4 levels down**, follow the line instead of counting gaps. Arrow keys drive the tree: right opens, left closes, up/down move. Large folders fetch children only when opened; skeleton rows hold their place.
- Resizable panels: clamp every drag between a min and max width, or the divider drags off-screen and the resize feels stuck; near the edge snap fully closed instead of a sliver ("halfway states read like bugs"); keep the arrow locked so it does not flicker when the cursor drifts a pixel; remember the width across reloads; a panel can never collapse into something you cannot reopen — limits are the feature.
- Drag/resistance: drag further and the pull should resist, like the content carries weight; under the finger the row resists like a rubber band; the whole row responds to a drag, not just a handle; arrow keys nudge one step, Home/End jump to edges; interpolating positions makes cursors glide instead of teleport. A 1:1 drag feels cheap — weight sells it.
- Context menus measure before opening and flip near viewport edges; "no room below flips up, no room right mirrors left"; Figma draws an invisible triangle from cursor to submenu and keeps the menu while the pointer is inside that path (hover intent). Power users never aim; arrows walk the list, letters jump.

**Visual balance (Arnheim, 1954)**

- Weight comes from **size, darkness, saturation, and distance from the center**; balance the weights, not the number of elements. A small bright accent balances a gray block **3 to 4 times its size**. Like a lever: **2× farther from center needs half the weight**. Fold the screen in two — neither half should carry more than **about 60% of the dark mass**. Put more mass in the lower half so the layout is grounded, not top-heavy. "Everything heavy sits on the left; the screen tips over." "6 + 6 makes it equal; 3 + 9 pushes everything to one side."
- A small gray wireframe is the starting point; spacing alone changes feel. "8px gutters feel tight and technical; 40 feels editorial and luxurious — the gutter is a design choice, not a default." Watch spacing go "from 8px to 28" and radius "from 4 to 18," then "breathe at 1.6."

### 2.3 Easing curves & motion timing

**Core law**

- Linear is robotic; ease-out feels alive. Every animation needs the right easing and duration: **ease out for enters, ease in for exits**. Default to ease-out so the UI answers your input and moves at once. Move with `transform`, fade with `opacity`. Honor `prefers-reduced-motion`: keep the fade, drop the travel. A squash before the bounce; spring scale with overshoot; spring entrance; content staggers in; fade out; it bounces back. These are the atoms; atoms build a button (a molecule); small tokens, big systems.
- "Linear motion is a quick tell of a UI nobody tuned."

**Duration table (every distinct number)**

- **300ms max for interactions**; "under 300ms, show nothing" for loading indicators; anything a user reads as under **400ms feels instant**. Main interactions live **100–300ms**, rarely more.
- Entrances: **200–300ms**. Page transitions, modals, panels: **150–200ms** (snappier because the user already decided). Feedback animations: **under 100ms**. Attention animations: **5 to 800ms with bounce** (odd wording flagged). Hover feedback: **80ms**; transitions **under 150ms**; "no bounce, no overshoot — the UI answers before you finish the gesture." A toggle's knob slide, knob shadow, and label cross-fade all run in **250ms ease-out**. "Anything longer feels janky."
- Content like cards, lists, articles: weight over **300ms** (odd wording flagged). "Animate in under 150ms."
- Stagger: list items **50ms per item** (sweet spot where motion guides the eye); OTP boxes fill left to right **30ms apart** — "that tiny stagger is the satisfying part." A **80ms pause** then fade in makes the brain read a transition as one motion. "Pop them all at once and it feels dead."
- Toast: slides into the corner; **auto-dismiss in 4 seconds**; a save setting gets a toast that leaves in four seconds; "info dismisses at four seconds." "A fixed timer is a bug" for progress-like elements (toast rules in §2.13). Warnings "hold seven" (flagged), errors stay until the user acknowledges.
- Resend code locked behind a **30-second timer** or people hammer it and rate-limit themselves; wrong code shakes, clears, and refocuses box one. One short **haptic tick at the threshold** arms the thumb before the finger lifts; "feedback beats the release."
- Undo grace: **5 seconds to take it back** ("deleted, you have five seconds"; "a toe slides in, undo, five seconds of grace"), and elsewhere **undo for 10 seconds** — "reversible beats careful." **300ms of commitment** replaces a dialogue: hold delete, release early and nothing dies; the action fires on release; a full swipe deletes in one motion, no dialogue; some platforms add a cooldown.
- Copy check held for **about 2 seconds**, then fades back to the copy icon — no spinner, no delay. Typing indicator: timer starts when you pause, resets when you type; **silence for 800ms**. Multiplayer: server sends **10 positions/second**, screen draws **60**; interpolate.
- Spring config matches the content fade — "slow in, fast out"; the underlying never teleports, it slides. A card becomes a page with one line of CSS, no animation library: give the card image and the page-header image the same `view-transition-name`; two items with the same name cause the transition to be skipped; theme toggle = whole page is one snapshot called `root`; animate a `clip-path` circle on `::view-transition-new(root)`.
- Shimmer moves **left to right**, the way people read — reverse it and it feels broken. Shimmer makes the brain anticipate.
- Snap: snap for structured lists, free for canvas; continuous sliders never land clean, snap to steps so every stop is exact; sliders snap to **15 minutes**; there are **three snap points** and the sheet springs to the nearest; a slow drag must cross the halfway line; release above the line and the list snaps back, no reload; "move the cursor away and it snaps back." "Snap to steps" appears again for values.
- "The like appears in one frame, not after an 800ms round trip."
- Damping **20**, stiffness **180**, "anything else feels cheap" (toast spring).
- Gradient motion/stops: blue→yellow through sRGB gray leaves only **18% of the color** at halfway; interpolate in **OKLCH** — `background: linear-gradient(in oklch, #2563EB, #FACC15);` — supported in **Chrome 111, Safari 16.2, Firefox 127**; use a middle stop; neighbors blend fine; add grain; keep stops close in lightness behind text.
- "Pointer, coarse" media query for growing targets; hover is dead on mobile.

### 2.4 Color contrast & lightness

**Semantics and role tokens**

- Color is not decoration, it is communication/encoding. Build a **semantic color system**: name colors by purpose — background, surface, brand, success, error. **Nine shades from dark to light.** Four meanings, four colors; gray for neutral. "Name them by job, not hue." Swap the color roles and you get light mode for free. One source of truth — do not use raw hex values everywhere.
- Pick **one hue** and vary its lightness (monochromatic); or use two opposites (complementary); or three neighbors (analogous). Stay within **60 degrees on the color wheel** — close colors blend, far apart clash and create visual noise. Mesh gradients use multiple color points for organic transitions and depth a two-color gradient cannot achieve. Add a middle stop; for big dark gradients a faint noise layer hides banding. Use gradients on headlines only; zero degrees feels flat and generic; **45 and 90 are forgettable**; **135 degrees is the premium angle**; direction changes everything; reverse it and something feels off, "the UI lies, but it feels honest."
- One accent color, used **only** where you want people to look. The 60/30/10 rule: **60% neutral background, 30% secondary, 10% accent**, and that 10% is for the one action on the screen; count your accent — "nothing stands out anymore"; shrink a third color to 10% or drop it; mix about **4% of the accent hue into the neutral**; blur the screen and you should see three flat zones (60, 30, 10). If the primary color sits on more than **three elements per screen**, it stops meaning anything. A badge on everything means nothing; badge only what needs a decision.
- "12% of the hue behind, a lighter shade on the text" for status tints. Icons and input borders need **3:1** too. A border that only changes shade is easy to miss: at rest the border needs **3:1** against the background. Placeholder text is still text and needs **4.5:1**. Test the label on its fill — dark text on bright brand colors. "Gray on gray fails contrast too, so even the label fights you." Ratio range from **1:1 up to 21:1**; "find on your monitor 4.5 and 3."
- Simultaneous contrast: the same gray looks dark on a light background and light on a dark background. Make everything gray except one element — "one color to rule them all." High contrast makes the button pop; a single accent guides the eye; color temperature tells mood; background color sets the mood. White text on dark looks heavier than black text on light — "not 20% bigger, twice."
- Check contrast at pick time, not in review; preview alpha on light and dark before committing; transparency lies on white — a checkerboard tells the truth; use solid grays because transparency changes with every background. Light gray on white sits near **2:1** — darken until the checker passes. Two grays must be identical or at least **15 points of lightness apart**; under **about 10%** a difference looks like an error. Use alpha, not a fixed gray, so the line adapts as the surface lightens.

**Dark mode**

- Pure black isn't dark mode — it's a terminal. Pure black kills depth because nothing sits lower than black and every surface fights for one plane. Start near black; **drop it to 87%**; shadows die on dark, so raise elevation with **lightness** — the higher the surface, the lighter it gets, one step lighter than the surface; use a **1px top border** to lift instead of a shadow; "one pixel of white at 8% alpha reads on any surface"; tint grays; desaturate the brand blue but keep the same hue; full contrast on a dark surface burns after one paragraph; saturated color on a dark surface glows past its edges and outshines content — lighten it; photos glare on dark — dim bright images to **90% brightness**; illustrations get a dark variant, not a filter.
- A window blurs the desktop behind it instead of darkening it; a premium modal blurs the background.

**Color as state**

- Color coding: a background tint alone is not enough — pair a **color shift, an icon, and a message below**. Each alert type needs an icon plus a left border color, because a red border alone is invisible to **12% of users**. Status = a small icon plus one word, not a colored pill; a verb on a pill looks like a button and people click it. Label the state, not the action. A red line marks danger, green online — an accounting badge and a status dot are not the same object. Red is a budget: spend it on destruction only; green = success/confirm, amber = warning, red = danger. A flash of loading state is worse than a slight delay. Never fake a payment or transfer.
- Status column: four hues, a 12% tint, one icon per status, state not verb, size that never beats the name; check/clock/cross = paid/failed/active; "never pay or retry"; keep badges **20–22px tall**, never shouting louder than the name.
- Bars compare length, so the axis goes to zero and the gap shrinks; five plans with five bright colors means nothing stands out — make the pro plan teal and the rest gray; gray must be pale enough never to be mistaken for content. One flat accent makes color meaningful again. "Color never fills a card, so 20 projects still look calm."
- User identity color hashed from their ID: same person, same color, every session/screen, forever — no random palette; a card glows in its owner's color and locks so two people cannot corrupt one shape; "generate the background color from the name itself."
- A ring needs **2px, an offset, and contrast on every background**; the ring needs **3:1** against the background; "the hover asks about the pointer"; pointer events are dead on a disabled element. "One delight beats five neutral interactions."

### 2.5 UI geometry, surfaces & depth

**Corners**

- Rounded corners feel friendly and signal safety — sharp corners trigger the amygdala's threat response (thorns, claws, teeth). Border radius softens edges. Radius follows size: small **4**, medium **8**; 16px corners plus a drop shadow on everything is an AI tell. Hairline borders and tighter radius on smaller parts.
- Nested elements sharing the same radius create pinched corners; inner radius = outer radius minus padding (and minus borders); the inner corner bulges otherwise; make corners concentric; a chip in a modal should not share a corner; "inherit the radius in the corner's pinch" (garbled — §4). "Full radius isn't a number, it's a shape." On a card, corners can swallow content.
- A card knows its background: border on white, shadow on tinted, flat inside a panel; on white a shadow barely reads; on gray a border is noise; elevation becomes surface tint; shadows only on what opens above the page; "hover changes the surface value, not the elevation"; flat surfaces look engineered, shadows look decorated. "Cards are a system: border, shadow, or flat." Never nest cards — a card in a card is a box in a box; make the inner one flat; dividers do the grouping. A clickable card is clickable everywhere; two buttons inside means it is a panel, not a card; hover lifts the whole thing.

**Shadows and elevation**

- Three layers make depth: a tight contact shadow at the base, a soft elevation glow behind, and a subtle perspective shift that tricks the brain into seeing real depth. The shadow becomes part of the design, not an afterthought. One light source: every shadow falls the same way; positive Y offset, 0 X offset — "nothing looks lit by two suns." Higher elements get farther, softer shadows with steady opacity; stack two layers — a tight contact and a soft ambient; negative spread on the soft layer trims side halo. Stop using one shadow; stop using one-size-fits-all black at **25% opacity** — "the mud disappears" when you tint the shadow with the background hue at **around 8%**; "one pixel down with two of blur for contact"; a wide soft second layer. Elevation is a scale: one shadow token per level, no component custom values; raise with a lighter surface and a 1px top border instead. A drag preview lifts with a shadow and a **3-degree tilt**; size, position, and corners interpolate; the border does not jump.
- "Four layers in every single state is designed"; "every layer is just tokens." Token 4 = radius, Token 5 = shadows. "The border, the label, the icon, all turn it once."

**Icons and hit areas**

- A **20px icon** passes design review but misses the thumb — pad the hit area and keep the icon small. Tap targets need **44px**. A generic icon is the last resort, never a broken square; screen readers hear nothing when an icon quietly changes, so give each status its own icon and put a word under every icon. A pencil on hover plus a soft background tint signals editability; with no signal users file tickets to change a title. "Editorable text has to whisper it" (flagged).
- Icon libraries: Lucide is the shadcn default, **2px stroke, 1,500 icons**, which is why apps look alike; Heroicons (Tailwind team) gives outline, solid, mini, about **300 icons**; Tabler has over **5,000 icons**, the widest; plus the one with a forklift and the editorial one. One icon set, one stroke, three sizes — **16, 20, or 24** — picked from the text; grid **24px** with **20px live area** measured on the outer edge of the stroke; one stroke width **2px** with round caps and joins; even stroke, whole coordinates, edges land on pixels and stay sharp. "20 cards never turn into a wall of icons."

**Badges and notifications**

- A ring around the avatar shows who is online. Notification dots are a system: one unread = a single dot; **200** unread = **99+**; the cap keeps the shape stable; the badge pins to the top corner and the icon never moves whether it shows one digit or three. A dot says something changed; a number says how much — showing both is noise. The badge clears the second you open the view; a badge that lingers after you look trains people to ignore it. "When the count climbs it ticks up, it never resets to zero on screen" (flagged as odd). For a KPI use a named period, tabular digits, and a spark line instead of a badge.
- "A card looks cheap" is not about colors or font — it is the text and the line height; "instantly it feels more intentional, more premium."

**Other geometry micro-rules**

- "Preview and selection are two different layers"; "fill everything left of the thumb"; "don't flag an error on the first keystroke"; "stacked filters trap people in a corner"; "match the model to the blast radius"; "the border made transparent"; "AI ships database-shaped interfaces"; "saved, it wasn't — your Wi-Fi died midword; nothing saves on every keystroke"; "the full round trip"; "drop the solid fill"; "a field you can't see won't get clicked — put errors under the field with an icon"; autocomplete for email/one-time-code lets the keyboard and autofill do half the work.
- Badge on every card = badge on none. "Four layers in every state"; "the icon never swaps so the eye stays put"; "Skip stays in the same corner on every step, so you can leave whenever you want."

### 2.6 Interaction states & feedback

**Immediate feedback / optimistic behavior**

- When you tap a button, you need to know it worked — don't wait for the server; show success immediately. Click "like" and show it instantly; "optimistic isn't ignoring errors, it's betting on success." The button disables itself the instant it is tapped; on success morph the spinner into a check; on error snap back and say why, right on the button. During a request the button holds focus, shows a spinner, and reports busy; re-enable only after the real request resolves — not on a timer, not on a guess. Guard the handler in your own code, hand the server a real idempotency key; disabling the UI is not enough. "Prevent double tap on your critical submit button." A slow network should not let you buy a second time.
- Instant feedback is a front-end job; client input is never trusted — the back end validates everything again, since anyone can forge a request. One intent, one request; six things happen before the spinner stops: JSON payload/headers/token → server validates → business logic (stock, price, charge) → DB writes → all commit or none (atomicity) → response 200 with the server-created order ID → spinner stops, UI repaints with server truth, not a guess. A like/favorite/rename should not earn a spinner; a payment does.
- "The text updates on screen while the request is still flying." Stop making users wait: update on tap, change the screen on tap, then send the request.
- Mark new items as pending at **60% opacity** until the server confirms — subtle enough to ignore, clear enough to notice if it sticks. Real pending states are for payments, transfers, deletes you cannot undo; the rest get optimistic UI. If the server fails: roll back, keep the draft, say why; a green check inside the field, not a toast. "Silence equals anxiety."
- A pasted six-digit code fills the boxes automatically; the user taps nothing; offered Resend is locked behind a 30-second timer; wrong code shakes, clears, refocuses box one. Track one string across six slots, not six states; the right code locks every box in green; never a silent fail. "Announce copied out loud through a live region — silent success is still a failure for someone." "One click, one check mark. You pasted absolutely nothing" — change the feedback, not the check mark.

**The complete state list**

- UI components must ship every state: **default, hover, active, focus, disabled**. Forms have **six states** (most apps ship two): **1 default, 2 focus, 3 error, 4 success, 5 disabled, 6 loading** (spinner inside input disabled). Spec every state before writing code: **loading, empty, error, success, offline, partial**. A pill is a state machine: **typing, saving, saved, offline, error**. A chip lives in three states: **idle, active, disabled**. "The component your users touch most is probably the one that looks cheapest."
- Disabled and loading are different states: a disabled button drops out of the tab order, so keep the button live and say why — "a disabled button says why"; a disabled control gets a tooltip explaining it; "click the gray button, nothing — nothing tells you why." If a feature was refused, the reminder toggle stays visible but disabled with a link to settings so the feature is never a dead end.
- "Three screens, three blues, three button styles" is a tell — one color (e.g., indigo) for the selected row and the primary button; two equal buttons split the click, so make one primary and the second a text link with an arrow; one primary button per screen; "cancel goes ghost, so the eye knows where to land"; gradient buttons on all three is the AI signature. "Every action shows its shortcut."
- "No change handler, no error state in React" vs "form has user invalid" — use the browser/user-invalid state rather than custom state noise (flag in §4).

**Empty, error, success**

- Empty state is the first impression and the best onboarding moment; sound human, like a product, not a log file; every empty state needs a primary action, not Refresh. **Four kinds of empty**: first run is different from no results; error is different from filtered out. A blank screen tells users nothing is wrong — "an empty inbox isn't a blank screen, it's your best chance to teach the first action." Users open with a checklist of three tasks, one already ticked; a successful onboarding shows one or two items unchecked — the incomplete state pulls them back. "Users need to feel the end is close." A 30% bar on a marketing email is friction, not motivation — use progress on outcomes, not chores.
- Every error needs a way out — "a good error is a detour sign, not a dead end": "That email's taken, want to log in?" Retry, refresh, contact us. "Don't show a 500 modal for a typo." Error states: inline for recoverable, toast for transient, modal only when nothing else works; most apps overuse modals. "Bad empty states lose users at the worst moment"; "a dead end is the worst experience you can ship."
- Inline validation kills **80% of errors** before they happen. Error timing: validate **on blur** — never flag on the first keystroke, never validate while typing (it punishes midword); once a field is wrong, switch that one to live validation and clear the error the instant it is fixed — do not make them submit again to find out they are forgiven. A green check is feedback too; silence after effort feels like the form is judging them. Red means "done and wrong," not unfinished. Never reject a value you could clean yourself (e.g., a pasted number full of dashes) — store raw digits underneath; the mask is for humans, the value is for code. Smart fields keep the caret where the finger left it masked dots cause typos, so give an eye toggle and never block paste. "Three things: a green check inside the field, not a toast."
- Error copy: name the problem and walk away is wrong — "invalid input helps no one"; instead say what happens next. "Write like a person, not a server" — no "operation failed," no "invalid entry." A vague success feels like a maybe; "success tells you nothing"; every success screen offers the next action — a check mark with no button is a dead end; success is not the end. Say what happened with specifics — "Invoice sent to Northwind Labs, due October 12th." Dismissal follows stakes; leave one open loop — track the payment, share the report, invite the team — a finished task with a thread to pull brings people back. Confetti on every save trains people to ignore it — save it for the first invoice paid; "rare joy lands, constant joy is noise"; "celebration scales with rarity."
- Strength meter: "strength is entropy, not checkboxes — length beats symbols, rules revealed after submit"; a live ratio badge flips red to green; an "8-character, one-symbol" password that passes every rule cracks in two hours; "Capital P at signs 0" (flag). "A red bar says weak, a growing bar says almost" — strength meters coach in real time; errors only punish after the fact. Show the checklist while they type, each requirement ticking live, green before they hit the button.

**Focus, keyboard, navigation**

- "Press tab, where does focus go? `outline: none` is not a style choice, it's a lawsuit." "Never ship `outline: none`." `focus-visible` tells mouse users (no ring on click) from keyboard users (ring on Tab); both sides win. **Focus ring and active state never share a color.** The focus ring must stay visible; "visible focus ring, area announces the state change — skip these and it's a fake button." Keyboard navigation is not optional; most apps ship a soft blue glow that fails accessibility — ship a better one: **2px ring in the accent color with an offset**, usable on every background. "Keyboard users skip past it and screen readers stay quiet."
- Focus follows the DOM and DOM order must match visual order. A modal opens: focus locks inside, Tab cycles and wraps, Escape closes and hands focus back to the button that opened it. **40 links** stand between Tab and content — a skip link jumps past all of them in one press, invisible until focused, first element on the page. Tab moves to the next focusable group. Arrow keys navigate results; arrows move between tabs; Home jumps first/End jumps last; Enter selects; Escape closes/cancels; "press D, land on duplicate"; Escape closes one level, not the whole thing. "One shortcut per action, the same everywhere"; every menu row shows its keys right-aligned; tooltips appear after **500ms** and repeat the same keys; after **3 mouse uses**, one quiet tip, never on the first. "Power users never scroll, they search": Command-K opens search-driven navigation; CMDK opens a second palette on the selected row with copy/paste/pin.
- "Focus jumps to the first one"; "the whole row is the target, at least 44px tall"; "tap targets need 44px."
- A tooltip is a hint, not documentation: correct arrow, hover state, minimum **44px** click target, close button, swipe on mobile, pause on hover; tail connects tooltip to trigger; a tooltip cut off by the screen is worse than none; one sends maximum; dismiss on mouseleave, Escape, focusout, tap outside; a sticky tooltip traps the user. "Pass three tooltips, people stop reading and tap through until it ends."

**Hover on desktop vs touch**

- Hover the card, actions appear; tap it, nothing — the first tap becomes a hover and the actions freeze there, staying lit until the user taps elsewhere. Anything hidden behind hover has gone on mobile. Hover reveals extras, never the primary action. Touch has no hover, so the browser fakes one; pair hover with `@media (pointer: coarse)` when targets need to grow. "Mobile has no right click — a long press opens the same actions as the bottom sheet." Desktop gets a chevron button, touch gets a kebab.
- Hover paints a preview, click once for start, click again for end (date range); hover fills the stars before you click, but mixing preview styles makes the value flicker on every hover. "Under the cursor, a few starting points wait"; "hover a zone, fill highlight — no preview equals blind drop"; "a pencil on hover, a soft background tint."

**Buttons, toggles, selection, destructive actions**

- Buttons, links, key numbers get emphasis; everything else stays neutral. Make buttons bigger and put them closer to where users already are — primary action within thumb reach raises tap rate from **12% to 34%**. "Create workspace," not "Submit"; the label says the action and is the last thing read before committing — "Create my free account" as a promise. A next button forces a decision. "Big confirm button at the bottom"; "cancel sits at the bottom as a plain text link."
- Checkbox / switch / radio: only one matches what it does. A switch acts the moment you flip it — no save button behind it. A checkbox means nothing until the user presses save. Radio buttons pick one of a few and need no click to reveal; one tap switches the view and every option stays one tap away. Group by task, hide advanced behind one click; one input finds any setting buried three levels deep. A parent checkbox has three states: all children on = checked, none on = empty, a mix = dash; clicking the dash turns every child on; tapping the text in the box toggles.
- The owner row stays locked so nobody removes the last owner; "make copy link the primary button"; "never as a button on every line"; "put the seat count right next to the invite button"; "the result count sits on the button and updates as you change a filter."
- Destructive actions are a design language: deletion is a state, not an event; friction belongs where there is no way back. Destructive buttons never sit where Confirm lives — muscle memory clicks primary spots blind; a red Log out button cries wolf so delete looks routine. Move delete away and autopilot cannot reach it; "GitHub buries deletion in a danger zone"; "deleting means typing the name first"; "name the action — delete project / keep project — the verb is the warning"; "time is the last line of defense"; "always leave an exit." Add an undo for destructive actions. A short pull reveals buttons with a pause and a choice; buttons half-revealed then settle back. "One misclick from disaster." "Raise it with lightness" etc.
- "A card is clickable everywhere; two buttons inside means it's a panel"; success is a system; "the rest stays sans so each card reads like a sentence"; "every other control stays ghost, so your eye finds the next action without hunting."
- Number formatting: a thousand becomes **1K**, a million becomes **1M**, full precision on hover; relative time for recent ("two hours ago"), absolute for old ("1432 means nothing to a human"); "no time on every bubble — a date when the date changes, exact time only on hover"; "search by name, SKU or brand tells everything" vs "Search tells nothing"; "hidden isn't deleted"; "identity fields get a save bar and a cancel"; "every change setting shows a dot and a reset"; "match the mode to the cost of a typo" — Airtable makes every cell editable, Docs make you ask; more power means more accidents.
- "Enter commits, Escape cancels — everyone agrees"; "one click, one check mark"; "the swap keeps every pixel in place — one jump in the illusion collapses"; "blur as the fight" (flag).

### 2.7 Loading, speed & perception

- Perception is reality: the brain registers instant feedback as speed; same loading time, completely different feeling. Spinner says "wait"; skeleton says "here's what's coming" — the brain starts predicting, turning anxiety into anticipation. "Your brain hates waiting but it loves predicting." Match the skeleton to the actual content; the closer the preview, the faster it feels; shorthand shapes — circle for avatar, short bar for name, long lines for text. Shimmer direction left to right.
- Loading is a system: skeleton **when you know the shape**; not for everything; stop using spinners — show the shape instead. Spinner is for short waits **under 3 seconds**, for unknown durations, just to say something is happening — **never for full page loads**. "Under 300ms, show nothing." Progress bar when you know the percentage — file uploads, installs, anything over **3 seconds**; a progress bar starts fast and slows down at the end so it feels faster; honest progress lets the user decide wait or walk away; "show percent, show time left" — a spinner hides the truth; an arc reads faster than any number; a "bear track" gives no sense of progress; "start fast, slow down at the end." "One forgotten equals one perceived bug."
- Optimistic UI is the promo: likes, saves, bookmarks, mutations that succeed **99% of the time** — show the result instantly and roll back only if it fails; "the fast one rolls back," the slow one waits for the server before anything moves, same network. Fast enough to feel instant, slow enough to feel smooth; "faster feels broken, slower feels heavy"; exits are faster than entrances — don't make them wait; anything slower feels laggy, not responsive; "fast enough not to annoy."
- "Fast apps cheat: repaint instantly, reconcile later"; "assume the happy path, render it now, and reconcile when the server replies — 99% of the time it was right anyway." Money is not optimistic: never fake a payment or a transfer; show the truth even if the truth is a spinner.
- Offline: save optimistically; every edit joins a local queue and a badge counts what's waiting; retry quietly in the background; queued taps stay offline; reconnect and the queue drains oldest first. "The file left your screen, not the database — a deleted flag, 30 days in trash, then gone for real"; one tap resumes an upload; an upload dying at 90% must never make them start over — inline retry keeps the file loaded; each file gets its own progress and its own retry; 10 files at once and one failure never blocks the other nine; show visual proof the right file was received. "A tap should never show a spinner."
- Level up: don't wait at all. Instant hierarchy, instant frosted glass; group by function — navigation, actions, settings — instantly scannable. "Show the logo the instant it's known." A checklist with two stories left unwatched and one lesson left to complete uses incomplete progress; "everything has a progress indicator" (loss aversion). "Instant tooltips fire every time a cursor passes by."
- "Same network, one just stopped waiting"; "you're not buying speed"; "waiting, previewing, anticipating"; "spinners make users wait, skeletons make them anticipate" (caption). "Search 70 million songs instantly" is the algorithm-explainer context.

### 2.8 Hierarchy, attention & clarity

- One clear visual hierarchy: weight alone creates a reading order — five rules; "hierarchy you can feel." **4 plus 8 gives content hierarchy**; then build a primary scale. One primary metric big, three secondary small. Three text colors (primary, secondary, muted) do more than ten sizes; color ranks inside a line. Size and weight together carry hierarchy; two sizes one pixel apart do not read as hierarchy. "The invoice ID moves to the end because users scan by date first"; "build the hierarchy from size and weight — the shop name, the next repair, the time slot." "Purple signals trust."
- "Rule 1: size — the eye goes to the biggest element first"; "the clearer the hierarchy"; "white space is the most underrated tool in design." Accessibility and hierarchy: never use a hamburger for primary navigation, never for new users; new users never find hidden menus alone — one hint and the pattern is learned for good; persistent and collapsible, never hidden behind a click; studies show **40% fewer users click hidden menus**. "Center blocks what users are actually doing" (flagged wording). Search becomes the primary action.
- "Three signals say I'm holding this; no signal" — three signals before the drop. "The ring is the confirmation." "Are you sure? Name the action." Five nav patterns: pick wrong and lose users; beyond **five** users cannot parse what is there; most users won't recall them. "Everything else has a specific job"; don't ship breadcrumbs in a flat structure — they confuse more than help. Breadcrumbs only when hierarchy is deeper than two levels.

### 2.9 Responsive, mobile & touch

- Average person spends **seven hours a day** on a phone. Mobile nav puts the most important action at the top while the thumb is at the bottom — put the primary action within thumb reach, keep the thumb low so it never travels to the top; one task, nothing else competes for the thumb. Tab bar mobile only with **3 to 5 top-level destinations max**, always visible and thumb-reachable; mobile = tabs, desktop = sidebar; hamburger = mobile only, secondary content/settings; "mobile is not a popover"; on mobile tabs collapse; "never just scale down the desktop version — content never cuts."
- Touch gets **44px targets**, the rule only applies to touch; touchscreens start comfortable, mice start compact; a mouse keeps the dense layout. "A thumb misses small buttons." Keep **16px padding on each side** so lines never touch the edge; under **16px input text Safari zooms the page** and iOS zooms on focus — use **16px on phones** with `inputmode` forcing the number pad and let the phone autofill the texted code; the bottom bar must clear the home indicator / safe area, with room under the content. On a **375px phone, five things break** (caption); a drop-down hitting the viewport bottom opens upward.
- Tables: do not shrink a table on a phone — restructure it: under **640px each row becomes a card**; keep only key columns; shrink big figures on phones while a mouse keeps one line; "name left, amount right, status and due date underneath; one slot for the amount, top right, tabular figures"; sorting moves to a control; hidden isn't deleted; two fields expanded in place; desktop side panel shows the same table, cards too. "Ten chips never fit a phone" — collapse to a vertical label with the account; the list stays readable next to it. "40 settings in one list reads like a phone book" — group by task; guard with an immediate query, not a device sniff; a tablet with a mouse still gets the full treatment.
- "No room below it flips up; no room right mirrors left"; "hover works on your laptop but is dead on mobile"; "a no on the Apple system dialog means the app can never ask again" — guard it with immediate query and ask only right after the user asks for the feature; "your app gets one real shot at Allow." "Camera prompt waits until you tap Scan; each request comes alone, right after you ask." "Gone on a phone in the sun" (low contrast).
- Gestures: hold to record, slide to cancel; swipe right = safe/archive, left = destructive — "swap the sides and muscle memory deletes the wrong email"; every swipe hides two thresholds — short pull reveals buttons and a pause/choice, pull further crosses the commit line; full swipe deletes in one motion; release early and nothing dies; "gestures are invisible" so show thresholds. Pull-to-refresh fires past a threshold, never before — let go too soon and nothing loads; don't lock the scroll while the reload runs, keep the list alive underneath.
- "Sheet docks to the bottom; sheet never sits at a random height; never stack two sheets; one sheet, one swipe to leave; on desktop the sheet turns into a side drawer or becomes a page; a full record gets a bottom sheet — never a new page for a glance; peak / half / full: peak shows a summary, full takes over for long content, let go between two, slow drag must cross the halfway line, maximum **40% of the screen**." "Full-screen sheet covers the page" for a search pill. "Bottom sheet over five" (flag).

### 2.10 Accessibility & legibility

- Keyboard navigation is not optional. Mouse users never asked for a focus ring; keyboard users cannot work without one. Ship a better ring than the default soft blue glow: 2px, accent, offset, contrast on every background. `outline: none` is a lawsuit; use `:focus-visible` so click has no ring and Tab does. Focus ring and active state never share a color. A visible focus ring plus a live-region state announcement are what make a real button — skip them and it is a fake button. Real switches work without a mouse. A skip link is invisible until focused, first element on the page; keyboard users otherwise skip past the target and screen readers stay quiet. "Every user deserves access."
- Contrast: body **4.5:1**, large (24px or 19px bold) **3:1**, borders that mark fields **3:1**, icons **3:1**, placeholders and captions **4.5:1**. Range **1:1 to 21:1**; two grays identical or at least 15 points of lightness apart; under about 10% a difference looks like an error. "Test the label on its fill"; text on artwork needs a dark scrim checked at the brightest spot. "Gray on gray fails contrast too, so even the label fights you."
- "Hides intent without hiding the field from screen readers" (floating-label pattern, flagged: the corpus also says labels must sit outside the field and never vanish). "Screen readers hear nothing when an icon quietly changes." "Copy announcements through a live region." "Same font, same size, same padding" and "two sizes one pixel apart don't read as hierarchy" are legibility rules.

### 2.11 Documents, wireframes & composition

- Start from a gray wireframe; five tokens turn a gray wireframe into a real screen. "No paper, no computer." Blue glow in a fintech dashboard tricks the brain into thinking the page already loaded. "A tooltip is a hint, not documentation." "Apply to landing pages." "Spreadsheets discard." "Same numbers, squish the chart flat and the trend dies" — keep aspect ratios honest. Page Up jumps a month, Shift+Page Up jumps a year; calendar scrolls vertically with today at the top.
- Charts: pie charts break past **five slices**; a chart with **12 customers becomes spaghetti** — once a chart passes five series, consolidate; label the line directly and drop the legend; heavy grid lines, 3D bars, and drop shadows are noise; bar charts must start at zero — "the signup bars start at 90 so a small gain looks three times bigger"; bars compare length, lines show change over time, the eye cannot rank angles; categorical for groups, sequential for scale, diverging for above/below; "every pixel should be data"; aim for slopes near **45 degrees**, where the eye reads change best; "a short note on the peak says launch day, so nobody has to ask"; "you see what changed without opening anything instead of a vanity chart." "Every other row screams" is the stripes rule. "Star rating is lying": a **4.4 average is not five full stars** — render the real fraction with a clipped half star; pair discrete stars with a continuous ring — stars to rate, a ring to summarize.
- Sheets and modals: one action → modal / bottom sheet / side drawer, only one fits; a modal hides it behind a scrim, a sheet keeps the page visible; need the order while editing the address → side drawer; deleting the account → modal; "that is the whole decision." Never stack two sheets; one sheet, one swipe to leave; "the whole document reacts to one open modal" via `:has()`; "scroll locks — the dialog itself does nothing; close it and everything comes back; no cleanup effect" (CSS `:has()` pattern). "A card becomes a page" with `view-transition-name`; "multi-page site, no framework, same morph"; `@view-transition { navigation: auto; }` on both pages; "one `startViewTransition()` call wraps the DOM update in an SPA"; "it works across real page loads too."
- Composition/process rules: "ask who uses this page and what's the worst mistake they could make." "Most of this page is harmless, the bottom deletes everything." "Move those actions into the card, a swipe, or a bottom sheet." "Commit to open or shut; while dragging, drop an invisible overlay over the whole page." "Your SPA resets scroll to zero on every route change — save scroll position per history entry, offset by header height." "Infinite scroll pushes the footer one step further, forever." "Link in bio, save this for your next dashboard."
- Print/wireframe composition rules traceable to the corpus: gray wireframe first; a printed tide table gives the system — cool paper, chart blue, plum alerts, **no red anywhere**; "same defaults for your app" every screen on one system; "one file at the root that every other skill reads"; "four layers in every state"; "one source of truth"; "build once, use everywhere"; "not just the happy path." A payment "gets a page that stays, with a receipt and an email" — durable record, not a toast. "Near twins look like a printing fault."

### 2.12 Systems, algorithms & explainers

- Shortest-path algorithm in **0.3 seconds**: BFS explores every direction layer by layer "like a wave" and always finds the shortest path; A* estimates distance to the goal; BFS checks everywhere, A* is guided — same path, fewer steps; "that's the power of heuristics." Dijkstra: every city is a node, start at A, set every other distance to infinity, pick the cheapest unvisited node, mark it visited, repeat until every node is settled, shortest path emerges; invented in **20 minutes** at a cafe. "Every road has a cost, check each neighbor — this is relaxation — locked in forever, guaranteed optimal." Maze generation: start at any cell, pick a random neighbor, break the wall, move there, repeat; green explores randomly, purple backtracks when stuck; every cell visited exactly once, no loops, one path between any two cells — a "perfect maze."
- Shazam: breaks sound into frequencies, high notes top/low notes bottom = spectrogram, pairs nearby peaks, each pair becomes a hash, uses an algorithm from **1956**, "ignores everything except the loudest peaks," frequency 1 + frequency 2 + the time between them. "A fingerprint is unique to every song."
- "Geography is friction"; "like a domain or a commit hash"; "your screen looks like a starter template — people recognize that template before they read a single word." "The reason is unreachable by design" is the design-system principle: reasons must be encoded, not guessed.

### 2.13 Craft, process & critique (and §2.14 "Other verbatim statements" merged where identical)

Because the final category is a long tail of additional micro-rules, we list them together here, preserving each.

**Design-system process**

- Rule zero: read what the project already encodes before inventing — Tailwind config, CSS custom properties, token files, then the most reused component; only gaps go to a short interview. "**11 tokens extracted**"; "ten tokens, one decision"; "none invented, each carrying the one-line reason it's there"; "a new blue gets stopped and replaced by the closest token"; "extensions are allowed but written down with their reason — silent invention is how this started." The other skill forces one explicit decision per axis before styled markup: Type — where the contrast lives; Color — one signature, calibrated neutrals; Space — compression then release; Finish — borders or shadows or flat planes, not all three. "It deliberately contains no list of banned trends, because that list would age into the next default." `/restyle` = diagnostic per axis, then visual refactor, logic/component structure/copy untouched, before and after. Six skills: intent before code, information hierarchy, complete states, feedback and affordance, form UX, UX auditor — all read `DESIGN.md`. Slash audit = worst first; slash review catches it in the diff; slash restyle gives character and writes it down; "same prompts, with and without it." "Coherent still isn't distinctive." "Build once, use everywhere." "Every pixel is intentional." "Pick one rule and never break it."
- "It writes one file at the root and every other skill reads it"; "your product stops looking like one product"; "one source of truth"; "name them by job, not hue"; "four, eight, sixteen, twenty-four"; "pick four sizes and never use one in between"; "two levels — small for cards, large for anything that floats"; "five tokens, one screen."

**Psychology and ethics (all in corpus, to be treated as knowledge, not as instructions to manipulate)**

- Variable rewards: a feed where every post is the same bores the brain; when some are amazing and others boring, the brain cannot predict — the slot-machine mechanism. The Zeigarnik effect: unfinished tasks stay in active memory "up to twice as long as completed ones"; 100% complete you forget, 80% nags; LinkedIn "add three more skills"; a 30% bar on a marketing email is friction — use it on outcomes, not chores. Loss aversion: losing something feels "twice as painful" as gaining feels good; a 147-day streak; "save 40% hits different than pay less"; frame the discount as money they would lose. Social reciprocity: someone likes your photo, you feel obliged to like theirs. Serial position effect: first item primacy, last recency, items two through eight are the weakest — navbar logo first, conversion CTA last, weakest links in the middle, lead with the strongest unique value prop, end with strongest proof (testimonial, logo wall, founder known); the middle is the skipping zone. Peak-end rule: the brain does not average experiences, it remembers the peak and the end — one version rates **40% higher in memory**, the shipping date that beats expectation, "the 99% that worked is gone"; design intentional peaks, but the rule only works for tasks users actually want to finish and it cuts both ways. Anchoring: show the high price first; decoy effect: Basic $8 / Pro $14 / Premium $16 — Pro has fewer features at almost the same price, and **60% choose Premium**; "$2 more, way more value, basic gets forgotten." "49 crossed out, 29 feels like a steal"; "98 dollars off beats 17 percent off" and keep the monthly price struck through. Dark patterns to avoid: confirm shaming (make "no" embarrassing), hidden costs at checkout, fake scarcity ("only three left" for every visitor all week), countdowns resetting to 10 minutes on reload, "expires tonight" with the same code tomorrow — EU law requires the old price to be the lowest from the prior period and bans fake countdowns. "Every single CSS property was a psychological decision" — every notification is a hook; autoplay removes the pause; infinite scroll removes the end; pull-to-refresh is a slot-machine lever; "zero pause, zero decision, zero exit."
- "Disney knew this in 1937"; "Rudolf Arnheim mapped it in 1954"; "Robin Williams put it in 1994"; "the irradiation illusion"; "Fitts's law — time to reach a target depends on distance and size." "Evolution taught you to fear sharp things."

**Search, filters, date/time, lists**

- Search is a system with five parts, most apps skip them: search by name/SKU/brand so friction drops to zero; "search tells nothing" vs specificity; three results beat ten; Enter selects, Escape closes; zero results must not be a dead end — suggest alternatives, popular searches, category jumps; recent searches load on focus; autocomplete ranks results by clicks, not alphabet; each option shows a category badge; power users never scroll, they search; "typing Clip and results from last time are already on-screen."
- Date presets cover 90% of cases: today, yesterday, last seven days, last 30 days, last quarter, plus a custom range; show two months side by side; ranges cross months; Enter validates, Escape kills; calendar scrolls vertically, today at top; "same date — six clicks or one"; hover paints a preview, click once for start, click again for end; "don't make users click Next four times for three months on widescreens"; validate inside the step, not at the end — a wrong email on step one should not surface as a service error on step four; block Next when invalid, inline red beats final-screen rejection; group fields by context, not count: personal, shipping, payment, review, each step its own screen; random splits feel arbitrary; "save state on every step change — back preserves data, refresh too"; "lose the form once, lose the user forever."
- Tabs: eight tabs on one screen → scroll horizontally; Home jumps first, End jumps last; segmented control under five / "two to four exclusive options that must stay in view" (daily/weekly/monthly side by side); "stop letting your tabs jump"; arrows move between tabs; "most apps skip it and show the parent empty." Tooltips after 500ms; "one sends maximum."
- Filters: update the result count the moment a chip flips; "wrap into a wall buries the results"; filters out of sight get forgotten — keep active ones pinned on top; "users should see why the list shrank"; "if active looks idle, the filter feels broken"; "part with accounts so they know what it wipes"; stacked filters trap people in a corner; "filtering beats scrolling every single time"; "past 10 items, add search; above 100 items, virtualize the list."
- Notifications: a system — new message → toast, server degraded → banner, card declined → modal, three unread comments → batch; a banner takes the full top; a modal blocks everything; a batch just sits there quietly until cleared; modals demand a choice before anything moves; three toasts "breathe in a stack," three modals are a train wreck; "never by habit"; "add an undo for destructive actions"; "notification badge is a system" with dot/number rules from §2.5.

**Editors, tables, uploads, AI/agents**

- Inline editing: click the title, it becomes an input, nothing moves; Notion saves on click away; identity fields get a save bar and Cancel; every cell editable (Airtable) vs "Docs make you ask"; more power means more accidents — match the mode to the cost of a typo; "blur as the fight" (flag); "last right wins means someone's hour disappears — merge the changes or warn, never overwrite in silence"; "rebuilt live, one command"; "if the server fails, roll back, keep the draft, say why."
- Dropping a file uploads right there, no modal; "the toolbar stays right where it is"; a drop zone has to answer back; hover a column → insertion line; "hover a zone, fill highlight — no preview equals blind drop"; "visual proof you received the right file"; a "1 to 1 drag feels cheap — weight sells it"; at the threshold the stretch indicator hands off to a spinner; "pull past the threshold and the rubber band overshoots then settles back into place — a hard stop feels broken."
- Tables/folders: "which three? Not the leftmost — the ID leaves first"; "stack instead"; "name left, amount right, status and due date underneath"; "cards kill comparison — amounts drift under names, nothing lines up; one slot for the amount, top right, every card tabular figures"; "March 4th alone means nothing" (flag); "hidden isn't deleted"; "two fields expanded in place"; "same table in a desktop side panel — cards too — six moves done"; "reorder a list: give every item its own unique ID"; "sort, filter, delete"; "Chrome and Safari ship it today, nothing breaks — four morphs, one CSS property"; "one line of CSS, the whole card reacts to its own checkbox — the parent selector"; "for 20 years CSS only looked down and forward, now it looks up"; "app has a side → render a sidebar, not a boolean prop"; "a fifth arrives, all of them tighten — a container query in CSS, no counting in JavaScript." "Six CSS one-liners that replace JS: smooth scroll, dark mode, text truncation, sticky headers, scroll snap, system accent colors"; "CSS 2026 features: Container Queries, `:has()`, Subgrid, View Transitions, native CSS nesting, `text-wrap: balance`, Anchor Positioning — most replace entire JS libraries"; "five CSS mistakes: `height:100%` without parent height, `margin-bottom` on every element, media queries for every breakpoint, `z-index: 9999` wars, centering with `position:absolute` — the fix is `@layer` for specificity control."
- Text overflow: "your ellipsis never fires — set `min-width: 0` on the child that should shrink"; "a file name is its extension, an email is its domain — truncate the middle so both ends survive"; "one long URL blows out the whole card — `overflow-wrap: anywhere` gives permission to break"; "live numbers make the road twitch — dead still"; "right-align numbers, left-align text"; "pro numbers line up, amateur numbers dance — the eye compares magnitude by the last digit."
- Debug/edge rules: "on an insecure origin the clipboard call fails without a word — fall back to a copy command"; "switch to a sortable table" (when a UI implies sorting); "the camera prompt waits until you tap scan"; "a support team deletes the wrong account" → quarantine; "save the scroll position for each history entry"; "after a short pause it springs open" (voice UI); "a stop button replaces the gesture so nothing ends by accident"; "the waveform goes flat when muted"; "the bubble shows the length and waveform so he drags to the part he needs."
- Marketing numerals (non-design corpus content, preserved for completeness): UX Engine **2.0** = **8 skills, 2 sub-agents, 4 commands**, "$79 instead of $99 with V2LAUNCH until 7 August," **12 months** of updates, 1.0 customers free; another line says "**6 skills, 2 sub-agents, 3 commands**"; **2.3** ships mobile fixes; **2.4** "reads what your product is about, picks a font that actually loads and a color that means something, writes a DESIGN.md, then keeps every screen on it"; Black Friday **$59 instead of $79 until Monday 30 November (23:59 Paris)** with a **30-day money-back guarantee**; "8 skills running under everything it builds, four commands"; "Figma Make — PRD to prototype in minutes"; "PMs go from PRD to prototype in minutes." "Link in bio" is repeated throughout and is not a design rule.

---

## 3. Exact numeric specification index

Every distinct exact number in the corpus, with meaning and category. (Where the corpus gives variants, each is listed.)

| Number | Meaning | Category |
|---|---|---|
| 1.1 | Line height too tight for body ("suffocating"); valid for big headings | Type / Spacing |
| 1.2 | Modular-scale ratio variant; heading line-height | Type |
| 1.25 | Modular ratio from 16px base; type scale | Type |
| 1.4 → 1.6 | Line-height increase at 75 characters | Type |
| 1.5 | Body line-height; heading ≥1.5× body | Type |
| 1.618 | Golden ratio for type and spacing; 13/21/34; 68 display | Type / Spacing / Craft |
| 1.6 | "Breathe at 1.6" (spacing/line-height demo) | Craft |
| 2px | Optical nudge up in button; focus ring width; icon stroke | Type / UI geometry / Color |
| 3 weights max | 800/400/300 | Type |
| 2 weights | 400/600 | Type |
| 4 sizes | Display, Heading, Body, Caption/Small | Type |
| 5 sizes max | Collapse of 11 hand-picked sizes | Type |
| 4 or 5 sizes per screen | Enough | Other |
| 8 / 20 / 25 / 31 / 39 | Scale steps at 1.25 from 16 | Type |
| 16 / 26 / 42 | Body / subheading / heading variant | Type |
| 68 | Display size in 1.618 scale | Type / Other |
| 13px, 12px | AI tells / too-small text | Type |
| 13 here, 15 there, 19 | Random spacing reads cheap | Spacing |
| 24px | Tracking-tightens threshold; "large text" threshold | Type / Color |
| 19px bold | Large-text contrast threshold | Type / Color |
| 45–75 characters | Body line length | Type |
| ~65 | Sweet-spot line length | Type / Other |
| 50ch ≈ 70 characters | Capped measure variant | Type |
| 65ch | `max-width` on text, not page | Type |
| 1,400px | Over-wide paragraph | Type |
| 15 points of lightness | Two grays identical or ≥15 apart | Color |
| under 10% | Difference looks like an error | Color |
| 2:1 | Light gray on white | Color |
| 4.5:1 | Body text, placeholders, captions | Type / Color / A11y |
| 3:1 | Large text, field borders, icons, focus ring | Type / Color / A11y |
| 21:1 | Contrast-ratio ceiling | Color / Other |
| 24 / 16, never 18/16 | Heading-to-body ratio | Type / Color |
| 8px | Base spacing unit | Spacing |
| 4px | Base unit variant; 4px grid | Spacing / Type |
| 4, 8, 12, 16, 24, 32, 48, 64 | Spacing scale | Spacing |
| 4, 8, 16, 24, 32, 48 | Spacing scale variant | Spacing |
| 8 / 16 / 32 | Three values per screen | Spacing |
| 8 inside, 24 between | Group spacing | Spacing |
| 32 between sections | Group separation without dividers | Spacing |
| 48px title → 32px air | Padding follows type | Spacing |
| 16px padding, 8px gaps | Card example, then doubled | Spacing |
| 8–12px padding for 16px label | Padding follows type | Type / Spacing |
| 16px list gap | One gap per role | Spacing |
| 16px mobile / 24px desktop gutters | Fixed grid gutters | Spacing |
| 1200px | Container cap | Spacing |
| `minmax(min(100%, 16rem), 1fr)` | Auto-fit card reflow | Spacing |
| 12 columns desktop / 4 mobile | Grid | Spacing |
| 61.8 / 38.2 | Golden-ratio screen split | Spacing |
| 6 / 5 / 12 columns | Table column decisions | Spacing |
| 700px | Needed for six columns | Spacing |
| 640px | Table→card breakpoint | Spacing |
| 375px | Phone width where five things break | Craft |
| 40 / 48 / 56 | Compact / Default / Comfortable row heights | Spacing |
| 44px | Tap target, row height, back link, tooltip target | Interaction / Responsive / A11y |
| 247 rows | Select-all honesty / deletion count | Type |
| 10 seconds | Gmail undo window | Type / Easing |
| 14 days | Deletion cancellation window | Type / Interaction |
| 30 days | Trash retention | Loading |
| 200 results / 3 taps / 12 left | Pagination position/count | Type |
| 10,000 rows / page 500 | Deep pagination | Spacing |
| 500 page links | Do not render | Spacing |
| 32px rows, 1% tracking | Calendar/table detail | Spacing |
| 40 events, 0 overlap, 6 rules | Week view | Spacing |
| 7 columns / 24 rows / 1 hour | Calendar grid | Spacing |
| 1 hour = 60px | Calendar scale | Other |
| 3px stripe | Event/color marker | Other |
| 4 levels deep | Tree depth with guideline | Spacing / Craft |
| 12px grab target (divider 1px) | Resizer hit area | Other |
| 12 outside / 8 padding / 4 inside | Avatar/group spacing | Type |
| 4px inside / 16 between | Avatar group spacing | Type |
| 24 / 32 / 40 | Avatar sizes | Type |
| 16px checkbox | Too small for a thumb | Type / Interaction |
| 16px input text / 44px input height | Text input rules | Type / Interaction |
| Below 16px | Safari iPhone zoom | Type / Responsive |
| 16px mobile side padding | Lines never touch edge | Type / Responsive |
| 12 icons → keep 4 | Toolbar reduction | Type |
| 3–5 tools | Daily-use tools | Interaction |
| 3 fields | Brain reads without effort | Type |
| 12 fields / 4 steps | Chunking | Type |
| 15 minutes | Calendar event/title duration; snap interval | Type / Easing |
| 16 digits / 4 by 4 | Card input grouping | Type |
| 99+ cap / 200 unread | Notification badge | UI geometry |
| 20px icon | Passes review, misses thumb | UI geometry |
| 24px grid / 20px live area / 2px stroke | Icon system | Spacing / UI geometry |
| 16 / 20 / 24 | Icon sizes | UI geometry |
| 1,500 / ~300 / 5,000+ | Lucide / Heroicons / Tabler icon counts | UI geometry |
| 4 / 8 | Radius small / medium | UI geometry |
| 16px corners | AI tell | UI geometry |
| 1px at 8% white / hairline | Border and elevation | UI geometry |
| 25% black shadow | Dirty single-layer shadow | UI geometry / Craft |
| 8% hue tint / 4% accent in neutral | Shadow tint / neutral tint | UI geometry / Other |
| 3-degree tilt | Drag preview | UI geometry |
| 2 layers / 4 layers | Shadow system | UI geometry |
| 60 / 30 / 10 | Neutral / secondary / accent | Color / Other |
| 10% accent | One action per screen | Color / Other |
| 3 elements max | Primary color usage | Color |
| 12% hue tint / 12% users | Status tint / red-border invisibility | Color / UI geometry |
| 6% of users | Cannot distinguish (toast color claim) | Craft |
| 1 in 12 | Cannot tell red from green (conflicting variant) | Type |
| 60 degrees | Hue range for gradients | Color |
| 135 degrees | Premium gradient angle | Type |
| 45 and 90 degrees | Forgettable gradient angles | Other |
| 18% | Color left at RGB midpoint | Color / Easing |
| Chrome 111 / Safari 16.2 / Firefox 127 | OKLCH gradient support | Easing |
| 9 shades | Semantic palette | Color |
| 90% brightness | Dim photos on dark | Color |
| 87% | Near-black surface for dark mode | Other |
| 2 seconds | Hold copy check before fade | Easing |
| 4 seconds | Toast auto-dismiss | Easing |
| 7 | Warnings "hold seven" (ambiguous) | Spacing |
| 3 seconds | Spinner limit; progress threshold | Type / Loading |
| 300ms | Max interaction; show nothing threshold | Easing |
| 200–300ms | Entrances | Easing |
| 150–200ms | Page transitions, modals, panels | Easing |
| 100–300ms | General motion | Easing |
| under 100ms | Feedback animations | Easing |
| 5–800ms | Attention animations (ambiguous) | Easing |
| 80ms | Hover feedback; pause | Easing |
| under 150ms | Transitions; animate in | Easing |
| 150ms | Transitions | Easing |
| 250ms | Toggle knob/shadow/label cross-fade | Easing |
| 50ms | List stagger per item | Easing |
| 30ms | OTP box fill stagger | Easing |
| 400ms | Under this reads as instant | Easing |
| 800ms | Like round trip; typing-silence timer; API answer | Easing / Craft |
| 30 seconds | Resend lockout; last-30-days period | Easing / Other |
| 5 seconds / 10 seconds | Undo grace variants | Easing |
| 300ms of commitment | Hold-to-delete | Easing |
| 10 positions/sec, 60fps | Multiplayer cursors | Easing |
| 3 snap points / 15 minutes / half-way | Snap behavior | Easing |
| 40% of screen | Sheet maximum | Easing / Responsive |
| 20 / 180 | Damping / stiffness | Craft |
| 500ms | Tooltip delay | Craft |
| 3 mouse uses | Quiet shortcut tip threshold | Craft |
| 4 breadcrumb levels | Fold middle past four | Craft |
| 1:1, 4:3, 16:9 | Image ratios | Craft |
| 43.75% | Width lost 16:9→1:1 crop | Craft |
| 8 / 40px gutters | Technical vs editorial | Craft |
| 20 vs 18 / ~11% / ~13% | Circle-equals-square optical sizes (conflicting) | Craft / Other |
| 1/6 width | Play-triangle optical offset | Craft |
| 47 or 48 / 4px | Slider precision; 4px track coin toss | Other |
| 45 degrees | Ideal chart slope | Other |
| 90 | Chart bars must start at zero | Other |
| 5 slices / 5 series | Pie and line-chart limits | Documents |
| 4.4 average | Star-rating fraction | Other |
| 99% / 90% / 80% / 30% / 100% | Optimistic success; presets; Zeigarnik progress | Loading / Other |
| 12% to 34% | Tap rate after thumb placement | Interaction |
| 40% fewer clicks | Hidden menus | Hierarchy |
| 80% of errors | Inline validation prevention | Interaction |
| 60% choose premium | Decoy effect | Type / Craft |
| $8 / $14 / $16 | Basic / Pro / Premium decoy | Type / Craft |
| 49 / 29 / 40% / $98 / 17% / $2 | Pricing psychology numerals | Craft |
| 10,000+ users / 5 gray logos | Uncheckable social proof | Type |
| 12 checkmarks | Wall, not comparison | Type |
| 147-day streak | Loss aversion | Craft |
| 40% higher in memory | Peak-end effect | Other |
| 2× as long | Unfinished tasks in memory | Other |
| 0.3 seconds / 20 minutes / 1956 | Algorithm explainers | Systems |
| 70 million songs | Shazam explainer | Loading |
| 1994 / 1954 / 1937 | Robin Williams / Arnheim / Disney | Type / Color / Craft / Other |
| 11 tokens / ten tokens / 8 skills / 2 sub-agents / 4 commands / 6 skills / 3 commands / 2.0 / 2.3 / 2.4 / $79 / $99 / $59 / 7 August / 30 November / 23:59 Paris / 12 months / 30-day guarantee / V2LAUNCH | Product/marketing numerals (not design rules) | Craft (marketing) |

---

## 4. Ambiguities and conflicts — flagged, quoted verbatim

- `"radius. These ratios make the knob feel anchored. Don't snap more for properties at once. Rail color,"` — garbled toggle/rail rule (line 166).
- `"24 and less, 32 and headers, 40 and profiles."` — avatar sizes, context reconstructed from adjacent lines (line 276).
- `"12 outside, eight of padding, four inside."` — spacing, context reconstructed (line 284).
- `"Eight down with 24 of blur for lift."` — unclear shadow/glass value (line 498).
- `"when a third gets the same weight."` — fragment (line 510).
- `"One man in 12 can't tell red from green"` (518), `"A red border alone is invisible to 12% of users"` (2063), `"Six percent of users can't distinguish it"` (3473) — three conflicting prevalence figures; all preserved.
- `"mobile ghost top, never centered."` (783), `"warnings hold seven, errors stay until the user acknowledges."` (787), `"the slides between get-scrown pass."` (803) — garbled; "hold seven" plausibly seconds but not stated.
- `"Grid has Nath Child 5."` (979) — likely `:nth-child(5)`.
- `"Whip limits live on the column header in progress for a four."` (1009), `"so it covers your last row."` (1063) — garbled.
- `"Editorable text has to whisper it."` (222), `"Enter is the safe to fall with every weight and tabular figures,"` (442) — garbled.
- `"Pumium lives in the States."` (2722), `"switch to a sortable table. Sign up Spike on Tuesday and the team starts guessing why."` (2724), `"One toggle, major dock public."` (2784), `"Secondary at 60."` (1469), `"Disabled at 38."` (2616), `"Position is state 2."` (2602) — garbled/unclear.
- `"Bottom sheet over five."` (3121), `"U.S. Clawed for a dashboard, you got everyone's dashboard."` (3177) — garbled.
- `"Curses are not allowed."` (4474), `"one sends maximum."` (4466), `"at signs 0"` (3569), `"March 4th alone means nothing. Do March 4th does."` (5138–5140), `"they never heat the morning."` (5252), `"I like the match show the path."` (4920), `"Blur as the fight."` (4890) — garbled.
- `"Never fake a payment, a transfer, or anything you can undo."` (4828) — logically inverted; elsewhere the corpus says money is never optimistic and the spinner should be shown. Implement the non-optimistic reading for money.
- `"content like cards, lists, articles, and the weight is over 300 milliseconds."` (1307) and `"Attention animations need 5 to 800 milliseconds with bounce."` (1347) — numbers kept verbatim; timing likely corrupted.
- Type scale variants: 1.2 vs 1.25 vs 1.618; four vs five vs "four or five" sizes; 16px body vs 13px/12px "AI tells"; 1.1 as body failure vs 1.1 as heading line height. All preserved as variants rather than reconciled.
- Optical circle size: "about **11%** more size than a square (20 vs 18)" vs "about **13%** larger... because your brain reads area, not pixels" — conflicting, both recorded.
- `"Hides intent without hiding the field from screen readers."` (3090) conflicts with "keep the label outside the field; a placeholder is not a label and vanishes" — implement the outside-label rule and treat the floating label as a variant that must not remove the visible label.
- Contrast range "From 1 to 1, up to 21 to 1" and "4.5 and 3" plus "can drop to 3 to 1" and "4.5 to 1. Not black at 50%" — all preserved.

---

## 5. HTML document application

Concrete directives for the target deliverable: **one self-contained HTML document** (inline CSS, minimal vanilla JS only for navigation/state) visualizing an app's architecture, file tree, security architecture, etc. Every directive below is traceable to a corpus rule cited by number above.

### 5.1 Page structure & navigation

- One HTML file; treat each major topic as a **"page"** implemented as a `<section>` with its own `id`, and each subtopic as a **subpage** nested inside. Single source of truth for all values: use CSS custom properties named by **job, not hue** (`--bg`, `--surface`, `--brand`, `--success`, `--error`, `--text`, `--muted`, `--radius-sm`, `--shadow-1`…), nine shades per semantic color, one source of truth, no raw hex scattered in rules.
- **Desktop**: persistent left sidebar navigation; group links by function (navigation / actions / settings), never a flat wall; hide rare tools behind "More"; sidebar is desktop-only, **mobile = tab bar with 3–5 top-level destinations**, always visible, thumb-reachable, clearing the safe area/home indicator. Never use a hamburger for primary navigation.
- **Breadcrumbs** appear only where hierarchy is deeper than two levels: every level a link except the current page; last crumb matches the page title; past **4 levels** fold the middle and keep both ends; on mobile provide a **44px back link** to the parent.
- **Jump/anchor links**: add `scroll-margin-top` equal to the sticky header height so headings never tuck under the bar. Provide a **skip link as the first focusable element**, invisible until focused, jumping past the nav in one press.
- Keep navigation state in the URL hash so a page/subpage is shareable and refresh restores it ("state lives in the address bar"); restore scroll position on history navigation, offset by the header height.
- Add an optional Command-K palette for power users (search-driven navigation, recent searches shown on focus, each result with a category badge, Enter selects, Escape closes); show keys right-aligned in every menu row and name the main action and its key in a bottom bar so shortcuts stick without a tutorial.
- Toggle subpages with CSS `:has()` / checkbox + parent selector where possible, so the whole document reacts to one open panel without JS; close it and everything comes back with no cleanup effect.

### 5.2 Typography

- One font family (Geist/Geist Mono, IBM Plex Sans, Satoshi, Manrope, Inter, or Fosfer — pick deliberately for the product's world), **four or five sizes** on a **1.25 ratio from a 16px base** → 20, 25, 31, 39 (plus a display step). Weights: **400 regular / 600 semi-bold** (or 800/400/300 variant) — maximum three. Never hand-picked sizes; never 12px/13px body text.
- Line heights: **1.5 body, 1.2 headings, 1.1 display**; tracking **−0.02em above 24px**, **0** on body, **+0.05em on small uppercase labels**. Headings at least **1.5× body** (24 over 16, never 18 over 16); avoid near-twins like 12 next to 14 or sizes one pixel apart.
- Body measure **45–75 characters**, sweet spot ~65: set `max-width: 65ch` (or 50ch ≈ 70 chars) **on text elements**, not the page. Left-align; no justification; mobile 16px side padding.
- Greys: identical or ≥15 lightness points apart; under ~10% difference looks like an error. Colors rank inside a line: primary, secondary, muted — three text colors beat ten sizes.
- Every value from a token; no raw hex. Tabular figures (`font-variant-numeric: tabular-nums`) on all numbers, IDs, amounts, timers, tree line counts; monospace only on copied strings (paths, hashes, commands).

### 5.3 Spacing & layout

- Base **4px/8px**; pick every gap from one scale **4, 8, 12, 16, 24, 32, 48, 64**. Three values per screen: 8 (type), 16 (default), 32 (section). Inside a group 8, between groups 24, between sections 32 — no dividers needed. Parent owns space with `gap`, not child margins. Verify with an 8px grid overlay; no 13/15/19.
- Desktop grid **12 columns**, mobile **4**; gutters fixed **16px mobile / 24px desktop**; outer margins flex; container capped at **1200px**; card lists `repeat(auto-fit, minmax(min(100%, 16rem), 1fr))`. Layout follows DOM order; if visual order diverges, keyboard focus teleports. Golden-ratio hero split **61.8 / 38.2**; keep more mass in the lower half, no half over ~60% dark mass.
- Nested radius rule: **inner radius = outer radius − padding − border**; edge-to-edge images take only the touching corners; controls inside controls follow the same rule; small 4, medium 8. Optically center the play/disclosure triangle by **1/6 of its width**; a circle needs ~11–13% more size than a square; align icons to label cap height and nudge in `em`.
- Hairline **1px** separators; no zebra stripes except wide rows; hover lights the row.

### 5.4 Color

- Semantic token system with nine shades: background, surface, brand, success, error, warning, muted. **60/30/10** — 60% neutral background, 30% secondary cards/sidebar, 10% accent reserved for the single primary action; count your accent; a third color shrinks to 10% or is dropped; mix ~4% accent hue into neutrals; verify with a blur test showing three flat zones.
- Contrast: body/placeholders/captions **4.5:1**; large text (24px or 19px bold), field borders, and icons **3:1**; focus ring 3:1 against background. Test labels on brand fills; text on artwork gets a dark scrim checked at the brightest spot.
- Gradients: stay within **60°** on the wheel, use OKLCH interpolation with a middle stop (`linear-gradient(in oklch, …)`), keep stops close in lightness behind text, add faint grain to large dark gradients, gradients on headlines only, never in body text.
- Dark mode: not pure black — near black at **87%**; shadows die, so raise elevation one lightness step with a **1px top border** and **1px white at 8% alpha**; tint greys, desaturate the brand hue, dim images to **90%**, use true dark variants of illustrations rather than CSS filters.
- Color is encoding, not decoration: status gets color + icon + text label; never color alone (12%/6%/1-in-12 users); state names not verbs; red only for destructive actions.

### 5.5 Components

**Cards** — one entity, one title, one subject, one place to go; one aspect ratio across the grid (**16:9**); never nest cards (inner card becomes flat, dividers group); hover lifts the whole thing; a clickable card is clickable everywhere but contains no second button (that is a panel); no card per metric unless it carries information — "drop the tiles, the number is the hero."

**Tables** — row heights **40/48/56** with three presets and no slider, saved per user per view; columns coupled (height, padding, font together); 5–6 columns max, six need 700px; under **640px each row becomes a card** with name left, amount right, tabular figures, status/due date underneath; right-align numbers, left-align text, align decimals not dollar signs, currency symbol out of the number column; empty cell = dash; long text truncates with hover tooltip, numbers never; pin first column and header; hover/focus reveals row actions, touch gets a kebab; sort arrows only on active column; header checkbox has three states (checked/empty/partial), clicking partial selects all, Shift-click ranges; one transaction wraps every row; label select-all with the true live count; deletion echoes count in the button and offers undo, no modal.

**Badges / pills / status** — 20–22px tall, never louder than the entity name; four hues at 12% tint, one icon per status, state not verb; one unread = dot, 200 = 99+ cap; badge clears when the view is opened; dot and number never both; a verb on a pill looks clickable — don't.

**Code blocks** — monospace only on strings that are copied; copy button flips to a check instantly, held ~2 seconds then reverts; copy the raw value, not the rendered span; fall back to a copy command and announce success in a live region; `overflow-wrap: anywhere` for long paths/URLs.

**Diagrams & charts** — label lines directly, drop the legend; no more than five series; pie charts ≤5 slices; bars start at zero; bars compare length, lines show change over time, avoid angle comparisons; aim for ~45° slopes; every pixel is data; no heavy grid lines, 3D, or drop shadows; add a short note naming the peak; use a dashed/solid avatar and pending label rather than fake data; skeletons match the final shape.

**Trees (file tree, security tree)** — thin guideline drops from every open folder so **4 levels deep** can be followed without counting; arrow keys drive the tree (right opens, left closes, up/down move); large folders lazily fetch children with skeleton rows holding their place; selection lives in app state, not visible rows; "no fake member row"; use a real 3-state parent checkbox; user color hashed from ID for presence, with a lock so two people cannot edit one shape.

### 5.6 Motion

- Ease-out for enters, ease-in for exits; 100–300ms, entrances 200–300ms, page/modal/panel transitions 150–200ms, feedback under 100ms, hover 80ms, toggle parts 250ms ease-out; list stagger 50ms/item, OTP boxes 30ms; 80ms pause before a fade so the transition reads as one motion. Move with transform, fade with opacity. `@media (prefers-reduced-motion)` keeps fades and drops travel.
- Spinner only for waits under 3 seconds and unknown durations, never full page loads; under 300ms show nothing; else skeleton matching the final shape with left-to-right shimmer, or honest percent + time-left progress.
- Toast: bottom-right on desktop, slides in, max **300px** wide, max **3 stacked**, auto-dismiss in **4 seconds**, always dismissible (click X, Escape, swipe on mobile, tap outside, pause on hover), spring damping 20 / stiffness 180, no fixed timer on progress-like elements.
- Undo: 5–10 second grace toast for reversible deletes; destructive deletes require typed confirmation, moved away from Confirm, with a warning verb and a cooldown; "reversible beats careful."

### 5.7 Responsive behavior

- Breakpoints are grid decisions: container queries (`auto-fit`/`minmax`) first; **640px** flips tables to cards; **375px** is the phone check; mobile tab bar 3–5 destinations; dropdowns and context menus flip at viewport edges; bottom sheets dock with peak/half/full snap points, max 40% of screen, never stacked; desktop converts sheets to side drawers/pages.
- Touch targets **44px**; pad icon hit areas; keep static/dense info for mouse, comfortable for touch; guard touch capabilities with immediate queries, not device sniffing; `inputmode` for number fields; inputs at 16px to prevent iOS zoom; bottom bar clears the home indicator. Never rely on hover for primary actions — hover reveals extras only; long-press mirrors right-click into a bottom sheet.
- Resizable panels: clamp min/max, snap fully closed near the edge, 12px grab target on a 1px divider, remember width across reloads.

### 5.8 Accessibility

- 2px focus ring in accent with offset, 3:1 contrast, visible only on `:focus-visible`; click gets no ring, Tab gets one; focus ring never shares color with the active state. `outline: none` is forbidden.
- Skip link first in the DOM; DOM order matches visual order; modal focus trap cycles and wraps, Escape returns focus to the opener; announce copy/save/error state in a live region; every icon change paired with text; semantic labels outside fields, helper text below, errors after blur with a green check on success.
- Contrast ratios 4.5:1 / 3:1 as above; no color-alone status; illustrations get real dark variants; tooltips are hints, not documentation, with a 44px target and a tail pointing to the trigger.

### 5.9 Print / wireframe composition

- Begin with a **gray wireframe** of the whole document: one entity per card, one primary metric big and three secondary small, hierarchy from size and weight, semantic grouping by proximity (8 inside, 24 between, 32 between sections) — spacing alone should communicate structure before color is applied.
- Wireframe shapes: circle for avatar, short bar for name, long lines for text; skeleton matches the final layout so nothing jumps when data lands.
- Print stylesheet: neutral background, one accent only on the primary action, hairline 1px rules instead of shadows (shadows die on dark/print), tabular figures for all numbers, text measure 65ch, page breaks between subpages, anchors with `scroll-margin-top` so printed/screen headings are never clipped, and a durable "receipt" block for any transaction (who, how much, when, status) rather than a toast.
- Durable record rule: a payment "gets a page that stays, with a receipt and an email" — the HTML report should therefore render each important result as a persistent section with an id, not a transient notification.
- Validate structure before styling: ask "who uses this page and what's the worst mistake they could make," then quarantine destructive actions at the bottom, behind a typed name and an undo window; make sure every error has an exit and every success has a next action.

---

**End of distillation.** All 14 corpus categories are covered; every numeric value, state, behavior, threshold, and flagged ambiguity from the 5,783-line source is retained either in the category specifications, the numeric index, or the ambiguity register.
