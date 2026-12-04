# SwiftDrop — first Android MVP

This project is a **demo MVP**, not a production delivery platform yet.

## Included in this first build
- Welcome screen and role selection
- Customer food screen with sample restaurants and dishes
- Cart and demo checkout
- Parcel details form
- Order tracking screen (sample status only)
- Delivery partner demo dashboard and status selector
- Admin dashboard with sample metrics

## Important limitations
- Login/OTP is not connected to an SMS provider.
- Orders and parcel requests are not stored on a server.
- Checkout does not collect money.
- Tracking is sample UI; there is no GPS/live driver location.
- Admin and delivery partner areas are not secured. Do not publish this demo for real customers.

A production release needs a backend/database, secure role-based authentication, restaurant/menu management, order dispatch, payment gateway integration, notifications, and privacy/security work.

## Build an APK using GitHub Actions
1. Create a GitHub account and a new **private** repository named `swiftdrop`.
2. Upload the contents of this ZIP into the repository (the `lib` folder, `pubspec.yaml`, and `.github` folder must be at the repository root).
3. Open the repository's **Actions** tab.
4. Select **Build SwiftDrop APK** and press **Run workflow**.
5. Wait for the workflow to finish successfully.
6. Open the completed workflow run, find **Artifacts**, and download `SwiftDrop-APK`. Extract it to get `app-release.apk`.

The GitHub Actions workflow in `.github/workflows/build-apk.yml` performs the Android build in GitHub's cloud runner. You do not need to install Flutter on your iPhone.

## App identity
- App name: SwiftDrop
- Android application ID: default Flutter template ID until a unique production ID is configured.
