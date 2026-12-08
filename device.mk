# Common Android product configuration for Apple iPhone X.
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit_only.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/emulated_storage.mk)
$(call inherit-product, vendor/lineage/config/common_mobile_full.mk)

PRODUCT_BRAND := Apple
PRODUCT_MODEL := iPhone X
PRODUCT_MANUFACTURER := Apple

DEVICE_PACKAGE_OVERLAYS += device/apple/d22/overlay
PRODUCT_VENDOR_PROPERTIES += ro.sf.lcd_density=480

PRODUCT_MAX_PAGE_SIZE_SUPPORTED := 16384
PRODUCT_NO_BIONIC_PAGE_SIZE_MACRO := true

# Build the Linux initramfs independently of Android boot and recovery images.
PRODUCT_BUILD_RAMDISK_IMAGE := true
PRODUCT_BUILD_BOOT_IMAGE := false
PRODUCT_BUILD_RECOVERY_IMAGE := false
PRODUCT_PACKAGES += \
    init_first_stage \
    D22DisplayOverlay

# Vendor layer (HAL packages, fstab/init/ueventd, staged IPSW firmware) is owned
# by LinageOniPhone/loi-vendor-a11, checked out at vendor/apple/a11.
$(call inherit-product, vendor/apple/a11/apple-a11-vendor.mk)
