# TWRP Device Tree for Xiaomi Mi 6X (`wayne`) — `3.7.1_12`

Based on [`xiaoleGun/android_device_xiaomi_wayne-twrp`](https://github.com/xiaoleGun/android_device_xiaomi_wayne-twrp) (`android-12.1`), updated and fixed for `minimal-manifest-twrp` (`twrp-12.1` / TWRP `3.7.1_12`).

## Fixes Included
- Restored EROFS + F2FS + casefold kernel (`4.19.264-lineageos-g4c22bb`)
- Fixed `init.recovery.qcom.rc` USB controller path (`a800000.ssusb` for SDM660) to remove boot stall
- Fixed `detect-dynamic-partitions.sh` race condition (`exec_start` in `on fs` after `/dev/block/bootdevice` symlink)
- Fixed `recovery.fstab.dynamic` leading space and cleaned `/metadata` flags in `twrp.flags`
- Added `keymaster_ver=3.0` fallback in `system.prop`
- Included `patches/device_qcom_twrp-common.patch` (fixes `prepdecrypt.sh` `$venpatchlevel_device` typo & drops non-existent `import` lines)
- Set default language to `en` (extra languages enabled) and device version to `wayne-faryx`

## Build Instructions
```bash
repo init --depth=1 -u https://github.com/minimal-manifest-twrp/platform_manifest_twrp_aosp.git -b twrp-12.1
repo sync -c --no-clone-bundle --no-tags -j"$(nproc)"
git clone -b twrp-12.1 https://github.com/faryx/android_device_xiaomi_wayne.git device/xiaomi/wayne
git clone --depth=1 -b android-12.1 https://github.com/TeamWin/android_device_qcom_twrp-common.git device/qcom/twrp-common
git -C device/qcom/twrp-common apply ../../device/xiaomi/wayne/patches/device_qcom_twrp-common.patch
source build/envsetup.sh
export ALLOW_MISSING_DEPENDENCIES=true
lunch twrp_wayne-eng
mka recoveryimage
```
