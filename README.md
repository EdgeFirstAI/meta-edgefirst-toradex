# meta-edgefirst-toradex

Toradex integration for the [EdgeFirst Perception Platform](https://github.com/EdgeFirstAI/meta-edgefirst), one layer per silicon family. It is pinned by the `torizon` branch of [EdgeFirstAI/yocto](https://github.com/EdgeFirstAI/yocto).

| Layer | Collection | Depends on | Series | Boards |
|-------|------------|------------|--------|--------|
| `imx/` | `edgefirst-toradex-imx` | `edgefirst-imx`, `edgefirst-imx-freescale`, `edgefirst-imx-ara2` | walnascar | Verdin i.MX 8M Plus and i.MX 95 on Torizon OS |

Toradex's TI, Qualcomm and Synaptics modules would each get a layer of their own.

## imx/

Torizon OS integration for Verdin i.MX 8M Plus and i.MX 95, at the Foundation tier: NPU enablement (VSI Vivante on i.MX 8M Plus, eIQ Neutron on i.MX 95), the TensorFlow Lite VX and Neutron delegates, the Ara-2 runtime, and the `edgefirst-client` and `edgefirst-profiler` tools. Everything above Foundation runs as containers on Torizon.

Torizon builds on `meta-freescale` without `meta-imx-bsp` or `meta-imx-sdk`, so it adds `meta-edgefirst-imx/freescale/` for the Vivante 6.4.11.p4.2 stack, `libcamera` 0.5.2 i.MX and the NEO IPA, and `meta-edgefirst-imx/ara2/` for NXP's Ara-2 runtime 3.0.

- `recipes-core/packagegroups/packagegroup-edgefirst-torizon.bb` composes `packagegroup-edgefirst`, `-npu`, `-studio` and `-ara2` from `meta-edgefirst` with a hand-picked GPU, camera and codec set.
- `recipes-images/images/torizon-edgefirst.bb` is the EdgeFirst image. It requires Toradex's `torizon-docker` recipe, or `torizon-minimal` when `EDGEFIRST_TORIZON_BASE = "minimal"` is set in `local.conf`, installs that packagegroup, and sets the OSTree branch to `0/<machine>/torizon/edgefirst/<purpose>` with `develop`, `testing` or `release` as the purpose. The stock `torizon-docker` and `torizon-minimal` images build unmodified.
- `recipes-kernel/linux/linux-toradex-imx_%.bbappend` takes the Neutron patches from `meta-edgefirst-imx` through `linux-edgefirst-neutron.inc` and interleaves them with `0010`, `0011` and `0013`, which bring Toradex's Neutron driver level with NXP's L6.12.49-2.2.0 (interrupt-driven inference, the `send_reset` mutex, the register read-back removal).
- `recipes-kernel/linux/device-tree-overlays-imx_%.bbappend` builds `verdin-imx95_efpi-npu-dma-512m_overlay.dtbo`, which raises the `/reserved-memory/npu-dma` pool used by the Neutron NPU from 128 MiB to 512 MiB, and adds it to `overlays.txt` so it is applied at boot.
- `recipes-multimedia/libcamera/libcamera_%.bbappend` builds libcamera without its GStreamer plugin and Python bindings.
- `recipes-sota/aktualizr-torizon/aktualizr-torizon_git.bbappend` moves aktualizr to a revision that builds against the pinned Boost.
- `recipes-core/edgefirst-ostree-remote`, `recipes-extended/ostree` and `recipes-graphics/wayland/weston-init.bbappend` set up the EdgeFirst OSTree remote and run Weston as the `torizon` user; `files/` holds the static user and group tables.

## Usage

Build with `bitbake torizon-edgefirst`. Select this layer through the manifest on the `torizon` branch of `EdgeFirstAI/yocto`, which also pins `meta-edgefirst`, `meta-edgefirst-imx` and the Toradex layers.

## License

Apache-2.0.
