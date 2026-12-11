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

# Inherit some common Lineage stuff.
$(call inherit-product, vendor/lineage/config/common_full_phone.mk)

# Device identifier. This must come after all inclusions.
PRODUCT_NAME := lineage_m8
PRODUCT_DEVICE := m8
PRODUCT_BRAND := htc
PRODUCT_MODEL := m8
PRODUCT_MANUFACTURER := HTC
