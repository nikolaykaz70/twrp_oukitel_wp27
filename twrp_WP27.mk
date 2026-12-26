# Наследуем базовые настройки
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base_telephony.mk)

# Наследуем конфигурацию TWRP
$(call inherit-product, vendor/twrp/config/common.mk)

# Dynamic Partitions (A/B устройство, super)
PRODUCT_USE_DYNAMIC_PARTITIONS := true

# Информация об устройстве
PRODUCT_DEVICE := WP27
PRODUCT_NAME := twrp_WP27
PRODUCT_BRAND := Oukitel
PRODUCT_MODEL := WP27
PRODUCT_MANUFACTURER := Oukitel

PRODUCT_GMS_CLIENTID_BASE := android-oukitel
