#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-FileCopyrightText: Paranoid Android
# SPDX-License-Identifier: Apache-2.0
#

ifeq (aospa_wayne,$(TARGET_PRODUCT))

# Inherit from those products. Most specific first.
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base_telephony.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/product_launched_with_o_mr1.mk)

# Inherit from wayne device (strictly A-only)
$(call inherit-product, device/xiaomi/wayne/device.mk)

# Inherit from AOSPA configuration (patched Vanilla: no GMS/Pixel)
TARGET_BOARD_PLATFORM := sdm660
$(call inherit-product, vendor/aospa/target/product/aospa-target.mk)

PRODUCT_BRAND := Xiaomi
PRODUCT_DEVICE := wayne
PRODUCT_MANUFACTURER := Xiaomi
PRODUCT_MODEL := MI 6X
PRODUCT_NAME := aospa_wayne

# Bootanimation resolution
TARGET_BOOT_ANIMATION_RES := 1080

TARGET_VENDOR_PRODUCT_NAME := wayne
PRODUCT_GMS_CLIENTID_BASE := android-xiaomi

PRODUCT_BUILD_PROP_OVERRIDES += \
    BuildDesc="wayne-user 9 PKQ1.180904.001 V12.0.3.0.PDCCNXM release-keys"

BUILD_FINGERPRINT := Xiaomi/aospa_wayne/wayne:15/AQ3A.241101.002/20261225:user/release-keys

endif
