# Contact form delivery

The public **Request a demo** form posts to the Pages Function at
`/api/contact`. The function sends a transactional email through Resend.
Nothing is delivered until the following production bindings are configured in
Cloudflare Pages for the `r-link-web` project.

| Name | Cloudflare type | Value |
| --- | --- | --- |
| `RESEND_API_KEY` | **Secret** (encrypted) | A Resend API key beginning with `re_` |
| `CONTACT_TO_EMAIL` | Text variable | The inbox that should receive demo requests |
| `CONTACT_FROM_EMAIL` | Text variable | A verified Resend sender, for example `R//LINK <contact@r-link.site>` |

## Setup

1. Create a Resend account, verify a sending domain/sender, and create an API
   key with sending permission. Do not put this key in Git or in a Pages build
   variable.
2. In Cloudflare, open **Workers & Pages → r-link-web → Settings → Variables
   and Secrets**. Add the three values above to the **Production** environment.
   Mark only `RESEND_API_KEY` as **Encrypt**.
3. Redeploy the project after saving the bindings. Pages Functions receive
   environment changes on a deployment.
4. Submit a test request from `https://r-link.site`. The recipient receives a
   plain-text email and can reply directly to the submitter using `Reply`.

The endpoint accepts only same-origin requests from the Pages deployment or the
two public R//LINK domains, validates field sizes and email syntax, and ignores
a hidden honeypot field. For a higher-volume public launch, add Cloudflare
Turnstile and rate limiting before promoting the form broadly.
