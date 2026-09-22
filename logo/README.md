# Koine pictogram bundle

## Recommended files

- `vector/koine-pictogram.svg` — transparent vector master.
- `vector/koine-pictogram-light.svg` — higher-contrast cream fold for white and
  pale backgrounds.
- `vector/koine-pictogram-dark.svg` — lifted navy and aubergine values for dark
  backgrounds.
- `favicon/favicon.svg` — automatically follows the visitor's light/dark theme.
- `favicon/favicon.ico` — compatibility favicon containing 16, 32, and 48 px.
- `favicon/apple-touch-icon.png` — 180 px opaque Apple touch icon.
- `pwa/pwa-icon-192x192.png` and `pwa/pwa-icon-512x512.png` — transparent PWA
  icons.
- `pwa/pwa-maskable-512x512.png` — mask-safe PWA icon on the Koine warm-white
  field.
- `vector/koine-pictogram-monochrome.svg` — single-color mark using
  `currentColor`.

## PNG exports

The `png/light`, `png/dark`, and `png/master` directories contain transparent
exports at 16, 32, 48, 64, 128, 180, 192, 256, 512, and 1024 px.

Use the light variant on white or pale surfaces and the dark variant on charcoal
or black surfaces. Use the master when its surrounding color is controlled.

## Basic website setup

```html
<link rel="icon" href="/favicon.svg" type="image/svg+xml">
<link rel="icon" href="/favicon.ico" sizes="any">
<link rel="apple-touch-icon" href="/apple-touch-icon.png">
```

For a PWA manifest:

```json
{
  "icons": [
    {
      "src": "/pwa-icon-192x192.png",
      "sizes": "192x192",
      "type": "image/png",
      "purpose": "any"
    },
    {
      "src": "/pwa-icon-512x512.png",
      "sizes": "512x512",
      "type": "image/png",
      "purpose": "any"
    },
    {
      "src": "/pwa-maskable-512x512.png",
      "sizes": "512x512",
      "type": "image/png",
      "purpose": "maskable"
    }
  ]
}
```

