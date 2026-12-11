Received: from foss.arm.com (foss.arm.com [217.140.110.172])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.15126.1797004852376924976
 for <openembedded-core@lists.openembedded.org>;
 Fri, 11 Dec 2026 08:00:52 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@arm.com header.s=foss header.b=vTC5j0ep;
 spf=pass (domain: arm.com, ip: 217.140.110.172, mailfrom: ross.burton@arm.com)
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 3B75615A1
	for <openembedded-core@lists.openembedded.org>; Fri, 11 Dec 2026 08:00:49 -0800 (PST)
Received: from cesw-amp-gbt-1s-m12830-04.lab.cambridge.arm.com (usa-sjc-imap-foss1.foss.arm.com [10.121.207.14])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id 906063F7B4
	for <openembedded-core@lists.openembedded.org>; Fri, 11 Dec 2026 08:00:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797004851; bh=/I3sbbRebMJEo0yRhSz5fTpIHCN8O9vKjlb3tJBM19s=;
	h=From:To:Subject:Date:In-Reply-To:References:From;
	b=vTC5j0ep76ffCECFUOeMUFRQsLVdPaCWTGNAi+rA4fr5/ouEAUv/8mOu8TzwFTBwb
	 dCD5Z3pD6APMrEh2Ax6vT4AyyeqZFFpzFifpF/famKetM61p2WtLx6v+BcOXAnp11k
	 K0W0C/XMmEzBF7OrprSfabI7rZUrEv4Kmu3BU5uQ=
From: Ross Burton <ross.burton@arm.com>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH 3/8] python3: merge -terminal into -core
Date: Fri, 11 Dec 2026 16:00:39 +0000
Message-ID: <20261211160044.1841909-4-ross.burton@arm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211160044.1841909-1-ross.burton@arm.com>
References: <20261211160044.1841909-1-ross.burton@arm.com>
MIME-Version: 1.0
X-ARM-No-Footer: NoDisclaimer
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 11 Dec 2026 16:00:57 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252658
Content-Type: text/plain; charset="utf-8"

The -terminal package is tiny (pty.py and tty.py), just move the files
into core.

Signed-off-by: Ross Burton <ross.burton@arm.com>
---
 .../python/python3/python3-manifest.json         | 16 ++++------------
 1 file changed, 4 insertions(+), 12 deletions(-)

diff --git a/meta/recipes-devtools/python/python3/python3-manifest.json b=
/meta/recipes-devtools/python/python3/python3-manifest.json
index 02fd017d0c2..090f9a26046 100644
--- a/meta/recipes-devtools/python/python3/python3-manifest.json
+++ b/meta/recipes-devtools/python/python3/python3-manifest.json
@@ -183,7 +183,8 @@
             "misc",
             "numbers",
             "pkgutil",
-            "stringold"
+            "stringold",
+            "terminal"
         ],
         "rdepends": [],
         "skip_depends": {
@@ -333,6 +334,7 @@
             "${libdir}/python${PYTHON_MAJMIN}/pkgutil.py",
             "${libdir}/python${PYTHON_MAJMIN}/platform.py",
             "${libdir}/python${PYTHON_MAJMIN}/posixpath.py",
+            "${libdir}/python${PYTHON_MAJMIN}/pty.py",
             "${libdir}/python${PYTHON_MAJMIN}/pyclbr.py",
             "${libdir}/python${PYTHON_MAJMIN}/quopri.py",
             "${libdir}/python${PYTHON_MAJMIN}/random.py",
@@ -372,6 +374,7 @@
             "${libdir}/python${PYTHON_MAJMIN}/token.py",
             "${libdir}/python${PYTHON_MAJMIN}/tokenize.py",
             "${libdir}/python${PYTHON_MAJMIN}/traceback.py",
+            "${libdir}/python${PYTHON_MAJMIN}/tty.py",
             "${libdir}/python${PYTHON_MAJMIN}/types.py",
             "${libdir}/python${PYTHON_MAJMIN}/typing.py",
             "${libdir}/python${PYTHON_MAJMIN}/urllib",
@@ -628,7 +631,6 @@
             "sqlite3",
             "statistics",
             "syslog",
-            "terminal",
             "threading",
             "tkinter",
             "tomllib",
@@ -805,16 +807,6 @@
             "${libdir}/python${PYTHON_MAJMIN}/lib-dynload/syslog.*.so"
         ]
     },
-    "terminal": {
-        "summary": "Python terminal controlling support",
-        "rdepends": [
-            "core"
-        ],
-        "files": [
-            "${libdir}/python${PYTHON_MAJMIN}/pty.py",
-            "${libdir}/python${PYTHON_MAJMIN}/tty.py"
-        ]
-    },
     "threading": {
         "summary": "Python threading & synchronization support",
         "rdepends": [
--=20
2.43.0

