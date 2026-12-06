# Copyright (C) 2021 Project 404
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

ifeq ($(TARGET_COPY_OUT_VENDOR), vendor)
ifeq ($(BOARD_VENDORIMAGE_FILE_SYSTEM_TYPE),)
TARGET_USES_PREBUILT_VENDOR_SEPOLICY ?= true
endif
endif

SYSTEM_EXT_PRIVATE_SEPOLICY_DIRS += \
    device/404/sepolicy/private

SYSTEM_EXT_PUBLIC_SEPOLICY_DIRS += \
    device/404/sepolicy/public

ifeq ($(TARGET_USES_PREBUILT_VENDOR_SEPOLICY), true)
SYSTEM_EXT_PUBLIC_SEPOLICY_DIRS += \
    device/404/sepolicy/dynamic
else
BOARD_VENDOR_SEPOLICY_DIRS += \
    device/404/sepolicy/dynamic
endif

BOARD_VENDOR_SEPOLICY_DIRS += \
    device/404/sepolicy/vendor
