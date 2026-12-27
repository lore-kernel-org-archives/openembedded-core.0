Received: from sender-pp-o92.zoho.in (sender-pp-o92.zoho.in [103.117.158.92])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.10761.1798366208363122869
 for <openembedded-core@lists.openembedded.org>;
 Sun, 27 Dec 2026 02:10:09 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: signature did not verify: crypto/rsa: verification error" header.i=@zohomail.in header.s=zoho header.b=WH+nyrkq;
 spf=pass (domain: zohomail.in, ip: 103.117.158.92, mailfrom: saini.naveen@zohomail.in)
ARC-Seal: i=1; a=rsa-sha256; t=1798366204; cv=none; 
	d=zohomail.in; s=zohoarc; 
	b=exlBEiuOwfk9775fK9bL1y2a5hhagxHtskAaNa913nlgH/oa0WD4ydk50lzTdDNsXUAxkfRfQw85Vv99l3fJaPPNPaTMCEZxxpOEU5Ivm8fNI5iZGfx1TmZVXKqRSWk6ypoZBizuM6hiKGn2w7mTn1lRLIby+VWuLKC0zVpmSYk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.in; s=zohoarc; 
	t=1798366204; h=Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=VTjxRSdZQqPIiC7mh2dsx3pICZJvIKW/rHFIcIL4alY=; 
	b=EZda74WrZBzSi62i++qgCujZjUg6BvlcZH2ug+dIe7pUR79P3HfL2obrLZXSoin9LPHauEO5z35JOT3rBIthjVCOc6/4d+Qxpj3vk4AUY+K6io64HdSNGrQrhbah+CG86GEvTJSlfxxCyG4+lBBq4qm+ulqXqA2ciRE+dtqtC+Y=
ARC-Authentication-Results: i=1; mx.zohomail.in;
	dkim=pass  header.i=zohomail.in;
	spf=pass  smtp.mailfrom=saini.naveen@zohomail.in;
	dmarc=pass header.from=<saini.naveen@zohomail.in>
DKIM-Signature: a=rsa-sha256; b=WH+nyrkq2WdbAqHO/d5fZJO0tXTocdOpM15/YyQqrjRqOI7P3TTyqTBtTa/jnlGNMwVGtF5Poom4H9YtTi2W6XdkUdegO0flVTuH1cUEhV2VXuUpHQndqjzpCN0g+OymDVH260aFE6hjT9+gldUQxEfT6C8Qqi3c3kQblykW8cI=; c=relaxed/relaxed; s=zoho; d=zohomail.in; v=1; bh=VTjxRSdZQqPIiC7mh2dsx3pICZJvIKW/rHFIcIL4alY=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.in with SMTPS id 1798366202145855.5475781628487;
	Sun, 27 Dec 2026 15:40:02 +0530 (IST)
From: Naveen Saini <saini.naveen@zohomail.in>
To: openembedded-core@lists.openembedded.org
Cc: Naveen Saini <saini.naveen@zohomail.in>
Subject: [PATCH v2 3/9] vulkan-volk: upgrade 1.4.363.0 -> 1.4.370.0
Date: Sun, 27 Dec 2026 15:39:41 +0530
Message-ID: <20261227100954.22351-4-saini.naveen@zohomail.in>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261227100954.22351-1-saini.naveen@zohomail.in>
References: <20261227100954.22351-1-saini.naveen@zohomail.in>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-ZohoMailClient: External
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sun, 27 Dec 2026 10:10:20 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253717
Content-Type: text/plain; charset="utf-8"

Changelog:
14a0f43 Merge pull request #319 from zeux/update/370
44c8252 Update to 1.4.370
653b2bf Merge pull request #318 from zeux/update/369
e9ce46a Update to 1.4.369
051977a Fix include guard closing comment in volk.h (#317)
b8f91c0 Merge pull request #316 from zeux/update/368
4b1d584 Update to 1.4.368
aa76c86 Merge pull request #315 from zeux/update/367
005135d Update to 1.4.367
b7764bc Merge pull request #314 from zeux/update/366
cc1adf0 Update to 1.4.366
0dc3ce0 Merge pull request #313 from zeux/update/365
1e34c17 Update to 1.4.365
7f46f79 Merge pull request #312 from zeux/update/364
b4b67d3 Update to 1.4.364

Signed-off-by: Naveen Saini <saini.naveen@zohomail.in>
---
 .../{vulkan-volk_1.4.363.0.bb => vulkan-volk_1.4.370.0.bb}      | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta/recipes-graphics/vulkan/{vulkan-volk_1.4.363.0.bb => vulkan-volk_1.4.370.0.bb} (95%)

diff --git a/meta/recipes-graphics/vulkan/vulkan-volk_1.4.363.0.bb b/meta/recipes-graphics/vulkan/vulkan-volk_1.4.370.0.bb
similarity index 95%
rename from meta/recipes-graphics/vulkan/vulkan-volk_1.4.363.0.bb
rename to meta/recipes-graphics/vulkan/vulkan-volk_1.4.370.0.bb
index b336428595..78339d5cba 100644
--- a/meta/recipes-graphics/vulkan/vulkan-volk_1.4.363.0.bb
+++ b/meta/recipes-graphics/vulkan/vulkan-volk_1.4.370.0.bb
@@ -10,7 +10,7 @@ LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://LICENSE.md;md5=cfcbdd69e15396e371f639c69acf40bf"
 
 SRC_URI = "git://github.com/zeux/volk.git;branch=master;protocol=https;tag=vulkan-sdk-${PV}"
-SRCREV = "54fc0d7a72887cbfc5b030d26897b2b40ac53fb8"
+SRCREV = "14a0f437cd0991f7615044b0664d2fc297e95363"
 
 REQUIRED_DISTRO_FEATURES = "vulkan"
 
-- 
2.43.0

