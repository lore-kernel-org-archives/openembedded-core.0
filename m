Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.1071.1796837746980139160
 for <openembedded-core@lists.openembedded.org>;
 Wed, 09 Dec 2026 09:35:47 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@pengutronix.de header.s=20260414 header.b=Zcr0fV8U;
 spf=pass (domain: pengutronix.de, ip: 185.203.200.13, mailfrom: m.felsch@pengutronix.de)
Received: from dude06.red.stw.pengutronix.de (dude06.red.stw.4.pengutronix.de [10.17.1.27])
	(Authenticated sender: relay-from-dude06.red.stw.pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id E3154205B83;
	Wed, 09 Dec 2026 18:35:40 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796837740;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=hg6KkE3lQhKOfAKUzFvvGrJXRFMc0HIjj4xtwg6Q/Vs=;
	b=Zcr0fV8UlKcsWH5RLRY8ubmA5MZnJZGdnxwBJabL0q4ymY4nAUo6BHCHbGY01pevKJleFD
	+Scu54GUzrc7LwPwUdl6bGoPVslr3jy/0TZ299BgTp1i5U/zY7Z7WsE51zUgiqxatSppom
	eRYZ/UxwOXHH/mjyI51T8FqIwJw/IQmz3GNzzmmRq3mW1IzXH2ogxwWBpm5MzMaBxWpNMb
	q0wOP8NeWa+X+sp8mXd2dDEDRy8sWM7FZ9DykpJsC0RnSlhTGq2oyrfrR7p5VkRNzJebWP
	fPFK2EnmKsrNHjdoRSDo6myftuab1ah+5rnxx5wPlPe6liUeiKLzuY1OFM3pEw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796837740;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=hg6KkE3lQhKOfAKUzFvvGrJXRFMc0HIjj4xtwg6Q/Vs=;
	b=YK4XXvyzkKW0dvBKkWMXOmPL2tiY2LSsbpr7Wvka6DwMble+q89k7YeRc52+KAtdPjM0Od
	sDrDwfuc+7yYGrcIYbc+CVz5DR2zurJQWUBOqgidvaBQhHvnd0xVPCAYwp6frnuYNfdEIn
	229zZXPmQu6OQjbiL+g3IqPAC8yVeEp7pYBadBrJSMxPH8QhuprbrmOX2IuHy33Fk4sVlT
	8Ix5KVMdfSC9mHrOq0OlNqJRs7MgHSfILygCkK0Q7De8YWV/xsAu5zYSiM9djh3fg2OS6V
	BHUXdR6JGCuZFt79tz16ELncAUUOfpCji+ZOJAcEwlwpXruiO3+bTRdXyrFNLA==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=relay-from-dude06.red.stw.pengutronix.de smtp.mailfrom=m.felsch@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796837740; a=rsa-sha256;
	cv=none;
	b=ECDwYbhWcGyR9TYXWupwbjpsOoLzdiurIGGt2/7A13QsFZ/3Yjy9CqEaeXRswWCfljHZUR
	WkFb6xUFbgVSfa9KYyWrVsglxQ8413Kvd1dfG6qUH0bt0GSEnSTYorQno7U8YMHrJ43hnr
	gUbwvY/he5MM/pRYyhTrg/vYbBZ8aM6PQXkLfZPvXfHP7zEzo7m+zwDgBS50YjbfZYldJ/
	ayOxHFHNXGXYpMajtCvrrbaoqRQda36ullhYX9Xupw0v4F9crze20gaDHsGgTzBQG1ERvU
	tlvroMDK1DBxQh++CfW9/z7LgcevKu+vWb3ahl1lKZhq1DU3gk6MGyMX9oZI5A==
Received: from dude06.red.stw.pengutronix.de (localhost [IPv6:::1])
	by dude06.red.stw.pengutronix.de (Postfix) with ESMTP id C275F641322;
	Wed, 09 Dec 2026 18:35:40 +0100 (CET)
From: Marco Felsch <m.felsch@pengutronix.de>
Date: Wed, 09 Dec 2026 18:35:39 +0100
Subject: [PATCH v2 3/3] rust: enable fully static linking with TCLIBC=glibc
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-mfe-rust-static-glibc-v2-3-d5883b78d52b@pengutronix.de>
References: <20261209-mfe-rust-static-glibc-v2-0-d5883b78d52b@pengutronix.de>
In-Reply-To: <20261209-mfe-rust-static-glibc-v2-0-d5883b78d52b@pengutronix.de>
To: openembedded-core@lists.openembedded.org
Cc: yocto@pengutronix.de, Marco Felsch <m.felsch@pengutronix.de>
X-Mailer: b4 0.14.2
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 17:35:55 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252399

Rust binaries built with TCLIBC=glibc and -C target-feature=+crt-static
were still dynamically linked, because the generated target spec only set
crt-static-respected for musl, so rustc ignored +crt-static. Upstream rustc
sets it for all Linux targets (base/linux.rs), so do the same. With
crt-static the libc and unwind crates statically link libc, libm,
libpthread, libdl, librt, libutil, libgcc_eh and libgcc, which glibc and
libgcc already provide in the target sysroot. On aarch64 this relies on the
previous commit for the outline atomic helpers.

Rename rust-static-musl-test to rust-static-test and RustStaticMuslTest to
RustStaticTest with a musl and a new glibc test, as the same check applies
to both.

Signed-off-by: Marco Felsch <m.felsch@pengutronix.de>
---
 .../rust/rust-static-musl-test/src/main.rs           |  3 ---
 .../Cargo.lock                                       |  2 +-
 .../Cargo.toml                                       |  2 +-
 .../rust/rust-static-test/src/main.rs                |  3 +++
 ...atic-musl-test_0.1.bb => rust-static-test_0.1.bb} |  6 ++----
 meta/classes-recipe/rust-target-config.bbclass       |  4 +++-
 meta/lib/oeqa/selftest/cases/rust.py                 | 20 ++++++++++++--------
 7 files changed, 22 insertions(+), 18 deletions(-)

diff --git a/meta-selftest/recipes-devtools/rust/rust-static-musl-test/src/main.rs b/meta-selftest/recipes-devtools/rust/rust-static-musl-test/src/main.rs
deleted file mode 100644
index 85dcaf9df57252777c507a923954a21d460237f4..0000000000000000000000000000000000000000
--- a/meta-selftest/recipes-devtools/rust/rust-static-musl-test/src/main.rs
+++ /dev/null
@@ -1,3 +0,0 @@
-fn main() {
-    println!("static-musl-ok");
-}
diff --git a/meta-selftest/recipes-devtools/rust/rust-static-musl-test/Cargo.lock b/meta-selftest/recipes-devtools/rust/rust-static-test/Cargo.lock
similarity index 58%
rename from meta-selftest/recipes-devtools/rust/rust-static-musl-test/Cargo.lock
rename to meta-selftest/recipes-devtools/rust/rust-static-test/Cargo.lock
index cb488024c31b58403487518daf031a456d5a9ff1..16d319cbad5ab351aeb066f4f91942a1443b15ec 100644
--- a/meta-selftest/recipes-devtools/rust/rust-static-musl-test/Cargo.lock
+++ b/meta-selftest/recipes-devtools/rust/rust-static-test/Cargo.lock
@@ -1,5 +1,5 @@
 version = 3
 
 [[package]]
-name = "rust-static-musl-test"
+name = "rust-static-test"
 version = "0.1.0"
diff --git a/meta-selftest/recipes-devtools/rust/rust-static-musl-test/Cargo.toml b/meta-selftest/recipes-devtools/rust/rust-static-test/Cargo.toml
similarity index 59%
rename from meta-selftest/recipes-devtools/rust/rust-static-musl-test/Cargo.toml
rename to meta-selftest/recipes-devtools/rust/rust-static-test/Cargo.toml
index d7071302bde25aaa3f9c669f3d39fc5c87de9817..0504567e322aa5eff43faf554bea27d10d1b2159 100644
--- a/meta-selftest/recipes-devtools/rust/rust-static-musl-test/Cargo.toml
+++ b/meta-selftest/recipes-devtools/rust/rust-static-test/Cargo.toml
@@ -1,4 +1,4 @@
 [package]
-name = "rust-static-musl-test"
+name = "rust-static-test"
 version = "0.1.0"
 edition = "2021"
diff --git a/meta-selftest/recipes-devtools/rust/rust-static-test/src/main.rs b/meta-selftest/recipes-devtools/rust/rust-static-test/src/main.rs
new file mode 100644
index 0000000000000000000000000000000000000000..8f7367522333874670c83cf02cbc59f752bde4cf
--- /dev/null
+++ b/meta-selftest/recipes-devtools/rust/rust-static-test/src/main.rs
@@ -0,0 +1,3 @@
+fn main() {
+    println!("static-ok");
+}
diff --git a/meta-selftest/recipes-devtools/rust/rust-static-musl-test_0.1.bb b/meta-selftest/recipes-devtools/rust/rust-static-test_0.1.bb
similarity index 66%
rename from meta-selftest/recipes-devtools/rust/rust-static-musl-test_0.1.bb
rename to meta-selftest/recipes-devtools/rust/rust-static-test_0.1.bb
index 442c24c1da9246e2f0c5f2f033e9e8299ff4c6d0..c7492cf4cb4f879e948cbe77c3d987a68e5d5d8f 100644
--- a/meta-selftest/recipes-devtools/rust/rust-static-musl-test_0.1.bb
+++ b/meta-selftest/recipes-devtools/rust/rust-static-test_0.1.bb
@@ -1,7 +1,7 @@
 # SPDX-License-Identifier: MIT
-# Minimal Rust binary to test static musl linking (bug 16076)
+# Minimal Rust binary to test static musl (bug 16076) and glibc linking
 
-SUMMARY = "Minimal Rust binary for static musl linking regression test"
+SUMMARY = "Minimal Rust binary for static linking regression test"
 LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://${COMMON_LICENSE_DIR}/MIT;md5=0835ade698e0bcf8506ecda2f7b4f302"
 
@@ -15,6 +15,4 @@ CARGO_SRC_DIR = ""
 
 inherit cargo
 
-COMPATIBLE_HOST = ".*-musl.*"
-
 SSTATE_SKIP_CREATION = "1"
diff --git a/meta/classes-recipe/rust-target-config.bbclass b/meta/classes-recipe/rust-target-config.bbclass
index 92ea0f86fa8df29331574f5c1ea6d98ce05b62ea..c879ad4bf774762b9cdbc8886131e4423448a23e 100644
--- a/meta/classes-recipe/rust-target-config.bbclass
+++ b/meta/classes-recipe/rust-target-config.bbclass
@@ -438,7 +438,9 @@ def rust_gen_target(d, thing, wd, arch):
     tspec['has-thread-local'] = True
     tspec['position-independent-executables'] = True
     tspec['panic-strategy'] = d.getVar("RUST_PANIC_STRATEGY")
-    if "musl" in tspec['llvm-target']:
+    # Like upstream rustc's base Linux target, honour -C target-feature=+crt-static
+    # for both glibc and musl
+    if tspec['os'] == "linux":
         tspec['crt-static-respected'] = True
     # AArch64 AAPCS64 requires non-leaf frame pointers per
     # https://github.com/ARM-software/abi-aa/blob/main/aapcs64/aapcs64.rst#the-frame-pointer
diff --git a/meta/lib/oeqa/selftest/cases/rust.py b/meta/lib/oeqa/selftest/cases/rust.py
index cf4cea93653206d119a67ca442b2905c97497ca8..e95b502790e99f5cb567b48fb02e8cf885166016 100644
--- a/meta/lib/oeqa/selftest/cases/rust.py
+++ b/meta/lib/oeqa/selftest/cases/rust.py
@@ -152,22 +152,20 @@ class RustSelfTestSystemEmulated(OESelftestTestCase, OEPTestResultTestCase):
             for test in test_results:
                 self.ptest_result(ptestsuite, test, test_results[test])
 
-# Regression test for bug 16076 - verify static linking with TCLIBC=musl
-class RustStaticMuslTest(OESelftestTestCase):
+# Regression test for bug 16076 - verify static linking with TCLIBC=musl and glibc
+class RustStaticTest(OESelftestTestCase):
 
-    RECIPE = "rust-static-musl-test"
+    RECIPE = "rust-static-test"
 
-    def setUp(self):
-        super().setUp()
+    def check_static_linking(self, tclibc):
         self.write_config(
-            'TCLIBC = "musl"\n'
-            'RUSTFLAGS:append:pn-%s = " -C target-feature=+crt-static"\n' % self.RECIPE
+            'TCLIBC = "%s"\n'
+            'RUSTFLAGS:append:pn-%s = " -C target-feature=+crt-static"\n' % (tclibc, self.RECIPE)
         )
         result = bitbake(self.RECIPE, ignore_status=True)
         self.assertEqual(result.status, 0,
             msg="bitbake %s failed:\n%s" % (self.RECIPE, result.output))
 
-    def test_static_musl_linking(self):
         workdir = get_bb_var("WORKDIR", self.RECIPE)
         cargo_target_subdir = get_bb_var("CARGO_TARGET_SUBDIR", self.RECIPE)
         pn = get_bb_var("PN", self.RECIPE)
@@ -184,3 +182,9 @@ class RustStaticMuslTest(OESelftestTestCase):
         self.assertNotIn("(NEEDED)", result.output,
             msg="Binary needs shared libraries. Regression of bug 16076.\n"
                 "readelf output: %s" % result.output)
+
+    def test_static_glibc_linking(self):
+        self.check_static_linking("glibc")
+
+    def test_static_musl_linking(self):
+        self.check_static_linking("musl")

-- 
2.47.3

