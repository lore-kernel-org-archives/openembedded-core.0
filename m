Received: from foss.arm.com (foss.arm.com [217.140.110.172])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.15255.1797004850949430453
 for <openembedded-core@lists.openembedded.org>;
 Fri, 11 Dec 2026 08:00:51 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@arm.com header.s=foss header.b=G+np7KK4;
 spf=pass (domain: arm.com, ip: 217.140.110.172, mailfrom: ross.burton@arm.com)
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id CF3BA15A1
	for <openembedded-core@lists.openembedded.org>; Fri, 11 Dec 2026 08:00:47 -0800 (PST)
Received: from cesw-amp-gbt-1s-m12830-04.lab.cambridge.arm.com (usa-sjc-imap-foss1.foss.arm.com [10.121.207.14])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id 34B7A3F7B4
	for <openembedded-core@lists.openembedded.org>; Fri, 11 Dec 2026 08:00:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797004850; bh=QulaMZ6biKIIZ9cdhse48DQyT0SBNn7yMjdN2hKMRzY=;
	h=From:To:Subject:Date:In-Reply-To:References:From;
	b=G+np7KK4QjpwA1uOhro4/xTjCmjNidZWRckl5JCmVUAghMdStuXqHzaJCV0fpsTok
	 hArqc6LHOuYvKqCeGTPFjzBDb76AaejKukvsInqnP+byZ0mi+NZEPU84vFgivSl7zA
	 ekENL7ooKP3eEPqUEB6RtJqb66LLzCeK09oIeqH0=
From: Ross Burton <ross.burton@arm.com>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH 1/8] python3: fix sorting order in the manifest
Date: Fri, 11 Dec 2026 16:00:37 +0000
Message-ID: <20261211160044.1841909-2-ross.burton@arm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211160044.1841909-1-ross.burton@arm.com>
References: <20261211160044.1841909-1-ross.burton@arm.com>
MIME-Version: 1.0
X-ARM-No-Footer: NoDisclaimer
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 11 Dec 2026 16:00:59 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252656
Content-Type: text/plain; charset="utf-8"

Some entries were in the wrong place which meant a manifest refresh
wanted to reorder them.

Signed-off-by: Ross Burton <ross.burton@arm.com>
---
 meta/recipes-devtools/python/python3/python3-manifest.json | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/meta/recipes-devtools/python/python3/python3-manifest.json b=
/meta/recipes-devtools/python/python3/python3-manifest.json
index b1c24ad24c0..d0b1c7eca7e 100644
--- a/meta/recipes-devtools/python/python3/python3-manifest.json
+++ b/meta/recipes-devtools/python/python3/python3-manifest.json
@@ -246,6 +246,7 @@
             "${libdir}/python${PYTHON_MAJMIN}/codeop.py",
             "${libdir}/python${PYTHON_MAJMIN}/collections",
             "${libdir}/python${PYTHON_MAJMIN}/collections/abc.py",
+            "${libdir}/python${PYTHON_MAJMIN}/config*/*[!.a]",
             "${libdir}/python${PYTHON_MAJMIN}/configparser.py",
             "${libdir}/python${PYTHON_MAJMIN}/contextlib.py",
             "${libdir}/python${PYTHON_MAJMIN}/contextvars.py",
@@ -372,8 +373,7 @@
             "${libdir}/python${PYTHON_MAJMIN}/urllib/parse.py",
             "${libdir}/python${PYTHON_MAJMIN}/warnings.py",
             "${libdir}/python${PYTHON_MAJMIN}/weakref.py",
-            "${libdir}/python${PYTHON_MAJMIN}/zipimport.py",
-            "${libdir}/python${PYTHON_MAJMIN}/config*/*[!.a]"
+            "${libdir}/python${PYTHON_MAJMIN}/zipimport.py"
         ]
     },
     "crypt": {
--=20
2.43.0

