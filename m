Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.12184.1796996820403153732
 for <openembedded-core@lists.openembedded.org>;
 Fri, 11 Dec 2026 05:47:00 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@kernel.org header.s=k20260515 header.b=oqkRKgWn;
 spf=pass (domain: kernel.org, ip: 172.234.252.31, mailfrom: devnull+daniel.turull.ericsson.com@kernel.org)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id C6B03439AB;
	Fri, 11 Dec 2026 13:46:59 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796996819;
	b=MZkYmEx0HFIYO0OBHA5eY9nSe4cbVBS7vPIlBqJoQXDsEqgccSV1zQPDH+Mr3O2+eawY
	 VrcWOJ5NUWtXYNZI/0pLNxKArc5Ffe6C1PFgiegaRtltJ8jJ7ePFZulTz5HF9M96lSBCN
	 r5oaD9EE2x8KfRBlX5YP6eElFzCwv75p+yaJAaEhTaoXjLdchhdjLtb8lCQ2d/7X239iD
	 KtzMLgNJvgFADOVDOGbdLvlDtCDvzCWTijI/3GmcXRoVMI4lHPW33z8e9Zr5r45e++8gF
	 yR/N8srVNJUzbzuSLK5+dydcLRwo5PFIi487DUwiK5GZjT9YteFX3DanZCB17TUUXSA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796996819;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=7mv9eXfvxizeAP8VXzf14aoqUtfko/gdnezMKkgsDe4=;
	b=fcSPzKSVM4gKF9/PR5f1dNHPr4S/x5CBlvVMtoGffsGdPfwm39fXuYPSAABQ6v8NfOwu
	 NpfR+X8ELeEBoxY6/qKFSXyeBQMffKABNCNNap8r2gOU/TKTF+5zpAqL+3QutHejNcfFH
	 16WhRBx/WdMP0mVWn+fgASdicGARq6hADPRbx5P39rontMEcEn6VqJISYpofxohf1kwAI
	 VNfg9cMyzkcDEan5IZQ3R/Y9tnVpIfS4EvlbvBMLBcdZZJJLmtUPig31+SI1IZ00Hv+mY
	 HhfN1lbEjlI0hHEv2rs3dGs6UTdeQP93h0KeoJComDVsL5OS+IARRRgL6UcYdMYbpiA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E31BF1F0092B;
	Fri, 11 Dec 2026 13:46:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796996819;
	bh=7mv9eXfvxizeAP8VXzf14aoqUtfko/gdnezMKkgsDe4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=oqkRKgWnScpkqmIF1UgNzggQjVlA6mowZIoVwhqqLN5IRsPnXytW+yzAlSw7DnsVQ
	 p6jd9R0IQb/1uDFw+c4E1p0dept6RmT5AeYkFZ5bjfuZr0R9hTJ3IMkvmaCcXHhxIz
	 1+9BLgjvStw1dP8dbUK0wjbTCWvgx+a2n36J0n7DmTKzq5+M5gUmwzBbwwjwJJW630
	 uCT6D4flJZVed5RatKKWYHE4N3jagwO50ALJ9SFyAKBD/6eFgKbv1CgAEfYUy78QPT
	 o1uKgOMZIuFfD5Kvhwg4PdCIye6gNRckpfqNmY8zuq/hrxxoRXOCModGCqFXWAA/in
	 WJVSUCsRkEKbg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6F76D52852;
	Fri, 11 Dec 2026 13:46:58 +0000 (UTC)
From: Daniel Turull via B4 Relay <devnull+daniel.turull.ericsson.com@kernel.org>
Date: Fri, 11 Dec 2026 13:46:42 +0000
Subject: [PATCH 1/2] lib/oe/patch: add get_upstream_status()
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261211-spdx-upstream-v1-1-73b9255b3213@ericsson.com>
References: <20261211-spdx-upstream-v1-0-73b9255b3213@ericsson.com>
In-Reply-To: <20261211-spdx-upstream-v1-0-73b9255b3213@ericsson.com>
To: JPEWhacker@gmail.com, openembedded-core@lists.openembedded.org
Cc: Daniel Turull <daniel.turull@ericsson.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796996817; l=3972;
 i=daniel.turull@ericsson.com; s=20261019; h=from:subject:message-id;
 bh=QQsrduoqDIeUkjp0V1Uq7Uk9g5iEw9NAefL0tm53Ptk=;
 b=Ltd+4onlXu5U876VL+jq+wWwqp0bt6b7H3x4/7aLfSb+l2DB8QLWS2rwMgkM3+45HFMaAS5Du
 shIqkG/BMVjCNFSfhHa0XGnpIM3r2jhM0wYgh7NlI9O9zg72XOPoBQ0
X-Developer-Key: i=daniel.turull@ericsson.com; a=ed25519;
 pk=1QF/qsfvjFl7t7iTI/kFZLai0GKLGnc1IqJ5WJopBbY=
X-Endpoint-Received: by B4 Relay for daniel.turull@ericsson.com/20261019
 with auth_id=1240
X-Original-From: Daniel Turull <daniel.turull@ericsson.com>
Reply-To: daniel.turull@ericsson.com
Content-Transfer-Encoding: 7bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 11 Dec 2026 13:47:05 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252629

From: Daniel Turull <daniel.turull@ericsson.com>

Add a helper that returns the status and detail of the Upstream-Status
of a patch. The SPDX generation uses it in the next patch to get the
upstream URLs of backports. The regex of
oe.qa.check_upstream_status() is moved unchanged to oe.patch to share
it, so the patch-status QA check does not change.

Tested with oe-selftest -r oelib.patch.

AI-Generated: Uses Kiro (claude-sonnet-5.5)
Signed-off-by: Daniel Turull <daniel.turull@ericsson.com>
---
 meta/lib/oe/patch.py                        | 12 ++++++++++++
 meta/lib/oe/qa.py                           |  3 ++-
 meta/lib/oeqa/selftest/cases/oelib/patch.py | 23 +++++++++++++++++++++++
 3 files changed, 37 insertions(+), 1 deletion(-)

diff --git a/meta/lib/oe/patch.py b/meta/lib/oe/patch.py
index f8fc63ac00..2dba43f901 100644
--- a/meta/lib/oe/patch.py
+++ b/meta/lib/oe/patch.py
@@ -6,6 +6,7 @@
 
 import os
 import errno
+import re
 import shlex
 import subprocess
 import oe.path
@@ -926,6 +927,17 @@ def patch_path(url, fetch, unpackdir, expand=True):
 
     return local
 
+UPSTREAM_STATUS_RE = re.compile(r"^Upstream-Status: (Pending|Submitted|Denied|Inappropriate|Backport|Inactive-Upstream)( .+)?$", re.MULTILINE)
+
+def get_upstream_status(patch_file):
+    """Return (status, detail) from the Upstream-Status of a patch, or None"""
+
+    with open(patch_file, encoding='utf-8', errors='ignore') as f:
+        for line in f:
+            match = UPSTREAM_STATUS_RE.match(line)
+            if match:
+                return match.group(1), (match.group(2) or "").strip()
+
 def src_patches(d, all=False, expand=True):
     unpackdir = d.getVar('UNPACKDIR')
     fetch = bb.fetch.Fetch([], d)
diff --git a/meta/lib/oe/qa.py b/meta/lib/oe/qa.py
index cd36cb5070..f876035707 100644
--- a/meta/lib/oe/qa.py
+++ b/meta/lib/oe/qa.py
@@ -225,8 +225,9 @@ def exit_if_errors(d):
 
 def check_upstream_status(fullpath):
     import re
+    import oe.patch
     kinda_status_re = re.compile(r"^.*upstream.*status.*$", re.IGNORECASE | re.MULTILINE)
-    strict_status_re = re.compile(r"^Upstream-Status: (Pending|Submitted|Denied|Inappropriate|Backport|Inactive-Upstream)( .+)?$", re.MULTILINE)
+    strict_status_re = oe.patch.UPSTREAM_STATUS_RE
     guidelines = "https://docs.yoctoproject.org/contributor-guide/recipe-style-guide.html#patch-upstream-status"
 
     with open(fullpath, encoding='utf-8', errors='ignore') as f:
diff --git a/meta/lib/oeqa/selftest/cases/oelib/patch.py b/meta/lib/oeqa/selftest/cases/oelib/patch.py
index 1b7d17813e..ffeb3e342e 100644
--- a/meta/lib/oeqa/selftest/cases/oelib/patch.py
+++ b/meta/lib/oeqa/selftest/cases/oelib/patch.py
@@ -62,6 +62,29 @@ class TestRunCmd(TestCase):
         self.assertEqual(ctx.exception.status, 127)
 
 
+class TestUpstreamStatus(TestCase):
+    def setUp(self):
+        temporary_directory = tempfile.TemporaryDirectory(
+            prefix="oe-upstream-status-")
+        self.addCleanup(temporary_directory.cleanup)
+        self.patch = os.path.join(temporary_directory.name, "test.patch")
+
+    def write(self, header):
+        with open(self.patch, "w") as f:
+            f.write("Subject: test\n\n%s\n---\n" % header)
+        return self.patch
+
+    def test_get_upstream_status(self):
+        self.assertEqual(
+            oe.patch.get_upstream_status(self.write("Upstream-Status: Backport [https://example.com/c/1]")),
+            ("Backport", "[https://example.com/c/1]"))
+        self.assertEqual(
+            oe.patch.get_upstream_status(self.write("Upstream-Status: Backport")),
+            ("Backport", ""))
+        self.assertIsNone(
+            oe.patch.get_upstream_status(self.write("Signed-off-by: OE Test <oe-test@example.com>")))
+
+
 class TestPatchTree(TestCase):
     def test_push_run_false_returns_argv(self):
         with tempfile.TemporaryDirectory(prefix="oe-patchtree-run-false-") as tmpdir:

-- 
2.51.0


