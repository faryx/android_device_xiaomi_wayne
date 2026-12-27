#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

# Inherit from wayne-common (strictly A-only: no BOARD_USES_RECOVERY_AS_BOOT)
# Android 16 QPR2 (BP4A) defaults AB_OTA_UPDATER to true when unset; force false for A-only wayne.
AB_OTA_UPDATER := false
include device/xiaomi/wayne-common/BoardConfigCommon.mk

DEVICE_PATH := device/xiaomi/wayne

# Kernel (Linux 4.19.325-cip137-st21-perf from kernel_xiaomi_sdm660_r16.patch + kernel_untracked_r16.tar.gz)
TARGET_KERNEL_ARCH := arm64
TARGET_KERNEL_APPEND_DTB := true
KERNEL_LLVM_SUPPORT := true
# Use := (not +=) to override sdm660-common/wayne-common fragments with the proven r16 merged defconfig
TARGET_KERNEL_CONFIG := vendor/wayne_aospa_defconfig
KERNEL_MODULES_INSTALL := vendor
KERNEL_MODULES_OUT := $(PRODUCT_OUT)/vendor/lib/modules

# Prevent AxionOS from injecting GKI/newer ext modules (e.g. ax_dragonite) into kernel 4.19
TARGET_SHIPS_AXION_KERNEL_MODULES := false

# SELinux: keep Enforcing; use sdm660 sepolicy-legacy-um exclusively (avoid duplicate attrs with device/qcom/sepolicy)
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
