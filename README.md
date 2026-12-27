# Device Tree for Xiaomi Mi 6X (`wayne`) — ArrowOS-HK 13.1 (Android 13)

Device configuration for **Xiaomi Mi 6X (`wayne`)** targeting **ArrowOS-HK 13.1 (Android 13)**: A-only, non-dynamic EXT4, SELinux **Enforcing**, Lunaris Dolby.

## Branches

| Branch | Target | Companion Repositories |
|---|---|---|
| [`axion-16`](https://github.com/faryx/android_device_xiaomi_wayne/tree/axion-16) | AxionOS 2.9 NOESIS (Android 16) | [`sdm660-common (axion-16)`](https://github.com/faryx/android_device_xiaomi_sdm660-common/tree/axion-16) · [`patches (axion-16)`](https://github.com/faryx/wayne_a15_patches/tree/axion-16) |
| [`aospa-15`](https://github.com/faryx/android_device_xiaomi_wayne/tree/aospa-15) | AOSPA `vauxite` (Android 15) | [`sdm660-common (aospa-15)`](https://github.com/faryx/android_device_xiaomi_sdm660-common/tree/aospa-15) · [`patches (main)`](https://github.com/faryx/wayne_a15_patches/tree/main) |
| [`twrp-12.1`](https://github.com/faryx/android_device_xiaomi_wayne/tree/twrp-12.1) | TWRP `3.7.1_12` (Android 13–16 FBE) | Self-contained + [`patches/`](https://github.com/faryx/android_device_xiaomi_wayne/tree/twrp-12.1/patches) |
| **`arrow-13.1`** *(current)* | ArrowOS-HK 13.1 (Android 13) | [`arrowos-hk-wayne-a13`](https://github.com/faryx/arrowos-hk-wayne-a13) · [`kernel`](https://github.com/faryx/android_kernel_xiaomi_wayne) · [`vendor`](https://github.com/faryx/android_vendor_xiaomi_wayne) |

## Build Guide & Patches
Full `local_manifests`, patches, and build scripts for ArrowOS-HK 13.1 live in [`faryx/arrowos-hk-wayne-a13`](https://github.com/faryx/arrowos-hk-wayne-a13).

- Changelog: [ArrowOS-HK 13.1 — Xiaomi Mi 6X (`wayne`)](https://telegra.ph/wayne-ArrowOS-Ext-131-HK-12-16-2)

## Device Specifications

| Spec | Details |
|---|---|
| **Device** | Xiaomi Mi 6X (`wayne`) |
| **SoC** | Qualcomm Snapdragon 660 (`sdm660`) |
| **CPU** | 4x Kryo 260 Performance @ 2.2 GHz + 4x Kryo 260 Efficiency @ 1.84 GHz |
| **GPU** | Adreno 512 |
| **Memory / Storage** | 4/6 GB RAM · 32/64/128 GB eMMC |
| **Display** | 5.99" IPS LCD, 1080 × 2160 px |
| **Rear Camera** | 12 MP (IMX486) + 20 MP (IMX376) |
| **Front Camera** | 20 MP (IMX376) |
| **Battery** | 3010 mAh |
