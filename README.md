# LineageOS 24 bring-up for Apple iPhone X

This device tree configures Android 17 image builds for the two Apple A11 iPhone X variants.

| LineageOS product | Board | Apple product ID | Linux device tree |
| --- | --- | --- | --- |
| `lineage_d22` | `d22` | `iPhone10,3` | `t8015-d22.dtb` |
| `lineage_d221` | `d221` | `iPhone10,6` | `t8015-d221.dtb` |

Both products share the 64-bit ARM configuration and the 16 KiB userspace
alignment required by the port's kernel. The display overlay uses a 480 dpi
logical density for the 1125 × 2436 panel. Cutout geometry still needs
on-device validation. [Android 16 KiB page-size documentation](https://source.android.com/docs/core/architecture/16kb-page-size/16kb)

## Build targets

In a synced [LineageOS 24.0 checkout](https://github.com/LineageOS/android/tree/lineage-24.0),
place this repository at `device/apple/d22` and
[`loi-vendor-a11`](https://github.com/LinageOniPhone/loi-vendor-a11) at
`vendor/apple/a11`. Select the product matching the phone.

```sh
source build/envsetup.sh
breakfast d22       # For iPhone10,3
# breakfast d221   # For iPhone10,6
get_build_var TARGET_DEVICE
get_build_var TARGET_MAX_PAGE_SIZE_SUPPORTED
get_build_var TARGET_NO_BIONIC_PAGE_SIZE_MACRO
m ramdisk vendorimage systemimage
```

The first command should report the selected board and the page-size
checks should report `16384` and `true`. The build targets are intended
to produce `ramdisk.img`, `vendor.img`, and `system.img` in the selected
product output directory. The boot contract uses that ramdisk as a Linux
initramfs alongside the board-specific DTB and separately built 16 KiB
kernel from [`loi-kernel-apple`](https://github.com/LinageOniPhone/loi-kernel-apple).

Android first-stage init looks up `/fstab.apple_a11` in the ramdisk using
`androidboot.hardware=apple_a11`. The build also installs the fstab as
`/vendor/etc/fstab.apple_a11`, vendor init configuration under
`/vendor/etc/init`, and ueventd rules at `/vendor/etc/ueventd.rc`.
The fstab, Android image filesystem, and partition labels must agree
before first-stage mounting can be tested.

## Bring-up status

The full LineageOS build and Android boot remain unverified on both
boards. A boot test still needs actual partition discovery, Android
vendor SELinux policy and VINTF compatibility, and working HALs. Kernel
driver availability on Linux does not establish Android support for
graphics, audio, Wi-Fi, Bluetooth, sensors, haptics, GNSS, cameras,
cellular service, or suspend and resume.
