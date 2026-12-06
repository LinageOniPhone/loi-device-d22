# loi-device-d22 — LineageOS 24 (Android 17) Device Tree for iPhone X (`d22` / `d221`)

This repository is the LineageOS 24 (`android-17`) device tree for the **Apple iPhone X**:
- **`d22`** (`iPhone10,3`, Global / CDMA+GSM, Qualcomm MDM9655, `apple,herculese` Wi-Fi)
- **`d221`** (`iPhone10,6`, GSM, Intel XMM7480, `apple,herculesk` Wi-Fi)

Built to pair with:
- [`LinageOniPhone/loi-cli`](https://github.com/LinageOniPhone/loi-cli) — Rust CLI, `blacktop/ipsw` firmware extractor, GSI inspector, and tethered `checkm8 → PongoOS → m1n1` boot/installer
- [`LinageOniPhone/loi-kernel-apple`](https://github.com/LinageOniPhone/loi-kernel-apple) — OrchardLinux `apple-16k` kernel + Android 17 config overlay
- [`LinageOniPhone/loi-vendor-a11`](https://github.com/LinageOniPhone/loi-vendor-a11) — Project Treble `/vendor` tree & mainline-Linux Android AIDL HAL bridges

## Key Apple A11 / iPhone X Specifics

- **16 KiB ARM64 pages:** Apple A11 (`T8015`) requires 16 KiB kernel pages. Unlike Project Sandcastle (Android 10, which required manually patching ART/Bionic/WebView), **Android 17 / LineageOS 24 natively supports 16 KiB pages** (`TARGET_BOOTS_16K := true`, `-z max-page-size=16384`).
- **Display & Notch:** 1125×2436 OLED (458 dpi / 3x scale, 90 px notch depth) configured via `overlay/frameworks/base/core/res/res/values/config.xml` using the verified iPhone X display cutout geometry.
- **Boot Contract:** Uses Orchard's BLS Type #1 XBOOTLDR layout so LineageOS 24 can boot directly through `OrchardLinux/m1n1` (even dual-booted alongside Omarchy A).

## Building with LineageOS 24

```sh
# Inside a LineageOS 24 (lineage-24.0 / android-17) source tree:
git clone https://github.com/LinageOniPhone/loi-device-d22 device/apple/d22
git clone https://github.com/LinageOniPhone/loi-vendor-a11 vendor/apple/a11
source build/envsetup.sh
breakfast d22
mka vendorimage bootimage
```

For booting a **pre-built LineageOS 24 ARM64 GSI** instead of compiling all of AOSP, build only `vendorimage` (or stage `loi-vendor-a11`) and install with `loi install --gsi <lineage-24-gsi.img>`.
