Received: from mta-64-227.siemens.flowmailer.net (mta-64-227.siemens.flowmailer.net [185.136.64.227])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.6305.1796247759243872193
 for <openembedded-core@lists.openembedded.org>;
 Wed, 02 Dec 2026 13:42:41 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=peter.marko@siemens.com header.s=fm1 header.b=WX7g6Xs7;
 spf=pass (domain: rts-flowmailer.siemens.com, ip: 185.136.64.227, mailfrom: fm-256628-2026120221423793730a10c100020753-hkqjwb@rts-flowmailer.siemens.com)
Received: by mta-64-227.siemens.flowmailer.net with ESMTPSA id 2026120221423793730a10c100020753
        for <openembedded-core@lists.openembedded.org>;
        Wed, 02 Dec 2026 22:42:37 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm1;
 d=siemens.com; i=peter.marko@siemens.com;
 h=from:from:sender:to:to:cc:cc:subject:subject:content-type:content-transfer-encoding:content-transfer-encoding:Date:Message-ID:MIME-Version;
 bh=HF6C9tV1utl3pRSIax/4QQuKJvP5fuQlEO1T4alPIPM=;
 b=WX7g6Xs73N70rJKAxpJjQ+/URDxctnRbuKcCoinhmcb9U6cDhCpd2Y+VUQuwE5nRS2T0KA
 Gr/utHT3j2A0qD6ukj+syIxPEY5gYI4j1CWxoE/5qRAGv5B2b6/PnC4Ss/71Kse582F0hcbV
 3gLOKhBzlW5pTp5bf5AQ45iakysRP/LqjG0a4WLF2wSU+R5TRg1cAz+NEywqZhko+UwAK0SJ
 sICq61yT+lOcYIUceGl/5euBAqM0JarM+CZ0t3P3Hsc5YI8e6k8Oq/VFRPNI9oW65Mipn9yr
 Y9J/1L/EOhrXw4fekZCalJxNOdUSF3Ntilp+bRhcs1VhCc2T6H/ydAOQ==;
From: Peter Marko <peter.marko@siemens.com>
To: openembedded-core@lists.openembedded.org
Cc: Peter Marko <peter.marko@siemens.com>
Subject: [blacksail][PATCH v2] wpa-supplicant: set status for CVE-2026-137307
Date: Wed,  2 Dec 2026 22:42:05 +0100
Message-ID: <20261202214205.71865-1-peter.marko@siemens.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Flowmailer-Platform: Siemens
Feedback-ID: 519:519-256628:519-21489:flowmailer
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 02 Dec 2026 21:42:45 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251859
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
 
