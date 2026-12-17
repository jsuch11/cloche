# Product

<!-- impeccable:product-schema 1 -->

## Platform

web

## Stack

Static HTML/CSS, one file (`site/index.html`), wrapped into `docs/index.html` by `scripts/build-site.sh` and served by GitHub Pages at the custom domain usecloche.app. Delegated by the user; mirrors the maker's other product, Headroom (github.com/jsuch11/headroom, getheadroom.run).

## Users

Non-technical Mac users who already use Claude Desktop and have one or several mailboxes (personal Gmail, a Google Workspace address for their business, an Infomaniak or iCloud address). They want to ask Claude things like "find the invoices I got this month" or "what did my accountant send about VAT", but they don't want an AI that can send, reply to or delete their mail. They have never opened Terminal and won't.

## Product Purpose

Cloche is a free, open-source Claude Desktop extension (`cloche.mcpb`) that lets Claude search and read up to five mailboxes in strict read-only mode. Install = double-click the file, fill a form in Claude Desktop (address + app password per account). Success: a non-technical person goes from download to "Claude found my invoice" in a few minutes, and never worries that Claude touched their mail.

## Positioning

Read-only by construction, not by promise: the tools that send, reply, forward, move, flag or delete are never loaded, so Claude cannot call them. Reading uses IMAP PEEK, so messages are not even marked as read. Several accounts from different providers side by side, found automatically from the address (including custom domains via their MX record). No server of ours: the Mac talks directly to the mail provider; passwords stay in the Mac's Keychain via Claude Desktop.

## Operating Context

- Install: download `cloche.mcpb` from GitHub releases → double-click → Claude Desktop shows the install dialog and a settings form.
- Before that, the user creates an app password at their provider (Google: myaccount.google.com/apppasswords with 2-step verification; Infomaniak: Manager security settings; iCloud: account.apple.com → App-Specific Passwords).
- Use: ordinary Claude conversations ("check my mail connections", "search all my accounts for invoices from December").
- Updates: new `.mcpb` from releases.

## Capabilities and Constraints

- macOS only (Apple silicon and Intel). Claude Desktop required; no Node, Homebrew or Terminal.
- Up to 5 accounts. Providers recognised: Gmail / Google Workspace, Infomaniak, iCloud, Yahoo, Fastmail, GMX, Zoho, Swisscom (bluewin), Hostpoint, OVH, plus any IMAP server entered by hand.
- Not supported: Outlook / Hotmail / Microsoft 365 (Microsoft no longer accepts app passwords for IMAP), Proton Mail (needs Bridge).
- Attachments: Claude can fetch an attachment up to 5 MB into the conversation; it is not saved to disk in this version.
- Some non-mail tools from the underlying server stay available (add a Calendar event or Reminder, clipboard copy for verification codes, notifications); the user can switch them off in Claude Desktop's extension settings. Copy must not claim "Claude can't do anything else on your Mac".
- Built on email-mcp 0.6.0 by codefuturist (LGPL-3.0), bundled unmodified. Cloche's own code is MIT.
- Not signed: Claude Desktop shows it as an unverified extension on install.
- Languages: site and README in English with a French version of the guide; the install form inside Claude Desktop is English (format allows one language).

## Brand Commitments

- Name: **Cloche**. Tagline: **"Your inbox, under glass."** Idea: a glass dome (cloche) over your inbox: you can see everything under it; nobody can touch it.
- Same maker as Headroom: should feel like a sibling (craft level, calm premium voice, honest caveats, "Built in the open") but its own brand.
- Voice: plain, calm, confident, honest about limits (Headroom has an "Honest caveat" section).
- Analytics: DataFast on the landing page (visits + download clicks), as on Headroom.

## Evidence on Hand

- Real product: working extension, tested against three real accounts (Gmail, Google Workspace, Infomaniak): search with attachments returned results on each.
- No users, testimonials, download counts, press or reviews yet: never invent them.
- No screenshots of Claude Desktop yet: product visuals must be faithful illustrations, not fake UI claims.

## Product Principles

1. Safety is structural: say what Claude *cannot* do, and why it can't (tools not loaded).
2. Zero Terminal: every step a non-technical person must do happens in a browser or in Claude Desktop.
3. Honest about limits: name unsupported providers and leftover non-mail tools up front.
4. Your Mac, your provider, nothing in between: no server, no account, no tracking inside the extension.

## Accessibility & Inclusion

WCAG 2.2 AA for the site: contrast, keyboard navigation, reduced motion respected, readable at 200% zoom. Audience includes older, non-technical users: large tap targets, plain words.
