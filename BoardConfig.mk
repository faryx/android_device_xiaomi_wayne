#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

# Inherit from wayne-common (strictly A-only: no AB_OTA_UPDATER, no BOARD_USES_RECOVERY_AS_BOOT)
include device/xiaomi/wayne-common/BoardConfigCommon.mk

DEVICE_PATH := device/xiaomi/wayne

# Kernel (AOSPA kernel_definitions.mk compatibility - Linux 4.19.325)
TARGET_KERNEL_ARCH := arm64
TARGET_KERNEL_APPEND_DTB := true
KERNEL_LLVM_SUPPORT := true
KERNEL_DEFCONFIG := vendor/wayne_aospa_defconfig
TARGET_KERNEL_CONFIG :=
KERNEL_MODULES_INSTALL := vendor
KERNEL_MODULES_OUT := $(PRODUCT_OUT)/vendor/lib/modules

# SELinux: use sdm660 sepolicy-legacy-um exclusively (avoid duplicate attrs with device/qcom/sepolicy)
TARGET_EXCLUDE_QCOM_SEPOLICY := true

# Recovery
TARGET_RECOVERY_FSTAB := $(DEVICE_PATH)/rootdir/etc/fstab.qcom

# Security patch level
VENDOR_SECURITY_PATCH := 2021-07-01

# Inherit the proprietary files
include vendor/xiaomi/wayne/BoardConfigVendor.mk

DEVICE_FRAMEWORK_COMPATIBILITY_MATRIX_FILE += $(DEVICE_PATH)/wayne_framework_compatibility_matrix.xml

# QCOM CAF sdm660 display/audio/media HAL flags (matching hardware/qcom-caf/common/BoardConfigQcom.mk)
TARGET_COMPILE_WITH_MSM_KERNEL := true
TARGET_USES_HWC2 := true
TARGET_USES_COLOR_METADATA := true
TARGET_ADDITIONAL_GRALLOC_10_USAGE_BITS := (0 | (1 << 13) | (1 << 21))
MASTER_SIDE_CP_TARGET_LIST := sdm660
PRODUCT_SOONG_NAMESPACES += hardware/qcom-caf/sdm660
