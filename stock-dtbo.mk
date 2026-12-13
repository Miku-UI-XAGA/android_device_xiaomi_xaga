# Only included for miku_xaga. Keep the MTK cert1 and cert2 blocks intact.
# Android adds its own AVB footer to a copy of this block-aligned prefix.
$(BOARD_PREBUILT_DTBOIMAGE): vendor/xiaomi/xaga/dtbo/dtbo-signed.img
	@mkdir -p $(dir $@)
	$(hide) echo "eaddec1613b9086fb0a5d1326cb51b4a0d98a218df0e2cc1487a2be92c0a777c  $<" | prebuilts/build-tools/path/$(HOST_PREBUILT_TAG)/sha256sum -c -
	$(hide) cp $< $@
