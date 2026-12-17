#!/bin/bash
# Cloche — start script for the Claude Desktop extension.
#
# Claude Desktop passes the form values as environment variables
# (ACCOUNT_1_EMAIL, ACCOUNT_1_PASSWORD, … ACCOUNT_5_*). This script:
#   1. finds each address's IMAP server (known domains, then MX lookup),
#   2. writes a private email-mcp config with read_only = true,
#      passwords referenced as env:ACCOUNT_N_PASSWORD (never written to disk),
#   3. starts the bundled email-mcp binary over stdio.
#
# Written for macOS /bin/bash 3.2 (no associative arrays, no ${v,,}).
# Everything printed here goes to stderr: stdout belongs to the MCP protocol.
#
# Usage: start.sh            start the MCP server (what Claude Desktop runs)
#        start.sh --check    print what was detected, write the config, don't start

set -u
umask 077

DIR="$(cd "$(dirname "$0")" && pwd)"
MAX_ACCOUNTS=5

log() { printf '[cloche] %s\n' "$*" >&2; }

# A form field left empty may arrive as "", as the literal "${user_config.x}",
# or as "undefined"/"null" depending on the Claude Desktop version.
clean() {
	local v="$1"
	case "$v" in
		'${'*|undefined|null) v="" ;;
	esac
	printf '%s' "$v" | tr -d '\r\n' | sed -e 's/^[[:space:]]*//' -e 's/[[:space:]]*$//'
}

lower() { printf '%s' "$1" | tr '[:upper:]' '[:lower:]'; }

# ── Binary ───────────────────────────────────────────────────────────────────
case "$(uname -m)" in
	arm64) BIN="$DIR/bin/email-mcp-arm64" ;;
	x86_64) BIN="$DIR/bin/email-mcp-x86_64" ;;
	*) log "Unsupported processor: $(uname -m)"; exit 1 ;;
esac
if [ ! -f "$BIN" ]; then
	log "Missing program: $BIN"
	exit 1
fi
[ -x "$BIN" ] || chmod +x "$BIN" 2>/dev/null
# If the .mcpb was downloaded with a browser, macOS may have flagged the files.
xattr -d com.apple.quarantine "$BIN" 2>/dev/null || true

# ── Private folders (never touches ~/.config/email-mcp) ──────────────────────
HOME_DIR="${HOME:-$(clean "${RM_HOME:-}")}"
BASE="$HOME_DIR/Library/Application Support/Cloche"
export XDG_CONFIG_HOME="$BASE/config"
export XDG_STATE_HOME="$BASE/state"
export XDG_CACHE_HOME="$BASE/cache"
export XDG_DATA_HOME="$BASE/data"
mkdir -p "$XDG_CONFIG_HOME/email-mcp" "$XDG_STATE_HOME" "$XDG_CACHE_HOME" "$XDG_DATA_HOME"
CONFIG="$XDG_CONFIG_HOME/email-mcp/config.toml"
STATUS="$BASE/status.txt"

# Read-only is enforced in the config file; this variable only matters to
# email-mcp versions that read it, and is set for them too.
export MCP_EMAIL_READ_ONLY=true

# ── Provider detection ───────────────────────────────────────────────────────
# Sets: PROVIDER IMAP_HOST IMAP_PORT IMAP_TLS IMAP_STARTTLS
#       SMTP_HOST SMTP_PORT SMTP_TLS SMTP_STARTTLS STRIP_SPACES UNSUPPORTED
set_provider() {
	PROVIDER="$1"
	IMAP_HOST="$2"; IMAP_PORT="$3"
	if [ "$IMAP_PORT" = "143" ] || [ "$IMAP_PORT" = "1143" ]; then IMAP_TLS=false; IMAP_STARTTLS=true; else IMAP_TLS=true; IMAP_STARTTLS=false; fi
	SMTP_HOST="$4"; SMTP_PORT="$5"
	if [ "$SMTP_PORT" = "587" ]; then SMTP_TLS=false; SMTP_STARTTLS=true; else SMTP_TLS=true; SMTP_STARTTLS=false; fi
	STRIP_SPACES=false
	UNSUPPORTED=""
}

provider_gmail()      { set_provider "Google (Gmail / Workspace)" imap.gmail.com 993 smtp.gmail.com 465; STRIP_SPACES=true; }
provider_infomaniak() { set_provider "Infomaniak" mail.infomaniak.com 993 mail.infomaniak.com 587; }
provider_icloud()     { set_provider "iCloud" imap.mail.me.com 993 smtp.mail.me.com 587; }
provider_yahoo()      { set_provider "Yahoo" imap.mail.yahoo.com 993 smtp.mail.yahoo.com 465; }
provider_fastmail()   { set_provider "Fastmail" imap.fastmail.com 993 smtp.fastmail.com 465; }
provider_gmx()        { set_provider "GMX" imap.gmx.net 993 mail.gmx.net 465; }
provider_zoho()       { set_provider "Zoho" imap.zoho.com 993 smtp.zoho.com 465; }
provider_bluewin()    { set_provider "Swisscom (bluewin)" imaps.bluewin.ch 993 smtpauths.bluewin.ch 465; }
provider_hostpoint()  { set_provider "Hostpoint" imap.mail.hostpoint.ch 993 asmtp.mail.hostpoint.ch 465; }
provider_ovh()        { set_provider "OVH" ssl0.ovh.net 993 ssl0.ovh.net 465; }
provider_microsoft()  {
	set_provider "Microsoft (Outlook / 365)" outlook.office365.com 993 smtp.office365.com 587
	UNSUPPORTED="Microsoft no longer accepts app passwords for IMAP: Outlook, Hotmail and Microsoft 365 aren't supported."
}
provider_proton()     {
	set_provider "Proton" 127.0.0.1 1143 127.0.0.1 1025
	UNSUPPORTED="Proton Mail needs the Proton Bridge app: not supported."
}

# Advanced field: "address-or-domain=imap.server[:port]" pairs, separated by
# commas or spaces. Port defaults to 993 (TLS).
apply_override() {
	local email="$1" domain="$2" entry key host port
	for entry in $(printf '%s' "$SERVER_OVERRIDES" | tr ',;' '  '); do
		key="$(lower "${entry%%=*}")"
		host="${entry#*=}"
		[ "$key" = "$entry" ] && continue
		if [ "$key" = "$email" ] || [ "$key" = "$domain" ] || [ "$key" = "@$domain" ]; then
			port="993"
			case "$host" in *:*) port="${host##*:}"; host="${host%%:*}" ;; esac
			set_provider "Custom server" "$host" "$port" "$host" 465
			return 0
		fi
	done
	return 1
}

# Mozilla Thunderbird's public directory of mail settings (ISPDB).
# Only the domain name is sent, never the address or the password.
ispdb_lookup() {
	local d="$1" x h p sh sp pw oa
	x="$(/usr/bin/curl -fsS --max-time 6 "https://autoconfig.thunderbird.net/v1.1/$d" 2>/dev/null)" || return 1
	[ -n "$x" ] || return 1
	xp() { printf '%s' "$x" | /usr/bin/xmllint --xpath "$1" - 2>/dev/null; }
	h="$(xp 'string((//incomingServer[@type="imap"])[1]/hostname)')"
	p="$(xp 'string((//incomingServer[@type="imap"])[1]/port)')"
	[ -n "$h" ] && [ -n "$p" ] || return 1
	sh="$(xp 'string((//outgoingServer[@type="smtp"])[1]/hostname)')"
	sp="$(xp 'string((//outgoingServer[@type="smtp"])[1]/port)')"
	pw="$(xp 'count((//incomingServer[@type="imap"])[1]/authentication[.="password-cleartext" or .="password-encrypted"])')"
	oa="$(xp 'count((//incomingServer[@type="imap"])[1]/authentication[.="OAuth2"])')"
	h="$(printf '%s' "$h" | sed "s/%EMAILDOMAIN%/$d/g")"
	sh="$(printf '%s' "${sh:-$h}" | sed "s/%EMAILDOMAIN%/$d/g")"
	set_provider "$d (Thunderbird directory)" "$h" "$p" "$sh" "${sp:-465}"
	if [ "${pw:-0}" = "0" ] && [ "${oa:-0}" != "0" ]; then
		UNSUPPORTED="This provider requires a sign-in (OAuth) instead of an app password: not supported yet."
	fi
	return 0
}

detect_provider() {
	local email="$1" domain mx
	domain="${email##*@}"
	PROVIDER=""; UNSUPPORTED=""

	if [ -n "$SERVER_OVERRIDES" ] && apply_override "$email" "$domain"; then return 0; fi

	case "$domain" in
		gmail.com|googlemail.com) provider_gmail; return 0 ;;
		icloud.com|me.com|mac.com) provider_icloud; return 0 ;;
		ik.me|etik.com|ikmail.com) provider_infomaniak; return 0 ;;
		yahoo.*|ymail.com) provider_yahoo; return 0 ;;
		fastmail.com|fastmail.fm) provider_fastmail; return 0 ;;
		gmx.*) provider_gmx; return 0 ;;
		zoho.com|zohomail.com) provider_zoho; return 0 ;;
		bluewin.ch) provider_bluewin; return 0 ;;
		outlook.*|hotmail.*|live.*|msn.com) provider_microsoft; return 0 ;;
		proton.me|protonmail.com|protonmail.ch|pm.me) provider_proton; return 0 ;;
	esac

	# Not a well-known address: ask Thunderbird's directory about the domain.
	if ispdb_lookup "$domain"; then return 0; fi

	# Custom domain: ask DNS who receives its mail.
	mx="$(lower "$(/usr/bin/dig +short +time=3 +tries=2 MX "$domain" 2>/dev/null | tr '\n' ' ')")"
	if [ -z "$mx" ]; then
		mx="$(lower "$(/usr/bin/host -t MX "$domain" 2>/dev/null | tr '\n' ' ')")"
	fi
	case "$mx" in
		*google.com*|*googlemail.com*) provider_gmail ;;
		*infomaniak.ch*|*infomaniak.com*) provider_infomaniak ;;
		*icloud.com*|*me.com.*) provider_icloud ;;
		*messagingengine.com*) provider_fastmail ;;
		*zoho.*) provider_zoho ;;
		*yahoodns.net*) provider_yahoo ;;
		*gmx.*) provider_gmx ;;
		*bluewin.ch*|*swisscom.ch*) provider_bluewin ;;
		*hostpoint.ch*) provider_hostpoint ;;
		*ovh.net*) provider_ovh ;;
		*outlook.com*|*office365*|*microsoft*) provider_microsoft ;;
		*protonmail.ch*|*proton.me*) provider_proton ;;
		"") return 1 ;;
		*)
			# Unknown mail host: look up its own domain in Thunderbird's directory
			# (e.g. mx01.mail.example.net -> example.net).
			local mxhost base
			mxhost="$(printf '%s' "$mx" | tr ' ' '\n' | grep -E '[a-z]' | grep -v -E '^[0-9]+$' | head -1 | sed 's/\.$//')"
			base="$(printf '%s' "$mxhost" | awk -F. 'NF>=2{print $(NF-1)"."$NF}')"
			if [ -n "$base" ] && ispdb_lookup "$base"; then return 0; fi
			return 2 ;;
	esac
	return 0
}

# ── Build the config ─────────────────────────────────────────────────────────
SERVER_OVERRIDES="$(lower "$(clean "${MAIL_SERVER_OVERRIDES:-}")")"
TMP="$CONFIG.tmp.$$"
REPORT=""
COUNT=0

cat > "$TMP" <<'EOF'
# Generated by the Cloche extension at each start.
# Do not edit: change the settings in Claude Desktop instead.

[settings]
rate_limit = 10
read_only = true

[settings.verification]
enabled = false
auto_copy = false
notify = false
copy_links = false

[settings.attachments]
auto_download = false

[settings.watcher]
enabled = false

[settings.hooks]
on_new_email = "none"
auto_label = false
auto_flag = false
auto_calendar = false

[settings.hooks.alerts]
desktop = false
sound = false
EOF

i=1
while [ "$i" -le "$MAX_ACCOUNTS" ]; do
	eval "raw_email=\${ACCOUNT_${i}_EMAIL:-}"
	eval "raw_pw=\${ACCOUNT_${i}_PASSWORD:-}"
	email="$(lower "$(clean "$raw_email")")"
	pw="$(clean "$raw_pw")"
	i_cur=$i
	i=$((i + 1))

	[ -z "$email" ] && continue

	if ! printf '%s' "$email" | grep -Eq '^[a-z0-9._%+-]+@[a-z0-9.-]+\.[a-z]{2,}$'; then
		REPORT="${REPORT}Account $i_cur: \"$email\" is not a valid email address. Skipped.\n"
		continue
	fi
	if [ -z "$pw" ]; then
		REPORT="${REPORT}Account $i_cur ($email): no app password. Skipped.\n"
		continue
	fi

	detect_provider "$email"
	rc=$?
	if [ "$rc" -ne 0 ]; then
		if [ "$rc" -eq 1 ]; then
			REPORT="${REPORT}Account $i_cur ($email): couldn't find the domain's mail server (no internet connection?). Skipped.\n"
		else
			REPORT="${REPORT}Account $i_cur ($email): unknown provider. Enter its IMAP server in the \"Custom servers\" field. Skipped.\n"
		fi
		continue
	fi
	if [ -n "$UNSUPPORTED" ]; then
		REPORT="${REPORT}Account $i_cur ($email): $UNSUPPORTED Skipped.\n"
		continue
	fi

	# Google shows app passwords as "abcd efgh ijkl mnop"; IMAP wants them joined.
	if [ "$STRIP_SPACES" = true ]; then
		pw="$(printf '%s' "$pw" | tr -d '[:space:]')"
	fi
	export "ACCOUNT_${i_cur}_PASSWORD=$pw"

	cat >> "$TMP" <<EOF

[[accounts]]
name = "$email"
email = "$email"
username = "$email"
password = "env:ACCOUNT_${i_cur}_PASSWORD"

[accounts.imap]
host = "$IMAP_HOST"
port = $IMAP_PORT
tls = $IMAP_TLS
starttls = $IMAP_STARTTLS
verify_ssl = true

[accounts.smtp]
host = "$SMTP_HOST"
port = $SMTP_PORT
tls = $SMTP_TLS
starttls = $SMTP_STARTTLS
verify_ssl = true
EOF
	COUNT=$((COUNT + 1))
	REPORT="${REPORT}Account $i_cur ($email): $PROVIDER — $IMAP_HOST:$IMAP_PORT\n"
done

mv -f "$TMP" "$CONFIG"

{
	printf 'Cloche — configuration of %s\n' "$(date '+%Y-%m-%d %H:%M')"
	printf 'Read-only: yes (send, move and delete tools are not loaded)\n'
	printf 'Active accounts: %s\n\n' "$COUNT"
	printf '%b' "$REPORT"
} > "$STATUS"

while IFS= read -r line; do log "$line"; done < "$STATUS"

if [ "$COUNT" -eq 0 ]; then
	log "No usable account. Check the extension's settings in Claude Desktop."
	[ "${1:-}" = "--check" ] && exit 1
fi

if [ "${1:-}" = "--check" ]; then
	"$BIN" config validate >&2
	exit $?
fi

exec "$BIN" stdio
