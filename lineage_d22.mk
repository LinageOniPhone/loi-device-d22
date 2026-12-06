# LineageOS 24 (Android 17) product definition for Apple iPhone X (d22 / d221)

$(call inherit-product, device/apple/d22/device.mk)
$(call inherit-product, vendor/lineage/config/common_full_phone.mk)

PRODUCT_NAME := lineage_d22
PRODUCT_DEVICE := d22
PRODUCT_BRAND := Apple
PRODUCT_MODEL := iPhone X
PRODUCT_MANUFACTURER := Apple

PRODUCT_GMS_CLIENTID_BASE := android-apple
