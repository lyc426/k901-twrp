# TWRP Device Tree for TCL k901

This tree was generated from a stock Android 14
Unisoc `vendor_boot` image. Build it with the `twrp-14.1`
source branch and lunch target `twrp_k901-ap2a-eng`.

The stock DTB, first-stage fstab, kernel modules, recovery init/ueventd files,
SELinux context files, and vendor runtime are retained under `recovery/root`
and copied to `vendor_ramdisk`.
The generated image is `vendor_boot.img`; keep the stock `boot.img` in place.

`prebuilt/sourcecode` contains the source overlay required for decryption.
Run `./patch.sh` from that directory before building; it backs up each replaced
source file to `original`. Run `./recovery.sh` to restore those originals.

This image carries a stock vendor SELinux policy. The SPRD builder compiles
`tools/patch_stock_sepolicy.c` and runs `tools/patch_stock_sepolicy.sh`
automatically. For a local build, compile the C helper against static
`libsepol`, set `SEPOLICY_PATCHER` to it, then run the shell helper; it rebuilds
`recovery/root/sepolicy` from `prebuilt/sepolicy.stock` with `init` and
`recovery` permissive.
This device uses the SC27XX input vibrator overlay.
This platform also includes the UMS9620/UMS9230 legacy DRM modeset overlay.

## K901 hardware quirks carried by this tree

- Panel: 320x480 HVGA. The DTB `sprd,sr-width=720 / sr-height=1600` is the DPU
  upscale canvas, not the physical panel.
- Touch: Chipone CHSC6540, i2c `3-002e`, compatible `tlsc6x,tlsc6x_ts`. The
  driver only ships in `vendor_dlkm`, which recovery cannot mount (no mapper /
  by-name node), so `chsc6540_ts.ko` is embedded in the ramdisk and declared
  through `TW_LOAD_VENDOR_MODULES`. `twrp.cpp` calls the loader before
  `gui_init()` because input devices are opened there.
- `gui/gui.cpp`: keep the normal frame budget while touch events stream in. The
  driver raises SYN_REPORT on every IRQ, so the stock 500 ms stretch dropped the
  UI to ~2 fps whenever a finger rested on the panel.
- `init.custom.rc`: clear `tlsc_esd_ctl` after probe. The ESD work item costs a
  ~1 s DSI timeout every 3 s.
