# Camera Liquid Glass — Stage 5 pipeline test

This is a minimal Theos tweak project. Its only job right now is to prove the
whole build → install pipeline works on your iPhone 6s (iOS 15, Dopamine
rootless) *without* installing Theos on your Windows laptop. Once this loads
cleanly with no crashes, we move to Stage 3/4 and start actually hooking the
Camera view hierarchy.

## How it builds (no Theos install required)

This repo builds itself in the cloud via GitHub Actions:

1. Create a new **GitHub repo** and push these files to it (any text editor,
   e.g. VS Code on Windows, is all you need locally — `git` is the only tool
   to install).
2. GitHub's servers check out the repo, install Theos + the iOS SDK + `ldid`
   automatically (see `.github/workflows/build.yml`), and run
   `make package THEOS_PACKAGE_SCHEME=rootless`.
3. Go to the **Actions** tab on your repo → click the latest run →
   download the `CameraLiquidGlass-deb` artifact (a zip containing the
   `.deb`).

If the build fails because the SDK version (`15.5` in the `Makefile`) isn't in
Theos's default SDK set, check https://github.com/theos/sdks for the closest
available version and adjust the `TARGET` line in `Makefile`.

## Getting the .deb onto your iPhone 6s

Since you're on Windows with no direct install path:

1. Install **OpenSSH** and **Filza** on the phone via Sileo (both are on the
   default repos).
2. On the laptop, use an SFTP client like **WinSCP** to connect to the
   phone's IP over Wi-Fi (default rootless SSH port is still 22; username
   `mobile`, password `alpine` unless you changed it).
3. Copy the `.deb` into somewhere like `/var/mobile/Documents/`.
4. On the phone, open it in **Filza** and tap **Install**.

Alternatively, once the pipeline above works, we can add a step to
`build.yml` that attaches the `.deb` to a GitHub Release — then you can just
download it straight from Safari on the phone and Filza installs it directly.

## Checking it worked

Open Console-style logs (e.g. via a syslog viewer tweak, or `idevicesyslog`
if you have libimobiledevice on the laptop) and launch Camera. You should see:

```
[CameraLiquidGlass] loaded into process: Camera
```

Camera should look and behave completely normally — this stub doesn't hook
anything yet.

## What's next (once this is confirmed working)

- **Stage 1**: finish the architecture analysis of LiquidAss (which classes
  it references vs. actually hooks) to understand backdrop/blur technique
  choices — without copying its code.
- **Stage 3**: map the real Camera.app view hierarchy on iOS 15 (bottom
  toolbar, mode selector, shutter container) to pick real hook points.
- **Stage 4+**: replace the `%ctor` stub in `Tweak.xm` with actual `%hook`
  blocks that insert glass containers behind the real controls.

## Note on the `control` file

`Depends: mobilesubstrate (>= 0.9.5000), firmware (>= 15.0)` matches what
your installed LiquidAss package itself declares — Dopamine's ElleKit
provides a `mobilesubstrate` compatibility shim, so this is the safe,
tested-working dependency line for your exact setup.
