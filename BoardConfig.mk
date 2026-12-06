# BoardConfig for Apple iPhone X (d22 / d221, Apple A11 Bionic T8015) — LineageOS 24 / Android 17

DEVICE_PATH := device/apple/d22
VENDOR_A11_PATH := vendor/apple/a11

# Architecture (64-bit only; Apple A11 has no AArch32 EL0 userland)
TARGET_ARCH := arm64
TARGET_ARCH_VARIANT := armv8-a
TARGET_CPU_ABI := arm64-v8a
TARGET_CPU_VARIANT := generic

# Apple A11 hardware MMU uses 16 KiB pages (natively supported in Android 15+/17)
TARGET_BOOTS_16K := true
PRODUCT_NO_BIONIC_PAGE_SIZE_MACRO := true
BOARD_KERNEL_PAGESIZE := 16384
BOARD_KERNEL_CMDLINE := androidboot.hardware=apple_a11 androidboot.selinux=permissive firmware_class.path=/vendor/firmware psi=1

# Display
TARGET_SCREEN_DENSITY := 458
TARGET_SCREEN_WIDTH := 1125
TARGET_SCREEN_HEIGHT := 2436

# Kernel (supplied by loi-kernel-apple based on OrchardLinux/linux apple-16k)
TARGET_NO_KERNEL := false
BOARD_KERNEL_IMAGE_NAME := Image.gz
BOARD_INCLUDE_DTB_IN_BOOTIMG := true
BOARD_PREBUILT_DTBIMAGE_DIR := $(DEVICE_PATH)/prebuilt/dtb

# Partitions (GPT alongside untouched iOS APFS; Orchard XBOOTLDR + DPS layout)
BOARD_BOOTIMAGE_PARTITION_SIZE := 268435456
BOARD_VENDORIMAGE_PARTITION_SIZE := 1073741824
BOARD_SYSTEMIMAGE_PARTITION_SIZE := 4294967296
BOARD_VENDORIMAGE_FILE_SYSTEM_TYPE := ext4
BOARD_SYSTEMIMAGE_FILE_SYSTEM_TYPE := erofs
BOARD_USERDATAIMAGE_FILE_SYSTEM_TYPE := ext4
TARGET_USERIMAGES_USE_EXT4 := true
TARGET_USERIMAGES_USE_EROFS := true
TARGET_COPY_OUT_VENDOR := vendor

# Project Treble & VINTF (single source of truth in LinageOniPhone/loi-vendor-a11)
PRODUCT_FULL_TREBLE_OVERRIDE := true
DEVICE_MANIFEST_FILE := $(VENDOR_A11_PATH)/etc/vintf/manifest.xml
BOARD_VNDK_VERSION := current

# Graphics / DRM (drm_hwcomposer + minigbm; SwiftShader fallback until A11 G10 3D driver lands)
BOARD_USES_DRM_HWCOMPOSER := true
BOARD_USES_MINIGBM := true
TARGET_USES_VULKAN := true

# SELinux (permissive during bring-up)
BOARD_SEPOLICY_DIRS += $(DEVICE_PATH)/sepolicy/vendor
