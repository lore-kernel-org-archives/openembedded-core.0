Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.32459.1798229810357888181
 for <openembedded-core@lists.openembedded.org>;
 Fri, 25 Dec 2026 12:16:50 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=VqfGlYST;
 spf=pass (domain: konsulko.com, ip: 209.85.221.41, mailfrom: filipe.pires@konsulko.com)
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4f1540b4945so510430f8f.1
        for <openembedded-core@lists.openembedded.org>; Fri, 25 Dec 2026 12:16:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1798229809; x=1798834609; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=se+xl8hYrRcBZvBzY0waR52otHghyaK0inI2kUOhp8Q=;
        b=VqfGlYSTVgE2Drh4AgvAS5NCzifXwUo0lMEfH+iL+z8R5p4C+ZOpqb9qEegx/Gwrgt
         ITlx3nTzNxTVy+YllDX3hlZC1SMclmRs8deXv/MPv61tQuNCA6Nkyn7ScjDtIy90pZtw
         +DDrPOVXzzle5Fj8sINUUpTDdndOXfYVRtXAo=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798229809; x=1798834609;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=se+xl8hYrRcBZvBzY0waR52otHghyaK0inI2kUOhp8Q=;
        b=dG6JIcVP82Y51XB/XMNtlZsNlX1QCIFUVQKXbqWgadsb47OfG3l0C7d1r1ShEdIWAr
         ffhQ6lSGnxpS5ikJhAhIzOrDXYLmwGRYeaAiwRni8cOjxP6DChGGv2QJG5CjvDQ0bX0L
         EhsWFTBMcOWKZh75x4fGx0MB2KX66rw+tDkYIniK4lptO7gbyYEg/0vf6KPJqsaYlxi+
         uI2vvlY/kmer0Dd7GGMRqc0Rp1Tlv8WPqw1uqun8bRFhUXfW8fz7rvYp9oCN4ctQlrsm
         DIR7bSV4dBSINZQf4QeIG7Gv/WMca/jXSGlVFoVwfJodEmtNUM/NT5FqjGuW5RPa1sPS
         /MeQ==
X-Gm-Message-State: AB4q+uEmdAyVhD6Mpf9o5D4x9QR6UhSJGRA0dq2ZY0p5WdswVKqVjGfR
	KBMba0IwfUNi5Oh8T63hCkiGjVhwRGzmQdkExNQ4IJcX5/jy+3jV1AqXJxCuY02fihuTwfZi95m
	rXAQ/Wek=
X-Gm-Gg: AZFdTZfVhcNa6WiFJDgdHy1majNwZtK1v1dWXD1j1CgsDL41C2TrGdwQPeBBxV8f0Mo
	/UP89gcZpt9AKn8z7IKac6ch4r0hYGnNpjI9NopMxcan4QXPdyrq5PCjDiVBUh1bAdM6Eu1uH1j
	HEKeGiflEGUdma9sT8xCaHLeYRSIKay2hSPEr0jXTS8njmQl1EnB3ZjDxKAGc2N03itV6pDmTOE
	V4zCjCDFrEDAQXLg3cPrkhvOL7ryjBi5NHbsRaRvd46D5XQT01vn3v6zN0WMmRW4tliDI8mp7kP
	/qkFjaC04xKeuxO+xGcnjGQWdjemw2ANetOrNCRnujDHtKrgT7jERtZlESVhX3pcDPIsL4E4pRB
	/tIVgCnAXzWu1t7mlttc8sOsS/wvMCWsmsiqwh6shADVPXk9fNiKg4ibwC1xPPw3M1//om2YSgf
	q8ksIBG3JemCTxBdNOWPRP0+hkPiOSAXorL5aE6o4HI3ZSAX2Eqb1l6ceNZDfIuHTW14wDTyfTd
	+gzvBxHuQU9p3vajvMorEsIysd4DBkusWgH+yiN6ptlbB1uPUgXzjZAfClpu7oSnJ709ajzg1n2
	NFD9PLSWlz8ayhBIw8cC2KfNJ+s2ZLi5dN8zoNfC1MBzpPCzGVYleXeN/GaseEantFGxjEB866/
	/P/mH3kVSka86cwTha4lECA==
X-Received: by 2002:a05:6000:18a3:b0:4f1:5b80:8264 with SMTP id ffacd0b85a97d-4f15b808429mr3113451f8f.27.1798229808579;
        Fri, 25 Dec 2026 12:16:48 -0800 (PST)
Return-Path: <filipe.pires@konsulko.com>
Received: from thinkpad.lan ([2001:818:c3da:6c00:a4e3:eb54:80ab:d9ad])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f0a61d2a20sm23706628f8f.7.2026.12.25.12.16.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 12:16:48 -0800 (PST)
From: Filipe Pires <filipe.pires@konsulko.com>
To: openembedded-core@lists.openembedded.org
Cc: Filipe Pires <filipe.pires@konsulko.com>
Subject: [PATCH] oe-pkgdata-util: prefer a real package over packages that RPROVIDE it
Date: Fri, 25 Dec 2026 20:16:47 +0000
Message-ID: <20261225201647.1499311-1-filipe.pires@konsulko.com>
X-Mailer: git-send-email 2.49.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 25 Dec 2026 20:16:53 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253675
Content-Type: text/plain; charset="utf-8"

list-pkg-files, lookup-recipe and package-info check runtime-rprovides
before the package itself, so once any package RPROVIDES a name, the
real package of that name is hidden. Building an SDK is enough, as
target-sdk-provides-dummy RPROVIDES bash, busybox, perl and others:

  $ oe-pkgdata-util lookup-recipe bash
  bash is in the RPROVIDES of target-sdk-provides-dummy:
  target-sdk-provides-dummy

Only fall back to the RPROVIDES lookup when no package of that name
exists.

The pkgdata selftest cleaned target-sdk-provides-dummy to work around
this. Build it instead, and check list-pkg-files and package-info for
busybox as well.

[YOCTO #14523]

Signed-off-by: Filipe Pires <filipe.pires@konsulko.com>
---
 meta/lib/oeqa/selftest/cases/pkgdata.py | 13 +++++++++++--
 scripts/oe-pkgdata-util                 |  8 +++++---
 2 files changed, 16 insertions(+), 5 deletions(-)

diff --git a/meta/lib/oeqa/selftest/cases/pkgdata.py b/meta/lib/oeqa/selftest/cases/pkgdata.py
index 082c69f8..252c3154 100644
--- a/meta/lib/oeqa/selftest/cases/pkgdata.py
+++ b/meta/lib/oeqa/selftest/cases/pkgdata.py
@@ -18,8 +18,9 @@ class OePkgdataUtilTests(OESelftestTestCase):
         super().setUpClass()
         # Ensure we have the right data in pkgdata
         cls.logger.info('Running bitbake to generate pkgdata')
-        bitbake('target-sdk-provides-dummy -c clean')
-        bitbake('busybox zlib m4')
+        # target-sdk-provides-dummy RPROVIDES busybox, which must not hide
+        # the real busybox package
+        bitbake('busybox zlib m4 target-sdk-provides-dummy')
 
     def test_lookup_pkg(self):
         # Forward tests
@@ -66,6 +67,10 @@ class OePkgdataUtilTests(OESelftestTestCase):
         self.assertEqual(result.status, 1, "Status different than 1. output: %s" % result.output)
         self.assertEqual(result.output, 'ERROR: The following packages could not be found: nonexistentpkg')
 
+    def test_package_info(self):
+        result = runCmd('oe-pkgdata-util package-info busybox')
+        self.assertEqual(result.output.split()[2], 'busybox', "package-info output: %s" % result.output)
+
     def test_list_pkgs(self):
         # No arguments
         result = runCmd('oe-pkgdata-util list-pkgs')
@@ -133,6 +138,10 @@ class OePkgdataUtilTests(OESelftestTestCase):
         self.assertIn('zlib-doc', files, "listed pkgs. files: %s" %result.output)
         self.assertIn(os.path.join(includedir, 'zlib.h'), files['zlib-dev'])
         self.assertIn(os.path.join(mandir, 'man3/zlib.3'), files['zlib-doc'])
+        # Test a package that is also in the RPROVIDES of another package
+        result = runCmd('oe-pkgdata-util list-pkg-files busybox')
+        files = splitoutput(result.output)
+        self.assertTrue(files.get('busybox'), "listed pkgs. files: %s" % result.output)
         # Test runtime package name
         result = runCmd('oe-pkgdata-util list-pkg-files -r libz1 libz-dev')
         files = splitoutput(result.output)
diff --git a/scripts/oe-pkgdata-util b/scripts/oe-pkgdata-util
index acefae24..06c7abe4 100755
--- a/scripts/oe-pkgdata-util
+++ b/scripts/oe-pkgdata-util
@@ -290,7 +290,8 @@ def lookup_recipe(args):
     for pkg in pkgs:
         providepkgpath = os.path.join(args.pkgdata_dir, "runtime-rprovides", pkg)
         rprovides = os.listdir(providepkgpath) if os.path.isdir(providepkgpath) else []
-        if rprovides:
+        # A real package of that name wins over packages that RPROVIDE it
+        if rprovides and not os.path.exists(os.path.join(args.pkgdata_dir, "runtime-reverse", pkg)):
             for f in rprovides:
                 if f != pkg:
                     print("%s is in the RPROVIDES of %s:" % (pkg, f))
@@ -357,7 +358,8 @@ def package_info(args):
     for pkg in packages:
         providepkgpath = os.path.join(args.pkgdata_dir, "runtime-rprovides", pkg)
         rprovides = os.listdir(providepkgpath) if os.path.isdir(providepkgpath) else []
-        if rprovides:
+        # A real package of that name wins over packages that RPROVIDE it
+        if rprovides and not os.path.exists(os.path.join(args.pkgdata_dir, "runtime-reverse", pkg)):
             for f in rprovides:
                 if f != pkg:
                     print("%s is in the RPROVIDES of %s:" % (pkg, f))
@@ -510,7 +512,7 @@ def list_pkg_files(args):
         else:
             providepkgpath = os.path.join(args.pkgdata_dir, "runtime-rprovides", pkg)
             rprovides = os.listdir(providepkgpath) if os.path.isdir(providepkgpath) else []
-            if rprovides:
+            if rprovides and not os.path.exists(os.path.join(args.pkgdata_dir, "runtime", pkg)):
                 for f in rprovides:
                     if f != pkg:
                         print("%s is in the RPROVIDES of %s:" % (pkg, f))
-- 
2.49.0

