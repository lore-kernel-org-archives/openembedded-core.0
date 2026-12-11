Received: from foss.arm.com (foss.arm.com [217.140.110.172])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.15128.1797004853864742901
 for <openembedded-core@lists.openembedded.org>;
 Fri, 11 Dec 2026 08:00:54 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@arm.com header.s=foss header.b=IiB/CAb7;
 spf=pass (domain: arm.com, ip: 217.140.110.172, mailfrom: ross.burton@arm.com)
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 9557E143D
	for <openembedded-core@lists.openembedded.org>; Fri, 11 Dec 2026 08:00:50 -0800 (PST)
Received: from cesw-amp-gbt-1s-m12830-04.lab.cambridge.arm.com (usa-sjc-imap-foss1.foss.arm.com [10.121.207.14])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id EC9123F7B4
	for <openembedded-core@lists.openembedded.org>; Fri, 11 Dec 2026 08:00:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797004853; bh=0m+fXU9LWdPlioSwuUT5q8cR37df7jeVds5tsO1jUB0=;
	h=From:To:Subject:Date:In-Reply-To:References:From;
	b=IiB/CAb7uey0gP49OB0xeVkeikH1YW7KWni9Ur4uLYCWnoXuMp5rBwtqOuqoxjsXD
	 +km39NMRAKLmOHqfmmWHl7px8ZwvhA6MmYupplq2+DFWUKPBQma59WXISnjs4KApeS
	 QDLpfx4zw7NaqcW2iBFemtRaFnCRTu12NUl5qrWA=
From: Ross Burton <ross.burton@arm.com>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH 5/8] python3: merge -shell into -core
Date: Fri, 11 Dec 2026 16:00:41 +0000
Message-ID: <20261211160044.1841909-6-ross.burton@arm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211160044.1841909-1-ross.burton@arm.com>
References: <20261211160044.1841909-1-ross.burton@arm.com>
MIME-Version: 1.0
X-ARM-No-Footer: NoDisclaimer
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 11 Dec 2026 16:00:58 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252660
Content-Type: text/plain; charset="utf-8"

The shell package contains just cmd.py and shlex.py, and are depended on
by five other packages.

Signed-off-by: Ross Burton <ross.burton@arm.com>
---
 .../python/python3/python3-manifest.json      | 24 +++++--------------
 1 file changed, 6 insertions(+), 18 deletions(-)

diff --git a/meta/recipes-devtools/python/python3/python3-manifest.json b=
/meta/recipes-devtools/python/python3/python3-manifest.json
index 21b3830d801..f1ea429103d 100644
--- a/meta/recipes-devtools/python/python3/python3-manifest.json
+++ b/meta/recipes-devtools/python/python3/python3-manifest.json
@@ -183,6 +183,7 @@
             "misc",
             "numbers",
             "pkgutil",
+            "shell",
             "stringold",
             "terminal",
             "unixadmin"
@@ -247,6 +248,7 @@
             "${libdir}/python${PYTHON_MAJMIN}/bisect.py",
             "${libdir}/python${PYTHON_MAJMIN}/build-details.json",
             "${libdir}/python${PYTHON_MAJMIN}/calendar.py",
+            "${libdir}/python${PYTHON_MAJMIN}/cmd.py",
             "${libdir}/python${PYTHON_MAJMIN}/code.py",
             "${libdir}/python${PYTHON_MAJMIN}/codecs.py",
             "${libdir}/python${PYTHON_MAJMIN}/codeop.py",
@@ -349,6 +351,7 @@
             "${libdir}/python${PYTHON_MAJMIN}/rlcompleter.py",
             "${libdir}/python${PYTHON_MAJMIN}/runpy.py",
             "${libdir}/python${PYTHON_MAJMIN}/selectors.py",
+            "${libdir}/python${PYTHON_MAJMIN}/shlex.py",
             "${libdir}/python${PYTHON_MAJMIN}/shutil.py",
             "${libdir}/python${PYTHON_MAJMIN}/signal.py",
             "${libdir}/python${PYTHON_MAJMIN}/site-packages/",
@@ -442,8 +445,7 @@
             "core",
             "json",
             "logging",
-            "pprint",
-            "shell"
+            "pprint"
         ],
         "files": [
             "${libdir}/python${PYTHON_MAJMIN}/bdb.py",
@@ -491,7 +493,6 @@
             "json",
             "logging",
             "pprint",
-            "shell",
             "unittest"
         ],
         "files": [
@@ -629,7 +630,6 @@
             "profile",
             "pydoc",
             "resource",
-            "shell",
             "sqlite3",
             "statistics",
             "syslog",
@@ -670,8 +670,7 @@
             "compression",
             "core",
             "crypt",
-            "email",
-            "shell"
+            "email"
         ],
         "files": [
             "${libdir}/python${PYTHON_MAJMIN}/ftplib.py",
@@ -769,16 +768,6 @@
             "${libdir}/python${PYTHON_MAJMIN}/lib-dynload/resource.*.so"
         ]
     },
-    "shell": {
-        "summary": "Python shell-like functionality",
-        "rdepends": [
-            "core"
-        ],
-        "files": [
-            "${libdir}/python${PYTHON_MAJMIN}/cmd.py",
-            "${libdir}/python${PYTHON_MAJMIN}/shlex.py"
-        ]
-    },
     "sqlite3": {
         "summary": "Python Sqlite3 database support",
         "rdepends": [
@@ -867,8 +856,7 @@
         "rdepends": [
             "compression",
             "core",
-            "logging",
-            "shell"
+            "logging"
         ],
         "files": [
             "${bindir}/pyvenv*",
--=20
2.43.0

