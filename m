Received: from mta-65-225.siemens.flowmailer.net (mta-65-225.siemens.flowmailer.net [185.136.65.225])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.9015.1797462666718436292
 for <openembedded-core@lists.openembedded.org>;
 Wed, 16 Dec 2026 15:11:08 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=peter.marko@siemens.com header.s=fm2 header.b=WOhwq2ws;
 spf=pass (domain: rts-flowmailer.siemens.com, ip: 185.136.65.225, mailfrom: fm-256628-2026121623110265487c2aa800020770-73wc2w@rts-flowmailer.siemens.com)
Received: by mta-65-225.siemens.flowmailer.net with ESMTPSA id 2026121623110265487c2aa800020770
        for <openembedded-core@lists.openembedded.org>;
        Thu, 17 Dec 2026 00:11:03 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm2;
 d=siemens.com; i=peter.marko@siemens.com;
 h=from:from:sender:to:to:cc:cc:subject:subject:content-type:content-transfer-encoding:content-transfer-encoding:Date:Message-ID:MIME-Version;
 bh=ceEN5FyFQwHILWyZsAYoF0IJigWiyeyBYlDmBhNcwAw=;
 b=WOhwq2wshxu9Q8Rn4T8h7hyC/dGbNbhqtcJoPzgtAlP/F2eF9LdtVQPZeNNLizKTQ4SJ4Z
 O8F+KerKARg/aDcMQEnlgBl8s2A6y7qUwo8mUxq6gdlkLTD8W4krrGY6q7jYpn8/PIhOQmVx
 AvGfi4VATRU5iKq60n5kx/UsQ6t4QhtqXhLSU6oj/em5NmlwB4K+gDh9l1x8T3U/+8QVg3VK
 xfUDLayq6oZCqMeH7y4kC+c+f0lLBfVtOsgzj4Kzv1w5wg6q1irFkOpb+vliAQVh7HQUK4aE
 Jn8NW7DfXzGDYz4YPEMrt2k1guXnBFBNnW2HlTMV3+OiVX56q10vsvlQ==;
From: Peter Marko <peter.marko@siemens.com>
To: openembedded-core@lists.openembedded.org
Cc: Peter Marko <peter.marko@siemens.com>
Subject: [PATCH] python3: set CVE_STATUS for CVEs handled in 3.15.3
Date: Thu, 17 Dec 2026 00:10:29 +0100
Message-ID: <20261216231029.489606-1-peter.marko@siemens.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Flowmailer-Platform: Siemens
Feedback-ID: 519:519-256628:519-21489:flowmailer
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 16 Dec 2026 23:11:11 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253123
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

[1] https://github.com/python/cpython/commit/5b9e3d044764cf59329fb8147177f54a88d1fb49
[2] https://github.com/python/cpython/commit/6ac089b3fd42a599872a0291bb18900dc503495b
[3] https://github.com/python/cpython/commit/71d4d3c4ae8de31da9e6373ae9fe4c7a7e02f113
[4] https://github.com/python/cpython/commit/673607ef5362c62144fb7c3a78cf6d66dffd5bfb
[5] https://github.com/python/cpython/commit/85736acae75467a6ec565f6b609147e8ae8655fc
[6] https://github.com/python/cpython/commit/3ac2ae9ee8c6095f2731f4cb02ec37804ff976b4

Signed-off-by: Peter Marko <peter.marko@siemens.com>
---
 meta/recipes-devtools/python/python3_3.15.3.bb | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/meta/recipes-devtools/python/python3_3.15.3.bb b/meta/recipes-devtools/python/python3_3.15.3.bb
index c33f916c76..41ebbdf725 100644
--- a/meta/recipes-devtools/python/python3_3.15.3.bb
+++ b/meta/recipes-devtools/python/python3_3.15.3.bb
@@ -38,6 +38,12 @@ inherit upstream-stable-release-point
 CVE_PRODUCT = "python:python python_software_foundation:python cpython"
 
 CVE_STATUS[CVE-2026-19672] = "fixed-version: Fixed from version 3.15.0"
+CVE_STATUS[CVE-2026-103995] = "cpe-stable-backport: Fixed from version 3.15.3"
+CVE_STATUS[CVE-2026-107784] = "cpe-stable-backport: Fixed from version 3.15.3"
+CVE_STATUS[CVE-2026-115559] = "cpe-stable-backport: Fixed from version 3.15.3"
+CVE_STATUS[CVE-2026-115791] = "cpe-stable-backport: Fixed from version 3.15.3"
+CVE_STATUS[CVE-2026-116566] = "cpe-stable-backport: Fixed from version 3.15.3"
+CVE_STATUS[CVE-2026-16052] = "cpe-stable-backport: Fixed from version 3.15.3"
 
 PYTHON_MAJMIN = "3.15"
 
