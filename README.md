# nicoleacardoza.com

One-page site for Nicole Cardoza. Static HTML — no build step. This repo is ready to deploy two ways.

---

## Path A — GitHub Pages (free, HTTPS, fastest)

The `.github/workflows/deploy.yml` workflow auto-publishes on every push to `main`, and `CNAME` sets the custom domain to `nicoleacardoza.com`.

**One time:**
1. Create an empty GitHub repo (e.g. `nicole-cardoza/site`).
2. Push this folder to it:
   ```bash
   git init && git add . && git commit -m "Launch site"
   git branch -M main
   git remote add origin https://github.com/<you>/<repo>.git
   git push -u origin main
   ```
3. In the repo: **Settings → Pages → Build and deployment → Source: GitHub Actions.**
4. The workflow runs and the site goes live at `https://<you>.github.io/<repo>/` and, once DNS is set, at `nicoleacardoza.com`.

**DNS (at your registrar):** point the apex `nicoleacardoza.com` at GitHub Pages with four A records — `185.199.108.153`, `185.199.109.153`, `185.199.110.153`, `185.199.111.153` — and a `CNAME` for `www` → `<you>.github.io`. Keep Squarespace live until Pages shows green.

After launch, every change is just `git push` — the site redeploys itself.

---

## Path B — AWS S3 + CloudFront

If you'd rather serve from CloudFront:
1. Create an S3 bucket for the site and a CloudFront distribution with that bucket as origin (default root object `index.html`, custom error 404 → `/404.html`).
2. Add `nicoleacardoza.com` as an alternate domain on the distribution with an ACM certificate.
3. Deploy with the included script:
   ```bash
   ./deploy-aws.sh <your-s3-bucket> <your-cloudfront-distribution-id>
   ```
4. **DNS:** point `nicoleacardoza.com` (A/ALIAS) at the CloudFront domain.

You can also combine both: keep the source on GitHub and let a small deploy workflow run `deploy-aws.sh` on push (needs AWS keys stored as repo secrets).

---

## Before public launch
- Add photos to `images/` and wire them into `index.html` (see `images/README.txt` and the comment at the top of `index.html`).
- Everything else — email, newsletter, meta, sitemap, 404 — is already set.
