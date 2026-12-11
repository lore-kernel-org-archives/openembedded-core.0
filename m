Received: from foss.arm.com (foss.arm.com [217.140.110.172])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.15257.1797004852124809033
 for <openembedded-core@lists.openembedded.org>;
 Fri, 11 Dec 2026 08:00:52 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@arm.com header.s=foss header.b=U3dF5pHr;
 spf=pass (domain: arm.com, ip: 217.140.110.172, mailfrom: ross.burton@arm.com)
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 83C33143D
	for <openembedded-core@lists.openembedded.org>; Fri, 11 Dec 2026 08:00:48 -0800 (PST)
Received: from cesw-amp-gbt-1s-m12830-04.lab.cambridge.arm.com (usa-sjc-imap-foss1.foss.arm.com [10.121.207.14])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id DCC0C3F7B4
	for <openembedded-core@lists.openembedded.org>; Fri, 11 Dec 2026 08:00:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797004851; bh=xAzB8Enva77gb5/+sj9vDtQbba1ONeDyeN/twdzslBk=;
	h=From:To:Subject:Date:In-Reply-To:References:From;
	b=U3dF5pHroWsfoV3e7oGfvRiLTOf+vlFm5aFw6C2NxSo4If/W5vWST23mDEAQTWK4N
	 TXgt20NituGwyZvw8wUqvjIsIEcF3DBH01gNO73tgB+u6uL6gbamt/nM0B82ycyslY
	 4QntMm1SODvcoX0zGKrIBIO6qORBGULlbMeQX1+U=
From: Ross Burton <ross.burton@arm.com>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH 2/8] python3: merge datetime into core
Date: Fri, 11 Dec 2026 16:00:38 +0000
Message-ID: <20261211160044.1841909-3-ross.burton@arm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211160044.1841909-1-ross.burton@arm.com>
References: <20261211160044.1841909-1-ross.burton@arm.com>
MIME-Version: 1.0
X-ARM-No-Footer: NoDisclaimer
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 11 Dec 2026 16:00:57 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252657
Content-Type: text/plain; charset="utf-8"

The datetime module is pretty core, and is used by either other packages
in the manifest so typically gets pulled in anyway.

Signed-off-by: Ross Burton <ross.burton@arm.com>
---
 .../python/python3/python3-manifest.json      | 31 +++++--------------
 1 file changed, 8 insertions(+), 23 deletions(-)

diff --git a/meta/recipes-devtools/python/python3/python3-manifest.json b=
/meta/recipes-devtools/python/python3/python3-manifest.json
index d0b1c7eca7e..02fd017d0c2 100644
--- a/meta/recipes-devtools/python/python3/python3-manifest.json
+++ b/meta/recipes-devtools/python/python3/python3-manifest.json
@@ -175,6 +175,7 @@
     "core": {
         "summary": "Python interpreter and core modules",
         "rprovides": [
+            "datetime",
             "fcntl",
             "io",
             "math",
@@ -225,12 +226,14 @@
             "${libdir}/python${PYTHON_MAJMIN}/_opcode_metadata.py",
             "${libdir}/python${PYTHON_MAJMIN}/_py_abc.py",
             "${libdir}/python${PYTHON_MAJMIN}/_py_warnings.py",
+            "${libdir}/python${PYTHON_MAJMIN}/_pydatetime.py",
             "${libdir}/python${PYTHON_MAJMIN}/_pydecimal.py",
             "${libdir}/python${PYTHON_MAJMIN}/_pyio.py",
             "${libdir}/python${PYTHON_MAJMIN}/_pylong.py",
             "${libdir}/python${PYTHON_MAJMIN}/_pyrepl",
             "${libdir}/python${PYTHON_MAJMIN}/_pyrepl/pager.py",
             "${libdir}/python${PYTHON_MAJMIN}/_sitebuiltins.py",
+            "${libdir}/python${PYTHON_MAJMIN}/_strptime.py",
             "${libdir}/python${PYTHON_MAJMIN}/_sysconfig_vars*.json",
             "${libdir}/python${PYTHON_MAJMIN}/_sysconfigdata*.py",
             "${libdir}/python${PYTHON_MAJMIN}/_weakrefset.py",
@@ -241,6 +244,7 @@
             "${libdir}/python${PYTHON_MAJMIN}/base64.py",
             "${libdir}/python${PYTHON_MAJMIN}/bisect.py",
             "${libdir}/python${PYTHON_MAJMIN}/build-details.json",
+            "${libdir}/python${PYTHON_MAJMIN}/calendar.py",
             "${libdir}/python${PYTHON_MAJMIN}/code.py",
             "${libdir}/python${PYTHON_MAJMIN}/codecs.py",
             "${libdir}/python${PYTHON_MAJMIN}/codeop.py",
@@ -254,6 +258,7 @@
             "${libdir}/python${PYTHON_MAJMIN}/copyreg.py",
             "${libdir}/python${PYTHON_MAJMIN}/csv.py",
             "${libdir}/python${PYTHON_MAJMIN}/dataclasses.py",
+            "${libdir}/python${PYTHON_MAJMIN}/datetime.py",
             "${libdir}/python${PYTHON_MAJMIN}/decimal.py",
             "${libdir}/python${PYTHON_MAJMIN}/dis.py",
             "${libdir}/python${PYTHON_MAJMIN}/encodings",
@@ -414,18 +419,6 @@
             "${libdir}/python${PYTHON_MAJMIN}/lib-dynload/_curses_panel.=
*.so"
         ]
     },
-    "datetime": {
-        "summary": "Python calendar and time support",
-        "rdepends": [
-            "core"
-        ],
-        "files": [
-            "${libdir}/python${PYTHON_MAJMIN}/_pydatetime.py",
-            "${libdir}/python${PYTHON_MAJMIN}/_strptime.py",
-            "${libdir}/python${PYTHON_MAJMIN}/calendar.py",
-            "${libdir}/python${PYTHON_MAJMIN}/datetime.py"
-        ]
-    },
     "db": {
         "summary": "Python file-based database support",
         "rdepends": [
@@ -503,8 +496,7 @@
     "email": {
         "summary": "Python email support",
         "rdepends": [
-            "core",
-            "datetime"
+            "core"
         ],
         "files": [
             "${libdir}/python${PYTHON_MAJMIN}/email",
@@ -583,7 +575,6 @@
         "summary": "Python mailbox format support",
         "rdepends": [
             "core",
-            "datetime",
             "email"
         ],
         "files": [
@@ -611,7 +602,6 @@
             "crypt",
             "ctypes",
             "curses",
-            "datetime",
             "db",
             "debugger",
             "difflib",
@@ -677,7 +667,6 @@
             "compression",
             "core",
             "crypt",
-            "datetime",
             "email",
             "shell"
         ],
@@ -724,7 +713,6 @@
         "summary": "Generate and parse Mac OS X .plist files",
         "rdepends": [
             "core",
-            "datetime",
             "xml"
         ],
         "files": [
@@ -791,8 +779,7 @@
     "sqlite3": {
         "summary": "Python Sqlite3 database support",
         "rdepends": [
-            "core",
-            "datetime"
+            "core"
         ],
         "files": [
             "${libdir}/python${PYTHON_MAJMIN}/lib-dynload/_sqlite3.*.so"=
,
@@ -920,7 +907,6 @@
         "rdepends": [
             "compression",
             "core",
-            "datetime",
             "email",
             "html",
             "netclient",
@@ -945,8 +931,7 @@
     "zoneinfo": {
         "summary": "IANA time zone support",
         "rdepends": [
-            "core",
-            "datetime"
+            "core"
         ],
         "files": [
             "${libdir}/python${PYTHON_MAJMIN}/lib-dynload/_zoneinfo.*.so=
",
--=20
2.43.0

