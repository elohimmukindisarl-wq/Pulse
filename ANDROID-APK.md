# Pulse Social Android APK

This repository includes an Android WebView wrapper for the deployed Pulse Social website.

## Build an APK on GitHub

1. Open the repository's **Actions** tab.
2. Select **Build Pulse Android APK**.
3. Press **Run workflow** on the main branch.
4. Wait for the workflow to finish successfully.
5. Open the completed run and download the **Pulse-Social-Android-APK** artifact.
6. Extract the ZIP file; it contains `app-debug.apk`.

The APK loads https://stirring-kitsune-b09384.netlify.app/.

## Important

- This workflow creates a **debug APK** for testing and direct installation, not a Play Store release.
- A release build and private signing keystore are required for Play Store distribution. Never commit the keystore or passwords to this repository.
- Internet is required because the Pulse interface and backend are hosted online.
- Camera, microphone, file upload, OAuth redirects and push notifications need device testing and may require native permission/file-picker integration.
