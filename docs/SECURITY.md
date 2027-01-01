# Security

## Auth

- Sign-in: [method and provider, or none]
- Sessions: [cookie or token, lifetime, how they are revoked]

| Role | Can | Cannot |
|---|---|---|
| [role] | [actions] | [actions] |

## Sensitive data

| Data | Stored where | Protection | Kept for |
|---|---|---|---|
| [e.g. email] | [table or service] | [encryption, access limits] | [period] |

## Secrets

- Stored in: [secret manager or host settings]; variable names are listed in DEPLOYMENT.md.
- Never in code, logs, client bundles or git. If one leaks, rotate it first, then clean up.
- Rotation: [who and how often]

## Input validation

- Validated at: [server boundary and library]
- Limits: [request size, upload types and size, rate limits]

## Vulnerability checklist

Check the relevant items in every batch; write "n/a" with a reason for items that can never apply.

- [ ] Access control: every request checks the user may access that specific record
- [ ] Injection: queries are parameterised; no user input in shell commands
- [ ] XSS: output is escaped; no raw HTML from users
- [ ] CSRF: state-changing requests are protected when cookies are used
- [ ] SSRF: server requests to user-supplied URLs are restricted
- [ ] Auth abuse: sign-in and reset are rate limited; passwords are hashed by a maintained library
- [ ] Errors and logs reveal no secrets, personal data or stack traces
- [ ] Dependencies: lockfile committed; audit has no unresolved high-severity issues
- [ ] HTTPS, security headers and restrictive CORS in production
- [ ] Webhooks: signatures are verified before processing; repeated deliveries are handled once
- [ ] Duplicate requests: payments and other non-repeatable actions use an idempotency key or unique constraint
