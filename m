Received: from sender-pp-o92.zoho.in (sender-pp-o92.zoho.in [103.117.158.92])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.10817.1798366209684734069
 for <openembedded-core@lists.openembedded.org>;
 Sun, 27 Dec 2026 02:10:10 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: signature did not verify: crypto/rsa: verification error" header.i=@zohomail.in header.s=zoho header.b=JNiqO1Cu;
 spf=pass (domain: zohomail.in, ip: 103.117.158.92, mailfrom: saini.naveen@zohomail.in)
ARC-Seal: i=1; a=rsa-sha256; t=1798366206; cv=none; 
	d=zohomail.in; s=zohoarc; 
	b=RSDmg2JDFgo0TB37jGaYOwqiybOsmwWacqLr93uZ8QyRZzU8JZ9U+NFlCTuwv237awPCaP8PFyM7C5Kx1yslqbLhJ9ZcE9YsAmF+gDY0/XewEjQKJ08LT+KraxyYEW917RPriQ54m2oxMVM6xyin46BiWuNtgEujPRt7uAtHC4o=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.in; s=zohoarc; 
	t=1798366206; h=Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=MKp/bg21UpmudjLHeu7Toshu5XJhKyTUmX6rAtkQH2U=; 
	b=efhOfyYttRA8VBBrurZrXHuy+QNa2mKcafCtHt6nAmGncOLf/KAV+lrCMhY8f2VTDo1QvndSc/TYQvsrWB7lI8QmGiuUggg7BN6JiGHTzkqQ3STpTyc3HzYQOkqEKMPUzXsjrHmj6iLXMmAfpcJ2HNUsfcaSxCHiITJ+e6BPkK0=
ARC-Authentication-Results: i=1; mx.zohomail.in;
	dkim=pass  header.i=zohomail.in;
	spf=pass  smtp.mailfrom=saini.naveen@zohomail.in;
	dmarc=pass header.from=<saini.naveen@zohomail.in>
DKIM-Signature: a=rsa-sha256; b=JNiqO1Cuqx1Lsn2dmnbieiPjnq5C8MEot83Fav8mZyU/z/tY+QXaabdaJHpFQmQ9naAsP4lQ6wcTC9sIZd/sofET/3R4jv/DRgV0o08IjAV4mT2pQky7Dh5D7Sk9lI5mM13Kw5zhld9oHoksGfRwsfVQgXzRfIPDlnkmozRW0D8=; c=relaxed/relaxed; s=zoho; d=zohomail.in; v=1; bh=MKp/bg21UpmudjLHeu7Toshu5XJhKyTUmX6rAtkQH2U=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.in with SMTPS id 1798366204200605.5787581855238;
	Sun, 27 Dec 2026 15:40:04 +0530 (IST)
From: Naveen Saini <saini.naveen@zohomail.in>
To: openembedded-core@lists.openembedded.org
Cc: Naveen Saini <saini.naveen@zohomail.in>
Subject: [PATCH v2 7/9] spirv-tools: upgrade 1.4.363.0 -> 1.4.370.0
Date: Sun, 27 Dec 2026 15:39:45 +0530
Message-ID: <20261227100954.22351-8-saini.naveen@zohomail.in>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261227100954.22351-1-saini.naveen@zohomail.in>
References: <20261227100954.22351-1-saini.naveen@zohomail.in>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-ZohoMailClient: External
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sun, 27 Dec 2026 10:10:19 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253719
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

