Received: from sender-pp-o92.zoho.in (sender-pp-o92.zoho.in [103.117.158.92])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.9349.1798355047033389541
 for <openembedded-core@lists.openembedded.org>;
 Sat, 26 Dec 2026 23:04:07 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: signature did not verify: crypto/rsa: verification error" header.i=@zohomail.in header.s=zoho header.b=jeaT+NfD;
 spf=pass (domain: zohomail.in, ip: 103.117.158.92, mailfrom: saini.naveen@zohomail.in)
ARC-Seal: i=1; a=rsa-sha256; t=1798355042; cv=none; 
	d=zohomail.in; s=zohoarc; 
	b=SuB4wzTY8khCbFLYAAUxQAkPMNHnXVw7EGsRFWqai0/bC7pXCiW3Sel9ZxIuyIirEToReTELl7zLo7rOhsctSsAksTSBo+APOcnxbQZnTrePbG3AfVaYxxlSzWU6LNqvs1XtK6t0zkMHfxCKM/H07fr2La/jV+AFwIvdlrN2nac=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.in; s=zohoarc; 
	t=1798355042; h=Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=LHkid8urW+BjEvj1I68uVE+BNeX6T4P7GG6aWrHI+fE=; 
	b=bncYMLnsEdjxa40Gbuw4d4Btol4fSjDkX6NaKwy1UVtIRBAMCbc2HG5HuMGR2T+q3i/hXwdUe99BzsqhsWOpCKNc7AgYNkg1Ckf1HN/t6XtK7a961so7pWX3Z9CniCj51GWgRzIBUI/TPXKDxtOjHU9bIwjMI5St0SHwtXo/2qo=
ARC-Authentication-Results: i=1; mx.zohomail.in;
	dkim=pass  header.i=zohomail.in;
	spf=pass  smtp.mailfrom=saini.naveen@zohomail.in;
	dmarc=pass header.from=<saini.naveen@zohomail.in>
DKIM-Signature: a=rsa-sha256; b=jeaT+NfD4UTI19UH8JHjUJpEqxBpNWFr2T8iK2ZeVm5/n58IOguRixpef6qdfVh4rRZFjY6j/Wda28uLc9wvw2kIUSO+uf15f4bCrTggP6xRbFXmlq40e3Nf3ivLdWv9xfeAQ+6o/u6bxi6Bu8gHi3z8kN+o2qHsIWbEYx0Cf1c=; c=relaxed/relaxed; s=zoho; d=zohomail.in; v=1; bh=LHkid8urW+BjEvj1I68uVE+BNeX6T4P7GG6aWrHI+fE=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.in with SMTPS id 1798355041064750.754699042296;
	Sun, 27 Dec 2026 12:34:01 +0530 (IST)
From: Naveen Saini <saini.naveen@zohomail.in>
To: openembedded-core@lists.openembedded.org
Cc: Naveen Saini <saini.naveen@zohomail.in>
Subject: [PATCH 6/9] spirv-headers: upgrade 1.4.363.0 -> 1.4.370.0
Date: Sun, 27 Dec 2026 12:33:46 +0530
Message-ID: <20261227070349.17895-6-saini.naveen@zohomail.in>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261227070349.17895-1-saini.naveen@zohomail.in>
References: <20261227070349.17895-1-saini.naveen@zohomail.in>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-ZohoMailClient: External
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sun, 27 Dec 2026 07:04:15 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253701
Content-Type: text/plain; charset="utf-8"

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

