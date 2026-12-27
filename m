Received: from sender-pp-o92.zoho.in (sender-pp-o92.zoho.in [103.117.158.92])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.10762.1798366208394826299
 for <openembedded-core@lists.openembedded.org>;
 Sun, 27 Dec 2026 02:10:09 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: signature did not verify: crypto/rsa: verification error" header.i=@zohomail.in header.s=zoho header.b=QmhVWMc1;
 spf=pass (domain: zohomail.in, ip: 103.117.158.92, mailfrom: saini.naveen@zohomail.in)
ARC-Seal: i=1; a=rsa-sha256; t=1798366203; cv=none; 
	d=zohomail.in; s=zohoarc; 
	b=WN73qprUcFAMNLFDJW5H+JCnEjMpaHBkJ+VD5YWoCoRoZZ6fhM4yeXMPOK04FEtv6uaNi2ZmVfebputGMMUN6I6ndgFNrYMtG3c8ylE8LEAayJcjbjxmJNWrUesodfH/gL7HKrtpU42JJ6QT+Z1I76Nmtr8HcbfoSI8pcskMIe4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.in; s=zohoarc; 
	t=1798366203; h=Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=7pcweFkdVQSJMMm6hkFqLy9XwUcOjEYvq/HXJqlHalc=; 
	b=esQ0u/r+XazWiNF1d+3MPrOvmpNOxKyPQrnR6cPFp0wDzVUE0UT1F+Jh5bUDF/6SyRMtj4/sevdVxu9yqzIA8nZT5FjJefey4jgvirORc6bVLC9rFoWocRgAli8xQYb2UxV4MMgTquj68UvKD9mAdqlHbqMHnk3x7juTR1Hj+VU=
ARC-Authentication-Results: i=1; mx.zohomail.in;
	dkim=pass  header.i=zohomail.in;
	spf=pass  smtp.mailfrom=saini.naveen@zohomail.in;
	dmarc=pass header.from=<saini.naveen@zohomail.in>
DKIM-Signature: a=rsa-sha256; b=QmhVWMc1X+n423YU8jFlmnlEWX/LktGEw7CjVureHzkoSIrSdkGC5rFQtFgJQc5fAIGmYoOdujc0VwSm+aVDNnQ8i1fDH3V3T9BxEVHfwdWJIprMnpCdGwJSjGkAfEKaJJpOEOO+a/Z9i/qvwSvj/hJOFs4lWcnrVicZwh6qOtk=; c=relaxed/relaxed; s=zoho; d=zohomail.in; v=1; bh=7pcweFkdVQSJMMm6hkFqLy9XwUcOjEYvq/HXJqlHalc=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.in with SMTPS id 1798366201225530.074336773566;
	Sun, 27 Dec 2026 15:40:01 +0530 (IST)
From: Naveen Saini <saini.naveen@zohomail.in>
To: openembedded-core@lists.openembedded.org
Cc: Naveen Saini <saini.naveen@zohomail.in>
Subject: [PATCH v2 1/9] vulkan-headers: upgrade 1.4.363.0 -> 1.4.370.0
Date: Sun, 27 Dec 2026 15:39:39 +0530
Message-ID: <20261227100954.22351-2-saini.naveen@zohomail.in>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261227100954.22351-1-saini.naveen@zohomail.in>
References: <20261227100954.22351-1-saini.naveen@zohomail.in>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-ZohoMailClient: External
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sun, 27 Dec 2026 10:10:20 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253718
Content-Type: text/plain; charset="utf-8"

Changelog:

- Update for Vulkan-Docs 1.4.370
- Update for Vulkan-Docs 1.4.369
- Fix typos in comments
- Update for Vulkan-Docs 1.4.368
- Update for Vulkan-Docs 1.4.367
- Add VK_ICD_WSI_PLATFORM_UBM and the VkIcdSurfaceUbm ICD surface
structure so the loader and ICDs can exchange VK_SEC_ubm_surface surfaces.
- Update for Vulkan-Docs 1.4.366
- Use setup-msvc-dev to set up the MSVC developer environment in CI
- Update for Vulkan-Docs 1.4.365
- vulkan_ubm.h to build.gn
- Update for Vulkan-Docs 1.4.364

Signed-off-by: Naveen Saini <saini.naveen@zohomail.in>
---
 ...{vulkan-headers_1.4.363.0.bb => vulkan-headers_1.4.370.0.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta/recipes-graphics/vulkan/{vulkan-headers_1.4.363.0.bb => vulkan-headers_1.4.370.0.bb} (95%)

diff --git a/meta/recipes-graphics/vulkan/vulkan-headers_1.4.363.0.bb b/meta/recipes-graphics/vulkan/vulkan-headers_1.4.370.0.bb
similarity index 95%
rename from meta/recipes-graphics/vulkan/vulkan-headers_1.4.363.0.bb
rename to meta/recipes-graphics/vulkan/vulkan-headers_1.4.370.0.bb
index b187d75d5f..083d13b232 100644
--- a/meta/recipes-graphics/vulkan/vulkan-headers_1.4.363.0.bb
+++ b/meta/recipes-graphics/vulkan/vulkan-headers_1.4.370.0.bb
@@ -11,7 +11,7 @@ LICENSE = "Apache-2.0 AND MIT AND (Apache-2.0 OR MIT)"
 LIC_FILES_CHKSUM = "file://LICENSE.md;md5=adc9da32fdd898219b3db5529f2185c0"
 SRC_URI = "git://github.com/KhronosGroup/Vulkan-Headers.git;branch=main;protocol=https;tag=vulkan-sdk-${PV}"
 
-SRCREV = "6802bb4733b63ed5efd3adb308a6c885ef180ea1"
+SRCREV = "ca4ece43971296ea761ab4d80425b2bdc142db71"
 
 inherit cmake
 
-- 
2.43.0

