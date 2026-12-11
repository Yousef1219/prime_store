# PRIME — Flutter storefront

A complete Flutter implementation of the **PRIME** e-commerce design: 12 screens in light and dark,
built on Clean Architecture (domain / data / presentation), with the design's own tokens, type scale
and components.

| Home | Home (dark) | Browse |
|---|---|---|
| ![home](docs/screenshots/01-home.png) | ![home dark](docs/screenshots/02-home-dark.png) | ![browse](docs/screenshots/03-browse.png) |

| Product details | Shopping bag | Sign in (dark) |
|---|---|---|
| ![details](docs/screenshots/04-product-details.png) | ![cart](docs/screenshots/07-cart.png) | ![sign in](docs/screenshots/05-sign-in-dark.png) |

## Screens

1. Splash — wordmark and tagline
2. Home — categories, special offers panel, featured products, brands, best sellers, top rated
3. Browse — category rail, sub-category chips and tiles, brands
4. All Products — search, sort chips, results grid
5. Product Details — gallery with thumbnails, colour swatches, sizes, expandable sections, sticky add-to-bag bar
6. Shopping Bag — line items, quantity steppers, promo code, payment breakdown, checkout
7. Saved — All / In Bag / Not In Bag tabs
8. Account — profile, stats, orders, addresses, payment methods, preferences, sign out
9. Menu — shop, account and support links
10. Sign In
11. Create Account
12. Reset Password

## Architecture

```
lib/
  app/                     composition root (DI), router, app widget
  core/                    theme tokens, shared widgets, utils, failures
  features/<feature>/
    domain/                entities, repository contracts, use cases
    data/                  models, data sources, repository implementations
    presentation/          cubits, pages, widgets
```

Every feature follows the same three layers, and dependencies only point inward:
presentation → domain ← data. The composition root (`lib/app/di/injector.dart`) is the only place
that knows which data source is in use.

State management is `flutter_bloc` (Cubits with immutable, equatable states). No widget talks to a
data source directly.

### Features

| Feature | Domain | Data | Presentation |
|---|---|---|---|
| catalog | `Product`, `ProductCategory`, `Brand`, `HomeFeed`, `CatalogRepository`, use cases | `CatalogAssetDataSource` (bundled JSON), `CatalogRepositoryImpl` | `HomeCubit`, `BrowseCubit`, `ProductsCubit`, Home / Browse / All Products |
| product details | — (uses catalog use cases) | — | `ProductDetailsCubit` |
| cart | `CartItem`, `CartSummary`, `CartRepository`, use cases | `CartRepositoryImpl` (in-memory) | `CartCubit`, Shopping Bag |
| favorites | `FavoritesRepository` | `FavoritesRepositoryImpl` | `FavoritesCubit`, Saved |
| auth | `AppUser`, `AuthRepository` | `AuthRepositoryImpl` | `AuthCubit`, Sign In / Create Account / Reset Password |
| account, menu, shell, splash | — | — | pages |

## Design tokens

Taken from the design system page in the Figma file, not approximated:

| Token | Value |
|---|---|
| Primary | `#1B43B8` |
| Background (light) | `#F6F7F9` |
| Surfaces (light) | `#FFFFFF`, `#EFF1F4`, `#ECEEF2` |
| Background (dark) | `#0B0D12` |
| Surfaces (dark) | `#14171F`, `#1B1F2A`, `#222834` |
| Radii | 8 / 12 / 16 / 999 |
| Spacing | page 20, gutter 12, section 24 |
| Display | Space Grotesk 700 — 32/36, 24/30, 20/26 |
| UI text | Plus Jakarta Sans — 700 16/22, 400 14/20 |
| Prices and labels | JetBrains Mono 600 — 14/20 |

All three fonts are bundled in `assets/fonts`, so nothing is fetched at runtime.

## Running

```bash
flutter pub get
flutter run                  # device or emulator
flutter run -d chrome        # web
flutter analyze
```

## Data

`assets/data/catalog.json` holds 29 products, 18 categories and 6 brands, with product photography in
`assets/images`. The catalog is read through `CatalogRepository`, so replacing
`CatalogAssetDataSource` with a REST or GraphQL client is a one-file change: nothing in `domain` or
`presentation` needs to move.

## What is real and what is a stand-in

- Real: navigation, cart maths (subtotal, free delivery over EGP 1,500, promo `PRIME10`, totals),
  favorites, theme switching, form validation, filtering and sorting.
- Stand-in: there is no backend. Auth, cart and favorites live in memory for the session, and
  checkout shows a confirmation sheet without taking payment. Google sign-in is a placeholder button
  because it needs an OAuth client.
- Verified: `flutter analyze` clean and `flutter build web --release` builds; the screens above were
  captured from that build.

## Try it without installing

https://yousef1219.github.io/prime_store/ - the same app running on GitHub Pages. Opens in any
browser on a phone or a laptop, nothing to install. The page is built from this repo with
`flutter build web --release --base-href /prime_store/` and published from the `gh-pages` branch.

## Android APK

Releases: https://github.com/Yousef1219/prime_store/releases

The APK is built by the `Release APK` workflow (`.github/workflows/release-apk.yml`) on every `v*`
tag, and attached to that tag's release. It is signed with a test key, not published through the Play
Store, so Android shows a warning the first time: allow "install unknown apps" for whichever app
opened the download, then tap install anyway. Play Protect may also flag it as an unknown app; that
is expected for a side-loaded APK.

To build it yourself: `flutter build apk --release`, output in
`build/app/outputs/flutter-apk/app-release.apk`.

## Phone sizes

Every screen is checked at three phone widths in both themes:

| Size | Logical pixels | Example device |
| --- | --- | --- |
| Small | 360 x 640 | older compact Android phones |
| Normal | 390 x 844 | iPhone 13/14/15, Pixel 6/7 |
| Large | 430 x 932 | iPhone 15 Pro Max, Pixel 8 Pro |

`test/responsive_test.dart` renders each screen at those sizes, in light and dark, with the bundled
fonts loaded, and fails on any `RenderFlex` overflow or layout exception:

```bash
flutter test test/responsive_test.dart
```

The screenshots in `docs/screenshots/responsive` are the same screens captured from a release web
build at those widths.
