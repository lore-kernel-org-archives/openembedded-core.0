Received: from sender-pp-o92.zoho.in (sender-pp-o92.zoho.in [103.117.158.92])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.9351.1798355047580059459
 for <openembedded-core@lists.openembedded.org>;
 Sat, 26 Dec 2026 23:04:08 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: signature did not verify: crypto/rsa: verification error" header.i=@zohomail.in header.s=zoho header.b=cqtfr4+V;
 spf=pass (domain: zohomail.in, ip: 103.117.158.92, mailfrom: saini.naveen@zohomail.in)
ARC-Seal: i=1; a=rsa-sha256; t=1798355044; cv=none; 
	d=zohomail.in; s=zohoarc; 
	b=SVPQjrXuoG7iI42t1qt3m6+mIS37S+8RzTctInekOxl2S+FtTY5I7Pwusk+z14ND+60zcsdpQHV+C/OUkfyBhH9KGQJQ2x/YUlhnvw/4gue8kfFwEEIfOu8U4dnrUb4H1gQ734fu3W5mxRqK0MtIVvIZF7l6HfM07C2/LJoibVU=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.in; s=zohoarc; 
	t=1798355044; h=Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=KddY4pAVTUH/kubCqc9yGIa407cZ05otzFlOKDEQ0kw=; 
	b=Yza192v0pk7bKjYlJXV6U4/XaXZOslvamLO6pliCqOjEIne7UrWF0GZAwagB+dpVgM43hCEp653LWhMXf2ZNHrxooI6Vb3kdH2Kj0mx1BvtscP+8Xb/U47jB+SVK9XEsMoSySI+ifzk0utbZ8nlOsSwZJAsqYApo7nwp2fpoP1o=
ARC-Authentication-Results: i=1; mx.zohomail.in;
	dkim=pass  header.i=zohomail.in;
	spf=pass  smtp.mailfrom=saini.naveen@zohomail.in;
	dmarc=pass header.from=<saini.naveen@zohomail.in>
DKIM-Signature: a=rsa-sha256; b=cqtfr4+V578XTrG8YoGlSeuhkqCuaW4vj5KnsX9MGYP/LmYqf1jAcGVk0jd9rfLcDIw1tFca09rbONr2KFio4ItQOMOQn1FD6WjOkGBi2FG6TRSe6eScs4Gm0+E8Tu9m9fpYmzVGkA+YbUY9G81RVQQcITmil6Gh096oE+FrxIo=; c=relaxed/relaxed; s=zoho; d=zohomail.in; v=1; bh=KddY4pAVTUH/kubCqc9yGIa407cZ05otzFlOKDEQ0kw=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.in with SMTPS id 1798355041964390.7930396046653;
	Sun, 27 Dec 2026 12:34:01 +0530 (IST)
From: Naveen Saini <saini.naveen@zohomail.in>
To: openembedded-core@lists.openembedded.org
Cc: Naveen Saini <saini.naveen@zohomail.in>
Subject: [PATCH 8/9] vulkan-validation-layers: upgrade 1.4.363.1 -> 1.4.370.0
Date: Sun, 27 Dec 2026 12:33:48 +0530
Message-ID: <20261227070349.17895-8-saini.naveen@zohomail.in>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261227070349.17895-1-saini.naveen@zohomail.in>
References: <20261227070349.17895-1-saini.naveen@zohomail.in>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-ZohoMailClient: External
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sun, 27 Dec 2026 07:04:14 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253703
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

