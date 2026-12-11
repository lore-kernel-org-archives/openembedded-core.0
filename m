Received: from foss.arm.com (foss.arm.com [217.140.110.172])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.15258.1797004854380081479
 for <openembedded-core@lists.openembedded.org>;
 Fri, 11 Dec 2026 08:00:54 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@arm.com header.s=foss header.b=AJBLPiKA;
 spf=pass (domain: arm.com, ip: 217.140.110.172, mailfrom: ross.burton@arm.com)
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 477EB143D
	for <openembedded-core@lists.openembedded.org>; Fri, 11 Dec 2026 08:00:51 -0800 (PST)
Received: from cesw-amp-gbt-1s-m12830-04.lab.cambridge.arm.com (usa-sjc-imap-foss1.foss.arm.com [10.121.207.14])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id A29343F7B4
	for <openembedded-core@lists.openembedded.org>; Fri, 11 Dec 2026 08:00:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797004854; bh=dvwSmvc+oZLL7Sm/Pghq/1xvavb9SJTq0z+HpzHv60s=;
	h=From:To:Subject:Date:In-Reply-To:References:From;
	b=AJBLPiKAXdKgqWnAozhuGp+KnM9if7taylw8HaqJ8myBJO5AT5UVufSjTmTYVLd+t
	 h7mBS/IdcecP5xyUmJflJG6pdl8J9Jcp/o5nJgYS6F7e188j4qxVeWWo9uljCytqUe
	 gkoA/ZOxQaUK0X9eRdpcbW422bsqZrwz6o96BNsc=
From: Ross Burton <ross.burton@arm.com>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH 6/8] python3: merge -pickle into -core
Date: Fri, 11 Dec 2026 16:00:42 +0000
Message-ID: <20261211160044.1841909-7-ross.burton@arm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211160044.1841909-1-ross.burton@arm.com>
References: <20261211160044.1841909-1-ross.burton@arm.com>
MIME-Version: 1.0
X-ARM-No-Footer: NoDisclaimer
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 11 Dec 2026 16:00:58 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252661
Content-Type: text/plain; charset="utf-8"

Pickling objects is common, and pickle is used by a number of other
packages.

Signed-off-by: Ross Burton <ross.burton@arm.com>
---
 .../python/python3/python3-manifest.json      | 25 ++++++-------------
 1 file changed, 7 insertions(+), 18 deletions(-)

diff --git a/meta/recipes-devtools/python/python3/python3-manifest.json b=
/meta/recipes-devtools/python/python3/python3-manifest.json
index f1ea429103d..d7a1d2c65db 100644
--- a/meta/recipes-devtools/python/python3/python3-manifest.json
+++ b/meta/recipes-devtools/python/python3/python3-manifest.json
@@ -182,6 +182,7 @@
             "mime",
             "misc",
             "numbers",
+            "pickle",
             "pkgutil",
             "shell",
             "stringold",
@@ -224,6 +225,7 @@
             "${libdir}/python${PYTHON_MAJMIN}/_bootlocale.py",
             "${libdir}/python${PYTHON_MAJMIN}/_collections_abc.py",
             "${libdir}/python${PYTHON_MAJMIN}/_colorize.py",
+            "${libdir}/python${PYTHON_MAJMIN}/_compat_pickle.py",
             "${libdir}/python${PYTHON_MAJMIN}/_markupbase.py",
             "${libdir}/python${PYTHON_MAJMIN}/_missing_stdlib_info.py",
             "${libdir}/python${PYTHON_MAJMIN}/_opcode_metadata.py",
@@ -299,6 +301,7 @@
             "${libdir}/python${PYTHON_MAJMIN}/lib-dynload/_heapq.*.so",
             "${libdir}/python${PYTHON_MAJMIN}/lib-dynload/_math_integer.=
*.so",
             "${libdir}/python${PYTHON_MAJMIN}/lib-dynload/_opcode.*.so",
+            "${libdir}/python${PYTHON_MAJMIN}/lib-dynload/_pickle.*.so",
             "${libdir}/python${PYTHON_MAJMIN}/lib-dynload/_posixsubproce=
ss.*.so",
             "${libdir}/python${PYTHON_MAJMIN}/lib-dynload/_random.*.so",
             "${libdir}/python${PYTHON_MAJMIN}/lib-dynload/_socket.*.so",
@@ -335,6 +338,8 @@
             "${libdir}/python${PYTHON_MAJMIN}/pathlib/_local.py",
             "${libdir}/python${PYTHON_MAJMIN}/pathlib/_os.py",
             "${libdir}/python${PYTHON_MAJMIN}/pathlib/types.py",
+            "${libdir}/python${PYTHON_MAJMIN}/pickle.py",
+            "${libdir}/python${PYTHON_MAJMIN}/pickletools.py",
             "${libdir}/python${PYTHON_MAJMIN}/pkgutil.py",
             "${libdir}/python${PYTHON_MAJMIN}/platform.py",
             "${libdir}/python${PYTHON_MAJMIN}/posixpath.py",
@@ -351,6 +356,7 @@
             "${libdir}/python${PYTHON_MAJMIN}/rlcompleter.py",
             "${libdir}/python${PYTHON_MAJMIN}/runpy.py",
             "${libdir}/python${PYTHON_MAJMIN}/selectors.py",
+            "${libdir}/python${PYTHON_MAJMIN}/shelve.py",
             "${libdir}/python${PYTHON_MAJMIN}/shlex.py",
             "${libdir}/python${PYTHON_MAJMIN}/shutil.py",
             "${libdir}/python${PYTHON_MAJMIN}/signal.py",
@@ -570,7 +576,6 @@
         "rdepends": [
             "core",
             "netserver",
-            "pickle",
             "threading"
         ],
         "files": [
@@ -624,7 +629,6 @@
             "multiprocessing",
             "netclient",
             "netserver",
-            "pickle",
             "plistlib",
             "pprint",
             "profile",
@@ -655,7 +659,6 @@
             "json",
             "mmap",
             "netclient",
-            "pickle",
             "threading"
         ],
         "files": [
@@ -698,19 +701,6 @@
             "${libdir}/python${PYTHON_MAJMIN}/wsgiref/"
         ]
     },
-    "pickle": {
-        "summary": "Python serialisation/persistence support",
-        "rdepends": [
-            "core"
-        ],
-        "files": [
-            "${libdir}/python${PYTHON_MAJMIN}/_compat_pickle.py",
-            "${libdir}/python${PYTHON_MAJMIN}/lib-dynload/_pickle.*.so",
-            "${libdir}/python${PYTHON_MAJMIN}/pickle.py",
-            "${libdir}/python${PYTHON_MAJMIN}/pickletools.py",
-            "${libdir}/python${PYTHON_MAJMIN}/shelve.py"
-        ]
-    },
     "plistlib": {
         "summary": "Generate and parse Mac OS X .plist files",
         "rdepends": [
@@ -733,8 +723,7 @@
     "profile": {
         "summary": "Python basic performance profiling support",
         "rdepends": [
-            "core",
-            "pickle"
+            "core"
         ],
         "files": [
             "${libdir}/python${PYTHON_MAJMIN}/cProfile.py",
--=20
2.43.0

