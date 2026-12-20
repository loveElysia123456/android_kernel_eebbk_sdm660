# SPDX-License-Identifier: GPL-2.0-only
#
# Manager package and signature identity compiled into KernelSU.
# Included from kernel/Kbuild.

KSU_PACKAGE_NAME := com.sukisu.nova
KSU_EXPECTED_SIZE := 0x316
KSU_EXPECTED_HASH := fb15deba4944a45c11cbce2ed1f323a4ef4958dcbf10ab01f6ba47351a81dd2b

$(info -- KernelSU Manager package name: $(KSU_PACKAGE_NAME))
$(info -- KernelSU Manager signature size: $(KSU_EXPECTED_SIZE))
$(info -- KernelSU Manager signature hash: $(KSU_EXPECTED_HASH))

CFLAGS_core/init.o += -DKSU_PACKAGE_NAME=\"$(KSU_PACKAGE_NAME)\"
CFLAGS_core/init.o += -DEXPECTED_SIZE=$(KSU_EXPECTED_SIZE)
CFLAGS_core/init.o += -DEXPECTED_HASH=\"$(KSU_EXPECTED_HASH)\"
