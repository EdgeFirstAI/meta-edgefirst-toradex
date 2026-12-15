# Changelog — meta-edgefirst-toradex

## [Unreleased]

### Layer Changes

- The repository is renamed from `meta-edgefirst-torizon` and holds one layer per silicon family. The Verdin i.MX content moves to `imx/`, collection `edgefirst-toradex-imx`, which depends on `meta-edgefirst-imx`'s `imx/` and `freescale/` layers.
- The `imx/` layer depends on `meta-edgefirst-imx/ara2`, which provides NXP's Ara-2 runtime 3.0 that the image installs.
- The Vivante 6.4.11.p4.2, `libcamera` 0.5.2 i.MX and NEO IPA recipes moved to `meta-edgefirst-imx/freescale/`, the `tim-vx` unpack fix and the Neutron udev rule to `meta-edgefirst-imx/imx/`, and the release fields of `/etc/os-release` to `meta-edgefirst`.
- The kernel takes the Neutron DMA-BUF, remoteproc and mailbox patches through `linux-edgefirst-neutron.inc` instead of finding them in the `meta-edgefirst` checkout.
- `packagegroup-edgefirst-torizon` installs NXP's Ara-2 runtime 3.0 and `edgefirst-ara2`.
- The `linux-toradex-imx` kernel release no longer carries a git hash: `SCMVERSION` is `n`, as in Toradex's BSP class.
- The `imx/` layer depends on version 1 or newer of `meta-edgefirst-imx`, and prefers `libcamera` 0.5.2 for i.MX on Verdin i.MX 95.
