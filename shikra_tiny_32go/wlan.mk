WLAN_CHIPSET := qca_cld3

#WPA
WPA := wpa_cli

PRODUCT_PACKAGES += $(WLAN_CHIPSET)_wlan.ko
PRODUCT_PACKAGES += $(WPA)
PRODUCT_PACKAGES += ctrlapp_dut

#Enable rc file from wpa_supplicant
WIFI_HIDL_UNIFIED_SUPPLICANT_SERVICE_RC_ENTRY ?= true

ifneq ($(TARGET_SUPPORTS_WEARABLES),true)
#Enable WIFI AWARE FEATURE
WIFI_HIDL_FEATURE_AWARE := false
endif

ifeq ($(BOARD_WLAN_DIR),)
    BOARD_WLAN_DIR := device/qcom/wlan
endif

PRODUCT_COPY_FILES += \
	$(BOARD_WLAN_DIR)/shikra_tiny_32go/WCNSS_qcom_cfg.ini:$(TARGET_COPY_OUT_VENDOR)/etc/wifi/WCNSS_qcom_cfg.ini \
	$(BOARD_WLAN_DIR)/shikra_tiny_32go/wpa_supplicant_overlay.conf:$(TARGET_COPY_OUT_VENDOR)/etc/wifi/wpa_supplicant_overlay.conf \
	$(BOARD_WLAN_DIR)/shikra_tiny_32go/p2p_supplicant_overlay.conf:$(TARGET_COPY_OUT_VENDOR)/etc/wifi/p2p_supplicant_overlay.conf \
	$(BOARD_WLAN_DIR)/shikra_tiny_32go/icm.conf:$(TARGET_COPY_OUT_VENDOR)/etc/wifi/icm.conf


PRODUCT_PACKAGES += icnss2.ko
PRODUCT_PACKAGES += wlan_firmware_service.ko
PRODUCT_PACKAGES += cnss_prealloc.ko
PRODUCT_PACKAGES += cnss_utils.ko
PRODUCT_PACKAGES += cnss_nl.ko

WLAN_PLATFORM_KBUILD_OPTIONS := CONFIG_CNSS_OUT_OF_TREE=y CONFIG_ICNSS2=m \
				CONFIG_ICNSS2_QMI=y CONFIG_CNSS_QMI_SVC=m \
				CONFIG_ICNSS2_DEBUG=y CONFIG_CNSS_GENL=m \
				CONFIG_WCNSS_MEM_PRE_ALLOC=m CONFIG_CNSS_UTILS=m \
				KERNEL_SUPPORTS_NESTED_COMPOSITES=n \
				CONFIG_SLATE_MODULE_ENABLED=y

PRODUCT_PACKAGES += WifiResTarget
# WLAN specific aosp flag
TARGET_USES_AOSP_FOR_WLAN := false

# Disable STA + SAP Concurrency.
WIFI_HIDL_FEATURE_DUAL_INTERFACE := false

# Disable SAP + SAP Feature.
QC_WIFI_HIDL_FEATURE_DUAL_AP := false

#Enable cal delete feature
TARGET_CAL_DATA_CLEAR := true

#Disable Perf tuner in cnss-daemon
TARGET_USES_NO_CNSS_DP := true

#Disable cnss-daemon QMI communication with FW (platform owns BDF download)
TARGET_USES_NO_FW_QMI_CLIENT := true
