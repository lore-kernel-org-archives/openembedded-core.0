Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.10773.1798034225235672077
 for <openembedded-core@lists.openembedded.org>;
 Wed, 23 Dec 2026 05:57:05 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=nWNDErqL;
 spf=pass (domain: gmail.com, ip: 209.85.128.48, mailfrom: stondo@gmail.com)
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bdb24bdafbso13792275e9.0
        for <openembedded-core@lists.openembedded.org>; Wed, 23 Dec 2026 05:57:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798034224; x=1798639024; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ofeKiNyh2cqVQA+G3ytYEcE4ZInAT6LLXe7PIeMIxDM=;
        b=nWNDErqLrRt9CHaXZzsW1Ayiglz2WOrCjX/kb64WK8+MISlT8AD3rLlFqEWg67QgtZ
         KDcdbN4foLltgBRegsXWFAsGHgt9Si4BmLObsPtqr9IOd4oq7bj6C0Bahj5FhOwR9pVa
         ujLAo++MOjxwaWhQ44u2okwY3tyoQAiii9zw44zQfEuHhK3Yds1LvETfZCuJ6gG+9A1e
         L7GEmjoWNzP4oFJfqJ5VG1fhK/4NNkGcVasbgwZ6+fkp6W8m//alhjKNhi4IlRlD3mN4
         DIBsKI3pnO28MAOAwK0cKwfZcgMT5tLGIf3c0ItHD1odJ4HcUUp4/83gfh+YsWzHx806
         GwYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798034224; x=1798639024;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ofeKiNyh2cqVQA+G3ytYEcE4ZInAT6LLXe7PIeMIxDM=;
        b=IKgj2wRceJdmzuFpexzC7G3kGJq46eCBkj8rMB5+kSsNpsdVj9Zjlhi8z9OzFOtaQ7
         6da8NykrHEYE3IB6Hy7ImM17/uljzLq6JYSebuerNjK6O7bc8pNfmLCEgrBYPe96942m
         1OqFqejZiscawXviJIy0zhzTRgpxxujaelx5fkQPcXa2KJ7XbxatRaorMAAxsmhjZjC8
         x/ASqfgRzL3YeUcc5wbIyBvUTPqJUd+otrNK5/Z5fG9sa9JEU+7TDsyOMgHR9TNMbq8g
         qxxNkQZM9oOPX2w9Mvhzw/wZ2Yp6+lLM6wDaSYao6DeVUGzb/L/CojLBGIcshc5/6dF8
         SDpQ==
X-Gm-Message-State: AB4q+uHLgl6q/mZUSl3rNHHeyY6tGowiuzaAOxmFN1W4lSrO3vIMYD7b
	58RLQ+OzRuMThkd7mjUhq8tVub1JOsLmi2BQURXM+KOGwvOO599s4GTTtA9OLg==
X-Gm-Gg: AZFdTZdcDxY2AoTAlhlH8RNpA2FEmmfQBcOpgHrOZf+9OE8Bzfab39D4bGTQBig6wef
	NVsMyxFS1hx7WwKtD2hZhPvrHOA1o36j1SMHat5WInNZqbgSRiMBM8OLUgMsfWm+joh2RhdVw+C
	IYmVx440m9BaDu9KKjC7pLWRpw70k8ubXmJZ6IGo4rhcR2nO+PxBskJcKJUmdbe2HscpJ0twU25
	9cniThHbJHJ5XM23BGyR1K1gy4kmDIdm/lXsOsDzRsZ96suet2C5ZYKCsGUV/1UTS+YO30G3XiG
	noY8OL0E9ldgb5LAyZg+PDM0H/1gxUlnNbpRpvlF7smAq52SFmslmgsRWlCp8cGOafrqCHZNRaG
	TNQ7NsU9WDhIEeFjG9fJf4Ltvq8LhO0yNlzbHbdb9imaDl79BUEfmHcgkmPj/PolaoTyCbpSZdM
	pkn5gWLd1xh17HRoiBBxnjIjtwk2rrMKsZO1yaIQ7kiRC0Xr2T4/ecYY7Ebew6CjqUacV5cdQj5
	4IBBhvsCCJI11OjmfyA5k/h9ofW3nOowEmrzcDnsOVmQlRyL1HLYFBuLnThUa7vGl2QU+Rqc9d8
	/3PTTndrE3p4pDO/x+gjmN3EOt4UPiLP
X-Received: by 2002:a05:600c:1384:b0:4bd:d632:4302 with SMTP id 5b1f17b1804b1-4bdd6324795mr55001795e9.14.1798034223768;
        Wed, 23 Dec 2026 05:57:03 -0800 (PST)
Return-Path: <stondo@gmail.com>
Received: from fedora ([165.225.94.221])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f71f3sm374219275e9.12.2026.12.23.05.57.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 05:57:03 -0800 (PST)
From: Stefano Tondo <stondo@gmail.com>
To: openembedded-core@lists.openembedded.org
Cc: Alexander Kanavin <alex.kanavin@gmail.com>,
	Richard Purdie <richard.purdie@linuxfoundation.org>,
	Thomas Perrot <thomas.perrot@bootlin.com>,
	Stefan Herbrechtsmeier <stefan.herbrechtsmeier@weidmueller.com>,
	Peter Marko <peter.marko@siemens.com>,
	stefano.tondo.ext@siemens.com
Subject: [PATCH v2 2/2] oeqa/selftest: fetch: test npm:// fetch without nodejs-native
Date: Wed, 23 Dec 2026 14:57:01 +0100
Message-ID: <20261223135701.1282937-3-stondo@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261223135701.1282937-1-stondo@gmail.com>
References: <20261223132946.1179778-1-stondo@gmail.com>
 <20261223135701.1282937-1-stondo@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 23 Dec 2026 13:57:11 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253608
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
v2: wrap the two SRC_URI lines carrying a 128 character sha512sum so no
    line exceeds the 200 character patchtest limit. No functional change.
 .../npm-fetch-test/npm-fetch-test_1.0.0.bb    | 12 ++++++++
 meta/lib/oeqa/selftest/cases/fetch.py         | 28 ++++++++++++++++++-
 2 files changed, 39 insertions(+), 1 deletion(-)
 create mode 100644 meta-selftest/recipes-test/npm-fetch-test/npm-fetch-test_1.0.0.bb

diff --git a/meta-selftest/recipes-test/npm-fetch-test/npm-fetch-test_1.0.0.bb b/meta-selftest/recipes-test/npm-fetch-test/npm-fetch-test_1.0.0.bb
new file mode 100644
index 0000000000..a80c4fa762
--- /dev/null
+++ b/meta-selftest/recipes-test/npm-fetch-test/npm-fetch-test_1.0.0.bb
@@ -0,0 +1,12 @@
+SUMMARY = "Test recipe for fetching npm:// URLs without nodejs-native"
+LICENSE = "MIT"
+LIC_FILES_CHKSUM = "file://${COMMON_LICENSE_DIR}/MIT;md5=0835ade698e0bcf8506ecda2f7b4f302"
+
+INHIBIT_DEFAULT_DEPS = True
+UPSTREAM_VERSION_UNKNOWN = True
+
+NPM_PACKAGE_SHA512SUM = "f2dd7d88cb9a129fbb97eb87a8b5103bab24f783420fd7587f8000a355a12bf7\
+83f1263230afc588123958b73e36bb241f63eaf08119aac5aa2a870bc4de9223"
+
+SRC_URI = "npm://registry.npmjs.org;package=@savoirfairelinux/node-server-example;\
+version=${PV};sha512sum=${NPM_PACKAGE_SHA512SUM}"
diff --git a/meta/lib/oeqa/selftest/cases/fetch.py b/meta/lib/oeqa/selftest/cases/fetch.py
index d6effb115f..901f631a22 100644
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
+            SRC_URI = "npm://registry.npmjs.org;package=foo;version=1.0.0;sha512sum=%s"
+            """ % ("0" * 128)
+            f = self.write_recipe(textwrap.dedent(r), tempdir)
+            d = tinfoil.parse_recipe_file(f)
+            self.assertNotIn("nodejs-native", d.getVarFlag("do_fetch", "depends") or "")
