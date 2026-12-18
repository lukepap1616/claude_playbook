---
name: launch-check
description: Pre-launch security, cost and compliance checklist for a web app before its first public release, or after adding login, payments, a database, email or a paid API. Run only when the user asks for it by name.
---

Check each item against the real code and services, not by assumption. For each, report pass, fail or not applicable, with the evidence (command output, file and line, or screenshot). Fix nothing without my yes; list fixes in order of risk.

1. **Secrets:** search the built client bundle and git history for keys (`gitleaks detect` if installed, otherwise `git log -p | grep -iE 'sk_live|service_role|api[_-]?key'`, and the build output folder). Only public or anon keys may reach the browser. Anything leaked must be rotated. GitHub push protection is on.
2. **Database access:** row-level security is on for every table the browser can reach, with policies. Query every table with the anon key and expect denial; try reading another user's rows as a second user.
3. **Storage and uploads:** buckets are private unless a file is meant to be public; uploads check type and size; private files use signed URLs.
4. **Server auth:** every API route and admin page checks the session and role on the server. Call each one with `curl` while logged out.
5. **Environments:** dev and production use separate databases, keys and payment modes. Production variables live in the host's dashboard, not the repo.
6. **Backups:** automatic backups or point-in-time recovery are on, and the rollback step for a bad deploy is written in project memory.
7. **Payments (if any):** live keys only in production; webhook signatures verified; event ids stored so duplicates and out-of-order events are harmless; prices set on the server; card details only through Stripe Checkout or Elements. Suggest a live small purchase and refund for me to do.
8. **Cost limits:** spending caps or billing alerts on the host and email provider, and a hard monthly limit on every AI key. Rate limits plus a captcha or honeypot on public forms.
9. **AI features (if any):** per-user rate and token limits, an output-token cap, no unlimited anonymous use, no AI tool call that acts with admin rights, user text treated as untrusted (prompt injection). If people chat with an AI or see AI-generated media, it is labelled as AI (EU AI Act transparency, from 2 Aug 2026).
10. **Email (if sending):** SPF, DKIM and DMARC pass. Outreach uses a separate sending domain. Every email has a postal address and a working unsubscribe, and opt-outs are kept.
11. **Legal and user rights:** privacy policy matching what is actually collected, terms, a consent banner before non-essential analytics for EU/UK visitors, an in-app "delete my account" that also removes data at Stripe, email and analytics providers, and a way to export a user's data.
12. **Web basics:** security headers (CSP, HSTS), CORS limited to your domains, any "fetch this URL" feature blocks internal addresses, `npm audit` has no high findings, Lighthouse accessibility passes, title, description, social preview tags and sitemap exist, domain has registrar lock and auto-renew.
13. **Monitoring:** error alerts and an uptime check reach a person; 404 and 500 pages work.
14. **Runbook:** project memory or docs/ lists where every key lives and how to rotate it.

End with: blockers (must fix before launch), should-fix, and what you could not check and why.
