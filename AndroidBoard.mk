$(PRODUCT_OUT)/dtb.img: $(TARGET_DEVICE_DIR)/prebuilts/dtb.img ; mkdir -p $(dir $@) && cp -f $< $@
