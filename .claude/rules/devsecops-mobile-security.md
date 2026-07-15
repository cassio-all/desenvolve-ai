---
paths:
  - "**/*.swift"
  - "**/*.kt"
  - "**/*.java"
  - "**/AndroidManifest.xml"
  - "**/Info.plist"
  - "**/*.entitlements"
  - "**/build.gradle*"
  - "**/Podfile*"
---

# Mobile security

- Treat the client as untrusted; enforce authorization and invariants on the server.
- Never embed long-lived secrets.
- Use platform-protected storage and minimize retention.
- Remove debug, test endpoints, verbose logs, and unsafe backup behavior from production.
- Validate deep links, intents, URL schemes, IPC, and WebViews.
- Use secure transport and platform trust APIs.
- Request minimum platform permissions.
- Protect signing keys with dedicated access control.
- Inventory third-party SDKs, permissions, data collection, and dependency risk.
- Map verification to OWASP MASVS/MASTG when applicable.
