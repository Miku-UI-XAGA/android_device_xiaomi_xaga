#
# Copyright (C) 2023 The LineageOS Project
#
# SPDX-License-Identifier: Apache-2.0
#

DEVICE_PATH := device/xiaomi/xaga

# Inherit from mt6895-common
include device/xiaomi/mt6895-common/BoardConfigCommon.mk

# Bootloader
TARGET_BOOTLOADER_BOARD_NAME := xaga

# Display
TARGET_SCREEN_DENSITY := 420

# HIDL
ODM_MANIFEST_SKUS += xagain
ODM_MANIFEST_XAGAIN_FILES := $(DEVICE_PATH)/sku/manifest_xagain.xml

# Kernel
BOARD_VENDOR_KERNEL_MODULES_LOAD := $(strip $(shell cat $(DEVICE_PATH)/modules/modules.load))
BOARD_VENDOR_RAMDISK_RECOVERY_KERNEL_MODULES_LOAD := $(strip $(shell cat $(DEVICE_PATH)/modules/modules.load.recovery))
BOARD_VENDOR_RAMDISK_KERNEL_MODULES_LOAD := $(strip $(shell cat $(DEVICE_PATH)/modules/modules.load.vendor_boot))
BOOT_KERNEL_MODULES := $(BOARD_VENDOR_RAMDISK_RECOVERY_KERNEL_MODULES_LOAD) $(BOARD_VENDOR_RAMDISK_KERNEL_MODULES_LOAD)

# Properties
TARGET_ODM_PROP += $(DEVICE_PATH)/odm.prop
TARGET_PRODUCT_PROP += $(DEVICE_PATH)/product.prop
TARGET_VENDOR_PROP += $(DEVICE_PATH)/vendor.prop

# Security Patch Level
BOOT_SECURITY_PATCH := $(PLATFORM_SECURITY_PATCH)
VENDOR_SECURITY_PATCH := $(BOOT_SECURITY_PATCH)

# Stock firmware and the optional camera application are enabled for the upstream product.
ifneq ($(TARGET_PRODUCT),miku_xaga)
include vendor/xiaomi/xaga/BoardConfigVendor.mk
-include vendor/xiaomi/miuicamera-xaga/BoardConfig.mk
else
# The stock xaga preloader authenticates the MTK certificates after the
# DTBO table before Android AVB runs. Keep the kernel-built base DTB.
BOARD_CUSTOM_DTBOIMG_MK := $(DEVICE_PATH)/stock-dtbo.mk
TARGET_KERNEL_DTBO := xaga-stock-dtbo.img
TARGET_WITH_KERNEL_SU := false
BOARD_VENDOR_SEPOLICY_DIRS += $(DEVICE_PATH)/sepolicy/miku/vendor
DEVICE_FRAMEWORK_COMPATIBILITY_MATRIX_FILE += $(DEVICE_PATH)/compatibility_matrix.miku.xml
endif
