Received: from foss.arm.com (foss.arm.com [217.140.110.172])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.15259.1797004855114776406
 for <openembedded-core@lists.openembedded.org>;
 Fri, 11 Dec 2026 08:00:55 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@arm.com header.s=foss header.b=MQG/T/P4;
 spf=pass (domain: arm.com, ip: 217.140.110.172, mailfrom: ross.burton@arm.com)
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id EE0F1143D
	for <openembedded-core@lists.openembedded.org>; Fri, 11 Dec 2026 08:00:51 -0800 (PST)
Received: from cesw-amp-gbt-1s-m12830-04.lab.cambridge.arm.com (usa-sjc-imap-foss1.foss.arm.com [10.121.207.14])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id 55EDF3F7B4
	for <openembedded-core@lists.openembedded.org>; Fri, 11 Dec 2026 08:00:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797004854; bh=k0IWUT0UA6qcrdz4lwEIhw1oLDOoUY3GKTYZ7Bm+71c=;
	h=From:To:Subject:Date:In-Reply-To:References:From;
	b=MQG/T/P4w16UpYUaFy8XIPi9wQ9hfsSvVZ7oCGHU3DhdUDQtr8ZiDX0L5J05dBUJR
	 6YOXqh8fzqwLp3tFYAoSesoDd1ZYvQ6yr6YGoMO+OQG6t5iNPH60Q9rUfAz8mnjHRZ
	 dY9VsGy6IJRag/cdwjAb8coJC9+7KUaOEL745/dM=
From: Ross Burton <ross.burton@arm.com>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH 7/8] python3: merge -image into -core
Date: Fri, 11 Dec 2026 16:00:43 +0000
Message-ID: <20261211160044.1841909-8-ross.burton@arm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211160044.1841909-1-ross.burton@arm.com>
References: <20261211160044.1841909-1-ross.burton@arm.com>
MIME-Version: 1.0
X-ARM-No-Footer: NoDisclaimer
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 11 Dec 2026 16:00:58 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252662
Content-Type: text/plain; charset="utf-8"

The image package only contains colorsys.py, merge into core.

Signed-off-by: Ross Burton <ross.burton@arm.com>
---
 .../python/python3/python3-manifest.json             | 12 ++----------
 1 file changed, 2 insertions(+), 10 deletions(-)

diff --git a/meta/recipes-devtools/python/python3/python3-manifest.json b=
/meta/recipes-devtools/python/python3/python3-manifest.json
index d7a1d2c65db..9c8f11be388 100644
--- a/meta/recipes-devtools/python/python3/python3-manifest.json
+++ b/meta/recipes-devtools/python/python3/python3-manifest.json
@@ -177,6 +177,7 @@
         "rprovides": [
             "datetime",
             "fcntl",
+            "image",
             "io",
             "math",
             "mime",
@@ -256,6 +257,7 @@
             "${libdir}/python${PYTHON_MAJMIN}/codeop.py",
             "${libdir}/python${PYTHON_MAJMIN}/collections",
             "${libdir}/python${PYTHON_MAJMIN}/collections/abc.py",
+            "${libdir}/python${PYTHON_MAJMIN}/colorsys.py",
             "${libdir}/python${PYTHON_MAJMIN}/config*/*[!.a]",
             "${libdir}/python${PYTHON_MAJMIN}/configparser.py",
             "${libdir}/python${PYTHON_MAJMIN}/contextlib.py",
@@ -552,15 +554,6 @@
             "${libdir}/python${PYTHON_MAJMIN}/idlelib"
         ]
     },
-    "image": {
-        "summary": "Python graphical image handling",
-        "rdepends": [
-            "core"
-        ],
-        "files": [
-            "${libdir}/python${PYTHON_MAJMIN}/colorsys.py"
-        ]
-    },
     "json": {
         "summary": "Python JSON support",
         "rdepends": [
@@ -621,7 +614,6 @@
             "ensurepip",
             "html",
             "idle",
-            "image",
             "json",
             "logging",
             "mailbox",
--=20
2.43.0

