# Board specific SELinux policy variable definitions
ifeq ($(call is-vendor-board-platform,QCOM),true)
SEPOLICY_PATH:= device/qcom/sepolicy
BOARD_PLAT_PUBLIC_SEPOLICY_DIR := \
    $(BOARD_PLAT_PUBLIC_SEPOLICY_DIR) \
    $(SEPOLICY_PATH)/generic/public \
    $(SEPOLICY_PATH)/generic/public/attribute

BOARD_PLAT_PRIVATE_SEPOLICY_DIR := \
    $(BOARD_PLAT_PRIVATE_SEPOLICY_DIR) \
    $(SEPOLICY_PATH)/generic/private

BOARD_PLAT_PUBLIC_SEPOLICY_DIR := \
    $(BOARD_PLAT_PUBLIC_SEPOLICY_DIR) \
    $(SEPOLICY_PATH)/qva/public \
    $(SEPOLICY_PATH)/qva/public/attribute

BOARD_PLAT_PRIVATE_SEPOLICY_DIR := \
    $(BOARD_PLAT_PRIVATE_SEPOLICY_DIR) \
    $(SEPOLICY_PATH)/qva/private

#once all the services are moved to Product /ODM above lines will be removed.
# sepolicy rules for product images
PRODUCT_PUBLIC_SEPOLICY_DIRS := \
    $(PRODUCT_PUBLIC_SEPOLICY_DIRS) \
    $(SEPOLICY_PATH)/generic/product/public \
    $(SEPOLICY_PATH)/qva/product/public 

PRODUCT_PRIVATE_SEPOLICY_DIRS := \
    $(PRODUCT_PRIVATE_SEPOLICY_DIRS) \
    $(SEPOLICY_PATH)/generic/product/private \
    $(SEPOLICY_PATH)/qva/product/private

#if defined(PXLW_IRIS)
#ifeq ($(findstring PXLW_IRIS,$(IRIS_CFLAGS)),PXLW_IRIS)
    #BOARD_SEPOLICY_DIRS += \
       #vendor/pixelworks/irisdbgd/sepolicy \
       #vendor/pixelworks/libirisservice/sepolicy
#endif
#endif /* defined(PXLW_IRIS) */

############## + add t2m sepolicy path ###################
#liquan.zhou.t2m,20210414

T2M_SEPOLICY_PATH := device/qcom/lito/sepolicy

#### sepolicy in /system_ext
BOARD_PLAT_PUBLIC_SEPOLICY_DIR += \
	$(T2M_SEPOLICY_PATH)/public

BOARD_PLAT_PRIVATE_SEPOLICY_DIR += \
	$(T2M_SEPOLICY_PATH)/private

#### sepolicy in /product
PRODUCT_PUBLIC_SEPOLICY_DIRS += \
	$(T2M_SEPOLICY_PATH)/product/public

PRODUCT_PRIVATE_POLICY += \
	$(T2M_SEPOLICY_PATH)/product/private

endif
