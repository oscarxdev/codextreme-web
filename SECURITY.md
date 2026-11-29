# Security Policy

## Supported Versions

The site is continuously deployed from `main`; only the latest released
version (and `main`) receives security fixes.

| Version | Supported          |
| ------- | ------------------ |
| 1.5.x   | :white_check_mark: |
| < 1.5   | :x:                |

## Reporting a Vulnerability

**Please do not report security issues through public GitHub issues.**

Use GitHub's private vulnerability reporting:

1. Open the repository's **Security** tab.
2. Click **Report a vulnerability**.
3. Describe the issue, the affected page/component, and reproduction steps.
   Attachments (screenshots, proof-of-concept) are welcome.

You can also use this direct link:
<https://github.com/oscarxdev/codextreme-web/security/advisories/new>

### What to expect

- **Acknowledgement:** within 72 hours (usually much sooner).
- **Triage:** we confirm the impact and affected versions within 7 days.
- **Fix:** critical and high severity issues are prioritised; we aim to ship a
  fix within 30 days, coordinated with you.
- **Credit:** we will credit you in the advisory unless you prefer to stay
  anonymous.

## Scope

In scope:

- Source code, build configuration and deployment files in this repository.
- Vulnerable dependencies shipped to browsers/builds.
- Cross-site scripting, injection, open redirects, clickjacking or missing
  security headers on `codextreme.es`.

Out of scope:

- Third-party binaries, ISO images, installers and external sites linked from
  the site (report those to their respective maintainers).
- Denial of service through traffic flooding or third-party hosting providers.
- Social engineering and physical attacks.
- Issues requiring a compromised device or already-privileged local access.

## Hardening notes for contributors

- Keep dependencies patched; `pnpm audit` must stay clean.
- Never set `allowedHosts: true` for the dev/preview server.
- Do not commit secrets. `.env*` files are git-ignored; use environment
  variables in deployment instead.
