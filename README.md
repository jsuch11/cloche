<p align="center"><img src="branding/icon-1024.png" width="128" alt="Cloche icon"></p>

<h1 align="center">Cloche</h1>
<p align="center"><b>Your inbox, under glass.</b><br>
Let Claude search and read all your mailboxes. It can't send, reply, move or delete.<br>
<a href="https://usecloche.app">usecloche.app</a> · <a href="README.fr.md">Guide en français</a></p>

---

You'd like to ask Claude “find the invoices I got in December” across your personal Gmail, your business address and your iCloud. You'd rather not hand your mail to an AI that can also send, reply or delete. Cloche is a Claude Desktop extension that gives Claude the first and not the second.

- **Every mailbox at once.** Up to five accounts: Gmail, Google Workspace, Infomaniak, iCloud, Swisscom (bluewin), Yahoo, Fastmail, GMX, Zoho, Hostpoint, OVH, Orange, Free, La Poste, web.de, T-Online and hundreds more found through Thunderbird's directory, or any IMAP server.
- **Read-only by construction.** The tools that send, reply, forward, move, flag or delete are never loaded, so Claude can't call them. Reading uses IMAP “peek”, so messages aren't even marked as read.
- **Finds your servers for you.** Business address on a custom domain? Cloche looks up who handles its mail.
- **No Terminal.** One file, a double-click, a form in Claude Desktop. No Node, no Homebrew.

## Why not let Claude drive your Mail app?

Claude can also work your Mac's apps by looking at the screen and clicking, Mail and Outlook included. For reading mail, Cloche is the better tool:

| | Cloche | An AI driving Mail or Outlook |
|---|---|---|
| Sending and deleting | Impossible through Cloche: the tools are never loaded | One click away: it sees the same Send and Delete buttons you do |
| Searching | Every account at once, on your providers' servers | One account, one screen at a time |
| What it reads | Whole messages, threads and attachments as text | What fits on the screen |
| Your Mac meanwhile | Free: nothing opens, nothing moves | The mail app must stay open and in front |
| Unread mail | Stays unread (IMAP peek) | Usually marked as read when opened |
| Setup | About five minutes: an app password per account | Nothing to install, works with any app |

Outlook.com and Microsoft 365 mailboxes aren't supported by Cloche yet; for those, driving the app is the only option today.

## Install

1. **Make an app password** for each mailbox: [Google](https://myaccount.google.com/apppasswords) (needs 2-step verification), Infomaniak (Manager → your profile's security settings → app passwords), [iCloud](https://account.apple.com) (Sign-In and Security → App-Specific Passwords).
2. **Download** [`cloche.mcpb`](../../releases/latest/download/cloche.mcpb) from the latest release.
3. **Double-click it.** Claude Desktop opens and offers to install the extension.
4. **Fill in the form:** address and app password for each account.

Then ask Claude: “check my mail connections”.

Requires macOS (Apple silicon or Intel) and Claude Desktop.

## Privacy

Your Mac talks directly to your mail provider; there is no Cloche server, account or analytics in the extension. For an unfamiliar provider, Cloche looks up its server settings in Mozilla's public Thunderbird directory (ISPDB), sending only the domain name. App passwords are kept in your Mac's Keychain by Claude Desktop. Mail is fetched only when you ask Claude something, and what Claude reads becomes part of that conversation, like anything you paste. A local cache lives in `~/Library/Application Support/Cloche`.

## Honest fine print

- **Outlook, Hotmail, Microsoft 365** aren't supported: Microsoft no longer accepts app passwords for IMAP. Proton Mail needs its Bridge app, also unsupported.
- **A few non-mail tools** stay available from the mail engine: add a Calendar event or Reminder, copy a verification code, show a notification. None touch your mail. Switch them off in Claude Desktop → Settings → Extensions → Cloche.
- **Attachments** open in the conversation up to 5 MB; saving to a folder comes later.
- **The app password isn't limited.** Mail providers don't offer read-only app passwords for IMAP: the one you give Cloche unlocks the whole mailbox, sending and deleting included. Cloche is read-only because it never loads the tools that send, move or delete, not because the password is restricted. Create one app password just for Cloche, don't reuse it, and delete it at your provider when you stop using Cloche.
- **Unsigned:** Claude Desktop shows Cloche as an unverified extension.

## Troubleshooting

- **“Authentication failed”**: the app password is wrong or was deleted. Make a new one and paste it in the extension's settings.
- **Extension shows as disconnected**: open `~/Library/Application Support/Cloche/status.txt` (Finder → ⇧⌘G). It says, account by account, what was recognised or why it was skipped.
- **“Unknown provider”**: put your provider's IMAP server in *Advanced: custom servers*, e.g. `mydomain.com=imap.mydomain.com`.

## How it works

Cloche bundles the unmodified macOS build of [email-mcp](https://github.com/codefuturist/email-mcp) 0.6.0. [`server/start.sh`](server/start.sh) runs at each start: it finds each address's IMAP server (known domains, then the domain's MX record), writes a private email-mcp config with `read_only = true` and passwords referenced as `env:` variables, then starts the server. `server/start.sh --check` prints what was detected without starting it.

## Build from source

```bash
./scripts/build-extension.sh   # downloads + verifies email-mcp, packs dist/cloche.mcpb
./scripts/build-site.sh        # regenerates docs/ (usecloche.app) from site/
```

To ship a release, publish a release on GitHub (for example `v0.1.0`): GitHub Actions builds `cloche.mcpb` and attaches it.

Cloche is MIT licensed. email-mcp is LGPL-3.0 and bundled unmodified; see [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md). Not affiliated with Anthropic, Google, Infomaniak or Apple.
