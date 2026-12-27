# Наследуем базовые настройки (минимальный набор, без full_base_telephony —
# иначе в recovery/root/vendor попадают лишние файлы health HAL)
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit_only.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/base.mk)

# Virtual A/B: нужен для сборки vendor_ramdisk, который идёт в vendor_boot
$(call inherit-product, $(SRC_TARGET_DIR)/product/virtual_ab_ota/launch_with_vendor_ramdisk.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/virtual_ab_ota/compression.mk)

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
