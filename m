Received: from sender-pp-o92.zoho.in (sender-pp-o92.zoho.in [103.117.158.92])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.9391.1798355047715632307
 for <openembedded-core@lists.openembedded.org>;
 Sat, 26 Dec 2026 23:04:08 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: signature did not verify: crypto/rsa: verification error" header.i=@zohomail.in header.s=zoho header.b=QOxCqJu/;
 spf=pass (domain: zohomail.in, ip: 103.117.158.92, mailfrom: saini.naveen@zohomail.in)
ARC-Seal: i=1; a=rsa-sha256; t=1798355042; cv=none; 
	d=zohomail.in; s=zohoarc; 
	b=cUq8mKovA/ITUGd1jMWMX4isAyWtiGLpumpNozQYjtXTGCOzGGx+kW3Gvjq9V/fkjfkVLWcM6tPOBMmZZhRg4GnmBxZ7PM78XoJNiT7YZEO/IeYwIIXHhOI2Z92d2OwF3ypygSxoB3a6iFCrBDbj8rjctx7vuPnb5D0jIqepQl4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.in; s=zohoarc; 
	t=1798355042; h=Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=H2aJjQ3yO+BrCFdwnDvz7WS+J6Jhmv7g4XT5pcFrhJU=; 
	b=Kmdyi0DzVQ9nY1W3TO2GANg+mHm1b3tgG5bpGzSpZ5P36bNiVpFSR2ZhAbS081ERJr7z6ZQvZgHyO8RF/sJoCET0kRB6wktFNHtJJmXiXAjTtZy+oPradAvXyEmh5nAoF3DV7syYOYZoOyeBiNRQuAsN40R/p3LbHMvJVxBbDYY=
ARC-Authentication-Results: i=1; mx.zohomail.in;
	dkim=pass  header.i=zohomail.in;
	spf=pass  smtp.mailfrom=saini.naveen@zohomail.in;
	dmarc=pass header.from=<saini.naveen@zohomail.in>
DKIM-Signature: a=rsa-sha256; b=QOxCqJu/SJGQU87GVWs8nZPsaSzKfkwuR8hEXns+kwYen8En7c8vZ/NKqaFOadDPLiUGCma1NZdNYmHruIotDZAM7M7JNniVTRcVbCqbqGeQioSJ3uNlvZ2F6J67XJtGbeK2FUOY0WPc2BApU39QQY9TZAoS78pFCm6EyaClorI=; c=relaxed/relaxed; s=zoho; d=zohomail.in; v=1; bh=H2aJjQ3yO+BrCFdwnDvz7WS+J6Jhmv7g4XT5pcFrhJU=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.in with SMTPS id 1798355040124122.67244649782356;
	Sun, 27 Dec 2026 12:34:00 +0530 (IST)
From: Naveen Saini <saini.naveen@zohomail.in>
To: openembedded-core@lists.openembedded.org
Cc: Naveen Saini <saini.naveen@zohomail.in>
Subject: [PATCH 4/9] vulkan-tools: upgrade 1.4.363.0 -> 1.4.370.0
Date: Sun, 27 Dec 2026 12:33:44 +0530
Message-ID: <20261227070349.17895-4-saini.naveen@zohomail.in>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261227070349.17895-1-saini.naveen@zohomail.in>
References: <20261227070349.17895-1-saini.naveen@zohomail.in>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-ZohoMailClient: External
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sun, 27 Dec 2026 07:04:14 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253704
Content-Type: text/plain; charset="utf-8"

Signed-off-by: Naveen Saini <saini.naveen@zohomail.in>
---
 .../{vulkan-tools_1.4.363.0.bb => vulkan-tools_1.4.370.0.bb}    | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta/recipes-graphics/vulkan/{vulkan-tools_1.4.363.0.bb => vulkan-tools_1.4.370.0.bb} (96%)

diff --git a/meta/recipes-graphics/vulkan/vulkan-tools_1.4.363.0.bb b/meta/recipes-graphics/vulkan/vulkan-tools_1.4.370.0.bb
similarity index 96%
rename from meta/recipes-graphics/vulkan/vulkan-tools_1.4.363.0.bb
rename to meta/recipes-graphics/vulkan/vulkan-tools_1.4.370.0.bb
index b987c1af7f..b1043fadbd 100644
--- a/meta/recipes-graphics/vulkan/vulkan-tools_1.4.363.0.bb
+++ b/meta/recipes-graphics/vulkan/vulkan-tools_1.4.370.0.bb
@@ -7,7 +7,7 @@ SECTION = "libs"
 LICENSE = "Apache-2.0"
 LIC_FILES_CHKSUM = "file://LICENSE.txt;md5=3b83ef96387f14655fc854ddc3c6bd57"
 SRC_URI = "git://github.com/KhronosGroup/Vulkan-Tools.git;branch=main;protocol=https;tag=vulkan-sdk-${PV}"
-SRCREV = "6fe2055cf2fa921d52a4c6a31528cfc279a6977f"
+SRCREV = "3013c784b9227d953e405510c176fe6145c01da4"
 
 inherit cmake features_check pkgconfig
 ANY_OF_DISTRO_FEATURES = "x11 wayland"
-- 
2.43.0

