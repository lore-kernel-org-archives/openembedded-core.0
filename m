Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.77559.1797261729304223086
 for <openembedded-core@lists.openembedded.org>;
 Mon, 14 Dec 2026 07:22:09 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@linuxfoundation.org header.s=google header.b=MYbPRAVt;
 spf=pass (domain: linuxfoundation.org, ip: 209.85.128.46, mailfrom: richard.purdie@linuxfoundation.org)
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bd85564de9so6962845e9.2
        for <openembedded-core@lists.openembedded.org>; Mon, 14 Dec 2026 07:22:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1797261728; x=1797866528; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=E+IQLmp7GKqA8nSCClr2UMMUbz10QLYtSC9lTl54ACE=;
        b=MYbPRAVt1JnHuMwKcVKTEUilKWuAbxJ5hEmPgjnsYUgM+WWLcrO/UvILRY0nm2TUvn
         AKc93HvJJTAwL5NiMOtOq1DEzs/3xRT8rFVK711ZKq+uEhkiy1BamOSMjKZk8ZCRHvvW
         5rZtxUis4P+aM4sezO4oRxHNm+28jSjnUVSMc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797261728; x=1797866528;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=E+IQLmp7GKqA8nSCClr2UMMUbz10QLYtSC9lTl54ACE=;
        b=smtIwuQ12be8kNYWnR7hCF9fL3Un4rifOZ+4XyWARAsy4VLWvvBQhhfa7TktGM2G63
         J9KnRymnHO27O6ymWPcqLQxWxD664koCwlcpCfbG+hPSophlcrA0D1FIeJr+/qzR/s9c
         EQjTF+8d/iGMzgDG7Rev22LYa8ZT1TmFgQH54q7QiY2uWyPhSIH1aH/+Q1l6ul5CDrJG
         2yffJkizhFE9Nkfywj+SmP5m4daouclS4Kto1hYJ7sVnNwiy6dpxcg3jXPShk0OnAy93
         OfShN0C5P41dkY5pXDqVELGC+tPCOXdNjVgtnGlK6I74nQ2PNPLZzeirLFYx7GIns2D8
         6LQw==
X-Gm-Message-State: APuU4Z/pU+BRFkB9duGXoj+Ksnwe1GMmwT+y9A9+W44BqojDyvXxu4jn
	co5j3psMhN8bTI14fPmfns3tP5eCHRVJUaKYHSBPHhFzt8c2BEmYKbg69zQ5K9yHGGJDyNYu+E6
	zDq3gtx4=
X-Gm-Gg: AZFdTZeRxM4bknIANuvWmsR4f+xsYE5k2cFJ+WNqz5iTt656f1mvIiO5JcHYWvZKCxF
	2ltuDly+z8mgNW2rQVn5PIjbKnnrivctPqntd0TiZ/Dk+IDFaI2rtVdg9ewiX8gcQ4P3OnubCj1
	SgWRz10/Q6x3l5cLTaai4gzg4ccRs5eGjVHXx6+j6T4ZWoasvTz1usreyHOaoMxPZ+PX6f4mKBA
	+DK+F+/s+2exbYsF/amuaFXHPKZE3HeyPXJRjvz6q8+7XvEDgopZgHd8ajJZpxP1kWbW2C6RbHR
	+XGNXB1f25lRETqCHGPlKGUaKc04og8CvBxm13ietiUUXPGBXN28rTIYIM8/YqFaccXgLWgDS0g
	zd+LNAWiHA0/VMprqio0dHj6t8/k1lM5qe1hToHB4ptDWTt4+D0xy2IuUyVF6dW4F4TAgo0GjRR
	KcslcvoWA7fjoVsqQNSw4c7rSJDVQYXGKeJUw/Fdt0VwdRiCbmwDO9LFvrr8kMhD7qhyk7uUYQR
	EcJCkkVylBCmfKuYwbZ3sPsP8iuo74NUHoKve9+vI34ivbzN3Zr3cfKq/4ahZtf6s07lly9LBjD
	EFeEfRmBiFI85LG77jkEWzncKGsheTIxMndN8RGPgyVLCcOMFpRxd8Fn
X-Received: by 2002:a05:600c:354b:b0:4a4:3a2d:15da with SMTP id 5b1f17b1804b1-4bc34d3bd78mr146390975e9.15.1797261727673;
        Mon, 14 Dec 2026 07:22:07 -0800 (PST)
Return-Path: <richard.purdie@linuxfoundation.org>
Received: from max.int.rpsys.net ([2001:8b0:aba:5f3c:3156:10ef:b35:2278])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd88439372sm16577845e9.1.2026.12.14.07.22.06
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:22:07 -0800 (PST)
From: Richard Purdie <richard.purdie@linuxfoundation.org>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH 07/26] overlayfs-etc: Use getBool() for its boolean settings
Date: Mon, 14 Dec 2026 15:21:38 +0000
Message-ID: <20261214152157.592491-7-richard.purdie@linuxfoundation.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261214152157.592491-1-richard.purdie@linuxfoundation.org>
References: <20261214152157.592491-1-richard.purdie@linuxfoundation.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 14 Dec 2026 15:22:12 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252819
Content-Type: text/plain; charset="utf-8"

Convert to use boolean values and getBool as the access mechanism.

AI-Generated: Uses Claude Opus 5.5
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
---
 meta/classes-recipe/overlayfs-etc.bbclass | 16 ++++++++--------
 meta/lib/oeqa/selftest/cases/overlayfs.py | 18 +++++++++---------
 2 files changed, 17 insertions(+), 17 deletions(-)

diff --git a/meta/classes-recipe/overlayfs-etc.bbclass b/meta/classes-recipe/overlayfs-etc.bbclass
index 6ee97fb30cd..73ab2dca4ec 100644
--- a/meta/classes-recipe/overlayfs-etc.bbclass
+++ b/meta/classes-recipe/overlayfs-etc.bbclass
@@ -24,7 +24,7 @@
 #    parameters in order to make it work, but it poses a restriction that package-management can't
 #    be used, becaause updating init manager would remove generated script
 # 2. If you are would like to keep original init as is, you can set
-#    OVERLAYFS_ETC_USE_ORIG_INIT_NAME = "0"
+#    OVERLAYFS_ETC_USE_ORIG_INIT_NAME = False
 #    Then generated init will be named /sbin/preinit and you would need to extend you kernel parameters
 #    manually in your bootloader configuration.
 #
@@ -32,16 +32,16 @@
 # overlay is out of scope of this class
 
 ROOTFS_POSTPROCESS_COMMAND += '${@bb.utils.contains("IMAGE_FEATURES", "overlayfs-etc", "create_overlayfs_etc_preinit", "", d)}'
-IMAGE_FEATURES_CONFLICTS_overlayfs-etc = "${@ 'package-management' if bb.utils.to_boolean(d.getVar('OVERLAYFS_ETC_USE_ORIG_INIT_NAME'), True) else ''}"
+IMAGE_FEATURES_CONFLICTS_overlayfs-etc = "${@ 'package-management' if d.getBool('OVERLAYFS_ETC_USE_ORIG_INIT_NAME', default=True) else ''}"
 
 OVERLAYFS_ETC_MOUNT_POINT ??= ""
 OVERLAYFS_ETC_FSTYPE ??= ""
 OVERLAYFS_ETC_DEVICE ??= ""
-OVERLAYFS_ETC_USE_ORIG_INIT_NAME ??= "1"
+OVERLAYFS_ETC_USE_ORIG_INIT_NAME ??= True
 OVERLAYFS_ETC_MOUNT_OPTIONS ??= "defaults"
 OVERLAYFS_ETC_INIT_TEMPLATE ??= "${COREBASE}/meta/files/overlayfs-etc-preinit.sh.in"
-OVERLAYFS_ETC_EXPOSE_LOWER ??= "0"
-OVERLAYFS_ETC_CREATE_MOUNT_DIRS ??= "1"
+OVERLAYFS_ETC_EXPOSE_LOWER ??= False
+OVERLAYFS_ETC_CREATE_MOUNT_DIRS ??= True
 
 do_rootfs[file-checksums] += "${OVERLAYFS_ETC_INIT_TEMPLATE}:True"
 
@@ -60,12 +60,12 @@ python create_overlayfs_etc_preinit() {
     with open(d.getVar("OVERLAYFS_ETC_INIT_TEMPLATE"), "r") as f:
         PreinitTemplate = f.read()
 
-    useOrigInit = oe.types.boolean(d.getVar('OVERLAYFS_ETC_USE_ORIG_INIT_NAME'))
+    useOrigInit = d.getBool('OVERLAYFS_ETC_USE_ORIG_INIT_NAME')
     preinitPath = oe.path.join(d.getVar("IMAGE_ROOTFS"), d.getVar("base_sbindir"), "preinit")
     initBaseName = oe.path.join(d.getVar("base_sbindir"), "init")
     origInitNameSuffix = ".orig"
-    exposeLower = oe.types.boolean(d.getVar('OVERLAYFS_ETC_EXPOSE_LOWER'))
-    createMoundDirs = oe.types.boolean(d.getVar('OVERLAYFS_ETC_CREATE_MOUNT_DIRS'))
+    exposeLower = d.getBool('OVERLAYFS_ETC_EXPOSE_LOWER')
+    createMoundDirs = d.getBool('OVERLAYFS_ETC_CREATE_MOUNT_DIRS')
 
     args = {
         'OVERLAYFS_ETC_MOUNT_POINT': overlayEtcMountPoint,
diff --git a/meta/lib/oeqa/selftest/cases/overlayfs.py b/meta/lib/oeqa/selftest/cases/overlayfs.py
index d0a3bfdd3c7..4280a046947 100644
--- a/meta/lib/oeqa/selftest/cases/overlayfs.py
+++ b/meta/lib/oeqa/selftest/cases/overlayfs.py
@@ -393,9 +393,9 @@ OVERLAYFS_ROOTFS_TYPE = "ext4"
 
         args = {
             'OVERLAYFS_INIT_OPTION': "" if origInit else "init=/sbin/preinit",
-            'OVERLAYFS_ETC_USE_ORIG_INIT_NAME': int(origInit == True),
+            'OVERLAYFS_ETC_USE_ORIG_INIT_NAME': origInit == True,
             'OVERLAYFS_ROOTFS_TYPE': rootfsType,
-            'OVERLAYFS_ETC_CREATE_MOUNT_DIRS': int(rootfsType == "ext4")
+            'OVERLAYFS_ETC_CREATE_MOUNT_DIRS': rootfsType == "ext4"
         }
 
         self.write_config(config.format(**args))
@@ -441,16 +441,16 @@ OVERLAYFS_ROOTFS_TYPE = "ext4"
         config = self.get_working_config()
 
         configLower = """
-OVERLAYFS_ETC_EXPOSE_LOWER = "1"
+OVERLAYFS_ETC_EXPOSE_LOWER = True
 IMAGE_INSTALL:append = " overlayfs-user"
 """
         testFile = "lower-layer-test.txt"
 
         args = {
             'OVERLAYFS_INIT_OPTION': "",
-            'OVERLAYFS_ETC_USE_ORIG_INIT_NAME': 1,
+            'OVERLAYFS_ETC_USE_ORIG_INIT_NAME': True,
             'OVERLAYFS_ROOTFS_TYPE': "ext4",
-            'OVERLAYFS_ETC_CREATE_MOUNT_DIRS': 1
+            'OVERLAYFS_ETC_CREATE_MOUNT_DIRS': True
         }
 
         self.write_config(config.format(**args))
@@ -491,9 +491,9 @@ IMAGE_INSTALL:append = " overlayfs-user"
 
         args = {
             'OVERLAYFS_INIT_OPTION': "",
-            'OVERLAYFS_ETC_USE_ORIG_INIT_NAME': 1,
+            'OVERLAYFS_ETC_USE_ORIG_INIT_NAME': True,
             'OVERLAYFS_ROOTFS_TYPE': "ext4",
-            'OVERLAYFS_ETC_CREATE_MOUNT_DIRS': 1
+            'OVERLAYFS_ETC_CREATE_MOUNT_DIRS': True
         }
 
         # read-only-rootfs is already set in get_working_config()
@@ -522,7 +522,7 @@ KERNEL_EXTRA_FEATURES:append = " \
 IMAGE_FSTYPES += "wic"
 OVERLAYFS_INIT_OPTION = "{OVERLAYFS_INIT_OPTION}"
 OVERLAYFS_ROOTFS_TYPE = "{OVERLAYFS_ROOTFS_TYPE}"
-OVERLAYFS_ETC_CREATE_MOUNT_DIRS = "{OVERLAYFS_ETC_CREATE_MOUNT_DIRS}"
+OVERLAYFS_ETC_CREATE_MOUNT_DIRS = {OVERLAYFS_ETC_CREATE_MOUNT_DIRS}
 WKS_FILE = "overlayfs_etc.wks.in"
 
 EXTRA_IMAGE_FEATURES += "read-only-rootfs"
@@ -532,7 +532,7 @@ IMAGE_FEATURES:remove = "package-management"
 OVERLAYFS_ETC_MOUNT_POINT = "/data"
 OVERLAYFS_ETC_FSTYPE = "ext4"
 OVERLAYFS_ETC_DEVICE = "/dev/sda3"
-OVERLAYFS_ETC_USE_ORIG_INIT_NAME = "{OVERLAYFS_ETC_USE_ORIG_INIT_NAME}"
+OVERLAYFS_ETC_USE_ORIG_INIT_NAME = {OVERLAYFS_ETC_USE_ORIG_INIT_NAME}
 
 ROOTFS_POSTPROCESS_COMMAND += "{OVERLAYFS_ROOTFS_TYPE}_rootfs"
 
