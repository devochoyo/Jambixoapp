# Jambixo

A JAMB practice app built with Flutter (package `com.cbt.jambixo`).

## Release signing

No signing credentials are stored in this repository. `android/app/build.gradle.kts`
reads them from environment variables, which the GitHub Actions workflow fills from
repository secrets.

Add these under **Settings > Secrets and variables > Actions**:

| Secret | Value |
| --- | --- |
| `ANDROID_KEYSTORE_BASE64` | Your `.jks` keystore, base64-encoded |
| `ANDROID_KEYSTORE_PASSWORD` | Keystore password |
| `ANDROID_KEY_ALIAS` | Key alias inside the keystore |
| `ANDROID_KEY_PASSWORD` | Password of that key |

Encode the keystore:

```bash
# Linux / macOS
base64 -w0 your-keystore.jks        # macOS: base64 -i your-keystore.jks
```
```powershell
# Windows PowerShell
[Convert]::ToBase64String([IO.File]::ReadAllBytes("your-keystore.jks"))
```

## Firebase config

`android/app/google-services.json` is not committed. Add its full contents (open the
file, copy everything) as one more secret:

| Secret | Value |
| --- | --- |
| `GOOGLE_SERVICES_JSON` | The complete contents of `google-services.json` |

For local builds, download the file from the Firebase console and place it at
`android/app/google-services.json` (it is git-ignored).

## Building

Push to `main` (or run the workflow manually) and the signed APK and AAB are uploaded
as build artifacts. The log prints the APK's signing certificate fingerprint.

### Local release builds

Without the environment variables, release builds use the debug key. To sign locally,
create `android/key.properties` (git-ignored):

```
storeFile=/absolute/path/to/your-keystore.jks
storePassword=...
keyAlias=...
keyPassword=...
```
