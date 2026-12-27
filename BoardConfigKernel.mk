# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
TARGET_KERNEL_SOURCE := kernel/meizu/sm8550
TARGET_KERNEL_CONFIG := gki_defconfig meizu_sm8550.config
TARGET_KERNEL_VERSION := 6.18
BOARD_KERNEL_IMAGE_NAME := Image
TARGET_KERNEL_DTB := dtbs

BOARD_KERNEL_BASE := 0x00000000
BOARD_KERNEL_CMDLINE := \
    bootconfig \
    firmware_class.path=/vendor/firmware \
    video=vfb:640x400,bpp=32,memsize=3072000
BOARD_BOOTCONFIG := \
    androidboot.hardware=qcom \
    androidboot.memcg=1 \
    androidboot.usbcontroller=a600000.dwc3
BOARD_MKBOOTIMG_ARGS += \
    --dtb_offset 0x01f00000 \
    --header_version 4 \
    --kernel_offset 0x00008000 \
    --ramdisk_offset 0x01000000 \
    --tags_offset 0x00000100
BOARD_INCLUDE_DTB_IN_BOOTIMG := true
BOARD_KERNEL_SEPARATED_DTBO := true

# Kernel modules (inline out-of-tree build)
TARGET_AUTO_COLLECT_KERNEL_MODULE_DEPS := true
TARGET_MODULE_ALIASES := kiwi_v2.ko:qca_cld3_kiwi_v2.ko
TARGET_KERNEL_EXT_MODULE_ROOT := kernel/meizu/sm8550-modules
BOARD_SYSTEM_KERNEL_MODULES_LOAD := false
