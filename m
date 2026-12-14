Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.77536.1797261720607084800
 for <openembedded-core@lists.openembedded.org>;
 Mon, 14 Dec 2026 07:22:01 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@linuxfoundation.org header.s=google header.b=AVqNL0YV;
 spf=pass (domain: linuxfoundation.org, ip: 209.85.221.52, mailfrom: richard.purdie@linuxfoundation.org)
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-490c3ae81d3so1799036f8f.2
        for <openembedded-core@lists.openembedded.org>; Mon, 14 Dec 2026 07:22:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1797261719; x=1797866519; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ld2/8Da8rqEPIgsA1zylWk2YVdlD8JAG8tN86nfGeQ4=;
        b=AVqNL0YVDOJ+whfMDa6+zkjoRMloiaSEoLC8R92SF2L63CKS2Z53sIjfJAJ7XuBfan
         ftq8hJB40lmeW6c63OKnGSZ8bm/vhFzDBZKdQOr78VhU95LHEc26GVoT1LLHXLbhL2fT
         8+0hVpkb5OB2pjr6dTFsv2rDIyU0eT4tC7C1E=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797261719; x=1797866519;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Ld2/8Da8rqEPIgsA1zylWk2YVdlD8JAG8tN86nfGeQ4=;
        b=rGQf/sVePF5Ucxe4TZCG+m4/3iSDPBD8suDX/utTnMCdSzBT8GFlMZ2OWK4h9AYOyE
         o3OcmL4Y++2bGb4x4I1c7/Sn4q6+J2pELE1gX1TR4OtIs3TRy4LmXYdgs5KDigcY62Br
         khorvFeEUQfBZy0fK0ENcCQ0zt8k00IQBWWG1iq2GZDPveRNjOexcIsYMJH0Jkgy8FvP
         s2KenCGdzr+Q7KTJbttNtL7lwDXRvmtpStdyXcaOc1lnwj5b8FudTda/oXjtNBcDpwMH
         QIduOE3TmnDQ4JGc/DEZMSYZOv9gpLbI0WjQ1X3QzvUex0onFO0BeFhoG49Oh9nz6zwN
         d1OA==
X-Gm-Message-State: APuU4Z9iEFJNKoU+lQhKSB5IwrqpYIVfPCly90iC1v4yffjG1aH7+90I
	TZgz4Qr3v74mbOE/GdCVHFr2zGPIjwh/XIaDOMIbc61GXoEmDrHIRHCyhU7UmQwmf+ntU8MPdQ8
	CFLSnl7A=
X-Gm-Gg: AZFdTZfXt77Wku7eNkDHX2f4Z/zsIOgr1xerh3AxG7up+3xvsFUybBL64KQ+e6+SsIz
	s4aotMXBYOQGBmpnr6QlBjZdrOkV8oontsn9/FXV4ODAjkG6SnWkUe6gNEz/6IssLRWMDk9lh/V
	HPBWVrlXL3ZEHVfUOnJ132P1lrMhFrcW6CWGxWnMD/ewYxP4qnViL8sWaOGar4+LSP0F1AnFn2q
	vIzr2noNOY29U+gd73Zi+N+5HB3VLvp6C6TYSKc4OzfDaOokD2iUtqg2qb5NT1zRrMcbgKVbEWs
	dYlU4ZRqsEYdC1goRMfK9eSbbmMMX7wDRXkrJ9/Xit+n77yCuIEQrLQZDLziOhzKkvRvSTdW+9R
	rDduSAIju4s1c9UT5ruvoAwIltd92Mm8h2UIAyrdyKqOfiy3bQqjwLUYp1wmrUx2/zNj1jMaUW2
	8AoVfnkOnOAjECln6+vVBdJRCz3Hjw8YUl0lm2Mdm6X2F74sK/+1Vecve2sIH3r5lKUXoVOyum0
	w2/PeEx8dCdY47JxPseshf7ophUPCDWK9FMJNzlSRfCmKedzI8ASfzOsZtjJJwO7KWU8V3xJxGj
	e9Kci20T0Olt70+4JXkJJ+W6G+s1+OVWXPlQX/yj0ABxZ+7pGGkgRsoRhLwvHCEZ1fcK66CjDvh
	Y1g==
X-Received: by 2002:a05:600c:5494:b0:4bb:a5f1:fb56 with SMTP id 5b1f17b1804b1-4bc34d523a0mr131880635e9.26.1797261718926;
        Mon, 14 Dec 2026 07:21:58 -0800 (PST)
Return-Path: <richard.purdie@linuxfoundation.org>
Received: from max.int.rpsys.net ([2001:8b0:aba:5f3c:3156:10ef:b35:2278])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd88439372sm16577845e9.1.2026.12.14.07.21.58
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:21:58 -0800 (PST)
From: Richard Purdie <richard.purdie@linuxfoundation.org>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH 01/26] lib/oe/data: Handle boolean variable values
Date: Mon, 14 Dec 2026 15:21:32 +0000
Message-ID: <20261214152157.592491-1-richard.purdie@linuxfoundation.org>
X-Mailer: git-send-email 2.55.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 14 Dec 2026 15:22:01 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252811
Content-Type: text/plain; charset="utf-8"

Variables can now hold real booleans but this didn't interact properly
work with some existing functions.

typed_value() turned False into '' which is rejected by
oe.types.boolean()

export2json() silently dropped any non-string value, so boolean variables
vanished from testdata.json.

Pass booleans through in both and add oelib tests.

AI-Generated: Uses Claude Opus 5.5
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
---
 meta/lib/oe/data.py                         | 13 +++++--
 meta/lib/oeqa/selftest/cases/oelib/data.py  | 39 +++++++++++++++++++++
 meta/lib/oeqa/selftest/cases/oelib/types.py |  4 +++
 3 files changed, 54 insertions(+), 2 deletions(-)
 create mode 100644 meta/lib/oeqa/selftest/cases/oelib/data.py

diff --git a/meta/lib/oe/data.py b/meta/lib/oe/data.py
index e9ca87dc167..00ed0961bbf 100644
--- a/meta/lib/oe/data.py
+++ b/meta/lib/oe/data.py
@@ -42,8 +42,12 @@ def typed_value(key, d):
     else:
         flags = {}
 
+    value = d.getVar(key)
+    if value is None:
+        value = ''
+
     try:
-        return oe.maketype.create(d.getVar(key) or '', var_type, **flags)
+        return oe.maketype.create(value, var_type, **flags)
     except (TypeError, ValueError) as exc:
         bb.msg.fatal("Data", "%s: %s" % (key, str(exc)))
 
@@ -67,7 +71,12 @@ def export2json(d, json_file, expand=True, searchString="",replaceString=""):
 
     for key in keys2export:
         try:
-            data2export[key] = d.getVar(key, expand).replace(searchString,replaceString)
+            value = d.getVar(key, expand)
+            if isinstance(value, bool):
+                # Booleans are written as JSON booleans (AI-generated, Claude Opus 5.5)
+                data2export[key] = value
+            else:
+                data2export[key] = value.replace(searchString,replaceString)
         except bb.data_smart.ExpansionError:
             data2export[key] = ''
         except AttributeError:
diff --git a/meta/lib/oeqa/selftest/cases/oelib/data.py b/meta/lib/oeqa/selftest/cases/oelib/data.py
new file mode 100644
index 00000000000..6b954343c3e
--- /dev/null
+++ b/meta/lib/oeqa/selftest/cases/oelib/data.py
@@ -0,0 +1,39 @@
+#
+# Copyright OpenEmbedded Contributors
+#
+# SPDX-License-Identifier: MIT
+#
+
+import json
+import os
+import tempfile
+from unittest.case import TestCase
+
+import bb.data
+import oe.data
+
+# Tests for boolean variable handling (AI-generated, Claude Opus 5.5)
+
+class TestTypedValue(TestCase):
+    def test_boolean_values(self):
+        d = bb.data.init()
+        for name, value, expected in (("T", True, True), ("F", False, False),
+                                      ("S", "1", True), ("Z", "0", False)):
+            d.setVar(name, value)
+            d.setVarFlag(name, "type", "boolean")
+            self.assertIs(oe.data.typed_value(name, d), expected)
+
+class TestExport2Json(TestCase):
+    def test_boolean_values(self):
+        d = bb.data.init()
+        d.setVar("STRVAR", "/some/path")
+        d.setVar("TRUEVAR", True)
+        d.setVar("FALSEVAR", False)
+        with tempfile.TemporaryDirectory() as tmpdir:
+            jsonfile = os.path.join(tmpdir, "data.json")
+            oe.data.export2json(d, jsonfile, searchString="/some", replaceString="/other")
+            with open(jsonfile) as f:
+                data = json.load(f)
+        self.assertEqual(data["STRVAR"], "/other/path")
+        self.assertIs(data["TRUEVAR"], True)
+        self.assertIs(data["FALSEVAR"], False)
diff --git a/meta/lib/oeqa/selftest/cases/oelib/types.py b/meta/lib/oeqa/selftest/cases/oelib/types.py
index 58318b18b21..73131385b5a 100644
--- a/meta/lib/oeqa/selftest/cases/oelib/types.py
+++ b/meta/lib/oeqa/selftest/cases/oelib/types.py
@@ -31,6 +31,10 @@ class TestBooleanType(TestCase):
         self.assertFalse(create('FALSE', 'boolean'))
         self.assertFalse(create('faLse', 'boolean'))
 
+    def test_python_bool(self):
+        self.assertIs(create(True, 'boolean'), True)
+        self.assertIs(create(False, 'boolean'), False)
+
     def test_bool_equality(self):
         self.assertEqual(create('n', 'boolean'), False)
         self.assertNotEqual(create('n', 'boolean'), True)
