# Koine public assets

Images and logos used by the marketing site and docs. Everything here is
**public** and world-readable.

Served at **https://assets.koine.tools** (Cloudflare R2, bucket `koine`).
Consumed through `@koine/assets` (`getKoineAssetUrl("logo/vector/koine-pictogram.svg")`),
never by a hardcoded path that is not in the generated union.

Object keys match the paths in this repo. `graphics/spirit/methaphors/` keeps
that spelling because it is already live.

## Outlined interface pictogram

[`logo/vector/koine-pictogram-outline.svg`](logo/vector/koine-pictogram-outline.svg) is the exact outlined pictogram used in Koine's VS Code sidebar. It uses a 24×24 viewBox, no fill, a 1.5 px `currentColor` stroke, and rounded caps and joins. Inline the SVG to inherit the surrounding text color, or use the file as a CSS mask with `background-color: currentColor`. Its width and height can scale to suit other interfaces.

## Single-color pictogram exports

The monochrome and outlined pictograms are exported at 16, 32, 48, 64, 128, 180, 192, 256, 512, and 1024 px, as `logo/<png|jpg>/<monochrome|outline>-<light|dark>/koine-pictogram-<monochrome|outline>-<light|dark>-<size>.<png|jpg>`. PNGs are transparent. JPGs have a solid background.

| Variant | Use on | Mark | JPG background |
| --- | --- | --- | --- |
| `light` | Light surfaces | `#241c28` | `#f4ebd9` |
| `dark` | Dark surfaces | `#f4ebd9` | `#1a141c` |

## Linocut plates

Every plate in `graphics/spirit/` has a PNG master and two AVIF copies: `<name>.avif` at full size and `<name>-640.avif` at 640 px wide. Pages load the AVIF copies. The PNG is for link previews and browsers without AVIF.

After adding a plate, run `.github/scripts/avif.sh` to write its copies. A blog cover is a 1254×1254 plate named `blog/blog-<post slug>.png`.

## Filenames are immutable

`assets.koine.tools` is cached for **a year at the edge and a year in the
browser**. You cannot republish different bytes under a name that is already
live. A cache purge clears Cloudflare, but nothing can evict a copy a browser
already holds.

To change an asset:

1. Add it under a **new filename**.
2. In the koine repo, run `pnpm assets:sync` and point code at the new path.
3. Leave the old file in place until nothing references it.

Deleting a file from git does **not** remove it from the bucket: the sync runs
without `--delete`.

## The rule is enforced

- **CI** — [`.github/workflows/immutability.yml`](.github/workflows/immutability.yml)
  fails any PR that gives different bytes to a filename that is already tracked.
  The sync workflow repeats the check before uploading. Adding, renaming, and
  deleting pass. Label a PR `allow-overwrite` only when the path has never been
  deployed or fetched.
- **Locally** (optional):

  ```bash
  git config core.hooksPath .githooks
  ```

## Publishing

Push to `main`. [`.github/workflows/sync-r2.yml`](.github/workflows/sync-r2.yml)
mirrors the repo into the bucket.

Comparison is by size, so a re-run does not fix an object's metadata. To rewrite
`Cache-Control` on keys that already exist, run the workflow manually with
`refresh_metadata` enabled.

Required repository secrets: `R2_ACCESS_KEY_ID` and `R2_SECRET_ACCESS_KEY`.
