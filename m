Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.77565.1797261753816740083
 for <openembedded-core@lists.openembedded.org>;
 Mon, 14 Dec 2026 07:22:34 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@linuxfoundation.org header.s=google header.b=dmHeY1iz;
 spf=pass (domain: linuxfoundation.org, ip: 209.85.128.48, mailfrom: richard.purdie@linuxfoundation.org)
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bc1ec9e134so19216455e9.3
        for <openembedded-core@lists.openembedded.org>; Mon, 14 Dec 2026 07:22:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1797261752; x=1797866552; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=8+IRRUkfQf/wX5fK6ykHnXyihuhMidbEWPaBMn/suuA=;
        b=dmHeY1izexHkfeOfmBDpCIvyVvkTA08j88xqg+pth5aAWN8lMi7Nv+ukAODogG0yEk
         aqpd5XPPyCQRPH1JYFzqB0a8PROMZBqFSvVoBP3k52UGORWmO9YaJIrSAOXwR5v5g3fT
         swn9btpI/T8FnVbRjUc8mkLF7ytxySHZx+ArQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797261752; x=1797866552;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=8+IRRUkfQf/wX5fK6ykHnXyihuhMidbEWPaBMn/suuA=;
        b=sAdBdH4O9ywNgyIgSqBcvAljPrgzU4soomQtsRWZ9HAnlRrauF7Moot6bUBfaxc2O1
         tUUK76wSZfUSF/AfPKPR/Q5WIYn4T3PZhrEyTM9c86G66qXN/hnne3UrbNwpB4FTTFbg
         yeFIvWmg4+lF1TiFjQyuNcAWnuhsgPTUPZlzHishvWEMCGiC37lNX6AgiMSNLeWC0azq
         iw2jgrbGxCBWc/CO8RJVCU69wPiFvbIyMJIlxi9MAMvymHAiGS8z6BRb8KqaRmFL1VaD
         uAU9XYZKV4ukdaZoWdght6E0BkO9Jllt4k0nRjod4yZs7a82QEj/1KH/2Euvytef7iB1
         N+FA==
X-Gm-Message-State: APuU4Z+ItCk2kcqnsJ6mfQttufgVwNolcReaeOqPzFO1n+1DoaZ3KtuT
	5sRN5AQewVXJZetytOH5McnJ9RfXbp8LvFpCFJv/GVFnoa84+fgT10MJusQaoV8Gsj6UellJ+Fm
	uE3Wztp4=
X-Gm-Gg: AZFdTZeTVhdEnP7d0O8x5R8SCD3FwtRDi/vpu0JYCuYFVFZzypzxQ6eQGVuFoN8fxfh
	RElIxha6ryxHW2jqbWbwGDZCz7LljkhqKqL2eNe9i2xgNhUobv6bU3F56alBwQWsO41ivmMLBo2
	mhguK3kWdvXzkb/XVNqbXaR9+NnYw2tZaZWkttN94tHY2JEdLcc90ispEWiLoNJLUUGCyQhZ1Ox
	PiptI395cdPlz37voNZp2xNYvEqQX296W5ES5N4/pcsz/sHceZ1o/SyVSwgckvD1j+9/B4oU1xz
	mf8IUPlE1cYQCGc+4zq1CPY2kHgnroGILGlLVNxJiiW/qxWdVBQskwPqPBmYqoCgWShE2jD2pSa
	jtJsbhG3IBDhhm7SptuqXqYAttU5xqn86XFZ3jvM+LzKpt+EeLdzIm8UKjudOh/dMkL7hIPeacK
	+LypbTjV6aMszd7tbMLGcMKIAzfzY/+9S6+Ht0EHN1vZ+JzUHXCnIoRBGsTDrjiNoo3NVFcY+Ow
	lH7BwazVt5R6z9OKmtCSn4t4xYb2W/s0/QvLr6kPvx59pdfd+ge+wS8xJgknnAcrsNWQELS5FOF
	wE1V5bXPCax55FbsAGAY2IrBwYAj8s76mdOuaWaSEhO23xKuJphaQUybIehvfzvVKowZZiYL+97
	cTA==
X-Received: by 2002:a05:600c:3511:b0:4bb:fb24:c500 with SMTP id 5b1f17b1804b1-4bc368c4387mr123942145e9.20.1797261751965;
        Mon, 14 Dec 2026 07:22:31 -0800 (PST)
Return-Path: <richard.purdie@linuxfoundation.org>
Received: from max.int.rpsys.net ([2001:8b0:aba:5f3c:3156:10ef:b35:2278])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd88439372sm16577845e9.1.2026.12.14.07.22.29
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:22:29 -0800 (PST)
From: Richard Purdie <richard.purdie@linuxfoundation.org>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH 25/26] archiver: Use booleans for ARCHIVER_MODE[diff], [dumpdata] and [recipe]
Date: Mon, 14 Dec 2026 15:21:56 +0000
Message-ID: <20261214152157.592491-25-richard.purdie@linuxfoundation.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261214152157.592491-1-richard.purdie@linuxfoundation.org>
References: <20261214152157.592491-1-richard.purdie@linuxfoundation.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 14 Dec 2026 15:22:35 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252838
Content-Type: text/plain; charset="utf-8"

Convert to use boolean flag values and getBoolFlag as the access mechanism.

AI-Generated: Uses Claude Opus 5.5
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
---
 meta/classes/archiver.bbclass                 | 28 +++++++++----------
 .../default/local.conf.sample.extended        |  6 ++--
 meta/lib/oeqa/selftest/cases/archiver.py      | 16 +++++------
 3 files changed, 25 insertions(+), 25 deletions(-)

diff --git a/meta/classes/archiver.bbclass b/meta/classes/archiver.bbclass
index cbc03bb9a9c..d7fe8719c5b 100644
--- a/meta/classes/archiver.bbclass
+++ b/meta/classes/archiver.bbclass
@@ -11,12 +11,12 @@
 #  - configured source: ARCHIVER_MODE[src] = "configured"
 #  - source mirror: ARCHIVER_MODE[src] = "mirror"
 #  - The patches between do_unpack and do_patch:
-#     ARCHIVER_MODE[diff] = "1"
+#     ARCHIVER_MODE[diff] = True
 #    And you can set the one that you'd like to exclude from the diff:
 #     ARCHIVER_MODE[diff-exclude] ?= ".pc autom4te.cache patches"
 #  - The environment data, similar to 'bitbake -e recipe':
-#     ARCHIVER_MODE[dumpdata] = "1"
-#  - The recipe (.bb and .inc): ARCHIVER_MODE[recipe] = "1"
+#     ARCHIVER_MODE[dumpdata] = True
+#  - The recipe (.bb and .inc): ARCHIVER_MODE[recipe] = True
 #  - Filter the license, the recipe whose license in
 #    COPYLEFT_LICENSE_INCLUDE will be included, and in
 #    COPYLEFT_LICENSE_EXCLUDE will be excluded.
@@ -47,10 +47,10 @@ COPYLEFT_RECIPE_TYPES ?= 'target native nativesdk cross crosssdk cross-canadian'
 inherit copyleft_filter
 
 ARCHIVER_MODE[src] ?= "patched"
-ARCHIVER_MODE[diff] ?= "0"
+ARCHIVER_MODE[diff] ?= False
 ARCHIVER_MODE[diff-exclude] ?= ".pc autom4te.cache patches"
-ARCHIVER_MODE[dumpdata] ?= "0"
-ARCHIVER_MODE[recipe] ?= "0"
+ARCHIVER_MODE[dumpdata] ?= False
+ARCHIVER_MODE[recipe] ?= False
 ARCHIVER_MODE[mirror] ?= "split"
 ARCHIVER_MODE[compression] ?= "xz"
 
@@ -114,15 +114,15 @@ python () {
         return d.getBoolFlag(task, "task", False) and not d.getBoolFlag(task, "noexec", False)
 
     ar_src = d.getVarFlag('ARCHIVER_MODE', 'src')
-    ar_dumpdata = d.getVarFlag('ARCHIVER_MODE', 'dumpdata')
-    ar_recipe = d.getVarFlag('ARCHIVER_MODE', 'recipe')
+    ar_dumpdata = d.getBoolFlag('ARCHIVER_MODE', 'dumpdata')
+    ar_recipe = d.getBoolFlag('ARCHIVER_MODE', 'recipe')
 
     if ar_src == "original":
         d.appendVarFlag('do_deploy_archives', 'depends', ' %s:do_ar_original' % pn)
         # 'patched' and 'configured' invoke do_unpack_and_patch because
         # do_ar_patched resp. do_ar_configured depend on it, but for 'original'
         # we have to add it explicitly.
-        if d.getVarFlag('ARCHIVER_MODE', 'diff') == '1':
+        if d.getBoolFlag('ARCHIVER_MODE', 'diff'):
             d.appendVarFlag('do_deploy_archives', 'depends', ' %s:do_unpack_and_patch' % pn)
     elif ar_src == "patched":
         d.appendVarFlag('do_deploy_archives', 'depends', ' %s:do_ar_patched' % pn)
@@ -144,10 +144,10 @@ python () {
     elif ar_src:
         bb.fatal("Invalid ARCHIVER_MODE[src]: %s" % ar_src)
 
-    if ar_dumpdata == "1":
+    if ar_dumpdata:
         d.appendVarFlag('do_deploy_archives', 'depends', ' %s:do_dumpdata' % pn)
 
-    if ar_recipe == "1":
+    if ar_recipe:
         d.appendVarFlag('do_deploy_archives', 'depends', ' %s:do_ar_recipe' % pn)
 }
 
@@ -470,7 +470,7 @@ def is_work_shared(d):
 python do_unpack_and_patch() {
     if d.getVarFlag('ARCHIVER_MODE', 'src') not in \
             [ 'patched', 'configured'] and \
-            d.getVarFlag('ARCHIVER_MODE', 'diff') != '1':
+            not d.getBoolFlag('ARCHIVER_MODE', 'diff'):
         return
     ar_outdir = d.getVar('ARCHIVER_OUTDIR')
     ar_workdir = d.getVar('ARCHIVER_WORKDIR')
@@ -492,7 +492,7 @@ python do_unpack_and_patch() {
         bb.build.exec_func('do_unpack', d)
 
     # Save the original source for creating the patches
-    if d.getVarFlag('ARCHIVER_MODE', 'diff') == '1':
+    if d.getBoolFlag('ARCHIVER_MODE', 'diff'):
         src = d.getVar('S').rstrip('/')
         src_orig = '%s.orig' % src
         # A recipe without sources may have no S
@@ -507,7 +507,7 @@ python do_unpack_and_patch() {
         bb.build.exec_func('do_patch', d)
 
     # Create the patches
-    if d.getVarFlag('ARCHIVER_MODE', 'diff') == '1':
+    if d.getBoolFlag('ARCHIVER_MODE', 'diff'):
         create_diff_gz(d, src_orig, src, ar_outdir)
         bb.utils.remove(src_orig, recurse=True)
 }
diff --git a/meta/conf/templates/default/local.conf.sample.extended b/meta/conf/templates/default/local.conf.sample.extended
index ab3d114b170..7b439507765 100644
--- a/meta/conf/templates/default/local.conf.sample.extended
+++ b/meta/conf/templates/default/local.conf.sample.extended
@@ -228,15 +228,15 @@
 #ARCHIVER_MODE[src] = "configured"
 #
 # 4) the patches between do_unpack and do_patch:
-#ARCHIVER_MODE[diff] = "1"
+#ARCHIVER_MODE[diff] = True
 # set the files that you'd like to exclude from the diff:
 #ARCHIVER_MODE[diff-exclude] ?= ".pc autom4te.cache patches"
 #
 # 5) the environment data, similar to 'bitbake -e recipe':
-#ARCHIVER_MODE[dumpdata] = "1"
+#ARCHIVER_MODE[dumpdata] = True
 #
 # 6) the recipe (.bb and .inc):
-#ARCHIVER_MODE[recipe] = "1"
+#ARCHIVER_MODE[recipe] = True
 #
 # 7) Filter the license, the recipe whose license in
 #    COPYLEFT_LICENSE_INCLUDE will be included, and in
diff --git a/meta/lib/oeqa/selftest/cases/archiver.py b/meta/lib/oeqa/selftest/cases/archiver.py
index 22f83589c9e..347b73eae86 100644
--- a/meta/lib/oeqa/selftest/cases/archiver.py
+++ b/meta/lib/oeqa/selftest/cases/archiver.py
@@ -128,7 +128,7 @@ class Archiver(OESelftestTestCase):
         features = 'BBMULTICONFIG = "mc1 mc2"\n'
         features += 'INHERIT += "archiver"\n'
         features += 'ARCHIVER_MODE[src] = "original"\n'
-        features += 'ARCHIVER_MODE[diff] = "1"\n'
+        features += 'ARCHIVER_MODE[diff] = True\n'
         self.write_config(features)
 
         # We can use any machine in multiconfig as long as they are different
@@ -240,28 +240,28 @@ class Archiver(OESelftestTestCase):
 
     def test_archiver_mode_recipe(self):
         """
-        Test that the archiver works with `ARCHIVER_MODE[recipe] = "1"`.
+        Test that the archiver works with `ARCHIVER_MODE[recipe] = True`.
         """
 
         self._test_archiver_mode('patched', 'selftest-ed-native-1.21.1-r0-recipe.tar.xz',
-                                 'ARCHIVER_MODE[recipe] = "1"\n')
+                                 'ARCHIVER_MODE[recipe] = True\n')
 
     def test_archiver_mode_diff(self):
         """
-        Test that the archiver works with `ARCHIVER_MODE[diff] = "1"`.
+        Test that the archiver works with `ARCHIVER_MODE[diff] = True`.
         Exclusions controlled by `ARCHIVER_MODE[diff-exclude]` are not yet tested.
         """
 
         self._test_archiver_mode('patched', 'selftest-ed-native-1.21.1-r0-diff.gz',
-                                 'ARCHIVER_MODE[diff] = "1"\n')
+                                 'ARCHIVER_MODE[diff] = True\n')
 
     def test_archiver_mode_dumpdata(self):
         """
-        Test that the archiver works with `ARCHIVER_MODE[dumpdata] = "1"`.
+        Test that the archiver works with `ARCHIVER_MODE[dumpdata] = True`.
         """
 
         self._test_archiver_mode('patched', 'selftest-ed-native-1.21.1-r0-showdata.dump',
-                                 'ARCHIVER_MODE[dumpdata] = "1"\n')
+                                 'ARCHIVER_MODE[dumpdata] = True\n')
 
     def test_archiver_mode_mirror(self):
         """
@@ -403,7 +403,7 @@ class Archiver(OESelftestTestCase):
         bitbake('-c deploy_archives %s -f' % target)
         assert_dumpdata_present(False)
 
-        features += 'ARCHIVER_MODE[dumpdata] = "1"\n'
+        features += 'ARCHIVER_MODE[dumpdata] = True\n'
         self.write_config(features)
         bitbake('-c deploy_archives %s -f' % target)
         assert_dumpdata_present(True)
