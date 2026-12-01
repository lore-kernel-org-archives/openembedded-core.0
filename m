Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.14699.1796142089388118665
 for <openembedded-core@lists.openembedded.org>;
 Tue, 01 Dec 2026 08:21:30 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@pengutronix.de header.s=20260414 header.b=MeJWJX6C;
 spf=pass (domain: pengutronix.de, ip: 185.203.200.13, mailfrom: m.felsch@pengutronix.de)
Received: from dude06.red.stw.pengutronix.de (dude06.red.stw.4.pengutronix.de [10.17.1.27])
	(Authenticated sender: relay-from-dude06.red.stw.pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id C412B205AAF;
	Tue, 01 Dec 2026 17:21:22 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796142082;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=4LJTR0fzjTNCDC4OGdrhpFaKGJb5tJPwlb0LYods/EI=;
	b=MeJWJX6CZqndsOaqdZMK/FJM2xc+xHrwH6rVKVCNJpXJlQsgt09hN/JkLmkBOrEys4395J
	032ojG3yxu//MI6C0Hp3JzfNp9cPwQwjyTZUvFQeILPqcsknOoTG50E6euBFmgmYNyBMXC
	FEJGAq7TKpF0gpz4yNqbK2+8xoUrdNKNsEVDYJ6NsgtqqNRz+R5ApwOaWLVRrhsHkJkrDH
	h6sulJY37ffP0tkec9MISKDxFGgI3K7N59BlNJh+vUyeWE84rhrnTx21igi9pb+Hg1zE2+
	Lnbw832VxnnWHA92DGBdkh2BC5NKY4y0yoFnrYu8fIKSC31QihhEBHEviVydEQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796142082;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=4LJTR0fzjTNCDC4OGdrhpFaKGJb5tJPwlb0LYods/EI=;
	b=CG7mADWf+5HzBwygdIubUYEebnHcYKgGZOBg+8qk2Quq+/tCoe6jXecTKPY6Ia0Lc6sBFC
	XhP0/mzYZ0o4sC6OXL6ralheollBge6jqxXE5JGz88BQwUnxD17+ChlPla65Zqy4akOCWG
	GnV0ZRI9So4MygLgyz1GGXmLTSD0r4FK7XhfPdLAPLtzMppddNQXt6Yuo2Z9KPtw26Hhf4
	OgyEWksJpKnu+tfgCX+niq6+E8/WDXuaMFnxPwL+VoGdh8AwX6jq6YpLJYIEe8UBFVjrzc
	etP6ny1B+sCNUlY1fYWnnVtgUc2hHQfUToaEmc5Lwbw/AQZJJsah8QvmgCQoiA==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=relay-from-dude06.red.stw.pengutronix.de smtp.mailfrom=m.felsch@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796142082; a=rsa-sha256;
	cv=none;
	b=FqvgraeTLbfiemHf+dmVbIV9UDqtdlXxnjNumxr+lK4ZJYB25TzXwvWVLB1pbjjfab+wk1
	VJNbhxRLrCKGR/weWZICw1FTMAOaVby9HXne3w4X3ACuLq0hiT9yKv/zbqiM7hWcl1i80H
	9nLb+Mkmg0yUeZzm2jucW08CaMhLMvKkCMLGEFeLfcStjYIP9I4+lohNmC55q8pl26OT8V
	I5Y+CUK4evh0wLOzlcmQzXapAlqkfgzx0d494uuoW8E/9RiaZHGyyrxgPLNK7/nbRG8neK
	uznCyHuSn0Cb+srLW43TBPSKh6hROdcJ7GO+Uwlmdd0zsgkj7M3Ps3X7gvVVIw==
Received: from dude06.red.stw.pengutronix.de (localhost [IPv6:::1])
	by dude06.red.stw.pengutronix.de (Postfix) with ESMTP id 99BED642849;
	Tue, 01 Dec 2026 17:21:22 +0100 (CET)
From: Marco Felsch <m.felsch@pengutronix.de>
Date: Tue, 01 Dec 2026 17:21:19 +0100
Subject: [PATCH v5 4/4] classes/cargo-update-recipe-crates: support
 multiple Cargo.lock search directories
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-mfe-multi-cargo-lock-files-v5-4-6c4eae24ec27@pengutronix.de>
References: <20261201-mfe-multi-cargo-lock-files-v5-0-6c4eae24ec27@pengutronix.de>
In-Reply-To: <20261201-mfe-multi-cargo-lock-files-v5-0-6c4eae24ec27@pengutronix.de>
To: openembedded-core@lists.openembedded.org
Cc: peter.kjellerstedt@axis.com, paul@pbarker.dev, 
 antoine.lubineau@tld-robotics.com, yocto@pengutronix.de, 
 Marco Felsch <m.felsch@pengutronix.de>
X-Mailer: b4 0.14.2
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 01 Dec 2026 16:21:33 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251755

Recipes using cargo's -Z build-std must also vendor the standard
library's dependencies. The std sources staged by rust-native
(.../rustlib/src/rust/library) ship a Cargo.lock but no vendor
directory, so those crates need crate:// entries in SRC_URI as well.
Until now only a single directory could be scanned (CARGO_LOCK_SRC_DIR),
which forced the std crate list to be maintained by hand and go stale on
toolchain upgrades, breaking do_compile with:

  error: failed to select a version for the requirement
  `cfg-if = "^1.0"` (locked to 1.0.4)

Keep the existing CARGO_LOCK_SRC_DIR and extend it to support a
space-separated list of directories, to allow:

  CARGO_LOCK_SRC_DIR = "${S} ${STAGING_LIBDIR_NATIVE}/rustlib/src/rust/library"

This way the behavior can be backported.

Since such entries point into the recipe sysroot, do_update_crates now
runs after do_prepare_recipe_sysroot. For cargo recipes this only pulls
in the DEPENDS they need anyway, e.g. rust-native.

As before for the single directory, each entry must exist and contain at
least one Cargo.lock, otherwise the task fails. Crates found in multiple
lockfiles are listed only once, in the section of the first Cargo.lock
containing them, following the order of CARGO_LOCK_SRC_DIR; conflicting
checksums for the same crate version fail the task. The crates.io
warning now names the lockfile it came from. Output for recipes with a
single lockfile is unchanged.

Signed-off-by: Marco Felsch <m.felsch@pengutronix.de>
---
 .../cargo-update-recipe-crates.bbclass             | 78 ++++++++++++++--------
 1 file changed, 50 insertions(+), 28 deletions(-)

diff --git a/meta/classes-recipe/cargo-update-recipe-crates.bbclass b/meta/classes-recipe/cargo-update-recipe-crates.bbclass
index 9db08c08f87a28c7be8f33fa98ceb1bdbec539c8..e15019f99794fb97e654aa5160cdccf3b15534f8 100644
--- a/meta/classes-recipe/cargo-update-recipe-crates.bbclass
+++ b/meta/classes-recipe/cargo-update-recipe-crates.bbclass
@@ -17,17 +17,23 @@
 ##
 ## To perform the update: bitbake -c update_crates recipe-name
 
-addtask do_update_crates after do_patch
+addtask do_update_crates after do_patch do_prepare_recipe_sysroot
 do_update_crates[nostamp] = "1"
 do_update_crates[doc] = "Update the recipe by reading Cargo.lock and write in ${THISDIR}/${BPN}-crates.inc"
 
 RECIPE_UPGRADE_EXTRA_TASKS += "do_update_crates"
 
-# The directory where to search for Cargo.lock files
+# Space-separated list of directories where to search for Cargo.lock files.
+# Each directory must exist and contain at least one Cargo.lock file.
+# Crates found in multiple Cargo.lock files are listed only once, in the
+# section of the first Cargo.lock file that contains them, following the
+# order of the directories listed here.
 CARGO_LOCK_SRC_DIR ??= "${S}"
 
 python do_update_crates() {
-    cargo_lock_src_dir = d.getVar("CARGO_LOCK_SRC_DIR")
+    cargo_lock_src_dirs = d.getVar("CARGO_LOCK_SRC_DIR").split()
+    if not cargo_lock_src_dirs:
+        raise ValueError("CARGO_LOCK_SRC_DIR is empty")
 
     def get_legacy_checksums(crates, filename):
         # Old (v1) Cargo.lock files do not carry a 'checksum' field per
@@ -48,13 +54,13 @@ python do_update_crates() {
             checksums[(name, version, source)] = value
         return checksums
 
-    def get_crates(filename):
+    def get_crates(filename, src_dir, seen):
         try:
             import tomllib
         except ImportError:
             import bb._vendor.tomli as tomllib
 
-        c_list = '# from %s' % os.path.relpath(filename, cargo_lock_src_dir)
+        c_list = '\n# from %s' % os.path.relpath(filename, src_dir)
         c_list += '\nSRC_URI += " \\'
         with open(filename, 'rb') as fp:
             crates = tomllib.load(fp)
@@ -65,20 +71,32 @@ python do_update_crates() {
         crates_candidates = list(filter(lambda c: 'crates.io' in c.get('source', ''), crates['package']))
 
         if not crates_candidates:
-            bb.warn("Unable to find any candidate crates that use crates.io")
+            bb.warn("Unable to find any candidate crates that use crates.io in %s" % filename)
             return None
 
         # Update crates uri and their checksum, to avoid name clashing on the checksum
         # we need to rename crates with name and version to have a unique key
+        # Crates already emitted for a previous Cargo.lock are skipped.
         cksum_list = ''
+        ncrates = 0
         for c in crates_candidates:
             rename = "%s-%s" % (c['name'], c['version'])
             checksum = c.get('checksum')
             if checksum is None:
                 checksum = legacy_checksums.get((c['name'], c['version'], c['source']))
+            if rename in seen:
+                if seen[rename] != checksum:
+                    raise ValueError(f"Conflicting checksums for crate {rename}")
+                continue
             c_list += '\n    crate://crates.io/%s/%s \\' % (c['name'], c['version'])
             if checksum is not None:
                 cksum_list += '\nSRC_URI[%s.sha256sum] = "%s"' % (rename, checksum)
+                seen[rename] = checksum
+            ncrates += 1
+
+        # All crates were already emitted for a previous Cargo.lock
+        if not ncrates:
+            return ''
 
         c_list += '\n"\n'
         c_list += cksum_list
@@ -88,28 +106,32 @@ python do_update_crates() {
     import os
 
     pn = d.getVar("PN")
-    crates = f"# Autogenerated with 'bitbake -c update_crates {pn}'\n\n"
-
-    found = False
-    for root, dirs, files in os.walk(cargo_lock_src_dir):
-        # os.walk() order depends on the filesystem, sort to get a
-        # reproducible output across hosts
-        dirs.sort()
-        # ignore git and patches directories
-        if root.startswith(os.path.join(cargo_lock_src_dir, '.pc')):
-            continue
-        if root.startswith(os.path.join(cargo_lock_src_dir, '.git')):
-            continue
-        for file in files:
-            if file == 'Cargo.lock':
-                cargo_lock_path = os.path.join(root, file)
-                c = get_crates(cargo_lock_path)
-                if c is not None:
-                    crates += c
-                    found = True
-
-    if not found:
-        raise ValueError(f"Unable to find any Cargo.lock in {cargo_lock_src_dir}")
+    crates = f"# Autogenerated with 'bitbake -c update_crates {pn}'\n"
+
+    seen = {}
+    for cargo_lock_src_dir in cargo_lock_src_dirs:
+        if not os.path.isdir(cargo_lock_src_dir):
+            raise ValueError(f"CARGO_LOCK_SRC_DIR entry {cargo_lock_src_dir} does not exist")
+        found = False
+        for root, dirs, files in os.walk(cargo_lock_src_dir):
+            # os.walk() order depends on the filesystem, sort to get a
+            # reproducible output across hosts
+            dirs.sort()
+            # ignore git and patches directories
+            if root.startswith(os.path.join(cargo_lock_src_dir, '.pc')):
+                continue
+            if root.startswith(os.path.join(cargo_lock_src_dir, '.git')):
+                continue
+            for file in files:
+                if file == 'Cargo.lock':
+                    cargo_lock_path = os.path.join(root, file)
+                    c = get_crates(cargo_lock_path, cargo_lock_src_dir, seen)
+                    if c is not None:
+                        crates += c
+                        found = True
+
+        if not found:
+            raise ValueError(f"Unable to find any Cargo.lock in {cargo_lock_src_dir}")
 
     target_file = d.expand("${THISDIR}/${BPN}-crates.inc")
     with open(target_file, 'w') as f:

-- 
2.47.3

