Received: from sender-pp-o92.zoho.in (sender-pp-o92.zoho.in [103.117.158.92])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.9352.1798355048052237105
 for <openembedded-core@lists.openembedded.org>;
 Sat, 26 Dec 2026 23:04:08 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: signature did not verify: crypto/rsa: verification error" header.i=@zohomail.in header.s=zoho header.b=ph9LGzvX;
 spf=pass (domain: zohomail.in, ip: 103.117.158.92, mailfrom: saini.naveen@zohomail.in)
ARC-Seal: i=1; a=rsa-sha256; t=1798355042; cv=none; 
	d=zohomail.in; s=zohoarc; 
	b=ZU5cZlYX3hzjwiSO3bpUA8jrAq1dZqdP8EWnGCd1TfNGa4RWBFFhwnoySEy510w3Pwz4B1om3+LLIBpPYavTqaFT8Y1VPiS61uVMXRXyhEvTbER/Hql0YQVYHbvLk9xxA2Co43sPaZHz/zZbMvJQRCAjspAXeryW/9peLAB8pJ0=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.in; s=zohoarc; 
	t=1798355042; h=Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=48Q3pnIxkt6QeMatd6WvcpJ7MvQW2lXnQYt/lmDXRHE=; 
	b=HGFtx+j6OVH0SHqVJVP2JJk/QzbqHzKJwNCaaKPWRwWqrK64k/dOxL0JtwS2OeYLQbBcaP3MfwaL4RCjdhoNXZuqZucNJcl1tlbKeIqXlm+YeHURq8uC1ADQDVbDW3lXEjNrP06BulNllQdD7c3MQ2xGR6v7H3O8iOvlJVJt7gc=
ARC-Authentication-Results: i=1; mx.zohomail.in;
	dkim=pass  header.i=zohomail.in;
	spf=pass  smtp.mailfrom=saini.naveen@zohomail.in;
	dmarc=pass header.from=<saini.naveen@zohomail.in>
DKIM-Signature: a=rsa-sha256; b=ph9LGzvX+XULYJJaG8AngFVtjG/Ec60FFI5ZVtDtLp0KVjRPlVhe3aJYJob6gByRzUREQ/GPtWILZHYjCzRvyuLFbI6rh4JFN4u9Jv3+1AVia9fCg+qNY2sifMJfTGjUQGiw2EMMiInWRZrxy/wKpBf8nRjYtu56Y2ba2/yy97Y=; c=relaxed/relaxed; s=zoho; d=zohomail.in; v=1; bh=48Q3pnIxkt6QeMatd6WvcpJ7MvQW2lXnQYt/lmDXRHE=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.in with SMTPS id 1798355040604852.5008175230329;
	Sun, 27 Dec 2026 12:34:00 +0530 (IST)
From: Naveen Saini <saini.naveen@zohomail.in>
To: openembedded-core@lists.openembedded.org
Cc: Naveen Saini <saini.naveen@zohomail.in>
Subject: [PATCH 5/9] vulkan-utility-libraries: upgrade 1.4.363.0 -> 1.4.370.0
Date: Sun, 27 Dec 2026 12:33:45 +0530
Message-ID: <20261227070349.17895-5-saini.naveen@zohomail.in>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261227070349.17895-1-saini.naveen@zohomail.in>
References: <20261227070349.17895-1-saini.naveen@zohomail.in>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-ZohoMailClient: External
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sun, 27 Dec 2026 07:04:15 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253706
Content-Type: text/plain; charset="utf-8"

Installs layers settings files[1]:
-validate_json_schema.py and
-layers_settings_schema.json

/usr/share/vulkan/validate_json_schema.py is a python script, so
add that to RDEPENDS.

[1] https://github.com/KhronosGroup/Vulkan-Utility-Libraries/commit/90738f6edfa19561a978fc5f97543ba37075ba9d

Signed-off-by: Naveen Saini <saini.naveen@zohomail.in>
---
 ...es_1.4.363.0.bb => vulkan-utility-libraries_1.4.370.0.bb} | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)
 rename meta/recipes-graphics/vulkan/{vulkan-utility-libraries_1.4.363.0.bb => vulkan-utility-libraries_1.4.370.0.bb} (89%)

diff --git a/meta/recipes-graphics/vulkan/vulkan-utility-libraries_1.4.363.0.bb b/meta/recipes-graphics/vulkan/vulkan-utility-libraries_1.4.370.0.bb
similarity index 89%
rename from meta/recipes-graphics/vulkan/vulkan-utility-libraries_1.4.363.0.bb
rename to meta/recipes-graphics/vulkan/vulkan-utility-libraries_1.4.370.0.bb
index 45ffa83af1..6218ea67c4 100644
--- a/meta/recipes-graphics/vulkan/vulkan-utility-libraries_1.4.363.0.bb
+++ b/meta/recipes-graphics/vulkan/vulkan-utility-libraries_1.4.370.0.bb
@@ -10,7 +10,7 @@ LICENSE = "Apache-2.0"
 LIC_FILES_CHKSUM = "file://LICENSE.md;md5=4ca2d6799091aaa98a8520f1b793939b"
 
 SRC_URI = "git://github.com/KhronosGroup/Vulkan-Utility-Libraries.git;branch=main;protocol=https;tag=vulkan-sdk-${PV}"
-SRCREV = "57f01541b3959f2528f769043396e882851a7e75"
+SRCREV = "b4017aa3e6fed086b9147825265bd9e5616e5148"
 
 REQUIRED_DISTRO_FEATURES = "vulkan"
 
@@ -22,6 +22,9 @@ EXTRA_OECMAKE = "\
 
 inherit cmake features_check pkgconfig
 
+FILES:${PN} += "${datadir}/vulkan"
+RDEPENDS:${PN} += "python3-core"
+
 # These recipes need to be updated in lockstep with each other:
 # glslang, vulkan-headers, vulkan-loader, vulkan-tools,
 # vulkan-validation-layers, spirv-headers, spirv-tools,
-- 
2.43.0

