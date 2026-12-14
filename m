Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.77554.1797261724577294107
 for <openembedded-core@lists.openembedded.org>;
 Mon, 14 Dec 2026 07:22:04 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@linuxfoundation.org header.s=google header.b=avEWX+VN;
 spf=pass (domain: linuxfoundation.org, ip: 209.85.128.44, mailfrom: richard.purdie@linuxfoundation.org)
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bc37c1b6deso18320455e9.3
        for <openembedded-core@lists.openembedded.org>; Mon, 14 Dec 2026 07:22:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1797261723; x=1797866523; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=FFMGvybS/rryWE4NOykuUA1ZmYKQ174h4teDwxsRrGM=;
        b=avEWX+VNiwtqJ0xhE4F5KEl8GG9emPEuw38SQjZe73+RysdHMVp93NE2MxZMUvvdkS
         WZh9prwe1gnKF0npkqbjoEgmAxnCI7fBaMujPNTzzr+vkmOdtnAnM98P5BdfnIUztODn
         JVzvR4AkLB2pV3ks8Cz5cZdQqZlBMKZbv7WTc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797261723; x=1797866523;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=FFMGvybS/rryWE4NOykuUA1ZmYKQ174h4teDwxsRrGM=;
        b=Kr7lVUzLUqMv/chgH0QvY3GhbRJ02B8/6j6vF/KsIf/ATJlVGcWF/OlZChQ6/ERIQV
         NDr7YyKGLrLw8f32l4qY+FzkR0H7nV97N96tBh03tCs9cRBvrDtw/Hubq9/DJbr5uBO4
         DcZF9AQV5lAjJdgknaKdAHNGutOYE8fPCKlMuka1nx7n39k5fsITUkyqgN6mFexXiBUI
         MKODqQuavEU+d7JHO1LTzsDq2InGQwOz4Be8QLATp/SZma85cGZfQrc2NQGyfDLVzyTK
         07nscgo5Qa9oOAisCVK3n477ZDuhFuS2ezQn1qFCsqlRoWgxpmZ8ZdtY8ayN+zhFIIEE
         V3Lw==
X-Gm-Message-State: APuU4Z8BGX2RnPPnDC4WIxL7mzriNq+P4ZZ/fJm3vd16+qi9yrGj2yHP
	cqw7Cdb+ZWMOWrTixYcaGaPeT/CcXavC8zLWLatTgehpM2W93VQmxIQmsB6NjX2O9CRcNITspUk
	cd97st+Y=
X-Gm-Gg: AZFdTZdsHPMH4hEzWT7Y+mUhWfAknYc+My/hT7U7BiTBu4ApEqJSYUVfRpc2dv3nBhg
	o94prJqD0ghJF7jz/yQtdJILCuHbDrsVAsvA1MN4Gs2jp+8cZwQkuvayLLiSnkgMLXAeaOLeBvI
	2jkCOKnuqQYz1QM/oKyPD77IG9Cx0VFN2gceNS8vToKSL2DmEd+aNjj/CC0q87J5LpN5TbzxUEv
	GmYnW53o9c9dYi1yrxoDDP8ttfS1UNlXohNFmI5SHljD5zD2HSJqB+0Wapf7Rp93t+tbLyUQsel
	9kNic+XD5x4QaLc8xmMsOb1mwMM1J73BUHjpziKw12wyNyrRdeAdy3tRO4UhCXxaTNAypGWV7cc
	UA9c7N2YJ/KBFQ3PulRH0/K2TYyK7/LVUQwk4SS2hiW+lWSsEBplC/LvVU+//8xrfD45O6Vp6VH
	hholyFEOQBN4Uvrz161rELQFlNE3pMHdSwkTGbqqpB240DSe5tnPpArRCjOPlLCoQdcZMxk9Bab
	i3znaKhDeVL2L1od86imJ4fR1ufw7Uy4DfmaEnUTMc6UnYcA8yJSl2UC+HtrXVn44yVnu72O0y0
	YHHQcrP801cNAF0zutAlWj41uasR8bpt0o5F4QvmtqE1J8ucRhRF15gV
X-Received: by 2002:a05:600c:34c8:b0:4bc:2bfe:978c with SMTP id 5b1f17b1804b1-4bc34d87addmr124070465e9.26.1797261723086;
        Mon, 14 Dec 2026 07:22:03 -0800 (PST)
Return-Path: <richard.purdie@linuxfoundation.org>
Received: from max.int.rpsys.net ([2001:8b0:aba:5f3c:3156:10ef:b35:2278])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd88439372sm16577845e9.1.2026.12.14.07.22.02
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:22:02 -0800 (PST)
From: Richard Purdie <richard.purdie@linuxfoundation.org>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH 04/26] license: Use getBool() for LICENSE_CREATE_PACKAGE
Date: Mon, 14 Dec 2026 15:21:35 +0000
Message-ID: <20261214152157.592491-4-richard.purdie@linuxfoundation.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261214152157.592491-1-richard.purdie@linuxfoundation.org>
References: <20261214152157.592491-1-richard.purdie@linuxfoundation.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 14 Dec 2026 15:22:12 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252815
Content-Type: text/plain; charset="utf-8"

Convert to use a boolean value instead of oe.types and use
getBool as the access mechanism.

AI-Generated: Uses Claude Opus 5.5
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
---
 meta/classes-global/license.bbclass       | 5 ++---
 meta/classes-recipe/core-image.bbclass    | 2 +-
 meta/classes-recipe/license_image.bbclass | 4 ++--
 3 files changed, 5 insertions(+), 6 deletions(-)

diff --git a/meta/classes-global/license.bbclass b/meta/classes-global/license.bbclass
index 86c9ee58785..22394e9ec7a 100644
--- a/meta/classes-global/license.bbclass
+++ b/meta/classes-global/license.bbclass
@@ -13,8 +13,7 @@ LICENSE_DIRECTORY ??= "${DEPLOY_DIR}/licenses"
 LICSSTATEDIR = "${WORKDIR}/license-destdir/"
 
 # Create extra package with license texts and add it to RRECOMMENDS:${PN}
-LICENSE_CREATE_PACKAGE[type] = "boolean"
-LICENSE_CREATE_PACKAGE ??= "0"
+LICENSE_CREATE_PACKAGE ??= False
 LICENSE_PACKAGE_SUFFIX ??= "-lic"
 LICENSE_FILES_DIRECTORY ??= "${datadir}/licenses/"
 
@@ -40,7 +39,7 @@ python do_populate_lic() {
 
 # it would be better to copy them in do_install:append, but find_license_files is python
 python perform_packagecopy:prepend () {
-    enabled = oe.data.typed_value('LICENSE_CREATE_PACKAGE', d)
+    enabled = d.getBool('LICENSE_CREATE_PACKAGE')
     if d.getVar('CLASSOVERRIDE') == 'class-target' and enabled:
         lic_files_paths = find_license_files(d)
 
diff --git a/meta/classes-recipe/core-image.bbclass b/meta/classes-recipe/core-image.bbclass
index 167fa97fd9c..f42fa2131e0 100644
--- a/meta/classes-recipe/core-image.bbclass
+++ b/meta/classes-recipe/core-image.bbclass
@@ -33,7 +33,7 @@
 # - dbg-pkgs            - debug symbol packages
 # - dev-pkgs            - development packages (headers, etc.)
 # - doc-pkgs            - documentation packages
-# - lic-pkgs            - license packages, requires LICENSE_CREATE_PACKAGE="1" to be set when building packages too
+# - lic-pkgs            - license packages, requires LICENSE_CREATE_PACKAGE = True to be set when building packages too
 # - ptest-pkgs          - ptest packages for all ptest-enabled recipes
 #
 # These features install complementary development packages:
diff --git a/meta/classes-recipe/license_image.bbclass b/meta/classes-recipe/license_image.bbclass
index 7d00b1ae535..0e64901a556 100644
--- a/meta/classes-recipe/license_image.bbclass
+++ b/meta/classes-recipe/license_image.bbclass
@@ -6,11 +6,11 @@
 
 ROOTFS_LICENSE_DIR = "/usr/share/common-licenses"
 
-# This requires LICENSE_CREATE_PACKAGE=1 to work too
+# This requires LICENSE_CREATE_PACKAGE = True to work too
 COMPLEMENTARY_GLOB[lic-pkgs] = "*-lic"
 
 python() {
-    if not oe.data.typed_value('LICENSE_CREATE_PACKAGE', d):
+    if not d.getBool('LICENSE_CREATE_PACKAGE'):
         features = set(oe.data.typed_value('IMAGE_FEATURES', d))
         if 'lic-pkgs' in features:
             bb.error("'lic-pkgs' in IMAGE_FEATURES but LICENSE_CREATE_PACKAGE not enabled to generate -lic packages")
