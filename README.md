# Socios.com × Chiliz — Global Distribution Map

One-pager on what actually gates **cross-border distribution of a tokenised club security** — the rule, the country matrix, the Brazil routes, and what the answer implies for the architecture. Written for the founder discussion on distributing an EU- or US-issued on-chain security into Brazil and beyond. Companion to the [Global Fan Equity](https://github.com/BrunoPessoa22/socios-fan-equity-deck) and [Global Club Credit](https://github.com/BrunoPessoa22/socios-club-credit-deck) institutional decks.

- **Live:** https://distribution.brunopessoa.com (+ `/global-distribution-map.pdf`)
- **`index.html`** — the built page, fully self-contained (fonts + logos inlined as data URIs). Dark, responsive, prints to exactly 4 A4 pages.
- **`dist.tpl.html`** — the editable source. All copy and styles live here; placeholders `__SOCIOS__`, `__CHILIZ__`, `__SECURITIZE__` and `/*__FONTFACE__*/` are filled by the build.
- **`build.py`** — inlines `assets/` into the template → writes `index.html`.

## Editing workflow

```bash
python3 build.py                       # never edit index.html directly

"/Applications/Google Chrome.app/Contents/MacOS/Google Chrome" \
  --headless=new --disable-gpu --no-pdf-header-footer \
  --print-to-pdf="$PWD/global-distribution-map.pdf" "file://$PWD/index.html"

git add -A && git commit -m "..." && git push

# git push does NOT auto-deploy — trigger Coolify explicitly
curl -X POST -H "Authorization: Bearer $COOLIFY_TOKEN" -H "User-Agent: Mozilla/5.0" \
  "https://coolify.brunopessoa.com/api/v1/deploy?uuid=$APP_UUID&force=true"
```

Print calibration is tight — the document is tuned to break at exactly 4 A4 pages. Re-check the page count after any copy change.

## Brand

Official Socios.com kit: ground Eerie Black `#212121` · Persian Blue `#1833CB` as fills only · Tomato Orange `#FF5132` as the text/number accent · Anti-flash White `#EAEBEB`. Headlines Space Grotesk, body Manrope, term-sheet voice Space Mono. Same system as the two institutional decks.

## Content notes

- **The thesis:** regulation attaches to the offer and the intermediation, never to the wrapper. On-chain changes settlement and custody; it does not change who may sell what to whom.
- **Tiering:** Tier 1 = a retail lane can be built (EU/EEA, CH, LI, UK, US, BR via a local wrapper) · Tier 2 = professional-only, open today (BR professional, UAE, SG, HK) · Tier 3 = marketing geo-fence (TR, JP for a foreign issue, uncleared markets).
- **Brazil:** CVM Parecer de Orientação 40/2022 makes equity and receivable tokens securities; foreign paper is professional-investor only, so retail requires a locally issued mirror — Res. 88 crowdfunding (R$15m/12 months ≈ 151,000 packs at R$99), a full Res. 160 offering, or a BDR (custodial by construction). FX is liberalised (Lei 14.286/2021) and offshore assets are taxed at a flat 15% (Lei 14.754/2023), so the constraint binds the seller, not the buyer.
- **The licence trap:** a MiCA CASP permission does not cover a security — tokenised equity and debt are MiFID II financial instruments and MiCA excludes them. Socios Europe's CASP licence is the Fan Token rail, not the equity rail.
- Regulatory positions stated as at 20 August 2026. Working note, not legal advice — every lane needs local counsel before an offer is made.
