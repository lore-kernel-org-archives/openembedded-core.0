Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.77554.1797261739534967310
 for <openembedded-core@lists.openembedded.org>;
 Mon, 14 Dec 2026 07:22:19 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@linuxfoundation.org header.s=google header.b=JHorJpui;
 spf=pass (domain: linuxfoundation.org, ip: 209.85.128.48, mailfrom: richard.purdie@linuxfoundation.org)
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bd829e7984so8663405e9.0
        for <openembedded-core@lists.openembedded.org>; Mon, 14 Dec 2026 07:22:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1797261738; x=1797866538; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=+zdMkkp8B2JsCo8ptUe92aFzU/gKDd2H3PIu5h4mDv4=;
        b=JHorJpuiHQ8o9viBoHpDxp+xdQEWzJT3PsV/2XcnbwI7lOqLQVs+7TuH16WQ36LvWv
         ZjzdZka9DuFZybdUHMp7HYU0px7Tu/pL+0bz2uh7WeAGN+IUzNZVsJaZvbQj28HGCE2v
         Ne6e+dUQFnjfD5YLBejWn9KA+rcCrVXvZB+Pc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797261738; x=1797866538;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=+zdMkkp8B2JsCo8ptUe92aFzU/gKDd2H3PIu5h4mDv4=;
        b=jlIHw/UP70Be2VxMkgZU/7ZMbU6cQLdOZzD/QYKCXGXkXWSr2mpSjZ1Q4qj2CYu8UI
         u/p+0LuORAdR7VtUMuNHwhMgODsnjTY7+HIFETVpvdMXmb6BZYFdOQ5HaXNi4+yyLl6s
         mbsHEIRP4tQIFLfisbRf+NpZx9qrQkasOP2m18ptedWrC3tyg48sdW3qcVlp3ayyS21h
         oc4OH+8VAZ7Z33iQjYB0WuMOSDhz9jHkA68Vl6j7ou18Ar3gjcNZhHegJjAvWDBpCDEU
         Jf8/olazP16GmfSFdDyIQ20R5LwKwA7TBdRwc/Z/4IU6rJHHb18sHMeqhYXbfV4dqvQb
         iaYQ==
X-Gm-Message-State: APuU4Z/5Sa5gFxig18ibb5TRMcsBuRLNVdWdIc7GZgGohPXf2ZzofoHz
	tyM8+3O73Axla0ViebuPhaTY4wN54K9B9OIxoeICm2dyYzMuYWvCm0Smx28uIqIc5An79hFjRlW
	WfSBn/es=
X-Gm-Gg: AZFdTZfSvCa02QABiC6SGqAuH7NGHozT867yYsZbVhvbOoGQ9rWP4UGkOsEPYP+mcyb
	3mlDxBduLzIdaL/Z3G/cjvnre6YCmNFQe5b/bQqM0z91FA46vSEge0/QTCXIVFlu1M5LWRZyVsC
	XQBIvyBzNuJyDBUQptzp6loc8bqvqCehskwRawh+zO2YYBmSaC/Txz88vF13nVfXtxjj33Jnv5W
	LHw2WlL3UArIxFgDFborRbPVSlrxpoblJNvOOckInYbjHv/NuBrOZZvBdxQV/JMP8KQQ9r5n5BO
	dM6wj9YysgtebfaA6/P8s3E6kZXeCRRcLiX/UvyTuYTtzlsdhe1ogzuo9NUH5ppAl3WnAFPYtxf
	hHbrNuUS251aFiugJElY0e7J9FNk1Je9JBv92xRJy/+Qq0NLxckrIUqIH/Z66TycxuWXN5cxwhB
	6ZZgdQEyKr6PIIbKDl1+PpxFFhOSHdf260uH8iscP1q0a6QoTsKT7eyc745VbrUAwDIu0RH05VC
	38X4drVEN2KMhE+mindybSRKQYMB1aQVpI/IpLWZeNWkFePGGoMXcQsGB5mvaUYyaj6YGkz+Q79
	9rjyIuv6CI0palw+Rpm+yfv6tKwEg2+4/JBPVUiYEtaQ19x2hWG+YS98
X-Received: by 2002:a05:600c:4ecc:b0:4bd:812a:58a with SMTP id 5b1f17b1804b1-4bd812a077fmr72104535e9.3.1797261738043;
        Mon, 14 Dec 2026 07:22:18 -0800 (PST)
Return-Path: <richard.purdie@linuxfoundation.org>
Received: from max.int.rpsys.net ([2001:8b0:aba:5f3c:3156:10ef:b35:2278])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd88439372sm16577845e9.1.2026.12.14.07.22.16
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:22:17 -0800 (PST)
From: Richard Purdie <richard.purdie@linuxfoundation.org>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH 15/26] archiver: Use getBool() for BB_GENERATE_MIRROR_TARBALLS
Date: Mon, 14 Dec 2026 15:21:46 +0000
Message-ID: <20261214152157.592491-15-richard.purdie@linuxfoundation.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261214152157.592491-1-richard.purdie@linuxfoundation.org>
References: <20261214152157.592491-1-richard.purdie@linuxfoundation.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 14 Dec 2026 15:22:24 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252827
Content-Type: text/plain; charset="utf-8"

BitBake now reads BB_GENERATE_MIRROR_TARBALLS and
BB_GENERATE_SHALLOW_TARBALLS with getBool(), so default the former to
False, read it the same way in archiver, and set both to True in the
autobuilder fragment and the archiver selftests.

AI-Generated: Uses Claude Opus 5.5
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
---
 meta/classes/archiver.bbclass                      |  4 ++--
 meta/conf/distro/include/default-distrovars.inc    |  2 +-
 .../fragments/yocto-autobuilder/autobuilder.conf   |  2 +-
 meta/lib/oeqa/selftest/cases/archiver.py           | 14 +++++++-------
 4 files changed, 11 insertions(+), 11 deletions(-)

diff --git a/meta/classes/archiver.bbclass b/meta/classes/archiver.bbclass
index e9ef0f86251..f53a840ab93 100644
--- a/meta/classes/archiver.bbclass
+++ b/meta/classes/archiver.bbclass
@@ -328,7 +328,7 @@ python do_ar_mirror() {
     dl_dir = d.getVar('DL_DIR')
     mirror_exclusions = (d.getVar('ARCHIVER_MIRROR_EXCLUDE') or '').split()
     mirror_mode = d.getVarFlag('ARCHIVER_MODE', 'mirror')
-    have_mirror_tarballs = oe.types.boolean(d.getVar('BB_GENERATE_MIRROR_TARBALLS'))
+    have_mirror_tarballs = d.getBool('BB_GENERATE_MIRROR_TARBALLS')
 
     if mirror_mode == 'combined':
         destdir = d.getVar('ARCHIVER_COMBINED_MIRRORDIR')
@@ -338,7 +338,7 @@ python do_ar_mirror() {
         bb.fatal('Invalid ARCHIVER_MODE[mirror]: %s' % (mirror_mode))
 
     if not have_mirror_tarballs:
-        bb.fatal('Using `ARCHIVER_MODE[src] = "mirror"` depends on setting `BB_GENERATE_MIRROR_TARBALLS = "1"`')
+        bb.fatal('Using `ARCHIVER_MODE[src] = "mirror"` depends on setting `BB_GENERATE_MIRROR_TARBALLS = True`')
 
     def is_excluded(url):
         for prefix in mirror_exclusions:
diff --git a/meta/conf/distro/include/default-distrovars.inc b/meta/conf/distro/include/default-distrovars.inc
index 22b91d29280..76b24a857fc 100644
--- a/meta/conf/distro/include/default-distrovars.inc
+++ b/meta/conf/distro/include/default-distrovars.inc
@@ -40,7 +40,7 @@ COMMERCIAL_VIDEO_PLUGINS ?= ""
 COMMON_LICENSE_DIR ??= "${COREBASE}/meta/files/common-licenses"
 LICENSE_PATH ??= ""
 
-BB_GENERATE_MIRROR_TARBALLS ??= "0"
+BB_GENERATE_MIRROR_TARBALLS ??= False
 
 NO32LIBS ??= "1"
 
diff --git a/meta/conf/fragments/yocto-autobuilder/autobuilder.conf b/meta/conf/fragments/yocto-autobuilder/autobuilder.conf
index ca2fde65d47..aa8b9b4c38b 100644
--- a/meta/conf/fragments/yocto-autobuilder/autobuilder.conf
+++ b/meta/conf/fragments/yocto-autobuilder/autobuilder.conf
@@ -4,7 +4,7 @@ BB_CONF_FRAGMENT_DESCRIPTION = "Default variables for Yocto Project Autobuilder
 QEMU_USE_KVM ?= True
 INHERIT += 'report-error'
 PREMIRRORS = ''
-BB_GENERATE_MIRROR_TARBALLS = '1'
+BB_GENERATE_MIRROR_TARBALLS = True
 IMAGE_CLASSES += 'testimage'
 SDK_EXT_TYPE = 'minimal'
 SDK_INCLUDE_TOOLCHAIN = '1'
diff --git a/meta/lib/oeqa/selftest/cases/archiver.py b/meta/lib/oeqa/selftest/cases/archiver.py
index 629b5eb63a3..22f83589c9e 100644
--- a/meta/lib/oeqa/selftest/cases/archiver.py
+++ b/meta/lib/oeqa/selftest/cases/archiver.py
@@ -191,7 +191,7 @@ class Archiver(OESelftestTestCase):
         features = 'INHERIT += "archiver"\n'
         features += 'ARCHIVER_MODE[src] = "original"\n'
         features += 'BB_GIT_SHALLOW = "1"\n'
-        features += 'BB_GENERATE_SHALLOW_TARBALLS = "1"\n'
+        features += 'BB_GENERATE_SHALLOW_TARBALLS = True\n'
         features += 'DL_DIR = "${TOPDIR}/downloads-shallow"\n'
         self.write_config(features)
 
@@ -269,7 +269,7 @@ class Archiver(OESelftestTestCase):
         """
 
         self._test_archiver_mode('mirror', 'ed-1.21.1.tar.lz',
-                                 'BB_GENERATE_MIRROR_TARBALLS = "1"\n')
+                                 'BB_GENERATE_MIRROR_TARBALLS = True\n')
 
     def test_archiver_mode_mirror_excludes(self):
         """
@@ -283,7 +283,7 @@ class Archiver(OESelftestTestCase):
 
         features = 'INHERIT += "archiver"\n'
         features += 'ARCHIVER_MODE[src] = "mirror"\n'
-        features += 'BB_GENERATE_MIRROR_TARBALLS = "1"\n'
+        features += 'BB_GENERATE_MIRROR_TARBALLS = True\n'
         features += 'ARCHIVER_MIRROR_EXCLUDE = "${GNU_MIRROR}"\n'
         self.write_config(features)
 
@@ -307,7 +307,7 @@ class Archiver(OESelftestTestCase):
         features = 'INHERIT += "archiver"\n'
         features += 'ARCHIVER_MODE[src] = "mirror"\n'
         features += 'ARCHIVER_MODE[mirror] = "combined"\n'
-        features += 'BB_GENERATE_MIRROR_TARBALLS = "1"\n'
+        features += 'BB_GENERATE_MIRROR_TARBALLS = True\n'
         features += 'COPYLEFT_LICENSE_INCLUDE = "*"\n'
         self.write_config(features)
 
@@ -328,7 +328,7 @@ class Archiver(OESelftestTestCase):
         features = 'INHERIT += "archiver"\n'
         features += 'ARCHIVER_MODE[src] = "mirror"\n'
         features += 'ARCHIVER_MODE[mirror] = "combined"\n'
-        features += 'BB_GENERATE_MIRROR_TARBALLS = "1"\n'
+        features += 'BB_GENERATE_MIRROR_TARBALLS = True\n'
         features += 'COPYLEFT_LICENSE_INCLUDE = "*"\n'
         self.write_config(features)
 
@@ -352,10 +352,10 @@ class Archiver(OESelftestTestCase):
         features = 'INHERIT += "archiver"\n'
         features += 'ARCHIVER_MODE[src] = "mirror"\n'
         features += 'ARCHIVER_MODE[mirror] = "combined"\n'
-        features += 'BB_GENERATE_MIRROR_TARBALLS = "1"\n'
+        features += 'BB_GENERATE_MIRROR_TARBALLS = True\n'
         features += 'COPYLEFT_LICENSE_INCLUDE = "*"\n'
         features += 'BB_GIT_SHALLOW = "1"\n'
-        features += 'BB_GENERATE_SHALLOW_TARBALLS = "1"\n'
+        features += 'BB_GENERATE_SHALLOW_TARBALLS = True\n'
         features += 'DL_DIR = "${TOPDIR}/downloads-shallow"\n'
         self.write_config(features)
 
