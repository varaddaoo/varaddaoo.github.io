# Varad Daoo — personal website

Personal academic site built from the al-folio Jekyll starter (layouts live in gems, not in this repo). Deployed to GitHub Pages at the root of `varaddaoo.github.io`, so `baseurl` is intentionally blank.

- Content map: see `README.md`.
- Build/preview needs Homebrew Ruby 3.3: `./preview.sh` (serves http://localhost:4000).
- Source documents (CVs, publisher PDFs, DTU project description) live in `website_source_files/`. That folder is listed in `.gitignore` and in `exclude:` in `_config.yml` so it is never committed or built; keep both entries, and do not put such files anywhere else in the repo.
