Received: from sender-pp-o92.zoho.in (sender-pp-o92.zoho.in [103.117.158.92])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.9390.1798355046278546626
 for <openembedded-core@lists.openembedded.org>;
 Sat, 26 Dec 2026 23:04:06 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: signature did not verify: crypto/rsa: verification error" header.i=@zohomail.in header.s=zoho header.b=Fq/+oOvY;
 spf=pass (domain: zohomail.in, ip: 103.117.158.92, mailfrom: saini.naveen@zohomail.in)
ARC-Seal: i=1; a=rsa-sha256; t=1798355041; cv=none; 
	d=zohomail.in; s=zohoarc; 
	b=TDq8CcSI2H9vIX8CTEgcfNy5eqzc4CyuSSwlJiT3wmVkF8Zj3M8a2fAs2YR0U/C1L4qs7gwtDMhXx/1FWeen4qgdwMGRP1/IZlHhIMfYVYagnaqfvvObP7fqUJr4yGS/kgVySTayETzOhIUwc+AbkMZW8zmL2eEukm6ATKvRHCM=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.in; s=zohoarc; 
	t=1798355041; h=Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=uaCIVHXtz3UG5SwmsNpBKrq8X8FVS9hjiLWVSdLQCms=; 
	b=IVn26+oTNwjp90ax3fFBApSKASi7Lb0qm2AgnoYVJsYs++pkX25x0iqCoGOq8RN9UpIlmu8qcel6HPh8ylsQ8VYx5qV3gXs4oCvhEZP7/HY1YeZXi/RW6YWxxOFA0SSMNoBd29NmLBDqdAmVuwhhdiLqNSFUMq3foXESHC2aW1U=
ARC-Authentication-Results: i=1; mx.zohomail.in;
	dkim=pass  header.i=zohomail.in;
	spf=pass  smtp.mailfrom=saini.naveen@zohomail.in;
	dmarc=pass header.from=<saini.naveen@zohomail.in>
DKIM-Signature: a=rsa-sha256; b=Fq/+oOvYne0D6yhaVyT86sXvI7U+NBw56lh7MBOEypvqEw5DYqbn5FRyg2R+VJ9NFOkS+Md5SL9H2ZeZHKc142Vb2dO+pWOylVKVmYaNJFi5tjLDLdDEm6nnHoFioy/qgxpbHgLRO3OFAdMQWGDLUKWC+/mrG7SFiPbSn3hQqq0=; c=relaxed/relaxed; s=zoho; d=zohomail.in; v=1; bh=uaCIVHXtz3UG5SwmsNpBKrq8X8FVS9hjiLWVSdLQCms=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.in with SMTPS id 1798355039654713.7958571648799;
	Sun, 27 Dec 2026 12:33:59 +0530 (IST)
From: Naveen Saini <saini.naveen@zohomail.in>
To: openembedded-core@lists.openembedded.org
Cc: Naveen Saini <saini.naveen@zohomail.in>
Subject: [PATCH 3/9] vulkan-volk: upgrade 1.4.363.0 -> 1.4.370.0
Date: Sun, 27 Dec 2026 12:33:43 +0530
Message-ID: <20261227070349.17895-3-saini.naveen@zohomail.in>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261227070349.17895-1-saini.naveen@zohomail.in>
References: <20261227070349.17895-1-saini.naveen@zohomail.in>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-ZohoMailClient: External
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sun, 27 Dec 2026 07:04:15 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253699
Content-Type: text/plain; charset="utf-8"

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

