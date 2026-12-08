# Apple A11 (T8015) bring-up configuration shared by d22 and d221.
TARGET_ARCH := arm64
TARGET_ARCH_VARIANT := armv8-a
TARGET_CPU_ABI := arm64-v8a
TARGET_CPU_VARIANT := generic

TARGET_BOOTS_16K := true

# The Orchard boot path supplies a separate Linux kernel, DTB and ramdisk.
TARGET_NO_KERNEL := true
TARGET_NO_RECOVERY := true

# Image sizes match the default loi partition planner.
BOARD_VENDORIMAGE_PARTITION_SIZE := 1073741824
BOARD_SYSTEMIMAGE_PARTITION_SIZE := 4294967296
BOARD_VENDORIMAGE_FILE_SYSTEM_TYPE := ext4
BOARD_SYSTEMIMAGE_FILE_SYSTEM_TYPE := erofs
BOARD_USERDATAIMAGE_FILE_SYSTEM_TYPE := ext4
TARGET_USERIMAGES_USE_EXT4 := true
TARGET_USERIMAGES_USE_EROFS := true
BOARD_USES_METADATA_PARTITION := true
TARGET_COPY_OUT_VENDOR := vendor

# VINTF manifest and vendor SELinux policy come from loi-vendor-a11.
include vendor/apple/a11/BoardConfigVendor.mk
