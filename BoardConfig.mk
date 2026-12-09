#
# Copyright (C) 2017-2020 The LineageOS Project
#
# Licensed under the Apache License, Version 2.0 (the "License");
# you may not use this file except in compliance with the License.
# You may obtain a copy of the License at
#
#      http://www.apache.org/licenses/LICENSE-2.0
#
# Unless required by applicable law or agreed to in writing, software
# distributed under the License is distributed on an "AS IS" BASIS,
# WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
# See the License for the specific language governing permissions and
# limitations under the License.
#

-include device/motorola/sm6150-common/BoardConfigCommon.mk

DEVICE_PATH := device/motorola/liber

# Display
TARGET_SCREEN_DENSITY := 420

# HIDL
DEVICE_MANIFEST_FILE += $(DEVICE_PATH)/manifest.xml
DEVICE_MATRIX_FILE := $(DEVICE_PATH)/compatibility_matrix.xml

# Dolby
# These are board variables and must be set here, not in the product-scope
# dolby.mk where they would be ignored.
DEVICE_MANIFEST_FILE += \
    $(DEVICE_PATH)/dolby/vendor.dolby.hardware.dms@2.0-service.xml \
    $(DEVICE_PATH)/dolby/vendor.dolby.media.c2.xml
DEVICE_FRAMEWORK_COMPATIBILITY_MATRIX_FILE += \
    $(DEVICE_PATH)/dolby/dolby_framework_matrix.xml
BOARD_VENDOR_SEPOLICY_DIRS += $(DEVICE_PATH)/dolby/sepolicy/vendor

# Kernel
TARGET_KERNEL_CONFIG := vendor/liber_defconfig

# Kernel modules - Audio
TARGET_MODULE_ALIASES += \
    snd-soc-aw882xx.ko:snd_smartpa_aw882xx.ko \
    snd-soc-cs35l41.ko:cirrus_cs35l41.ko \
    snd-soc-wm-adsp.ko:cirrus_wm_adsp.ko \
    wcd_spi_dlkm.ko:audio_wcd_spi.ko \
    wcd934x_dlkm.ko:audio_wcd934x.ko

# Properties
TARGET_VENDOR_PROP += $(DEVICE_PATH)/vendor.prop

# MotCamera-common ships its own vendor/build.prop which also defines
# vendor.camera.aux.packagelist. The merged list (Aperture + Moto Camera)
# lives in vendor.prop above, so drop that duplicate source to keep a single
# assignment and avoid post_process_props failing on duplicate sysprops.
TARGET_VENDOR_PROP := $(filter-out vendor/motorola/MotCamera-common/proprietary/vendor/build.prop,$(TARGET_VENDOR_PROP))

# SELinux
SYSTEM_EXT_PRIVATE_SEPOLICY_DIRS += $(DEVICE_PATH)/sepolicy/private
BOARD_VENDOR_SEPOLICY_DIRS += $(DEVICE_PATH)/sepolicy/vendor
