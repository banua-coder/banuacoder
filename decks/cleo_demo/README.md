# Cleo Membership preview

Run `flutter pub get`, `flutter test` and `bash release.sh` in this folder. Keep the generated keystore and password private. The demo uses sample data only. It requires an online time check on launch and resume and discards the session on backgrounding. The countdown cannot be renewed by reinstalling.

The marketing host serves the two Astro pages under `/proposal/`. The PHP gate expects `cleo-demo-2026/membership.apk` and a write-once Unix timestamp file named `published` in the same private folder, beside public_html. Publish the timestamp last. Never put the APK in public_html. At 168 hours the endpoint returns HTTP 410 for downloads and zero seconds for the app. The private binary can then be removed without removing the timestamp or endpoint.

Run `bash ../studio/render.sh` on macOS with STUDIO_ROOT pointing to the standalone Archipelago UI Studio checkout. It renders Cleo and Sipabeta from a scratch copy so the active Studio checkout stays untouched. The website uses the resulting WebP files. The source of the client presentations is `src/pages/proposal/[client].astro`.
