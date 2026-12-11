Received: from mta-65-225.siemens.flowmailer.net (mta-65-225.siemens.flowmailer.net [185.136.65.225])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.14820.1797003968403166655
 for <openembedded-core@lists.openembedded.org>;
 Fri, 11 Dec 2026 07:46:09 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=adrian.freihofer@siemens.com header.s=fm2 header.b=BK+DJS5l;
 spf=pass (domain: rts-flowmailer.siemens.com, ip: 185.136.65.225, mailfrom: fm-1329275-2026121115460555af1505ea0002074d-2ond49@rts-flowmailer.siemens.com)
Received: by mta-65-225.siemens.flowmailer.net with ESMTPSA id 2026121115460555af1505ea0002074d
        for <openembedded-core@lists.openembedded.org>;
        Fri, 11 Dec 2026 16:46:05 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm2;
 d=siemens.com; i=adrian.freihofer@siemens.com;
 h=from:from:sender:to:to:cc:cc:subject:subject:content-type:content-transfer-encoding:content-transfer-encoding:References:In-Reply-To:Date:Message-ID:MIME-Version;
 bh=5bSJKrnC5d1xtpsSWAyDE0zm5Sx4pNymGO4cNUY7dy8=;
 b=BK+DJS5lEmVdQq7AY73f23e9eN2gBPCpPnB9pTJ7Cu0ZuvA2gImN1WK2nEkdgPGPTOENYW
 pzt74Ev497ipMp5+tEpD0w4MnwH4Gp5NQl/rQE7FGEZwSb/MMMyPg5TKfCEo8V0FGAAe8TLo
 MnB1Sr4XmI7IDW/N9r3oAYrvN7dL3Uzayd7z4D2JpsvOML7uig2rJmmGih4MNo24zGPN+cAB
 ADVu9RnXf+RFZ6EQ6sg4ugbJE86JfQ8FThSHLL6LQqcd3nygHWsQqp+i+qANhbzJyIiZmBA3
 wFrBJR+QiJ4rmm6bwzFzOTkBtpIsO3fwb2krCPwaknBHZ22Ra2sXdL5g==;
From: Adrian Freihofer <adrian.freihofer@siemens.com>
To: openembedded-core@lists.openembedded.org
Cc: Vahid Gharaee <vgharaee@gmail.com>,
	Adrian Freihofer <adrian.freihofer@siemens.com>
Subject: [PATCH v5 2/8] kernel-fit-image: keep vendored configurations for external DTB overrides
Date: Fri, 11 Dec 2026 16:44:33 +0100
Message-ID: <20261211154540.1894803-3-adrian.freihofer@siemens.com>
In-Reply-To: <20261211154540.1894803-1-adrian.freihofer@siemens.com>
References: <20261211154540.1894803-1-adrian.freihofer@siemens.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Flowmailer-Platform: Siemens
Feedback-ID: 519:519-1329275:519-21489:flowmailer
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 11 Dec 2026 15:46:15 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252646
Content-Type: text/plain; charset="utf-8"

From: Vahid Gharaee <vgharaee@gmail.com>

A kernel DTB is skipped if EXTERNAL_KERNEL_DEVICETREE provides a DTB with
the same file name. Commit 4297b94c37 ("kernel-fit-image.bbclass: Fix
operation with KERNEL_DTBVENDORED = "1"") restored the vendored
configuration names, e.g. conf-arm_foundation-v8.dtb, but not for such
overridden DTBs. Their vendored configuration is missing, breaking boot
scripts, FIT_CONF_MAPPINGS and FIT_CONF_DEFAULT_DTB (which is mapped to the
vendored name since 3bceb2dabe) referring to it.

Keep the vendored configuration as an alias of the external DTB, resolving
external symlinks to their target. Like for the configurations of the
external DTBs, the compatible string of the DTB is added.

Signed-off-by: Vahid Gharaee <vgharaee@gmail.com>
Signed-off-by: Adrian Freihofer <adrian.freihofer@siemens.com>
---
 meta/classes-recipe/kernel-fit-image.bbclass | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/meta/classes-recipe/kernel-fit-image.bbclass b/meta/classes-recipe/kernel-fit-image.bbclass
index 6cfb049b9b..a6d5807e28 100644
--- a/meta/classes-recipe/kernel-fit-image.bbclass
+++ b/meta/classes-recipe/kernel-fit-image.bbclass
@@ -94,6 +94,8 @@ python do_compile() {
     # Prepare a DTB image section
     kernel_devicetree = d.getVar('KERNEL_DEVICETREE')
     external_kernel_devicetree = d.getVar("EXTERNAL_KERNEL_DEVICETREE")
+    # Vendored configuration names of kernel DTBs overridden by external DTBs
+    external_dtb_overrides = {}
     if kernel_devicetree:
         for dtb in kernel_devicetree.split():
             # In deploy_dir the DTBs are without sub-directories also with KERNEL_DTBVENDORED = "1"
@@ -107,6 +109,8 @@ python do_compile() {
             if external_kernel_devicetree:
                 ext_dtb_path = os.path.join(external_kernel_devicetree, dtb_name)
                 if os.path.exists(ext_dtb_path) and os.path.getsize(ext_dtb_path) > 0:
+                    if conf_name != dtb_name:
+                        external_dtb_overrides[conf_name] = dtb_name
                     continue
 
             # Copy the dtb or dtbo file into the FIT image assembly directory
@@ -131,6 +135,11 @@ python do_compile() {
                     root_node.fitimage_emit_section_dtb(dtb_name, dtb_name,
                         d.getVar("UBOOT_DTB_LOADADDRESS"), d.getVar("UBOOT_DTBO_LOADADDRESS"), True)
 
+        # Keep the vendored configuration names of overridden kernel DTBs
+        for conf_name, dtb_name in external_dtb_overrides.items():
+            symlink_target = oe.fitimage.symlink_points_below(dtb_name, external_kernel_devicetree)
+            root_node.fitimage_emit_section_dtb_alias(conf_name, symlink_target or dtb_name, True)
+
     # Prepare a u-boot script section
     fit_uboot_env = d.getVar("FIT_UBOOT_ENV")
     if fit_uboot_env:
-- 
2.56.1

