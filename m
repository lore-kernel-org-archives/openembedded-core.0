Received: from foss.arm.com (foss.arm.com [217.140.110.172])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.15127.1797004853031830015
 for <openembedded-core@lists.openembedded.org>;
 Fri, 11 Dec 2026 08:00:53 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@arm.com header.s=foss header.b=mOUt8wiQ;
 spf=pass (domain: arm.com, ip: 217.140.110.172, mailfrom: ross.burton@arm.com)
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id DE29E143D
	for <openembedded-core@lists.openembedded.org>; Fri, 11 Dec 2026 08:00:49 -0800 (PST)
Received: from cesw-amp-gbt-1s-m12830-04.lab.cambridge.arm.com (usa-sjc-imap-foss1.foss.arm.com [10.121.207.14])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id 444683F7B4
	for <openembedded-core@lists.openembedded.org>; Fri, 11 Dec 2026 08:00:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797004852; bh=b9tPPldKe2dk6GdaWZ6ZKe7c49GXP0HGDFCyykgOD04=;
	h=From:To:Subject:Date:In-Reply-To:References:From;
	b=mOUt8wiQ3j+gr/IfxDJsR4uUfWZu7zeqc6qlznS2khlfgnS36iWmlZGdba7VcmS/D
	 42JwTaUGvCnxKbMq5kZwW7EVAdaBDIBjVktkhP9+l0ziiiX8E1OjBx36TO/QpL/Sgb
	 UDPoII95y6TYbLa7ktHBy4ONShVRSAwM7wVrSeDc=
From: Ross Burton <ross.burton@arm.com>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH 4/8] python3: merge -unixadmin into -core
Date: Fri, 11 Dec 2026 16:00:40 +0000
Message-ID: <20261211160044.1841909-5-ross.burton@arm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211160044.1841909-1-ross.burton@arm.com>
References: <20261211160044.1841909-1-ross.burton@arm.com>
MIME-Version: 1.0
X-ARM-No-Footer: NoDisclaimer
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 11 Dec 2026 16:00:57 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252659
Content-Type: text/plain; charset="utf-8"

The -unixadmin package just contains getpass, which is tiny. Move into
core.

Signed-off-by: Ross Burton <ross.burton@arm.com>
---
 .../python/python3/python3-manifest.json           | 14 +++-----------
 1 file changed, 3 insertions(+), 11 deletions(-)

diff --git a/meta/recipes-devtools/python/python3/python3-manifest.json b=
/meta/recipes-devtools/python/python3/python3-manifest.json
index 090f9a26046..21b3830d801 100644
--- a/meta/recipes-devtools/python/python3/python3-manifest.json
+++ b/meta/recipes-devtools/python/python3/python3-manifest.json
@@ -184,7 +184,8 @@
             "numbers",
             "pkgutil",
             "stringold",
-            "terminal"
+            "terminal",
+            "unixadmin"
         ],
         "rdepends": [],
         "skip_depends": {
@@ -273,6 +274,7 @@
             "${libdir}/python${PYTHON_MAJMIN}/functools.py",
             "${libdir}/python${PYTHON_MAJMIN}/genericpath.py",
             "${libdir}/python${PYTHON_MAJMIN}/getopt.py",
+            "${libdir}/python${PYTHON_MAJMIN}/getpass.py",
             "${libdir}/python${PYTHON_MAJMIN}/gettext.py",
             "${libdir}/python${PYTHON_MAJMIN}/glob.py",
             "${libdir}/python${PYTHON_MAJMIN}/graphlib.py",
@@ -636,7 +638,6 @@
             "tomllib",
             "turtle",
             "unittest",
-            "unixadmin",
             "venv",
             "xml",
             "xmlrpc",
@@ -861,15 +862,6 @@
             "${libdir}/python${PYTHON_MAJMIN}/unittest/"
         ]
     },
-    "unixadmin": {
-        "summary": "Python Unix administration support",
-        "rdepends": [
-            "core"
-        ],
-        "files": [
-            "${libdir}/python${PYTHON_MAJMIN}/getpass.py"
-        ]
-    },
     "venv": {
         "summary": "Provides support for creating lightweight virtual en=
vironments with their own site directories, optionally isolated from syst=
em site directories.",
         "rdepends": [
--=20
2.43.0

