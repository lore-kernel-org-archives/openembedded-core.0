Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.41738.1796071233125456427
 for <openembedded-core@lists.openembedded.org>;
 Mon, 30 Nov 2026 12:40:34 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@pengutronix.de header.s=20260414 header.b=AIkBaVo0;
 spf=pass (domain: pengutronix.de, ip: 185.203.200.13, mailfrom: m.felsch@pengutronix.de)
Received: from dude06.red.stw.pengutronix.de (dude06.red.stw.pengutronix.de [IPv6:2a0a:edc0:0:1101:1d::5c])
	(Authenticated sender: relay-from-dude06.red.stw.pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 54A42205AF2;
	Mon, 30 Nov 2026 21:40:26 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796071226;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=ipa7oKX4Vx87kK9XjNBp4vXQXME9dblFiAOS5Wmj6eE=;
	b=AIkBaVo0zEWF+FEN56U/TtRJq9qEghb+GmhdZVdjDNjfVqSHfsWMp7E+qsMRjvoHqhzcau
	sPnU8vBMjVaepC/xrRdsfjcEPPmB+cwwGew2H+Dyfm9E2vflf+tQXvTtajF2PQdu1QVTDT
	2PefkUbKZJ1FvjSi3MXlHaubVYE3BZpfNVCEr3HhWeUCEU7ijPrhj2Y85L/nCiFVEoGJCv
	POWnpa069rbJkaLmNGc9z0f3wbsMa1H9J086Zcb1SMyyOpCI9j/1TTytH0UemhsTK1rI6M
	S3bIdtTqTy1dHy/nX0V4KdTjZA5TdlBA6Ua07yrvspz3YmeYJMW0n8EyLIa/RA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796071226;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=ipa7oKX4Vx87kK9XjNBp4vXQXME9dblFiAOS5Wmj6eE=;
	b=BigIla9QGwz9PSqByZLpoS7sZmms+zka7BQulT6Dpeu6uMpPYduMo9wyPUXeFgpgmgkC7M
	3pVzduwlS6Km5e4uggWNKLudSV7HmDamGO8qJg0+pdsYWxpz6t/BWg9KFuFGXnSiN6ovA5
	LduVL0Plv40s9BIDOhQqnadBS670fJutMGH35EWxb/nX9hxKyxOIiaps5a6zFVG8lAaGwS
	yFMLyHMGnjSOVMYdlVdZ9ugmcjlIReF0n0v31wA1XWeLWlmgM5FFONLuq3A/AfGXz472cY
	KhjzeivHTd/YlAdAxe4M8KRxXep2dCw41JsbQTZrkoAQEPUah9ucB6DGUgeZRw==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=relay-from-dude06.red.stw.pengutronix.de smtp.mailfrom=m.felsch@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796071226; a=rsa-sha256;
	cv=none;
	b=JLSuEKqEx8pFCmbSIuatqBlfbjq6kItpreTGhPrzXDHfJ7Ft1+CBLuV4rWo8VpFKh3+3b7
	DqSlUjMtVetEfmrsB7amwZ0sPUBX2C+ZB9QiBHRM27v21DPR2/0UVkP+nBu9Yu8VLeZEin
	2g3nz4nbNTJQbkCm3UJSUz3bwD/Zhy58cTxSTAnrvA0eYL8n19/dPB5rPtAzRaBMfefMeu
	gLtvtQ4Zn4VQgtf0CT/H6SK+VwfInTVk9B3uoR1hDrZ79c2LsfMoB3rIcsDDRjo9kqgV+b
	xZqpItKmeWMd/3vfahKtJMpRDaJ40/43qMjlnhAqqZZOSfS8thmtxZ93/joiHA==
Received: from dude06.red.stw.pengutronix.de (localhost [IPv6:::1])
	by dude06.red.stw.pengutronix.de (Postfix) with ESMTP id 33A11642862;
	Mon, 30 Nov 2026 21:40:26 +0100 (CET)
From: Marco Felsch <m.felsch@pengutronix.de>
Date: Mon, 30 Nov 2026 21:40:27 +0100
Subject: [PATCH v4 3/3] classes/cargo-update-recipe-crates: support
 multiple Cargo.lock search directories
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-mfe-multi-cargo-lock-files-v4-3-a3ebce5cc283@pengutronix.de>
References: <20261130-mfe-multi-cargo-lock-files-v4-0-a3ebce5cc283@pengutronix.de>
In-Reply-To: <20261130-mfe-multi-cargo-lock-files-v4-0-a3ebce5cc283@pengutronix.de>
To: openembedded-core@lists.openembedded.org
Cc: peter.kjellerstedt@axis.com, paul@pbarker.dev, yocto@pengutronix.de, 
 Marco Felsch <m.felsch@pengutronix.de>
X-Mailer: b4 0.14.2
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 30 Nov 2026 20:40:43 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251649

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

Crates found in multiple lockfiles are listed only once, in the section
of the first Cargo.lock containing them; conflicting checksums for the
same crate version now fail the task. The crates.io warning now names the
lockfile it came from. Output for recipes with a single lockfile is
unchanged.

Signed-off-by: Marco Felsch <m.felsch@pengutronix.de>
---
 .../cargo-update-recipe-crates.bbclass             | 53 ++++++++++++++--------
 1 file changed, 33 insertions(+), 20 deletions(-)

diff --git a/meta/classes-recipe/cargo-update-recipe-crates.bbclass b/meta/classes-recipe/cargo-update-recipe-crates.bbclass
index 9f92f0a522979fde8f0b88abdefb9a03c0c651ee..449a1c5d81b92c686e9aea76648a55e88ec77efc 100644
--- a/meta/classes-recipe/cargo-update-recipe-crates.bbclass
+++ b/meta/classes-recipe/cargo-update-recipe-crates.bbclass
@@ -23,12 +23,12 @@ do_update_crates[doc] = "Update the recipe by reading Cargo.lock and write in ${
 
 RECIPE_UPGRADE_EXTRA_TASKS += "do_update_crates"
 
-# The directory where to search for Cargo.lock files
+# Space-separated list of directories where to search for Cargo.lock files.
+# Crates found in multiple Cargo.lock files are listed only once, in the
+# section of the first Cargo.lock file that contains them.
 CARGO_LOCK_SRC_DIR ??= "${S}"
 
 python do_update_crates() {
-    cargo_lock_src_dir = d.getVar("CARGO_LOCK_SRC_DIR")
-
     def get_legacy_checksums(crates, filename):
         # Old (v1) Cargo.lock files do not carry a 'checksum' field per
         # [[package]]; instead they are collected in the [metadata] table:
@@ -48,13 +48,13 @@ python do_update_crates() {
             checksums[(name, version, source)] = value
         return checksums
 
-    def get_crates(filename):
+    def get_crates(filename, src_dir, seen):
         try:
             import tomllib
         except ImportError:
             import bb._vendor.tomli as tomllib
 
-        c_list = '# from %s' % os.path.relpath(filename, cargo_lock_src_dir)
+        c_list = '# from %s' % os.path.relpath(filename, src_dir)
         c_list += '\nSRC_URI += " \\'
         with open(filename, 'rb') as fp:
             crates = tomllib.load(fp)
@@ -65,20 +65,31 @@ python do_update_crates() {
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
+        if not ncrates:
+            return None
 
         c_list += '\n"\n'
         c_list += cksum_list
@@ -90,23 +101,25 @@ python do_update_crates() {
     pn = d.getVar("PN")
     crates = f"# Autogenerated with 'bitbake -c update_crates {pn}'\n\n"
 
+    seen = {}
     found = False
-    for root, dirs, files in os.walk(cargo_lock_src_dir):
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
+    for cargo_lock_src_dir in d.getVar("CARGO_LOCK_SRC_DIR").split():
+        for root, dirs, files in os.walk(cargo_lock_src_dir):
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
 
     if not found:
-        raise ValueError(f"Unable to find any Cargo.lock in {cargo_lock_src_dir}")
+        raise ValueError(f"Unable to find any Cargo.lock in '{d.getVar('CARGO_LOCK_SRC_DIR')}'")
 
     target_file = d.expand("${THISDIR}/${BPN}-crates.inc")
     with open(target_file, 'w') as f:

-- 
2.47.3

