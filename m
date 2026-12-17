Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.23213.1797521451095110881
 for <openembedded-core@lists.openembedded.org>;
 Thu, 17 Dec 2026 07:30:51 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=gWJhOBwO;
 spf=pass (domain: gmail.com, ip: 209.85.128.41, mailfrom: guifecha@gmail.com)
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bd46dde6e3so5431125e9.3
        for <openembedded-core@lists.openembedded.org>; Thu, 17 Dec 2026 07:30:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797521449; x=1798126249; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=jVgR7vFGzDGX0PznQ71TFNTbYV//WrgpteexZ3cYxXw=;
        b=gWJhOBwOGVIEzayxfyERf5Tst234gafzn1OdTim/3WkV26WJ3OI8qnneJaWRRpPlV6
         Afd2RLrI84aCy5WX5tNqAEhFmfS6h/HTQ56b5gKKAZWmK+ROGi3pwdbldNk9BBHkvZ3J
         NlIL0GpDcSN9KxN5p2E+WPJSjAuOQIySAlciNrm0/p6q7jTLiiPOKcfEHsioHdmRG9wQ
         mECJTHmLqKz7wm6KG0IEwie2kyEWrqf5KQe9P4P/P2ev1WJtISvetY4144+hFkXx6ecD
         NZ8wp0msd48pZNMqyA7rmmAOrhziGf45qrzUajkfksgs5sz5iw32tUP2p23lvm1xT22J
         bvGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797521449; x=1798126249;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jVgR7vFGzDGX0PznQ71TFNTbYV//WrgpteexZ3cYxXw=;
        b=2XoPiuffyOq8olvYZ9JFwQG4zanF1Mruc9CiIbq3vZLBmFjsrVqRnd43jlwnliVPDq
         k9PzuTcwZkhxixFK5Yv+Vm/wnlpXRr/GoczWpX87xZ202bGH4pZ+rSPAzIBF+VFnJ6Bd
         7At/JIAFkJ777CwJrsVXh4nsNruAgprzxPbo5wqxFHZtVS+WwmmwFPrtXD3kzJmBbN6O
         BBK+XaRYobToKXcOhBRMeBQoXUidIFH6zVynTYFICXS46D8ayV4GnhwjntHgtXjw97T+
         nGk9O8zeA+8/RRXh4ckom2veQ0L3xFdvmD06YlOsg7O9KdbIP7T/Zjud/PzTMeDmRnpi
         F5Rg==
X-Gm-Message-State: AB4q+uEml64OD22F101Z312IIZ5SSWii0ZW3+sqxKNJJY560VSLg5P7x
	U7sFwudSyUoED5nygOZ5S8qHCVTN1v6GWv0egQhqEyu1aUquV6ep2L2p0760e+wD
X-Gm-Gg: AZFdTZegLSUuvDIO0uDwofd0T0i1oWK27zUF6L7Ext6ySQTl7TRyzwJXOvMYf4Sjanj
	ZXQ76/T75Bg4ecpu5SvZZh7ww2LFOKY5kj619qrbt6s2m6K+2sJ5WVYtyRmgn1369K/wWtCP79A
	DrMM6unKx5BRPnGBigLe5pkfWwivl7nRfrIDUjXxZGQHS12Hihoa/ww67wwiF6zLBb4k56VoG6B
	i9JECcRxJMZU4VLAAqAQr/9siaPR6WfKPXThv2ApzgfwWjCjR5u0LoKNOJ2ZRy7jbq6emzvVRsX
	pk6pOkExN/ZgD0B7Rg/vDUMztyDnOT9G0ud5nzTSXq+FlY6b7BNpwaVkUTEyrbUQR4iKwMEi2T9
	EaNqN9YJjtIoFgko1+fZsoZJExD4eWtlLW6O8vtw6cPoVW4qGl6obVkStFe1XyUNd9VjGNEedXF
	hxrp9NO6jx/9LbJWoTfh3vhKxLP8d2HeaWkiA6J7wW7A0mqh4IiPBIf3JgweUNGktwGkS3g5ASC
	iCv43Lsxz/ziu2jL+xsAvebWGzqq/lnhnPy7JF1l7iLFpOtThQUWAxSllgcTIV8ENcPPOcaXmtc
	y5IMiEfEAjAORR0oMBvZSw5B9Y/S1f7evA0G0YPLa6p2PjovSpsN+1VLf+CKCFFPp/QH7wg+ybp
	SGquBnV/XmUlRN9yoFvlgFl8vn0OY70k=
X-Received: by 2002:a05:600c:3e10:b0:4bc:7c4:2348 with SMTP id 5b1f17b1804b1-4bd9e0fe1f5mr36582275e9.15.1797521449233;
        Thu, 17 Dec 2026 07:30:49 -0800 (PST)
Return-Path: <guifecha@gmail.com>
Received: from ctw-bre-004.bmw.criticaltechworks.com ([213.205.68.220])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ec9c60c76asm2753177f8f.6.2026.12.17.07.30.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 07:30:48 -0800 (PST)
From: guilhermegssantos <guifecha@gmail.com>
X-Google-Original-From: guilhermegssantos <guilherme.gs.santos@ctw.bmwgroup.com>
To: openembedded-core@lists.openembedded.org
Cc: guilhermegssantos <guilherme.gs.santos@ctw.bmwgroup.com>
Subject: [PATCH] cargo_common.bbclass: only patch git sources marked cargopatch=1
Date: Thu, 17 Dec 2026 15:29:59 +0000
Message-ID: <20261217152959.3609540-1-guilherme.gs.santos@ctw.bmwgroup.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 17 Dec 2026 15:30:59 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253213
Content-Type: text/plain; charset="utf-8"

cargo_common_do_patch_paths treats any git or gitsm SRC_URI
entry that has a "name" and a "destsuffix" parameter as a Cargo
[patch] entry. This is a weak assumption to make, as those
parameters are commonly used for other purposes, and it
prevents listing additional git repositories in SRC_URI that
are not Cargo dependencies.

Only add a [patch] entry for entries explicitly marked with
";cargopatch=1". Fail with a clear error if such an entry has
no "name" or "destsuffix".

Add a selftest covering marked and unmarked git sources, and
the error for a marked source without a name or a destsuffix.

Mark the hello-lib git dependency of the hello-rs selftest
recipe with cargopatch=1, as it needs the patch.

Recipes that relied on the implicit behaviour must add the
marker to their git dependency URLs. I found no other recipe
in openembedded-core or meta-openembedded that needs
updating.

AI-Generated: Copilot, Sonnet 5.5
Signed-off-by: guilhermegssantos <guilherme.gs.santos@ctw.bmwgroup.com>
---
 .../hello-rs/hello-rs_0.1.0.bb                |  2 +-
 meta/classes-recipe/cargo_common.bbclass      | 28 +++---
 meta/lib/oeqa/selftest/cases/rust.py          | 99 +++++++++++++++++++
 3 files changed, 117 insertions(+), 12 deletions(-)

diff --git a/meta-selftest/recipes-extended/hello-rs/hello-rs_0.1.0.bb b/meta-selftest/recipes-extended/hello-rs/hello-rs_0.1.0.bb
index 2bb4707191..13244dec44 100644
--- a/meta-selftest/recipes-extended/hello-rs/hello-rs_0.1.0.bb
+++ b/meta-selftest/recipes-extended/hello-rs/hello-rs_0.1.0.bb
@@ -5,7 +5,7 @@ LIC_FILES_CHKSUM = "file://LICENSE;md5=7246f848faa4e9c9fc0ea91122d6e680"
 
 SRC_URI = "git://github.com/akiernan/hello-bin.git;protocol=https;branch=main;subpath=rust \
            file://0001-Greet-OE-Core.patch \
-           git://github.com/akiernan/hello-lib.git;protocol=https;branch=main;name=hello-lib;destsuffix=hello-lib;type=git-dependency \
+           git://github.com/akiernan/hello-lib.git;protocol=https;branch=main;name=hello-lib;destsuffix=hello-lib;type=git-dependency;cargopatch=1 \
 	   "
 SRCREV = "d3d096eda182644868f8e7458dcfa538ff637db3"
 
diff --git a/meta/classes-recipe/cargo_common.bbclass b/meta/classes-recipe/cargo_common.bbclass
index c24f302960..c45d0fdcdf 100644
--- a/meta/classes-recipe/cargo_common.bbclass
+++ b/meta/classes-recipe/cargo_common.bbclass
@@ -161,6 +161,11 @@ cargo_common_do_configure () {
 	EOF
 }
 
+# Git SRC_URI entries marked with ";cargopatch=1" are replaced by their local
+# checkout through a [patch] entry in the Cargo configuration. Such entries
+# must also set "name" (the crate name) and "destsuffix" (where the crate is
+# unpacked). Other git entries, for example submodules or additional sources,
+# are left untouched.
 python cargo_common_do_patch_paths() {
     import shutil
 
@@ -177,19 +182,20 @@ python cargo_common_do_patch_paths() {
     fetcher = bb.fetch.Fetch(src_uri, d)
     for url in fetcher.urls:
         ud = fetcher.ud[url]
-        if ud.type == 'git' or ud.type == 'gitsm':
+        if (ud.type == 'git' or ud.type == 'gitsm') and ud.parm.get('cargopatch') == '1':
             name = ud.parm.get('name')
             destsuffix = ud.parm.get('destsuffix')
-            if name is not None and destsuffix is not None:
-                if ud.user:
-                    repo = '%s://%s@%s%s' % (ud.proto, ud.user, ud.host, ud.path)
-                else:
-                    repo = '%s://%s%s' % (ud.proto, ud.host, ud.path)
-                subdir = ud.parm.get('subdir')
-                if subdir is not None:
-                    destsuffix = os.path.join(destsuffix, subdir)
-                path = '%s = { path = "%s" }' % (name, os.path.join(workdir, destsuffix))
-                patches.setdefault(repo, []).append(path)
+            if name is None or destsuffix is None:
+                bb.fatal("%s: cargopatch=1 requires the 'name' and 'destsuffix' parameters" % url)
+            if ud.user:
+                repo = '%s://%s@%s%s' % (ud.proto, ud.user, ud.host, ud.path)
+            else:
+                repo = '%s://%s%s' % (ud.proto, ud.host, ud.path)
+            subdir = ud.parm.get('subdir')
+            if subdir is not None:
+                destsuffix = os.path.join(destsuffix, subdir)
+            path = '%s = { path = "%s" }' % (name, os.path.join(workdir, destsuffix))
+            patches.setdefault(repo, []).append(path)
 
     with open(cargo_config, "a+") as config:
         for k, v in patches.items():
diff --git a/meta/lib/oeqa/selftest/cases/rust.py b/meta/lib/oeqa/selftest/cases/rust.py
index cf4cea9365..c81fc56a61 100644
--- a/meta/lib/oeqa/selftest/cases/rust.py
+++ b/meta/lib/oeqa/selftest/cases/rust.py
@@ -1,7 +1,10 @@
 # SPDX-License-Identifier: MIT
 import os
 import subprocess
+import tempfile
 import time
+import bb.build
+import bb.tinfoil
 from oeqa.core.decorator import OETestTag
 from oeqa.core.decorator.data import skipIfArch
 from oeqa.core.case import OEPTestResultTestCase
@@ -184,3 +187,99 @@ class RustStaticMuslTest(OESelftestTestCase):
         self.assertNotIn("(NEEDED)", result.output,
             msg="Binary needs shared libraries. Regression of bug 16076.\n"
                 "readelf output: %s" % result.output)
+
+class CargoPatchPathsTest(OESelftestTestCase):
+    """
+    Test which git SRC_URI entries cargo_common.bbclass turns into Cargo
+    [patch] entries.
+    """
+
+    REV = "0123456789abcdef0123456789abcdef01234567"
+    LOCK = (
+        'source = "git+https://git.example.org/crate"\n'
+        'source = "registry+https://github.com/rust-lang/crates.io-index"\n'
+    )
+
+    def git_url(self, scheme, name, *extra):
+        parms = ["protocol=https", "branch=main", "rev=" + self.REV,
+                 "name=" + name, "destsuffix=" + name]
+        return "%s://git.example.org/%s;%s" % (scheme, name, ";".join(parms + list(extra)))
+
+    def patch_paths(self, *src_uri):
+        """
+        Run cargo_common_do_patch_paths for a recipe with the given SRC_URI
+        entries. Returns the resulting config.toml and Cargo.lock contents,
+        and the unpack directory.
+        """
+        with tempfile.TemporaryDirectory(prefix="selftest-cargo-patch") as tempdir:
+            recipe = os.path.join(tempdir, "cargo-patch-test.bb")
+            with open(recipe, "w") as f:
+                f.write('LICENSE = "CLOSED"\ninherit cargo_common\n')
+
+            cargo_home = os.path.join(tempdir, "cargo_home")
+            os.makedirs(cargo_home)
+            config = os.path.join(cargo_home, "config.toml")
+            with open(config, "w") as f:
+                f.write("[build]\n")
+            lockfile = os.path.join(tempdir, "Cargo.lock")
+            with open(lockfile, "w") as f:
+                f.write(self.LOCK)
+
+            with bb.tinfoil.Tinfoil() as tinfoil:
+                tinfoil.prepare(config_only=False, quiet=2)
+                d = tinfoil.parse_recipe_file(recipe)
+                d.setVar("CARGO_HOME", cargo_home)
+                d.setVar("CARGO_LOCK_PATH", lockfile)
+                d.setVar("UNPACKDIR", os.path.join(tempdir, "unpack"))
+                d.setVar("T", os.path.join(tempdir, "temp"))
+                d.setVar("SRC_URI", " ".join(src_uri))
+                unpackdir = d.getVar("UNPACKDIR")
+                bb.build.exec_func("cargo_common_do_patch_paths", d)
+
+            with open(config) as f:
+                config_after = f.read()
+            with open(lockfile) as f:
+                lock_after = f.read()
+            return config_after, lock_after, unpackdir
+
+    def test_unmarked_git_sources_are_not_patched(self):
+        """
+        Git sources with a name and a destsuffix, but without cargopatch=1,
+        must leave the Cargo configuration and Cargo.lock untouched.
+        """
+        config, lock, _ = self.patch_paths(
+            self.git_url("git", "repo"),
+            self.git_url("gitsm", "submodule"))
+        self.assertEqual(config, "[build]\n")
+        self.assertEqual(lock, self.LOCK)
+
+    def test_marked_git_sources_are_patched(self):
+        """
+        Only the git and gitsm sources marked with cargopatch=1 get a [patch]
+        entry, and the git sources are dropped from Cargo.lock.
+        """
+        config, lock, unpackdir = self.patch_paths(
+            self.git_url("git", "dep", "cargopatch=1"),
+            self.git_url("gitsm", "subdep", "cargopatch=1"),
+            self.git_url("git", "repo"),
+            self.git_url("gitsm", "submodule"))
+
+        for name in ("dep", "subdep"):
+            self.assertIn('[patch."https://git.example.org/%s"]' % name, config)
+            self.assertIn('%s = { path = "%s" }' % (name, os.path.join(unpackdir, name)), config)
+        for name in ("repo", "submodule"):
+            self.assertNotIn('[patch."https://git.example.org/%s"]' % name, config)
+
+        self.assertNotIn('source = "git+', lock)
+        self.assertIn('source = "registry+', lock)
+
+    def test_marked_git_source_requires_name_and_destsuffix(self):
+        """
+        A source marked with cargopatch=1 is an error without a name or a
+        destsuffix, as the [patch] entry can't be created.
+        """
+        url = "git://git.example.org/dep;protocol=https;branch=main;rev=%s;cargopatch=1" % self.REV
+        for missing in ("name=dep", "destsuffix=dep"):
+            # bb.fatal() logs the error before raising BBHandledException
+            with self.assertRaises(bb.BBHandledException):
+                self.patch_paths(url + ";" + missing)
-- 
2.43.0

