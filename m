Received: from mta-64-225.siemens.flowmailer.net (mta-64-225.siemens.flowmailer.net [185.136.64.225])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.27666.1798451753765717153
 for <openembedded-core@lists.openembedded.org>;
 Mon, 28 Dec 2026 01:55:55 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=adrian.freihofer@siemens.com header.s=fm2 header.b=XaQl28nC;
 spf=pass (domain: rts-flowmailer.siemens.com, ip: 185.136.64.225, mailfrom: fm-1329275-20261228095551c534eecd9000020728-8nc1jp@rts-flowmailer.siemens.com)
Received: by mta-64-225.siemens.flowmailer.net with ESMTPSA id 20261228095551c534eecd9000020728
        for <openembedded-core@lists.openembedded.org>;
        Mon, 28 Dec 2026 10:55:51 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm2;
 d=siemens.com; i=adrian.freihofer@siemens.com;
 h=from:from:sender:to:to:cc:cc:subject:subject:content-type:content-type:content-transfer-encoding:content-transfer-encoding:References:In-Reply-To:Date:Message-ID:MIME-Version;
 bh=QwcsJLwQNKLTk2HhSaDlXP7LUgP1ud6GMARTNDb36pY=;
 b=XaQl28nCULzeXiBK3ymG0NFhq/93xsni9cbKIqhQvFn0KZqxr/0U5JJRtLeAKM664FqNjq
 bQw9m0z4iNWCvpm1x+6Nx+mEy9075rff6mC04gnCFSImiK0LnINEx+9V3nRI1oIHRRssU4D1
 8vZY9qnlqiaC8IwKHdlqxOSoPAkQxHag9dN54UgtNgfalo+w5bO26dyeLZVg20tdMKh6TGq4
 PkxRRpNDgVYYfWDVwP9QlrBDauA9NGbYk+eJIrR02vwLwfgAViw0tW1NaxnnPS/6TbPbvUPX
 9CZNewow9bF7j3itA0BEZFEVvK/LeN+trUhOsOR8nLchkTvq8i3z2ARw==;
From: Adrian Freihofer <adrian.freihofer@siemens.com>
Date: Mon, 28 Dec 2026 10:55:24 +0100
Subject: [PATCH 4/6] qemu: drop the musl mremap EFAULT patch
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261228-adrianf-qemu-11-2-0-v1-4-8f61aaa44165@siemens.com>
References: <20261228-adrianf-qemu-11-2-0-v1-0-8f61aaa44165@siemens.com>
In-Reply-To: <20261228-adrianf-qemu-11-2-0-v1-0-8f61aaa44165@siemens.com>
To: openembedded-core@lists.openembedded.org
Cc: Adrian Freihofer <adrian.freihofer@siemens.com>
X-Flowmailer-Platform: Siemens
Feedback-ID: 519:519-1329275:519-21489:flowmailer
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 28 Dec 2026 09:55:56 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253741

The patch makes target_mremap() return EFAULT for an invalid old range,
which musl's realloc() needs to stop looping under qemu-i386. Upstream
now covers this, and since 11.0.0 the patch's early check is wrong:

- ccc5ccc17f (6.0.0, also from the original 2021 report) fixed the
  related assert; the EFAULT part was never merged.
- 2422884ec5 (11.0.0) returns EFAULT for an invalid old range and
  EINVAL for an invalid new range, checked in that order as Linux does.
- 5e5b278d2b (11.0.0) handles old_size == 0 on shared mappings before
  the old-range check (QEMU #3105). guest_range_valid_untagged() is
  always false for a length of 0, so the patch's check rejects every
  such call with EFAULT and reverts this fix.

Comparing an i386 mremap() probe run natively and under qemu-i386: with
the patch, mremap(shared, 0, len, MREMAP_MAYMOVE) fails with EFAULT
instead of succeeding, and invalid old and new ranges with MREMAP_FIXED
give EFAULT instead of EINVAL. Without it, qemu-i386 matches the kernel
for these and for musl's realloc() pattern. gobject-introspection,
gdk-pixbuf and pango build for musl qemux86, running g-ir-scanner under
qemu-i386.

AI-Generated: Uses GitHub Copilot (Claude Opus 5.5)
Signed-off-by: Adrian Freihofer <adrian.freihofer@siemens.com>
---
 meta/recipes-devtools/qemu/qemu.inc                |  1 -
 ...me-user-space-mmap-tweaks-to-address-musl.patch | 39 ----------------------
 2 files changed, 40 deletions(-)

diff --git a/meta/recipes-devtools/qemu/qemu.inc b/meta/recipes-devtools/qemu/qemu.inc
index c950ec01b2..5ace460d7c 100644
--- a/meta/recipes-devtools/qemu/qemu.inc
+++ b/meta/recipes-devtools/qemu/qemu.inc
@@ -26,7 +26,6 @@ SRC_URI = "https://download.qemu.org/${BPN}-${PV}.tar.xz \
            file://0001-qemu-Add-addition-environment-space-to-boot-loader-q.patch \
            file://0002-apic-fixup-fallthrough-to-PIC.patch \
            file://0004-qemu-Do-not-include-file-if-not-exists.patch \
-           file://0005-qemu-Add-some-user-space-mmap-tweaks-to-address-musl.patch \
            file://0006-qemu-Determinism-fixes.patch \
            file://0007-tests-meson.build-use-relative-path-to-refer-to-file.patch \
            file://0008-Define-MAP_SYNC-and-MAP_SHARED_VALIDATE-on-needed-li.patch \
diff --git a/meta/recipes-devtools/qemu/qemu/0005-qemu-Add-some-user-space-mmap-tweaks-to-address-musl.patch b/meta/recipes-devtools/qemu/qemu/0005-qemu-Add-some-user-space-mmap-tweaks-to-address-musl.patch
deleted file mode 100644
index 71e28e53ae..0000000000
--- a/meta/recipes-devtools/qemu/qemu/0005-qemu-Add-some-user-space-mmap-tweaks-to-address-musl.patch
+++ /dev/null
@@ -1,39 +0,0 @@
-From 7dd7689842760563a496fd2143dffc0c50e849e9 Mon Sep 17 00:00:00 2001
-From: Richard Purdie <richard.purdie@linuxfoundation.org>
-Date: Fri, 8 Jan 2021 17:27:06 +0000
-Subject: [PATCH] qemu: Add some user space mmap tweaks to address musl 32 bit
-
-When using qemu-i386 to build qemux86 webkitgtk on musl, it sits in an
-infinite loop of mremap calls of ever decreasing/increasing addresses.
-
-I suspect something in the musl memory allocation code loops indefinitely
-if it only sees ENOMEM and only exits when it hits EFAULT.
-
-According to the docs, trying to mremap outside the address space
-can/should return EFAULT and changing this allows the build to succeed.
-
-A better return value for the other cases of invalid addresses is EINVAL
-rather than ENOMEM so adjust the other part of the test to this.
-
-Upstream-Status: Submitted [https://lists.gnu.org/archive/html/qemu-devel/2021-01/msg01355.html]
-Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
----
- linux-user/mmap.c | 5 +++++
- 1 file changed, 5 insertions(+)
-
-diff --git a/linux-user/mmap.c b/linux-user/mmap.c
-index cc0c2ee6c..5afd41319 100644
---- a/linux-user/mmap.c
-+++ b/linux-user/mmap.c
-@@ -1114,6 +1114,11 @@ abi_long target_mremap(abi_ulong old_addr, abi_ulong old_size,
-     int prot;
-     void *host_addr;
- 
-+    if (!guest_range_valid_untagged(old_addr, old_size)) {
-+        errno = EFAULT;
-+        return -1;
-+    }
-+
-     if (((flags & MREMAP_FIXED) &&
-          !guest_range_valid_untagged(new_addr, new_size)) ||
-         ((flags & MREMAP_MAYMOVE) == 0 &&

-- 
2.98.0

