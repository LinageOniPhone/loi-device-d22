# Device makefile for Apple iPhone X (d22 / d221) — LineageOS 24 / Android 17

$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit_only.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base_telephony.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/emulated_storage.mk)

DEVICE_PACKAGE_OVERLAYS += \
    device/apple/d22/overlay

# Display, Graphics, Audio, Wi-Fi, Bluetooth, Sensors, Haptics, GNSS HAL bridges
PRODUCT_PACKAGES += \
    android.hardware.graphics.allocator-service.minigbm \
    android.hardware.graphics.composer3-service.drm \
    android.hardware.audio.service-aidl.example \
    android.hardware.bluetooth-service.default \
    android.hardware.wifi-service \
    android.hardware.power-service.example \
    android.hardware.health-service.example \
    android.hardware.vibrator-service.example \
    android.hardware.sensors-service.multihal \
    android.hardware.gnss-service.example \
    wpa_supplicant \
    libwpa_client

# Treble init / fstab / ueventd (single source of truth in LinageOniPhone/loi-vendor-a11)
VENDOR_A11_PATH := vendor/apple/a11
PRODUCT_COPY_FILES += \
    $(VENDOR_A11_PATH)/etc/init/init.apple_a11.rc:$(TARGET_COPY_OUT_VENDOR)/etc/init/init.apple_a11.rc \
    $(VENDOR_A11_PATH)/etc/fstab.apple_a11:$(TARGET_COPY_OUT_VENDOR)/etc/fstab.apple_a11 \
    $(VENDOR_A11_PATH)/etc/ueventd.apple_a11.rc:$(TARGET_COPY_OUT_VENDOR)/etc/ueventd.apple_a11.rc

# Standard Android hardware feature declarations
PRODUCT_COPY_FILES += \
    frameworks/native/data/etc/android.hardware.touchscreen.multitouch.jazzhand.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.hardware.touchscreen.multitouch.jazzhand.xml \
    frameworks/native/data/etc/android.hardware.wifi.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.hardware.wifi.xml \
    frameworks/native/data/etc/android.hardware.bluetooth.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.hardware.bluetooth.xml \
    frameworks/native/data/etc/android.hardware.bluetooth_le.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.hardware.bluetooth_le.xml \
    frameworks/native/data/etc/android.hardware.sensor.accelerometer.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.hardware.sensor.accelerometer.xml \
    frameworks/native/data/etc/android.hardware.sensor.gyroscope.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.hardware.sensor.gyroscope.xml \
    frameworks/native/data/etc/android.hardware.sensor.compass.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.hardware.sensor.compass.xml \
    frameworks/native/data/etc/android.hardware.sensor.barometer.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.hardware.sensor.barometer.xml \
    frameworks/native/data/etc/android.hardware.location.gps.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.hardware.location.gps.xml

# 16 KiB page size alignment
PRODUCT_16K_DEVELOPER_OPTION := true
TARGET_USES_16K_PAGE_SIZE := true
