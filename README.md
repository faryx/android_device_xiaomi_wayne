# TWRP Device Tree for Xiaomi Mi 6X (`wayne`) — `3.7.1_12`

Based on [`xiaoleGun/android_device_xiaomi_wayne-twrp`](https://github.com/xiaoleGun/android_device_xiaomi_wayne-twrp) (`android-12.1`), updated and fixed for `minimal-manifest-twrp` (`twrp-12.1` / TWRP `3.7.1_12`) with full Android 13–16 FBE decryption and automatic Dynamic / Non-Dynamic partition handling.

## Branches

| Branch | Target | Companion Repositories |
|---|---|---|
| [`axion-16`](https://github.com/faryx/android_device_xiaomi_wayne/tree/axion-16) | AxionOS 2.9 NOESIS (Android 16) | [`sdm660-common (axion-16)`](https://github.com/faryx/android_device_xiaomi_sdm660-common/tree/axion-16) · [`patches (axion-16)`](https://github.com/faryx/wayne_a15_patches/tree/axion-16) |
| [`aospa-15`](https://github.com/faryx/android_device_xiaomi_wayne/tree/aospa-15) | AOSPA `vauxite` (Android 15) | [`sdm660-common (aospa-15)`](https://github.com/faryx/android_device_xiaomi_sdm660-common/tree/aospa-15) · [`patches (main)`](https://github.com/faryx/wayne_a15_patches/tree/main) |
| **`twrp-12.1`** *(current)* | TWRP `3.7.1_12` (Android 13–16 FBE) | Self-contained + [`patches/`](https://github.com/faryx/android_device_xiaomi_wayne/tree/twrp-12.1/patches) |
| [`arrow-13.1`](https://github.com/faryx/android_device_xiaomi_wayne/tree/arrow-13.1) | ArrowOS-HK 13.1 (Android 13) | [`arrowos-hk-wayne-a13`](https://github.com/faryx/arrowos-hk-wayne-a13) · [`kernel`](https://github.com/faryx/android_kernel_xiaomi_wayne) · [`vendor`](https://github.com/faryx/android_vendor_xiaomi_wayne) |

## Fixes Included
- **Android 13–16 FBE decryption**:
  - Built against latest `twrp-12.1` `system/vold` (no legacy `stretching` / `.pwd` / `secdiscardable` requirement)
  - `patches/system_vold.patch` zero-initializes `password_token` for `"default-password"` to match AOSP `Arrays.copyOf(..., 32)` (Android 14/15/16 Synthetic Password V3)
  - `TW_PREPARE_DATA_MEDIA_EARLY := true` prevents `Setup_Data_Media()` from unmounting `/data` after DE fscrypt keys are loaded (which would otherwise evict DE keys from kernel 4.19's superblock keyring before CE decryption)
  - `TW_INCLUDE_FBE_METADATA_DECRYPT := true` for metadata-encrypted ROMs
- **Automatic Dynamic / Non-Dynamic detection**:
  - `detect-dynamic-partitions.sh` checks real `liblp` `LpMetadataGeometry` magic (`gDla` at offset 4096/8192) on `system` + fallback group names, supporting both `ext4` and `erofs` in both modes, and only exposing `/cust` when it contains a valid filesystem
  - `patches/bootable_recovery.patch` makes `TWPartitionManager::Get_Super_Status()` check `twrp.wayne.partition_mode` and validate `android::fs_mgr::ReadMetadata(superPart, 0) != nullptr` so non-dynamic phones have zero `[liblp]` errors and no bogus `/super (0MB)` entry while keeping `ro.boot.super_partition=system` intact for flashing retrofit dynamic ROMs
- **Automatic `/metadata` (`rawdump`) `ext4` fix**:
  - `recovery/root/system/bin/formatdata.sh` formats `/dev/block/bootdevice/by-name/rawdump` (`mmcblk0p57`, guarded against `modem` `mmcblk0p56`) to clean `ext4` on every **Wipe → Format Data → yes**, preventing `--reason=enablefilecrypto_failed` Rescue Party bootloops on devices where `rawdump` still holds legacy `vfat`
  - `/metadata` in `twrp.flags` uses `ignoreblkid;wipeduringfactoryreset` so wiping `/metadata` always formats as `ext4` instead of keeping `vfat`
- **USB / MTP / Fastbootd**: Fixed `init.recovery.qcom.rc` (`a800000.ssusb`) and `init.recovery.usb.rc` (`UDC "none"` before re-binding `mtp.gs0` + `ffs.adb` without racing `etc/init.rc`)
- **Kernel**: Prebuilt `4.19.264-lineageos-g4c22bb` with `qcom_ice`, `crypto_qti`, `fscrypt`, `erofs`, `f2fs` + `casefold`, `dm_linear`, `qseecom`, `nt36672` (Tianma/JDI)
- **Tools & Config**: Enabled `TW_INCLUDE_LPDUMP` / `TW_INCLUDE_LPTOOLS`, `keymaster_ver=3.0` fallback, `patches/device_qcom_twrp-common.patch`, default language `en`

## Build Instructions
```bash
repo init --depth=1 -u https://github.com/minimal-manifest-twrp/platform_manifest_twrp_aosp.git -b twrp-12.1
repo sync -c --no-clone-bundle --no-tags -j"$(nproc)"
git clone -b twrp-12.1 https://github.com/faryx/android_device_xiaomi_wayne.git device/xiaomi/wayne
git clone --depth=1 -b android-12.1 https://github.com/TeamWin/android_device_qcom_twrp-common.git device/qcom/twrp-common
git -C device/qcom/twrp-common apply ../../device/xiaomi/wayne/patches/device_qcom_twrp-common.patch
git -C bootable/recovery apply ../../device/xiaomi/wayne/patches/bootable_recovery.patch
git -C system/vold apply ../../device/xiaomi/wayne/patches/system_vold.patch
source build/envsetup.sh
export ALLOW_MISSING_DEPENDENCIES=true
lunch twrp_wayne-eng
mka recoveryimage
```
