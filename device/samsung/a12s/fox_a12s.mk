## Copyright (C) 2026 The OrangeFox Recovery Project
# Configuração de Produto OrangeFox R16.0 — samsung/a12s
# Derivado de https://github.com/SaneHyuke/twrp_a127m.git

$(call inherit-product-if-exists, $(SRC_TARGET_DIR)/product/core_64_bit.mk)
$(call inherit-product-if-exists, $(SRC_TARGET_DIR)/product/full_base_telephony.mk)
$(call inherit-product-if-exists, $(SRC_TARGET_DIR)/product/full_base.mk)
$(call inherit-product-if-exists, $(SRC_TARGET_DIR)/product/base.mk)

$(call inherit-product, device/samsung/a12s/device.mk)

$(call inherit-product-if-exists, vendor/fox/config/common.mk)
$(call inherit-product-if-exists, vendor/twrp/config/common.mk)

PRODUCT_DEVICE := a12s
PRODUCT_NAME := fox_a12s
PRODUCT_BRAND := samsung
PRODUCT_MODEL := SM-A127F
PRODUCT_MANUFACTURER := samsung
PRODUCT_GMS_CLIENTID_BASE := android-samsung

PRODUCT_PROPERTY_OVERRIDES += \
    ro.orangefox.version=R16.0 \
    ro.orangefox.maintainer=SaneHyuke
