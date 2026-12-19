# Sanitized audit excerpts

| Source | Time shown | Code | Observed result |
| --- | --- | --- | --- |
| Windows Security log | 2026-12-18 10:07:21 PM, DC display | 4725 | Lab administrator disabled the test account |
| Windows Security log | 2026-12-18 10:08:33 PM, DC display | 4729 | Lab administrator removed the test account from `finance_access` |
| Entra sign-in details | 2026-12-19 01:59:53 AM Central | 50105 | Failure. The application required assignment and the test user lacked access |
| Microsoft sign-in error | 2026-12-19 07:59:53 UTC | AADSTS50105 | LAB-SAML-SSO denied the same sign-in attempt |

The browser denial and Entra log matched on both request and correlation identifiers. Identifiers are omitted from these excerpts.
