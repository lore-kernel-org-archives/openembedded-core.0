Received: from foss.arm.com (foss.arm.com [217.140.110.172])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.15130.1797004855754340057
 for <openembedded-core@lists.openembedded.org>;
 Fri, 11 Dec 2026 08:00:55 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@arm.com header.s=foss header.b=cW8YB2h5;
 spf=pass (domain: arm.com, ip: 217.140.110.172, mailfrom: ross.burton@arm.com)
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id A45B6143D
	for <openembedded-core@lists.openembedded.org>; Fri, 11 Dec 2026 08:00:52 -0800 (PST)
Received: from cesw-amp-gbt-1s-m12830-04.lab.cambridge.arm.com (usa-sjc-imap-foss1.foss.arm.com [10.121.207.14])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id 09BB13F7B4
	for <openembedded-core@lists.openembedded.org>; Fri, 11 Dec 2026 08:00:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797004855; bh=1yGKLL8aUlVl38eQpix10Rc+49PjR/uiRuCkoExnxcs=;
	h=From:To:Subject:Date:In-Reply-To:References:From;
	b=cW8YB2h5sSVyv7mgHYWWopwj5CSXTM6y8bI0tKCv3Q6MBLNbh+jsy3Tnf4Kv9Mr9I
	 SQRD318WS8RA4G7CiByf2E9VWPa1nc7QsuEQimjMVmwlrrhgvZHN2MaANlgv0DgOVH
	 SdSrM/1XTa+5oudVtpn9aG9EHXWmziXgXk/ieCJs=
From: Ross Burton <ross.burton@arm.com>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH 8/8] python3: merge -audio into -core
Date: Fri, 11 Dec 2026 16:00:44 +0000
Message-ID: <20261211160044.1841909-9-ross.burton@arm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211160044.1841909-1-ross.burton@arm.com>
References: <20261211160044.1841909-1-ross.burton@arm.com>
MIME-Version: 1.0
X-ARM-No-Footer: NoDisclaimer
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 11 Dec 2026 16:00:58 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252663
Content-Type: text/plain; charset="utf-8"

This package just contains the small file wave.py, merge it into core.

Signed-off-by: Ross Burton <ross.burton@arm.com>
---
 .../python/python3/python3-manifest.json             | 12 ++----------
 1 file changed, 2 insertions(+), 10 deletions(-)

diff --git a/meta/recipes-devtools/python/python3/python3-manifest.json b=
/meta/recipes-devtools/python/python3/python3-manifest.json
index 9c8f11be388..881a5c285ff 100644
--- a/meta/recipes-devtools/python/python3/python3-manifest.json
+++ b/meta/recipes-devtools/python/python3/python3-manifest.json
@@ -124,15 +124,6 @@
             "${libdir}/python${PYTHON_MAJMIN}/lib-dynload/_interpreters.=
*.so"
         ]
     },
-    "audio": {
-        "summary": "Python Audio Handling",
-        "rdepends": [
-            "core"
-        ],
-        "files": [
-            "${libdir}/python${PYTHON_MAJMIN}/wave.py"
-        ]
-    },
     "codecs": {
         "summary": "Python codec",
         "rdepends": [
@@ -175,6 +166,7 @@
     "core": {
         "summary": "Python interpreter and core modules",
         "rprovides": [
+            "audio",
             "datetime",
             "fcntl",
             "image",
@@ -393,6 +385,7 @@
             "${libdir}/python${PYTHON_MAJMIN}/urllib",
             "${libdir}/python${PYTHON_MAJMIN}/urllib/parse.py",
             "${libdir}/python${PYTHON_MAJMIN}/warnings.py",
+            "${libdir}/python${PYTHON_MAJMIN}/wave.py",
             "${libdir}/python${PYTHON_MAJMIN}/weakref.py",
             "${libdir}/python${PYTHON_MAJMIN}/zipimport.py"
         ]
@@ -598,7 +591,6 @@
         "files": [],
         "rdepends": [
             "asyncio",
-            "audio",
             "codecs",
             "compile",
             "compression",
--=20
2.43.0

