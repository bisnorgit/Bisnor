# Security Policy

## Supported versions

Only the latest release published on the
[Releases page](https://github.com/bisnorgit/Bisnor/releases/latest) receives
security fixes.

## Reporting a vulnerability

Please **do not** open a public issue for security problems or leaked
credentials.

1. Prefer GitHub's private vulnerability reporting:
   [Report a vulnerability](https://github.com/bisnorgit/Bisnor/security/advisories/new)
2. If that is unavailable, contact the maintainers through the
   [Bisnor Telegram channel](https://t.me/bisnor) with a short description and
   reproduction steps.

Please include the affected version/platform, steps to reproduce, and any
relevant logs with tokens or personal data removed. We aim to acknowledge
reports within 72 hours and to publish a fix or mitigation as soon as possible.

## Scope

- The Bisnor Android, Windows, Web/PWA and Tizen clients in this repository.
- The Cloudflare Worker and Supabase Edge Functions in `services/cloudflare/` and
  `services/supabase/`.

Third-party services (IranFlix, NextMovie, Supabase, Cloudflare) are out of
scope; report issues in those services to their respective owners.

## Secrets

Never commit service-role keys, keystores, signing certificates, API keys or
tokens. Use `platforms/android/keystore.properties.example` and `platforms/android/local.properties.example` as
templates and keep real values in local files or repository secrets.
