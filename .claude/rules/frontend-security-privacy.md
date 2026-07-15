# Rule — Frontend Security and Privacy

## Mandatory

- Never expose secrets in frontend code.
- Treat all API responses and user input as untrusted.
- Avoid unsafe HTML injection.
- Sanitize only with approved libraries when HTML rendering is required.
- Validate redirects and callback URLs.
- Protect PII in logs, analytics and screenshots.
- Do not store sensitive tokens in localStorage unless explicitly accepted by security architecture.
- Prefer httpOnly secure cookies for session tokens when architecture allows.
- Check upload/download flows for file type, size and preview risk.
- Avoid leaking internal errors to users.

## AI-specific UX

When rendering AI output:

- Mark generated content when appropriate.
- Show uncertainty or provenance when required.
- Never treat model output as safe HTML.
- Provide feedback/correction mechanisms for high-risk flows.
