Received: from sender-pp-o92.zoho.in (sender-pp-o92.zoho.in [103.117.158.92])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.9354.1798355049625903691
 for <openembedded-core@lists.openembedded.org>;
 Sat, 26 Dec 2026 23:04:10 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: signature did not verify: crypto/rsa: verification error" header.i=@zohomail.in header.s=zoho header.b=hEDXu30/;
 spf=pass (domain: zohomail.in, ip: 103.117.158.92, mailfrom: saini.naveen@zohomail.in)
ARC-Seal: i=1; a=rsa-sha256; t=1798355044; cv=none; 
	d=zohomail.in; s=zohoarc; 
	b=YFOi8IAJkxTXZQV4B7blm/YZpaMfN3axgOK6B8W+B8+wBxLh68zURAX3WNzw37NeR5R6reDfKEhovcA3YZyzWX0MNi3KRrGkiQKdWT8XnEpHKc+YTxxW9yDthNg345PElfr3W5HDJuNowzmKz5tu3vz7uJUIFanySXDlb1ZZxds=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.in; s=zohoarc; 
	t=1798355044; h=Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=tlo7CP52JS98dRuAdIf9huOKn/7a3hBmv8PwSA3ZrG8=; 
	b=FxLw04uEHhXbBE+6gAfjmiDufMBOa4Qokq3NmDCj8gvCjhh/tPOTZXO5rqu66LFtRA0buc7WujKiN0rp15jxC5JJRFNb5IzHkPxDhBRblJD8TsnJPCpukeCe6MDzWNHd60DTUGOMfdTmqk5LR2WJv8jszcYnL6LRVnhFecaWSkg=
ARC-Authentication-Results: i=1; mx.zohomail.in;
	dkim=pass  header.i=zohomail.in;
	spf=pass  smtp.mailfrom=saini.naveen@zohomail.in;
	dmarc=pass header.from=<saini.naveen@zohomail.in>
DKIM-Signature: a=rsa-sha256; b=hEDXu30/NTP0O2JuS7rK1aJM5tUwo3Pwdl7t6Av1qbdxidYBuCuVhKxCBpQE0VrI5UZh3xoKQIuU1irYv3hgCOPzxY3mIYhRpC91eqzea2q8azDoT6tM/Ii7EjI8ClvYm01TudmeNF5rtq0aTD88y3iqRFTDmN64xlh3QBAy34Q=; c=relaxed/relaxed; s=zoho; d=zohomail.in; v=1; bh=tlo7CP52JS98dRuAdIf9huOKn/7a3hBmv8PwSA3ZrG8=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.in with SMTPS id 1798355042414245.87505769143638;
	Sun, 27 Dec 2026 12:34:02 +0530 (IST)
From: Naveen Saini <saini.naveen@zohomail.in>
To: openembedded-core@lists.openembedded.org
Cc: Naveen Saini <saini.naveen@zohomail.in>
Subject: [PATCH 9/9] glslang: upgrade 1.4.363.0 -> 1.4.370.0
Date: Sun, 27 Dec 2026 12:33:49 +0530
Message-ID: <20261227070349.17895-9-saini.naveen@zohomail.in>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261227070349.17895-1-saini.naveen@zohomail.in>
References: <20261227070349.17895-1-saini.naveen@zohomail.in>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-ZohoMailClient: External
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sun, 27 Dec 2026 07:04:12 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253707
Content-Type: text/plain; charset="utf-8"

Signed-off-by: Naveen Saini <saini.naveen@zohomail.in>
---
 .../glslang/{glslang_1.4.363.0.bb => glslang_1.4.370.0.bb}      | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta/recipes-graphics/glslang/{glslang_1.4.363.0.bb => glslang_1.4.370.0.bb} (96%)

diff --git a/meta/recipes-graphics/glslang/glslang_1.4.363.0.bb b/meta/recipes-graphics/glslang/glslang_1.4.370.0.bb
similarity index 96%
rename from meta/recipes-graphics/glslang/glslang_1.4.363.0.bb
rename to meta/recipes-graphics/glslang/glslang_1.4.370.0.bb
index 1a92e89564..a3b2822c83 100644
--- a/meta/recipes-graphics/glslang/glslang_1.4.363.0.bb
+++ b/meta/recipes-graphics/glslang/glslang_1.4.370.0.bb
@@ -8,7 +8,7 @@ HOMEPAGE = "https://www.khronos.org/opengles/sdk/tools/Reference-Compiler"
 LICENSE = "Apache-2.0 AND BSD-2-Clause AND BSD-3-Clause AND MIT AND GPL-3.0-or-later WITH Bison-exception-2.2"
 LIC_FILES_CHKSUM = "file://LICENSE.txt;md5=50ff9d0fcde2d5b953ebe431c48e34e3"
 
-SRCREV = "e1b562a8bed273a02f30b59b66a5d499793cede5"
+SRCREV = "d1af4663be4afac702c852479b233a93272165b9"
 SRC_URI = "git://github.com/KhronosGroup/glslang.git;protocol=https;branch=main;tag=vulkan-sdk-${PV} \
            file://0001-generate-glslang-pkg-config.patch \
            "
-- 
2.43.0

