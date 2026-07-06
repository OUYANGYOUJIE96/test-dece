# iOS Build Guide for GitHub Actions

## Overview

This guide explains how to set up GitHub Actions to build iOS/IPA files for the Decent app.

## Prerequisites

1. **Apple Developer Account** ($99/year) - Required for code signing and distribution
2. **GitHub Repository** - The project must be hosted on GitHub

## Two Build Paths

### Path 1: Development Build (No Distribution Cert Required)

For testing on your own devices or simulators:
- Uses automatic code signing
- No distribution certificate needed
- Can only install on devices registered in your Apple Developer account
- Use workflow: `.github/workflows/ios-build.yml`

### Path 2: Release Build (Full Distribution)

For App Store/TestFlight distribution:
- Requires distribution certificate and provisioning profile
- Use workflow: `.github/workflows/release.yml` (existing)

---

## Path 1: Setting Up Development Build

### Step 1: Create App ID in Apple Developer Portal

1. Go to [Apple Developer Portal](https://developer.apple.com/account/)
2. Select **Certificates, Identifiers & Profiles**
3. Create a new **App ID** (Bundle ID: `net.tadel.reaprime` or your custom ID)

### Step 2: Configure Xcode Project

1. Open `ios/Runner.xcodeproj` in Xcode
2. Select **Runner** project
3. Go to **Signing & Capabilities**
4. Select your **Team** (Apple Developer account)
5. Set **Bundle Identifier** to match your App ID

### Step 3: Run the Workflow

1. Go to your GitHub repository
2. Click **Actions** tab
3. Select **Build iOS App** workflow
4. Click **Run workflow**
5. Choose build mode (`debug` or `release`)
6. Click **Run workflow**

### Step 4: Download the IPA

After the workflow completes:
1. Go to the workflow run
2. Scroll to **Artifacts** section
3. Download `ios-ipa-release` or `ios-ipa-debug`

---

## Path 2: Setting Up Full Release Build

### Required GitHub Secrets

| Secret Name | Description | How to Obtain |
|-------------|-------------|---------------|
| `APPLE_DISTRIBUTION_CERTIFICATE_P12` | Distribution certificate (base64) | Export from Keychain Access |
| `APPLE_DISTRIBUTION_CERTIFICATE_PASSWORD` | Certificate password | Set when exporting |
| `IOS_PROVISIONING_PROFILE_B64` | Provisioning profile (base64) | Download from Apple Developer Portal |
| `IOS_PROVISIONING_PROFILE_NAME` | Profile name | From Apple Developer Portal |
| `TEAM_ID` | Apple Team ID | From Apple Developer Portal |
| `APP_STORE_CONNECT_API_KEY_ID` | API Key ID | Create in App Store Connect |
| `APP_STORE_CONNECT_API_ISSUER_ID` | API Issuer ID | From App Store Connect |
| `APP_STORE_CONNECT_API_KEY_P8` | API Key (base64 .p8 file) | Download from App Store Connect |

### How to Obtain Each Secret

#### 1. Distribution Certificate

```bash
# Export from Keychain Access on Mac:
# 1. Open Keychain Access
# 2. Find "Apple Distribution: Your Name" certificate
# 3. Right-click > Export
# 4. Save as .p12 with password

# Convert to base64:
base64 -i certificate.p12 | tr -d '\n'
```

#### 2. Provisioning Profile

```bash
# Download from Apple Developer Portal:
# 1. Go to Certificates, Identifiers & Profiles
# 2. Create or download your provisioning profile

# Convert to base64:
base64 -i profile.mobileprovision | tr -d '\n'
```

#### 3. Team ID

- Found in [Apple Developer Portal](https://developer.apple.com/account/#/membership/)
- Look for "Team ID" field

#### 4. App Store Connect API Key

1. Go to [App Store Connect](https://appstoreconnect.apple.com/)
2. Select **Users and Access**
3. Select **Keys** tab
4. Click **Generate API Key**
5. Download the `.p8` file

```bash
# Convert .p8 file to base64:
base64 -i AuthKey_XXX.p8 | tr -d '\n'
```

### Setting Up GitHub Secrets

1. Go to your GitHub repository
2. Click **Settings** > **Secrets and variables** > **Actions**
3. Click **New repository secret**
4. Add each secret one by one

---

## Workflow Files

### ios-build.yml (Development Build)

Manually triggered workflow for development testing:
- Uses automatic signing
- Outputs IPA and xcarchive as artifacts
- No distribution cert required

### release.yml (Full Release)

Automatically triggered on tag push:
- Full distribution to TestFlight/App Store
- Requires all signing secrets

---

## Troubleshooting

### Common Issues

**1. Code signing error: No signing certificate "Apple Distribution" found**
- Ensure your distribution certificate is properly exported and added to secrets
- Verify the certificate password is correct

**2. Provisioning profile not found**
- Double-check `IOS_PROVISIONING_PROFILE_NAME` matches the profile name exactly
- Ensure the profile includes all required devices (for ad-hoc)

**3. CocoaPods installation failure**
- Clear the cache in GitHub Actions
- Run `pod repo update` before `pod install`

**4. Flutter build fails with "Could not build the application for the simulator"**
- Try disabling Swift Package Manager: `flutter config --no-enable-swift-package-manager`
- Run `flutter clean` before building

---

## Useful Commands

```bash
# Build iOS (no codesign)
flutter build ios --release --no-codesign

# Build IPA
flutter build ipa --release

# Clean build
flutter clean
flutter pub get
cd ios && pod install && cd ..
```

---

## Notes

- GitHub Actions provides free macOS runners for public repositories
- Private repositories have limited free minutes per month
- iOS builds typically take 10-15 minutes on GitHub Actions
- Always keep your certificates and profiles up to date
- Remember to renew your Apple Developer membership annually