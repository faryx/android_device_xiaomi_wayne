#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

# Inherit from wayne-common
$(call inherit-product, device/xiaomi/wayne-common/wayne.mk)

# Overlays
DEVICE_PACKAGE_OVERLAYS += \
    device/xiaomi/wayne/overlay

# Init
PRODUCT_PACKAGES += \
    fstab.qcom

# Soong namespaces
PRODUCT_SOONG_NAMESPACES += \
    $(LOCAL_PATH)

# Wifi
PRODUCT_PACKAGES += \
    WayneWifiOverlay

# Inherit the proprietary files
$(call inherit-product, vendor/xiaomi/wayne/wayne-vendor.mk)


# Display / Gralloc / SDM libraries for wayne
PRODUCT_PACKAGES += \
    hwcomposer.sdm660 \
    libqdutils \
    libqdMetaData \
    libsdmutils \
    libgralloc.qti \
    libdisplayconfig.qti

# Goodix fingerprint dependency
PRODUCT_PACKAGES += \
    liblzma.vendor

# Sensors HAL impl (required by android.hardware.sensors@1.0-service passthrough)
PRODUCT_PACKAGES += \
    android.hardware.sensors@1.0-impl

# Thermal HAL (AIDL V2) for Android ThermalService
PRODUCT_PACKAGES += \
    android.hardware.thermal-service.qti
