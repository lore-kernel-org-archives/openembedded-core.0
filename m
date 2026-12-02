Received: from mta-64-227.siemens.flowmailer.net (mta-64-227.siemens.flowmailer.net [185.136.64.227])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.6383.1796247750538576276
 for <openembedded-core@lists.openembedded.org>;
 Wed, 02 Dec 2026 13:42:31 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=peter.marko@siemens.com header.s=fm1 header.b=JVMrqfGF;
 spf=pass (domain: rts-flowmailer.siemens.com, ip: 185.136.64.227, mailfrom: fm-256628-202612022142272bb5dcf1d900020782-d9yfa_@rts-flowmailer.siemens.com)
Received: by mta-64-227.siemens.flowmailer.net with ESMTPSA id 202612022142272bb5dcf1d900020782
        for <openembedded-core@lists.openembedded.org>;
        Wed, 02 Dec 2026 22:42:28 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm1;
 d=siemens.com; i=peter.marko@siemens.com;
 h=from:from:sender:to:to:cc:cc:subject:subject:content-type:content-transfer-encoding:content-transfer-encoding:Date:Message-ID:MIME-Version;
 bh=HF6C9tV1utl3pRSIax/4QQuKJvP5fuQlEO1T4alPIPM=;
 b=JVMrqfGFTShHgYkeUxsj6gFcEPMDlbSshOBxyu9t770vpBxaxbpcJU788At/Ne1c7SxwHy
 +irEhZb7vzzYhxOXVAYB7YYPFQbq74hEQFWVgf2hxRKZr6xk/aiwK/UaR1PAy1M1SrmzTlEH
 mczrdXS36ZscL1UULKH9gG/bW/Pqqz2VqLvl6GeuM3RzdpYR7iDwwkbshiuiCyH70lV/s3mC
 DOZ7FEcZWoqK75XJiypeXwPXTu4EvQzLYfyFOuL6uS6bkpdjxj36lx1uLKclQ4Q9AYUCPUxt
 ADqzdsVNtQAekrgGLaZT6St4HoxZ/BEJQ+D3DzA75WXFgmYcXBrEaG8Q==;
From: Peter Marko <peter.marko@siemens.com>
To: openembedded-core@lists.openembedded.org
Cc: Peter Marko <peter.marko@siemens.com>
Subject: [PATCH v2] wpa-supplicant: set status for CVE-2026-137307
Date: Wed,  2 Dec 2026 22:41:57 +0100
Message-ID: <20261202214157.71813-1-peter.marko@siemens.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Flowmailer-Platform: Siemens
Feedback-ID: 519:519-256628:519-21489:flowmailer
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 02 Dec 2026 21:42:35 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251858
Content-Type: text/plain; charset="utf-8"

From: Peter Marko <peter.marko@siemens.com>

The CVE description says:
wpa_supplicant 2.7 through 2.12 with the wolfSSL backend ...

Signed-off-by: Peter Marko <peter.marko@siemens.com>
---
 meta/recipes-connectivity/wpa-supplicant/wpa-supplicant_2.12.bb | 1 +
 1 file changed, 1 insertion(+)

diff --git a/meta/recipes-connectivity/wpa-supplicant/wpa-supplicant_2.12.bb b/meta/recipes-connectivity/wpa-supplicant/wpa-supplicant_2.12.bb
index 516699df46d..9e7d6577d31 100644
--- a/meta/recipes-connectivity/wpa-supplicant/wpa-supplicant_2.12.bb
+++ b/meta/recipes-connectivity/wpa-supplicant/wpa-supplicant_2.12.bb
@@ -31,6 +31,7 @@ PACKAGECONFIG[mbo] = ",,"
 CVE_PRODUCT = "wpa_supplicant"
 
 CVE_STATUS[CVE-2024-5290] = "not-applicable-platform: this only affects Ubuntu and other platforms patching wpa-supplicant"
+CVE_STATUS[CVE-2026-137307] = "not-applicable-config: applicable only with wolfssl backend"
 
 EXTRA_OEMAKE = "'LIBDIR=${libdir}' 'INCDIR=${includedir}' 'BINDIR=${sbindir}'"
 
