#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

# Inherit from those products. Most specific first.
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base_telephony.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/product_launched_with_o_mr1.mk)

# Inherit from wayne device (strictly A-only)
$(call inherit-product, device/xiaomi/wayne/device.mk)

# AxionOS (lineage-23.2 / Android 16) configuration - Vanilla (no GMS)
TARGET_DISABLE_EPPE := true
WITH_GMS ?= false
TARGET_DISABLES_LIBPERF := false
TARGET_SHIPS_AXION_KERNEL_MODULES := false

$(call inherit-product, vendor/lineage/config/common_full_phone.mk)

PRODUCT_BRAND := Xiaomi
PRODUCT_DEVICE := wayne
PRODUCT_MANUFACTURER := Xiaomi
PRODUCT_MODEL := MI 6X
PRODUCT_NAME := lineage_wayne

# Bootanimation resolution
TARGET_BOOT_ANIMATION_RES := 1080

TARGET_VENDOR_PRODUCT_NAME := wayne
PRODUCT_GMS_CLIENTID_BASE := android-xiaomi

# AxionOS device metadata (About Phone)
AXION_MAINTAINER := faryx
AXION_PROCESSOR := Snapdragon_660
AXION_CAMERA_REAR_INFO := 12,20
AXION_CAMERA_FRONT_INFO := 20

# Clean user/release-keys identity (no lineage_wayne/userdebug/eng.androi leaks)
PRODUCT_BUILD_PROP_OVERRIDES += \
    SystemName=wayne \
    DeviceProduct=wayne \
    BuildDesc="wayne-user 16 BP4A.251205.006 20261226 release-keys" \
    BuildFingerprint=Xiaomi/wayne/wayne:16/BP4A.251205.006/20261226:user/release-keys
