#
# Copyright (C) 2015-2016 The CyanogenMod Project
#               2017-2018 The LineageOS Project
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

# Inherit from m8 device
$(call inherit-product, device/htc/m8/device.mk)

# Bring-up builds only: `export M8_BRINGUP=true` before lunch keeps userdebug
# debuggable and preinstalls an adb public key, so adb works from the first
# boot without touching the screen. The key file is NOT part of this tree:
# put it at $(M8_BRINGUP_ADB_KEY) (default below, ignored by git).
# Without M8_BRINGUP (the default, = release) no key is preinstalled and the
# usual LineageOS behaviour applies (adb off until enabled, RSA prompt).
ifeq ($(M8_BRINGUP),true)
TARGET_KEEP_USERDEBUG_DEBUGGABLE := true
M8_BRINGUP_ADB_KEY ?= device/htc/m8/security/adbkey_bringup.pub
ifneq ($(wildcard $(M8_BRINGUP_ADB_KEY)),)
PRODUCT_ADB_KEYS := $(M8_BRINGUP_ADB_KEY)
else
$(warning M8_BRINGUP=true but no adb key at $(M8_BRINGUP_ADB_KEY): building without a preinstalled key)
endif
endif

# Owner test of the `user` variant only: `export M8_OWNER_TEST=true` before
# lunching lineage_m8-<release>-user. Same image as the release `user` build
# except that (1) the owner's adb public key is copied to
# /product/etc/security/adb_keys and (2) USB starts in adb mode (see
# device/htc/msm8974-common/msm8974-common.mk), so the phone can be tested
# over adb right after a data wipe without touching the screen.
# Why PRODUCT_COPY_FILES: build/make/core/product_config.mk clears
# PRODUCT_ADB_KEYS on non-debuggable variants and the adb_keys module
# (build/soong/etc/adb_keys.go) skips install when the build is not
# debuggable, but adbd still reads /adb_keys -> /product/etc/security/adb_keys
# (frameworks/native/libs/adbd_auth/adbd_auth.cpp). The key file is NOT part
# of this tree (git-ignored). Never publish a zip built with this switch.
ifeq ($(M8_OWNER_TEST),true)
ifneq ($(TARGET_BUILD_VARIANT),user)
$(error M8_OWNER_TEST=true is only for the user variant; use M8_BRINGUP=true on userdebug)
endif
M8_OWNER_TEST_ADB_KEY ?= device/htc/m8/security/adbkey_bringup.pub
ifeq ($(wildcard $(M8_OWNER_TEST_ADB_KEY)),)
$(error M8_OWNER_TEST=true but no adb key at $(M8_OWNER_TEST_ADB_KEY))
endif
PRODUCT_COPY_FILES += \
    $(M8_OWNER_TEST_ADB_KEY):$(TARGET_COPY_OUT_PRODUCT)/etc/security/adb_keys
endif

# Optional variant with Google apps built in: `export M8_WITH_GAPPS=true`
# before lunch. Default (unset) = vanilla build, nothing changes.
# Needs vendor/m8-gapps and vendor/gapps (see vendor/m8-gapps/m8-gapps.mk).
ifeq ($(M8_WITH_GAPPS),true)
$(call inherit-product, vendor/m8-gapps/m8-gapps.mk)
endif

# Inherit some common Lineage stuff.
$(call inherit-product, vendor/lineage/config/common_full_phone.mk)

# Device identifier. This must come after all inclusions.
PRODUCT_NAME := lineage_m8
PRODUCT_DEVICE := m8
PRODUCT_BRAND := htc
PRODUCT_MODEL := m8
PRODUCT_MANUFACTURER := HTC
