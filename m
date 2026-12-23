Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.10281.1798032591206744548
 for <openembedded-core@lists.openembedded.org>;
 Wed, 23 Dec 2026 05:29:51 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=jy7KBWCP;
 spf=pass (domain: gmail.com, ip: 209.85.221.51, mailfrom: stondo@gmail.com)
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-491f34b4e0fso881414f8f.2
        for <openembedded-core@lists.openembedded.org>; Wed, 23 Dec 2026 05:29:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798032590; x=1798637390; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=i4eyJ/dV0o9sD4WCkHPPjZVV7RS336pQmrhr2GzCwFI=;
        b=jy7KBWCPjtUV3uE2OEhsw1QRPTJaNxaxzJHTJHqQhpNgRXTUQuwLhPK43rdwywrDxC
         OaeJ2f3dhpDS2tLOApcXKdjkHLhiGlIwNQiJ8Qg/ZRj3Gg5/7sudfNIqohN6bBI5l1cl
         lNIt/oSF9ZJ4zglE8l7WTr7l94v74zxLiYlirBmF0OJ8/26ZGRH8MOrlhIRAfuz54t1q
         uUnxpVbBxnbyQM1RTIzpi57Jx2W2w15M95S6jk3CjhS436pGUmrbrS2sqPbDNa0Ty1UL
         wCgulbsHXm5xF22x0ZYgjkpjUw46k3O+u1AaUALHE/fyoHc+t1cGihR4lO7OUEgFukBZ
         C1gg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798032590; x=1798637390;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=i4eyJ/dV0o9sD4WCkHPPjZVV7RS336pQmrhr2GzCwFI=;
        b=2GXXFFzgOxwovNfAejB6T3vsQKGvbYf2lCfYvZu4OPk3d/J7STNaSzNLHJq0RViv5f
         aB1l17h5cCQ2JXcCwYRqSrFHKDTPVRlnlf03nKC11nUxTvWg4b9VjcTDGUu3wLwllfhS
         si/kLya38nMgxczayDyyoJlceboYa6hKmqHRRW2CDsQaXZqv/oceR1cbalxe8q+/Ztd3
         pL5qDN3Fn3RHxhaQLILLH/5k4QfehaZoPKZN5zhZCoEg3WUFIEgPilL99DQ6BRxpa9G8
         Tcd5WFggYXli1ZPBqrlUQWlicdf1KcC/0UOEs/vp2/ZL95bs73siHIbsrFqB0WT7DsxU
         zp+Q==
X-Gm-Message-State: AB4q+uE5ZcaiTB+eFOt0tlp2DGtNBQfRkufakkOLCmsKKnTzjosZ9953
	Qsi2/ngqwqDdPFBb85ssjLwK1lBtTtuh2S8ZfDR2drJzXQ2gGTvisR2k/V+SAQ==
X-Gm-Gg: AZFdTZdThRwms2xOKlZ3Q31/drOcnbN8VE2B/Jz21pke5HBUouSmhfmqCVLBcjPI8u9
	DdNv3tlL5kF9f4JFNiD03BjEj4GdcPof+l1wpREFYuv/z44cdDEDvL72QsohusMh6LbMUTupqdC
	g/U71EhIN+9c6EDoGULqJt5KKn8y9ZUw/RpFzVNyL5a+uvoOX3LC7fBkTJo07Q6VSueluBtskeg
	Bs5nX0LLnkMwSNLN4ZYwDbn2Q02zwGEMKSuorCC+XbnRSsShEcM5/fjk8tEnG+0RRqqJQKFS9cq
	2il1bkEDqatJH9NXUJl1D44dTA8HOiowhwNoypVjGnWN+WghuuNBtoEQnr/fJ5YhJzrPZwspLuu
	LOaR8DgwzjDjw/CdpWbf4s93zhBw2MtFMSR1FjydJUrM99PQE0xiYcfs8YohxizU6SJDzCuH0JF
	QOCAXCWnzWIEfQsH21sKHVF+MbRl3Jka6Db0mFX+a1qD+9WS8XxexSdme0U01WSBT8/0nVhua1O
	vLcVqRzjuo6kVOWTxNkV/5F0V/f2gw84b0Nd65QQHdCurujnLwNhV//pEuo2KCySJ/S5CUIAxxC
	EDbd0WVsfq6wQ8nVVed2u5lL6wtfdlU9nlUNUATpMMEWg4P4EnKVmNHRNilRNB89FiQ=
X-Received: by 2002:a05:6000:1a86:b0:4ee:1de7:eb66 with SMTP id ffacd0b85a97d-4effbcc8690mr11307271f8f.27.1798032589477;
        Wed, 23 Dec 2026 05:29:49 -0800 (PST)
Return-Path: <stondo@gmail.com>
Received: from fedora ([165.225.94.221])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eeddd150dasm24808058f8f.2.2026.12.23.05.29.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 05:29:49 -0800 (PST)
From: Stefano Tondo <stondo@gmail.com>
To: openembedded-core@lists.openembedded.org
Cc: Alexander Kanavin <alex.kanavin@gmail.com>,
	Richard Purdie <richard.purdie@linuxfoundation.org>,
	Thomas Perrot <thomas.perrot@bootlin.com>,
	Stefan Herbrechtsmeier <stefan.herbrechtsmeier@weidmueller.com>,
	Peter Marko <peter.marko@siemens.com>,
	stefano.tondo.ext@siemens.com
Subject: [PATCH 2/2] oeqa/selftest: fetch: test npm:// fetch without nodejs-native
Date: Wed, 23 Dec 2026 14:29:46 +0100
Message-ID: <20261223132946.1179778-3-stondo@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261223132946.1179778-1-stondo@gmail.com>
References: <20261223132946.1179778-1-stondo@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 23 Dec 2026 13:30:00 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253601
Content-Type: text/plain; charset="utf-8"

From: Stefano Tondo <stefano.tondo.ext@siemens.com>

Verify that npm:// SRC_URI entries do not add nodejs-native to
do_fetch[depends] and that fetching and unpacking an npm:// recipe works
in plain OE-Core without meta-oe.

test_recipetool_create_npm and test_devtool_add_npm keep their meta-oe
guard because scripts/lib/recipetool/create_npm.py still calls
_ensure_npm() to run 'npm install' and 'npm shrinkwrap'.

Signed-off-by: Stefano Tondo <stefano.tondo.ext@siemens.com>
---
 .../npm-fetch-test/npm-fetch-test_1.0.0.bb    |  8 ++++++
 meta/lib/oeqa/selftest/cases/fetch.py         | 28 ++++++++++++++++++-
 2 files changed, 35 insertions(+), 1 deletion(-)
 create mode 100644 meta-selftest/recipes-test/npm-fetch-test/npm-fetch-test_1.0.0.bb

diff --git a/meta-selftest/recipes-test/npm-fetch-test/npm-fetch-test_1.0.0.bb b/meta-selftest/recipes-test/npm-fetch-test/npm-fetch-test_1.0.0.bb
new file mode 100644
index 0000000000..da1a132a99
--- /dev/null
+++ b/meta-selftest/recipes-test/npm-fetch-test/npm-fetch-test_1.0.0.bb
@@ -0,0 +1,8 @@
+SUMMARY = "Test recipe for fetching npm:// URLs without nodejs-native"
+LICENSE = "MIT"
+LIC_FILES_CHKSUM = "file://${COMMON_LICENSE_DIR}/MIT;md5=0835ade698e0bcf8506ecda2f7b4f302"
+
+INHIBIT_DEFAULT_DEPS = True
+UPSTREAM_VERSION_UNKNOWN = True
+
+SRC_URI = "npm://registry.npmjs.org;package=@savoirfairelinux/node-server-example;version=${PV};sha512sum=f2dd7d88cb9a129fbb97eb87a8b5103bab24f783420fd7587f8000a355a12bf783f1263230afc588123958b73e36bb241f63eaf08119aac5aa2a870bc4de9223"
diff --git a/meta/lib/oeqa/selftest/cases/fetch.py b/meta/lib/oeqa/selftest/cases/fetch.py
index d6effb115f..7055b02603 100644
--- a/meta/lib/oeqa/selftest/cases/fetch.py
+++ b/meta/lib/oeqa/selftest/cases/fetch.py
@@ -4,12 +4,13 @@
 # SPDX-License-Identifier: MIT
 #
 
+import os
 import tempfile
 import textwrap
 import bb.tinfoil
 import oe.path
 from oeqa.selftest.case import OESelftestTestCase
-from oeqa.utils.commands import bitbake
+from oeqa.utils.commands import bitbake, get_bb_var
 
 class Fetch(OESelftestTestCase):
     def test_git_mirrors(self):
@@ -57,6 +58,23 @@ MIRRORS:forcevariable = "git://.*/.* http://downloads.yoctoproject.org/mirror/so
         oe.path.remove(dldir, recurse=True)
         bitbake("dbus-wait -c fetch -f")
 
+    def test_npm_fetch(self):
+        """
+        Verify that fetching and unpacking an npm:// SRC_URI works in plain
+        OE-Core without nodejs-native (meta-oe).
+        """
+        dldir = os.path.join(self.builddir, "download-npm-fetch")
+        self.track_for_cleanup(dldir)
+        self.write_config('DL_DIR = "%s"\n' % dldir)
+        oe.path.remove(dldir, recurse=True)
+
+        bitbake("npm-fetch-test -c unpack -f")
+        unpackdir = get_bb_var("UNPACKDIR", "npm-fetch-test")
+        self.assertTrue(
+            os.path.isfile(os.path.join(unpackdir, "npm", "package.json")),
+            "npm tarball was not unpacked into %s/npm" % unpackdir,
+        )
+
 
 class Dependencies(OESelftestTestCase):
     def write_recipe(self, content, tempdir):
@@ -108,3 +126,11 @@ class Dependencies(OESelftestTestCase):
             f = self.write_recipe(textwrap.dedent(r), tempdir)
             d = tinfoil.parse_recipe_file(f)
             self.assertIn("git-native", d.getVarFlag("do_fetch", "depends"))
+
+            r = """
+            LICENSE = "CLOSED"
+            SRC_URI = "npm://registry.npmjs.org;package=foo;version=1.0.0;sha512sum=00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
+            """
+            f = self.write_recipe(textwrap.dedent(r), tempdir)
+            d = tinfoil.parse_recipe_file(f)
+            self.assertNotIn("nodejs-native", d.getVarFlag("do_fetch", "depends") or "")
