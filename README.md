# Motorola One Fusion+

## Device specifications

Basic   | Spec Sheet
-------:|:-------------------------
CPU     | Octa-core (2x2.2 GHz Kryo 470 Gold & 6x1.8 GHz Kryo 470 Silver)
CHIPSET | Qualcomm SDM730 Snapdragon 730
GPU     | Adreno 618
Memory  | 4 / 6GB
Shipped Android Version | 10
Storage | 128GB
Battery | 5000 mAh
Dimensions | 162.9 x 76.4 x 9.6 mm
Display | 1080 x 2340 pixels, 6.5" IPS LCD
Rear Camera  | 64 MP (f/1.8, wide, PADF) + 8 MP (f/2.2, ultrawide) + 5MP (f/2.2, marcro) + 2MP (f/2.2, depth) HDR
Front Camera | 16 MP (f/2.0)

![Device Picture](https://fdn2.gsmarena.com/vv/pics/motorola/motorola-one-fusion-plus-1.jpg)

## Moto Camera 4

This tree ships Moto Camera 4 (`com.motorola.camera3`) via
`vendor/motorola/MotCamera4-sm7150` (`TARGET_MOTCAMERA4 := liber`), overriding
Aperture/Camera2.

- `vendor.prop` sets `persist.vendor.camera.expose.aux=1` so the app enumerates
  the rear aux lenses (ultrawide / macro / depth).
- `init/zz-dolby-media-c2-delay.rc` overrides the Dolby Codec2 HAL to
  `class late_start` — it otherwise races the Dolby DMS HAL at boot and SIGSEGVs
  in `main` (self-heals via init restart, but spams tombstones).
- The patched camera APK (MCF tuning fallback, video colour fix, dead AI features
  hidden) lives in the vendor repo — see
  [`proprietary_vendor_motorola_MotCamera4-sm7150`](https://github.com/cool585/proprietary_vendor_motorola_MotCamera4-sm7150).
