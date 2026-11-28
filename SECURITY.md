# Security policy

## Reporting

Please do not publish account credentials, Telegram API hashes, access tokens, phone numbers, or session files in Issues or pull requests. Report security issues privately to the repository owner.

## Secrets

- Never hard-code Telegram API credentials or tokens.
- Never commit `.env` files, signing keys, Telegram sessions, or device-specific configuration.
- Use platform secure storage for user session material.
- Use GitHub Actions Secrets for CI-only credentials.
- Keep sample configuration files limited to placeholder names with no real values.
- Rotate any credential that has been pasted into a chat, issue, log, or public repository.

The current LARPgram prototype contains no Telegram credentials and does not connect to Telegram.
