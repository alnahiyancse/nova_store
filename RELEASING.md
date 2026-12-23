# Releasing Nova Store

Nova Store uses GitHub Actions to automatically analyze, test, build, verify, and publish Android APKs for **ARM64 (64-bit)**, **ARMv7 (32-bit)**, and **Universal (ARM64 + ARMv7)**. You do **not** need Android Studio or local APK build tools installed.

## 1. Update the application version

Edit `version:` in `pubspec.yaml`:

```yaml
version: 1.2.0+2
```

- The part before `+` (`1.2.0`) is the semantic version (`versionName`) and **must match** the Git tag (`v1.2.0`).
- The part after `+` (`2`) is the Android build number (`versionCode`). Increment it for every release.

## 2. Create and push a version tag

```bash
git add .
git commit -m "Release v1.2.0"
git push origin main
git tag v1.2.0
git push origin v1.2.0
```

For a **prerelease** (e.g., beta/rc), append a suffix to the tag while keeping the base version in `pubspec.yaml`:

```bash
git tag v1.2.0-beta.1
git push origin v1.2.0-beta.1
```

GitHub Actions automatically marks prereleases as `prerelease: true` and does **not** move the `latest` release badge.

## 3. How automatic releases work

When a `v*.*.*` tag is pushed, `.github/workflows/release.yml`:

1. Checks that the tag matches `pubspec.yaml` and fails if they differ.
2. Refuses to overwrite an already-published release with the same tag.
3. Sets up **Temurin JDK 17** and **Flutter stable**.
4. Applies Android release signing from GitHub Secrets (if configured).
5. Runs `flutter pub get`, `flutter analyze`, and `flutter test`.
6. Builds three distinct release APKs:
   - `NovaStore-vX.Y.Z-arm64.apk` — 64-bit (`arm64-v8a`)
   - `NovaStore-vX.Y.Z-arm32.apk` — 32-bit (`armeabi-v7a`)
   - `NovaStore-vX.Y.Z-universal.apk` — Universal (`arm64-v8a` + `armeabi-v7a`)
7. Inspects every APK with `unzip -l` to confirm it contains **only** the expected native libraries and is non-empty.
8. Generates `SHA256SUMS.txt`, uploads workflow artifacts, and publishes the GitHub Release with auto-generated release notes.

## 4. Configure Android release signing (optional)

Go to **GitHub Repository → Settings → Secrets and variables → Actions** and add these **Repository Secrets**:

| Secret | Description |
| --- | --- |
| `KEYSTORE_BASE64` | Base64-encoded contents of your `.jks` / `.keystore` file |
| `KEYSTORE_PASSWORD` | Password for the keystore |
| `KEY_ALIAS` | Key alias inside the keystore |
| `KEY_PASSWORD` | Password for the key alias |

To encode your keystore safely on Windows PowerShell:

```powershell
[Convert]::ToBase64String([IO.File]::ReadAllBytes("upload-keystore.jks")) | Set-Clipboard
```

> **Never commit** `*.jks`, `*.keystore`, or `android/key.properties`. They are already listed in `.gitignore`.

To make releases **fail** if signing secrets are missing, add a **Repository Variable** named `REQUIRE_RELEASE_SIGNING` with value `true`.

## 5. Nightly builds

`.github/workflows/nightly.yml` runs daily at **03:00 UTC** (or manually via **Actions → Nightly Build → Run workflow**). Nightly builds:

- Use filenames like `NovaStore-nightly-20261223-abc1234-arm64.apk`.
- Upload downloadable artifacts (retained for 14 days).
- Update a dedicated `nightly` prerelease without touching stable releases.

## 6. Downloading released APKs

Open the repository's **Releases** page and pick the APK matching your device:

- **Most modern Android devices:** `NovaStore-vX.Y.Z-arm64.apk`
- **Older 32-bit Android devices:** `NovaStore-vX.Y.Z-arm32.apk`
- **Unsure:** `NovaStore-vX.Y.Z-universal.apk`

## 7. Troubleshooting failed builds

- **Version mismatch:** Ensure `pubspec.yaml` (`version: X.Y.Z+N`) matches the tag (`vX.Y.Z` or `vX.Y.Z-beta.1`).
- **Release already exists:** Create a new tag instead of reusing an existing one.
- **Analyze / test failure:** Check the workflow logs in the **Actions** tab and run `flutter analyze` and `flutter test` locally before re-tagging.
- **Missing signing secret:** If `REQUIRE_RELEASE_SIGNING=true`, verify all 4 secrets are set under **Settings → Secrets and variables → Actions**.
- **ABI verification failure:** Confirm `android/app/build.gradle.kts` keeps the `universalApk` flag and `arm64-v8a` / `armeabi-v7a` split configuration intact.
