#
# Copyright (C) 2023 The LineageOS Project
#
# SPDX-License-Identifier: Apache-2.0
#

$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit_only.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base_telephony.mk)
$(call inherit-product, device/xiaomi/xaga/device.mk)

MIKU_GAPPS := false
MIKU_MASTER := widsnoy
TARGET_EXCLUDE_GBOARD := true
TARGET_MIKU_BUILD_VARIANT := UNOFFICIAL
$(call inherit-product, vendor/miku/build/product/miku_product_phone.mk)

DEVICE_PACKAGE_OVERLAYS += $(LOCAL_PATH)/overlay-miku

ifneq ($(strip $(MIKU_XAGA_DEV_CERTIFICATE)),)
PRODUCT_DEFAULT_DEV_CERTIFICATE := $(MIKU_XAGA_DEV_CERTIFICATE)
PRODUCT_OTA_PUBLIC_KEYS += $(MIKU_XAGA_DEV_CERTIFICATE).x509.pem
endif

PRODUCT_BRAND := POCO
PRODUCT_DEVICE := xaga
PRODUCT_MANUFACTURER := Xiaomi
PRODUCT_MODEL := 22041216G
PRODUCT_NAME := miku_xaga
PRODUCT_SYSTEM_NAME := xaga_global
PRODUCT_CHARACTERISTICS := nosdcard
PRODUCT_GMS_CLIENTID_BASE := android-xiaomi

PRODUCT_BUILD_PROP_OVERRIDES += \
    BuildFingerprint=POCO/xaga_global/xaga:14/UP1A.231005.007/OS2.0.3.0.ULOMIXM:user/release-keys \
    DeviceProduct=$(PRODUCT_SYSTEM_NAME)
