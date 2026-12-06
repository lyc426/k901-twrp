#
# Copyright (C) 2026 The Android Open Source Project
# Copyright (C) 2026 SebaUbuntu's TWRP device tree generator
#
# SPDX-License-Identifier: Apache-2.0
#

$(call inherit-product, $(SRC_TARGET_DIR)/product/aosp_base.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit.mk)
$(call inherit-product-if-exists, $(SRC_TARGET_DIR)/product/gsi_keys.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base_telephony.mk)
$(call inherit-product-if-exists, vendor/twrp/config/common.mk)

$(call inherit-product, device/TCL/k901/device.mk)

PRODUCT_DEVICE := k901
PRODUCT_NAME := twrp_k901
PRODUCT_BRAND := TCL
PRODUCT_MODEL := T615N
PRODUCT_MANUFACTURER := TCL
PRODUCT_RELEASE_NAME := k901

PRODUCT_BUILD_PROP_OVERRIDES += \
    PRIVATE_BUILD_DESC="ussi_arm64_full-userdebug 14 UP1A.231005.007 T615NCN61-6 test-keys"
BUILD_FINGERPRINT := TCL/ussi_arm64_full/ussi_arm64:14/UP1A.231005.007/android-bld01122236:userdebug/test-keys
