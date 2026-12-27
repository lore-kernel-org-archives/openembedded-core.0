Received: from sender-pp-o92.zoho.in (sender-pp-o92.zoho.in [103.117.158.92])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.10759.1798366207933543858
 for <openembedded-core@lists.openembedded.org>;
 Sun, 27 Dec 2026 02:10:08 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: signature did not verify: crypto/rsa: verification error" header.i=@zohomail.in header.s=zoho header.b=iNmz1cj2;
 spf=pass (domain: zohomail.in, ip: 103.117.158.92, mailfrom: saini.naveen@zohomail.in)
ARC-Seal: i=1; a=rsa-sha256; t=1798366204; cv=none; 
	d=zohomail.in; s=zohoarc; 
	b=aquJACxttCs1Udk+GQCWtg6l7mrLpYB2pHSv3hKmFqddYbo9pOjEdU1/YcKdk/xK64IV3wdHpe5j6KDaLV17brrNVeoPDpaIcm91RrJcFGIjP8pmRPBzPhjnlo967qs4cQV06huSLQGicMOum6U7uFtpYVP1dakNSOtuKb+V5UY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.in; s=zohoarc; 
	t=1798366204; h=Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=exUGWOPZwPnPyULhMV7e+W19/SUurNOJkxi7vJPiBFU=; 
	b=Z/V5WfGioxo7Opl1hn56ZQeVjvHr+dkySFHzgxrIQ1/n3ecCd+Nmh8YNzIdQv351QDlxh2MxJnMRGF8CsgvWKqZrYOWBfuouHCj9XcWBR9l6RbCPYTVnH1ryFMiyOP8KLzZk0l9cGrs2i+0SX+tGc46Fhz4I7TQukJmxIWq6IdM=
ARC-Authentication-Results: i=1; mx.zohomail.in;
	dkim=pass  header.i=zohomail.in;
	spf=pass  smtp.mailfrom=saini.naveen@zohomail.in;
	dmarc=pass header.from=<saini.naveen@zohomail.in>
DKIM-Signature: a=rsa-sha256; b=iNmz1cj2xjPGIlv5i/c7JjdYfIsAovVHB441AA/x7DUanE3R7gK+uXngCR0+k/LWISSxqrpKTjzpQnZOJr+rqOdB3PnHk2RVP3Yqzns0FvfwyY2xKsElj54tq5yq5TxygNaR3gK6hP9AXxj4WOYtZRMVjTS79qJXVS4MpbxVW5Q=; c=relaxed/relaxed; s=zoho; d=zohomail.in; v=1; bh=exUGWOPZwPnPyULhMV7e+W19/SUurNOJkxi7vJPiBFU=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.in with SMTPS id 1798366203690646.7962693136492;
	Sun, 27 Dec 2026 15:40:03 +0530 (IST)
From: Naveen Saini <saini.naveen@zohomail.in>
To: openembedded-core@lists.openembedded.org
Cc: Naveen Saini <saini.naveen@zohomail.in>
Subject: [PATCH v2 6/9] spirv-headers: upgrade 1.4.363.0 -> 1.4.370.0
Date: Sun, 27 Dec 2026 15:39:44 +0530
Message-ID: <20261227100954.22351-7-saini.naveen@zohomail.in>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261227100954.22351-1-saini.naveen@zohomail.in>
References: <20261227100954.22351-1-saini.naveen@zohomail.in>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-ZohoMailClient: External
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sun, 27 Dec 2026 10:10:21 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253713
Content-Type: text/plain; charset="utf-8"

Changelog:
fb13794 Add SPV_AMDX_multi_level_acceleration_structure (#650)
5018410 header updates for SPV_INTEL_fp_conversions (#646)
c5f3f33 Rename DeviceBarrierValidINTEL to DeviceBarrierExecutionValidINTEL (#649)
5c6004e Add headers for SPV_EXT_bfloat16_arithmetic extension (#604)
6d2fa15 Add headers for SPV_INTEL_16bit_atomics extension (#603)
6efe5ae Remove alternative enabling capability from SER motion and current time instructions (#643)
71747dd Add NSDI 102 new operand (#644)
fef168c Use alias names for HPP11 string helpers (#640)
3daed83 Support SPV_INTEL_pause extension (#639)
ae682d7 Reserve 3 image operand bits for an upcoming Khronos extension (#638)
fbf8683 Start 1.202610.0 development (#630)
86f980c clean up SPV_INTEL_memory_access_aliasing (#637)
cb42dec support for SPV_INTEL_subgroup_bitcast_shuffle (#634)
f1fa517 fix TaskPayloadWorkgroupEXT storage class version (#636)
2b7475f update headers for SPV_INTEL_device_barrier (#628)
2f88364 fix enabling capability for generic pointer instructions (#633)
04fd3ca (tag: v1.202609.0) Tags use a combined SemVer CalVer scheme (#629)

Signed-off-by: Naveen Saini <saini.naveen@zohomail.in>
---
 .../{spirv-headers_1.4.363.0.bb => spirv-headers_1.4.370.0.bb}  | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta/recipes-graphics/spir/{spirv-headers_1.4.363.0.bb => spirv-headers_1.4.370.0.bb} (93%)

diff --git a/meta/recipes-graphics/spir/spirv-headers_1.4.363.0.bb b/meta/recipes-graphics/spir/spirv-headers_1.4.370.0.bb
similarity index 93%
rename from meta/recipes-graphics/spir/spirv-headers_1.4.363.0.bb
rename to meta/recipes-graphics/spir/spirv-headers_1.4.370.0.bb
index 4ad077c688..18fb59b848 100644
--- a/meta/recipes-graphics/spir/spirv-headers_1.4.363.0.bb
+++ b/meta/recipes-graphics/spir/spirv-headers_1.4.370.0.bb
@@ -4,7 +4,7 @@ HOMEPAGE = "https://www.khronos.org/registry/spir-v"
 LICENSE = "CC-BY-4.0 AND MIT"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=a0dcaa512cc2dee95fe0fd791ee83a18"
 
-SRCREV = "496543121ce6419f23d6fa5d7194ba66c36212d2"
+SRCREV = "fb1379425b16e58dcbdda7be0f8604a7f5cdce78"
 SRC_URI = "git://github.com/KhronosGroup/SPIRV-Headers;protocol=https;branch=main;tag=vulkan-sdk-${PV}"
 PE = "1"
 # These recipes need to be updated in lockstep with each other:
-- 
2.43.0

