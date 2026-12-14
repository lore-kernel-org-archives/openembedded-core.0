Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.77571.1797261746765856124
 for <openembedded-core@lists.openembedded.org>;
 Mon, 14 Dec 2026 07:22:27 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@linuxfoundation.org header.s=google header.b=VH+cC9uX;
 spf=pass (domain: linuxfoundation.org, ip: 209.85.128.44, mailfrom: richard.purdie@linuxfoundation.org)
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4a2000d5fb1so18996085e9.1
        for <openembedded-core@lists.openembedded.org>; Mon, 14 Dec 2026 07:22:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1797261745; x=1797866545; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=e+ZFC6bm1tPAQPiyzTuP84IN+QCE3fjthSLpRVM9Roo=;
        b=VH+cC9uX0RnH0Y15Bvt2ZCa2ZNLXDT39luMdHt1TSG2ELDL1cIAdn5f8FHKYml9sZl
         +PM9PVinpx5W2GvGWYW4ytYwZWv7vz0oR0Ss+E0W9eom6/P5ZQKoljgNsYGnyOug62JH
         Qrk9xcXS3U1wYWOe+ASElcCKhGlrxRODrxjnE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797261745; x=1797866545;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=e+ZFC6bm1tPAQPiyzTuP84IN+QCE3fjthSLpRVM9Roo=;
        b=cboJFElXCCCIDY4hLvtoLqmvBwaPH/qvqw/gIFFiZ/O/lwV+uOU8abiefvprVdzDwT
         AMf1u3WTl4bTMtbcueu3uXBtTXQognS4HAcBSDphfGF4eo6ZgoanXv578GgQ80zARYKP
         0TAqsq1/0wRDazMDo+Jztjp1QodZ6gKiMb0GDgPwTs1pbXBwqk96lMJ6gMY8dNkKX1F8
         PMbauPo2GlNuwIhzn3e7aj4rL2F742Kvveo3I0LNbC5jLZmVYVVKXQzc4Q7DWanI6B9S
         fuo+2uK0SurUBvmUgZPxSKztA6Q6mktS7XTuDUBQo0HnuNQgDI2SfI7JneFWBPUJeI8D
         hp5w==
X-Gm-Message-State: APuU4Z+bd4gUBGm7QoEzMX7LsBAYPvhxkh56LOSiw1y3gTq3h9zcixfI
	lxMX2KCUDpk3vcruz5E+16Ebm9RNoFpOIZIrabuFxB3DTpVmPHQaubm+DsiiPAFBA/agmyC6Dww
	swF9Wzvg=
X-Gm-Gg: AZFdTZerHYG4Sk9jNpNi+51p9NkYPLX5838qLLOh+nId/hnGVKy6q5hPWZ3ldn6NFxr
	WFgit4jSl1MS5qBWdhBTKgi6+T4AQq3sbgdRo+3CZ85RbOZZDpb43KzHNHgLRZbADszY5rErInm
	qBGxRybWOBUonp6zYu1pRFWqDGD+toVTLPoUVHCJyZAe+q5ZXNcGagpOCGIwKXD6HcIF7zGzXUC
	L51TbvRg8mFV2E5bFtSQzMWk3RyNijHZ6oj3bYFKZvN6rFiB5F7a7C9JGG0FwQ0IQ58thrZO9DX
	tLffeIE2kHK48PJltQ5diCG1hmYXTS3JdxA0rVmT24AhI3OfG4MnfQ+vNF+pHpxMlsUTRccTY0C
	wycsJ3QkjNnlY3EdDhcT9MBxTOT3MhnUuFl2hvAru23bNek/crZLyaIuDiE8XIR5zTr2mr8QG7b
	owsrvvcO98jztdXJj3nxyOKmN0bmWUFKAyi+dD4SpS7AxS5zDfD2oKYDJzQ0PmHzVQdw1pfGjRr
	ldagkOlOgqaCcFn9ISBUUXcrFKypnUIY8+75kNtnWHl1I+Kl/QDiBowH9mApB+R/QNLKRqWyZ+Z
	E3TmDEIMCb6yLj02TlUrABwTJ/hI3YyvK/7LcoRopK0+NCMQHHbAnvQLbmWfPxgPU6jtHuFwmtJ
	BXg==
X-Received: by 2002:a05:600d:82e1:b0:4bb:ac7a:23f7 with SMTP id 5b1f17b1804b1-4bc368c580cmr120790955e9.26.1797261745270;
        Mon, 14 Dec 2026 07:22:25 -0800 (PST)
Return-Path: <richard.purdie@linuxfoundation.org>
Received: from max.int.rpsys.net ([2001:8b0:aba:5f3c:3156:10ef:b35:2278])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd88439372sm16577845e9.1.2026.12.14.07.22.24
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:22:24 -0800 (PST)
From: Richard Purdie <richard.purdie@linuxfoundation.org>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH 21/26] kernel: Use getBool() for KERNEL_DTBVENDORED
Date: Mon, 14 Dec 2026 15:21:52 +0000
Message-ID: <20261214152157.592491-21-richard.purdie@linuxfoundation.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261214152157.592491-1-richard.purdie@linuxfoundation.org>
References: <20261214152157.592491-1-richard.purdie@linuxfoundation.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 14 Dec 2026 15:22:34 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252834
Content-Type: text/plain; charset="utf-8"

Convert to use a boolean value and getBool as the access mechanism.

Update the fitimage selftests to set True/False and interpret bitbake -e
output with bb.utils.to_boolean().

AI-Generated: Uses Claude Opus 5.5
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
---
 meta/classes-recipe/kernel-devicetree.bbclass | 4 ++--
 meta/classes-recipe/kernel-fit-image.bbclass  | 6 +++---
 meta/classes-recipe/kernel.bbclass            | 2 +-
 meta/lib/oeqa/selftest/cases/fitimage.py      | 6 +++---
 4 files changed, 9 insertions(+), 9 deletions(-)

diff --git a/meta/classes-recipe/kernel-devicetree.bbclass b/meta/classes-recipe/kernel-devicetree.bbclass
index 49c39e27ec1..028f237898f 100644
--- a/meta/classes-recipe/kernel-devicetree.bbclass
+++ b/meta/classes-recipe/kernel-devicetree.bbclass
@@ -82,7 +82,7 @@ kernel_do_install:append() {
 	for dtbf in ${KERNEL_DEVICETREE}; do
 		dtb=`normalize_dtb "$dtbf"`
 		dtb_path=`get_real_dtb_path_in_kernel "$dtb"`
-		if "${@'false' if oe.types.boolean(d.getVar('KERNEL_DTBVENDORED')) else 'true'}"; then
+		if "${@'false' if d.getBool('KERNEL_DTBVENDORED') else 'true'}"; then
 			dtb_ext=${dtb##*.}
 			dtb_base_name=`basename $dtb .$dtb_ext`
 			dtb=$dtb_base_name.$dtb_ext
@@ -97,7 +97,7 @@ kernel_do_deploy:append() {
 		dtb_ext=${dtb##*.}
 		dtb_base_name=`basename $dtb .$dtb_ext`
 		install -d $deployDir
-		if "${@'false' if oe.types.boolean(d.getVar('KERNEL_DTBVENDORED')) else 'true'}"; then
+		if "${@'false' if d.getBool('KERNEL_DTBVENDORED') else 'true'}"; then
 			dtb=$dtb_base_name.$dtb_ext
 		fi
 		install -m 0644 ${D}/${KERNEL_DTBDEST}/$dtb $deployDir/$dtb_base_name.$dtb_ext
diff --git a/meta/classes-recipe/kernel-fit-image.bbclass b/meta/classes-recipe/kernel-fit-image.bbclass
index 10fde6c66f3..fc58d012de6 100644
--- a/meta/classes-recipe/kernel-fit-image.bbclass
+++ b/meta/classes-recipe/kernel-fit-image.bbclass
@@ -52,7 +52,7 @@ UBOOT_MKIMAGE_KERNEL_TYPE ?= "kernel"
 KERNEL_IMAGEDEST ?= "/boot"
 
 def apply_dtbvendored(d,dtb):
-    if d.getVar('KERNEL_DTBVENDORED') != "1":
+    if not d.getBool('KERNEL_DTBVENDORED'):
         mapped_name = os.path.basename(dtb)
     else:
         mapped_name = dtb.replace('/', '_')
@@ -96,11 +96,11 @@ python do_compile() {
     external_kernel_devicetree = d.getVar("EXTERNAL_KERNEL_DEVICETREE")
     if kernel_devicetree:
         for dtb in kernel_devicetree.split():
-            # In deploy_dir the DTBs are without sub-directories also with KERNEL_DTBVENDORED = "1"
+            # In deploy_dir the DTBs are without sub-directories also with KERNEL_DTBVENDORED = True
             dtb_name = os.path.basename(dtb)
             # With vendored DTs, use the DT name as listed in KERNEL_DEVICETREE
             # and replace any path separators with underscores, this behaves the
-            # same way as KERNEL_DTBVENDORED = "1" did in OE 5.0 and older.
+            # same way as KERNEL_DTBVENDORED = True did in OE 5.0 and older.
             conf_name = apply_dtbvendored(d, dtb)
 
             # Skip DTB if it's also provided in EXTERNAL_KERNEL_DEVICETREE directory
diff --git a/meta/classes-recipe/kernel.bbclass b/meta/classes-recipe/kernel.bbclass
index 052a97018e1..fcc14db6f1a 100644
--- a/meta/classes-recipe/kernel.bbclass
+++ b/meta/classes-recipe/kernel.bbclass
@@ -229,7 +229,7 @@ KERNEL_RELEASE ?= "${KERNEL_VERSION}"
 KERNEL_OUTPUT_DIR ?= "arch/${ARCH}/boot"
 KERNEL_IMAGEDEST ?= "boot"
 KERNEL_DTBDEST ?= "${KERNEL_IMAGEDEST}"
-KERNEL_DTBVENDORED ?= "0"
+KERNEL_DTBVENDORED ?= False
 
 #
 # configuration
diff --git a/meta/lib/oeqa/selftest/cases/fitimage.py b/meta/lib/oeqa/selftest/cases/fitimage.py
index 8cf930a4609..c7eb9b702bd 100644
--- a/meta/lib/oeqa/selftest/cases/fitimage.py
+++ b/meta/lib/oeqa/selftest/cases/fitimage.py
@@ -427,7 +427,7 @@ class FitImageTestCase(OESelftestTestCase):
     def _apply_dtbvendored(bb_vars,dtb):
         """ This is (and should remain) the same logic that is in kernel-fit-image.bbclass
         """
-        if bb_vars.get('KERNEL_DTBVENDORED') != "1":
+        if not bb.utils.to_boolean(bb_vars.get('KERNEL_DTBVENDORED')):
             mapped_name = os.path.basename(dtb)
         else:
             mapped_name = dtb.replace('/', '_')
@@ -1469,7 +1469,7 @@ FIT_HASH_ALG = "sha256"
         """
         machine = self._get_machine_or_skip()
         config = """
-KERNEL_DTBVENDORED = "0"
+KERNEL_DTBVENDORED = False
 """
         config = FitImageTestCase._config_add_machine_settings(config, machine, keys=["KERNEL_DEVICETREE", "UBOOT_MACHINE", "UBOOT_DTB_BINARY", "UBOOT_ARCH"])
         config = self._config_add_kernel_classes(config)
@@ -1487,7 +1487,7 @@ KERNEL_DTBVENDORED = "0"
         """
         machine = self._get_machine_or_skip()
         config = """
-KERNEL_DTBVENDORED = "1"
+KERNEL_DTBVENDORED = True
 """
         config = FitImageTestCase._config_add_machine_settings(config, machine, keys=["KERNEL_DEVICETREE", "UBOOT_MACHINE", "UBOOT_DTB_BINARY", "UBOOT_ARCH"])
         config = self._config_add_kernel_classes(config)
