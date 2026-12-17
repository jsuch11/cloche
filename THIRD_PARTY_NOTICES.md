# Third-party notices

## email-mcp 0.6.0

- Project: https://github.com/codefuturist/email-mcp
- License: GNU Lesser General Public License v3.0 — full text in `licenses/email-mcp-LICENSE.txt`
- Files: `server/bin/email-mcp-arm64`, `server/bin/email-mcp-x86_64`
- Origin: the unmodified macOS release binaries from
  https://github.com/codefuturist/email-mcp/releases/tag/v0.6.0
  (`email-mcp_0.6.0_darwin_arm64.tar.gz`, `email-mcp_0.6.0_darwin_amd64.tar.gz`),
  checked against the release's SHA-256 checksums and GitHub build-provenance attestation.
- Corresponding source code: https://github.com/codefuturist/email-mcp/tree/v0.6.0

This extension does not modify email-mcp. It runs it as a separate program from
`server/start.sh`. You may replace the bundled binaries with your own build of
email-mcp (same file names) without changing anything else.
