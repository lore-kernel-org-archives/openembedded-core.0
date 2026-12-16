Received: from mta-64-226.siemens.flowmailer.net (mta-64-226.siemens.flowmailer.net [185.136.64.226])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.9023.1797462677605680673
 for <openembedded-core@lists.openembedded.org>;
 Wed, 16 Dec 2026 15:11:17 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=peter.marko@siemens.com header.s=fm2 header.b=XN2CsTRV;
 spf=pass (domain: rts-flowmailer.siemens.com, ip: 185.136.64.226, mailfrom: fm-256628-202612162311155d7b85fa66000207d7-8ojcme@rts-flowmailer.siemens.com)
Received: by mta-64-226.siemens.flowmailer.net with ESMTPSA id 202612162311155d7b85fa66000207d7
        for <openembedded-core@lists.openembedded.org>;
        Thu, 17 Dec 2026 00:11:15 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm2;
 d=siemens.com; i=peter.marko@siemens.com;
 h=from:from:sender:to:to:cc:cc:subject:subject:content-type:content-transfer-encoding:content-transfer-encoding:Date:Message-ID:MIME-Version;
 bh=mmJXy5h2S+lPYWJqS1ubP+Liaa/kDuTVmmfWYthWJhg=;
 b=XN2CsTRVwaoMgLCpNSVdKpWoR3yG8u0M38C6JajWbEdBKqbhpYlhadaTXqpfNB15ISafyA
 9y/8yoN/8ewoxqWvPN8ZdS/98YHA1uk2cPzlsatJvvPEtoqit6FhNclEiPQew39ti6yYiVye
 SrTchY7dK1ZblLtN2YBLn6a8mWr4bRnp18CetX/EUNw6DDqW2Mv8m2lS5qdOTLNAblRXKwBs
 0cvI9qd5epoaEwln2iEsXpO0APiaF6msE55J7rwM5i97s7sFS8Oqmmolk1pfKIeXttW7TfeH
 4mHUm95/v/kyzx2XqG7jatps39r+I2w6G3wp1dxpT2eD8dptAxL9I8bA==;
From: Peter Marko <peter.marko@siemens.com>
To: openembedded-core@lists.openembedded.org
Cc: Peter Marko <peter.marko@siemens.com>
Subject: [blacksail][PATCH] python3: set CVE_STATUS for CVEs handled in 3.14.11
Date: Thu, 17 Dec 2026 00:10:36 +0100
Message-ID: <20261216231036.489650-1-peter.marko@siemens.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Flowmailer-Platform: Siemens
Feedback-ID: 519:519-256628:519-21489:flowmailer
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 16 Dec 2026 23:11:21 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253124
Content-Type: text/plain; charset="utf-8"

From: Peter Marko <peter.marko@siemens.com>

These CVEs are still shown as open in cve metrics.

Github issue is matched between NVD report and cpython commit message:
* CVE-2026-103995: gh-150751 -> [1]
* CVE-2026-107784: gh-161323 -> [2]
* CVE-2026-115559: gh-160369 -> [3]
* CVE-2026-115791: gh-161705 -> [4]
* CVE-2026-116566: gh-160898 -> [5]
* CVE-2026-16052: gh-161711 -> [6]

[1] https://github.com/python/cpython/commit/5398a0bf10293ffba423a69a9448d004cdb181d5
[2] https://github.com/python/cpython/commit/6fea59a043a6467bfccc15f1c4c71c26aefd0a23
[3] https://github.com/python/cpython/commit/823087b4f5df6f6e6bf70bfd231fb5c5ecfc40b7
[4] https://github.com/python/cpython/commit/8aa5d657e4d3f1a4cca5ff6c976e2e868e0a9056
[5] https://github.com/python/cpython/commit/71a0b044789efe2583ff9b9e3d28528e9dd20f7f
[6] https://github.com/python/cpython/commit/48964cf2f96fa2aa047c8d010fc5da37cb03409b

Signed-off-by: Peter Marko <peter.marko@siemens.com>
---
 meta/recipes-devtools/python/python3_3.14.11.bb | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/meta/recipes-devtools/python/python3_3.14.11.bb b/meta/recipes-devtools/python/python3_3.14.11.bb
index 57201b7191..6864bb7487 100644
--- a/meta/recipes-devtools/python/python3_3.14.11.bb
+++ b/meta/recipes-devtools/python/python3_3.14.11.bb
@@ -42,6 +42,12 @@ inherit upstream-stable-release-point
 CVE_PRODUCT = "python:python python_software_foundation:python cpython"
 
 CVE_STATUS[CVE-2026-19672] = "cpe-stable-backport: Fixed from version 3.14.8"
+CVE_STATUS[CVE-2026-103995] = "cpe-stable-backport: Fixed from version 3.14.11"
+CVE_STATUS[CVE-2026-107784] = "cpe-stable-backport: Fixed from version 3.14.11"
+CVE_STATUS[CVE-2026-115559] = "cpe-stable-backport: Fixed from version 3.14.11"
+CVE_STATUS[CVE-2026-115791] = "cpe-stable-backport: Fixed from version 3.14.11"
+CVE_STATUS[CVE-2026-116566] = "cpe-stable-backport: Fixed from version 3.14.11"
+CVE_STATUS[CVE-2026-16052] = "cpe-stable-backport: Fixed from version 3.14.11"
 
 PYTHON_MAJMIN = "3.14"
 
