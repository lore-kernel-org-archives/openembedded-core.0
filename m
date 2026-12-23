Received: from mout-p-201.mailbox.org (mout-p-201.mailbox.org [80.241.56.171])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.1307.1798063903923385783
 for <openembedded-core@lists.openembedded.org>;
 Wed, 23 Dec 2026 14:11:44 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@mailbox.org header.s=mail20150812 header.b=c3O5Yncc;
 spf=pass (domain: mailbox.org, ip: 80.241.56.171, mailfrom: marek.vasut@mailbox.org)
Received: from smtp202.mailbox.org (smtp202.mailbox.org [IPv6:2001:67c:2050:b231:465::202])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-201.mailbox.org (Postfix) with ESMTPS id 4jvmRw1wnkzMly7;
	Wed, 23 Dec 2026 23:11:40 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1798063900;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=cUqOynbqPSPec/Uy/veHsQ63q5IGuaFt0wMjOAR9A6o=;
	b=c3O5Yncc3G/L8CNiIVHeqUCXxn8ByXKj4aQoVgzTqc7pfkCBZCRSYIFeIPj/piucUB4YsD
	e40g97SVH+QALU2RrqKvZSaa9ZMrkzhOVuaSGSH2xgEFHDAI8W2Dsz4yRlDf1s/9OdqjKI
	2E/rwgQHEGwvNjPFrTvrKcFm9WJuJaCwA+Ooh+6pNUlnqom9n71aItRqgiJsR2Fb38UWuK
	7qxiXMfljZkSY/oOqqlFXKinX6gV1CuJ0u8fIncdk/sNViBlgeMGMf8byQwxR90rv6Olc8
	7iiBGBmOxvmqRrwSv52r2cplYAup4nBEqb9ZsUsIJ8Xjj+fiFvk4yFV5KwL8mg==
From: Marek Vasut <marek.vasut@mailbox.org>
To: openembedded-core@lists.openembedded.org
Cc: Marek Vasut <marek.vasut@mailbox.org>,
	Alexander Kanavin <alex@linutronix.de>,
	Daniel Turull <daniel.turull@ericsson.com>,
	Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>,
	Richard Purdie <richard.purdie@linuxfoundation.org>
Subject: [PATCH v2] lib/oe/patch: Restore Upstream-Status regex into qa.py
Date: Wed, 23 Dec 2026 23:11:30 +0100
Message-ID: <20261223221138.350880-1-marek.vasut@mailbox.org>
X-Mailer: git-send-email 2.53.0
MIME-Version: 1.0
X-MBO-RS-ID: 3e8802fb5bc95a4ec34
X-MBO-RS-META: y39bdg5dubqd1tn7b18ua86gxx3aphp9
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 23 Dec 2026 22:11:45 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253635
Content-Type: text/plain; charset="utf-8"

Since oe-core 279710f9c137 ("lib/oe/patch: add get_upstream_status()"),
patchreview.py depends on bitbake, which for such a trivial tool is a
large new dependency. This dependency is unnecessary, instead move
get_upstream_status() into qa.py alongside check_upstream_status(),
and update patch selftest to invoke the function from qa namespace.
Now patchreview.py works as pure oe-core tool again.

Fixes: 279710f9c137 ("lib/oe/patch: add get_upstream_status()")
Signed-off-by: Marek Vasut <marek.vasut@mailbox.org>
---
Cc: Alexander Kanavin <alex@linutronix.de>
Cc: Daniel Turull <daniel.turull@ericsson.com>
Cc: Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
Cc: Richard Purdie <richard.purdie@linuxfoundation.org>
---
V2: Move get_upstream_status() into qa.py , update selftest accordingly
---
 meta/lib/oe/patch.py                        | 11 -----------
 meta/lib/oe/qa.py                           | 16 +++++++++++++---
 meta/lib/oeqa/selftest/cases/oelib/patch.py |  8 ++++----
 3 files changed, 17 insertions(+), 18 deletions(-)

diff --git a/meta/lib/oe/patch.py b/meta/lib/oe/patch.py
index 23912f510ac..b41d5c340d2 100644
--- a/meta/lib/oe/patch.py
+++ b/meta/lib/oe/patch.py
@@ -927,17 +927,6 @@ def patch_path(url, fetch, unpackdir, expand=3DTrue)=
:
=20
     return local
=20
-UPSTREAM_STATUS_RE =3D re.compile(r"^Upstream-Status: (Pending|Submitted=
|Denied|Inappropriate|Backport|Inactive-Upstream)( .+)?$", re.MULTILINE)
-
-def get_upstream_status(patch_file):
-    """Return (status, detail) from the Upstream-Status of a patch, or N=
one"""
-
-    with open(patch_file, encoding=3D'utf-8', errors=3D'ignore') as f:
-        for line in f:
-            match =3D UPSTREAM_STATUS_RE.match(line)
-            if match:
-                return match.group(1), (match.group(2) or "").strip()
-
 def src_patches(d, all=3DFalse, expand=3DTrue):
     unpackdir =3D d.getVar('UNPACKDIR')
     fetch =3D bb.fetch.Fetch([], d)
diff --git a/meta/lib/oe/qa.py b/meta/lib/oe/qa.py
index f8760357070..477782a3c8d 100644
--- a/meta/lib/oe/qa.py
+++ b/meta/lib/oe/qa.py
@@ -6,6 +6,7 @@
=20
 import ast
 import os, struct, mmap
+import re
=20
 class NotELFFileError(Exception):
     pass
@@ -223,11 +224,20 @@ def exit_with_message_if_errors(message, d):
 def exit_if_errors(d):
     exit_with_message_if_errors("Fatal QA errors were found, failing tas=
k.", d)
=20
+UPSTREAM_STATUS_RE =3D re.compile(r"^Upstream-Status: (Pending|Submitted=
|Denied|Inappropriate|Backport|Inactive-Upstream)( .+)?$", re.MULTILINE)
+
+def get_upstream_status(fullpath):
+    """Return (status, detail) from the Upstream-Status of a patch, or N=
one"""
+
+    with open(fullpath, encoding=3D'utf-8', errors=3D'ignore') as f:
+        for line in f:
+            match =3D UPSTREAM_STATUS_RE.match(line)
+            if match:
+                return match.group(1), (match.group(2) or "").strip()
+
 def check_upstream_status(fullpath):
-    import re
-    import oe.patch
     kinda_status_re =3D re.compile(r"^.*upstream.*status.*$", re.IGNOREC=
ASE | re.MULTILINE)
-    strict_status_re =3D oe.patch.UPSTREAM_STATUS_RE
+    strict_status_re =3D UPSTREAM_STATUS_RE
     guidelines =3D "https://docs.yoctoproject.org/contributor-guide/reci=
pe-style-guide.html#patch-upstream-status"
=20
     with open(fullpath, encoding=3D'utf-8', errors=3D'ignore') as f:
diff --git a/meta/lib/oeqa/selftest/cases/oelib/patch.py b/meta/lib/oeqa/=
selftest/cases/oelib/patch.py
index ffeb3e342e0..ac0a0a3f7ab 100644
--- a/meta/lib/oeqa/selftest/cases/oelib/patch.py
+++ b/meta/lib/oeqa/selftest/cases/oelib/patch.py
@@ -13,7 +13,7 @@ from unittest.case import TestCase
 from unittest.mock import patch
=20
 import oe.patch
-
+import oe.qa
=20
 class PatchTestDataStore:
     def __init__(self, workdir):
@@ -76,13 +76,13 @@ class TestUpstreamStatus(TestCase):
=20
     def test_get_upstream_status(self):
         self.assertEqual(
-            oe.patch.get_upstream_status(self.write("Upstream-Status: Ba=
ckport [https://example.com/c/1]")),
+            oe.qa.get_upstream_status(self.write("Upstream-Status: Backp=
ort [https://example.com/c/1]")),
             ("Backport", "[https://example.com/c/1]"))
         self.assertEqual(
-            oe.patch.get_upstream_status(self.write("Upstream-Status: Ba=
ckport")),
+            oe.qa.get_upstream_status(self.write("Upstream-Status: Backp=
ort")),
             ("Backport", ""))
         self.assertIsNone(
-            oe.patch.get_upstream_status(self.write("Signed-off-by: OE T=
est <oe-test@example.com>")))
+            oe.qa.get_upstream_status(self.write("Signed-off-by: OE Test=
 <oe-test@example.com>")))
=20
=20
 class TestPatchTree(TestCase):
--=20
2.53.0

