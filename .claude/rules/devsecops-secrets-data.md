# Secrets and sensitive data

- Never ask users to paste production secrets into chat.
- Never read `.env`, private keys, credential exports, or secret-store exports.
- Generate placeholders such as `${SECRET_NAME}`.
- Prefer workload identity and secret references.
- Avoid secrets in URLs, arguments, build args, image layers, logs, telemetry, and evidence.
- If a likely real secret is discovered, stop propagation and recommend revocation and rotation.
- Classify data before storage, logging, analytics, backup, model training, or cross-border transfer.
- Apply minimization, retention, masking, encryption, deletion, and access control.
