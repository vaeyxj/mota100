# iOS setup for Godot

## Local toolchain status

Verified during bootstrap:
- Xcode active developer directory: `/Applications/Xcode.app/Contents/Developer`
- Xcode version: `26.3`
- Godot app installed at `/Applications/Godot.app`
- Godot shell command is not yet available in PATH
- GitHub CLI is not installed; git remote push will be used directly

## Required checks before iOS export

### 1. Xcode

Verify:

```bash
xcodebuild -version
```

### 2. Command Line Tools selection

Verify:

```bash
xcode-select -p
```

Expected:

```bash
/Applications/Xcode.app/Contents/Developer
```

### 3. Godot export templates

In Godot:
1. Open **Editor > Manage Export Templates**
2. Install templates matching the exact Godot editor version

### 4. Apple signing requirements

For device deployment or App Store distribution, configure:
- Apple Developer account
- signing team
- bundle identifier
- certificates and provisioning managed locally in Xcode/Godot

Do not commit certificates, provisioning profiles, or local signing paths.
