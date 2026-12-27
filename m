Received: from sender-pp-o92.zoho.in (sender-pp-o92.zoho.in [103.117.158.92])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.9348.1798355046629775158
 for <openembedded-core@lists.openembedded.org>;
 Sat, 26 Dec 2026 23:04:07 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: signature did not verify: crypto/rsa: verification error" header.i=@zohomail.in header.s=zoho header.b=pTs1IY8F;
 spf=pass (domain: zohomail.in, ip: 103.117.158.92, mailfrom: saini.naveen@zohomail.in)
ARC-Seal: i=1; a=rsa-sha256; t=1798355040; cv=none; 
	d=zohomail.in; s=zohoarc; 
	b=N4RTKc9VFAHKJr9R7fYdroKK4wN0l915RN2yUHXlJHvsM6GR+CGhD91Rg/9g0qWyKNiqm+FiG2gBvkFkgcy0gdzaXRRFvkyuAa6a2r3OdfDYy06RHWA74wK0C0jGsgLcS1deJNLwqhuCxp58bO5JqZs7joN7xUk2q04+19drFJQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.in; s=zohoarc; 
	t=1798355040; h=Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=pmbJy/EgML9EGpNj6Y4AVaxQqkKsmnwZiDFSqYGNVEM=; 
	b=YDIVSEFALYAGLUyyuDKPX4/nlEud5mEYLp9oeXB6VEKkJqRDIzxBHdlt1PfST9W6bhvu1oINel9Wa0qd0L6Ue0hlgUf3dreRu/OFt6JC95EDGeT607DbYA0y6eKUUQMMQ7ntoevwlOThl37QQs0xFj+xORtHGzmK+zYVqjBedak=
ARC-Authentication-Results: i=1; mx.zohomail.in;
	dkim=pass  header.i=zohomail.in;
	spf=pass  smtp.mailfrom=saini.naveen@zohomail.in;
	dmarc=pass header.from=<saini.naveen@zohomail.in>
DKIM-Signature: a=rsa-sha256; b=pTs1IY8FF7HYSxGjKPG5ex79C7cVnwaunaV1jakPbUvLAs9M0Irh5lhjKDpOVHddYhTq5Ssvo23ftPKajXikmCttXMvm7Npq1gBDocDXlQzl9mitC0aI7j/MmvNUZjVWQytDvWZpIRCrrrbPyonPPTpvVX3bZWSrXrfxGPCnnGs=; c=relaxed/relaxed; s=zoho; d=zohomail.in; v=1; bh=pmbJy/EgML9EGpNj6Y4AVaxQqkKsmnwZiDFSqYGNVEM=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.in with SMTPS id 1798355039194950.5408610589425;
	Sun, 27 Dec 2026 12:33:59 +0530 (IST)
From: Naveen Saini <saini.naveen@zohomail.in>
To: openembedded-core@lists.openembedded.org
Cc: Naveen Saini <saini.naveen@zohomail.in>
Subject: [PATCH 2/9] vulkan-loader: upgrade 1.4.363.0 -> 1.4.370.0
Date: Sun, 27 Dec 2026 12:33:42 +0530
Message-ID: <20261227070349.17895-2-saini.naveen@zohomail.in>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261227070349.17895-1-saini.naveen@zohomail.in>
References: <20261227070349.17895-1-saini.naveen@zohomail.in>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-ZohoMailClient: External
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sun, 27 Dec 2026 07:04:14 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253700
Content-Type: text/plain; charset="utf-8"

Signed-off-by: Naveen Saini <saini.naveen@zohomail.in>
---
 .../{vulkan-loader_1.4.363.0.bb => vulkan-loader_1.4.370.0.bb}  | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta/recipes-graphics/vulkan/{vulkan-loader_1.4.363.0.bb => vulkan-loader_1.4.370.0.bb} (97%)

diff --git a/meta/recipes-graphics/vulkan/vulkan-loader_1.4.363.0.bb b/meta/recipes-graphics/vulkan/vulkan-loader_1.4.370.0.bb
similarity index 97%
rename from meta/recipes-graphics/vulkan/vulkan-loader_1.4.363.0.bb
rename to meta/recipes-graphics/vulkan/vulkan-loader_1.4.370.0.bb
index 7d976a256b..6a0e561f9a 100644
--- a/meta/recipes-graphics/vulkan/vulkan-loader_1.4.363.0.bb
+++ b/meta/recipes-graphics/vulkan/vulkan-loader_1.4.370.0.bb
@@ -10,7 +10,7 @@ SECTION = "libs"
 LICENSE = "Apache-2.0"
 LIC_FILES_CHKSUM = "file://LICENSE.txt;md5=7dbefed23242760aa3475ee42801c5ac"
 SRC_URI = "git://github.com/KhronosGroup/Vulkan-Loader.git;nobranch=1;protocol=https;tag=vulkan-sdk-${PV}"
-SRCREV = "fa218055ff4948b159f31d43f800c808a13d51df"
+SRCREV = "664d675319b3b59671709f9af46563ac65a51e6b"
 
 REQUIRED_DISTRO_FEATURES = "vulkan"
 
-- 
2.43.0

