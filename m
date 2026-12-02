Received: from mta-65-226.siemens.flowmailer.net (mta-65-226.siemens.flowmailer.net [185.136.65.226])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.6393.1796247768563378354
 for <openembedded-core@lists.openembedded.org>;
 Wed, 02 Dec 2026 13:42:48 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=peter.marko@siemens.com header.s=fm1 header.b=D+cF240N;
 spf=pass (domain: rts-flowmailer.siemens.com, ip: 185.136.65.226, mailfrom: fm-256628-202612022142461f47504400000207c8-eolqpv@rts-flowmailer.siemens.com)
Received: by mta-65-226.siemens.flowmailer.net with ESMTPSA id 202612022142461f47504400000207c8
        for <openembedded-core@lists.openembedded.org>;
        Wed, 02 Dec 2026 22:42:46 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm1;
 d=siemens.com; i=peter.marko@siemens.com;
 h=from:from:sender:to:to:cc:cc:subject:subject:content-type:content-transfer-encoding:content-transfer-encoding:Date:Message-ID:MIME-Version;
 bh=rdWfOIK++VwXK0DweqhJjH+aNMXOhND0RWDEjm3FGXo=;
 b=D+cF240N8Rh8B0O625HgH2or55JIh3dB+zDBr7i3cDKuSCPs7dCQi8XkM/dgi+CuoBjfpL
 eWabqzA94b8zCmx4cs61KKxQNhw4XCyTSkrKKL1aYsmW3k7NAhQcAR+qq/xeWQskoK75Z2Mx
 E8CiAihzN152YEpFd3/VBfrJLyqoc1dOu0+I9fxS29SBwxEl8I4Bxrs+bJUqULUnMSY+f5gz
 4sM3wToWKVx/7WDcnUFkanJwwH/ZTjyRMmxNgv7nlCg7nRw/nnUMZi67VZeTqKs0xIHYbuyQ
 zNdfVrE87wERvqBvsgUceI0CTAlOVfC8I1NVDuntXwBePryNmg4OydTg==;
From: Peter Marko <peter.marko@siemens.com>
To: openembedded-core@lists.openembedded.org
Cc: Peter Marko <peter.marko@siemens.com>
Subject: [wrynose][PATCH v2] wpa-supplicant: set status for CVE-2026-137307
Date: Wed,  2 Dec 2026 22:42:12 +0100
Message-ID: <20261202214212.71911-1-peter.marko@siemens.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Flowmailer-Platform: Siemens
Feedback-ID: 519:519-256628:519-21489:flowmailer
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 02 Dec 2026 21:42:55 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251860
Content-Type: text/plain; charset="utf-8"

From: Peter Marko <peter.marko@siemens.com>

The CVE description says:
wpa_supplicant 2.7 through 2.12 with the wolfSSL backend ...

Signed-off-by: Peter Marko <peter.marko@siemens.com>
---
 meta/recipes-connectivity/wpa-supplicant/wpa-supplicant_2.11.bb | 1 +
 1 file changed, 1 insertion(+)

diff --git a/meta/recipes-connectivity/wpa-supplicant/wpa-supplicant_2.11.bb b/meta/recipes-connectivity/wpa-supplicant/wpa-supplicant_2.11.bb
index 7d1f9ffc6d6..2b54a8a7a27 100644
--- a/meta/recipes-connectivity/wpa-supplicant/wpa-supplicant_2.11.bb
+++ b/meta/recipes-connectivity/wpa-supplicant/wpa-supplicant_2.11.bb
@@ -40,6 +40,7 @@ PACKAGECONFIG[openssl] = ",,openssl"
 CVE_PRODUCT = "wpa_supplicant"
 
 CVE_STATUS[CVE-2024-5290] = "not-applicable-platform: this only affects Ubuntu and other platforms patching wpa-supplicant"
+CVE_STATUS[CVE-2026-137307] = "not-applicable-config: applicable only with wolfssl backend"
 
 EXTRA_OEMAKE = "'LIBDIR=${libdir}' 'INCDIR=${includedir}' 'BINDIR=${sbindir}'"
 
