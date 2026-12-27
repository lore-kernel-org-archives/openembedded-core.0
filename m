Received: from sender-pp-o92.zoho.in (sender-pp-o92.zoho.in [103.117.158.92])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.9353.1798355048154187587
 for <openembedded-core@lists.openembedded.org>;
 Sat, 26 Dec 2026 23:04:08 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: signature did not verify: crypto/rsa: verification error" header.i=@zohomail.in header.s=zoho header.b=PvvK7ctI;
 spf=pass (domain: zohomail.in, ip: 103.117.158.92, mailfrom: saini.naveen@zohomail.in)
ARC-Seal: i=1; a=rsa-sha256; t=1798355043; cv=none; 
	d=zohomail.in; s=zohoarc; 
	b=K0Y7/6iENyM3poJAjC2beZWcsTNdcESzv6ZSHDnFRVdd1twLprpa17CI+NJ6imRApotdKlfPs6GU71ML2GGIVOya/i8eJpJy8nqONIctQnefD7uHMF7BRKWeGY4jfkpRzdpMS230Hk2i8T+B7ZpA3wmt4pb9yoJyLbGDZqCGP20=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.in; s=zohoarc; 
	t=1798355043; h=Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=MKp/bg21UpmudjLHeu7Toshu5XJhKyTUmX6rAtkQH2U=; 
	b=SKFmIaq5X2dMkSBVl4ugcrkxQx0RATqcgz5xZiO73yLQlW8k0ulMDbqsT/WBAQpqpBR6Uo8jkxMRlZsXMVhlUtYakyjIOyVFOrOgV981i1DQXGML/9Y8IgyGhWERCEeLdL72wnrLUKq2jnzjjung/Z3wBdmgjqI8UgSMrlCDvLY=
ARC-Authentication-Results: i=1; mx.zohomail.in;
	dkim=pass  header.i=zohomail.in;
	spf=pass  smtp.mailfrom=saini.naveen@zohomail.in;
	dmarc=pass header.from=<saini.naveen@zohomail.in>
DKIM-Signature: a=rsa-sha256; b=PvvK7ctIRhKi9vbGHxPUjEsHy4v8OpJuysz0Mcg4Z5m42Q0ec55a3Ha78QBXMR5/yulqkfqtpW2iBPNLYRXivE1ptUcv7JNZU6pf6WUZnCO8cmePG/1fTc4IyA1a0OWF8vPC0rXYrD2rsDUc4gp/9W3QUPlRBTSTGraVJAfOHB8=; c=relaxed/relaxed; s=zoho; d=zohomail.in; v=1; bh=MKp/bg21UpmudjLHeu7Toshu5XJhKyTUmX6rAtkQH2U=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.in with SMTPS id 1798355041514473.3114647799665;
	Sun, 27 Dec 2026 12:34:01 +0530 (IST)
From: Naveen Saini <saini.naveen@zohomail.in>
To: openembedded-core@lists.openembedded.org
Cc: Naveen Saini <saini.naveen@zohomail.in>
Subject: [PATCH 7/9] spirv-tools: upgrade 1.4.363.0 -> 1.4.370.0
Date: Sun, 27 Dec 2026 12:33:47 +0530
Message-ID: <20261227070349.17895-7-saini.naveen@zohomail.in>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261227070349.17895-1-saini.naveen@zohomail.in>
References: <20261227070349.17895-1-saini.naveen@zohomail.in>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-ZohoMailClient: External
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sun, 27 Dec 2026 07:04:13 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253705
Content-Type: text/plain; charset="utf-8"

License-Update: Add BSD-3-Clause to LICENSE file [1].

fixed path from Target.cmake to Targets.cmake due recent modification [2].

[1] https://github.com/KhronosGroup/SPIRV-Tools/commit/cb1df99aa1ca64845f156181bcd1d98730414f15
[2] https://github.com/KhronosGroup/SPIRV-Tools/commit/d342cfd9c7e7755bdd1fa10e8c3fafb9068b002f

Signed-off-by: Naveen Saini <saini.naveen@zohomail.in>
---
 ...{spirv-tools_1.4.363.0.bb => spirv-tools_1.4.370.0.bb} | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)
 rename meta/recipes-graphics/spir/{spirv-tools_1.4.363.0.bb => spirv-tools_1.4.370.0.bb} (87%)

diff --git a/meta/recipes-graphics/spir/spirv-tools_1.4.363.0.bb b/meta/recipes-graphics/spir/spirv-tools_1.4.370.0.bb
similarity index 87%
rename from meta/recipes-graphics/spir/spirv-tools_1.4.363.0.bb
rename to meta/recipes-graphics/spir/spirv-tools_1.4.370.0.bb
index 621b1cbc7f..ec9a4ed059 100644
--- a/meta/recipes-graphics/spir/spirv-tools_1.4.363.0.bb
+++ b/meta/recipes-graphics/spir/spirv-tools_1.4.370.0.bb
@@ -4,10 +4,10 @@ DESCRIPTION = "The project includes an assembler, binary module parser, \
 disassembler, validator, and optimizer for SPIR-V."
 HOMEPAGE = "https://github.com/KhronosGroup/SPIRV-Tools"
 SECTION = "graphics"
-LICENSE  = "Apache-2.0"
-LIC_FILES_CHKSUM = "file://LICENSE;md5=3b83ef96387f14655fc854ddc3c6bd57"
+LICENSE  = "Apache-2.0 AND BSD-3-Clause"
+LIC_FILES_CHKSUM = "file://LICENSE;md5=f13a56d7a3f3a23b7c32613bfa8487ad"
 
-SRCREV = "ef96ed763b43b59b33b31b362f09a02b729fa1c9"
+SRCREV = "340b4c41f92610d914abbf3754ba2354856a580f"
 SRC_URI = "git://github.com/KhronosGroup/SPIRV-Tools.git;branch=main;protocol=https;tag=vulkan-sdk-${PV} \
     file://0001-CMakeLists-Do-not-use-fno-exceptions.patch \
     "
@@ -39,7 +39,7 @@ do_compile:prepend() {
 do_install:append:class-target() {
     # Properly set _IMPORT_PREFIX in INTERFACE_LINK_LIBRARIES so that dependent
     # tools can find the right library
-    sed -i ${D}${libdir}/cmake/SPIRV-Tools/SPIRV-ToolsTarget.cmake \
+    sed -i ${D}${libdir}/cmake/SPIRV-Tools/SPIRV-ToolsTargets.cmake \
         -e 's:INTERFACE_LINK_LIBRARIES.*$:INTERFACE_LINK_LIBRARIES "\$\{_IMPORT_PREFIX\}/${baselib}":'
 }
 
-- 
2.43.0

