# Applies the Neutron driver patches on verdin-imx95: the shared ones from
# meta-edgefirst-imx and this layer's 0010, 0011 and 0013, in the order the
# tree needs. The Neutron NPU memory pool size is set by the
# device-tree-overlays-imx bbappend.
require recipes-kernel/linux/linux-edgefirst-neutron.inc

FILESEXTRAPATHS:prepend := "${THISDIR}/${PN}:"

# Keeps the git hash out of the kernel release string.
SCMVERSION = "n"

EDGEFIRST_NEUTRON_PATCHES = ""
EDGEFIRST_NEUTRON_PATCHES:verdin-imx95 = " \
    0001-staging-neutron-export-buffers-as-dma-buf.patch \
    0003-staging-neutron-import-dma-buf-namespace.patch \
    0010-neutron-enable-irq-mode-for-inference-jobs.patch \
    0011-neutron-add-mutex-protection-for-send_reset.patch \
    0005-neutron-fix-rproc-probe-race-null-deref.patch \
    0013-remoteproc-imx_neutron-remove-register-write-verification.patch \
    0004-staging-neutron-rework-driver-firmware-mailbox-handshake.patch \
"
