---
name: Cloche
description: Your inbox, under glass. A read-only mail extension for Claude Desktop.
colors:
  letterbox-yellow: "#ffc627"
  navy-ink: "#0e1a2b"
  navy-ink-lift: "#1c2c45"
  postmark-red: "#d7362b"
  postmark-red-deep: "#8f1d15"
  security-lining: "#2c4b8c"
  glassine: "#dbe5ea"
  letter-paper: "#f7f7f3"
  sheet-white: "#ffffff"
  slate-soft: "#46536a"
  hairline: "#dcdcd3"
  yellow-ink: "#3a2c00"
  lining-text: "#d6def0"
  footer-muted: "#93a0b8"
typography:
  display:
    fontFamily: "Geist, system-ui, sans-serif"
    fontSize: "clamp(52px, 7vw, 96px)"
    fontWeight: 650
    lineHeight: 0.95
    letterSpacing: "-0.04em"
  headline:
    fontFamily: "Geist, system-ui, sans-serif"
    fontSize: "clamp(36px, 4.6vw, 60px)"
    fontWeight: 650
    lineHeight: 1.02
    letterSpacing: "-0.035em"
  title:
    fontFamily: "Geist, system-ui, sans-serif"
    fontSize: "21px"
    fontWeight: 650
    lineHeight: 1.2
    letterSpacing: "-0.02em"
  lead:
    fontFamily: "Geist, system-ui, sans-serif"
    fontSize: "19px"
    fontWeight: 400
    lineHeight: 1.6
  body:
    fontFamily: "Geist, system-ui, sans-serif"
    fontSize: "17px"
    fontWeight: 400
    lineHeight: 1.6
  label:
    fontFamily: "Geist Mono, ui-monospace, Menlo, monospace"
    fontSize: "12.5px"
    fontWeight: 500
    letterSpacing: "0.03em"
    fontFeature: "tnum"
rounded:
  chip: "6px"
  label: "8px"
  list: "10px"
  aperture: "12px"
  panel: "18px"
  slip: "20px"
  envelope: "22px"
  band: "28px"
  pill: "999px"
spacing:
  gutter: "max(4vw, 18px)"
  content-max: "1240px"
  envelope-max: "1340px"
  section: "clamp(80px, 10vw, 136px)"
  block: "56px"
  card: "clamp(24px, 3vw, 38px)"
  row: "13px"
components:
  button-primary:
    backgroundColor: "{colors.navy-ink}"
    textColor: "{colors.sheet-white}"
    rounded: "{rounded.pill}"
    padding: "0 22px"
    height: "48px"
  button-primary-hover:
    backgroundColor: "{colors.navy-ink-lift}"
  button-outline:
    textColor: "{colors.navy-ink}"
    rounded: "{rounded.pill}"
    padding: "0 22px"
    height: "48px"
  button-quiet:
    backgroundColor: "{colors.letter-paper}"
    textColor: "{colors.navy-ink}"
    rounded: "{rounded.pill}"
    padding: "0 18px"
    height: "44px"
  registered-label:
    backgroundColor: "{colors.sheet-white}"
    textColor: "{colors.navy-ink}"
    rounded: "{rounded.label}"
    width: "min(100%, 440px)"
  account-chip:
    rounded: "{rounded.chip}"
    padding: "3px 7px"
    typography: "{typography.label}"
  provider-pill:
    backgroundColor: "{colors.sheet-white}"
    textColor: "{colors.navy-ink}"
    rounded: "{rounded.pill}"
    padding: "4px 11px"
  tracking-slip:
    backgroundColor: "{colors.sheet-white}"
    rounded: "{rounded.slip}"
  ledger-card-in:
    backgroundColor: "{colors.sheet-white}"
    rounded: "{rounded.envelope}"
    padding: "{spacing.card}"
  ledger-card-out:
    backgroundColor: "{colors.letterbox-yellow}"
    rounded: "{rounded.envelope}"
    padding: "{spacing.card}"
  lining-band:
    backgroundColor: "{colors.security-lining}"
    textColor: "{colors.sheet-white}"
    rounded: "{rounded.band}"
  step-node:
    backgroundColor: "{colors.letterbox-yellow}"
    textColor: "{colors.navy-ink}"
    rounded: "{rounded.pill}"
    size: "36px"
---

# Design System: Cloche

## Overview

**Creative North Star: "The Window Envelope"**

Cloche is dressed as postal stationery. The page is letter paper; its big moments are envelopes in letterbox yellow; what Claude can see is shown through a glassine window, cropped and slightly frosted; what Claude cannot do comes back stamped in postmark red. Every device on the page is borrowed from the physical vocabulary of mail: perforated stamps, cancellation waves, postmark rings, a registered-mail label with a barcode, a tracking slip, the security-tint lining printed inside envelopes, the fold lines of an envelope back. The metaphor is load-bearing, not decorative: it is how the product's one promise (read, never send) is made visible.

The surface is calm and confident rather than playful. Navy ink carries almost all text; yellow is a field, not a highlight; red is reserved for refusal and cancellation marks. Type is a single sans family (Geist) set tight and heavy for headings, with Geist Mono doing the work of printed postal small print: labels, tracking fields, file names, version numbers. Density is generous: wide section rhythm, few elements per band, one idea per section.

Depth comes from paper physics: things that are laid on top of the envelope (the label, the stamp, the route card) cast soft warm shadows; the envelope itself carries inset highlights like a slightly embossed sheet. Nothing glows, nothing floats on blur except the sticky nav.

**Key Characteristics:**
- Letterbox-yellow envelope fields on letter-paper ground, navy ink for text.
- Postal devices (stamp, postmark, label, barcode, tracking slip, lining tint) as real UI, each with a job.
- Postmark red only for refusal, cancellation and the registered "R".
- Geist for voice, Geist Mono for postal small print.
- Hand-inked marks: stamps and postmarks are masked with an ink-noise texture and multiplied onto the paper.
- One authored motion: a stamp landing.

## Colors

A three-colour postal palette (yellow, navy, red) with a blue lining tint and a glassine grey, sitting on warm off-white paper.

### Primary
- **Letterbox Yellow** (letterbox-yellow): the envelope. Hero field, closing "back of the envelope" band, the "returned to sender" ledger card, step nodes, the AI avatar, text selection, hover fill on small postal chips. It is a surface colour; text set on it is navy ink or yellow ink, never white.
- **Navy Ink** (navy-ink): the maker's ink. All headings and body text, the primary button, the footer ground, barcode bars, dashed tracking lines, step outlines. Hover on navy lifts to Navy Ink Lift (navy-ink-lift).

### Secondary
- **Postmark Red** (postmark-red): cancellation and refusal. Postmark rings, the RETURN TO SENDER stamp, the VOID mark, the wax-style seal on the closing band, strike-through lines on refused actions, the "R" block of the registered label. Its small text sits in Postmark Red Deep (postmark-red-deep) for legibility.

### Tertiary
- **Security Lining** (security-lining): the patterned blue inside an envelope. Used as the privacy band's ground (with a faint repeating "CLOCHE · READ ONLY" tint), and as the focus-ring and summary-hover colour.
- **Glassine** (glassine): the frosted window. Tints the window film over the example letter and fills the dome in the brand mark.

### Neutral
- **Letter Paper** (letter-paper): page background, quiet button and chip fills, icon wells.
- **Sheet White** (sheet-white): the letter inside the window, cards, the label, the route card, provider pills.
- **Slate Soft** (slate-soft): secondary text, lead paragraphs, small print, inactive nav links.
- **Hairline** (hairline): every 1px divider and card border, dashed wires.
- **Yellow Ink** (yellow-ink): secondary text printed on yellow, tinted from the yellow's own hue so it reads as ink on that paper.
- **Lining Text** (lining-text) and **Footer Muted** (footer-muted): secondary text on the lining band and the navy footer respectively.

### Named Rules
**The Red Means No Rule.** Postmark red appears only on things that cancel, refuse, seal or register. It is never a link colour, never a button fill, never a success state.

**The Ink On Paper Rule.** Text on yellow is navy ink (primary) or yellow ink (secondary). White text belongs only on navy or on the lining blue.

## Typography

**Display Font:** Geist (with system-ui, sans-serif)
**Body Font:** Geist (with system-ui, sans-serif)
**Label/Mono Font:** Geist Mono (with ui-monospace, Menlo, monospace)

**Character:** One modern grotesque, self-hosted as a variable font, set heavy (650) and tightly tracked for headings so they print like a bold rubber-stamp line; Geist Mono stands in for typewritten postal forms.

### Hierarchy
- **Display** (650, clamp(52px, 7vw, 96px), 0.95, -0.04em): the hero headline only, printed on the envelope. Balanced wrap, max about 7 words per line. The closing band uses a smaller display step (clamp(44px, 6vw, 84px)).
- **Headline** (650, clamp(36px, 4.6vw, 60px), 1.02, -0.035em): section headings. Short, often two lines with a deliberate break.
- **Title** (650, 21px, 1.2, -0.02em): step titles, ledger headings (24px), the label's "Download for Mac" (700, 24px).
- **Lead** (400, 19px, 1.6): the paragraph under a section heading, in slate soft, max 38em.
- **Body** (400, 17px / 16px under 760px, 1.6): running text. FAQ answers cap at 40em.
- **Label** (Geist Mono, 500 to 600, 11 to 12.5px, +0.02 to +0.09em, tabular figures): postal print only: the registered label's top line and filename foot, the tracking-slip head, the EXAMPLE tag, the nav's return-address lines, account chips and attachment tags in the example letter, file names and the visibility badge on the repository card, footer column heads (uppercase there only). Small UI text that is not postal print (step links to providers, the closing meta line, the footer tagline) is Geist at 13 to 14px.

### Named Rules
**The Mono Is Paperwork Rule.** Geist Mono is used only where a real postal form or machine would print: labels, tracking fields, file names, versions, the ring text on postmarks. It never sets a sentence of persuasion, a reason, a link list or a tagline; those are Geist.

## Layout

A single centred column with a 1240px content max and 1340px for the full-bleed-minus-gutter envelope bands (hero, privacy lining, closing back). Horizontal gutter is max(4vw, 18px) and respects the safe-area inset. Vertical rhythm between sections is clamp(80px, 10vw, 136px); within a section, the heading-to-content gap is 56px and the heading-to-lead gap 18px.

Sections pair a heading column with a content column in asymmetric splits (0.7 / 1.3, 0.8 / 1.2, 0.95 / 1.05) rather than centred stacks; the hero is a two-column envelope (copy and label left, window right, about 0.92 / 1.08). Lists are rule-separated rows rather than cards: hairline top borders, 13 to 20px vertical padding, a 2px navy rule capping the list.

Breakpoints: at 1060px every split collapses to one column and the hero becomes a vertical stack (copy, label, window); the tracking slip goes from four steps to two. At 760px the nav links hide (the Download button stays), steps become a vertical timeline joined by dashed segments that run node to node and stop at the last node, and body drops to 16px. Side-by-side cards align to the top and keep their own heights; they are not stretched to match.

## Elevation & Depth

Depth is physical: paper laid on paper. Surfaces are flat at rest; only objects placed on the envelope (label, stamp, route card, repository card) cast shadows, and those shadows are long, soft, offset downward and tinted toward the surface below them (warm brown on yellow, deep navy on the lining). The envelope itself carries a light inset highlight on its top edge and a faint inset shade at the bottom, plus a paper-fibre grain and diagonal fold lines of the back flap.

### Shadow Vocabulary
- **Envelope** (`0 1px 0 rgba(255,255,255,.5) inset, 0 -2px 0 rgba(0,0,0,.05) inset, 0 30px 60px -30px rgba(80,55,0,.45), 0 8px 18px -10px rgba(80,55,0,.25)`): the hero envelope only.
- **Label on envelope** (`0 1px 0 rgba(0,0,0,.04), 0 14px 30px -14px rgba(60,40,0,.45)`; hover `0 22px 40px -16px rgba(60,40,0,.5)`): the registered label.
- **Card on lining** (`0 30px 60px -30px rgba(0,10,40,.7)`): the route card on the blue band.
- **Card on paper** (`0 24px 50px -30px rgba(14,26,43,.35)`): the repository card.
- **Stamp** (`drop-shadow(0 2px 2px rgba(60,40,0,.28))`): the perforated stamp.
- **Window film** (inset frame + inset top shade + 20px glassine inner glow): the frosted edge of the window aperture.

### Named Rules
**The Paper Shadow Rule.** A shadow is always tinted with the colour of the surface it falls on, and always falls downward with a negative spread. No neutral grey drop shadows, no hard offsets.

## Shapes

Soft rectangles throughout, scaled to the object's size: 6px for small chips, 8px for the label, 10 to 12px for lists and the window aperture, 18 to 22px for cards and the envelope, 28px for the full-width bands. Buttons, pills and step nodes are fully round. Two things break the rectangle on purpose: the stamp's perforated edge (a mask of 3.1px holes) and the round postmark and seal rings. Marks are rotated a few degrees (stamp +3deg, label -1.2deg, postmark -12deg, seal -10deg) so they read as placed by hand.

Lines carry meaning: solid 1px hairline separates, dashed (10px on, 7px off, 2px navy) means a route or journey, a 2px navy rule tops a list.

## Components

### Buttons
Pill-shaped, confident, quiet in motion.
- **Shape:** fully round (999px), 48px tall, Geist 600 16px, 10px icon gap.
- **Primary:** navy ink fill, white text; hover lifts to navy-ink-lift and rises 1px.
- **Outline:** transparent with a 1.5px inset navy ring; hover adds a 6% navy wash.
- **Quiet:** letter-paper fill with a 1.5px hairline inset ring, 44px tall; hover turns the ring navy. Used inside the example letter.
- **Focus:** 3px security-lining outline, 3px offset, on every interactive element.

### Registered Label (signature, primary action)
The hero's download link is a registered-mail sticker: white sheet, 8px corners, a red "R" block on the left, a mono top line ("REGISTERED · FREE" and the version), the action in 24px bold with a navy round arrow, a navy barcode strip and a mono filename foot. It sits at -1.2deg; on hover it straightens, rises 3px and its shadow lengthens, and the arrow nudges down 2px.

### The Window (signature)
The example letter is cropped by a 12px-radius aperture and covered by a glassine film (matte noise, 13% glassine wash, a warm inset frame and a frosted inner glow), so the content reads as seen through an envelope window. A postmark ring overlaps the window's top-left edge.

### Return to Sender stamp (signature interaction)
A red bordered stamp (4px border, 10px corners) with a hand icon, "RETURN TO SENDER" in Geist 800 21px and the reason in Geist 700 14.5px postmark-red-deep. On trigger it lands: scale 1.7 to 1, rotate -9deg to -7deg, blur clears, 0.5s on the expo-out ease, while the letter behind recedes to 6% opacity under a 1.4px blur so the stamp reads alone. Reduced motion shows it in place instantly.

### Chips
- **Account chip:** mono 600 11px, 6px corners, tinted pastel ground with a deep same-hue text (one per provider). Illustrative of mail accounts; colours are per-provider and not part of the brand palette.
- **Provider pill:** white sheet, hairline border, round, 14px. Lists supported providers.
- **Postal chip:** letter-paper fill, 6px corners, Geist 500 13.5px; hover fills yellow. Links to providers' app-password pages.

### Cards / Containers
- **Tracking slip:** white sheet, hairline border, 20px corners, a mono header strip of tracking fields, numbered steps joined by a dashed navy route line (one continuous line on desktop, node-to-node segments on mobile). Step nodes are 36px yellow discs with a 2px navy inset ring and a 6px white halo; the final node is navy.
- **Ledger cards:** paired 22px cards, top-aligned at natural height: white "can" card with hairline rows; yellow "returned" card whose items are struck through in postmark red and annotated in yellow ink, with a faint VOID mark in the corner.
- **Lining band:** security-lining blue, 28px corners, white heading, a faint rotated "CLOCHE · READ ONLY" security tint at 8% opacity; holds a white route card whose hops are joined by dashed hairline wires.
- **Back of the envelope:** yellow 28px band, centred. The top flap is two faint brown diagonals running from the top corners down to the red seal at 128px; the bottom flap rises from the bottom corners. A Geist 14px yellow-ink meta line sits under the buttons.

### Navigation
Sticky, 70px tall, letter-paper at 86% over a 12px saturated blur. Set as a return-address block: the mark, "Cloche" in 700 20px, and a two-line mono "From / To" address in slate soft. Links in 500 15px slate soft, navy on hover. A compact primary pill (42px) for Download. Under 760px only the logo and Download remain.

### Disclosure (FAQ)
Rows topped by a 2px navy rule and separated by hairlines; 18px 600 questions with a plus icon that rotates 45deg when open; question turns lining blue on hover.

## Do's and Don'ts

### Do:
- **Do** use letterbox yellow as a whole surface (an envelope, a card, a band), with navy ink or yellow ink text on it.
- **Do** reserve postmark red for refusal, cancellation, sealing and the registered "R".
- **Do** give every postal device a job: a label is a link, a tracking slip is the steps, a postmark carries the promise.
- **Do** apply the ink-noise mask and multiply blending to stamps, postmarks and seals so they read as inked, not printed.
- **Do** tilt placed objects a few degrees and tint their shadows toward the surface below.
- **Do** set postal small print (fields, versions, filenames) in Geist Mono with tabular figures.
- **Do** keep motion to stamps landing and objects settling, on cubic-bezier(.16,1,.3,1); under reduced motion, show the end state at once.

### Don't:
- **Don't** set white text on yellow or use yellow as a text colour on paper.
- **Don't** use red for links, buttons or success states.
- **Don't** use neutral grey drop shadows or hard offset shadows; shadows are soft, downward and surface-tinted.
- **Don't** use a post horn or the word "Post" as a device, and don't reduce the palette to black on yellow.
- **Don't** set persuasive sentences in Geist Mono.
- **Don't** introduce a second display family; Geist carries every heading.
