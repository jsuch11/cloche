#!/bin/bash
# Builds dist/cloche.mcpb:
#   1. downloads the official email-mcp macOS binaries from GitHub,
#   2. checks their sha256 against the release checksums and, when the gh CLI
#      is installed, their build provenance,
#   3. validates the manifest and packs the extension with @anthropic-ai/mcpb.
#
# Usage: ./scripts/build-extension.sh   (needs curl, shasum, npx; gh optional)
set -euo pipefail

EMAIL_MCP_VERSION="0.6.0"
MCPB_VERSION="2.1.2"
REPO="codefuturist/email-mcp"

ROOT="$(cd "$(dirname "$0")/.." && pwd)"
cd "$ROOT"
WORK="$(mktemp -d)"
trap 'rm -rf "$WORK"' EXIT

BASE_URL="https://github.com/$REPO/releases/download/v$EMAIL_MCP_VERSION"
SUMS="email-mcp_${EMAIL_MCP_VERSION}_checksums.txt"

echo "→ Downloading email-mcp $EMAIL_MCP_VERSION"
curl -fsSL -o "$WORK/$SUMS" "$BASE_URL/$SUMS"
mkdir -p server/bin licenses
for pair in arm64:arm64 amd64:x86_64; do
	goarch="${pair%%:*}"
	macarch="${pair##*:}"
	tarball="email-mcp_${EMAIL_MCP_VERSION}_darwin_${goarch}.tar.gz"
	curl -fsSL -o "$WORK/$tarball" "$BASE_URL/$tarball"
	(cd "$WORK" && grep " $tarball\$" "$SUMS" | shasum -a 256 -c -)
	if command -v gh >/dev/null 2>&1; then
		gh attestation verify "$WORK/$tarball" --repo "$REPO" >/dev/null
		echo "  provenance OK: $tarball"
	else
		echo "  (gh not installed: provenance check skipped)"
	fi
	mkdir -p "$WORK/x-$goarch"
	tar -xzf "$WORK/$tarball" -C "$WORK/x-$goarch"
	install -m 755 "$WORK/x-$goarch/email-mcp" "server/bin/email-mcp-$macarch"
done
cp "$WORK/x-arm64/LICENSE" licenses/email-mcp-LICENSE.txt
chmod 755 server/start.sh

echo "→ Validating manifest"
npx -y "@anthropic-ai/mcpb@$MCPB_VERSION" validate manifest.json

echo "→ Packing"
mkdir -p dist
OUT="dist/cloche.mcpb"
rm -f "$OUT"
npx -y "@anthropic-ai/mcpb@$MCPB_VERSION" pack . "$OUT"
echo "✓ $OUT ($(du -h "$OUT" | cut -f1))"
