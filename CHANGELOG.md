## 1.0.0

* First stable release. Public API is now considered stable.
* Bump `plugin_platform_interface` constraint to `^2.1.8`.
* Example: bump `cupertino_icons` to `^1.0.9`.
* iOS: add required `FlutterFramework` Swift Package Manager dependency.
* Tests: replace broken host-platform test with platform-interface, host-aware, and external payment configuration coverage.
* No public API or runtime behavior changes since `0.0.2`.

## 0.0.2

* Package README: add badges (Pub Version, License, Platform).
* README installation example updated to `^0.0.2`.
* Example README: badges, platform support wording, and API table aligned with current behavior (Android returns null/false, no throw).
* No API or behavior changes; documentation and metadata only.

## 0.0.1

* Initial release.
* **iOS only**: Returns the App Store storefront country code (ISO-3166 alpha-3) via StoreKit.
* `AppStoreCountry.getCountryCode()` — returns storefront country (e.g. `"USA"`, `"DEU"`) or `null` if unavailable.
* `AppStoreCountry.isUnitedStates()` — convenience helper for US storefront.
* `AppStoreCountry.setExternalPaymentSupportedCountries(Set<String>)` — configure which storefront countries are treated as supporting external payments (default: `{"USA"}`).
* `AppStoreCountry.isExternalPaymentSupported(String countryCode)` — returns whether the given alpha-3 country code is in the configured supported set.
* On non-iOS platforms (e.g. Android), `getCountryCode()` returns `null` and `isUnitedStates()` returns `false`; the plugin does not throw so callers can branch safely.
* Minimum iOS: 13.0. Uses StoreKit 2 (`Storefront.current`) on iOS 15+ and `SKPaymentQueue.default().storefront` on iOS 13–14.
