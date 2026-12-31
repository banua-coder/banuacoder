# Cleo Membership preview

Run `flutter pub get`, `flutter test` and `bash release.sh` in this folder. Keep the generated keystore and password private. The demo uses sample data only. It requires an online time check on launch and resume and discards the session on backgrounding. The countdown cannot be renewed by reinstalling.

The marketing host serves the two Astro pages under `/proposal/`. The PHP gate expects `cleo-demo-2026/membership.apk` and a write-once Unix timestamp file named `published` in the same private folder, beside public_html. Publish the timestamp last. Never put the APK in public_html. At 168 hours the endpoint returns HTTP 410 for downloads and zero seconds for the app. The private binary can then be removed without removing the timestamp or endpoint.

The demo imports the same kit as Studio. It keeps transactions in memory. The sample member starts with 1,240 points. Each point is worth Rp100. The demo accepts any whole number from 100 through the available balance and simulates a discount. No POS, real customer data or production credentials are involved.

From this directory, run `CLIENT=cleo bash ../studio/render.sh` on macOS with STUDIO_ROOT pointing to the standalone Archipelago UI Studio checkout. Omit CLIENT to render both proposals. For the editor, run `python3 ../studio/install.py "$STUDIO_ROOT"`, then run `flutter pub get` and `flutter run -d chrome -t lib/main_cleo.dart` from the Studio app folder. Edit the packages in decks/studio first. Running the installer again refreshes its generated copies. Sipabeta remains the default entry point.

To refresh the three reference views, run `python3 ../studio/capture_original.py /path/to/cleo_membership`. This uses the December 2026 working tree's Flutter test fixtures in a temporary directory. The captures show individual screens with mock repositories and omit the outer app shell. The Slidev source is `../bapenda-kota-palu/cleo.md` and the mobile summary lives in `../../src/pages/proposal/[client].astro`.
