Received: from sender-pp-o92.zoho.in (sender-pp-o92.zoho.in [103.117.158.92])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.10819.1798366211453391385
 for <openembedded-core@lists.openembedded.org>;
 Sun, 27 Dec 2026 02:10:12 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: signature did not verify: crypto/rsa: verification error" header.i=@zohomail.in header.s=zoho header.b=aveEclMb;
 spf=pass (domain: zohomail.in, ip: 103.117.158.92, mailfrom: saini.naveen@zohomail.in)
ARC-Seal: i=1; a=rsa-sha256; t=1798366206; cv=none; 
	d=zohomail.in; s=zohoarc; 
	b=b/4QWlIziNcXuaRoQlxKGdflyniQOmkAX4MWsNDMRx4BzYlaX0WWT1gzODJb9bIdsfza6ZA9UEIjMmNsZNn1yUAJ23UYzXYbhU7fNayPQRhEQin4vjnjsYyCnYvlfW5N6oS1vul2FXl2Oq6gKfxfcsmrbPXsMOEwe1uXBUORv70=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.in; s=zohoarc; 
	t=1798366206; h=Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=KddY4pAVTUH/kubCqc9yGIa407cZ05otzFlOKDEQ0kw=; 
	b=MijM64aORI/m6M60aMF4hhY2zcWYNk4+UOaMJxTPh2w3HK9zRB8wPAgoKniLgYymHEftnT93XwaXPnAkqMky2vkPmRCmb+SYXfnvVg5AmTyga71kDv103YhwGF/h+EwsHLfVwPPDOuXMqOjVFeEA1Tgl5p4FLSJLBiX5eIUVz3k=
ARC-Authentication-Results: i=1; mx.zohomail.in;
	dkim=pass  header.i=zohomail.in;
	spf=pass  smtp.mailfrom=saini.naveen@zohomail.in;
	dmarc=pass header.from=<saini.naveen@zohomail.in>
DKIM-Signature: a=rsa-sha256; b=aveEclMb+BVGfRlbjhKJw4i3/2xe8u/vbdsuavjoPqRP9vgJ3DlazCQtsGhLhGtIoZOmZJssI8FGLb/Ct8WZcf+qhWcMaUvt1jiSTC8yt1IZcl1qW4Od5oIe6Gfrt/4b9hIwX8sYaex73ex1Vfivfq9OOulMKYVhWKtFLNpw5jg=; c=relaxed/relaxed; s=zoho; d=zohomail.in; v=1; bh=KddY4pAVTUH/kubCqc9yGIa407cZ05otzFlOKDEQ0kw=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.in with SMTPS id 1798366204710775.798133609685;
	Sun, 27 Dec 2026 15:40:04 +0530 (IST)
From: Naveen Saini <saini.naveen@zohomail.in>
To: openembedded-core@lists.openembedded.org
Cc: Naveen Saini <saini.naveen@zohomail.in>
Subject: [PATCH v2 8/9] vulkan-validation-layers: upgrade 1.4.363.1 -> 1.4.370.0
Date: Sun, 27 Dec 2026 15:39:46 +0530
Message-ID: <20261227100954.22351-9-saini.naveen@zohomail.in>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261227100954.22351-1-saini.naveen@zohomail.in>
References: <20261227100954.22351-1-saini.naveen@zohomail.in>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-ZohoMailClient: External
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sun, 27 Dec 2026 10:10:18 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253721
Content-Type: text/plain; charset="utf-8"

License-Update: Add MIT License Copyright (c) 2026 Spencer Fricke text to LICENSE.txt

Signed-off-by: Naveen Saini <saini.naveen@zohomail.in>
---
 ...s_1.4.363.1.bb => vulkan-validation-layers_1.4.370.0.bb} | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)
 rename meta/recipes-graphics/vulkan/{vulkan-validation-layers_1.4.363.1.bb => vulkan-validation-layers_1.4.370.0.bb} (91%)

diff --git a/meta/recipes-graphics/vulkan/vulkan-validation-layers_1.4.363.1.bb b/meta/recipes-graphics/vulkan/vulkan-validation-layers_1.4.370.0.bb
similarity index 91%
rename from meta/recipes-graphics/vulkan/vulkan-validation-layers_1.4.363.1.bb
rename to meta/recipes-graphics/vulkan/vulkan-validation-layers_1.4.370.0.bb
index 9087e0c4f4..8cc7a9aa0e 100644
--- a/meta/recipes-graphics/vulkan/vulkan-validation-layers_1.4.363.1.bb
+++ b/meta/recipes-graphics/vulkan/vulkan-validation-layers_1.4.370.0.bb
@@ -6,10 +6,10 @@ BUGTRACKER = "https://github.com/KhronosGroup/Vulkan-ValidationLayers"
 SECTION = "libs"
 
 LICENSE = "Apache-2.0 AND BSL-1.0 AND MIT AND BSD-2-Clause AND (Apache-2.0 WITH LLVM-exception)"
-LIC_FILES_CHKSUM = "file://LICENSE.txt;md5=15158583155fe4efc33ea65c1370a177"
+LIC_FILES_CHKSUM = "file://LICENSE.txt;md5=6f1a1c582a3f2aa482b2a7640c4da04d"
 
-SRC_URI = "git://github.com/KhronosGroup/Vulkan-ValidationLayers.git;branch=vulkan-sdk-1.4.363;protocol=https;tag=vulkan-sdk-${PV}"
-SRCREV = "317cff060893783f96d4174f50491e6374eb3714"
+SRC_URI = "git://github.com/KhronosGroup/Vulkan-ValidationLayers.git;branch=vulkan-sdk-1.4.370;protocol=https;tag=vulkan-sdk-${PV}"
+SRCREV = "8f746234a8b4db6e0f1f2c24124b9135d7a4b81f"
 
 REQUIRED_DISTRO_FEATURES = "vulkan"
 
-- 
2.43.0

