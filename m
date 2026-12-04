Received: from a27-192.smtp-out.us-west-2.amazonses.com (a27-192.smtp-out.us-west-2.amazonses.com [54.240.27.192])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.3175.1796407237584779216
 for <openembedded-core@lists.openembedded.org>;
 Fri, 04 Dec 2026 10:00:37 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@yoctoproject.org header.s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky header.b=NACnNT8O;
 dkim=pass header.i=@amazonses.com header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=GB4OjLW3;
 spf=pass (domain: us-west-2.amazonses.com, ip: 54.240.27.192, mailfrom: 010101a2423718bc-068d0f50-3feb-4523-a549-c7f3bc0a5b60-000000@us-west-2.amazonses.com)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky; d=yoctoproject.org;
	t=1796407237;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date;
	bh=4I6OKqXOgIx+xn90RTpWFqOX73Mh6yKXxMui0JwzNcs=;
	b=NACnNT8OLMXt4E9Y9XMhC2CiuHL2N1OM0YihXZHzYTMG4y6KTasIKdJhaS3SJZRX
	cysVDwmV8Xj0f1NWDdDbGyNjtFhyeigf+0ni1sE1sQhvHxntRdsQ6uLzXqjmcRhHuz2
	pzzwoklz8EBsQxLX3Y1lIwUxbuwZX+v4n7A3z5Mw=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1796407237;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date:Feedback-ID;
	bh=4I6OKqXOgIx+xn90RTpWFqOX73Mh6yKXxMui0JwzNcs=;
	b=GB4OjLW3Cwi18IelKAP78N3mJHRxwovW1A4UDPvacuWhqJkL+TOUhBq/BL/9Uf60
	+0t5Nk5GGyQDf05BXGO3CzDydAT0fPSTQhnbQC2n7BVK8Vsa7VhnO+UesNLPQtB0OKN
	InTQ7sU/kjqGeE2SzHfZ8Wi7yWuMbeGlMQSnlHCY=
Content-Type: multipart/mixed; boundary="===============5655797196392936670=="
MIME-Version: 1.0
From: auh@yoctoproject.org
To: Deepesh Varatharajan <Deepesh.Varatharajan@windriver.com>
Cc: openembedded-core@lists.openembedded.org
Subject: [AUH] rust-source-1.100.0: upgrading to 1.100.1 FAILED
Message-ID: <010101a2423718bc-068d0f50-3feb-4523-a549-c7f3bc0a5b60-000000@us-west-2.amazonses.com>
Date: Fri, 4 Dec 2026 18:00:36 +0000
Feedback-ID: ::1.us-west-2.9np3MYPs3fEaOBysGKSlUD4KtcmPijcmS9Az2Hwf7iQ=:AmazonSES
X-SES-Outgoing: 2026.12.04-54.240.27.192
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 04 Dec 2026 18:00:40 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252019

--===============5655797196392936670==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Hello,

this email is a notification from the Auto Upgrade Helper
that the automatic attempt to upgrade the recipe(s) *rust-source-1.100.0* to *1.100.1* has Failed (devtool error).

Detailed error information:

The following devtool command failed:  finish -f rust-source-1.100.0 /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/rust
NOTE: Reconnecting to bitbake server...
Loading cache...done.
Loaded 2021 entries from dependency cache.
Parsing recipes...done.
Parsing of 965 .bb files complete (964 cached, 1 parsed). 2022 targets, 42 skipped, 0 masked, 0 errors.
Removing 1 recipes from the x86-64-v3 sysroot...done.
WARNING: Specified layer is not currently enabled in bblayers.conf, you will need to add it before this bbappend will be active
NOTE: Writing append file /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/rust/recipes-devtools/rust/rust-source_%.bbappend
NOTE: Copying rust-oe-selftest.patch to /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/rust/recipes-devtools/rust/rust-source-1.100.0/rust-oe-selftest.patch
NOTE: Copying cc-hash-object-names-relative-to-source-roots.patch to /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/rust/recipes-devtools/rust/rust-source-1.100.0/cc-hash-object-names-relative-to-source-roots.patch
NOTE: Copying 0001-src-core-build_steps-tool.rs-switch-off-lto-for-rust.patch to /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/rust/recipes-devtools/rust/rust-source-1.100.0/0001-src-core-build_steps-tool.rs-switch-off-lto-for-rust.patch
NOTE: Copying 0002-Fix-rust-build-failure-with-unstable-options.patch to /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/rust/recipes-devtools/rust/rust-source-1.100.0/0002-Fix-rust-build-failure-with-unstable-options.patch
NOTE: Copying 0003-cargo-omit-host-triple-from-unit-metadata-hash.patch to /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/rust/recipes-devtools/rust/rust-source-1.100.0/0003-cargo-omit-host-triple-from-unit-metadata-hash.patch
NOTE: Copying 0004-Re-bless-tests-adjust-for-new-Cargo-lints.patch to /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/rust/recipes-devtools/rust/rust-source-1.100.0/0004-Re-bless-tests-adjust-for-new-Cargo-lints.patch
NOTE: Copying 0005-rustc_llvm-drop-native-sysroot-L-when-cross-building.patch to /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/rust/recipes-devtools/rust/rust-source-1.100.0/0005-rustc_llvm-drop-native-sysroot-L-when-cross-building.patch
NOTE: Copying 0006-alloctests-use-thread-local-in-c_str_alloc_error.patch to /srv/pokybuild/yocto-worker/auh/build/layers/openembedded-core/meta/recipes-devtools/rust/recipes-devtools/rust/rust-source-1.100.0/0006-alloctests-use-thread-local-in-c_str_alloc_error.patch

INFO: Cleaning sysroot for recipe rust-source-1.100.0...
ERROR: Command 'bitbake -c clean rust-source-1.100.0' failed, output:
NOTE: Reconnecting to bitbake server...
Loading cache...done.
Loaded 2022 entries from dependency cache.
Parsing recipes...
Summary: There were 2 ERROR messages, returning a non-zero exit code.

If you wish, you may specify -n/--no-clean to skip running this command when resetting


Next steps:
    - apply the patch: git am 0001-rust-source-1.100.0-upgrade-1.100.0-1.100.1.patch
    - check the changes to upstream patches and summarize them in the commit message,
    - compile an image that contains the package
    - perform some basic sanity tests
    - amend the patch and sign it off: git commit -s --reset-author --amend
    - send it to the appropriate mailing list

Alternatively, if you believe the recipe should not be upgraded at this time,
you can fill RECIPE_NO_UPDATE_REASON in respective recipe file so that
automatic upgrades would no longer be attempted.

Please review the attached files for further information and build/update failures.
Any problem please file a bug at https://bugzilla.yoctoproject.org/enter_bug.cgi?product=Automated%20Update%20Handler

Regards,
The Upgrade Helper

-- >8 --
From db10c2fde4c9c698db5be0f21413c87a8b783fc3 Mon Sep 17 00:00:00 2001
From: Upgrade Helper <auh@yoctoproject.org>
Date: Fri, 4 Dec 2026 10:59:38 +0000
Subject: [PATCH] rust-source-1.100.0: upgrade 1.100.0 -> 1.100.1

Version 1.100.1 (2026-11-27)
==========================

<a id="1.100.1"></a>

- [library: fix regression where some types were not inferred as having
  `Iterator` impls]( )
  - This backports a change to the unstable `const` version of `Iterator`, which
    unintentionally caused existing code to not be seen as implementing
    `Iterator`
    when a valid implementation was present.

- [`Box::into_raw_with_allocator`](https://doc.rust-
  lang.org/stable/std/boxed/struct.Box.html#method.into_raw_with_allocator)
- [`Vec::from_parts_in`](https://doc.rust-
  lang.org/stable/std/vec/struct.Vec.html#method.from_parts_in)
---
 ...teps-tool.rs-switch-off-lto-for-rust.patch |   6 +-
 ...-build-failure-with-unstable-options.patch |  25 +-
 ...-host-triple-from-unit-metadata-hash.patch |  14 +-
 ...ess-tests-adjust-for-new-Cargo-lints.patch |  37 +-
 ...native-sysroot-L-when-cross-building.patch |   4 +-
 ...se-thread-local-in-c_str_alloc_error.patch |  14 +-
 ...bject-names-relative-to-source-roots.patch |   8 +-
 .../rust-oe-selftest.patch                    | 366 ++++++++++--------
 .../rust/rust-source_%.bbappend               |   2 +
 meta/recipes-devtools/rust/rust-snapshot.inc  |  70 ----
 meta/recipes-devtools/rust/rust-source.inc    |  22 --
 .../rust/rust-source_1.100.0.bb               | 128 ------
 12 files changed, 252 insertions(+), 444 deletions(-)
 rename meta/recipes-devtools/rust/{files => recipes-devtools/rust/rust-source-1.100.0}/0001-src-core-build_steps-tool.rs-switch-off-lto-for-rust.patch (96%)
 rename meta/recipes-devtools/rust/{files => recipes-devtools/rust/rust-source-1.100.0}/0002-Fix-rust-build-failure-with-unstable-options.patch (82%)
 rename meta/recipes-devtools/rust/{files => recipes-devtools/rust/rust-source-1.100.0}/0003-cargo-omit-host-triple-from-unit-metadata-hash.patch (88%)
 rename meta/recipes-devtools/rust/{files => recipes-devtools/rust/rust-source-1.100.0}/0004-Re-bless-tests-adjust-for-new-Cargo-lints.patch (93%)
 rename meta/recipes-devtools/rust/{files => recipes-devtools/rust/rust-source-1.100.0}/0005-rustc_llvm-drop-native-sysroot-L-when-cross-building.patch (95%)
 rename meta/recipes-devtools/rust/{files => recipes-devtools/rust/rust-source-1.100.0}/0006-alloctests-use-thread-local-in-c_str_alloc_error.patch (87%)
 rename meta/recipes-devtools/rust/{files => recipes-devtools/rust/rust-source-1.100.0}/cc-hash-object-names-relative-to-source-roots.patch (98%)
 rename meta/recipes-devtools/rust/{files => recipes-devtools/rust/rust-source-1.100.0}/rust-oe-selftest.patch (80%)
 create mode 100644 meta/recipes-devtools/rust/recipes-devtools/rust/rust-source_%.bbappend
 delete mode 100644 meta/recipes-devtools/rust/rust-snapshot.inc
 delete mode 100644 meta/recipes-devtools/rust/rust-source.inc
 delete mode 100644 meta/recipes-devtools/rust/rust-source_1.100.0.bb

diff --git a/meta/recipes-devtools/rust/files/0001-src-core-build_steps-tool.rs-switch-off-lto-for-rust.patch b/meta/recipes-devtools/rust/recipes-devtools/rust/rust-source-1.100.0/0001-src-core-build_steps-tool.rs-switch-off-lto-for-rust.patch
similarity index 96%
rename from meta/recipes-devtools/rust/files/0001-src-core-build_steps-tool.rs-switch-off-lto-for-rust.patch
rename to meta/recipes-devtools/rust/recipes-devtools/rust/rust-source-1.100.0/0001-src-core-build_steps-tool.rs-switch-off-lto-for-rust.patch
index 7482c2a295..0a56645c9e 100644
--- a/meta/recipes-devtools/rust/files/0001-src-core-build_steps-tool.rs-switch-off-lto-for-rust.patch
+++ b/meta/recipes-devtools/rust/recipes-devtools/rust/rust-source-1.100.0/0001-src-core-build_steps-tool.rs-switch-off-lto-for-rust.patch
@@ -1,4 +1,4 @@
-From ce68809d41291f671b440abce41f8f71c95428aa Mon Sep 17 00:00:00 2001
+From a03db2fc50ca155294e7fc7349201478e75aa62a Mon Sep 17 00:00:00 2001
 From: Alexander Kanavin <alex@linutronix.de>
 Date: Mon, 3 Feb 2025 20:06:46 +0100
 Subject: [PATCH] src/core/build_steps/tool.rs: switch off lto for rustdoc
@@ -23,7 +23,7 @@ Signed-off-by: Deepesh Varatharajan <Deepesh.Varatharajan@windriver.com>
  2 files changed, 5 insertions(+), 19 deletions(-)
 
 diff --git a/src/bootstrap/src/core/build_steps/tool.rs b/src/bootstrap/src/core/build_steps/tool.rs
-index c4fae69..7c4e230 100644
+index c4fae69645..7c4e2308bb 100644
 --- a/src/bootstrap/src/core/build_steps/tool.rs
 +++ b/src/bootstrap/src/core/build_steps/tool.rs
 @@ -13,16 +13,16 @@ use std::ffi::OsStr;
@@ -70,7 +70,7 @@ index c4fae69..7c4e230 100644
          let pgo_config = match self.path {
              "src/tools/rustdoc" => Some(&builder.config.rustdoc_pgo),
 diff --git a/src/bootstrap/src/core/builder/mod.rs b/src/bootstrap/src/core/builder/mod.rs
-index c221a97..4af0fda 100644
+index c221a976b2..4af0fda4f9 100644
 --- a/src/bootstrap/src/core/builder/mod.rs
 +++ b/src/bootstrap/src/core/builder/mod.rs
 @@ -13,7 +13,7 @@ use clap::ValueEnum;
diff --git a/meta/recipes-devtools/rust/files/0002-Fix-rust-build-failure-with-unstable-options.patch b/meta/recipes-devtools/rust/recipes-devtools/rust/rust-source-1.100.0/0002-Fix-rust-build-failure-with-unstable-options.patch
similarity index 82%
rename from meta/recipes-devtools/rust/files/0002-Fix-rust-build-failure-with-unstable-options.patch
rename to meta/recipes-devtools/rust/recipes-devtools/rust/rust-source-1.100.0/0002-Fix-rust-build-failure-with-unstable-options.patch
index 24a22f65ee..18b0f22406 100644
--- a/meta/recipes-devtools/rust/files/0002-Fix-rust-build-failure-with-unstable-options.patch
+++ b/meta/recipes-devtools/rust/recipes-devtools/rust/rust-source-1.100.0/0002-Fix-rust-build-failure-with-unstable-options.patch
@@ -1,4 +1,7 @@
-Fix build issues seen with Rust-1.95.0
+From 2262242c111767d6cfcadbf1159ed8b95bd8222a Mon Sep 17 00:00:00 2001
+From: Deepesh Varatharajan <Deepesh.Varatharajan@windriver.com>
+Date: Thu, 14 May 2026 23:16:40 -0700
+Subject: [PATCH] Fix build issues seen with Rust-1.95.0
 
 Remove the check that errors out when -Zunstable-options is not provided for custom targets.
 
@@ -10,11 +13,14 @@ this patch only targets the specific enforcement logic without affecting the res
 Upstream-Status: Inappropriate [Reported at https://github.com/rust-lang/rust/issues/155963]
 Signed-off-by: Deepesh Varatharajan <Deepesh.Varatharajan@windriver.com>
 ---
+ compiler/rustc_target/src/spec/mod.rs | 15 +++------------
+ 1 file changed, 3 insertions(+), 12 deletions(-)
+
 diff --git a/compiler/rustc_target/src/spec/mod.rs b/compiler/rustc_target/src/spec/mod.rs
-index b1a9c4b3cde..25a26a9fb12 100644
+index 2d7cd049eb..71a67a6f53 100644
 --- a/compiler/rustc_target/src/spec/mod.rs
 +++ b/compiler/rustc_target/src/spec/mod.rs
-@@ -3707,7 +3707,7 @@ impl Target {
+@@ -2933,19 +2933,13 @@ impl Target {
      pub fn search(
          target_tuple: &TargetTuple,
          sysroot: &Path,
@@ -22,8 +28,8 @@ index b1a9c4b3cde..25a26a9fb12 100644
 +        _unstable_options: bool,
      ) -> Result<(Target, TargetWarnings), String> {
          use std::{env, fs};
-
-@@ -3715,12 +3715,6 @@ fn load_file(
+ 
+         fn load_file(
              path: &Path,
 -            unstable_options: bool,
          ) -> Result<(Target, TargetWarnings), String> {
@@ -35,8 +41,7 @@ index b1a9c4b3cde..25a26a9fb12 100644
              let contents = fs::read_to_string(path).map_err(|e| e.to_string())?;
              Target::from_json(&contents)
          }
-
-@@ -3737,7 +3737,7 @@ impl Target {
+@@ -2969,7 +2963,7 @@ impl Target {
                  for dir in env::split_paths(&target_path) {
                      let p = dir.join(&path);
                      if p.is_file() {
@@ -44,15 +49,15 @@ index b1a9c4b3cde..25a26a9fb12 100644
 +                        return load_file(&p);
                      }
                  }
-
-@@ -3750,14 +3750,11 @@ impl Target {
+ 
+@@ -2982,14 +2976,11 @@ impl Target {
                      Path::new("target.json"),
                  ]);
                  if p.is_file() {
 -                    return load_file(&p, unstable_options);
 +                    return load_file(&p);
                  }
-
+ 
                  Err(format!("could not find specification for target {target_tuple:?}"))
              }
 -            TargetTuple::TargetJson { ref contents, .. } if !unstable_options => {
diff --git a/meta/recipes-devtools/rust/files/0003-cargo-omit-host-triple-from-unit-metadata-hash.patch b/meta/recipes-devtools/rust/recipes-devtools/rust/rust-source-1.100.0/0003-cargo-omit-host-triple-from-unit-metadata-hash.patch
similarity index 88%
rename from meta/recipes-devtools/rust/files/0003-cargo-omit-host-triple-from-unit-metadata-hash.patch
rename to meta/recipes-devtools/rust/recipes-devtools/rust/rust-source-1.100.0/0003-cargo-omit-host-triple-from-unit-metadata-hash.patch
index ebd2757e6f..fab5d8f6f4 100644
--- a/meta/recipes-devtools/rust/files/0003-cargo-omit-host-triple-from-unit-metadata-hash.patch
+++ b/meta/recipes-devtools/rust/recipes-devtools/rust/rust-source-1.100.0/0003-cargo-omit-host-triple-from-unit-metadata-hash.patch
@@ -1,4 +1,4 @@
-From 5c4fd7d8b85f4de5be387777a782fc3ddd1227d8 Mon Sep 17 00:00:00 2001
+From 9e15f4feccef2fd719e58a797584b7f9d14e33c5 Mon Sep 17 00:00:00 2001
 From: Alejandro Enedino Hernandez Samaniego <alejandro@enedino.org>
 Date: Tue, 15 Sep 2026 17:05:36 +0530
 Subject: [PATCH] rust: keep the build host triple out of cargo unit metadata
@@ -20,14 +20,14 @@ Upstream-Status: Inappropriate [OE-specific]
 Signed-off-by: Alejandro Enedino Hernandez Samaniego <alejandro@enedino.org>
 Signed-off-by: Sunil Dora <sunilkumar.dora@windriver.com>
 ---
- .../core/compiler/build_runner/compilation_files.rs    | 10 ++--------
+ .../src/compiler/build_runner/compilation_files.rs     | 10 ++--------
  1 file changed, 2 insertions(+), 8 deletions(-)
 
 diff --git a/src/tools/cargo/src/compiler/build_runner/compilation_files.rs b/src/tools/cargo/src/compiler/build_runner/compilation_files.rs
-index 88cab85..9dbd203 100644
+index ee2b6601d3..23d980f40a 100644
 --- a/src/tools/cargo/src/compiler/build_runner/compilation_files.rs
 +++ b/src/tools/cargo/src/compiler/build_runner/compilation_files.rs
-@@ -877,7 +877,7 @@ fn has_remap_path_prefix(args: &[String]) -> bool {
+@@ -904,7 +904,7 @@ fn has_remap_path_prefix(args: &[String]) -> bool {
  }
  
  /// Hash the version of rustc being used during the build process.
@@ -36,7 +36,7 @@ index 88cab85..9dbd203 100644
      let vers = &bcx.rustc().version;
      if vers.pre.is_empty() || bcx.gctx.cli_unstable().separate_nightlies {
          // For stable, keep the artifacts separate. This helps if someone is
-@@ -886,7 +886,7 @@ fn hash_rustc_version(bcx: &BuildContext<'_, '_>, hasher: &mut StableHasher, uni
+@@ -913,7 +913,7 @@ fn hash_rustc_version(bcx: &BuildContext<'_, '_>, hasher: &mut StableHasher, uni
          // omitted since rustc should produce the same output for each target
          // regardless of the host.
          for line in bcx.rustc().verbose_version.lines() {
@@ -45,7 +45,7 @@ index 88cab85..9dbd203 100644
                  line.hash(hasher);
              }
          }
-@@ -899,12 +899,6 @@ fn hash_rustc_version(bcx: &BuildContext<'_, '_>, hasher: &mut StableHasher, uni
+@@ -926,12 +926,6 @@ fn hash_rustc_version(bcx: &BuildContext<'_, '_>, hasher: &mut StableHasher, uni
      // This assumes that the first segment is the important bit ("nightly",
      // "beta", "dev", etc.). Skip other parts like the `.3` in `-beta.3`.
      vers.pre.split('.').next().hash(hasher);
@@ -58,5 +58,3 @@ index 88cab85..9dbd203 100644
      // None of the other lines are important. Currently they are:
      // binary: rustc  <-- or "rustdoc"
      // commit-hash: 38114ff16e7856f98b2b4be7ab4cd29b38bed59a
--- 
-2.43.0
diff --git a/meta/recipes-devtools/rust/files/0004-Re-bless-tests-adjust-for-new-Cargo-lints.patch b/meta/recipes-devtools/rust/recipes-devtools/rust/rust-source-1.100.0/0004-Re-bless-tests-adjust-for-new-Cargo-lints.patch
similarity index 93%
rename from meta/recipes-devtools/rust/files/0004-Re-bless-tests-adjust-for-new-Cargo-lints.patch
rename to meta/recipes-devtools/rust/recipes-devtools/rust/rust-source-1.100.0/0004-Re-bless-tests-adjust-for-new-Cargo-lints.patch
index 6580b53af0..6c3d501d3d 100644
--- a/meta/recipes-devtools/rust/files/0004-Re-bless-tests-adjust-for-new-Cargo-lints.patch
+++ b/meta/recipes-devtools/rust/recipes-devtools/rust/rust-source-1.100.0/0004-Re-bless-tests-adjust-for-new-Cargo-lints.patch
@@ -1,4 +1,4 @@
-From daa24324904fa6aa460a22de733068c8dcb0323d Mon Sep 17 00:00:00 2001
+From 97dd280f05ec0c65b93dab8ad758b031079c1065 Mon Sep 17 00:00:00 2001
 From: Mark Rousskov <mark.simulacrum@gmail.com>
 Date: Tue, 29 Sep 2026 08:13:20 -0400
 Subject: [PATCH] Re-bless tests / adjust for new Cargo lints
@@ -36,6 +36,7 @@ Signed-off-by: Hemanth Kumar M D <Hemanth.KumarMD@windriver.com>
  18 files changed, 45 insertions(+), 11 deletions(-)
 
 diff --git a/compiler/rustc/src/main.rs b/compiler/rustc/src/main.rs
+index def8bf4494..e33730d473 100644
 --- a/compiler/rustc/src/main.rs
 +++ b/compiler/rustc/src/main.rs
 @@ -1,7 +1,7 @@
@@ -48,7 +49,7 @@ diff --git a/compiler/rustc/src/main.rs b/compiler/rustc/src/main.rs
  #[allow(unused_imports)]
  use std::process::ExitCode;
 diff --git a/library/alloc/Cargo.toml b/library/alloc/Cargo.toml
-index b32e5e991cc74..a1071d2cde5f0 100644
+index b32e5e991c..a1071d2cde 100644
 --- a/library/alloc/Cargo.toml
 +++ b/library/alloc/Cargo.toml
 @@ -31,3 +31,7 @@ check-cfg = [
@@ -60,7 +61,7 @@ index b32e5e991cc74..a1071d2cde5f0 100644
 +# compiler-builtins is claimed unused?
 +unused_dependencies = "allow"
 diff --git a/library/panic_unwind/Cargo.toml b/library/panic_unwind/Cargo.toml
-index 72c1041b46795..3b7805a205492 100644
+index 72c1041b46..3b7805a205 100644
 --- a/library/panic_unwind/Cargo.toml
 +++ b/library/panic_unwind/Cargo.toml
 @@ -18,3 +18,6 @@ unwind = { path = "../unwind" }
@@ -71,7 +72,7 @@ index 72c1041b46795..3b7805a205492 100644
 +[lints.cargo]
 +unused_dependencies = "allow"
 diff --git a/library/std/Cargo.toml b/library/std/Cargo.toml
-index 1d35b42a53947..67eebd820ca59 100644
+index 1d35b42a53..67eebd820c 100644
 --- a/library/std/Cargo.toml
 +++ b/library/std/Cargo.toml
 @@ -167,3 +167,7 @@ check-cfg = [
@@ -83,7 +84,7 @@ index 1d35b42a53947..67eebd820ca59 100644
 +# panic_abort is not directly used but must be linked in
 +unused_dependencies = "allow"
 diff --git a/library/std_detect/Cargo.toml b/library/std_detect/Cargo.toml
-index a6785bb20555d..c03fff827d5cd 100644
+index a6785bb205..c03fff827d 100644
 --- a/library/std_detect/Cargo.toml
 +++ b/library/std_detect/Cargo.toml
 @@ -24,3 +24,7 @@ libc = { version = "0.2.0", default-features = false }
@@ -95,7 +96,7 @@ index a6785bb20555d..c03fff827d5cd 100644
 +# libc is definitely used in code but the lint doesn't realize that (unclear why)
 +unused_dependencies = "allow"
 diff --git a/library/sysroot/Cargo.toml b/library/sysroot/Cargo.toml
-index 10562389d62d3..cef5532857b5e 100644
+index 10562389d6..cef5532857 100644
 --- a/library/sysroot/Cargo.toml
 +++ b/library/sysroot/Cargo.toml
 @@ -32,3 +32,8 @@ optimize_for_size = ["std/optimize_for_size"]
@@ -108,7 +109,7 @@ index 10562389d62d3..cef5532857b5e 100644
 +# just an aggregator crate.
 +unused_dependencies = "allow"
 diff --git a/src/tools/clippy/clippy_test_deps/Cargo.toml b/src/tools/clippy/clippy_test_deps/Cargo.toml
-index 880df6599c1e4..c3d236a17e1bb 100644
+index 880df6599c..c3d236a17e 100644
 --- a/src/tools/clippy/clippy_test_deps/Cargo.toml
 +++ b/src/tools/clippy/clippy_test_deps/Cargo.toml
 @@ -18,3 +18,7 @@ itertools = "0.15"
@@ -120,7 +121,7 @@ index 880df6599c1e4..c3d236a17e1bb 100644
 +# Not all tests use all of the above dependencies
 +unused_dependencies = "allow"
 diff --git a/src/tools/miri/tests/deps/Cargo.toml b/src/tools/miri/tests/deps/Cargo.toml
-index a377141f98aaf..6b6d4a9e2f443 100644
+index a377141f98..6b6d4a9e2f 100644
 --- a/src/tools/miri/tests/deps/Cargo.toml
 +++ b/src/tools/miri/tests/deps/Cargo.toml
 @@ -37,3 +37,7 @@ windows-sys = { version = "0.61", features = [
@@ -132,7 +133,7 @@ index a377141f98aaf..6b6d4a9e2f443 100644
 +# Not all tests use all of the above dependencies
 +unused_dependencies = "allow"
 diff --git a/src/tools/miri/tests/deps/cross-crate-items/Cargo.toml b/src/tools/miri/tests/deps/cross-crate-items/Cargo.toml
-index 1f9fc93cd5237..ca6818dc0fe25 100644
+index 1f9fc93cd5..ca6818dc0f 100644
 --- a/src/tools/miri/tests/deps/cross-crate-items/Cargo.toml
 +++ b/src/tools/miri/tests/deps/cross-crate-items/Cargo.toml
 @@ -5,3 +5,7 @@ edition = "2021"
@@ -144,7 +145,7 @@ index 1f9fc93cd5237..ca6818dc0fe25 100644
 +# panic_abort is not directly used but must be linked in
 +unused_dependencies = "allow"
 diff --git a/src/tools/rust-analyzer/Cargo.toml b/src/tools/rust-analyzer/Cargo.toml
-index d77e89df45e44..54e82148665b6 100644
+index d77e89df45..54e8214866 100644
 --- a/src/tools/rust-analyzer/Cargo.toml
 +++ b/src/tools/rust-analyzer/Cargo.toml
 @@ -68,10 +68,8 @@ parser = { path = "./crates/parser", version = "0.0.0" }
@@ -169,7 +170,7 @@ index d77e89df45e44..54e82148665b6 100644
  # remember to update RUSTFLAGS in ci.yml if you add something here
  
 diff --git a/src/tools/rust-analyzer/crates/macros/Cargo.toml b/src/tools/rust-analyzer/crates/macros/Cargo.toml
-index 8184cc6d1c03d..b0d0000268588 100644
+index 8184cc6d1c..b0d0000268 100644
 --- a/src/tools/rust-analyzer/crates/macros/Cargo.toml
 +++ b/src/tools/rust-analyzer/crates/macros/Cargo.toml
 @@ -17,3 +17,6 @@ proc-macro2 = "1"
@@ -180,7 +181,7 @@ index 8184cc6d1c03d..b0d0000268588 100644
 +[lints]
 +workspace = true
 diff --git a/src/tools/rust-analyzer/crates/proc-macro-srv/proc-macro-test/Cargo.toml b/src/tools/rust-analyzer/crates/proc-macro-srv/proc-macro-test/Cargo.toml
-index 78630ddb4d7d8..668188340e5c8 100644
+index 78630ddb4d..668188340e 100644
 --- a/src/tools/rust-analyzer/crates/proc-macro-srv/proc-macro-test/Cargo.toml
 +++ b/src/tools/rust-analyzer/crates/proc-macro-srv/proc-macro-test/Cargo.toml
 @@ -11,3 +11,6 @@ doctest = false
@@ -191,7 +192,7 @@ index 78630ddb4d7d8..668188340e5c8 100644
 +[lints]
 +workspace = true
 diff --git a/src/tools/rust-analyzer/lib/ungrammar/ungrammar2json/Cargo.toml b/src/tools/rust-analyzer/lib/ungrammar/ungrammar2json/Cargo.toml
-index 0fa08bbbd0485..f17587e3f556c 100644
+index 0fa08bbbd0..f17587e3f5 100644
 --- a/src/tools/rust-analyzer/lib/ungrammar/ungrammar2json/Cargo.toml
 +++ b/src/tools/rust-analyzer/lib/ungrammar/ungrammar2json/Cargo.toml
 @@ -10,3 +10,6 @@ edition = "2024"
@@ -202,7 +203,7 @@ index 0fa08bbbd0485..f17587e3f556c 100644
 +[lints]
 +workspace = true
 diff --git a/tests/ui/array-slice-vec/vec-res-add.stderr b/tests/ui/array-slice-vec/vec-res-add.stderr
-index 6d5ad1d3c9694..4e13dbd0366d0 100644
+index 6d5ad1d3c9..4e13dbd036 100644
 --- a/tests/ui/array-slice-vec/vec-res-add.stderr
 +++ b/tests/ui/array-slice-vec/vec-res-add.stderr
 @@ -8,7 +8,6 @@ LL |     let k = i + j;
@@ -214,7 +215,7 @@ index 6d5ad1d3c9694..4e13dbd0366d0 100644
     = note: `Vec<R>` is defined in another crate
  
 diff --git a/tests/ui/consts/const_in_pattern/suggest_equality_comparison_instead_of_pattern_matching.stderr b/tests/ui/consts/const_in_pattern/suggest_equality_comparison_instead_of_pattern_matching.stderr
-index ab823c8fc73b9..38440af675feb 100644
+index ab823c8fc7..38440af675 100644
 --- a/tests/ui/consts/const_in_pattern/suggest_equality_comparison_instead_of_pattern_matching.stderr
 +++ b/tests/ui/consts/const_in_pattern/suggest_equality_comparison_instead_of_pattern_matching.stderr
 @@ -123,7 +123,6 @@ LL |             V => {}
@@ -250,7 +251,7 @@ index ab823c8fc73b9..38440af675feb 100644
     = note: `Vec<()>` is not usable in patterns
     |
 diff --git a/tests/ui/pattern/deref-patterns/implicit-const-deref.stderr b/tests/ui/pattern/deref-patterns/implicit-const-deref.stderr
-index c03137fcc4151..7c176162ad184 100644
+index c03137fcc4..7c176162ad 100644
 --- a/tests/ui/pattern/deref-patterns/implicit-const-deref.stderr
 +++ b/tests/ui/pattern/deref-patterns/implicit-const-deref.stderr
 @@ -8,7 +8,6 @@ LL |         EMPTY => {}
@@ -262,7 +263,7 @@ index c03137fcc4151..7c176162ad184 100644
     = note: `Vec<()>` is not usable in patterns
     |
 diff --git a/tests/ui/pattern/issue-115599.stderr b/tests/ui/pattern/issue-115599.stderr
-index 280516deba14b..f776623ff75b2 100644
+index 280516deba..f776623ff7 100644
 --- a/tests/ui/pattern/issue-115599.stderr
 +++ b/tests/ui/pattern/issue-115599.stderr
 @@ -8,7 +8,6 @@ LL |     if let CONST_STRING = empty_str {}
@@ -274,7 +275,7 @@ index 280516deba14b..f776623ff75b2 100644
     = note: `Vec<u8>` is not usable in patterns
     |
 diff --git a/tests/ui/pattern/pattern-tyvar-2.stderr b/tests/ui/pattern/pattern-tyvar-2.stderr
-index 4761a4e829b85..6676d5129872b 100644
+index 4761a4e829..6676d51298 100644
 --- a/tests/ui/pattern/pattern-tyvar-2.stderr
 +++ b/tests/ui/pattern/pattern-tyvar-2.stderr
 @@ -8,7 +8,6 @@ LL | fn foo(t: Bar) -> isize { match t { Bar::T1(_, Some(x)) => { return x * 3;
diff --git a/meta/recipes-devtools/rust/files/0005-rustc_llvm-drop-native-sysroot-L-when-cross-building.patch b/meta/recipes-devtools/rust/recipes-devtools/rust/rust-source-1.100.0/0005-rustc_llvm-drop-native-sysroot-L-when-cross-building.patch
similarity index 95%
rename from meta/recipes-devtools/rust/files/0005-rustc_llvm-drop-native-sysroot-L-when-cross-building.patch
rename to meta/recipes-devtools/rust/recipes-devtools/rust/rust-source-1.100.0/0005-rustc_llvm-drop-native-sysroot-L-when-cross-building.patch
index 8fd17c18f4..01bab937c6 100644
--- a/meta/recipes-devtools/rust/files/0005-rustc_llvm-drop-native-sysroot-L-when-cross-building.patch
+++ b/meta/recipes-devtools/rust/recipes-devtools/rust/rust-source-1.100.0/0005-rustc_llvm-drop-native-sysroot-L-when-cross-building.patch
@@ -1,4 +1,4 @@
-From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From 75a378f2517a7aeda65bd49c2e269afd742a3d30 Mon Sep 17 00:00:00 2001
 From: Hemanth Kumar M D <Hemanth.KumarMD@windriver.com>
 Date: Mon, 16 Nov 2026 03:14:17 -0800
 Subject: [PATCH] rustc_llvm: drop native sysroot -L when cross-building
@@ -30,7 +30,7 @@ Signed-off-by: Hemanth Kumar M D <Hemanth.KumarMD@windriver.com>
  1 file changed, 6 insertions(+), 1 deletion(-)
 
 diff --git a/compiler/rustc_llvm/build.rs b/compiler/rustc_llvm/build.rs
-index 450b98f..05ff9dc 100644
+index 450b98f20c..05ff9dc5d0 100644
 --- a/compiler/rustc_llvm/build.rs
 +++ b/compiler/rustc_llvm/build.rs
 @@ -452,7 +452,12 @@ fn main() {
diff --git a/meta/recipes-devtools/rust/files/0006-alloctests-use-thread-local-in-c_str_alloc_error.patch b/meta/recipes-devtools/rust/recipes-devtools/rust/rust-source-1.100.0/0006-alloctests-use-thread-local-in-c_str_alloc_error.patch
similarity index 87%
rename from meta/recipes-devtools/rust/files/0006-alloctests-use-thread-local-in-c_str_alloc_error.patch
rename to meta/recipes-devtools/rust/recipes-devtools/rust/rust-source-1.100.0/0006-alloctests-use-thread-local-in-c_str_alloc_error.patch
index f213220157..a2c5d60264 100644
--- a/meta/recipes-devtools/rust/files/0006-alloctests-use-thread-local-in-c_str_alloc_error.patch
+++ b/meta/recipes-devtools/rust/recipes-devtools/rust/rust-source-1.100.0/0006-alloctests-use-thread-local-in-c_str_alloc_error.patch
@@ -1,13 +1,16 @@
-From a292cb16d5cfc32923be91c86afaf727682a38dc Mon Sep 17 00:00:00 2001
+From 4b286516e365056eba4831d98a8e4cf696f66495 Mon Sep 17 00:00:00 2001
 From: Jules Bertholet <julesbertholet@quoi.xyz>
 Date: Mon, 16 Nov 2026 09:24:03 -0500
 Subject: [PATCH] alloctests: use thread-local in `c_str_alloc_error`
 
 Upstream-Status: Backport [https://github.com/rust-lang/rust/commit/a292cb16d5cfc32923be91c86afaf727682a38dc]
 Signed-off-by: Deepesh Varatharajan <Deepesh.Varatharajan@windriver.com>
+---
+ library/alloctests/tests/c_str_alloc_error.rs | 14 ++++++++------
+ 1 file changed, 8 insertions(+), 6 deletions(-)
 
 diff --git a/library/alloctests/tests/c_str_alloc_error.rs b/library/alloctests/tests/c_str_alloc_error.rs
-index 1e7d54d75b3..fc572169583 100644
+index 669a783645..0858cb5b87 100644
 --- a/library/alloctests/tests/c_str_alloc_error.rs
 +++ b/library/alloctests/tests/c_str_alloc_error.rs
 @@ -15,20 +15,22 @@
@@ -36,7 +39,7 @@ index 1e7d54d75b3..fc572169583 100644
              return core::ptr::null_mut();
          }
          unsafe { System.alloc(layout) }
-@@ -39,7 +41,7 @@ unsafe fn dealloc(&self, ptr: *mut u8, layout: Layout) {
+@@ -39,7 +41,7 @@ unsafe impl GlobalAlloc for OneShotFailingAlloc {
      }
  
      unsafe fn realloc(&self, ptr: *mut u8, layout: Layout, new_size: usize) -> *mut u8 {
@@ -45,7 +48,7 @@ index 1e7d54d75b3..fc572169583 100644
              return core::ptr::null_mut();
          }
          unsafe { System.realloc(ptr, layout, new_size) }
-@@ -59,11 +61,11 @@ fn clone_into_alloc_failure_leaves_target_valid() {
+@@ -57,11 +59,11 @@ fn clone_into_alloc_failure_leaves_target_valid() {
      let src = CString::new("a fairly long value").unwrap();
      let mut target = CString::new("x").unwrap();
  
@@ -59,6 +62,3 @@ index 1e7d54d75b3..fc572169583 100644
  
      if cfg!(miri) {
          assert!(res.is_err(), "clone_into should have unwound on the alloc failure");
--- 
-2.49.0
-
diff --git a/meta/recipes-devtools/rust/files/cc-hash-object-names-relative-to-source-roots.patch b/meta/recipes-devtools/rust/recipes-devtools/rust/rust-source-1.100.0/cc-hash-object-names-relative-to-source-roots.patch
similarity index 98%
rename from meta/recipes-devtools/rust/files/cc-hash-object-names-relative-to-source-roots.patch
rename to meta/recipes-devtools/rust/recipes-devtools/rust/rust-source-1.100.0/cc-hash-object-names-relative-to-source-roots.patch
index e0218bf5ad..379c219d71 100644
--- a/meta/recipes-devtools/rust/files/cc-hash-object-names-relative-to-source-roots.patch
+++ b/meta/recipes-devtools/rust/recipes-devtools/rust/rust-source-1.100.0/cc-hash-object-names-relative-to-source-roots.patch
@@ -1,4 +1,4 @@
-From afb2b50f588cc02042f50aadbd1c28f19bbcd586 Mon Sep 17 00:00:00 2001
+From f6f3a3c21de13d4d978d3c473d86757277c028b5 Mon Sep 17 00:00:00 2001
 From: Sunil Dora <sunilkumar.dora@windriver.com>
 Date: Tue, 15 Sep 2026 17:05:37 +0530
 Subject: [PATCH] cc: hash object names relative to the root the source came
@@ -28,7 +28,7 @@ Signed-off-by: Sunil Dora <sunilkumar.dora@windriver.com>
  2 files changed, 16 insertions(+), 4 deletions(-)
 
 diff --git a/vendor/cc-1.4.3/.cargo-checksum.json b/vendor/cc-1.4.3/.cargo-checksum.json
-index cc4144e..a8ab1fc 100644
+index cc4144e63b..a8ab1fc5d9 100644
 --- a/vendor/cc-1.4.3/.cargo-checksum.json
 +++ b/vendor/cc-1.4.3/.cargo-checksum.json
 @@ -1 +1 @@
@@ -37,7 +37,7 @@ index cc4144e..a8ab1fc 100644
 +{"$comment":"This file only protects against accidental modifications. It is not a security mechanism and does not protect against malicious changes.","files":{".cargo_vcs_info.json":"067dd1727a66bb81a833e7ff9ed732d0a26c4dfb6f78600884cf20cc766b379e",".tombi.toml":"93f57361f60b03b6c14ede301446e5e2658abaa98cac39a4a96be0966b6b851a","CHANGELOG.md":"7e2c9bec874d564ceeedfa88587ab86f45d8a3d3df4a6f6ef19ad3db3997d74e","Cargo.lock":"f309ad15b2b17d7ff090e11005112ad2ed04495da92d8d11f758adb69c87d273","Cargo.toml":"c424f930665aa062f43c448c2837c98f9aad434a95cce4400605b0f2af7c820e","Cargo.toml.orig":"d1fc79a63899b64a816fe5595b403c27ade4612ea58c0e88556c05d307b431f0","LICENSE-APACHE":"a60eea817514531668d7e00765731449fe14d059d3249e0bc93b36de45f759f2","LICENSE-MIT":"378f5840b258e2779c39418f3f2d7b2ba96f1c7917dd6be0713f88305dbda397","README.md":"cc952a506dc726eed3e128d47d62defbac4470bbb0e465f6a043ae8bf0c96d19","clippy.toml":"cf46251b0953d1a3c7a4f8f8941a08d8a416d5fc348dfe3f3c520eb93fcc18ea","src/command_
 helpers.rs":"f878c574ad193473ef07d9b41afe4f7c27b735cc33492615a53c7a454aee3cc9","src/detect_compiler_family.c":"97ca4b021495611e828becea6187add37414186a16dfedd26c2947cbce6e8b2f","src/flags.rs":"1a80855f51db6808cdcb5c0e6bd1c0973e86463014082ef7ed1d0fbe7b89cf93","src/lib.rs":"61391623eed3591d6d06977867b7a772348daa1385c1fefd8e82ab8e9adbc71b","src/parallel/async_executor.rs":"4ce24435fff6b6555b43fee042c16bd65d4150d0346567f246b9190d85b45983","src/parallel/command_runner.rs":"1d17d9a037de93b31cc7ee6a914a1e1f6c1ac156cf8619f0014dcbaca6a0b215","src/parallel/job_token.rs":"1aa1ecc639e09845eea0f1e11a76c39ad2604eaac3268059652f56add8890089","src/parallel/mod.rs":"bf156170790d40a76015a8c78cc2a391cbe1b60bb96c1fac1d047d26e342386a","src/parallel/stderr.rs":"b68d728087667fd568921d61cd40d0dc6b56c59bde6e671cb50cb0c43dcdf56d","src/target.rs":"a9d2d347a3a08015531f00b32bc8a7478f5636822cc8e0237ea9efa3f07d4cd4","src/target/apple.rs":"da9411b2c4db419e0fa39f765ee53b8665b3837fb39827679a53238734a4a1c1","src/targe
 t/generated.rs":"f93008829c57e9da3f5d6ac84643c04d8438a319fe9517533604dfe47e9cb8d7","src/target/llvm.rs":"525680a605fb57e038c3103d3efc9201c1af7b99162adf5dbc399da1d5007efe","src/target/parser.rs":"5ea311fc57b6a6d1aecd7e5433ee5f79b403b58e40be18650fdd81cf514614cb","src/tempfile.rs":"77963fe55b63d3a30cccae46f763b8d61ed722247fe208e8485858770f6a67f7","src/tool.rs":"52a7bc134154fde7fecb1ef691f0179eb617e2f17a10d71dfa71afbcb061555b","src/utilities.rs":"ebb59ac01fb9588bcea0d0ee786e5d5a5696b4284a1245657625db03e830b72e"},"package":"509591b7bcd67f4ef775afad7662703b4935daaa6ec0e5605cfb1090b32a2b6d"}
 \ No newline at end of file
 diff --git a/vendor/cc-1.4.3/src/command_helpers.rs b/vendor/cc-1.4.3/src/command_helpers.rs
-index 57c49f4..da92b69 100644
+index 57c49f434e..da92b6933b 100644
 --- a/vendor/cc-1.4.3/src/command_helpers.rs
 +++ b/vendor/cc-1.4.3/src/command_helpers.rs
 @@ -308,9 +308,21 @@ pub(crate) fn objects_from_files(files: &[Arc<Path>], dst: &Path) -> Result<Vec<
@@ -65,5 +65,3 @@ index 57c49f4..da92b69 100644
          } else {
              dirname
          };
--- 
-2.43.0
diff --git a/meta/recipes-devtools/rust/files/rust-oe-selftest.patch b/meta/recipes-devtools/rust/recipes-devtools/rust/rust-source-1.100.0/rust-oe-selftest.patch
similarity index 80%
rename from meta/recipes-devtools/rust/files/rust-oe-selftest.patch
rename to meta/recipes-devtools/rust/recipes-devtools/rust/rust-source-1.100.0/rust-oe-selftest.patch
index e8eb80b4ec..cea9f3bfdc 100644
--- a/meta/recipes-devtools/rust/files/rust-oe-selftest.patch
+++ b/meta/recipes-devtools/rust/recipes-devtools/rust/rust-source-1.100.0/rust-oe-selftest.patch
@@ -1,3 +1,8 @@
+From 3ae9822f614202899a1c5799b5309f0645d980dc Mon Sep 17 00:00:00 2001
+From: Yash Shinde <Yash.Shinde@windriver.com>
+Date: Thu, 8 Aug 2024 03:00:33 -0700
+Subject: [PATCH] oeqa/selftest: Add rust selftests
+
 Add "[ignore]" tags to the failing unit tests to
 ignore them during rust oe-selftest.
 
@@ -8,22 +13,89 @@ Signed-off-by: Yash Shinde <Yash.Shinde@windriver.com>
 Signed-off-by: Peter Tatrai <Peter.Tatrai@siemens.com>
 Signed-off-by: Deepesh Varatharajan <Deepesh.Varatharajan@windriver.com>
 ---
+ compiler/rustc/src/main.rs                              | 3 +++
+ compiler/rustc_data_structures/src/tagged_ptr/tests.rs  | 1 +
+ compiler/rustc_data_structures/src/vec_cache/tests.rs   | 1 +
+ compiler/rustc_errors/src/markdown/tests/term.rs        | 1 +
+ compiler/rustc_interface/src/tests.rs                   | 4 ++++
+ library/alloctests/tests/sort/tests.rs                  | 2 ++
+ library/coretests/benches/num/int_log/mod.rs            | 1 +
+ library/std/tests/sync/mutex.rs                         | 2 ++
+ library/std/tests/sync/rwlock.rs                        | 7 +++++++
+ library/std/tests/thread_local/tests.rs                 | 1 +
+ library/std_detect/src/detect/os/linux/aarch64/tests.rs | 3 +++
+ library/test/src/tests.rs                               | 1 +
+ tests/ui/abi/rust-cold-works-with-rustic-args.rs        | 1 +
+ tests/ui/c-variadic/same-program-multiple-abis-arm.rs   | 1 +
+ tests/ui/linking/executable-no-mangle-strip.rs          | 2 ++
+ tests/ui/no_std/simple-runs.rs                          | 1 +
+ 16 files changed, 32 insertions(+)
+
+diff --git a/compiler/rustc/src/main.rs b/compiler/rustc/src/main.rs
+index 17f768f6dc..def8bf4494 100644
+--- a/compiler/rustc/src/main.rs
++++ b/compiler/rustc/src/main.rs
+@@ -3,6 +3,7 @@
+ // Several crates are depended upon but unused so that they are present in the sysroot
+ #![expect(unused_crate_dependencies)]
+ 
++#[allow(unused_imports)]
+ use std::process::ExitCode;
+ 
+ // A note about jemalloc: rustc uses jemalloc when built for CI and
+@@ -33,8 +34,10 @@ use std::process::ExitCode;
+ // to compare their performance, see
+ // https://github.com/rust-lang/rust/commit/b90cfc887c31c3e7a9e6d462e2464db1fe506175#diff-43914724af6e464c1da2171e4a9b6c7e607d5bc1203fa95c0ab85be4122605ef
+ // for an example of how to do so.
++#[cfg(not(test))]
+ rustc_driver::override_c_allocator_in_binary!();
+ 
++#[cfg(not(test))]
+ fn main() -> ExitCode {
+     rustc_driver::main()
+ }
+diff --git a/compiler/rustc_data_structures/src/tagged_ptr/tests.rs b/compiler/rustc_data_structures/src/tagged_ptr/tests.rs
+index e3bbce3e42..e53b476c3e 100644
+--- a/compiler/rustc_data_structures/src/tagged_ptr/tests.rs
++++ b/compiler/rustc_data_structures/src/tagged_ptr/tests.rs
+@@ -43,6 +43,7 @@ impl StableHash for Tag2 {
+ }
+ 
+ #[test]
++#[ignore]
+ fn smoke() {
+     let value = 12u32;
+     let reference = &value;
+diff --git a/compiler/rustc_data_structures/src/vec_cache/tests.rs b/compiler/rustc_data_structures/src/vec_cache/tests.rs
+index f12937ad56..68c4855ba7 100644
+--- a/compiler/rustc_data_structures/src/vec_cache/tests.rs
++++ b/compiler/rustc_data_structures/src/vec_cache/tests.rs
+@@ -53,6 +53,7 @@ fn vec_cache_insert_and_check() {
+ }
+ 
+ #[test]
++#[ignore]
+ fn sparse_inserts() {
+     let cache: VecCache<u32, u8, u32> = VecCache::default();
+     let end = if cfg!(target_pointer_width = "64") && cfg!(target_os = "linux") {
 diff --git a/compiler/rustc_errors/src/markdown/tests/term.rs b/compiler/rustc_errors/src/markdown/tests/term.rs
+index d4cbb8c214..4981d2ffa7 100644
 --- a/compiler/rustc_errors/src/markdown/tests/term.rs
 +++ b/compiler/rustc_errors/src/markdown/tests/term.rs
 @@ -60,6 +60,7 @@ fn test_wrapping_write() {
  }
-
+ 
  #[test]
 +#[ignore]
  fn test_output() {
      // Capture `--bless` when run via ./x
      let bless = std::env::var_os("RUSTC_BLESS").is_some_and(|v| v != "0");
 diff --git a/compiler/rustc_interface/src/tests.rs b/compiler/rustc_interface/src/tests.rs
+index 0d584be4ad..f851927dc3 100644
 --- a/compiler/rustc_interface/src/tests.rs
 +++ b/compiler/rustc_interface/src/tests.rs
 @@ -144,6 +144,7 @@ fn assert_non_crate_hash_different(x: &Options, y: &Options) {
-
+ 
  // When the user supplies --test we should implicitly supply --cfg test
  #[test]
 +#[ignore]
@@ -31,7 +103,7 @@ diff --git a/compiler/rustc_interface/src/tests.rs b/compiler/rustc_interface/sr
      sess_and_cfg(&["--test"], |_sess, cfg| {
          assert!(cfg.contains(&(sym::test, None)));
 @@ -152,6 +153,7 @@ fn test_switch_implies_cfg_test() {
-
+ 
  // When the user supplies --test and --cfg test, don't implicitly add another --cfg test
  #[test]
 +#[ignore]
@@ -40,17 +112,76 @@ diff --git a/compiler/rustc_interface/src/tests.rs b/compiler/rustc_interface/sr
          let mut test_items = cfg.iter().filter(|&&(name, _)| name == sym::test);
 @@ -161,6 +163,7 @@ fn test_switch_implies_cfg_test_unless_cfg_test() {
  }
-
+ 
  #[test]
 +#[ignore]
  fn test_can_print_warnings() {
      sess_and_cfg(&["-Awarnings"], |sess, _cfg| {
          assert!(!sess.dcx().can_emit_warnings());
+@@ -179,6 +182,7 @@ fn test_can_print_warnings() {
+ // storing the absolute cwd there invalidates the incremental cache across build
+ // directories (see #132132). It must instead be applied via `file_path_mapping`.
+ #[test]
++#[ignore]
+ fn test_remap_cwd_prefix_not_in_remap_path_prefix() {
+     sess_and_cfg(
+         &["--remap-path-prefix=/explicit=mapped", "-Zremap-cwd-prefix=cwd-mapped"],
+diff --git a/library/alloctests/tests/sort/tests.rs b/library/alloctests/tests/sort/tests.rs
+index ec4c4fa619..50740fa20a 100644
+--- a/library/alloctests/tests/sort/tests.rs
++++ b/library/alloctests/tests/sort/tests.rs
+@@ -929,12 +929,14 @@ gen_sort_test_fns_with_default_patterns_3_ty!(
+ macro_rules! instantiate_sort_test_inner {
+     ($sort_impl:ty, miri_yes, $test_fn_name:ident) => {
+         #[test]
++        #[ignore]
+         fn $test_fn_name() {
+             $crate::sort::tests::$test_fn_name::<$sort_impl>();
+         }
+     };
+     ($sort_impl:ty, miri_no, $test_fn_name:ident) => {
+         #[test]
++        #[ignore]
+         #[cfg_attr(miri, ignore)]
+         fn $test_fn_name() {
+             $crate::sort::tests::$test_fn_name::<$sort_impl>();
+diff --git a/library/coretests/benches/num/int_log/mod.rs b/library/coretests/benches/num/int_log/mod.rs
+index 171d7e31cd..20f6576d41 100644
+--- a/library/coretests/benches/num/int_log/mod.rs
++++ b/library/coretests/benches/num/int_log/mod.rs
+@@ -98,6 +98,7 @@ macro_rules! int_log_bench {
+         }
+ 
+         #[bench]
++        #[ignore]
+         fn $geometric(bench: &mut Bencher) {
+             let bases: [$t; 16] = [2, 3, 4, 5, 7, 8, 9, 15, 16, 17, 31, 32, 33, 63, 64, 65];
+             let base_and_numbers: Vec<($t, Vec<$t>)> = bases
+diff --git a/library/std/tests/sync/mutex.rs b/library/std/tests/sync/mutex.rs
+index 75a6bf6460..4d555df17e 100644
+--- a/library/std/tests/sync/mutex.rs
++++ b/library/std/tests/sync/mutex.rs
+@@ -440,6 +440,7 @@ fn test_mutex_arc_poison() {
+ 
+ #[test]
+ #[cfg_attr(not(panic = "unwind"), ignore = "test requires unwinding support")]
++#[ignore]
+ fn test_mutex_arc_poison_mapped() {
+     let arc = Arc::new(Mutex::new(1));
+     assert!(!arc.is_poisoned());
+@@ -456,6 +457,7 @@ fn test_mutex_arc_poison_mapped() {
+ 
+ #[test]
+ #[cfg_attr(not(panic = "unwind"), ignore = "test requires unwinding support")]
++#[ignore]
+ fn panic_while_mapping_unlocked_poison() {
+     let lock = Mutex::new(());
+ 
 diff --git a/library/std/tests/sync/rwlock.rs b/library/std/tests/sync/rwlock.rs
-index 1a9d3d3f12f..0a9cfc48806 100644
+index 311866dab4..805a5171a1 100644
 --- a/library/std/tests/sync/rwlock.rs
 +++ b/library/std/tests/sync/rwlock.rs
-@@ -605,6 +605,7 @@
+@@ -605,6 +605,7 @@ fn test_replace_poison() {
  
  #[test]
  #[cfg_attr(not(panic = "unwind"), ignore = "test requires unwinding support")]
@@ -58,7 +189,7 @@ index 1a9d3d3f12f..0a9cfc48806 100644
  fn test_rw_arc_poison_wr() {
      let arc = Arc::new(RwLock::new(1));
      let arc2 = arc.clone();
-@@ -618,6 +619,7 @@
+@@ -618,6 +619,7 @@ fn test_rw_arc_poison_wr() {
  
  #[test]
  #[cfg_attr(not(panic = "unwind"), ignore = "test requires unwinding support")]
@@ -66,7 +197,7 @@ index 1a9d3d3f12f..0a9cfc48806 100644
  fn test_rw_arc_poison_mapped_w_r() {
      let arc = Arc::new(RwLock::new(1));
      let arc2 = arc.clone();
-@@ -632,6 +634,7 @@
+@@ -632,6 +634,7 @@ fn test_rw_arc_poison_mapped_w_r() {
  
  #[test]
  #[cfg_attr(not(panic = "unwind"), ignore = "test requires unwinding support")]
@@ -74,7 +205,7 @@ index 1a9d3d3f12f..0a9cfc48806 100644
  fn test_rw_arc_poison_ww() {
      let arc = Arc::new(RwLock::new(1));
      assert!(!arc.is_poisoned());
-@@ -646,6 +649,7 @@
+@@ -646,6 +649,7 @@ fn test_rw_arc_poison_ww() {
  }
  
  #[test]
@@ -82,7 +213,7 @@ index 1a9d3d3f12f..0a9cfc48806 100644
  #[cfg_attr(not(panic = "unwind"), ignore = "test requires unwinding support")]
  fn test_rw_arc_poison_mapped_w_w() {
      let arc = Arc::new(RwLock::new(1));
-@@ -662,6 +666,7 @@
+@@ -662,6 +666,7 @@ fn test_rw_arc_poison_mapped_w_w() {
  
  #[test]
  #[cfg_attr(not(panic = "unwind"), ignore = "test requires unwinding support")]
@@ -90,7 +221,7 @@ index 1a9d3d3f12f..0a9cfc48806 100644
  fn test_rw_arc_no_poison_rr() {
      let arc = Arc::new(RwLock::new(1));
      let arc2 = arc.clone();
-@@ -691,6 +696,7 @@
+@@ -691,6 +696,7 @@ fn test_rw_arc_no_poison_mapped_r_r() {
  
  #[test]
  #[cfg_attr(not(panic = "unwind"), ignore = "test requires unwinding support")]
@@ -98,7 +229,7 @@ index 1a9d3d3f12f..0a9cfc48806 100644
  fn test_rw_arc_no_poison_rw() {
      let arc = Arc::new(RwLock::new(1));
      let arc2 = arc.clone();
-@@ -794,6 +800,7 @@
+@@ -794,6 +800,7 @@ fn panic_while_mapping_read_unlocked_no_poison() {
  
  #[test]
  #[cfg_attr(not(panic = "unwind"), ignore = "test requires unwinding support")]
@@ -106,105 +237,60 @@ index 1a9d3d3f12f..0a9cfc48806 100644
  fn panic_while_mapping_write_unlocked_poison() {
      let lock = RwLock::new(());
  
-diff --git a/library/test/src/tests.rs b/library/test/src/tests.rs
---- a/library/test/src/tests.rs
-+++ b/library/test/src/tests.rs
-@@ -414,6 +414,7 @@
- }
-
+diff --git a/library/std/tests/thread_local/tests.rs b/library/std/tests/thread_local/tests.rs
+index df9b99ef0a..a428652d6e 100644
+--- a/library/std/tests/thread_local/tests.rs
++++ b/library/std/tests/thread_local/tests.rs
+@@ -370,6 +370,7 @@ fn join_orders_after_tls_destructors() {
+ // ** musl: https://github.com/kraj/musl/blob/1880359b54ff7dd9f5016002bfdae4b136007dde/src/thread/pthread_key_create.c#L87
+ #[cfg(target_thread_local)]
  #[test]
 +#[ignore]
- fn test_time_options_threshold() {
-     let unit = TimeThreshold::new(Duration::from_millis(50), Duration::from_millis(100));
-     let integration = TimeThreshold::new(Duration::from_millis(500), Duration::from_millis(1000));
-diff --git a/library/std/tests/sync/mutex.rs b/library/std/tests/sync/mutex.rs
---- a/library/std/tests/sync/mutex.rs
-+++ b/library/std/tests/sync/mutex.rs
-@@ -440,6 +440,7 @@
+ fn thread_current_in_dtor() {
+     use std::thread::Builder;
  
- #[test]
- #[cfg_attr(not(panic = "unwind"), ignore = "test requires unwinding support")]
-+#[ignore]
- fn test_mutex_arc_poison_mapped() {
-     let arc = Arc::new(Mutex::new(1));
-     assert!(!arc.is_poisoned());
-@@ -456,6 +457,7 @@
+diff --git a/library/std_detect/src/detect/os/linux/aarch64/tests.rs b/library/std_detect/src/detect/os/linux/aarch64/tests.rs
+index 4d7c9a419d..d3ceaaf8f7 100644
+--- a/library/std_detect/src/detect/os/linux/aarch64/tests.rs
++++ b/library/std_detect/src/detect/os/linux/aarch64/tests.rs
+@@ -23,6 +23,7 @@ fn baseline_hwcaps() -> AtHwcap {
+ }
  
  #[test]
- #[cfg_attr(not(panic = "unwind"), ignore = "test requires unwinding support")]
 +#[ignore]
- fn panic_while_mapping_unlocked_poison() {
-     let lock = Mutex::new(());
-
-diff --git a/library/coretests/benches/num/int_log/mod.rs b/library/coretests/benches/num/int_log/mod.rs
-index 3807cd5d76c..018c5c04456 100644
---- a/library/coretests/benches/num/int_log/mod.rs
-+++ b/library/coretests/benches/num/int_log/mod.rs
-@@ -98,6 +98,7 @@ fn $random_small(bench: &mut Bencher) {
-         }
-
-         #[bench]
-+        #[ignore]
-         fn $geometric(bench: &mut Bencher) {
-             let bases: [$t; 16] = [2, 3, 4, 5, 7, 8, 9, 15, 16, 17, 31, 32, 33, 63, 64, 65];
-             let base_and_numbers: Vec<($t, Vec<$t>)> = bases
-diff --git a/compiler/rustc_data_structures/src/tagged_ptr/tests.rs b/compiler/rustc_data_structures/src/tagged_ptr/tests.rs
-index 160af8a65d..686f4607bb 100644
---- a/compiler/rustc_data_structures/src/tagged_ptr/tests.rs
-+++ b/compiler/rustc_data_structures/src/tagged_ptr/tests.rs
-@@ -43,6 +43,7 @@ use crate::stable_hasher::{HashStable, StableHasher};
+ fn linux_empty_hwcap2_aarch64() {
+     let file = concat!(
+         env!("CARGO_MANIFEST_DIR"),
+@@ -35,6 +36,7 @@ fn linux_empty_hwcap2_aarch64() {
+     assert_eq!(AtHwcap::from(v), baseline_hwcaps());
  }
-
  #[test]
 +#[ignore]
- fn smoke() {
-     let value = 12u32;
-     let reference = &value;
-diff --git a/library/std/tests/thread_local/tests.rs b/library/std/tests/thread_local/tests.rs
-index 9d4f52a092..d425e5f7b7 100644
---- a/library/std/tests/thread_local/tests.rs
-+++ b/library/std/tests/thread_local/tests.rs
-@@ -363,6 +363,7 @@ fn join_orders_after_tls_destructors() {
- // ** musl: https://github.com/kraj/musl/blob/1880359b54ff7dd9f5016002bfdae4b136007dde/src/thread/pthread_key_create.c#L87
- #[cfg(target_thread_local)]
+ fn linux_no_hwcap2_aarch64() {
+     let file =
+         concat!(env!("CARGO_MANIFEST_DIR"), "/src/detect/test_data/linux-no-hwcap2-aarch64.auxv");
+@@ -45,6 +47,7 @@ fn linux_no_hwcap2_aarch64() {
+     assert_eq!(AtHwcap::from(v), baseline_hwcaps());
+ }
  #[test]
 +#[ignore]
- fn thread_current_in_dtor() {
-     use std::thread::Builder;
-
-diff --git a/library/alloctests/tests/sort/tests.rs b/library/alloctests/tests/sort/tests.rs
-index 14e6013f96..b670f27ab4 100644
---- a/library/alloctests/tests/sort/tests.rs
-+++ b/library/alloctests/tests/sort/tests.rs
-@@ -929,12 +929,14 @@ gen_sort_test_fns_with_default_patterns_3_ty!(
- macro_rules! instantiate_sort_test_inner {
-     ($sort_impl:ty, miri_yes, $test_fn_name:ident) => {
-         #[test]
-+        #[ignore]
-         fn $test_fn_name() {
-             $crate::sort::tests::$test_fn_name::<$sort_impl>();
-         }
-     };
-     ($sort_impl:ty, miri_no, $test_fn_name:ident) => {
-         #[test]
-+        #[ignore]
-         #[cfg_attr(miri, ignore)]
-         fn $test_fn_name() {
-             $crate::sort::tests::$test_fn_name::<$sort_impl>();
-diff --git a/compiler/rustc_data_structures/src/vec_cache/tests.rs b/compiler/rustc_data_structures/src/vec_cache/tests.rs
-index a05f274136..0e69b4cb98 100644
---- a/compiler/rustc_data_structures/src/vec_cache/tests.rs
-+++ b/compiler/rustc_data_structures/src/vec_cache/tests.rs
-@@ -53,6 +53,7 @@ fn vec_cache_insert_and_check() {
+ fn linux_hwcap2_aarch64() {
+     let file =
+         concat!(env!("CARGO_MANIFEST_DIR"), "/src/detect/test_data/linux-hwcap2-aarch64.auxv");
+diff --git a/library/test/src/tests.rs b/library/test/src/tests.rs
+index 95fd18e483..4572717c22 100644
+--- a/library/test/src/tests.rs
++++ b/library/test/src/tests.rs
+@@ -423,6 +423,7 @@ fn test_exec_time(millis: u64) -> TestExecTime {
  }
-
+ 
  #[test]
 +#[ignore]
- fn sparse_inserts() {
-     let cache: VecCache<u32, u8, u32> = VecCache::default();
-     let end = if cfg!(target_pointer_width = "64") && cfg!(target_os = "linux") {
+ fn test_time_options_threshold() {
+     let unit = TimeThreshold::new(Duration::from_millis(50), Duration::from_millis(100));
+     let integration = TimeThreshold::new(Duration::from_millis(500), Duration::from_millis(1000));
 diff --git a/tests/ui/abi/rust-cold-works-with-rustic-args.rs b/tests/ui/abi/rust-cold-works-with-rustic-args.rs
-index 551485469d3..575db924968 100644
+index 94227f71a3..5d996293b9 100644
 --- a/tests/ui/abi/rust-cold-works-with-rustic-args.rs
 +++ b/tests/ui/abi/rust-cold-works-with-rustic-args.rs
 @@ -1,6 +1,7 @@
@@ -215,8 +301,19 @@ index 551485469d3..575db924968 100644
  // We used to not handle all "rustic" ABIs in a (relatively) uniform way,
  // so we failed to fix up arguments for actually passing through the ABI...
  #![feature(rust_cold_cc)]
+diff --git a/tests/ui/c-variadic/same-program-multiple-abis-arm.rs b/tests/ui/c-variadic/same-program-multiple-abis-arm.rs
+index d8209ec016..00e1a72b21 100644
+--- a/tests/ui/c-variadic/same-program-multiple-abis-arm.rs
++++ b/tests/ui/c-variadic/same-program-multiple-abis-arm.rs
+@@ -1,5 +1,6 @@
+ //@ run-pass
+ //@ only-arm
++//@ ignore-arm
+ //@ ignore-thumb (this test uses arm assembly)
+ //@ only-eabihf (the assembly below requires float hardware support)
+ 
 diff --git a/tests/ui/linking/executable-no-mangle-strip.rs b/tests/ui/linking/executable-no-mangle-strip.rs
-index cc283dc53..73cbab9c0 100644
+index 240c16af67..17085e7d4b 100644
 --- a/tests/ui/linking/executable-no-mangle-strip.rs
 +++ b/tests/ui/linking/executable-no-mangle-strip.rs
 @@ -1,6 +1,8 @@
@@ -228,36 +325,8 @@ index cc283dc53..73cbab9c0 100644
  
  // Regression test for <https://github.com/rust-lang/rust/issues/139744>.
  // Functions in the binary marked with no_mangle should be GC-ed if they
-diff --git a/library/std_detect/src/detect/os/linux/aarch64/tests.rs b/library/std_detect/src/detect/os/linux/aarch64/tests.rs
-index a3562f2fd93..d4e52ed91be 100644
---- a/library/std_detect/src/detect/os/linux/aarch64/tests.rs
-+++ b/library/std_detect/src/detect/os/linux/aarch64/tests.rs
-@@ -23,6 +23,7 @@ fn baseline_hwcaps() -> AtHwcap {
- }
-
- #[test]
-+#[ignore]
- fn linux_empty_hwcap2_aarch64() {
-     let file = concat!(
-         env!("CARGO_MANIFEST_DIR"),
-@@ -35,6 +36,7 @@ fn linux_empty_hwcap2_aarch64() {
-     assert_eq!(AtHwcap::from(v), baseline_hwcaps());
- }
- #[test]
-+#[ignore]
- fn linux_no_hwcap2_aarch64() {
-     let file =
-         concat!(env!("CARGO_MANIFEST_DIR"), "/src/detect/test_data/linux-no-hwcap2-aarch64.auxv");
-@@ -45,6 +47,7 @@ fn linux_no_hwcap2_aarch64() {
-     assert_eq!(AtHwcap::from(v), baseline_hwcaps());
- }
- #[test]
-+#[ignore]
- fn linux_hwcap2_aarch64() {
-     let file =
-         concat!(env!("CARGO_MANIFEST_DIR"), "/src/detect/test_data/linux-hwcap2-aarch64.auxv");
 diff --git a/tests/ui/no_std/simple-runs.rs b/tests/ui/no_std/simple-runs.rs
-index af44dfe..e6674e5 100644
+index af44dfec31..e6674e5259 100644
 --- a/tests/ui/no_std/simple-runs.rs
 +++ b/tests/ui/no_std/simple-runs.rs
 @@ -2,6 +2,7 @@
@@ -268,48 +337,3 @@ index af44dfe..e6674e5 100644
  //@ ignore-wasm different `main` convention
  
  #![feature(lang_items)]
-diff --git a/compiler/rustc/src/main.rs b/compiler/rustc/src/main.rs
-index 89c61cd..144ea0e 100644
---- a/compiler/rustc/src/main.rs
-+++ b/compiler/rustc/src/main.rs
-@@ -3,6 +3,7 @@
- // Several crates are depended upon but unused so that they are present in the sysroot
- #![expect(unused_crate_dependencies)]
-
-+#[allow(unused_imports)]
- use std::process::ExitCode;
-
- // A note about jemalloc: rustc uses jemalloc when built for CI and
-@@ -34,8 +34,10 @@
- // to compare their performance, see
- // https://github.com/rust-lang/rust/commit/b90cfc887c31c3e7a9e6d462e2464db1fe506175#diff-43914724af6e464c1da2171e4a9b6c7e607d5bc1203fa95c0ab85be4122605ef
- // for an example of how to do so.
-+#[cfg(not(test))]
- rustc_driver::override_c_allocator_in_binary!();
- 
-+#[cfg(not(test))]
- fn main() -> ExitCode {
-     rustc_driver::main()
- }
-diff --git a/tests/ui/c-variadic/same-program-multiple-abis-arm.rs b/tests/ui/c-variadic/same-program-multiple-abis-arm.rs
-index fbc5573..f259529 100644
---- a/tests/ui/c-variadic/same-program-multiple-abis-arm.rs
-+++ b/tests/ui/c-variadic/same-program-multiple-abis-arm.rs
-@@ -1,4 +1,5 @@
- //@ run-pass
- //@ only-arm
-+//@ ignore-arm
- //@ ignore-thumb (this test uses arm assembly)
- //@ only-eabihf (the assembly below requires float hardware support)
-diff --git a/compiler/rustc_interface/src/tests.rs b/compiler/rustc_interface/src/tests.rs
-index ab69cf5..f0e3fd3 100644
---- a/compiler/rustc_interface/src/tests.rs
-+++ b/compiler/rustc_interface/src/tests.rs
-@@ -182,6 +182,7 @@ fn test_can_print_warnings() {
- // storing the absolute cwd there invalidates the incremental cache across build
- // directories (see #132132). It must instead be applied via `file_path_mapping`.
- #[test]
-+#[ignore]
- fn test_remap_cwd_prefix_not_in_remap_path_prefix() {
-     sess_and_cfg(
-         &["--remap-path-prefix=/explicit=mapped", "-Zremap-cwd-prefix=cwd-mapped"],
diff --git a/meta/recipes-devtools/rust/recipes-devtools/rust/rust-source_%.bbappend b/meta/recipes-devtools/rust/recipes-devtools/rust/rust-source_%.bbappend
new file mode 100644
index 0000000000..1b6c91265f
--- /dev/null
+++ b/meta/recipes-devtools/rust/recipes-devtools/rust/rust-source_%.bbappend
@@ -0,0 +1,2 @@
+FILESEXTRAPATHS:prepend := "${THISDIR}/${PN}:"
+
diff --git a/meta/recipes-devtools/rust/rust-snapshot.inc b/meta/recipes-devtools/rust/rust-snapshot.inc
deleted file mode 100644
index 1082c0d72a..0000000000
--- a/meta/recipes-devtools/rust/rust-snapshot.inc
+++ /dev/null
@@ -1,70 +0,0 @@
-## This is information on the rust-snapshot (binary) used to build our current release.
-## snapshot info is taken from rust/src/stage0
-## Rust is self-hosting and bootstraps itself with a pre-built previous version of itself.
-## The exact (previous) version that has been used is specified in the source tarball.
-## The version is replicated here.
-
-SNAPSHOT_VERSION = "1.99.0"
-
-SRC_URI[rustc-snapshot-aarch64.sha256sum] = "89c0f1a3a44df63c95e5d5f2ba093d0a12c5f5f57f8635f8a7a0ce50cf86600e"
-SRC_URI[rust-std-snapshot-aarch64.sha256sum] = "1cf7e2ef58ed1cfa6f1adea18e155cbf254c1951f39e5f5e3376879f55fd64a4"
-SRC_URI[cargo-snapshot-aarch64.sha256sum] = "113229fcc16cc1ba004923a4cc275fbf3281dafaaf8b97269f9c00189d497fd4"
-SRC_URI[clippy-snapshot-aarch64.sha256sum] = "42e49dc02d29949395c0c072585961f6c9b5408110236087828d4e2f94ca96ef"
-
-SRC_URI[rustc-snapshot-i686.sha256sum] = "17d94ac00b3a5ae896022aabd9e73fb56f01881c9bd3d5095e08d9c9e608f4ac"
-SRC_URI[rust-std-snapshot-i686.sha256sum] = "b13902a225a6109588de09167831da111c70a30bedb2d9b9754d9fb13dc6e558"
-SRC_URI[cargo-snapshot-i686.sha256sum] = "a6cdcfd06454695375a3aa89c37b0431b5146d55b1111fc323ac92a15d1d087a"
-SRC_URI[clippy-snapshot-i686.sha256sum] = "e3295d8f8fc7658e8135a3fdad3a9f7d7dc34d38540f4efc720502dcf952fc86"
-
-SRC_URI[rustc-snapshot-loongarch64.sha256sum] = "70e0b964f64c462ebb0b9ef1c4e08c3a87a724fbae16b1ca866127e68d4f5e7d"
-SRC_URI[rust-std-snapshot-loongarch64.sha256sum] = "31418c9492c57eff5893f7d80d6cf776d968dfcfe1750be8c2bf2c05b19689d9"
-SRC_URI[cargo-snapshot-loongarch64.sha256sum] = "dd5901c5668513c0640fff626aa7fce42d33ceb18afecc91e1163063ea859cd1"
-SRC_URI[clippy-snapshot-loongarch64.sha256sum] = "ef24b5ed352469eb5efd9eed4e68928ff684682865a70c5e74c372b5d356f034"
-
-SRC_URI[rustc-snapshot-powerpc.sha256sum] = "ad672e3d515cfbb33e8e05d4fb15a5dfa745988b9699f5b62d1cb9ba13dde81c"
-SRC_URI[rust-std-snapshot-powerpc.sha256sum] = "f2ce1424fc9272a64f358f8d28c72f277f7fa626c256f115daae0ecfa12a8999"
-SRC_URI[cargo-snapshot-powerpc.sha256sum] = "a511dd7f315fe6097a12de73c1b4041ae6b5c2880e88ed2afba2b36d79074bf7"
-SRC_URI[clippy-snapshot-powerpc.sha256sum] = "bfc3191f0086878a7e72b3362f8a36ccd9bb9a88ad14c122334443b16eb39f28"
-
-SRC_URI[rustc-snapshot-powerpc64.sha256sum] = "fd891495f63d0aa1168875f8a0160ec1587d2ef6bb83979f03e9aa7c21ca8362"
-SRC_URI[rust-std-snapshot-powerpc64.sha256sum] = "8b9ac17c3410a1ca895c2280c839fd1d1df7adcb6435137eb3030bb255ee69cf"
-SRC_URI[cargo-snapshot-powerpc64.sha256sum] = "18134aecb63ee24aa980c9843cf24bdaeb9c2dd8aeca832ae5b88ca5d8856981"
-SRC_URI[clippy-snapshot-powerpc64.sha256sum] = "388e0748e40ec77ab799806e1f48b615ab8e65220d3c9a6838dfa172bea8b4a0"
-
-SRC_URI[rustc-snapshot-powerpc64le.sha256sum] = "308c82f4c4ba93e7614a27660347ed6b419f3570c5bc1046f73d840b7728dbc9"
-SRC_URI[rust-std-snapshot-powerpc64le.sha256sum] = "8c1a6857ba1be316ff453efc4d2aefd43756ecdb6d549a3d64be7351c4a55bdd"
-SRC_URI[cargo-snapshot-powerpc64le.sha256sum] = "bbdf0aa56ce2dd7347e9a06861f9bd2d8015e2dadcf80edcb843892efc68174a"
-SRC_URI[clippy-snapshot-powerpc64le.sha256sum] = "4ce616ff452ec0491876d00fe1c89fab786b6ce7fd0289c0e0f47da1bfac7039"
-
-SRC_URI[rustc-snapshot-riscv64gc.sha256sum] = "80db2efdcf26ba75b1c38c6da896ff332d1bb6d0fbde6b1d2336a7ea475c6e40"
-SRC_URI[rust-std-snapshot-riscv64gc.sha256sum] = "646847eb1d0b58c55118390a2b1a6af871e4bc581651b5047dcbdfd0a24629f9"
-SRC_URI[cargo-snapshot-riscv64gc.sha256sum] = "999311c0ee828b3988f16abcd586d1189ebab6d37081197d89a9883c4b7d2134"
-SRC_URI[clippy-snapshot-riscv64gc.sha256sum] = "c4ae4e5e03e3ce8c2f2b93a4b59e2f3c8f47a1647de29458f8e26e76079b0d61"
-
-SRC_URI[rustc-snapshot-s390x.sha256sum] = "b598d8f89ac024fa9839de2393787eb85bed071528236f0a282e8100d852cb4a"
-SRC_URI[rust-std-snapshot-s390x.sha256sum] = "ec386455256a3ef1d16bccb02a040cbb6978af565f716fdc26684054b19dd0d0"
-SRC_URI[cargo-snapshot-s390x.sha256sum] = "c6f4d75baf64f08a449d89d1f5cacb4e14a3be40a8623a00ea1530a6e3fa9d9e"
-SRC_URI[clippy-snapshot-s390x.sha256sum] = "ad97b001f4c73442307434176fc97cdcf7a80820d728f48bebfb31237ca8b55c"
-
-SRC_URI[rustc-snapshot-x86_64.sha256sum] = "77171ba2a0345fdf2abc4fedda55d6de078dae7a68527c28be8c77dcc9604bd5"
-SRC_URI[rust-std-snapshot-x86_64.sha256sum] = "3e58dff2d0b72196b5ea4e90536e174d400de88564a52694686b81e091169933"
-SRC_URI[cargo-snapshot-x86_64.sha256sum] = "d7674918d28093097614cd9728b6ca60db9ea3038f640f0bd1e9a4188c7568ce"
-SRC_URI[clippy-snapshot-x86_64.sha256sum] = "982442e32ad8dd3f0bb3a30db74038da5f71fd9bf1a865cc71da8ea5d4ec71ec"
-
-SRC_URI[rust-std-snapshot-i586.sha256sum] = "0d2e0687934fd8f79e75a092e9a4c1240ca8346b61aa22dae0921a3d66274b18"
-
-SRC_URI[rust-std-snapshot-riscv64a23.sha256sum] = "e63bf434820d6a2f95396428d1659dac8ef915bc1432d730091ae399518d5fbe"
-
-SRC_URI[rust-std-snapshot-sparc64.sha256sum] = "ef4399ed88f527bb71b937583a7e5bf36177d83fb55b8c58973ae146579c5ed6"
-
-SRC_URI += " \
-    ${RUST_DIST_SERVER}/dist/${RUST_STD_SNAPSHOT}.tar.xz;name=rust-std-snapshot-${RUST_BUILD_ARCH};subdir=rust-snapshot-components \
-    ${RUST_DIST_SERVER}/dist/${RUSTC_SNAPSHOT}.tar.xz;name=rustc-snapshot-${RUST_BUILD_ARCH};subdir=rust-snapshot-components \
-    ${RUST_DIST_SERVER}/dist/${CARGO_SNAPSHOT}.tar.xz;name=cargo-snapshot-${RUST_BUILD_ARCH};subdir=rust-snapshot-components \
-"
-
-RUST_DIST_SERVER = "https://static.rust-lang.org"
-
-RUST_STD_SNAPSHOT = "rust-std-${SNAPSHOT_VERSION}-${RUST_BUILD_ARCH}-unknown-linux-gnu"
-RUSTC_SNAPSHOT = "rustc-${SNAPSHOT_VERSION}-${RUST_BUILD_ARCH}-unknown-linux-gnu"
-CARGO_SNAPSHOT = "cargo-${SNAPSHOT_VERSION}-${RUST_BUILD_ARCH}-unknown-linux-gnu"
diff --git a/meta/recipes-devtools/rust/rust-source.inc b/meta/recipes-devtools/rust/rust-source.inc
deleted file mode 100644
index 94a20a5350..0000000000
--- a/meta/recipes-devtools/rust/rust-source.inc
+++ /dev/null
@@ -1,22 +0,0 @@
-RUST_VERSION ?= "${@d.getVar('PV').split('-')[0]}"
-
-SRC_URI += "https://static.rust-lang.org/dist/rustc-${RUST_VERSION}-src.tar.xz;name=rust \
-            file://rust-oe-selftest.patch;patchdir=${RUSTSRC} \
-            file://cc-hash-object-names-relative-to-source-roots.patch;patchdir=${RUSTSRC} \
-            file://0001-src-core-build_steps-tool.rs-switch-off-lto-for-rust.patch;patchdir=${RUSTSRC} \
-            file://0002-Fix-rust-build-failure-with-unstable-options.patch;patchdir=${RUSTSRC} \
-            file://0003-cargo-omit-host-triple-from-unit-metadata-hash.patch;patchdir=${RUSTSRC} \
-            file://0004-Re-bless-tests-adjust-for-new-Cargo-lints.patch;patchdir=${RUSTSRC} \
-            file://0005-rustc_llvm-drop-native-sysroot-L-when-cross-building.patch;patchdir=${RUSTSRC} \
-            file://0006-alloctests-use-thread-local-in-c_str_alloc_error.patch;patchdir=${RUSTSRC} \
-"
-SRC_URI[rust.sha256sum] = "90dab90b8084eb57c35ae2b1d0b70c8e5138ace6023b22c60a5a400f586f63b2"
-
-# Point UNPACKDIR into the work-shared location so rust-source.bb and all
-# consumers (via S/RUSTSRC) reference a single shared source tree.
-UNPACKDIR = "${TMPDIR}/work-shared/rust-source-${PV}-${PR}/sources"
-RUSTSRC = "${UNPACKDIR}/rustc-${PV}-src"
-S = "${RUSTSRC}"
-
-UPSTREAM_CHECK_URI = "https://forge.rust-lang.org/infra/other-installation-methods.html"
-UPSTREAM_CHECK_REGEX = "rustc-(?P<pver>\d+(\.\d+)+)-src"
diff --git a/meta/recipes-devtools/rust/rust-source_1.100.0.bb b/meta/recipes-devtools/rust/rust-source_1.100.0.bb
deleted file mode 100644
index 5649c3e937..0000000000
--- a/meta/recipes-devtools/rust/rust-source_1.100.0.bb
+++ /dev/null
@@ -1,128 +0,0 @@
-# rust-source_${PN}.bb - Shared source recipe for the Rust toolchain
-#
-# This recipe fetches, unpacks, and patches the rustc source tree into a
-# work-shared location so that rust, cargo, libstd-rs, and their native/nativesdk
-# variants all share a single copy of the source. This eliminates duplication
-# (up to 11 copies of the ~4.2 GB source tree in multilib + nativesdk builds)
-# and significantly reduces disk usage (~46.2 GB -> ~4.2 GB for rustc-src).
-#
-# Only do_fetch, do_unpack, and do_patch are meaningful here. All other
-# tasks are disabled since this recipe exists solely to provide sources.
-
-SUMMARY = "Rust sources"
-HOMEPAGE = "http://www.rust-lang.org"
-SECTION = "devel"
-LICENSE = "Unicode-3.0 AND (Apache-2.0 OR MIT)"
-LIC_FILES_CHKSUM = "file://COPYRIGHT;md5=11a3899825f4376896e438c8c753f8dc"
-
-# This recipe only provides source; disable build/install/packaging tasks
-deltask do_configure
-deltask do_compile
-deltask do_install
-deltask do_populate_sysroot
-deltask do_populate_lic
-
-# Prevent rm_work from removing the shared source tree
-RM_WORK_EXCLUDE += "${PN}"
-
-require rust-source.inc
-require rust-snapshot.inc
-
-inherit allarch nopackages
-
-PN = "rust-source-${PV}"
-BPN = "rust-source"
-
-# Place WORKDIR under work-shared so all consumers reference the same location
-WORKDIR = "${TMPDIR}/work-shared/rust-source-${PV}-${PR}"
-SSTATE_SWSPEC = "sstate:rust-source::${PV}:${PR}::${SSTATE_VERSION}:"
-
-# Use work-shared stamp directory so sstate is shared across all architectures
-STAMP = "${STAMPS_DIR}/work-shared/rust-source-${PV}-${PR}"
-STAMPCLEAN = "${STAMPS_DIR}/work-shared/rust-source-${PV}-*"
-
-DEPENDS = ""
-PACKAGES = ""
-baselib = "lib"
-PACKAGE_ARCH = "all"
-
-B = "${WORKDIR}/build"
-
-# rust-source.bb does not inherit rust-common.bbclass (it is allarch/nopackages
-# and has no toolchain dependencies), so we define RUST_BUILD_ARCH locally for
-# snapshot URL resolution in rust-snapshot.inc.
-RUST_BUILD_ARCH = "${@{'ppc': 'powerpc', 'ppc64': 'powerpc64', 'ppc64le': 'powerpc64le', 'riscv64': 'riscv64gc'}.get(d.getVar('BUILD_ARCH'), d.getVar('BUILD_ARCH'))}"
-
-EXCLUDE_FROM_WORLD = "1"
-
-addtask do_update_snapshot after do_patch
-do_update_snapshot[nostamp] = "1"
-
-# Run with `bitbake rust-source-${PV} -c update_snapshot` to update `rust-snapshot.inc`
-# with the checksums for the rust snapshot associated with this rustc-src tarball.
-python do_update_snapshot() {
-    import json
-    import re
-    import sys
-
-    from collections import defaultdict
-
-    key_value_pairs = {}
-    with open(os.path.join(d.getVar("S"), "src", "stage0")) as f:
-        for line in f:
-            # Skip empty lines or comments
-            if not line.strip() or line.startswith("#"):
-                continue
-            # Split the line into key and value using '=' as separator
-            match = re.match(r'(\S+)\s*=\s*(\S+)', line.strip())
-            if match:
-                key = match.group(1)
-                value = match.group(2)
-                key_value_pairs[key] = value
-    # Extract the required values from key_value_pairs
-    config_dist_server = key_value_pairs.get('dist_server', '')
-    compiler_date = key_value_pairs.get('compiler_date', '')
-    compiler_version = key_value_pairs.get('compiler_version', '')
-
-    src_uri = defaultdict(list)
-    # Assuming checksums_sha256 is now a key-value pair like: checksum_key = checksum_value
-    for k, v in key_value_pairs.items():
-        # Match the pattern for checksums
-        if "dist" in k and "tar.xz" in k:
-            m = re.search(f"dist/{compiler_date}/(?P<component>.*)-{compiler_version}-(?P<arch>.*)-unknown-linux-gnu\\.tar\\.xz", k)
-            if m:
-                component = m.group('component')
-                arch = m.group('arch')
-                src_uri[arch].append(f"SRC_URI[{component}-snapshot-{arch}.sha256sum] = \"{v}\"")
-    # Create the snapshot string with the extracted values
-    snapshot = """\
-## This is information on the rust-snapshot (binary) used to build our current release.
-## snapshot info is taken from rust/src/stage0
-## Rust is self-hosting and bootstraps itself with a pre-built previous version of itself.
-## The exact (previous) version that has been used is specified in the source tarball.
-## The version is replicated here.
-
-SNAPSHOT_VERSION = "%s"
-
-""" % compiler_version
-    # Add the checksum components to the snapshot
-    for arch, components in src_uri.items():
-        snapshot += "\n".join(components) + "\n\n"
-    # Add the additional snapshot URIs
-    snapshot += """\
-SRC_URI += " \\
-    ${RUST_DIST_SERVER}/dist/${RUST_STD_SNAPSHOT}.tar.xz;name=rust-std-snapshot-${RUST_BUILD_ARCH};subdir=rust-snapshot-components \\
-    ${RUST_DIST_SERVER}/dist/${RUSTC_SNAPSHOT}.tar.xz;name=rustc-snapshot-${RUST_BUILD_ARCH};subdir=rust-snapshot-components \\
-    ${RUST_DIST_SERVER}/dist/${CARGO_SNAPSHOT}.tar.xz;name=cargo-snapshot-${RUST_BUILD_ARCH};subdir=rust-snapshot-components \\
-"
-
-RUST_DIST_SERVER = "%s"
-
-RUST_STD_SNAPSHOT = "rust-std-${SNAPSHOT_VERSION}-${RUST_BUILD_ARCH}-unknown-linux-gnu"
-RUSTC_SNAPSHOT = "rustc-${SNAPSHOT_VERSION}-${RUST_BUILD_ARCH}-unknown-linux-gnu"
-CARGO_SNAPSHOT = "cargo-${SNAPSHOT_VERSION}-${RUST_BUILD_ARCH}-unknown-linux-gnu"
-""" % config_dist_server
-    # Write the updated snapshot information to the rust-snapshot.inc file
-    with open(os.path.join(d.getVar("THISDIR"), "rust-snapshot.inc"), "w") as f:
-        f.write(snapshot)
-}
-- 
2.47.1


--===============5655797196392936670==
Content-Type: application/octet-stream
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
 filename="0001-rust-source-1.100.0-upgrade-1.100.0-1.100.1.patch"

RnJvbSBkYjEwYzJmZGU0YzljNjk4ZGI1YmUwZjIxNDEzYzg3YThiNzgzZmMzIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBVcGdyYWRlIEhlbHBlciA8YXVoQHlvY3RvcHJvamVjdC5vcmc+
CkRhdGU6IEZyaSwgNCBEZWMgMjAyNiAxMDo1OTozOCArMDAwMApTdWJqZWN0OiBbUEFUQ0hdIHJ1
c3Qtc291cmNlLTEuMTAwLjA6IHVwZ3JhZGUgMS4xMDAuMCAtPiAxLjEwMC4xCgpWZXJzaW9uIDEu
MTAwLjEgKDIwMjYtMTEtMjcpCj09PT09PT09PT09PT09PT09PT09PT09PT09Cgo8YSBpZD0iMS4x
MDAuMSI+PC9hPgoKLSBbbGlicmFyeTogZml4IHJlZ3Jlc3Npb24gd2hlcmUgc29tZSB0eXBlcyB3
ZXJlIG5vdCBpbmZlcnJlZCBhcyBoYXZpbmcKICBgSXRlcmF0b3JgIGltcGxzXSggKQogIC0gVGhp
cyBiYWNrcG9ydHMgYSBjaGFuZ2UgdG8gdGhlIHVuc3RhYmxlIGBjb25zdGAgdmVyc2lvbiBvZiBg
SXRlcmF0b3JgLCB3aGljaAogICAgdW5pbnRlbnRpb25hbGx5IGNhdXNlZCBleGlzdGluZyBjb2Rl
IHRvIG5vdCBiZSBzZWVuIGFzIGltcGxlbWVudGluZwogICAgYEl0ZXJhdG9yYAogICAgd2hlbiBh
IHZhbGlkIGltcGxlbWVudGF0aW9uIHdhcyBwcmVzZW50LgoKLSBbYEJveDo6aW50b19yYXdfd2l0
aF9hbGxvY2F0b3JgXShodHRwczovL2RvYy5ydXN0LQogIGxhbmcub3JnL3N0YWJsZS9zdGQvYm94
ZWQvc3RydWN0LkJveC5odG1sI21ldGhvZC5pbnRvX3Jhd193aXRoX2FsbG9jYXRvcikKLSBbYFZl
Yzo6ZnJvbV9wYXJ0c19pbmBdKGh0dHBzOi8vZG9jLnJ1c3QtCiAgbGFuZy5vcmcvc3RhYmxlL3N0
ZC92ZWMvc3RydWN0LlZlYy5odG1sI21ldGhvZC5mcm9tX3BhcnRzX2luKQotLS0KIC4uLnRlcHMt
dG9vbC5ycy1zd2l0Y2gtb2ZmLWx0by1mb3ItcnVzdC5wYXRjaCB8ICAgNiArLQogLi4uLWJ1aWxk
LWZhaWx1cmUtd2l0aC11bnN0YWJsZS1vcHRpb25zLnBhdGNoIHwgIDI1ICstCiAuLi4taG9zdC10
cmlwbGUtZnJvbS11bml0LW1ldGFkYXRhLWhhc2gucGF0Y2ggfCAgMTQgKy0KIC4uLmVzcy10ZXN0
cy1hZGp1c3QtZm9yLW5ldy1DYXJnby1saW50cy5wYXRjaCB8ICAzNyArLQogLi4ubmF0aXZlLXN5
c3Jvb3QtTC13aGVuLWNyb3NzLWJ1aWxkaW5nLnBhdGNoIHwgICA0ICstCiAuLi5zZS10aHJlYWQt
bG9jYWwtaW4tY19zdHJfYWxsb2NfZXJyb3IucGF0Y2ggfCAgMTQgKy0KIC4uLmJqZWN0LW5hbWVz
LXJlbGF0aXZlLXRvLXNvdXJjZS1yb290cy5wYXRjaCB8ICAgOCArLQogLi4uL3J1c3Qtb2Utc2Vs
ZnRlc3QucGF0Y2ggICAgICAgICAgICAgICAgICAgIHwgMzY2ICsrKysrKysrKystLS0tLS0tLQog
Li4uL3J1c3QvcnVzdC1zb3VyY2VfJS5iYmFwcGVuZCAgICAgICAgICAgICAgIHwgICAyICsKIG1l
dGEvcmVjaXBlcy1kZXZ0b29scy9ydXN0L3J1c3Qtc25hcHNob3QuaW5jICB8ICA3MCAtLS0tCiBt
ZXRhL3JlY2lwZXMtZGV2dG9vbHMvcnVzdC9ydXN0LXNvdXJjZS5pbmMgICAgfCAgMjIgLS0KIC4u
Li9ydXN0L3J1c3Qtc291cmNlXzEuMTAwLjAuYmIgICAgICAgICAgICAgICB8IDEyOCAtLS0tLS0K
IDEyIGZpbGVzIGNoYW5nZWQsIDI1MiBpbnNlcnRpb25zKCspLCA0NDQgZGVsZXRpb25zKC0pCiBy
ZW5hbWUgbWV0YS9yZWNpcGVzLWRldnRvb2xzL3J1c3Qve2ZpbGVzID0+IHJlY2lwZXMtZGV2dG9v
bHMvcnVzdC9ydXN0LXNvdXJjZS0xLjEwMC4wfS8wMDAxLXNyYy1jb3JlLWJ1aWxkX3N0ZXBzLXRv
b2wucnMtc3dpdGNoLW9mZi1sdG8tZm9yLXJ1c3QucGF0Y2ggKDk2JSkKIHJlbmFtZSBtZXRhL3Jl
Y2lwZXMtZGV2dG9vbHMvcnVzdC97ZmlsZXMgPT4gcmVjaXBlcy1kZXZ0b29scy9ydXN0L3J1c3Qt
c291cmNlLTEuMTAwLjB9LzAwMDItRml4LXJ1c3QtYnVpbGQtZmFpbHVyZS13aXRoLXVuc3RhYmxl
LW9wdGlvbnMucGF0Y2ggKDgyJSkKIHJlbmFtZSBtZXRhL3JlY2lwZXMtZGV2dG9vbHMvcnVzdC97
ZmlsZXMgPT4gcmVjaXBlcy1kZXZ0b29scy9ydXN0L3J1c3Qtc291cmNlLTEuMTAwLjB9LzAwMDMt
Y2FyZ28tb21pdC1ob3N0LXRyaXBsZS1mcm9tLXVuaXQtbWV0YWRhdGEtaGFzaC5wYXRjaCAoODgl
KQogcmVuYW1lIG1ldGEvcmVjaXBlcy1kZXZ0b29scy9ydXN0L3tmaWxlcyA9PiByZWNpcGVzLWRl
dnRvb2xzL3J1c3QvcnVzdC1zb3VyY2UtMS4xMDAuMH0vMDAwNC1SZS1ibGVzcy10ZXN0cy1hZGp1
c3QtZm9yLW5ldy1DYXJnby1saW50cy5wYXRjaCAoOTMlKQogcmVuYW1lIG1ldGEvcmVjaXBlcy1k
ZXZ0b29scy9ydXN0L3tmaWxlcyA9PiByZWNpcGVzLWRldnRvb2xzL3J1c3QvcnVzdC1zb3VyY2Ut
MS4xMDAuMH0vMDAwNS1ydXN0Y19sbHZtLWRyb3AtbmF0aXZlLXN5c3Jvb3QtTC13aGVuLWNyb3Nz
LWJ1aWxkaW5nLnBhdGNoICg5NSUpCiByZW5hbWUgbWV0YS9yZWNpcGVzLWRldnRvb2xzL3J1c3Qv
e2ZpbGVzID0+IHJlY2lwZXMtZGV2dG9vbHMvcnVzdC9ydXN0LXNvdXJjZS0xLjEwMC4wfS8wMDA2
LWFsbG9jdGVzdHMtdXNlLXRocmVhZC1sb2NhbC1pbi1jX3N0cl9hbGxvY19lcnJvci5wYXRjaCAo
ODclKQogcmVuYW1lIG1ldGEvcmVjaXBlcy1kZXZ0b29scy9ydXN0L3tmaWxlcyA9PiByZWNpcGVz
LWRldnRvb2xzL3J1c3QvcnVzdC1zb3VyY2UtMS4xMDAuMH0vY2MtaGFzaC1vYmplY3QtbmFtZXMt
cmVsYXRpdmUtdG8tc291cmNlLXJvb3RzLnBhdGNoICg5OCUpCiByZW5hbWUgbWV0YS9yZWNpcGVz
LWRldnRvb2xzL3J1c3Qve2ZpbGVzID0+IHJlY2lwZXMtZGV2dG9vbHMvcnVzdC9ydXN0LXNvdXJj
ZS0xLjEwMC4wfS9ydXN0LW9lLXNlbGZ0ZXN0LnBhdGNoICg4MCUpCiBjcmVhdGUgbW9kZSAxMDA2
NDQgbWV0YS9yZWNpcGVzLWRldnRvb2xzL3J1c3QvcmVjaXBlcy1kZXZ0b29scy9ydXN0L3J1c3Qt
c291cmNlXyUuYmJhcHBlbmQKIGRlbGV0ZSBtb2RlIDEwMDY0NCBtZXRhL3JlY2lwZXMtZGV2dG9v
bHMvcnVzdC9ydXN0LXNuYXBzaG90LmluYwogZGVsZXRlIG1vZGUgMTAwNjQ0IG1ldGEvcmVjaXBl
cy1kZXZ0b29scy9ydXN0L3J1c3Qtc291cmNlLmluYwogZGVsZXRlIG1vZGUgMTAwNjQ0IG1ldGEv
cmVjaXBlcy1kZXZ0b29scy9ydXN0L3J1c3Qtc291cmNlXzEuMTAwLjAuYmIKCmRpZmYgLS1naXQg
YS9tZXRhL3JlY2lwZXMtZGV2dG9vbHMvcnVzdC9maWxlcy8wMDAxLXNyYy1jb3JlLWJ1aWxkX3N0
ZXBzLXRvb2wucnMtc3dpdGNoLW9mZi1sdG8tZm9yLXJ1c3QucGF0Y2ggYi9tZXRhL3JlY2lwZXMt
ZGV2dG9vbHMvcnVzdC9yZWNpcGVzLWRldnRvb2xzL3J1c3QvcnVzdC1zb3VyY2UtMS4xMDAuMC8w
MDAxLXNyYy1jb3JlLWJ1aWxkX3N0ZXBzLXRvb2wucnMtc3dpdGNoLW9mZi1sdG8tZm9yLXJ1c3Qu
cGF0Y2gKc2ltaWxhcml0eSBpbmRleCA5NiUKcmVuYW1lIGZyb20gbWV0YS9yZWNpcGVzLWRldnRv
b2xzL3J1c3QvZmlsZXMvMDAwMS1zcmMtY29yZS1idWlsZF9zdGVwcy10b29sLnJzLXN3aXRjaC1v
ZmYtbHRvLWZvci1ydXN0LnBhdGNoCnJlbmFtZSB0byBtZXRhL3JlY2lwZXMtZGV2dG9vbHMvcnVz
dC9yZWNpcGVzLWRldnRvb2xzL3J1c3QvcnVzdC1zb3VyY2UtMS4xMDAuMC8wMDAxLXNyYy1jb3Jl
LWJ1aWxkX3N0ZXBzLXRvb2wucnMtc3dpdGNoLW9mZi1sdG8tZm9yLXJ1c3QucGF0Y2gKaW5kZXgg
NzQ4MmMyYTI5NS4uMGE1NjY0NWM5ZSAxMDA2NDQKLS0tIGEvbWV0YS9yZWNpcGVzLWRldnRvb2xz
L3J1c3QvZmlsZXMvMDAwMS1zcmMtY29yZS1idWlsZF9zdGVwcy10b29sLnJzLXN3aXRjaC1vZmYt
bHRvLWZvci1ydXN0LnBhdGNoCisrKyBiL21ldGEvcmVjaXBlcy1kZXZ0b29scy9ydXN0L3JlY2lw
ZXMtZGV2dG9vbHMvcnVzdC9ydXN0LXNvdXJjZS0xLjEwMC4wLzAwMDEtc3JjLWNvcmUtYnVpbGRf
c3RlcHMtdG9vbC5ycy1zd2l0Y2gtb2ZmLWx0by1mb3ItcnVzdC5wYXRjaApAQCAtMSw0ICsxLDQg
QEAKLUZyb20gY2U2ODgwOWQ0MTI5MWY2NzFiNDQwYWJjZTQxZjhmNzFjOTU0MjhhYSBNb24gU2Vw
IDE3IDAwOjAwOjAwIDIwMDEKK0Zyb20gYTAzZGIyZmM1MGNhMTU1Mjk0ZTdmYzczNDkyMDE0Nzhl
NzVhYTYyYSBNb24gU2VwIDE3IDAwOjAwOjAwIDIwMDEKIEZyb206IEFsZXhhbmRlciBLYW5hdmlu
IDxhbGV4QGxpbnV0cm9uaXguZGU+CiBEYXRlOiBNb24sIDMgRmViIDIwMjUgMjA6MDY6NDYgKzAx
MDAKIFN1YmplY3Q6IFtQQVRDSF0gc3JjL2NvcmUvYnVpbGRfc3RlcHMvdG9vbC5yczogc3dpdGNo
IG9mZiBsdG8gZm9yIHJ1c3Rkb2MKQEAgLTIzLDcgKzIzLDcgQEAgU2lnbmVkLW9mZi1ieTogRGVl
cGVzaCBWYXJhdGhhcmFqYW4gPERlZXBlc2guVmFyYXRoYXJhamFuQHdpbmRyaXZlci5jb20+CiAg
MiBmaWxlcyBjaGFuZ2VkLCA1IGluc2VydGlvbnMoKyksIDE5IGRlbGV0aW9ucygtKQogCiBkaWZm
IC0tZ2l0IGEvc3JjL2Jvb3RzdHJhcC9zcmMvY29yZS9idWlsZF9zdGVwcy90b29sLnJzIGIvc3Jj
L2Jvb3RzdHJhcC9zcmMvY29yZS9idWlsZF9zdGVwcy90b29sLnJzCi1pbmRleCBjNGZhZTY5Li43
YzRlMjMwIDEwMDY0NAoraW5kZXggYzRmYWU2OTY0NS4uN2M0ZTIzMDhiYiAxMDA2NDQKIC0tLSBh
L3NyYy9ib290c3RyYXAvc3JjL2NvcmUvYnVpbGRfc3RlcHMvdG9vbC5ycwogKysrIGIvc3JjL2Jv
b3RzdHJhcC9zcmMvY29yZS9idWlsZF9zdGVwcy90b29sLnJzCiBAQCAtMTMsMTYgKzEzLDE2IEBA
IHVzZSBzdGQ6OmZmaTo6T3NTdHI7CkBAIC03MCw3ICs3MCw3IEBAIGluZGV4IGM0ZmFlNjkuLjdj
NGUyMzAgMTAwNjQ0CiAgICAgICAgICBsZXQgcGdvX2NvbmZpZyA9IG1hdGNoIHNlbGYucGF0aCB7
CiAgICAgICAgICAgICAgInNyYy90b29scy9ydXN0ZG9jIiA9PiBTb21lKCZidWlsZGVyLmNvbmZp
Zy5ydXN0ZG9jX3BnbyksCiBkaWZmIC0tZ2l0IGEvc3JjL2Jvb3RzdHJhcC9zcmMvY29yZS9idWls
ZGVyL21vZC5ycyBiL3NyYy9ib290c3RyYXAvc3JjL2NvcmUvYnVpbGRlci9tb2QucnMKLWluZGV4
IGMyMjFhOTcuLjRhZjBmZGEgMTAwNjQ0CitpbmRleCBjMjIxYTk3NmIyLi40YWYwZmRhNGY5IDEw
MDY0NAogLS0tIGEvc3JjL2Jvb3RzdHJhcC9zcmMvY29yZS9idWlsZGVyL21vZC5ycwogKysrIGIv
c3JjL2Jvb3RzdHJhcC9zcmMvY29yZS9idWlsZGVyL21vZC5ycwogQEAgLTEzLDcgKzEzLDcgQEAg
dXNlIGNsYXA6OlZhbHVlRW51bTsKZGlmZiAtLWdpdCBhL21ldGEvcmVjaXBlcy1kZXZ0b29scy9y
dXN0L2ZpbGVzLzAwMDItRml4LXJ1c3QtYnVpbGQtZmFpbHVyZS13aXRoLXVuc3RhYmxlLW9wdGlv
bnMucGF0Y2ggYi9tZXRhL3JlY2lwZXMtZGV2dG9vbHMvcnVzdC9yZWNpcGVzLWRldnRvb2xzL3J1
c3QvcnVzdC1zb3VyY2UtMS4xMDAuMC8wMDAyLUZpeC1ydXN0LWJ1aWxkLWZhaWx1cmUtd2l0aC11
bnN0YWJsZS1vcHRpb25zLnBhdGNoCnNpbWlsYXJpdHkgaW5kZXggODIlCnJlbmFtZSBmcm9tIG1l
dGEvcmVjaXBlcy1kZXZ0b29scy9ydXN0L2ZpbGVzLzAwMDItRml4LXJ1c3QtYnVpbGQtZmFpbHVy
ZS13aXRoLXVuc3RhYmxlLW9wdGlvbnMucGF0Y2gKcmVuYW1lIHRvIG1ldGEvcmVjaXBlcy1kZXZ0
b29scy9ydXN0L3JlY2lwZXMtZGV2dG9vbHMvcnVzdC9ydXN0LXNvdXJjZS0xLjEwMC4wLzAwMDIt
Rml4LXJ1c3QtYnVpbGQtZmFpbHVyZS13aXRoLXVuc3RhYmxlLW9wdGlvbnMucGF0Y2gKaW5kZXgg
MjRhMjJmNjVlZS4uMThiMGYyMjQwNiAxMDA2NDQKLS0tIGEvbWV0YS9yZWNpcGVzLWRldnRvb2xz
L3J1c3QvZmlsZXMvMDAwMi1GaXgtcnVzdC1idWlsZC1mYWlsdXJlLXdpdGgtdW5zdGFibGUtb3B0
aW9ucy5wYXRjaAorKysgYi9tZXRhL3JlY2lwZXMtZGV2dG9vbHMvcnVzdC9yZWNpcGVzLWRldnRv
b2xzL3J1c3QvcnVzdC1zb3VyY2UtMS4xMDAuMC8wMDAyLUZpeC1ydXN0LWJ1aWxkLWZhaWx1cmUt
d2l0aC11bnN0YWJsZS1vcHRpb25zLnBhdGNoCkBAIC0xLDQgKzEsNyBAQAotRml4IGJ1aWxkIGlz
c3VlcyBzZWVuIHdpdGggUnVzdC0xLjk1LjAKK0Zyb20gMjI2MjI0MmMxMTE3NjdkNmNmY2FkYmYx
MTU5ZWQ4Yjk1YmQ4MjIyYSBNb24gU2VwIDE3IDAwOjAwOjAwIDIwMDEKK0Zyb206IERlZXBlc2gg
VmFyYXRoYXJhamFuIDxEZWVwZXNoLlZhcmF0aGFyYWphbkB3aW5kcml2ZXIuY29tPgorRGF0ZTog
VGh1LCAxNCBNYXkgMjAyNiAyMzoxNjo0MCAtMDcwMAorU3ViamVjdDogW1BBVENIXSBGaXggYnVp
bGQgaXNzdWVzIHNlZW4gd2l0aCBSdXN0LTEuOTUuMAogCiBSZW1vdmUgdGhlIGNoZWNrIHRoYXQg
ZXJyb3JzIG91dCB3aGVuIC1adW5zdGFibGUtb3B0aW9ucyBpcyBub3QgcHJvdmlkZWQgZm9yIGN1
c3RvbSB0YXJnZXRzLgogCkBAIC0xMCwxMSArMTMsMTQgQEAgdGhpcyBwYXRjaCBvbmx5IHRhcmdl
dHMgdGhlIHNwZWNpZmljIGVuZm9yY2VtZW50IGxvZ2ljIHdpdGhvdXQgYWZmZWN0aW5nIHRoZSBy
ZXMKIFVwc3RyZWFtLVN0YXR1czogSW5hcHByb3ByaWF0ZSBbUmVwb3J0ZWQgYXQgaHR0cHM6Ly9n
aXRodWIuY29tL3J1c3QtbGFuZy9ydXN0L2lzc3Vlcy8xNTU5NjNdCiBTaWduZWQtb2ZmLWJ5OiBE
ZWVwZXNoIFZhcmF0aGFyYWphbiA8RGVlcGVzaC5WYXJhdGhhcmFqYW5Ad2luZHJpdmVyLmNvbT4K
IC0tLQorIGNvbXBpbGVyL3J1c3RjX3RhcmdldC9zcmMvc3BlYy9tb2QucnMgfCAxNSArKystLS0t
LS0tLS0tLS0KKyAxIGZpbGUgY2hhbmdlZCwgMyBpbnNlcnRpb25zKCspLCAxMiBkZWxldGlvbnMo
LSkKKwogZGlmZiAtLWdpdCBhL2NvbXBpbGVyL3J1c3RjX3RhcmdldC9zcmMvc3BlYy9tb2QucnMg
Yi9jb21waWxlci9ydXN0Y190YXJnZXQvc3JjL3NwZWMvbW9kLnJzCi1pbmRleCBiMWE5YzRiM2Nk
ZS4uMjVhMjZhOWZiMTIgMTAwNjQ0CitpbmRleCAyZDdjZDA0OWViLi43MWE2N2E2ZjUzIDEwMDY0
NAogLS0tIGEvY29tcGlsZXIvcnVzdGNfdGFyZ2V0L3NyYy9zcGVjL21vZC5ycwogKysrIGIvY29t
cGlsZXIvcnVzdGNfdGFyZ2V0L3NyYy9zcGVjL21vZC5ycwotQEAgLTM3MDcsNyArMzcwNyw3IEBA
IGltcGwgVGFyZ2V0IHsKK0BAIC0yOTMzLDE5ICsyOTMzLDEzIEBAIGltcGwgVGFyZ2V0IHsKICAg
ICAgcHViIGZuIHNlYXJjaCgKICAgICAgICAgIHRhcmdldF90dXBsZTogJlRhcmdldFR1cGxlLAog
ICAgICAgICAgc3lzcm9vdDogJlBhdGgsCkBAIC0yMiw4ICsyOCw4IEBAIGluZGV4IGIxYTljNGIz
Y2RlLi4yNWEyNmE5ZmIxMiAxMDA2NDQKICsgICAgICAgIF91bnN0YWJsZV9vcHRpb25zOiBib29s
LAogICAgICApIC0+IFJlc3VsdDwoVGFyZ2V0LCBUYXJnZXRXYXJuaW5ncyksIFN0cmluZz4gewog
ICAgICAgICAgdXNlIHN0ZDo6e2VudiwgZnN9OwotCi1AQCAtMzcxNSwxMiArMzcxNSw2IEBAIGZu
IGxvYWRfZmlsZSgKKyAKKyAgICAgICAgIGZuIGxvYWRfZmlsZSgKICAgICAgICAgICAgICBwYXRo
OiAmUGF0aCwKIC0gICAgICAgICAgICB1bnN0YWJsZV9vcHRpb25zOiBib29sLAogICAgICAgICAg
KSAtPiBSZXN1bHQ8KFRhcmdldCwgVGFyZ2V0V2FybmluZ3MpLCBTdHJpbmc+IHsKQEAgLTM1LDgg
KzQxLDcgQEAgaW5kZXggYjFhOWM0YjNjZGUuLjI1YTI2YTlmYjEyIDEwMDY0NAogICAgICAgICAg
ICAgIGxldCBjb250ZW50cyA9IGZzOjpyZWFkX3RvX3N0cmluZyhwYXRoKS5tYXBfZXJyKHxlfCBl
LnRvX3N0cmluZygpKT87CiAgICAgICAgICAgICAgVGFyZ2V0Ojpmcm9tX2pzb24oJmNvbnRlbnRz
KQogICAgICAgICAgfQotCi1AQCAtMzczNyw3ICszNzM3LDcgQEAgaW1wbCBUYXJnZXQgeworQEAg
LTI5NjksNyArMjk2Myw3IEBAIGltcGwgVGFyZ2V0IHsKICAgICAgICAgICAgICAgICAgZm9yIGRp
ciBpbiBlbnY6OnNwbGl0X3BhdGhzKCZ0YXJnZXRfcGF0aCkgewogICAgICAgICAgICAgICAgICAg
ICAgbGV0IHAgPSBkaXIuam9pbigmcGF0aCk7CiAgICAgICAgICAgICAgICAgICAgICBpZiBwLmlz
X2ZpbGUoKSB7CkBAIC00NCwxNSArNDksMTUgQEAgaW5kZXggYjFhOWM0YjNjZGUuLjI1YTI2YTlm
YjEyIDEwMDY0NAogKyAgICAgICAgICAgICAgICAgICAgICAgIHJldHVybiBsb2FkX2ZpbGUoJnAp
OwogICAgICAgICAgICAgICAgICAgICAgfQogICAgICAgICAgICAgICAgICB9Ci0KLUBAIC0zNzUw
LDE0ICszNzUwLDExIEBAIGltcGwgVGFyZ2V0IHsKKyAKK0BAIC0yOTgyLDE0ICsyOTc2LDExIEBA
IGltcGwgVGFyZ2V0IHsKICAgICAgICAgICAgICAgICAgICAgIFBhdGg6Om5ldygidGFyZ2V0Lmpz
b24iKSwKICAgICAgICAgICAgICAgICAgXSk7CiAgICAgICAgICAgICAgICAgIGlmIHAuaXNfZmls
ZSgpIHsKIC0gICAgICAgICAgICAgICAgICAgIHJldHVybiBsb2FkX2ZpbGUoJnAsIHVuc3RhYmxl
X29wdGlvbnMpOwogKyAgICAgICAgICAgICAgICAgICAgcmV0dXJuIGxvYWRfZmlsZSgmcCk7CiAg
ICAgICAgICAgICAgICAgIH0KLQorIAogICAgICAgICAgICAgICAgICBFcnIoZm9ybWF0ISgiY291
bGQgbm90IGZpbmQgc3BlY2lmaWNhdGlvbiBmb3IgdGFyZ2V0IHt0YXJnZXRfdHVwbGU6P30iKSkK
ICAgICAgICAgICAgICB9CiAtICAgICAgICAgICAgVGFyZ2V0VHVwbGU6OlRhcmdldEpzb24geyBy
ZWYgY29udGVudHMsIC4uIH0gaWYgIXVuc3RhYmxlX29wdGlvbnMgPT4gewpkaWZmIC0tZ2l0IGEv
bWV0YS9yZWNpcGVzLWRldnRvb2xzL3J1c3QvZmlsZXMvMDAwMy1jYXJnby1vbWl0LWhvc3QtdHJp
cGxlLWZyb20tdW5pdC1tZXRhZGF0YS1oYXNoLnBhdGNoIGIvbWV0YS9yZWNpcGVzLWRldnRvb2xz
L3J1c3QvcmVjaXBlcy1kZXZ0b29scy9ydXN0L3J1c3Qtc291cmNlLTEuMTAwLjAvMDAwMy1jYXJn
by1vbWl0LWhvc3QtdHJpcGxlLWZyb20tdW5pdC1tZXRhZGF0YS1oYXNoLnBhdGNoCnNpbWlsYXJp
dHkgaW5kZXggODglCnJlbmFtZSBmcm9tIG1ldGEvcmVjaXBlcy1kZXZ0b29scy9ydXN0L2ZpbGVz
LzAwMDMtY2FyZ28tb21pdC1ob3N0LXRyaXBsZS1mcm9tLXVuaXQtbWV0YWRhdGEtaGFzaC5wYXRj
aApyZW5hbWUgdG8gbWV0YS9yZWNpcGVzLWRldnRvb2xzL3J1c3QvcmVjaXBlcy1kZXZ0b29scy9y
dXN0L3J1c3Qtc291cmNlLTEuMTAwLjAvMDAwMy1jYXJnby1vbWl0LWhvc3QtdHJpcGxlLWZyb20t
dW5pdC1tZXRhZGF0YS1oYXNoLnBhdGNoCmluZGV4IGViZDI3NTdlNmYuLmZhYjVkOGY2ZjQgMTAw
NjQ0Ci0tLSBhL21ldGEvcmVjaXBlcy1kZXZ0b29scy9ydXN0L2ZpbGVzLzAwMDMtY2FyZ28tb21p
dC1ob3N0LXRyaXBsZS1mcm9tLXVuaXQtbWV0YWRhdGEtaGFzaC5wYXRjaAorKysgYi9tZXRhL3Jl
Y2lwZXMtZGV2dG9vbHMvcnVzdC9yZWNpcGVzLWRldnRvb2xzL3J1c3QvcnVzdC1zb3VyY2UtMS4x
MDAuMC8wMDAzLWNhcmdvLW9taXQtaG9zdC10cmlwbGUtZnJvbS11bml0LW1ldGFkYXRhLWhhc2gu
cGF0Y2gKQEAgLTEsNCArMSw0IEBACi1Gcm9tIDVjNGZkN2Q4Yjg1ZjRkZTViZTM4Nzc3N2E3ODJm
YzNkZGQxMjI3ZDggTW9uIFNlcCAxNyAwMDowMDowMCAyMDAxCitGcm9tIDllMTVmNGZlY2NlZjJm
ZDcxOWU1OGE3OTc1ODRiN2Y5ZDE0ZTMzYzUgTW9uIFNlcCAxNyAwMDowMDowMCAyMDAxCiBGcm9t
OiBBbGVqYW5kcm8gRW5lZGlubyBIZXJuYW5kZXogU2FtYW5pZWdvIDxhbGVqYW5kcm9AZW5lZGlu
by5vcmc+CiBEYXRlOiBUdWUsIDE1IFNlcCAyMDI2IDE3OjA1OjM2ICswNTMwCiBTdWJqZWN0OiBb
UEFUQ0hdIHJ1c3Q6IGtlZXAgdGhlIGJ1aWxkIGhvc3QgdHJpcGxlIG91dCBvZiBjYXJnbyB1bml0
IG1ldGFkYXRhCkBAIC0yMCwxNCArMjAsMTQgQEAgVXBzdHJlYW0tU3RhdHVzOiBJbmFwcHJvcHJp
YXRlIFtPRS1zcGVjaWZpY10KIFNpZ25lZC1vZmYtYnk6IEFsZWphbmRybyBFbmVkaW5vIEhlcm5h
bmRleiBTYW1hbmllZ28gPGFsZWphbmRyb0BlbmVkaW5vLm9yZz4KIFNpZ25lZC1vZmYtYnk6IFN1
bmlsIERvcmEgPHN1bmlsa3VtYXIuZG9yYUB3aW5kcml2ZXIuY29tPgogLS0tCi0gLi4uL2NvcmUv
Y29tcGlsZXIvYnVpbGRfcnVubmVyL2NvbXBpbGF0aW9uX2ZpbGVzLnJzICAgIHwgMTAgKystLS0t
LS0tLQorIC4uLi9zcmMvY29tcGlsZXIvYnVpbGRfcnVubmVyL2NvbXBpbGF0aW9uX2ZpbGVzLnJz
ICAgICB8IDEwICsrLS0tLS0tLS0KICAxIGZpbGUgY2hhbmdlZCwgMiBpbnNlcnRpb25zKCspLCA4
IGRlbGV0aW9ucygtKQogCiBkaWZmIC0tZ2l0IGEvc3JjL3Rvb2xzL2NhcmdvL3NyYy9jb21waWxl
ci9idWlsZF9ydW5uZXIvY29tcGlsYXRpb25fZmlsZXMucnMgYi9zcmMvdG9vbHMvY2FyZ28vc3Jj
L2NvbXBpbGVyL2J1aWxkX3J1bm5lci9jb21waWxhdGlvbl9maWxlcy5ycwotaW5kZXggODhjYWI4
NS4uOWRiZDIwMyAxMDA2NDQKK2luZGV4IGVlMmI2NjAxZDMuLjIzZDk4MGY0MGEgMTAwNjQ0CiAt
LS0gYS9zcmMvdG9vbHMvY2FyZ28vc3JjL2NvbXBpbGVyL2J1aWxkX3J1bm5lci9jb21waWxhdGlv
bl9maWxlcy5ycwogKysrIGIvc3JjL3Rvb2xzL2NhcmdvL3NyYy9jb21waWxlci9idWlsZF9ydW5u
ZXIvY29tcGlsYXRpb25fZmlsZXMucnMKLUBAIC04NzcsNyArODc3LDcgQEAgZm4gaGFzX3JlbWFw
X3BhdGhfcHJlZml4KGFyZ3M6ICZbU3RyaW5nXSkgLT4gYm9vbCB7CitAQCAtOTA0LDcgKzkwNCw3
IEBAIGZuIGhhc19yZW1hcF9wYXRoX3ByZWZpeChhcmdzOiAmW1N0cmluZ10pIC0+IGJvb2wgewog
IH0KICAKICAvLy8gSGFzaCB0aGUgdmVyc2lvbiBvZiBydXN0YyBiZWluZyB1c2VkIGR1cmluZyB0
aGUgYnVpbGQgcHJvY2Vzcy4KQEAgLTM2LDcgKzM2LDcgQEAgaW5kZXggODhjYWI4NS4uOWRiZDIw
MyAxMDA2NDQKICAgICAgbGV0IHZlcnMgPSAmYmN4LnJ1c3RjKCkudmVyc2lvbjsKICAgICAgaWYg
dmVycy5wcmUuaXNfZW1wdHkoKSB8fCBiY3guZ2N0eC5jbGlfdW5zdGFibGUoKS5zZXBhcmF0ZV9u
aWdodGxpZXMgewogICAgICAgICAgLy8gRm9yIHN0YWJsZSwga2VlcCB0aGUgYXJ0aWZhY3RzIHNl
cGFyYXRlLiBUaGlzIGhlbHBzIGlmIHNvbWVvbmUgaXMKLUBAIC04ODYsNyArODg2LDcgQEAgZm4g
aGFzaF9ydXN0Y192ZXJzaW9uKGJjeDogJkJ1aWxkQ29udGV4dDwnXywgJ18+LCBoYXNoZXI6ICZt
dXQgU3RhYmxlSGFzaGVyLCB1bmkKK0BAIC05MTMsNyArOTEzLDcgQEAgZm4gaGFzaF9ydXN0Y192
ZXJzaW9uKGJjeDogJkJ1aWxkQ29udGV4dDwnXywgJ18+LCBoYXNoZXI6ICZtdXQgU3RhYmxlSGFz
aGVyLCB1bmkKICAgICAgICAgIC8vIG9taXR0ZWQgc2luY2UgcnVzdGMgc2hvdWxkIHByb2R1Y2Ug
dGhlIHNhbWUgb3V0cHV0IGZvciBlYWNoIHRhcmdldAogICAgICAgICAgLy8gcmVnYXJkbGVzcyBv
ZiB0aGUgaG9zdC4KICAgICAgICAgIGZvciBsaW5lIGluIGJjeC5ydXN0YygpLnZlcmJvc2VfdmVy
c2lvbi5saW5lcygpIHsKQEAgLTQ1LDcgKzQ1LDcgQEAgaW5kZXggODhjYWI4NS4uOWRiZDIwMyAx
MDA2NDQKICAgICAgICAgICAgICAgICAgbGluZS5oYXNoKGhhc2hlcik7CiAgICAgICAgICAgICAg
fQogICAgICAgICAgfQotQEAgLTg5OSwxMiArODk5LDYgQEAgZm4gaGFzaF9ydXN0Y192ZXJzaW9u
KGJjeDogJkJ1aWxkQ29udGV4dDwnXywgJ18+LCBoYXNoZXI6ICZtdXQgU3RhYmxlSGFzaGVyLCB1
bmkKK0BAIC05MjYsMTIgKzkyNiw2IEBAIGZuIGhhc2hfcnVzdGNfdmVyc2lvbihiY3g6ICZCdWls
ZENvbnRleHQ8J18sICdfPiwgaGFzaGVyOiAmbXV0IFN0YWJsZUhhc2hlciwgdW5pCiAgICAgIC8v
IFRoaXMgYXNzdW1lcyB0aGF0IHRoZSBmaXJzdCBzZWdtZW50IGlzIHRoZSBpbXBvcnRhbnQgYml0
ICgibmlnaHRseSIsCiAgICAgIC8vICJiZXRhIiwgImRldiIsIGV0Yy4pLiBTa2lwIG90aGVyIHBh
cnRzIGxpa2UgdGhlIGAuM2AgaW4gYC1iZXRhLjNgLgogICAgICB2ZXJzLnByZS5zcGxpdCgnLicp
Lm5leHQoKS5oYXNoKGhhc2hlcik7CkBAIC01OCw1ICs1OCwzIEBAIGluZGV4IDg4Y2FiODUuLjlk
YmQyMDMgMTAwNjQ0CiAgICAgIC8vIE5vbmUgb2YgdGhlIG90aGVyIGxpbmVzIGFyZSBpbXBvcnRh
bnQuIEN1cnJlbnRseSB0aGV5IGFyZToKICAgICAgLy8gYmluYXJ5OiBydXN0YyAgPC0tIG9yICJy
dXN0ZG9jIgogICAgICAvLyBjb21taXQtaGFzaDogMzgxMTRmZjE2ZTc4NTZmOThiMmI0YmU3YWI0
Y2QyOWIzOGJlZDU5YQotLS0gCi0yLjQzLjAKZGlmZiAtLWdpdCBhL21ldGEvcmVjaXBlcy1kZXZ0
b29scy9ydXN0L2ZpbGVzLzAwMDQtUmUtYmxlc3MtdGVzdHMtYWRqdXN0LWZvci1uZXctQ2FyZ28t
bGludHMucGF0Y2ggYi9tZXRhL3JlY2lwZXMtZGV2dG9vbHMvcnVzdC9yZWNpcGVzLWRldnRvb2xz
L3J1c3QvcnVzdC1zb3VyY2UtMS4xMDAuMC8wMDA0LVJlLWJsZXNzLXRlc3RzLWFkanVzdC1mb3It
bmV3LUNhcmdvLWxpbnRzLnBhdGNoCnNpbWlsYXJpdHkgaW5kZXggOTMlCnJlbmFtZSBmcm9tIG1l
dGEvcmVjaXBlcy1kZXZ0b29scy9ydXN0L2ZpbGVzLzAwMDQtUmUtYmxlc3MtdGVzdHMtYWRqdXN0
LWZvci1uZXctQ2FyZ28tbGludHMucGF0Y2gKcmVuYW1lIHRvIG1ldGEvcmVjaXBlcy1kZXZ0b29s
cy9ydXN0L3JlY2lwZXMtZGV2dG9vbHMvcnVzdC9ydXN0LXNvdXJjZS0xLjEwMC4wLzAwMDQtUmUt
Ymxlc3MtdGVzdHMtYWRqdXN0LWZvci1uZXctQ2FyZ28tbGludHMucGF0Y2gKaW5kZXggNjU4MGI1
M2FmMC4uNmMzZDUwMWQzZCAxMDA2NDQKLS0tIGEvbWV0YS9yZWNpcGVzLWRldnRvb2xzL3J1c3Qv
ZmlsZXMvMDAwNC1SZS1ibGVzcy10ZXN0cy1hZGp1c3QtZm9yLW5ldy1DYXJnby1saW50cy5wYXRj
aAorKysgYi9tZXRhL3JlY2lwZXMtZGV2dG9vbHMvcnVzdC9yZWNpcGVzLWRldnRvb2xzL3J1c3Qv
cnVzdC1zb3VyY2UtMS4xMDAuMC8wMDA0LVJlLWJsZXNzLXRlc3RzLWFkanVzdC1mb3ItbmV3LUNh
cmdvLWxpbnRzLnBhdGNoCkBAIC0xLDQgKzEsNCBAQAotRnJvbSBkYWEyNDMyNDkwNGZhNmFhNDYw
YTIyZGU3MzMwNjhjOGRjYjAzMjNkIE1vbiBTZXAgMTcgMDA6MDA6MDAgMjAwMQorRnJvbSA5N2Rk
MjgwZjA1ZWMwYzY1YjkzZGFiOGFkNzU4YjAzMTA3OWMxMDY1IE1vbiBTZXAgMTcgMDA6MDA6MDAg
MjAwMQogRnJvbTogTWFyayBSb3Vzc2tvdiA8bWFyay5zaW11bGFjcnVtQGdtYWlsLmNvbT4KIERh
dGU6IFR1ZSwgMjkgU2VwIDIwMjYgMDg6MTM6MjAgLTA0MDAKIFN1YmplY3Q6IFtQQVRDSF0gUmUt
Ymxlc3MgdGVzdHMgLyBhZGp1c3QgZm9yIG5ldyBDYXJnbyBsaW50cwpAQCAtMzYsNiArMzYsNyBA
QCBTaWduZWQtb2ZmLWJ5OiBIZW1hbnRoIEt1bWFyIE0gRCA8SGVtYW50aC5LdW1hck1EQHdpbmRy
aXZlci5jb20+CiAgMTggZmlsZXMgY2hhbmdlZCwgNDUgaW5zZXJ0aW9ucygrKSwgMTEgZGVsZXRp
b25zKC0pCiAKIGRpZmYgLS1naXQgYS9jb21waWxlci9ydXN0Yy9zcmMvbWFpbi5ycyBiL2NvbXBp
bGVyL3J1c3RjL3NyYy9tYWluLnJzCitpbmRleCBkZWY4YmY0NDk0Li5lMzM3MzBkNDczIDEwMDY0
NAogLS0tIGEvY29tcGlsZXIvcnVzdGMvc3JjL21haW4ucnMKICsrKyBiL2NvbXBpbGVyL3J1c3Rj
L3NyYy9tYWluLnJzCiBAQCAtMSw3ICsxLDcgQEAKQEAgLTQ4LDcgKzQ5LDcgQEAgZGlmZiAtLWdp
dCBhL2NvbXBpbGVyL3J1c3RjL3NyYy9tYWluLnJzIGIvY29tcGlsZXIvcnVzdGMvc3JjL21haW4u
cnMKICAjW2FsbG93KHVudXNlZF9pbXBvcnRzKV0KICB1c2Ugc3RkOjpwcm9jZXNzOjpFeGl0Q29k
ZTsKIGRpZmYgLS1naXQgYS9saWJyYXJ5L2FsbG9jL0NhcmdvLnRvbWwgYi9saWJyYXJ5L2FsbG9j
L0NhcmdvLnRvbWwKLWluZGV4IGIzMmU1ZTk5MWNjNzQuLmExMDcxZDJjZGU1ZjAgMTAwNjQ0Citp
bmRleCBiMzJlNWU5OTFjLi5hMTA3MWQyY2RlIDEwMDY0NAogLS0tIGEvbGlicmFyeS9hbGxvYy9D
YXJnby50b21sCiArKysgYi9saWJyYXJ5L2FsbG9jL0NhcmdvLnRvbWwKIEBAIC0zMSwzICszMSw3
IEBAIGNoZWNrLWNmZyA9IFsKQEAgLTYwLDcgKzYxLDcgQEAgaW5kZXggYjMyZTVlOTkxY2M3NC4u
YTEwNzFkMmNkZTVmMCAxMDA2NDQKICsjIGNvbXBpbGVyLWJ1aWx0aW5zIGlzIGNsYWltZWQgdW51
c2VkPwogK3VudXNlZF9kZXBlbmRlbmNpZXMgPSAiYWxsb3ciCiBkaWZmIC0tZ2l0IGEvbGlicmFy
eS9wYW5pY191bndpbmQvQ2FyZ28udG9tbCBiL2xpYnJhcnkvcGFuaWNfdW53aW5kL0NhcmdvLnRv
bWwKLWluZGV4IDcyYzEwNDFiNDY3OTUuLjNiNzgwNWEyMDU0OTIgMTAwNjQ0CitpbmRleCA3MmMx
MDQxYjQ2Li4zYjc4MDVhMjA1IDEwMDY0NAogLS0tIGEvbGlicmFyeS9wYW5pY191bndpbmQvQ2Fy
Z28udG9tbAogKysrIGIvbGlicmFyeS9wYW5pY191bndpbmQvQ2FyZ28udG9tbAogQEAgLTE4LDMg
KzE4LDYgQEAgdW53aW5kID0geyBwYXRoID0gIi4uL3Vud2luZCIgfQpAQCAtNzEsNyArNzIsNyBA
QCBpbmRleCA3MmMxMDQxYjQ2Nzk1Li4zYjc4MDVhMjA1NDkyIDEwMDY0NAogK1tsaW50cy5jYXJn
b10KICt1bnVzZWRfZGVwZW5kZW5jaWVzID0gImFsbG93IgogZGlmZiAtLWdpdCBhL2xpYnJhcnkv
c3RkL0NhcmdvLnRvbWwgYi9saWJyYXJ5L3N0ZC9DYXJnby50b21sCi1pbmRleCAxZDM1YjQyYTUz
OTQ3Li42N2VlYmQ4MjBjYTU5IDEwMDY0NAoraW5kZXggMWQzNWI0MmE1My4uNjdlZWJkODIwYyAx
MDA2NDQKIC0tLSBhL2xpYnJhcnkvc3RkL0NhcmdvLnRvbWwKICsrKyBiL2xpYnJhcnkvc3RkL0Nh
cmdvLnRvbWwKIEBAIC0xNjcsMyArMTY3LDcgQEAgY2hlY2stY2ZnID0gWwpAQCAtODMsNyArODQs
NyBAQCBpbmRleCAxZDM1YjQyYTUzOTQ3Li42N2VlYmQ4MjBjYTU5IDEwMDY0NAogKyMgcGFuaWNf
YWJvcnQgaXMgbm90IGRpcmVjdGx5IHVzZWQgYnV0IG11c3QgYmUgbGlua2VkIGluCiArdW51c2Vk
X2RlcGVuZGVuY2llcyA9ICJhbGxvdyIKIGRpZmYgLS1naXQgYS9saWJyYXJ5L3N0ZF9kZXRlY3Qv
Q2FyZ28udG9tbCBiL2xpYnJhcnkvc3RkX2RldGVjdC9DYXJnby50b21sCi1pbmRleCBhNjc4NWJi
MjA1NTVkLi5jMDNmZmY4MjdkNWNkIDEwMDY0NAoraW5kZXggYTY3ODViYjIwNS4uYzAzZmZmODI3
ZCAxMDA2NDQKIC0tLSBhL2xpYnJhcnkvc3RkX2RldGVjdC9DYXJnby50b21sCiArKysgYi9saWJy
YXJ5L3N0ZF9kZXRlY3QvQ2FyZ28udG9tbAogQEAgLTI0LDMgKzI0LDcgQEAgbGliYyA9IHsgdmVy
c2lvbiA9ICIwLjIuMCIsIGRlZmF1bHQtZmVhdHVyZXMgPSBmYWxzZSB9CkBAIC05NSw3ICs5Niw3
IEBAIGluZGV4IGE2Nzg1YmIyMDU1NWQuLmMwM2ZmZjgyN2Q1Y2QgMTAwNjQ0CiArIyBsaWJjIGlz
IGRlZmluaXRlbHkgdXNlZCBpbiBjb2RlIGJ1dCB0aGUgbGludCBkb2Vzbid0IHJlYWxpemUgdGhh
dCAodW5jbGVhciB3aHkpCiArdW51c2VkX2RlcGVuZGVuY2llcyA9ICJhbGxvdyIKIGRpZmYgLS1n
aXQgYS9saWJyYXJ5L3N5c3Jvb3QvQ2FyZ28udG9tbCBiL2xpYnJhcnkvc3lzcm9vdC9DYXJnby50
b21sCi1pbmRleCAxMDU2MjM4OWQ2MmQzLi5jZWY1NTMyODU3YjVlIDEwMDY0NAoraW5kZXggMTA1
NjIzODlkNi4uY2VmNTUzMjg1NyAxMDA2NDQKIC0tLSBhL2xpYnJhcnkvc3lzcm9vdC9DYXJnby50
b21sCiArKysgYi9saWJyYXJ5L3N5c3Jvb3QvQ2FyZ28udG9tbAogQEAgLTMyLDMgKzMyLDggQEAg
b3B0aW1pemVfZm9yX3NpemUgPSBbInN0ZC9vcHRpbWl6ZV9mb3Jfc2l6ZSJdCkBAIC0xMDgsNyAr
MTA5LDcgQEAgaW5kZXggMTA1NjIzODlkNjJkMy4uY2VmNTUzMjg1N2I1ZSAxMDA2NDQKICsjIGp1
c3QgYW4gYWdncmVnYXRvciBjcmF0ZS4KICt1bnVzZWRfZGVwZW5kZW5jaWVzID0gImFsbG93Igog
ZGlmZiAtLWdpdCBhL3NyYy90b29scy9jbGlwcHkvY2xpcHB5X3Rlc3RfZGVwcy9DYXJnby50b21s
IGIvc3JjL3Rvb2xzL2NsaXBweS9jbGlwcHlfdGVzdF9kZXBzL0NhcmdvLnRvbWwKLWluZGV4IDg4
MGRmNjU5OWMxZTQuLmMzZDIzNmExN2UxYmIgMTAwNjQ0CitpbmRleCA4ODBkZjY1OTljLi5jM2Qy
MzZhMTdlIDEwMDY0NAogLS0tIGEvc3JjL3Rvb2xzL2NsaXBweS9jbGlwcHlfdGVzdF9kZXBzL0Nh
cmdvLnRvbWwKICsrKyBiL3NyYy90b29scy9jbGlwcHkvY2xpcHB5X3Rlc3RfZGVwcy9DYXJnby50
b21sCiBAQCAtMTgsMyArMTgsNyBAQCBpdGVydG9vbHMgPSAiMC4xNSIKQEAgLTEyMCw3ICsxMjEs
NyBAQCBpbmRleCA4ODBkZjY1OTljMWU0Li5jM2QyMzZhMTdlMWJiIDEwMDY0NAogKyMgTm90IGFs
bCB0ZXN0cyB1c2UgYWxsIG9mIHRoZSBhYm92ZSBkZXBlbmRlbmNpZXMKICt1bnVzZWRfZGVwZW5k
ZW5jaWVzID0gImFsbG93IgogZGlmZiAtLWdpdCBhL3NyYy90b29scy9taXJpL3Rlc3RzL2RlcHMv
Q2FyZ28udG9tbCBiL3NyYy90b29scy9taXJpL3Rlc3RzL2RlcHMvQ2FyZ28udG9tbAotaW5kZXgg
YTM3NzE0MWY5OGFhZi4uNmI2ZDRhOWUyZjQ0MyAxMDA2NDQKK2luZGV4IGEzNzcxNDFmOTguLjZi
NmQ0YTllMmYgMTAwNjQ0CiAtLS0gYS9zcmMvdG9vbHMvbWlyaS90ZXN0cy9kZXBzL0NhcmdvLnRv
bWwKICsrKyBiL3NyYy90b29scy9taXJpL3Rlc3RzL2RlcHMvQ2FyZ28udG9tbAogQEAgLTM3LDMg
KzM3LDcgQEAgd2luZG93cy1zeXMgPSB7IHZlcnNpb24gPSAiMC42MSIsIGZlYXR1cmVzID0gWwpA
QCAtMTMyLDcgKzEzMyw3IEBAIGluZGV4IGEzNzcxNDFmOThhYWYuLjZiNmQ0YTllMmY0NDMgMTAw
NjQ0CiArIyBOb3QgYWxsIHRlc3RzIHVzZSBhbGwgb2YgdGhlIGFib3ZlIGRlcGVuZGVuY2llcwog
K3VudXNlZF9kZXBlbmRlbmNpZXMgPSAiYWxsb3ciCiBkaWZmIC0tZ2l0IGEvc3JjL3Rvb2xzL21p
cmkvdGVzdHMvZGVwcy9jcm9zcy1jcmF0ZS1pdGVtcy9DYXJnby50b21sIGIvc3JjL3Rvb2xzL21p
cmkvdGVzdHMvZGVwcy9jcm9zcy1jcmF0ZS1pdGVtcy9DYXJnby50b21sCi1pbmRleCAxZjlmYzkz
Y2Q1MjM3Li5jYTY4MThkYzBmZTI1IDEwMDY0NAoraW5kZXggMWY5ZmM5M2NkNS4uY2E2ODE4ZGMw
ZiAxMDA2NDQKIC0tLSBhL3NyYy90b29scy9taXJpL3Rlc3RzL2RlcHMvY3Jvc3MtY3JhdGUtaXRl
bXMvQ2FyZ28udG9tbAogKysrIGIvc3JjL3Rvb2xzL21pcmkvdGVzdHMvZGVwcy9jcm9zcy1jcmF0
ZS1pdGVtcy9DYXJnby50b21sCiBAQCAtNSwzICs1LDcgQEAgZWRpdGlvbiA9ICIyMDIxIgpAQCAt
MTQ0LDcgKzE0NSw3IEBAIGluZGV4IDFmOWZjOTNjZDUyMzcuLmNhNjgxOGRjMGZlMjUgMTAwNjQ0
CiArIyBwYW5pY19hYm9ydCBpcyBub3QgZGlyZWN0bHkgdXNlZCBidXQgbXVzdCBiZSBsaW5rZWQg
aW4KICt1bnVzZWRfZGVwZW5kZW5jaWVzID0gImFsbG93IgogZGlmZiAtLWdpdCBhL3NyYy90b29s
cy9ydXN0LWFuYWx5emVyL0NhcmdvLnRvbWwgYi9zcmMvdG9vbHMvcnVzdC1hbmFseXplci9DYXJn
by50b21sCi1pbmRleCBkNzdlODlkZjQ1ZTQ0Li41NGU4MjE0ODY2NWI2IDEwMDY0NAoraW5kZXgg
ZDc3ZTg5ZGY0NS4uNTRlODIxNDg2NiAxMDA2NDQKIC0tLSBhL3NyYy90b29scy9ydXN0LWFuYWx5
emVyL0NhcmdvLnRvbWwKICsrKyBiL3NyYy90b29scy9ydXN0LWFuYWx5emVyL0NhcmdvLnRvbWwK
IEBAIC02OCwxMCArNjgsOCBAQCBwYXJzZXIgPSB7IHBhdGggPSAiLi9jcmF0ZXMvcGFyc2VyIiwg
dmVyc2lvbiA9ICIwLjAuMCIgfQpAQCAtMTY5LDcgKzE3MCw3IEBAIGluZGV4IGQ3N2U4OWRmNDVl
NDQuLjU0ZTgyMTQ4NjY1YjYgMTAwNjQ0CiAgIyByZW1lbWJlciB0byB1cGRhdGUgUlVTVEZMQUdT
IGluIGNpLnltbCBpZiB5b3UgYWRkIHNvbWV0aGluZyBoZXJlCiAgCiBkaWZmIC0tZ2l0IGEvc3Jj
L3Rvb2xzL3J1c3QtYW5hbHl6ZXIvY3JhdGVzL21hY3Jvcy9DYXJnby50b21sIGIvc3JjL3Rvb2xz
L3J1c3QtYW5hbHl6ZXIvY3JhdGVzL21hY3Jvcy9DYXJnby50b21sCi1pbmRleCA4MTg0Y2M2ZDFj
MDNkLi5iMGQwMDAwMjY4NTg4IDEwMDY0NAoraW5kZXggODE4NGNjNmQxYy4uYjBkMDAwMDI2OCAx
MDA2NDQKIC0tLSBhL3NyYy90b29scy9ydXN0LWFuYWx5emVyL2NyYXRlcy9tYWNyb3MvQ2FyZ28u
dG9tbAogKysrIGIvc3JjL3Rvb2xzL3J1c3QtYW5hbHl6ZXIvY3JhdGVzL21hY3Jvcy9DYXJnby50
b21sCiBAQCAtMTcsMyArMTcsNiBAQCBwcm9jLW1hY3JvMiA9ICIxIgpAQCAtMTgwLDcgKzE4MSw3
IEBAIGluZGV4IDgxODRjYzZkMWMwM2QuLmIwZDAwMDAyNjg1ODggMTAwNjQ0CiArW2xpbnRzXQog
K3dvcmtzcGFjZSA9IHRydWUKIGRpZmYgLS1naXQgYS9zcmMvdG9vbHMvcnVzdC1hbmFseXplci9j
cmF0ZXMvcHJvYy1tYWNyby1zcnYvcHJvYy1tYWNyby10ZXN0L0NhcmdvLnRvbWwgYi9zcmMvdG9v
bHMvcnVzdC1hbmFseXplci9jcmF0ZXMvcHJvYy1tYWNyby1zcnYvcHJvYy1tYWNyby10ZXN0L0Nh
cmdvLnRvbWwKLWluZGV4IDc4NjMwZGRiNGQ3ZDguLjY2ODE4ODM0MGU1YzggMTAwNjQ0CitpbmRl
eCA3ODYzMGRkYjRkLi42NjgxODgzNDBlIDEwMDY0NAogLS0tIGEvc3JjL3Rvb2xzL3J1c3QtYW5h
bHl6ZXIvY3JhdGVzL3Byb2MtbWFjcm8tc3J2L3Byb2MtbWFjcm8tdGVzdC9DYXJnby50b21sCiAr
KysgYi9zcmMvdG9vbHMvcnVzdC1hbmFseXplci9jcmF0ZXMvcHJvYy1tYWNyby1zcnYvcHJvYy1t
YWNyby10ZXN0L0NhcmdvLnRvbWwKIEBAIC0xMSwzICsxMSw2IEBAIGRvY3Rlc3QgPSBmYWxzZQpA
QCAtMTkxLDcgKzE5Miw3IEBAIGluZGV4IDc4NjMwZGRiNGQ3ZDguLjY2ODE4ODM0MGU1YzggMTAw
NjQ0CiArW2xpbnRzXQogK3dvcmtzcGFjZSA9IHRydWUKIGRpZmYgLS1naXQgYS9zcmMvdG9vbHMv
cnVzdC1hbmFseXplci9saWIvdW5ncmFtbWFyL3VuZ3JhbW1hcjJqc29uL0NhcmdvLnRvbWwgYi9z
cmMvdG9vbHMvcnVzdC1hbmFseXplci9saWIvdW5ncmFtbWFyL3VuZ3JhbW1hcjJqc29uL0Nhcmdv
LnRvbWwKLWluZGV4IDBmYTA4YmJiZDA0ODUuLmYxNzU4N2UzZjU1NmMgMTAwNjQ0CitpbmRleCAw
ZmEwOGJiYmQwLi5mMTc1ODdlM2Y1IDEwMDY0NAogLS0tIGEvc3JjL3Rvb2xzL3J1c3QtYW5hbHl6
ZXIvbGliL3VuZ3JhbW1hci91bmdyYW1tYXIyanNvbi9DYXJnby50b21sCiArKysgYi9zcmMvdG9v
bHMvcnVzdC1hbmFseXplci9saWIvdW5ncmFtbWFyL3VuZ3JhbW1hcjJqc29uL0NhcmdvLnRvbWwK
IEBAIC0xMCwzICsxMCw2IEBAIGVkaXRpb24gPSAiMjAyNCIKQEAgLTIwMiw3ICsyMDMsNyBAQCBp
bmRleCAwZmEwOGJiYmQwNDg1Li5mMTc1ODdlM2Y1NTZjIDEwMDY0NAogK1tsaW50c10KICt3b3Jr
c3BhY2UgPSB0cnVlCiBkaWZmIC0tZ2l0IGEvdGVzdHMvdWkvYXJyYXktc2xpY2UtdmVjL3ZlYy1y
ZXMtYWRkLnN0ZGVyciBiL3Rlc3RzL3VpL2FycmF5LXNsaWNlLXZlYy92ZWMtcmVzLWFkZC5zdGRl
cnIKLWluZGV4IDZkNWFkMWQzYzk2OTQuLjRlMTNkYmQwMzY2ZDAgMTAwNjQ0CitpbmRleCA2ZDVh
ZDFkM2M5Li40ZTEzZGJkMDM2IDEwMDY0NAogLS0tIGEvdGVzdHMvdWkvYXJyYXktc2xpY2UtdmVj
L3ZlYy1yZXMtYWRkLnN0ZGVycgogKysrIGIvdGVzdHMvdWkvYXJyYXktc2xpY2UtdmVjL3ZlYy1y
ZXMtYWRkLnN0ZGVycgogQEAgLTgsNyArOCw2IEBAIExMIHwgICAgIGxldCBrID0gaSArIGo7CkBA
IC0yMTQsNyArMjE1LDcgQEAgaW5kZXggNmQ1YWQxZDNjOTY5NC4uNGUxM2RiZDAzNjZkMCAxMDA2
NDQKICAgICA9IG5vdGU6IGBWZWM8Uj5gIGlzIGRlZmluZWQgaW4gYW5vdGhlciBjcmF0ZQogIAog
ZGlmZiAtLWdpdCBhL3Rlc3RzL3VpL2NvbnN0cy9jb25zdF9pbl9wYXR0ZXJuL3N1Z2dlc3RfZXF1
YWxpdHlfY29tcGFyaXNvbl9pbnN0ZWFkX29mX3BhdHRlcm5fbWF0Y2hpbmcuc3RkZXJyIGIvdGVz
dHMvdWkvY29uc3RzL2NvbnN0X2luX3BhdHRlcm4vc3VnZ2VzdF9lcXVhbGl0eV9jb21wYXJpc29u
X2luc3RlYWRfb2ZfcGF0dGVybl9tYXRjaGluZy5zdGRlcnIKLWluZGV4IGFiODIzYzhmYzczYjku
LjM4NDQwYWY2NzVmZWIgMTAwNjQ0CitpbmRleCBhYjgyM2M4ZmM3Li4zODQ0MGFmNjc1IDEwMDY0
NAogLS0tIGEvdGVzdHMvdWkvY29uc3RzL2NvbnN0X2luX3BhdHRlcm4vc3VnZ2VzdF9lcXVhbGl0
eV9jb21wYXJpc29uX2luc3RlYWRfb2ZfcGF0dGVybl9tYXRjaGluZy5zdGRlcnIKICsrKyBiL3Rl
c3RzL3VpL2NvbnN0cy9jb25zdF9pbl9wYXR0ZXJuL3N1Z2dlc3RfZXF1YWxpdHlfY29tcGFyaXNv
bl9pbnN0ZWFkX29mX3BhdHRlcm5fbWF0Y2hpbmcuc3RkZXJyCiBAQCAtMTIzLDcgKzEyMyw2IEBA
IExMIHwgICAgICAgICAgICAgViA9PiB7fQpAQCAtMjUwLDcgKzI1MSw3IEBAIGluZGV4IGFiODIz
YzhmYzczYjkuLjM4NDQwYWY2NzVmZWIgMTAwNjQ0CiAgICAgPSBub3RlOiBgVmVjPCgpPmAgaXMg
bm90IHVzYWJsZSBpbiBwYXR0ZXJucwogICAgIHwKIGRpZmYgLS1naXQgYS90ZXN0cy91aS9wYXR0
ZXJuL2RlcmVmLXBhdHRlcm5zL2ltcGxpY2l0LWNvbnN0LWRlcmVmLnN0ZGVyciBiL3Rlc3RzL3Vp
L3BhdHRlcm4vZGVyZWYtcGF0dGVybnMvaW1wbGljaXQtY29uc3QtZGVyZWYuc3RkZXJyCi1pbmRl
eCBjMDMxMzdmY2M0MTUxLi43YzE3NjE2MmFkMTg0IDEwMDY0NAoraW5kZXggYzAzMTM3ZmNjNC4u
N2MxNzYxNjJhZCAxMDA2NDQKIC0tLSBhL3Rlc3RzL3VpL3BhdHRlcm4vZGVyZWYtcGF0dGVybnMv
aW1wbGljaXQtY29uc3QtZGVyZWYuc3RkZXJyCiArKysgYi90ZXN0cy91aS9wYXR0ZXJuL2RlcmVm
LXBhdHRlcm5zL2ltcGxpY2l0LWNvbnN0LWRlcmVmLnN0ZGVycgogQEAgLTgsNyArOCw2IEBAIExM
IHwgICAgICAgICBFTVBUWSA9PiB7fQpAQCAtMjYyLDcgKzI2Myw3IEBAIGluZGV4IGMwMzEzN2Zj
YzQxNTEuLjdjMTc2MTYyYWQxODQgMTAwNjQ0CiAgICAgPSBub3RlOiBgVmVjPCgpPmAgaXMgbm90
IHVzYWJsZSBpbiBwYXR0ZXJucwogICAgIHwKIGRpZmYgLS1naXQgYS90ZXN0cy91aS9wYXR0ZXJu
L2lzc3VlLTExNTU5OS5zdGRlcnIgYi90ZXN0cy91aS9wYXR0ZXJuL2lzc3VlLTExNTU5OS5zdGRl
cnIKLWluZGV4IDI4MDUxNmRlYmExNGIuLmY3NzY2MjNmZjc1YjIgMTAwNjQ0CitpbmRleCAyODA1
MTZkZWJhLi5mNzc2NjIzZmY3IDEwMDY0NAogLS0tIGEvdGVzdHMvdWkvcGF0dGVybi9pc3N1ZS0x
MTU1OTkuc3RkZXJyCiArKysgYi90ZXN0cy91aS9wYXR0ZXJuL2lzc3VlLTExNTU5OS5zdGRlcnIK
IEBAIC04LDcgKzgsNiBAQCBMTCB8ICAgICBpZiBsZXQgQ09OU1RfU1RSSU5HID0gZW1wdHlfc3Ry
IHt9CkBAIC0yNzQsNyArMjc1LDcgQEAgaW5kZXggMjgwNTE2ZGViYTE0Yi4uZjc3NjYyM2ZmNzVi
MiAxMDA2NDQKICAgICA9IG5vdGU6IGBWZWM8dTg+YCBpcyBub3QgdXNhYmxlIGluIHBhdHRlcm5z
CiAgICAgfAogZGlmZiAtLWdpdCBhL3Rlc3RzL3VpL3BhdHRlcm4vcGF0dGVybi10eXZhci0yLnN0
ZGVyciBiL3Rlc3RzL3VpL3BhdHRlcm4vcGF0dGVybi10eXZhci0yLnN0ZGVycgotaW5kZXggNDc2
MWE0ZTgyOWI4NS4uNjY3NmQ1MTI5ODcyYiAxMDA2NDQKK2luZGV4IDQ3NjFhNGU4MjkuLjY2NzZk
NTEyOTggMTAwNjQ0CiAtLS0gYS90ZXN0cy91aS9wYXR0ZXJuL3BhdHRlcm4tdHl2YXItMi5zdGRl
cnIKICsrKyBiL3Rlc3RzL3VpL3BhdHRlcm4vcGF0dGVybi10eXZhci0yLnN0ZGVycgogQEAgLTgs
NyArOCw2IEBAIExMIHwgZm4gZm9vKHQ6IEJhcikgLT4gaXNpemUgeyBtYXRjaCB0IHsgQmFyOjpU
MShfLCBTb21lKHgpKSA9PiB7IHJldHVybiB4ICogMzsKZGlmZiAtLWdpdCBhL21ldGEvcmVjaXBl
cy1kZXZ0b29scy9ydXN0L2ZpbGVzLzAwMDUtcnVzdGNfbGx2bS1kcm9wLW5hdGl2ZS1zeXNyb290
LUwtd2hlbi1jcm9zcy1idWlsZGluZy5wYXRjaCBiL21ldGEvcmVjaXBlcy1kZXZ0b29scy9ydXN0
L3JlY2lwZXMtZGV2dG9vbHMvcnVzdC9ydXN0LXNvdXJjZS0xLjEwMC4wLzAwMDUtcnVzdGNfbGx2
bS1kcm9wLW5hdGl2ZS1zeXNyb290LUwtd2hlbi1jcm9zcy1idWlsZGluZy5wYXRjaApzaW1pbGFy
aXR5IGluZGV4IDk1JQpyZW5hbWUgZnJvbSBtZXRhL3JlY2lwZXMtZGV2dG9vbHMvcnVzdC9maWxl
cy8wMDA1LXJ1c3RjX2xsdm0tZHJvcC1uYXRpdmUtc3lzcm9vdC1MLXdoZW4tY3Jvc3MtYnVpbGRp
bmcucGF0Y2gKcmVuYW1lIHRvIG1ldGEvcmVjaXBlcy1kZXZ0b29scy9ydXN0L3JlY2lwZXMtZGV2
dG9vbHMvcnVzdC9ydXN0LXNvdXJjZS0xLjEwMC4wLzAwMDUtcnVzdGNfbGx2bS1kcm9wLW5hdGl2
ZS1zeXNyb290LUwtd2hlbi1jcm9zcy1idWlsZGluZy5wYXRjaAppbmRleCA4ZmQxN2MxOGY0Li4w
MWJhYjkzN2M2IDEwMDY0NAotLS0gYS9tZXRhL3JlY2lwZXMtZGV2dG9vbHMvcnVzdC9maWxlcy8w
MDA1LXJ1c3RjX2xsdm0tZHJvcC1uYXRpdmUtc3lzcm9vdC1MLXdoZW4tY3Jvc3MtYnVpbGRpbmcu
cGF0Y2gKKysrIGIvbWV0YS9yZWNpcGVzLWRldnRvb2xzL3J1c3QvcmVjaXBlcy1kZXZ0b29scy9y
dXN0L3J1c3Qtc291cmNlLTEuMTAwLjAvMDAwNS1ydXN0Y19sbHZtLWRyb3AtbmF0aXZlLXN5c3Jv
b3QtTC13aGVuLWNyb3NzLWJ1aWxkaW5nLnBhdGNoCkBAIC0xLDQgKzEsNCBAQAotRnJvbSAwMDAw
MDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwMDAwIE1vbiBTZXAgMTcgMDA6MDA6MDAg
MjAwMQorRnJvbSA3NWEzNzhmMjUxN2E3YWVkYTY1YmQ0OWMyZTI2OWFmZDc0MmEzZDMwIE1vbiBT
ZXAgMTcgMDA6MDA6MDAgMjAwMQogRnJvbTogSGVtYW50aCBLdW1hciBNIEQgPEhlbWFudGguS3Vt
YXJNREB3aW5kcml2ZXIuY29tPgogRGF0ZTogTW9uLCAxNiBOb3YgMjAyNiAwMzoxNDoxNyAtMDgw
MAogU3ViamVjdDogW1BBVENIXSBydXN0Y19sbHZtOiBkcm9wIG5hdGl2ZSBzeXNyb290IC1MIHdo
ZW4gY3Jvc3MtYnVpbGRpbmcKQEAgLTMwLDcgKzMwLDcgQEAgU2lnbmVkLW9mZi1ieTogSGVtYW50
aCBLdW1hciBNIEQgPEhlbWFudGguS3VtYXJNREB3aW5kcml2ZXIuY29tPgogIDEgZmlsZSBjaGFu
Z2VkLCA2IGluc2VydGlvbnMoKyksIDEgZGVsZXRpb24oLSkKIAogZGlmZiAtLWdpdCBhL2NvbXBp
bGVyL3J1c3RjX2xsdm0vYnVpbGQucnMgYi9jb21waWxlci9ydXN0Y19sbHZtL2J1aWxkLnJzCi1p
bmRleCA0NTBiOThmLi4wNWZmOWRjIDEwMDY0NAoraW5kZXggNDUwYjk4ZjIwYy4uMDVmZjlkYzVk
MCAxMDA2NDQKIC0tLSBhL2NvbXBpbGVyL3J1c3RjX2xsdm0vYnVpbGQucnMKICsrKyBiL2NvbXBp
bGVyL3J1c3RjX2xsdm0vYnVpbGQucnMKIEBAIC00NTIsNyArNDUyLDEyIEBAIGZuIG1haW4oKSB7
CmRpZmYgLS1naXQgYS9tZXRhL3JlY2lwZXMtZGV2dG9vbHMvcnVzdC9maWxlcy8wMDA2LWFsbG9j
dGVzdHMtdXNlLXRocmVhZC1sb2NhbC1pbi1jX3N0cl9hbGxvY19lcnJvci5wYXRjaCBiL21ldGEv
cmVjaXBlcy1kZXZ0b29scy9ydXN0L3JlY2lwZXMtZGV2dG9vbHMvcnVzdC9ydXN0LXNvdXJjZS0x
LjEwMC4wLzAwMDYtYWxsb2N0ZXN0cy11c2UtdGhyZWFkLWxvY2FsLWluLWNfc3RyX2FsbG9jX2Vy
cm9yLnBhdGNoCnNpbWlsYXJpdHkgaW5kZXggODclCnJlbmFtZSBmcm9tIG1ldGEvcmVjaXBlcy1k
ZXZ0b29scy9ydXN0L2ZpbGVzLzAwMDYtYWxsb2N0ZXN0cy11c2UtdGhyZWFkLWxvY2FsLWluLWNf
c3RyX2FsbG9jX2Vycm9yLnBhdGNoCnJlbmFtZSB0byBtZXRhL3JlY2lwZXMtZGV2dG9vbHMvcnVz
dC9yZWNpcGVzLWRldnRvb2xzL3J1c3QvcnVzdC1zb3VyY2UtMS4xMDAuMC8wMDA2LWFsbG9jdGVz
dHMtdXNlLXRocmVhZC1sb2NhbC1pbi1jX3N0cl9hbGxvY19lcnJvci5wYXRjaAppbmRleCBmMjEz
MjIwMTU3Li5hMmM1ZDYwMjY0IDEwMDY0NAotLS0gYS9tZXRhL3JlY2lwZXMtZGV2dG9vbHMvcnVz
dC9maWxlcy8wMDA2LWFsbG9jdGVzdHMtdXNlLXRocmVhZC1sb2NhbC1pbi1jX3N0cl9hbGxvY19l
cnJvci5wYXRjaAorKysgYi9tZXRhL3JlY2lwZXMtZGV2dG9vbHMvcnVzdC9yZWNpcGVzLWRldnRv
b2xzL3J1c3QvcnVzdC1zb3VyY2UtMS4xMDAuMC8wMDA2LWFsbG9jdGVzdHMtdXNlLXRocmVhZC1s
b2NhbC1pbi1jX3N0cl9hbGxvY19lcnJvci5wYXRjaApAQCAtMSwxMyArMSwxNiBAQAotRnJvbSBh
MjkyY2IxNmQ1Y2ZjMzI5MjNiZTkxYzg2YWZhZjcyNzY4MmEzOGRjIE1vbiBTZXAgMTcgMDA6MDA6
MDAgMjAwMQorRnJvbSA0YjI4NjUxNmUzNjUwNTZlYmE0ODMxZDk4YThlNGNmNjk2ZjY2NDk1IE1v
biBTZXAgMTcgMDA6MDA6MDAgMjAwMQogRnJvbTogSnVsZXMgQmVydGhvbGV0IDxqdWxlc2JlcnRo
b2xldEBxdW9pLnh5ej4KIERhdGU6IE1vbiwgMTYgTm92IDIwMjYgMDk6MjQ6MDMgLTA1MDAKIFN1
YmplY3Q6IFtQQVRDSF0gYWxsb2N0ZXN0czogdXNlIHRocmVhZC1sb2NhbCBpbiBgY19zdHJfYWxs
b2NfZXJyb3JgCiAKIFVwc3RyZWFtLVN0YXR1czogQmFja3BvcnQgW2h0dHBzOi8vZ2l0aHViLmNv
bS9ydXN0LWxhbmcvcnVzdC9jb21taXQvYTI5MmNiMTZkNWNmYzMyOTIzYmU5MWM4NmFmYWY3Mjc2
ODJhMzhkY10KIFNpZ25lZC1vZmYtYnk6IERlZXBlc2ggVmFyYXRoYXJhamFuIDxEZWVwZXNoLlZh
cmF0aGFyYWphbkB3aW5kcml2ZXIuY29tPgorLS0tCisgbGlicmFyeS9hbGxvY3Rlc3RzL3Rlc3Rz
L2Nfc3RyX2FsbG9jX2Vycm9yLnJzIHwgMTQgKysrKysrKystLS0tLS0KKyAxIGZpbGUgY2hhbmdl
ZCwgOCBpbnNlcnRpb25zKCspLCA2IGRlbGV0aW9ucygtKQogCiBkaWZmIC0tZ2l0IGEvbGlicmFy
eS9hbGxvY3Rlc3RzL3Rlc3RzL2Nfc3RyX2FsbG9jX2Vycm9yLnJzIGIvbGlicmFyeS9hbGxvY3Rl
c3RzL3Rlc3RzL2Nfc3RyX2FsbG9jX2Vycm9yLnJzCi1pbmRleCAxZTdkNTRkNzViMy4uZmM1NzIx
Njk1ODMgMTAwNjQ0CitpbmRleCA2NjlhNzgzNjQ1Li4wODU4Y2I1Yjg3IDEwMDY0NAogLS0tIGEv
bGlicmFyeS9hbGxvY3Rlc3RzL3Rlc3RzL2Nfc3RyX2FsbG9jX2Vycm9yLnJzCiArKysgYi9saWJy
YXJ5L2FsbG9jdGVzdHMvdGVzdHMvY19zdHJfYWxsb2NfZXJyb3IucnMKIEBAIC0xNSwyMCArMTUs
MjIgQEAKQEAgLTM2LDcgKzM5LDcgQEAgaW5kZXggMWU3ZDU0ZDc1YjMuLmZjNTcyMTY5NTgzIDEw
MDY0NAogICAgICAgICAgICAgIHJldHVybiBjb3JlOjpwdHI6Om51bGxfbXV0KCk7CiAgICAgICAg
ICB9CiAgICAgICAgICB1bnNhZmUgeyBTeXN0ZW0uYWxsb2MobGF5b3V0KSB9Ci1AQCAtMzksNyAr
NDEsNyBAQCB1bnNhZmUgZm4gZGVhbGxvYygmc2VsZiwgcHRyOiAqbXV0IHU4LCBsYXlvdXQ6IExh
eW91dCkgeworQEAgLTM5LDcgKzQxLDcgQEAgdW5zYWZlIGltcGwgR2xvYmFsQWxsb2MgZm9yIE9u
ZVNob3RGYWlsaW5nQWxsb2MgewogICAgICB9CiAgCiAgICAgIHVuc2FmZSBmbiByZWFsbG9jKCZz
ZWxmLCBwdHI6ICptdXQgdTgsIGxheW91dDogTGF5b3V0LCBuZXdfc2l6ZTogdXNpemUpIC0+ICpt
dXQgdTggewpAQCAtNDUsNyArNDgsNyBAQCBpbmRleCAxZTdkNTRkNzViMy4uZmM1NzIxNjk1ODMg
MTAwNjQ0CiAgICAgICAgICAgICAgcmV0dXJuIGNvcmU6OnB0cjo6bnVsbF9tdXQoKTsKICAgICAg
ICAgIH0KICAgICAgICAgIHVuc2FmZSB7IFN5c3RlbS5yZWFsbG9jKHB0ciwgbGF5b3V0LCBuZXdf
c2l6ZSkgfQotQEAgLTU5LDExICs2MSwxMSBAQCBmbiBjbG9uZV9pbnRvX2FsbG9jX2ZhaWx1cmVf
bGVhdmVzX3RhcmdldF92YWxpZCgpIHsKK0BAIC01NywxMSArNTksMTEgQEAgZm4gY2xvbmVfaW50
b19hbGxvY19mYWlsdXJlX2xlYXZlc190YXJnZXRfdmFsaWQoKSB7CiAgICAgIGxldCBzcmMgPSBD
U3RyaW5nOjpuZXcoImEgZmFpcmx5IGxvbmcgdmFsdWUiKS51bndyYXAoKTsKICAgICAgbGV0IG11
dCB0YXJnZXQgPSBDU3RyaW5nOjpuZXcoIngiKS51bndyYXAoKTsKICAKQEAgLTU5LDYgKzYyLDMg
QEAgaW5kZXggMWU3ZDU0ZDc1YjMuLmZjNTcyMTY5NTgzIDEwMDY0NAogIAogICAgICBpZiBjZmch
KG1pcmkpIHsKICAgICAgICAgIGFzc2VydCEocmVzLmlzX2VycigpLCAiY2xvbmVfaW50byBzaG91
bGQgaGF2ZSB1bndvdW5kIG9uIHRoZSBhbGxvYyBmYWlsdXJlIik7Ci0tLSAKLTIuNDkuMAotCmRp
ZmYgLS1naXQgYS9tZXRhL3JlY2lwZXMtZGV2dG9vbHMvcnVzdC9maWxlcy9jYy1oYXNoLW9iamVj
dC1uYW1lcy1yZWxhdGl2ZS10by1zb3VyY2Utcm9vdHMucGF0Y2ggYi9tZXRhL3JlY2lwZXMtZGV2
dG9vbHMvcnVzdC9yZWNpcGVzLWRldnRvb2xzL3J1c3QvcnVzdC1zb3VyY2UtMS4xMDAuMC9jYy1o
YXNoLW9iamVjdC1uYW1lcy1yZWxhdGl2ZS10by1zb3VyY2Utcm9vdHMucGF0Y2gKc2ltaWxhcml0
eSBpbmRleCA5OCUKcmVuYW1lIGZyb20gbWV0YS9yZWNpcGVzLWRldnRvb2xzL3J1c3QvZmlsZXMv
Y2MtaGFzaC1vYmplY3QtbmFtZXMtcmVsYXRpdmUtdG8tc291cmNlLXJvb3RzLnBhdGNoCnJlbmFt
ZSB0byBtZXRhL3JlY2lwZXMtZGV2dG9vbHMvcnVzdC9yZWNpcGVzLWRldnRvb2xzL3J1c3QvcnVz
dC1zb3VyY2UtMS4xMDAuMC9jYy1oYXNoLW9iamVjdC1uYW1lcy1yZWxhdGl2ZS10by1zb3VyY2Ut
cm9vdHMucGF0Y2gKaW5kZXggZTAyMThiZjVhZC4uMzc5YzIxOWQ3MSAxMDA2NDQKLS0tIGEvbWV0
YS9yZWNpcGVzLWRldnRvb2xzL3J1c3QvZmlsZXMvY2MtaGFzaC1vYmplY3QtbmFtZXMtcmVsYXRp
dmUtdG8tc291cmNlLXJvb3RzLnBhdGNoCisrKyBiL21ldGEvcmVjaXBlcy1kZXZ0b29scy9ydXN0
L3JlY2lwZXMtZGV2dG9vbHMvcnVzdC9ydXN0LXNvdXJjZS0xLjEwMC4wL2NjLWhhc2gtb2JqZWN0
LW5hbWVzLXJlbGF0aXZlLXRvLXNvdXJjZS1yb290cy5wYXRjaApAQCAtMSw0ICsxLDQgQEAKLUZy
b20gYWZiMmI1MGY1ODhjYzAyMDQyZjUwYWFkYmQxYzI4ZjE5YmJjZDU4NiBNb24gU2VwIDE3IDAw
OjAwOjAwIDIwMDEKK0Zyb20gZjZmM2EzYzIxZGUxM2Q0ZDk3OGQzYzQ3M2Q4Njc1NzI3N2MwMjhi
NSBNb24gU2VwIDE3IDAwOjAwOjAwIDIwMDEKIEZyb206IFN1bmlsIERvcmEgPHN1bmlsa3VtYXIu
ZG9yYUB3aW5kcml2ZXIuY29tPgogRGF0ZTogVHVlLCAxNSBTZXAgMjAyNiAxNzowNTozNyArMDUz
MAogU3ViamVjdDogW1BBVENIXSBjYzogaGFzaCBvYmplY3QgbmFtZXMgcmVsYXRpdmUgdG8gdGhl
IHJvb3QgdGhlIHNvdXJjZSBjYW1lCkBAIC0yOCw3ICsyOCw3IEBAIFNpZ25lZC1vZmYtYnk6IFN1
bmlsIERvcmEgPHN1bmlsa3VtYXIuZG9yYUB3aW5kcml2ZXIuY29tPgogIDIgZmlsZXMgY2hhbmdl
ZCwgMTYgaW5zZXJ0aW9ucygrKSwgNCBkZWxldGlvbnMoLSkKIAogZGlmZiAtLWdpdCBhL3ZlbmRv
ci9jYy0xLjQuMy8uY2FyZ28tY2hlY2tzdW0uanNvbiBiL3ZlbmRvci9jYy0xLjQuMy8uY2FyZ28t
Y2hlY2tzdW0uanNvbgotaW5kZXggY2M0MTQ0ZS4uYThhYjFmYyAxMDA2NDQKK2luZGV4IGNjNDE0
NGU2M2IuLmE4YWIxZmM1ZDkgMTAwNjQ0CiAtLS0gYS92ZW5kb3IvY2MtMS40LjMvLmNhcmdvLWNo
ZWNrc3VtLmpzb24KICsrKyBiL3ZlbmRvci9jYy0xLjQuMy8uY2FyZ28tY2hlY2tzdW0uanNvbgog
QEAgLTEgKzEgQEAKQEAgLTM3LDcgKzM3LDcgQEAgaW5kZXggY2M0MTQ0ZS4uYThhYjFmYyAxMDA2
NDQKICt7IiRjb21tZW50IjoiVGhpcyBmaWxlIG9ubHkgcHJvdGVjdHMgYWdhaW5zdCBhY2NpZGVu
dGFsIG1vZGlmaWNhdGlvbnMuIEl0IGlzIG5vdCBhIHNlY3VyaXR5IG1lY2hhbmlzbSBhbmQgZG9l
cyBub3QgcHJvdGVjdCBhZ2FpbnN0IG1hbGljaW91cyBjaGFuZ2VzLiIsImZpbGVzIjp7Ii5jYXJn
b192Y3NfaW5mby5qc29uIjoiMDY3ZGQxNzI3YTY2YmI4MWE4MzNlN2ZmOWVkNzMyZDBhMjZjNGRm
YjZmNzg2MDA4ODRjZjIwY2M3NjZiMzc5ZSIsIi50b21iaS50b21sIjoiOTNmNTczNjFmNjBiMDNi
NmMxNGVkZTMwMTQ0NmU1ZTI2NThhYmFhOThjYWMzOWE0YTk2YmUwOTY2YjZiODUxYSIsIkNIQU5H
RUxPRy5tZCI6IjdlMmM5YmVjODc0ZDU2NGNlZWVkZmE4ODU4N2FiODZmNDVkOGEzZDNkZjRhNmY2
ZWYxOWFkM2RiMzk5N2Q3NGUiLCJDYXJnby5sb2NrIjoiZjMwOWFkMTViMmIxN2Q3ZmYwOTBlMTEw
MDUxMTJhZDJlZDA0NDk1ZGE5MmQ4ZDExZjc1OGFkYjY5Yzg3ZDI3MyIsIkNhcmdvLnRvbWwiOiJj
NDI0ZjkzMDY2NWFhMDYyZjQzYzQ0OGMyODM3Yzk4ZjlhYWQ0MzRhOTVjY2U0NDAwNjA1YjBmMmFm
N2M4MjBlIiwiQ2FyZ28udG9tbC5vcmlnIjoiZDFmYzc5YTYzODk5YjY0YTgxNmZlNTU5NWI0MDNj
MjdhZGU0NjEyZWE1OGMwZTg4NTU2YzA1ZDMwN2I0MzFmMCIsIkxJQ0VOU0UtQVBBQ0hFIjoiYTYw
ZWVhODE3NTE0NTMxNjY4ZDdlMDA3NjU3MzE0NDlmZTE0ZDA1OWQzMjQ5ZTBiYzkzYjM2ZGU0NWY3
NTlmMiIsIkxJQ0VOU0UtTUlUIjoiMzc4ZjU4NDBiMjU4ZTI3NzljMzk0MThmM2YyZDdiMmJhOTZm
MWM3OTE3ZGQ2YmUwNzEzZjg4MzA1ZGJkYTM5NyIsIlJFQURNRS5tZCI6ImNjOTUyYTUwNmRjNzI2
ZWVkM2UxMjhkNDdkNjJkZWZiYWM0NDcwYmJiMGU0NjVmNmEwNDNhZThiZjBjOTZkMTkiLCJjbGlw
cHkudG9tbCI6ImNmNDYyNTFiMDk1M2QxYTNjN2E0ZjhmODk0MWEwOGQ4YTQxNmQ1ZmMzNDhkZmUz
ZjNjNTIwZWI5M2ZjYzE4ZWEiLCJzcmMvY29tbWFuZF9oZWxwZXJzLnJzIjoiZjg3OGM1NzRhZDE5
MzQ3M2VmMDdkOWI0MWFmZTRmN2MyN2I3MzVjYzMzNDkyNjE1YTUzYzdhNDU0YWVlM2NjOSIsInNy
Yy9kZXRlY3RfY29tcGlsZXJfZmFtaWx5LmMiOiI5N2NhNGIwMjE0OTU2MTFlODI4YmVjZWE2MTg3
YWRkMzc0MTQxODZhMTZkZmVkZDI2YzI5NDdjYmNlNmU4YjJmIiwic3JjL2ZsYWdzLnJzIjoiMWE4
MDg1NWY1MWRiNjgwOGNkY2I1YzBlNmJkMWMwOTczZTg2NDYzMDE0MDgyZWY3ZWQxZDBmYmU3Yjg5
Y2Y5MyIsInNyYy9saWIucnMiOiI2MTM5MTYyM2VlZDM1OTFkNmQwNjk3Nzg2N2I3YTc3MjM0OGRh
YTEzODVjMWZlZmQ4ZTgyYWI4ZTlhZGJjNzFiIiwic3JjL3BhcmFsbGVsL2FzeW5jX2V4ZWN1dG9y
LnJzIjoiNGNlMjQ0MzVmZmY2YjY1NTViNDNmZWUwNDJjMTZiZDY1ZDQxNTBkMDM0NjU2N2YyNDZi
OTE5MGQ4NWI0NTk4MyIsInNyYy9wYXJhbGxlbC9jb21tYW5kX3J1bm5lci5ycyI6IjFkMTdkOWEw
MzdkZTkzYjMxY2M3ZWU2YTkxNGExZTFmNmMxYWMxNTZjZjg2MTlmMDAxNGRjYmFjYTZhMGIyMTUi
LCJzcmMvcGFyYWxsZWwvam9iX3Rva2VuLnJzIjoiMWFhMWVjYzYzOWUwOTg0NWVlYTBmMWUxMWE3
NmMzOWFkMjYwNGVhYWMzMjY4MDU5NjUyZjU2YWRkODg5MDA4OSIsInNyYy9wYXJhbGxlbC9tb2Qu
cnMiOiJiZjE1NjE3MDc5MGQ0MGE3NjAxNWE4Yzc4Y2MyYTM5MWNiZTFiNjBiYjk2YzFmYWMxZDA0
N2QyNmUzNDIzODZhIiwic3JjL3BhcmFsbGVsL3N0ZGVyci5ycyI6ImI2OGQ3MjgwODc2NjdmZDU2
ODkyMWQ2MWNkNDBkMGRjNmI1NmM1OWJkZTZlNjcxY2I1MGNiMGM0M2RjZGY1NmQiLCJzcmMvdGFy
Z2V0LnJzIjoiYTlkMmQzNDdhM2EwODAxNTUzMWYwMGIzMmJjOGE3NDc4ZjU2MzY4MjJjYzhlMDIz
N2VhOWVmYTNmMDdkNGNkNCIsInNyYy90YXJnZXQvYXBwbGUucnMiOiJkYTk0MTFiMmM0ZGI0MTll
MGZhMzlmNzY1ZWU1M2I4NjY1YjM4MzdmYjM5ODI3Njc5YTUzMjM4NzM0YTRhMWMxIiwic3JjL3Rh
cmdldC9nZW5lcmF0ZWQucnMiOiJmOTMwMDg4MjljNTdlOWRhM2Y1ZDZhYzg0NjQzYzA0ZDg0Mzhh
MzE5ZmU5NTE3NTMzNjA0ZGZlNDdlOWNiOGQ3Iiwic3JjL3RhcmdldC9sbHZtLnJzIjoiNTI1Njgw
YTYwNWZiNTdlMDM4YzMxMDNkM2VmYzkyMDFjMWFmN2I5OTE2MmFkZjVkYmMzOTlkYTFkNTAwN2Vm
ZSIsInNyYy90YXJnZXQvcGFyc2VyLnJzIjoiNWVhMzExZmM1N2I2YTZkMWFlY2Q3ZTU0MzNlZTVm
NzliNDAzYjU4ZTQwYmUxODY1MGZkZDgxY2Y1MTQ2MTRjYiIsInNyYy90ZW1wZmlsZS5ycyI6Ijc3
OTYzZmU1NWI2M2QzYTMwY2NjYWU0NmY3NjNiOGQ2MWVkNzIyMjQ3ZmUyMDhlODQ4NTg1ODc3MGY2
YTY3ZjciLCJzcmMvdG9vbC5ycyI6IjUyYTdiYzEzNDE1NGZkZTdmZWNiMWVmNjkxZjAxNzllYjYx
N2UyZjE3YTEwZDcxZGZhNzFhZmJjYjA2MTU1NWIiLCJzcmMvdXRpbGl0aWVzLnJzIjoiZWJiNTlh
YzAxZmI5NTg4YmNlYTBkMGVlNzg2ZTVkNWE1Njk2YjQyODRhMTI0NTY1NzYyNWRiMDNlODMwYjcy
ZSJ9LCJwYWNrYWdlIjoiNTA5NTkxYjdiY2Q2N2Y0ZWY3NzVhZmFkNzY2MjcwM2I0OTM1ZGFhYTZl
YzBlNTYwNWNmYjEwOTBiMzJhMmI2ZCJ9CiBcIE5vIG5ld2xpbmUgYXQgZW5kIG9mIGZpbGUKIGRp
ZmYgLS1naXQgYS92ZW5kb3IvY2MtMS40LjMvc3JjL2NvbW1hbmRfaGVscGVycy5ycyBiL3ZlbmRv
ci9jYy0xLjQuMy9zcmMvY29tbWFuZF9oZWxwZXJzLnJzCi1pbmRleCA1N2M0OWY0Li5kYTkyYjY5
IDEwMDY0NAoraW5kZXggNTdjNDlmNDM0ZS4uZGE5MmI2OTMzYiAxMDA2NDQKIC0tLSBhL3ZlbmRv
ci9jYy0xLjQuMy9zcmMvY29tbWFuZF9oZWxwZXJzLnJzCiArKysgYi92ZW5kb3IvY2MtMS40LjMv
c3JjL2NvbW1hbmRfaGVscGVycy5ycwogQEAgLTMwOCw5ICszMDgsMjEgQEAgcHViKGNyYXRlKSBm
biBvYmplY3RzX2Zyb21fZmlsZXMoZmlsZXM6ICZbQXJjPFBhdGg+XSwgZHN0OiAmUGF0aCkgLT4g
UmVzdWx0PFZlYzwKQEAgLTY1LDUgKzY1LDMgQEAgaW5kZXggNTdjNDlmNC4uZGE5MmI2OSAxMDA2
NDQKICAgICAgICAgIH0gZWxzZSB7CiAgICAgICAgICAgICAgZGlybmFtZQogICAgICAgICAgfTsK
LS0tIAotMi40My4wCmRpZmYgLS1naXQgYS9tZXRhL3JlY2lwZXMtZGV2dG9vbHMvcnVzdC9maWxl
cy9ydXN0LW9lLXNlbGZ0ZXN0LnBhdGNoIGIvbWV0YS9yZWNpcGVzLWRldnRvb2xzL3J1c3QvcmVj
aXBlcy1kZXZ0b29scy9ydXN0L3J1c3Qtc291cmNlLTEuMTAwLjAvcnVzdC1vZS1zZWxmdGVzdC5w
YXRjaApzaW1pbGFyaXR5IGluZGV4IDgwJQpyZW5hbWUgZnJvbSBtZXRhL3JlY2lwZXMtZGV2dG9v
bHMvcnVzdC9maWxlcy9ydXN0LW9lLXNlbGZ0ZXN0LnBhdGNoCnJlbmFtZSB0byBtZXRhL3JlY2lw
ZXMtZGV2dG9vbHMvcnVzdC9yZWNpcGVzLWRldnRvb2xzL3J1c3QvcnVzdC1zb3VyY2UtMS4xMDAu
MC9ydXN0LW9lLXNlbGZ0ZXN0LnBhdGNoCmluZGV4IGU4ZWI4MGI0ZWMuLmNlYTlmM2JmZGMgMTAw
NjQ0Ci0tLSBhL21ldGEvcmVjaXBlcy1kZXZ0b29scy9ydXN0L2ZpbGVzL3J1c3Qtb2Utc2VsZnRl
c3QucGF0Y2gKKysrIGIvbWV0YS9yZWNpcGVzLWRldnRvb2xzL3J1c3QvcmVjaXBlcy1kZXZ0b29s
cy9ydXN0L3J1c3Qtc291cmNlLTEuMTAwLjAvcnVzdC1vZS1zZWxmdGVzdC5wYXRjaApAQCAtMSwz
ICsxLDggQEAKK0Zyb20gM2FlOTgyMmY2MTQyMDI4OTlhMWM1Nzk5YjUzMDlmMDY0NWQ5ODBkYyBN
b24gU2VwIDE3IDAwOjAwOjAwIDIwMDEKK0Zyb206IFlhc2ggU2hpbmRlIDxZYXNoLlNoaW5kZUB3
aW5kcml2ZXIuY29tPgorRGF0ZTogVGh1LCA4IEF1ZyAyMDI0IDAzOjAwOjMzIC0wNzAwCitTdWJq
ZWN0OiBbUEFUQ0hdIG9lcWEvc2VsZnRlc3Q6IEFkZCBydXN0IHNlbGZ0ZXN0cworCiBBZGQgIltp
Z25vcmVdIiB0YWdzIHRvIHRoZSBmYWlsaW5nIHVuaXQgdGVzdHMgdG8KIGlnbm9yZSB0aGVtIGR1
cmluZyBydXN0IG9lLXNlbGZ0ZXN0LgogCkBAIC04LDIyICsxMyw4OSBAQCBTaWduZWQtb2ZmLWJ5
OiBZYXNoIFNoaW5kZSA8WWFzaC5TaGluZGVAd2luZHJpdmVyLmNvbT4KIFNpZ25lZC1vZmYtYnk6
IFBldGVyIFRhdHJhaSA8UGV0ZXIuVGF0cmFpQHNpZW1lbnMuY29tPgogU2lnbmVkLW9mZi1ieTog
RGVlcGVzaCBWYXJhdGhhcmFqYW4gPERlZXBlc2guVmFyYXRoYXJhamFuQHdpbmRyaXZlci5jb20+
CiAtLS0KKyBjb21waWxlci9ydXN0Yy9zcmMvbWFpbi5ycyAgICAgICAgICAgICAgICAgICAgICAg
ICAgICAgIHwgMyArKysKKyBjb21waWxlci9ydXN0Y19kYXRhX3N0cnVjdHVyZXMvc3JjL3RhZ2dl
ZF9wdHIvdGVzdHMucnMgIHwgMSArCisgY29tcGlsZXIvcnVzdGNfZGF0YV9zdHJ1Y3R1cmVzL3Ny
Yy92ZWNfY2FjaGUvdGVzdHMucnMgICB8IDEgKworIGNvbXBpbGVyL3J1c3RjX2Vycm9ycy9zcmMv
bWFya2Rvd24vdGVzdHMvdGVybS5ycyAgICAgICAgfCAxICsKKyBjb21waWxlci9ydXN0Y19pbnRl
cmZhY2Uvc3JjL3Rlc3RzLnJzICAgICAgICAgICAgICAgICAgIHwgNCArKysrCisgbGlicmFyeS9h
bGxvY3Rlc3RzL3Rlc3RzL3NvcnQvdGVzdHMucnMgICAgICAgICAgICAgICAgICB8IDIgKysKKyBs
aWJyYXJ5L2NvcmV0ZXN0cy9iZW5jaGVzL251bS9pbnRfbG9nL21vZC5ycyAgICAgICAgICAgIHwg
MSArCisgbGlicmFyeS9zdGQvdGVzdHMvc3luYy9tdXRleC5ycyAgICAgICAgICAgICAgICAgICAg
ICAgICB8IDIgKysKKyBsaWJyYXJ5L3N0ZC90ZXN0cy9zeW5jL3J3bG9jay5ycyAgICAgICAgICAg
ICAgICAgICAgICAgIHwgNyArKysrKysrCisgbGlicmFyeS9zdGQvdGVzdHMvdGhyZWFkX2xvY2Fs
L3Rlc3RzLnJzICAgICAgICAgICAgICAgICB8IDEgKworIGxpYnJhcnkvc3RkX2RldGVjdC9zcmMv
ZGV0ZWN0L29zL2xpbnV4L2FhcmNoNjQvdGVzdHMucnMgfCAzICsrKworIGxpYnJhcnkvdGVzdC9z
cmMvdGVzdHMucnMgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgfCAxICsKKyB0ZXN0cy91
aS9hYmkvcnVzdC1jb2xkLXdvcmtzLXdpdGgtcnVzdGljLWFyZ3MucnMgICAgICAgIHwgMSArCisg
dGVzdHMvdWkvYy12YXJpYWRpYy9zYW1lLXByb2dyYW0tbXVsdGlwbGUtYWJpcy1hcm0ucnMgICB8
IDEgKworIHRlc3RzL3VpL2xpbmtpbmcvZXhlY3V0YWJsZS1uby1tYW5nbGUtc3RyaXAucnMgICAg
ICAgICAgfCAyICsrCisgdGVzdHMvdWkvbm9fc3RkL3NpbXBsZS1ydW5zLnJzICAgICAgICAgICAg
ICAgICAgICAgICAgICB8IDEgKworIDE2IGZpbGVzIGNoYW5nZWQsIDMyIGluc2VydGlvbnMoKykK
KworZGlmZiAtLWdpdCBhL2NvbXBpbGVyL3J1c3RjL3NyYy9tYWluLnJzIGIvY29tcGlsZXIvcnVz
dGMvc3JjL21haW4ucnMKK2luZGV4IDE3Zjc2OGY2ZGMuLmRlZjhiZjQ0OTQgMTAwNjQ0CistLS0g
YS9jb21waWxlci9ydXN0Yy9zcmMvbWFpbi5ycworKysrIGIvY29tcGlsZXIvcnVzdGMvc3JjL21h
aW4ucnMKK0BAIC0zLDYgKzMsNyBAQAorIC8vIFNldmVyYWwgY3JhdGVzIGFyZSBkZXBlbmRlZCB1
cG9uIGJ1dCB1bnVzZWQgc28gdGhhdCB0aGV5IGFyZSBwcmVzZW50IGluIHRoZSBzeXNyb290Cisg
IyFbZXhwZWN0KHVudXNlZF9jcmF0ZV9kZXBlbmRlbmNpZXMpXQorIAorKyNbYWxsb3codW51c2Vk
X2ltcG9ydHMpXQorIHVzZSBzdGQ6OnByb2Nlc3M6OkV4aXRDb2RlOworIAorIC8vIEEgbm90ZSBh
Ym91dCBqZW1hbGxvYzogcnVzdGMgdXNlcyBqZW1hbGxvYyB3aGVuIGJ1aWx0IGZvciBDSSBhbmQK
K0BAIC0zMyw4ICszNCwxMCBAQCB1c2Ugc3RkOjpwcm9jZXNzOjpFeGl0Q29kZTsKKyAvLyB0byBj
b21wYXJlIHRoZWlyIHBlcmZvcm1hbmNlLCBzZWUKKyAvLyBodHRwczovL2dpdGh1Yi5jb20vcnVz
dC1sYW5nL3J1c3QvY29tbWl0L2I5MGNmYzg4N2MzMWMzZTdhOWU2ZDQ2MmUyNDY0ZGIxZmU1MDYx
NzUjZGlmZi00MzkxNDcyNGFmNmU0NjRjMWRhMjE3MWU0YTliNmM3ZTYwN2Q1YmMxMjAzZmE5NWMw
YWI4NWJlNDEyMjYwNWVmCisgLy8gZm9yIGFuIGV4YW1wbGUgb2YgaG93IHRvIGRvIHNvLgorKyNb
Y2ZnKG5vdCh0ZXN0KSldCisgcnVzdGNfZHJpdmVyOjpvdmVycmlkZV9jX2FsbG9jYXRvcl9pbl9i
aW5hcnkhKCk7CisgCisrI1tjZmcobm90KHRlc3QpKV0KKyBmbiBtYWluKCkgLT4gRXhpdENvZGUg
eworICAgICBydXN0Y19kcml2ZXI6Om1haW4oKQorIH0KK2RpZmYgLS1naXQgYS9jb21waWxlci9y
dXN0Y19kYXRhX3N0cnVjdHVyZXMvc3JjL3RhZ2dlZF9wdHIvdGVzdHMucnMgYi9jb21waWxlci9y
dXN0Y19kYXRhX3N0cnVjdHVyZXMvc3JjL3RhZ2dlZF9wdHIvdGVzdHMucnMKK2luZGV4IGUzYmJj
ZTNlNDIuLmU1M2I0NzZjM2UgMTAwNjQ0CistLS0gYS9jb21waWxlci9ydXN0Y19kYXRhX3N0cnVj
dHVyZXMvc3JjL3RhZ2dlZF9wdHIvdGVzdHMucnMKKysrKyBiL2NvbXBpbGVyL3J1c3RjX2RhdGFf
c3RydWN0dXJlcy9zcmMvdGFnZ2VkX3B0ci90ZXN0cy5ycworQEAgLTQzLDYgKzQzLDcgQEAgaW1w
bCBTdGFibGVIYXNoIGZvciBUYWcyIHsKKyB9CisgCisgI1t0ZXN0XQorKyNbaWdub3JlXQorIGZu
IHNtb2tlKCkgeworICAgICBsZXQgdmFsdWUgPSAxMnUzMjsKKyAgICAgbGV0IHJlZmVyZW5jZSA9
ICZ2YWx1ZTsKK2RpZmYgLS1naXQgYS9jb21waWxlci9ydXN0Y19kYXRhX3N0cnVjdHVyZXMvc3Jj
L3ZlY19jYWNoZS90ZXN0cy5ycyBiL2NvbXBpbGVyL3J1c3RjX2RhdGFfc3RydWN0dXJlcy9zcmMv
dmVjX2NhY2hlL3Rlc3RzLnJzCitpbmRleCBmMTI5MzdhZDU2Li42OGM0ODU1YmE3IDEwMDY0NAor
LS0tIGEvY29tcGlsZXIvcnVzdGNfZGF0YV9zdHJ1Y3R1cmVzL3NyYy92ZWNfY2FjaGUvdGVzdHMu
cnMKKysrKyBiL2NvbXBpbGVyL3J1c3RjX2RhdGFfc3RydWN0dXJlcy9zcmMvdmVjX2NhY2hlL3Rl
c3RzLnJzCitAQCAtNTMsNiArNTMsNyBAQCBmbiB2ZWNfY2FjaGVfaW5zZXJ0X2FuZF9jaGVjaygp
IHsKKyB9CisgCisgI1t0ZXN0XQorKyNbaWdub3JlXQorIGZuIHNwYXJzZV9pbnNlcnRzKCkgewor
ICAgICBsZXQgY2FjaGU6IFZlY0NhY2hlPHUzMiwgdTgsIHUzMj4gPSBWZWNDYWNoZTo6ZGVmYXVs
dCgpOworICAgICBsZXQgZW5kID0gaWYgY2ZnISh0YXJnZXRfcG9pbnRlcl93aWR0aCA9ICI2NCIp
ICYmIGNmZyEodGFyZ2V0X29zID0gImxpbnV4IikgewogZGlmZiAtLWdpdCBhL2NvbXBpbGVyL3J1
c3RjX2Vycm9ycy9zcmMvbWFya2Rvd24vdGVzdHMvdGVybS5ycyBiL2NvbXBpbGVyL3J1c3RjX2Vy
cm9ycy9zcmMvbWFya2Rvd24vdGVzdHMvdGVybS5ycworaW5kZXggZDRjYmI4YzIxNC4uNDk4MWQy
ZmZhNyAxMDA2NDQKIC0tLSBhL2NvbXBpbGVyL3J1c3RjX2Vycm9ycy9zcmMvbWFya2Rvd24vdGVz
dHMvdGVybS5ycwogKysrIGIvY29tcGlsZXIvcnVzdGNfZXJyb3JzL3NyYy9tYXJrZG93bi90ZXN0
cy90ZXJtLnJzCiBAQCAtNjAsNiArNjAsNyBAQCBmbiB0ZXN0X3dyYXBwaW5nX3dyaXRlKCkgewog
IH0KLQorIAogICNbdGVzdF0KICsjW2lnbm9yZV0KICBmbiB0ZXN0X291dHB1dCgpIHsKICAgICAg
Ly8gQ2FwdHVyZSBgLS1ibGVzc2Agd2hlbiBydW4gdmlhIC4veAogICAgICBsZXQgYmxlc3MgPSBz
dGQ6OmVudjo6dmFyX29zKCJSVVNUQ19CTEVTUyIpLmlzX3NvbWVfYW5kKHx2fCB2ICE9ICIwIik7
CiBkaWZmIC0tZ2l0IGEvY29tcGlsZXIvcnVzdGNfaW50ZXJmYWNlL3NyYy90ZXN0cy5ycyBiL2Nv
bXBpbGVyL3J1c3RjX2ludGVyZmFjZS9zcmMvdGVzdHMucnMKK2luZGV4IDBkNTg0YmU0YWQuLmY4
NTE5MjdkYzMgMTAwNjQ0CiAtLS0gYS9jb21waWxlci9ydXN0Y19pbnRlcmZhY2Uvc3JjL3Rlc3Rz
LnJzCiArKysgYi9jb21waWxlci9ydXN0Y19pbnRlcmZhY2Uvc3JjL3Rlc3RzLnJzCiBAQCAtMTQ0
LDYgKzE0NCw3IEBAIGZuIGFzc2VydF9ub25fY3JhdGVfaGFzaF9kaWZmZXJlbnQoeDogJk9wdGlv
bnMsIHk6ICZPcHRpb25zKSB7Ci0KKyAKICAvLyBXaGVuIHRoZSB1c2VyIHN1cHBsaWVzIC0tdGVz
dCB3ZSBzaG91bGQgaW1wbGljaXRseSBzdXBwbHkgLS1jZmcgdGVzdAogICNbdGVzdF0KICsjW2ln
bm9yZV0KQEAgLTMxLDcgKzEwMyw3IEBAIGRpZmYgLS1naXQgYS9jb21waWxlci9ydXN0Y19pbnRl
cmZhY2Uvc3JjL3Rlc3RzLnJzIGIvY29tcGlsZXIvcnVzdGNfaW50ZXJmYWNlL3NyCiAgICAgIHNl
c3NfYW5kX2NmZygmWyItLXRlc3QiXSwgfF9zZXNzLCBjZmd8IHsKICAgICAgICAgIGFzc2VydCEo
Y2ZnLmNvbnRhaW5zKCYoc3ltOjp0ZXN0LCBOb25lKSkpOwogQEAgLTE1Miw2ICsxNTMsNyBAQCBm
biB0ZXN0X3N3aXRjaF9pbXBsaWVzX2NmZ190ZXN0KCkgewotCisgCiAgLy8gV2hlbiB0aGUgdXNl
ciBzdXBwbGllcyAtLXRlc3QgYW5kIC0tY2ZnIHRlc3QsIGRvbid0IGltcGxpY2l0bHkgYWRkIGFu
b3RoZXIgLS1jZmcgdGVzdAogICNbdGVzdF0KICsjW2lnbm9yZV0KQEAgLTQwLDE3ICsxMTIsNzYg
QEAgZGlmZiAtLWdpdCBhL2NvbXBpbGVyL3J1c3RjX2ludGVyZmFjZS9zcmMvdGVzdHMucnMgYi9j
b21waWxlci9ydXN0Y19pbnRlcmZhY2Uvc3IKICAgICAgICAgIGxldCBtdXQgdGVzdF9pdGVtcyA9
IGNmZy5pdGVyKCkuZmlsdGVyKHwmJihuYW1lLCBfKXwgbmFtZSA9PSBzeW06OnRlc3QpOwogQEAg
LTE2MSw2ICsxNjMsNyBAQCBmbiB0ZXN0X3N3aXRjaF9pbXBsaWVzX2NmZ190ZXN0X3VubGVzc19j
ZmdfdGVzdCgpIHsKICB9Ci0KKyAKICAjW3Rlc3RdCiArI1tpZ25vcmVdCiAgZm4gdGVzdF9jYW5f
cHJpbnRfd2FybmluZ3MoKSB7CiAgICAgIHNlc3NfYW5kX2NmZygmWyItQXdhcm5pbmdzIl0sIHxz
ZXNzLCBfY2ZnfCB7CiAgICAgICAgICBhc3NlcnQhKCFzZXNzLmRjeCgpLmNhbl9lbWl0X3dhcm5p
bmdzKCkpOworQEAgLTE3OSw2ICsxODIsNyBAQCBmbiB0ZXN0X2Nhbl9wcmludF93YXJuaW5ncygp
IHsKKyAvLyBzdG9yaW5nIHRoZSBhYnNvbHV0ZSBjd2QgdGhlcmUgaW52YWxpZGF0ZXMgdGhlIGlu
Y3JlbWVudGFsIGNhY2hlIGFjcm9zcyBidWlsZAorIC8vIGRpcmVjdG9yaWVzIChzZWUgIzEzMjEz
MikuIEl0IG11c3QgaW5zdGVhZCBiZSBhcHBsaWVkIHZpYSBgZmlsZV9wYXRoX21hcHBpbmdgLgor
ICNbdGVzdF0KKysjW2lnbm9yZV0KKyBmbiB0ZXN0X3JlbWFwX2N3ZF9wcmVmaXhfbm90X2luX3Jl
bWFwX3BhdGhfcHJlZml4KCkgeworICAgICBzZXNzX2FuZF9jZmcoCisgICAgICAgICAmWyItLXJl
bWFwLXBhdGgtcHJlZml4PS9leHBsaWNpdD1tYXBwZWQiLCAiLVpyZW1hcC1jd2QtcHJlZml4PWN3
ZC1tYXBwZWQiXSwKK2RpZmYgLS1naXQgYS9saWJyYXJ5L2FsbG9jdGVzdHMvdGVzdHMvc29ydC90
ZXN0cy5ycyBiL2xpYnJhcnkvYWxsb2N0ZXN0cy90ZXN0cy9zb3J0L3Rlc3RzLnJzCitpbmRleCBl
YzRjNGZhNjE5Li41MDc0MGZhMjBhIDEwMDY0NAorLS0tIGEvbGlicmFyeS9hbGxvY3Rlc3RzL3Rl
c3RzL3NvcnQvdGVzdHMucnMKKysrKyBiL2xpYnJhcnkvYWxsb2N0ZXN0cy90ZXN0cy9zb3J0L3Rl
c3RzLnJzCitAQCAtOTI5LDEyICs5MjksMTQgQEAgZ2VuX3NvcnRfdGVzdF9mbnNfd2l0aF9kZWZh
dWx0X3BhdHRlcm5zXzNfdHkhKAorIG1hY3JvX3J1bGVzISBpbnN0YW50aWF0ZV9zb3J0X3Rlc3Rf
aW5uZXIgeworICAgICAoJHNvcnRfaW1wbDp0eSwgbWlyaV95ZXMsICR0ZXN0X2ZuX25hbWU6aWRl
bnQpID0+IHsKKyAgICAgICAgICNbdGVzdF0KKysgICAgICAgICNbaWdub3JlXQorICAgICAgICAg
Zm4gJHRlc3RfZm5fbmFtZSgpIHsKKyAgICAgICAgICAgICAkY3JhdGU6OnNvcnQ6OnRlc3RzOjok
dGVzdF9mbl9uYW1lOjo8JHNvcnRfaW1wbD4oKTsKKyAgICAgICAgIH0KKyAgICAgfTsKKyAgICAg
KCRzb3J0X2ltcGw6dHksIG1pcmlfbm8sICR0ZXN0X2ZuX25hbWU6aWRlbnQpID0+IHsKKyAgICAg
ICAgICNbdGVzdF0KKysgICAgICAgICNbaWdub3JlXQorICAgICAgICAgI1tjZmdfYXR0cihtaXJp
LCBpZ25vcmUpXQorICAgICAgICAgZm4gJHRlc3RfZm5fbmFtZSgpIHsKKyAgICAgICAgICAgICAk
Y3JhdGU6OnNvcnQ6OnRlc3RzOjokdGVzdF9mbl9uYW1lOjo8JHNvcnRfaW1wbD4oKTsKK2RpZmYg
LS1naXQgYS9saWJyYXJ5L2NvcmV0ZXN0cy9iZW5jaGVzL251bS9pbnRfbG9nL21vZC5ycyBiL2xp
YnJhcnkvY29yZXRlc3RzL2JlbmNoZXMvbnVtL2ludF9sb2cvbW9kLnJzCitpbmRleCAxNzFkN2Uz
MWNkLi4yMGY2NTc2ZDQxIDEwMDY0NAorLS0tIGEvbGlicmFyeS9jb3JldGVzdHMvYmVuY2hlcy9u
dW0vaW50X2xvZy9tb2QucnMKKysrKyBiL2xpYnJhcnkvY29yZXRlc3RzL2JlbmNoZXMvbnVtL2lu
dF9sb2cvbW9kLnJzCitAQCAtOTgsNiArOTgsNyBAQCBtYWNyb19ydWxlcyEgaW50X2xvZ19iZW5j
aCB7CisgICAgICAgICB9CisgCisgICAgICAgICAjW2JlbmNoXQorKyAgICAgICAgI1tpZ25vcmVd
CisgICAgICAgICBmbiAkZ2VvbWV0cmljKGJlbmNoOiAmbXV0IEJlbmNoZXIpIHsKKyAgICAgICAg
ICAgICBsZXQgYmFzZXM6IFskdDsgMTZdID0gWzIsIDMsIDQsIDUsIDcsIDgsIDksIDE1LCAxNiwg
MTcsIDMxLCAzMiwgMzMsIDYzLCA2NCwgNjVdOworICAgICAgICAgICAgIGxldCBiYXNlX2FuZF9u
dW1iZXJzOiBWZWM8KCR0LCBWZWM8JHQ+KT4gPSBiYXNlcworZGlmZiAtLWdpdCBhL2xpYnJhcnkv
c3RkL3Rlc3RzL3N5bmMvbXV0ZXgucnMgYi9saWJyYXJ5L3N0ZC90ZXN0cy9zeW5jL211dGV4LnJz
CitpbmRleCA3NWE2YmY2NDYwLi40ZDU1NWRmMTdlIDEwMDY0NAorLS0tIGEvbGlicmFyeS9zdGQv
dGVzdHMvc3luYy9tdXRleC5ycworKysrIGIvbGlicmFyeS9zdGQvdGVzdHMvc3luYy9tdXRleC5y
cworQEAgLTQ0MCw2ICs0NDAsNyBAQCBmbiB0ZXN0X211dGV4X2FyY19wb2lzb24oKSB7CisgCisg
I1t0ZXN0XQorICNbY2ZnX2F0dHIobm90KHBhbmljID0gInVud2luZCIpLCBpZ25vcmUgPSAidGVz
dCByZXF1aXJlcyB1bndpbmRpbmcgc3VwcG9ydCIpXQorKyNbaWdub3JlXQorIGZuIHRlc3RfbXV0
ZXhfYXJjX3BvaXNvbl9tYXBwZWQoKSB7CisgICAgIGxldCBhcmMgPSBBcmM6Om5ldyhNdXRleDo6
bmV3KDEpKTsKKyAgICAgYXNzZXJ0ISghYXJjLmlzX3BvaXNvbmVkKCkpOworQEAgLTQ1Niw2ICs0
NTcsNyBAQCBmbiB0ZXN0X211dGV4X2FyY19wb2lzb25fbWFwcGVkKCkgeworIAorICNbdGVzdF0K
KyAjW2NmZ19hdHRyKG5vdChwYW5pYyA9ICJ1bndpbmQiKSwgaWdub3JlID0gInRlc3QgcmVxdWly
ZXMgdW53aW5kaW5nIHN1cHBvcnQiKV0KKysjW2lnbm9yZV0KKyBmbiBwYW5pY193aGlsZV9tYXBw
aW5nX3VubG9ja2VkX3BvaXNvbigpIHsKKyAgICAgbGV0IGxvY2sgPSBNdXRleDo6bmV3KCgpKTsK
KyAKIGRpZmYgLS1naXQgYS9saWJyYXJ5L3N0ZC90ZXN0cy9zeW5jL3J3bG9jay5ycyBiL2xpYnJh
cnkvc3RkL3Rlc3RzL3N5bmMvcndsb2NrLnJzCi1pbmRleCAxYTlkM2QzZjEyZi4uMGE5Y2ZjNDg4
MDYgMTAwNjQ0CitpbmRleCAzMTE4NjZkYWI0Li44MDVhNTE3MWExIDEwMDY0NAogLS0tIGEvbGli
cmFyeS9zdGQvdGVzdHMvc3luYy9yd2xvY2sucnMKICsrKyBiL2xpYnJhcnkvc3RkL3Rlc3RzL3N5
bmMvcndsb2NrLnJzCi1AQCAtNjA1LDYgKzYwNSw3IEBACitAQCAtNjA1LDYgKzYwNSw3IEBAIGZu
IHRlc3RfcmVwbGFjZV9wb2lzb24oKSB7CiAgCiAgI1t0ZXN0XQogICNbY2ZnX2F0dHIobm90KHBh
bmljID0gInVud2luZCIpLCBpZ25vcmUgPSAidGVzdCByZXF1aXJlcyB1bndpbmRpbmcgc3VwcG9y
dCIpXQpAQCAtNTgsNyArMTg5LDcgQEAgaW5kZXggMWE5ZDNkM2YxMmYuLjBhOWNmYzQ4ODA2IDEw
MDY0NAogIGZuIHRlc3RfcndfYXJjX3BvaXNvbl93cigpIHsKICAgICAgbGV0IGFyYyA9IEFyYzo6
bmV3KFJ3TG9jazo6bmV3KDEpKTsKICAgICAgbGV0IGFyYzIgPSBhcmMuY2xvbmUoKTsKLUBAIC02
MTgsNiArNjE5LDcgQEAKK0BAIC02MTgsNiArNjE5LDcgQEAgZm4gdGVzdF9yd19hcmNfcG9pc29u
X3dyKCkgewogIAogICNbdGVzdF0KICAjW2NmZ19hdHRyKG5vdChwYW5pYyA9ICJ1bndpbmQiKSwg
aWdub3JlID0gInRlc3QgcmVxdWlyZXMgdW53aW5kaW5nIHN1cHBvcnQiKV0KQEAgLTY2LDcgKzE5
Nyw3IEBAIGluZGV4IDFhOWQzZDNmMTJmLi4wYTljZmM0ODgwNiAxMDA2NDQKICBmbiB0ZXN0X3J3
X2FyY19wb2lzb25fbWFwcGVkX3dfcigpIHsKICAgICAgbGV0IGFyYyA9IEFyYzo6bmV3KFJ3TG9j
azo6bmV3KDEpKTsKICAgICAgbGV0IGFyYzIgPSBhcmMuY2xvbmUoKTsKLUBAIC02MzIsNiArNjM0
LDcgQEAKK0BAIC02MzIsNiArNjM0LDcgQEAgZm4gdGVzdF9yd19hcmNfcG9pc29uX21hcHBlZF93
X3IoKSB7CiAgCiAgI1t0ZXN0XQogICNbY2ZnX2F0dHIobm90KHBhbmljID0gInVud2luZCIpLCBp
Z25vcmUgPSAidGVzdCByZXF1aXJlcyB1bndpbmRpbmcgc3VwcG9ydCIpXQpAQCAtNzQsNyArMjA1
LDcgQEAgaW5kZXggMWE5ZDNkM2YxMmYuLjBhOWNmYzQ4ODA2IDEwMDY0NAogIGZuIHRlc3Rfcndf
YXJjX3BvaXNvbl93dygpIHsKICAgICAgbGV0IGFyYyA9IEFyYzo6bmV3KFJ3TG9jazo6bmV3KDEp
KTsKICAgICAgYXNzZXJ0ISghYXJjLmlzX3BvaXNvbmVkKCkpOwotQEAgLTY0Niw2ICs2NDksNyBA
QAorQEAgLTY0Niw2ICs2NDksNyBAQCBmbiB0ZXN0X3J3X2FyY19wb2lzb25fd3coKSB7CiAgfQog
IAogICNbdGVzdF0KQEAgLTgyLDcgKzIxMyw3IEBAIGluZGV4IDFhOWQzZDNmMTJmLi4wYTljZmM0
ODgwNiAxMDA2NDQKICAjW2NmZ19hdHRyKG5vdChwYW5pYyA9ICJ1bndpbmQiKSwgaWdub3JlID0g
InRlc3QgcmVxdWlyZXMgdW53aW5kaW5nIHN1cHBvcnQiKV0KICBmbiB0ZXN0X3J3X2FyY19wb2lz
b25fbWFwcGVkX3dfdygpIHsKICAgICAgbGV0IGFyYyA9IEFyYzo6bmV3KFJ3TG9jazo6bmV3KDEp
KTsKLUBAIC02NjIsNiArNjY2LDcgQEAKK0BAIC02NjIsNiArNjY2LDcgQEAgZm4gdGVzdF9yd19h
cmNfcG9pc29uX21hcHBlZF93X3coKSB7CiAgCiAgI1t0ZXN0XQogICNbY2ZnX2F0dHIobm90KHBh
bmljID0gInVud2luZCIpLCBpZ25vcmUgPSAidGVzdCByZXF1aXJlcyB1bndpbmRpbmcgc3VwcG9y
dCIpXQpAQCAtOTAsNyArMjIxLDcgQEAgaW5kZXggMWE5ZDNkM2YxMmYuLjBhOWNmYzQ4ODA2IDEw
MDY0NAogIGZuIHRlc3RfcndfYXJjX25vX3BvaXNvbl9ycigpIHsKICAgICAgbGV0IGFyYyA9IEFy
Yzo6bmV3KFJ3TG9jazo6bmV3KDEpKTsKICAgICAgbGV0IGFyYzIgPSBhcmMuY2xvbmUoKTsKLUBA
IC02OTEsNiArNjk2LDcgQEAKK0BAIC02OTEsNiArNjk2LDcgQEAgZm4gdGVzdF9yd19hcmNfbm9f
cG9pc29uX21hcHBlZF9yX3IoKSB7CiAgCiAgI1t0ZXN0XQogICNbY2ZnX2F0dHIobm90KHBhbmlj
ID0gInVud2luZCIpLCBpZ25vcmUgPSAidGVzdCByZXF1aXJlcyB1bndpbmRpbmcgc3VwcG9ydCIp
XQpAQCAtOTgsNyArMjI5LDcgQEAgaW5kZXggMWE5ZDNkM2YxMmYuLjBhOWNmYzQ4ODA2IDEwMDY0
NAogIGZuIHRlc3RfcndfYXJjX25vX3BvaXNvbl9ydygpIHsKICAgICAgbGV0IGFyYyA9IEFyYzo6
bmV3KFJ3TG9jazo6bmV3KDEpKTsKICAgICAgbGV0IGFyYzIgPSBhcmMuY2xvbmUoKTsKLUBAIC03
OTQsNiArODAwLDcgQEAKK0BAIC03OTQsNiArODAwLDcgQEAgZm4gcGFuaWNfd2hpbGVfbWFwcGlu
Z19yZWFkX3VubG9ja2VkX25vX3BvaXNvbigpIHsKICAKICAjW3Rlc3RdCiAgI1tjZmdfYXR0cihu
b3QocGFuaWMgPSAidW53aW5kIiksIGlnbm9yZSA9ICJ0ZXN0IHJlcXVpcmVzIHVud2luZGluZyBz
dXBwb3J0IildCkBAIC0xMDYsMTA1ICsyMzcsNjAgQEAgaW5kZXggMWE5ZDNkM2YxMmYuLjBhOWNm
YzQ4ODA2IDEwMDY0NAogIGZuIHBhbmljX3doaWxlX21hcHBpbmdfd3JpdGVfdW5sb2NrZWRfcG9p
c29uKCkgewogICAgICBsZXQgbG9jayA9IFJ3TG9jazo6bmV3KCgpKTsKICAKLWRpZmYgLS1naXQg
YS9saWJyYXJ5L3Rlc3Qvc3JjL3Rlc3RzLnJzIGIvbGlicmFyeS90ZXN0L3NyYy90ZXN0cy5ycwot
LS0tIGEvbGlicmFyeS90ZXN0L3NyYy90ZXN0cy5ycwotKysrIGIvbGlicmFyeS90ZXN0L3NyYy90
ZXN0cy5ycwotQEAgLTQxNCw2ICs0MTQsNyBAQAotIH0KLQorZGlmZiAtLWdpdCBhL2xpYnJhcnkv
c3RkL3Rlc3RzL3RocmVhZF9sb2NhbC90ZXN0cy5ycyBiL2xpYnJhcnkvc3RkL3Rlc3RzL3RocmVh
ZF9sb2NhbC90ZXN0cy5ycworaW5kZXggZGY5Yjk5ZWYwYS4uYTQyODY1MmQ2ZSAxMDA2NDQKKy0t
LSBhL2xpYnJhcnkvc3RkL3Rlc3RzL3RocmVhZF9sb2NhbC90ZXN0cy5ycworKysrIGIvbGlicmFy
eS9zdGQvdGVzdHMvdGhyZWFkX2xvY2FsL3Rlc3RzLnJzCitAQCAtMzcwLDYgKzM3MCw3IEBAIGZu
IGpvaW5fb3JkZXJzX2FmdGVyX3Rsc19kZXN0cnVjdG9ycygpIHsKKyAvLyAqKiBtdXNsOiBodHRw
czovL2dpdGh1Yi5jb20va3Jhai9tdXNsL2Jsb2IvMTg4MDM1OWI1NGZmN2RkOWY1MDE2MDAyYmZk
YWU0YjEzNjAwN2RkZS9zcmMvdGhyZWFkL3B0aHJlYWRfa2V5X2NyZWF0ZS5jI0w4NworICNbY2Zn
KHRhcmdldF90aHJlYWRfbG9jYWwpXQogICNbdGVzdF0KICsjW2lnbm9yZV0KLSBmbiB0ZXN0X3Rp
bWVfb3B0aW9uc190aHJlc2hvbGQoKSB7Ci0gICAgIGxldCB1bml0ID0gVGltZVRocmVzaG9sZDo6
bmV3KER1cmF0aW9uOjpmcm9tX21pbGxpcyg1MCksIER1cmF0aW9uOjpmcm9tX21pbGxpcygxMDAp
KTsKLSAgICAgbGV0IGludGVncmF0aW9uID0gVGltZVRocmVzaG9sZDo6bmV3KER1cmF0aW9uOjpm
cm9tX21pbGxpcyg1MDApLCBEdXJhdGlvbjo6ZnJvbV9taWxsaXMoMTAwMCkpOwotZGlmZiAtLWdp
dCBhL2xpYnJhcnkvc3RkL3Rlc3RzL3N5bmMvbXV0ZXgucnMgYi9saWJyYXJ5L3N0ZC90ZXN0cy9z
eW5jL211dGV4LnJzCi0tLS0gYS9saWJyYXJ5L3N0ZC90ZXN0cy9zeW5jL211dGV4LnJzCi0rKysg
Yi9saWJyYXJ5L3N0ZC90ZXN0cy9zeW5jL211dGV4LnJzCi1AQCAtNDQwLDYgKzQ0MCw3IEBACisg
Zm4gdGhyZWFkX2N1cnJlbnRfaW5fZHRvcigpIHsKKyAgICAgdXNlIHN0ZDo6dGhyZWFkOjpCdWls
ZGVyOwogIAotICNbdGVzdF0KLSAjW2NmZ19hdHRyKG5vdChwYW5pYyA9ICJ1bndpbmQiKSwgaWdu
b3JlID0gInRlc3QgcmVxdWlyZXMgdW53aW5kaW5nIHN1cHBvcnQiKV0KLSsjW2lnbm9yZV0KLSBm
biB0ZXN0X211dGV4X2FyY19wb2lzb25fbWFwcGVkKCkgewotICAgICBsZXQgYXJjID0gQXJjOjpu
ZXcoTXV0ZXg6Om5ldygxKSk7Ci0gICAgIGFzc2VydCEoIWFyYy5pc19wb2lzb25lZCgpKTsKLUBA
IC00NTYsNiArNDU3LDcgQEAKK2RpZmYgLS1naXQgYS9saWJyYXJ5L3N0ZF9kZXRlY3Qvc3JjL2Rl
dGVjdC9vcy9saW51eC9hYXJjaDY0L3Rlc3RzLnJzIGIvbGlicmFyeS9zdGRfZGV0ZWN0L3NyYy9k
ZXRlY3Qvb3MvbGludXgvYWFyY2g2NC90ZXN0cy5ycworaW5kZXggNGQ3YzlhNDE5ZC4uZDNjZWFh
ZjhmNyAxMDA2NDQKKy0tLSBhL2xpYnJhcnkvc3RkX2RldGVjdC9zcmMvZGV0ZWN0L29zL2xpbnV4
L2FhcmNoNjQvdGVzdHMucnMKKysrKyBiL2xpYnJhcnkvc3RkX2RldGVjdC9zcmMvZGV0ZWN0L29z
L2xpbnV4L2FhcmNoNjQvdGVzdHMucnMKK0BAIC0yMyw2ICsyMyw3IEBAIGZuIGJhc2VsaW5lX2h3
Y2FwcygpIC0+IEF0SHdjYXAgeworIH0KICAKICAjW3Rlc3RdCi0gI1tjZmdfYXR0cihub3QocGFu
aWMgPSAidW53aW5kIiksIGlnbm9yZSA9ICJ0ZXN0IHJlcXVpcmVzIHVud2luZGluZyBzdXBwb3J0
IildCiArI1tpZ25vcmVdCi0gZm4gcGFuaWNfd2hpbGVfbWFwcGluZ191bmxvY2tlZF9wb2lzb24o
KSB7Ci0gICAgIGxldCBsb2NrID0gTXV0ZXg6Om5ldygoKSk7Ci0KLWRpZmYgLS1naXQgYS9saWJy
YXJ5L2NvcmV0ZXN0cy9iZW5jaGVzL251bS9pbnRfbG9nL21vZC5ycyBiL2xpYnJhcnkvY29yZXRl
c3RzL2JlbmNoZXMvbnVtL2ludF9sb2cvbW9kLnJzCi1pbmRleCAzODA3Y2Q1ZDc2Yy4uMDE4YzVj
MDQ0NTYgMTAwNjQ0Ci0tLS0gYS9saWJyYXJ5L2NvcmV0ZXN0cy9iZW5jaGVzL251bS9pbnRfbG9n
L21vZC5ycwotKysrIGIvbGlicmFyeS9jb3JldGVzdHMvYmVuY2hlcy9udW0vaW50X2xvZy9tb2Qu
cnMKLUBAIC05OCw2ICs5OCw3IEBAIGZuICRyYW5kb21fc21hbGwoYmVuY2g6ICZtdXQgQmVuY2hl
cikgewotICAgICAgICAgfQotCi0gICAgICAgICAjW2JlbmNoXQotKyAgICAgICAgI1tpZ25vcmVd
Ci0gICAgICAgICBmbiAkZ2VvbWV0cmljKGJlbmNoOiAmbXV0IEJlbmNoZXIpIHsKLSAgICAgICAg
ICAgICBsZXQgYmFzZXM6IFskdDsgMTZdID0gWzIsIDMsIDQsIDUsIDcsIDgsIDksIDE1LCAxNiwg
MTcsIDMxLCAzMiwgMzMsIDYzLCA2NCwgNjVdOwotICAgICAgICAgICAgIGxldCBiYXNlX2FuZF9u
dW1iZXJzOiBWZWM8KCR0LCBWZWM8JHQ+KT4gPSBiYXNlcwotZGlmZiAtLWdpdCBhL2NvbXBpbGVy
L3J1c3RjX2RhdGFfc3RydWN0dXJlcy9zcmMvdGFnZ2VkX3B0ci90ZXN0cy5ycyBiL2NvbXBpbGVy
L3J1c3RjX2RhdGFfc3RydWN0dXJlcy9zcmMvdGFnZ2VkX3B0ci90ZXN0cy5ycwotaW5kZXggMTYw
YWY4YTY1ZC4uNjg2ZjQ2MDdiYiAxMDA2NDQKLS0tLSBhL2NvbXBpbGVyL3J1c3RjX2RhdGFfc3Ry
dWN0dXJlcy9zcmMvdGFnZ2VkX3B0ci90ZXN0cy5ycwotKysrIGIvY29tcGlsZXIvcnVzdGNfZGF0
YV9zdHJ1Y3R1cmVzL3NyYy90YWdnZWRfcHRyL3Rlc3RzLnJzCi1AQCAtNDMsNiArNDMsNyBAQCB1
c2UgY3JhdGU6OnN0YWJsZV9oYXNoZXI6OntIYXNoU3RhYmxlLCBTdGFibGVIYXNoZXJ9OworIGZu
IGxpbnV4X2VtcHR5X2h3Y2FwMl9hYXJjaDY0KCkgeworICAgICBsZXQgZmlsZSA9IGNvbmNhdCEo
CisgICAgICAgICBlbnYhKCJDQVJHT19NQU5JRkVTVF9ESVIiKSwKK0BAIC0zNSw2ICszNiw3IEBA
IGZuIGxpbnV4X2VtcHR5X2h3Y2FwMl9hYXJjaDY0KCkgeworICAgICBhc3NlcnRfZXEhKEF0SHdj
YXA6OmZyb20odiksIGJhc2VsaW5lX2h3Y2FwcygpKTsKICB9Ci0KICAjW3Rlc3RdCiArI1tpZ25v
cmVdCi0gZm4gc21va2UoKSB7Ci0gICAgIGxldCB2YWx1ZSA9IDEydTMyOwotICAgICBsZXQgcmVm
ZXJlbmNlID0gJnZhbHVlOwotZGlmZiAtLWdpdCBhL2xpYnJhcnkvc3RkL3Rlc3RzL3RocmVhZF9s
b2NhbC90ZXN0cy5ycyBiL2xpYnJhcnkvc3RkL3Rlc3RzL3RocmVhZF9sb2NhbC90ZXN0cy5ycwot
aW5kZXggOWQ0ZjUyYTA5Mi4uZDQyNWU1ZjdiNyAxMDA2NDQKLS0tLSBhL2xpYnJhcnkvc3RkL3Rl
c3RzL3RocmVhZF9sb2NhbC90ZXN0cy5ycwotKysrIGIvbGlicmFyeS9zdGQvdGVzdHMvdGhyZWFk
X2xvY2FsL3Rlc3RzLnJzCi1AQCAtMzYzLDYgKzM2Myw3IEBAIGZuIGpvaW5fb3JkZXJzX2FmdGVy
X3Rsc19kZXN0cnVjdG9ycygpIHsKLSAvLyAqKiBtdXNsOiBodHRwczovL2dpdGh1Yi5jb20va3Jh
ai9tdXNsL2Jsb2IvMTg4MDM1OWI1NGZmN2RkOWY1MDE2MDAyYmZkYWU0YjEzNjAwN2RkZS9zcmMv
dGhyZWFkL3B0aHJlYWRfa2V5X2NyZWF0ZS5jI0w4NwotICNbY2ZnKHRhcmdldF90aHJlYWRfbG9j
YWwpXQorIGZuIGxpbnV4X25vX2h3Y2FwMl9hYXJjaDY0KCkgeworICAgICBsZXQgZmlsZSA9Cisg
ICAgICAgICBjb25jYXQhKGVudiEoIkNBUkdPX01BTklGRVNUX0RJUiIpLCAiL3NyYy9kZXRlY3Qv
dGVzdF9kYXRhL2xpbnV4LW5vLWh3Y2FwMi1hYXJjaDY0LmF1eHYiKTsKK0BAIC00NSw2ICs0Nyw3
IEBAIGZuIGxpbnV4X25vX2h3Y2FwMl9hYXJjaDY0KCkgeworICAgICBhc3NlcnRfZXEhKEF0SHdj
YXA6OmZyb20odiksIGJhc2VsaW5lX2h3Y2FwcygpKTsKKyB9CiAgI1t0ZXN0XQogKyNbaWdub3Jl
XQotIGZuIHRocmVhZF9jdXJyZW50X2luX2R0b3IoKSB7Ci0gICAgIHVzZSBzdGQ6OnRocmVhZDo6
QnVpbGRlcjsKLQotZGlmZiAtLWdpdCBhL2xpYnJhcnkvYWxsb2N0ZXN0cy90ZXN0cy9zb3J0L3Rl
c3RzLnJzIGIvbGlicmFyeS9hbGxvY3Rlc3RzL3Rlc3RzL3NvcnQvdGVzdHMucnMKLWluZGV4IDE0
ZTYwMTNmOTYuLmI2NzBmMjdhYjQgMTAwNjQ0Ci0tLS0gYS9saWJyYXJ5L2FsbG9jdGVzdHMvdGVz
dHMvc29ydC90ZXN0cy5ycwotKysrIGIvbGlicmFyeS9hbGxvY3Rlc3RzL3Rlc3RzL3NvcnQvdGVz
dHMucnMKLUBAIC05MjksMTIgKzkyOSwxNCBAQCBnZW5fc29ydF90ZXN0X2Zuc193aXRoX2RlZmF1
bHRfcGF0dGVybnNfM190eSEoCi0gbWFjcm9fcnVsZXMhIGluc3RhbnRpYXRlX3NvcnRfdGVzdF9p
bm5lciB7Ci0gICAgICgkc29ydF9pbXBsOnR5LCBtaXJpX3llcywgJHRlc3RfZm5fbmFtZTppZGVu
dCkgPT4gewotICAgICAgICAgI1t0ZXN0XQotKyAgICAgICAgI1tpZ25vcmVdCi0gICAgICAgICBm
biAkdGVzdF9mbl9uYW1lKCkgewotICAgICAgICAgICAgICRjcmF0ZTo6c29ydDo6dGVzdHM6OiR0
ZXN0X2ZuX25hbWU6Ojwkc29ydF9pbXBsPigpOwotICAgICAgICAgfQotICAgICB9OwotICAgICAo
JHNvcnRfaW1wbDp0eSwgbWlyaV9ubywgJHRlc3RfZm5fbmFtZTppZGVudCkgPT4gewotICAgICAg
ICAgI1t0ZXN0XQotKyAgICAgICAgI1tpZ25vcmVdCi0gICAgICAgICAjW2NmZ19hdHRyKG1pcmks
IGlnbm9yZSldCi0gICAgICAgICBmbiAkdGVzdF9mbl9uYW1lKCkgewotICAgICAgICAgICAgICRj
cmF0ZTo6c29ydDo6dGVzdHM6OiR0ZXN0X2ZuX25hbWU6Ojwkc29ydF9pbXBsPigpOwotZGlmZiAt
LWdpdCBhL2NvbXBpbGVyL3J1c3RjX2RhdGFfc3RydWN0dXJlcy9zcmMvdmVjX2NhY2hlL3Rlc3Rz
LnJzIGIvY29tcGlsZXIvcnVzdGNfZGF0YV9zdHJ1Y3R1cmVzL3NyYy92ZWNfY2FjaGUvdGVzdHMu
cnMKLWluZGV4IGEwNWYyNzQxMzYuLjBlNjliNGNiOTggMTAwNjQ0Ci0tLS0gYS9jb21waWxlci9y
dXN0Y19kYXRhX3N0cnVjdHVyZXMvc3JjL3ZlY19jYWNoZS90ZXN0cy5ycwotKysrIGIvY29tcGls
ZXIvcnVzdGNfZGF0YV9zdHJ1Y3R1cmVzL3NyYy92ZWNfY2FjaGUvdGVzdHMucnMKLUBAIC01Myw2
ICs1Myw3IEBAIGZuIHZlY19jYWNoZV9pbnNlcnRfYW5kX2NoZWNrKCkgeworIGZuIGxpbnV4X2h3
Y2FwMl9hYXJjaDY0KCkgeworICAgICBsZXQgZmlsZSA9CisgICAgICAgICBjb25jYXQhKGVudiEo
IkNBUkdPX01BTklGRVNUX0RJUiIpLCAiL3NyYy9kZXRlY3QvdGVzdF9kYXRhL2xpbnV4LWh3Y2Fw
Mi1hYXJjaDY0LmF1eHYiKTsKK2RpZmYgLS1naXQgYS9saWJyYXJ5L3Rlc3Qvc3JjL3Rlc3RzLnJz
IGIvbGlicmFyeS90ZXN0L3NyYy90ZXN0cy5ycworaW5kZXggOTVmZDE4ZTQ4My4uNDU3MjcxN2My
MiAxMDA2NDQKKy0tLSBhL2xpYnJhcnkvdGVzdC9zcmMvdGVzdHMucnMKKysrKyBiL2xpYnJhcnkv
dGVzdC9zcmMvdGVzdHMucnMKK0BAIC00MjMsNiArNDIzLDcgQEAgZm4gdGVzdF9leGVjX3RpbWUo
bWlsbGlzOiB1NjQpIC0+IFRlc3RFeGVjVGltZSB7CiAgfQotCisgCiAgI1t0ZXN0XQogKyNbaWdu
b3JlXQotIGZuIHNwYXJzZV9pbnNlcnRzKCkgewotICAgICBsZXQgY2FjaGU6IFZlY0NhY2hlPHUz
MiwgdTgsIHUzMj4gPSBWZWNDYWNoZTo6ZGVmYXVsdCgpOwotICAgICBsZXQgZW5kID0gaWYgY2Zn
ISh0YXJnZXRfcG9pbnRlcl93aWR0aCA9ICI2NCIpICYmIGNmZyEodGFyZ2V0X29zID0gImxpbnV4
IikgeworIGZuIHRlc3RfdGltZV9vcHRpb25zX3RocmVzaG9sZCgpIHsKKyAgICAgbGV0IHVuaXQg
PSBUaW1lVGhyZXNob2xkOjpuZXcoRHVyYXRpb246OmZyb21fbWlsbGlzKDUwKSwgRHVyYXRpb246
OmZyb21fbWlsbGlzKDEwMCkpOworICAgICBsZXQgaW50ZWdyYXRpb24gPSBUaW1lVGhyZXNob2xk
OjpuZXcoRHVyYXRpb246OmZyb21fbWlsbGlzKDUwMCksIER1cmF0aW9uOjpmcm9tX21pbGxpcygx
MDAwKSk7CiBkaWZmIC0tZ2l0IGEvdGVzdHMvdWkvYWJpL3J1c3QtY29sZC13b3Jrcy13aXRoLXJ1
c3RpYy1hcmdzLnJzIGIvdGVzdHMvdWkvYWJpL3J1c3QtY29sZC13b3Jrcy13aXRoLXJ1c3RpYy1h
cmdzLnJzCi1pbmRleCA1NTE0ODU0NjlkMy4uNTc1ZGI5MjQ5NjggMTAwNjQ0CitpbmRleCA5NDIy
N2Y3MWEzLi41ZDk5NjI5M2I5IDEwMDY0NAogLS0tIGEvdGVzdHMvdWkvYWJpL3J1c3QtY29sZC13
b3Jrcy13aXRoLXJ1c3RpYy1hcmdzLnJzCiArKysgYi90ZXN0cy91aS9hYmkvcnVzdC1jb2xkLXdv
cmtzLXdpdGgtcnVzdGljLWFyZ3MucnMKIEBAIC0xLDYgKzEsNyBAQApAQCAtMjE1LDggKzMwMSwx
OSBAQCBpbmRleCA1NTE0ODU0NjlkMy4uNTc1ZGI5MjQ5NjggMTAwNjQ0CiAgLy8gV2UgdXNlZCB0
byBub3QgaGFuZGxlIGFsbCAicnVzdGljIiBBQklzIGluIGEgKHJlbGF0aXZlbHkpIHVuaWZvcm0g
d2F5LAogIC8vIHNvIHdlIGZhaWxlZCB0byBmaXggdXAgYXJndW1lbnRzIGZvciBhY3R1YWxseSBw
YXNzaW5nIHRocm91Z2ggdGhlIEFCSS4uLgogICMhW2ZlYXR1cmUocnVzdF9jb2xkX2NjKV0KK2Rp
ZmYgLS1naXQgYS90ZXN0cy91aS9jLXZhcmlhZGljL3NhbWUtcHJvZ3JhbS1tdWx0aXBsZS1hYmlz
LWFybS5ycyBiL3Rlc3RzL3VpL2MtdmFyaWFkaWMvc2FtZS1wcm9ncmFtLW11bHRpcGxlLWFiaXMt
YXJtLnJzCitpbmRleCBkODIwOWVjMDE2Li4wMGUxYTcyYjIxIDEwMDY0NAorLS0tIGEvdGVzdHMv
dWkvYy12YXJpYWRpYy9zYW1lLXByb2dyYW0tbXVsdGlwbGUtYWJpcy1hcm0ucnMKKysrKyBiL3Rl
c3RzL3VpL2MtdmFyaWFkaWMvc2FtZS1wcm9ncmFtLW11bHRpcGxlLWFiaXMtYXJtLnJzCitAQCAt
MSw1ICsxLDYgQEAKKyAvL0AgcnVuLXBhc3MKKyAvL0Agb25seS1hcm0KKysvL0AgaWdub3JlLWFy
bQorIC8vQCBpZ25vcmUtdGh1bWIgKHRoaXMgdGVzdCB1c2VzIGFybSBhc3NlbWJseSkKKyAvL0Ag
b25seS1lYWJpaGYgKHRoZSBhc3NlbWJseSBiZWxvdyByZXF1aXJlcyBmbG9hdCBoYXJkd2FyZSBz
dXBwb3J0KQorIAogZGlmZiAtLWdpdCBhL3Rlc3RzL3VpL2xpbmtpbmcvZXhlY3V0YWJsZS1uby1t
YW5nbGUtc3RyaXAucnMgYi90ZXN0cy91aS9saW5raW5nL2V4ZWN1dGFibGUtbm8tbWFuZ2xlLXN0
cmlwLnJzCi1pbmRleCBjYzI4M2RjNTMuLjczY2JhYjljMCAxMDA2NDQKK2luZGV4IDI0MGMxNmFm
NjcuLjE3MDg1ZTdkNGIgMTAwNjQ0CiAtLS0gYS90ZXN0cy91aS9saW5raW5nL2V4ZWN1dGFibGUt
bm8tbWFuZ2xlLXN0cmlwLnJzCiArKysgYi90ZXN0cy91aS9saW5raW5nL2V4ZWN1dGFibGUtbm8t
bWFuZ2xlLXN0cmlwLnJzCiBAQCAtMSw2ICsxLDggQEAKQEAgLTIyOCwzNiArMzI1LDggQEAgaW5k
ZXggY2MyODNkYzUzLi43M2NiYWI5YzAgMTAwNjQ0CiAgCiAgLy8gUmVncmVzc2lvbiB0ZXN0IGZv
ciA8aHR0cHM6Ly9naXRodWIuY29tL3J1c3QtbGFuZy9ydXN0L2lzc3Vlcy8xMzk3NDQ+LgogIC8v
IEZ1bmN0aW9ucyBpbiB0aGUgYmluYXJ5IG1hcmtlZCB3aXRoIG5vX21hbmdsZSBzaG91bGQgYmUg
R0MtZWQgaWYgdGhleQotZGlmZiAtLWdpdCBhL2xpYnJhcnkvc3RkX2RldGVjdC9zcmMvZGV0ZWN0
L29zL2xpbnV4L2FhcmNoNjQvdGVzdHMucnMgYi9saWJyYXJ5L3N0ZF9kZXRlY3Qvc3JjL2RldGVj
dC9vcy9saW51eC9hYXJjaDY0L3Rlc3RzLnJzCi1pbmRleCBhMzU2MmYyZmQ5My4uZDRlNTJlZDkx
YmUgMTAwNjQ0Ci0tLS0gYS9saWJyYXJ5L3N0ZF9kZXRlY3Qvc3JjL2RldGVjdC9vcy9saW51eC9h
YXJjaDY0L3Rlc3RzLnJzCi0rKysgYi9saWJyYXJ5L3N0ZF9kZXRlY3Qvc3JjL2RldGVjdC9vcy9s
aW51eC9hYXJjaDY0L3Rlc3RzLnJzCi1AQCAtMjMsNiArMjMsNyBAQCBmbiBiYXNlbGluZV9od2Nh
cHMoKSAtPiBBdEh3Y2FwIHsKLSB9Ci0KLSAjW3Rlc3RdCi0rI1tpZ25vcmVdCi0gZm4gbGludXhf
ZW1wdHlfaHdjYXAyX2FhcmNoNjQoKSB7Ci0gICAgIGxldCBmaWxlID0gY29uY2F0ISgKLSAgICAg
ICAgIGVudiEoIkNBUkdPX01BTklGRVNUX0RJUiIpLAotQEAgLTM1LDYgKzM2LDcgQEAgZm4gbGlu
dXhfZW1wdHlfaHdjYXAyX2FhcmNoNjQoKSB7Ci0gICAgIGFzc2VydF9lcSEoQXRId2NhcDo6ZnJv
bSh2KSwgYmFzZWxpbmVfaHdjYXBzKCkpOwotIH0KLSAjW3Rlc3RdCi0rI1tpZ25vcmVdCi0gZm4g
bGludXhfbm9faHdjYXAyX2FhcmNoNjQoKSB7Ci0gICAgIGxldCBmaWxlID0KLSAgICAgICAgIGNv
bmNhdCEoZW52ISgiQ0FSR09fTUFOSUZFU1RfRElSIiksICIvc3JjL2RldGVjdC90ZXN0X2RhdGEv
bGludXgtbm8taHdjYXAyLWFhcmNoNjQuYXV4diIpOwotQEAgLTQ1LDYgKzQ3LDcgQEAgZm4gbGlu
dXhfbm9faHdjYXAyX2FhcmNoNjQoKSB7Ci0gICAgIGFzc2VydF9lcSEoQXRId2NhcDo6ZnJvbSh2
KSwgYmFzZWxpbmVfaHdjYXBzKCkpOwotIH0KLSAjW3Rlc3RdCi0rI1tpZ25vcmVdCi0gZm4gbGlu
dXhfaHdjYXAyX2FhcmNoNjQoKSB7Ci0gICAgIGxldCBmaWxlID0KLSAgICAgICAgIGNvbmNhdCEo
ZW52ISgiQ0FSR09fTUFOSUZFU1RfRElSIiksICIvc3JjL2RldGVjdC90ZXN0X2RhdGEvbGludXgt
aHdjYXAyLWFhcmNoNjQuYXV4diIpOwogZGlmZiAtLWdpdCBhL3Rlc3RzL3VpL25vX3N0ZC9zaW1w
bGUtcnVucy5ycyBiL3Rlc3RzL3VpL25vX3N0ZC9zaW1wbGUtcnVucy5ycwotaW5kZXggYWY0NGRm
ZS4uZTY2NzRlNSAxMDA2NDQKK2luZGV4IGFmNDRkZmVjMzEuLmU2Njc0ZTUyNTkgMTAwNjQ0CiAt
LS0gYS90ZXN0cy91aS9ub19zdGQvc2ltcGxlLXJ1bnMucnMKICsrKyBiL3Rlc3RzL3VpL25vX3N0
ZC9zaW1wbGUtcnVucy5ycwogQEAgLTIsNiArMiw3IEBACkBAIC0yNjgsNDggKzMzNywzIEBAIGlu
ZGV4IGFmNDRkZmUuLmU2Njc0ZTUgMTAwNjQ0CiAgLy9AIGlnbm9yZS13YXNtIGRpZmZlcmVudCBg
bWFpbmAgY29udmVudGlvbgogIAogICMhW2ZlYXR1cmUobGFuZ19pdGVtcyldCi1kaWZmIC0tZ2l0
IGEvY29tcGlsZXIvcnVzdGMvc3JjL21haW4ucnMgYi9jb21waWxlci9ydXN0Yy9zcmMvbWFpbi5y
cwotaW5kZXggODljNjFjZC4uMTQ0ZWEwZSAxMDA2NDQKLS0tLSBhL2NvbXBpbGVyL3J1c3RjL3Ny
Yy9tYWluLnJzCi0rKysgYi9jb21waWxlci9ydXN0Yy9zcmMvbWFpbi5ycwotQEAgLTMsNiArMyw3
IEBACi0gLy8gU2V2ZXJhbCBjcmF0ZXMgYXJlIGRlcGVuZGVkIHVwb24gYnV0IHVudXNlZCBzbyB0
aGF0IHRoZXkgYXJlIHByZXNlbnQgaW4gdGhlIHN5c3Jvb3QKLSAjIVtleHBlY3QodW51c2VkX2Ny
YXRlX2RlcGVuZGVuY2llcyldCi0KLSsjW2FsbG93KHVudXNlZF9pbXBvcnRzKV0KLSB1c2Ugc3Rk
Ojpwcm9jZXNzOjpFeGl0Q29kZTsKLQotIC8vIEEgbm90ZSBhYm91dCBqZW1hbGxvYzogcnVzdGMg
dXNlcyBqZW1hbGxvYyB3aGVuIGJ1aWx0IGZvciBDSSBhbmQKLUBAIC0zNCw4ICszNCwxMCBAQAot
IC8vIHRvIGNvbXBhcmUgdGhlaXIgcGVyZm9ybWFuY2UsIHNlZQotIC8vIGh0dHBzOi8vZ2l0aHVi
LmNvbS9ydXN0LWxhbmcvcnVzdC9jb21taXQvYjkwY2ZjODg3YzMxYzNlN2E5ZTZkNDYyZTI0NjRk
YjFmZTUwNjE3NSNkaWZmLTQzOTE0NzI0YWY2ZTQ2NGMxZGEyMTcxZTRhOWI2YzdlNjA3ZDViYzEy
MDNmYTk1YzBhYjg1YmU0MTIyNjA1ZWYKLSAvLyBmb3IgYW4gZXhhbXBsZSBvZiBob3cgdG8gZG8g
c28uCi0rI1tjZmcobm90KHRlc3QpKV0KLSBydXN0Y19kcml2ZXI6Om92ZXJyaWRlX2NfYWxsb2Nh
dG9yX2luX2JpbmFyeSEoKTsKLSAKLSsjW2NmZyhub3QodGVzdCkpXQotIGZuIG1haW4oKSAtPiBF
eGl0Q29kZSB7Ci0gICAgIHJ1c3RjX2RyaXZlcjo6bWFpbigpCi0gfQotZGlmZiAtLWdpdCBhL3Rl
c3RzL3VpL2MtdmFyaWFkaWMvc2FtZS1wcm9ncmFtLW11bHRpcGxlLWFiaXMtYXJtLnJzIGIvdGVz
dHMvdWkvYy12YXJpYWRpYy9zYW1lLXByb2dyYW0tbXVsdGlwbGUtYWJpcy1hcm0ucnMKLWluZGV4
IGZiYzU1NzMuLmYyNTk1MjkgMTAwNjQ0Ci0tLS0gYS90ZXN0cy91aS9jLXZhcmlhZGljL3NhbWUt
cHJvZ3JhbS1tdWx0aXBsZS1hYmlzLWFybS5ycwotKysrIGIvdGVzdHMvdWkvYy12YXJpYWRpYy9z
YW1lLXByb2dyYW0tbXVsdGlwbGUtYWJpcy1hcm0ucnMKLUBAIC0xLDQgKzEsNSBAQAotIC8vQCBy
dW4tcGFzcwotIC8vQCBvbmx5LWFybQotKy8vQCBpZ25vcmUtYXJtCi0gLy9AIGlnbm9yZS10aHVt
YiAodGhpcyB0ZXN0IHVzZXMgYXJtIGFzc2VtYmx5KQotIC8vQCBvbmx5LWVhYmloZiAodGhlIGFz
c2VtYmx5IGJlbG93IHJlcXVpcmVzIGZsb2F0IGhhcmR3YXJlIHN1cHBvcnQpCi1kaWZmIC0tZ2l0
IGEvY29tcGlsZXIvcnVzdGNfaW50ZXJmYWNlL3NyYy90ZXN0cy5ycyBiL2NvbXBpbGVyL3J1c3Rj
X2ludGVyZmFjZS9zcmMvdGVzdHMucnMKLWluZGV4IGFiNjljZjUuLmYwZTNmZDMgMTAwNjQ0Ci0t
LS0gYS9jb21waWxlci9ydXN0Y19pbnRlcmZhY2Uvc3JjL3Rlc3RzLnJzCi0rKysgYi9jb21waWxl
ci9ydXN0Y19pbnRlcmZhY2Uvc3JjL3Rlc3RzLnJzCi1AQCAtMTgyLDYgKzE4Miw3IEBAIGZuIHRl
c3RfY2FuX3ByaW50X3dhcm5pbmdzKCkgewotIC8vIHN0b3JpbmcgdGhlIGFic29sdXRlIGN3ZCB0
aGVyZSBpbnZhbGlkYXRlcyB0aGUgaW5jcmVtZW50YWwgY2FjaGUgYWNyb3NzIGJ1aWxkCi0gLy8g
ZGlyZWN0b3JpZXMgKHNlZSAjMTMyMTMyKS4gSXQgbXVzdCBpbnN0ZWFkIGJlIGFwcGxpZWQgdmlh
IGBmaWxlX3BhdGhfbWFwcGluZ2AuCi0gI1t0ZXN0XQotKyNbaWdub3JlXQotIGZuIHRlc3RfcmVt
YXBfY3dkX3ByZWZpeF9ub3RfaW5fcmVtYXBfcGF0aF9wcmVmaXgoKSB7Ci0gICAgIHNlc3NfYW5k
X2NmZygKLSAgICAgICAgICZbIi0tcmVtYXAtcGF0aC1wcmVmaXg9L2V4cGxpY2l0PW1hcHBlZCIs
ICItWnJlbWFwLWN3ZC1wcmVmaXg9Y3dkLW1hcHBlZCJdLApkaWZmIC0tZ2l0IGEvbWV0YS9yZWNp
cGVzLWRldnRvb2xzL3J1c3QvcmVjaXBlcy1kZXZ0b29scy9ydXN0L3J1c3Qtc291cmNlXyUuYmJh
cHBlbmQgYi9tZXRhL3JlY2lwZXMtZGV2dG9vbHMvcnVzdC9yZWNpcGVzLWRldnRvb2xzL3J1c3Qv
cnVzdC1zb3VyY2VfJS5iYmFwcGVuZApuZXcgZmlsZSBtb2RlIDEwMDY0NAppbmRleCAwMDAwMDAw
MDAwLi4xYjZjOTEyNjVmCi0tLSAvZGV2L251bGwKKysrIGIvbWV0YS9yZWNpcGVzLWRldnRvb2xz
L3J1c3QvcmVjaXBlcy1kZXZ0b29scy9ydXN0L3J1c3Qtc291cmNlXyUuYmJhcHBlbmQKQEAgLTAs
MCArMSwyIEBACitGSUxFU0VYVFJBUEFUSFM6cHJlcGVuZCA6PSAiJHtUSElTRElSfS8ke1BOfToi
CisKZGlmZiAtLWdpdCBhL21ldGEvcmVjaXBlcy1kZXZ0b29scy9ydXN0L3J1c3Qtc25hcHNob3Qu
aW5jIGIvbWV0YS9yZWNpcGVzLWRldnRvb2xzL3J1c3QvcnVzdC1zbmFwc2hvdC5pbmMKZGVsZXRl
ZCBmaWxlIG1vZGUgMTAwNjQ0CmluZGV4IDEwODJjMGQ3MmEuLjAwMDAwMDAwMDAKLS0tIGEvbWV0
YS9yZWNpcGVzLWRldnRvb2xzL3J1c3QvcnVzdC1zbmFwc2hvdC5pbmMKKysrIC9kZXYvbnVsbApA
QCAtMSw3MCArMCwwIEBACi0jIyBUaGlzIGlzIGluZm9ybWF0aW9uIG9uIHRoZSBydXN0LXNuYXBz
aG90IChiaW5hcnkpIHVzZWQgdG8gYnVpbGQgb3VyIGN1cnJlbnQgcmVsZWFzZS4KLSMjIHNuYXBz
aG90IGluZm8gaXMgdGFrZW4gZnJvbSBydXN0L3NyYy9zdGFnZTAKLSMjIFJ1c3QgaXMgc2VsZi1o
b3N0aW5nIGFuZCBib290c3RyYXBzIGl0c2VsZiB3aXRoIGEgcHJlLWJ1aWx0IHByZXZpb3VzIHZl
cnNpb24gb2YgaXRzZWxmLgotIyMgVGhlIGV4YWN0IChwcmV2aW91cykgdmVyc2lvbiB0aGF0IGhh
cyBiZWVuIHVzZWQgaXMgc3BlY2lmaWVkIGluIHRoZSBzb3VyY2UgdGFyYmFsbC4KLSMjIFRoZSB2
ZXJzaW9uIGlzIHJlcGxpY2F0ZWQgaGVyZS4KLQotU05BUFNIT1RfVkVSU0lPTiA9ICIxLjk5LjAi
Ci0KLVNSQ19VUklbcnVzdGMtc25hcHNob3QtYWFyY2g2NC5zaGEyNTZzdW1dID0gIjg5YzBmMWEz
YTQ0ZGY2M2M5NWU1ZDVmMmJhMDkzZDBhMTJjNWY1ZjU3Zjg2MzVmOGE3YTBjZTUwY2Y4NjYwMGUi
Ci1TUkNfVVJJW3J1c3Qtc3RkLXNuYXBzaG90LWFhcmNoNjQuc2hhMjU2c3VtXSA9ICIxY2Y3ZTJl
ZjU4ZWQxY2ZhNmYxYWRlYTE4ZTE1NWNiZjI1NGMxOTUxZjM5ZTVmNWUzMzc2ODc5ZjU1ZmQ2NGE0
IgotU1JDX1VSSVtjYXJnby1zbmFwc2hvdC1hYXJjaDY0LnNoYTI1NnN1bV0gPSAiMTEzMjI5ZmNj
MTZjYzFiYTAwNDkyM2E0Y2MyNzVmYmYzMjgxZGFmYWFmOGI5NzI2OWY5YzAwMTg5ZDQ5N2ZkNCIK
LVNSQ19VUklbY2xpcHB5LXNuYXBzaG90LWFhcmNoNjQuc2hhMjU2c3VtXSA9ICI0MmU0OWRjMDJk
Mjk5NDkzOTVjMGMwNzI1ODU5NjFmNmM5YjU0MDgxMTAyMzYwODc4MjhkNGUyZjk0Y2E5NmVmIgot
Ci1TUkNfVVJJW3J1c3RjLXNuYXBzaG90LWk2ODYuc2hhMjU2c3VtXSA9ICIxN2Q5NGFjMDBiM2E1
YWU4OTYwMjJhYWJkOWU3M2ZiNTZmMDE4ODFjOWJkM2Q1MDk1ZTA4ZDljOWU2MDhmNGFjIgotU1JD
X1VSSVtydXN0LXN0ZC1zbmFwc2hvdC1pNjg2LnNoYTI1NnN1bV0gPSAiYjEzOTAyYTIyNWE2MTA5
NTg4ZGUwOTE2NzgzMWRhMTExYzcwYTMwYmVkYjJkOWI5NzU0ZDlmYjEzZGM2ZTU1OCIKLVNSQ19V
UklbY2FyZ28tc25hcHNob3QtaTY4Ni5zaGEyNTZzdW1dID0gImE2Y2RjZmQwNjQ1NDY5NTM3NWEz
YWE4OWMzN2IwNDMxYjUxNDZkNTViMTExMWZjMzIzYWM5MmExNWQxZDA4N2EiCi1TUkNfVVJJW2Ns
aXBweS1zbmFwc2hvdC1pNjg2LnNoYTI1NnN1bV0gPSAiZTMyOTVkOGY4ZmM3NjU4ZTgxMzVhM2Zk
YWQzYTlmN2Q3ZGMzNGQzODU0MGY0ZWZjNzIwNTAyZGNmOTUyZmM4NiIKLQotU1JDX1VSSVtydXN0
Yy1zbmFwc2hvdC1sb29uZ2FyY2g2NC5zaGEyNTZzdW1dID0gIjcwZTBiOTY0ZjY0YzQ2MmViYjBi
OWVmMWM0ZTA4YzNhODdhNzI0ZmJhZTE2YjFjYTg2NjEyN2U2OGQ0ZjVlN2QiCi1TUkNfVVJJW3J1
c3Qtc3RkLXNuYXBzaG90LWxvb25nYXJjaDY0LnNoYTI1NnN1bV0gPSAiMzE0MThjOTQ5MmM1N2Vm
ZjU4OTNmN2Q4MGQ2Y2Y3NzZkOTY4ZGZjZmUxNzUwYmU4YzJiZjJjMDViMTk2ODlkOSIKLVNSQ19V
UklbY2FyZ28tc25hcHNob3QtbG9vbmdhcmNoNjQuc2hhMjU2c3VtXSA9ICJkZDU5MDFjNTY2ODUx
M2MwNjQwZmZmNjI2YWE3ZmNlNDJkMzNjZWIxOGFmZWNjOTFlMTE2MzA2M2VhODU5Y2QxIgotU1JD
X1VSSVtjbGlwcHktc25hcHNob3QtbG9vbmdhcmNoNjQuc2hhMjU2c3VtXSA9ICJlZjI0YjVlZDM1
MjQ2OWViNWVmZDllZWQ0ZTY4OTI4ZmY2ODQ2ODI4NjVhNzBjNWU3NGMzNzJiNWQzNTZmMDM0Igot
Ci1TUkNfVVJJW3J1c3RjLXNuYXBzaG90LXBvd2VycGMuc2hhMjU2c3VtXSA9ICJhZDY3MmUzZDUx
NWNmYmIzM2U4ZTA1ZDRmYjE1YTVkZmE3NDU5ODhiOTY5OWY1YjYyZDFjYjliYTEzZGRlODFjIgot
U1JDX1VSSVtydXN0LXN0ZC1zbmFwc2hvdC1wb3dlcnBjLnNoYTI1NnN1bV0gPSAiZjJjZTE0MjRm
YzkyNzJhNjRmMzU4ZjhkMjhjNzJmMjc3ZjdmYTYyNmMyNTZmMTE1ZGFhZTBlY2ZhMTJhODk5OSIK
LVNSQ19VUklbY2FyZ28tc25hcHNob3QtcG93ZXJwYy5zaGEyNTZzdW1dID0gImE1MTFkZDdmMzE1
ZmU2MDk3YTEyZGU3M2MxYjQwNDFhZTZiNWMyODgwZTg4ZWQyYWZiYTJiMzZkNzkwNzRiZjciCi1T
UkNfVVJJW2NsaXBweS1zbmFwc2hvdC1wb3dlcnBjLnNoYTI1NnN1bV0gPSAiYmZjMzE5MWYwMDg2
ODc4YTdlNzJiMzM2MmY4YTM2Y2NkOWJiOWE4OGFkMTRjMTIyMzM0NDQzYjE2ZWIzOWYyOCIKLQot
U1JDX1VSSVtydXN0Yy1zbmFwc2hvdC1wb3dlcnBjNjQuc2hhMjU2c3VtXSA9ICJmZDg5MTQ5NWY2
M2QwYWExMTY4ODc1ZjhhMDE2MGVjMTU4N2QyZWY2YmI4Mzk3OWYwM2U5YWE3YzIxY2E4MzYyIgot
U1JDX1VSSVtydXN0LXN0ZC1zbmFwc2hvdC1wb3dlcnBjNjQuc2hhMjU2c3VtXSA9ICI4YjlhYzE3
YzM0MTBhMWNhODk1YzIyODBjODM5ZmQxZDFkZjdhZGNiNjQzNTEzN2ViMzAzMGJiMjU1ZWU2OWNm
IgotU1JDX1VSSVtjYXJnby1zbmFwc2hvdC1wb3dlcnBjNjQuc2hhMjU2c3VtXSA9ICIxODEzNGFl
Y2I2M2VlMjRhYTk4MGM5ODQzY2YyNGJkYWViOWMyZGQ4YWVjYTgzMmFlNWI4OGNhNWQ4ODU2OTgx
IgotU1JDX1VSSVtjbGlwcHktc25hcHNob3QtcG93ZXJwYzY0LnNoYTI1NnN1bV0gPSAiMzg4ZTA3
NDhlNDBlYzc3YWI3OTk4MDZlMWY0OGI2MTVhYjhlNjUyMjBkM2M5YTY4MzhkZmExNzJiZWE4YjRh
MCIKLQotU1JDX1VSSVtydXN0Yy1zbmFwc2hvdC1wb3dlcnBjNjRsZS5zaGEyNTZzdW1dID0gIjMw
OGM4MmY0YzRiYTkzZTc2MTRhMjc2NjAzNDdlZDZiNDE5ZjM1NzBjNWJjMTA0NmY3M2Q4NDBiNzcy
OGRiYzkiCi1TUkNfVVJJW3J1c3Qtc3RkLXNuYXBzaG90LXBvd2VycGM2NGxlLnNoYTI1NnN1bV0g
PSAiOGMxYTY4NTdiYTFiZTMxNmZmNDUzZWZjNGQyYWVmZDQzNzU2ZWNkYjZkNTQ5YTNkNjRiZTcz
NTFjNGE1NWJkZCIKLVNSQ19VUklbY2FyZ28tc25hcHNob3QtcG93ZXJwYzY0bGUuc2hhMjU2c3Vt
XSA9ICJiYmRmMGFhNTZjZTJkZDczNDdlOWEwNjg2MWY5YmQyZDgwMTVlMmRhZGNmODBlZGNiODQz
ODkyZWZjNjgxNzRhIgotU1JDX1VSSVtjbGlwcHktc25hcHNob3QtcG93ZXJwYzY0bGUuc2hhMjU2
c3VtXSA9ICI0Y2U2MTZmZjQ1MmVjMDQ5MTg3NmQwMGZlMWM4OWZhYjc4NmI2Y2U3ZmQwMjg5YzBl
MGY0N2RhMWJmYWM3MDM5IgotCi1TUkNfVVJJW3J1c3RjLXNuYXBzaG90LXJpc2N2NjRnYy5zaGEy
NTZzdW1dID0gIjgwZGIyZWZkY2YyNmJhNzViMWMzOGM2ZGE4OTZmZjMzMmQxYmI2ZDBmYmRlNmIx
ZDIzMzZhN2VhNDc1YzZlNDAiCi1TUkNfVVJJW3J1c3Qtc3RkLXNuYXBzaG90LXJpc2N2NjRnYy5z
aGEyNTZzdW1dID0gIjY0Njg0N2ViMWQwYjU4YzU1MTE4MzkwYTJiMWE2YWY4NzFlNGJjNTgxNjUx
YjUwNDdkY2JkZmQwYTI0NjI5ZjkiCi1TUkNfVVJJW2NhcmdvLXNuYXBzaG90LXJpc2N2NjRnYy5z
aGEyNTZzdW1dID0gIjk5OTMxMWMwZWU4MjhiMzk4OGYxNmFiY2Q1ODZkMTE4OWViYWI2ZDM3MDgx
MTk3ZDg5YTk4ODNjNGI3ZDIxMzQiCi1TUkNfVVJJW2NsaXBweS1zbmFwc2hvdC1yaXNjdjY0Z2Mu
c2hhMjU2c3VtXSA9ICJjNGFlNGU1ZTAzZTNjZThjMmYyYjkzYTRiNTllMmYzYzhmNDdhMTY0N2Rl
Mjk0NThmOGUyNmU3NjA3OWIwZDYxIgotCi1TUkNfVVJJW3J1c3RjLXNuYXBzaG90LXMzOTB4LnNo
YTI1NnN1bV0gPSAiYjU5OGQ4Zjg5YWMwMjRmYTk4MzlkZTIzOTM3ODdlYjg1YmVkMDcxNTI4MjM2
ZjBhMjgyZTgxMDBkODUyY2I0YSIKLVNSQ19VUklbcnVzdC1zdGQtc25hcHNob3QtczM5MHguc2hh
MjU2c3VtXSA9ICJlYzM4NjQ1NTI1NmEzZWYxZDE2YmNjYjAyYTA0MGNiYjY5NzhhZjU2NWY3MTZm
ZGMyNjY4NDA1NGIxOWRkMGQwIgotU1JDX1VSSVtjYXJnby1zbmFwc2hvdC1zMzkweC5zaGEyNTZz
dW1dID0gImM2ZjRkNzViYWY2NGYwOGE0NDlkODlkMWY1Y2FjYjRlMTRhM2JlNDBhODYyM2EwMGVh
MTUzMGE2ZTNmYTlkOWUiCi1TUkNfVVJJW2NsaXBweS1zbmFwc2hvdC1zMzkweC5zaGEyNTZzdW1d
ID0gImFkOTdiMDAxZjRjNzM0NDIzMDc0MzQxNzZmYzk3Y2RjZjdhODA4MjBkNzI4ZjQ4YmViZmIz
MTIzN2NhOGI1NWMiCi0KLVNSQ19VUklbcnVzdGMtc25hcHNob3QteDg2XzY0LnNoYTI1NnN1bV0g
PSAiNzcxNzFiYTJhMDM0NWZkZjJhYmM0ZmVkZGE1NWQ2ZGUwNzhkYWU3YTY4NTI3YzI4YmU4Yzc3
ZGNjOTYwNGJkNSIKLVNSQ19VUklbcnVzdC1zdGQtc25hcHNob3QteDg2XzY0LnNoYTI1NnN1bV0g
PSAiM2U1OGRmZjJkMGI3MjE5NmI1ZWE0ZTkwNTM2ZTE3NGQ0MDBkZTg4NTY0YTUyNjk0Njg2Yjgx
ZTA5MTE2OTkzMyIKLVNSQ19VUklbY2FyZ28tc25hcHNob3QteDg2XzY0LnNoYTI1NnN1bV0gPSAi
ZDc2NzQ5MThkMjgwOTMwOTc2MTRjZDk3MjhiNmNhNjBkYjllYTMwMzhmNjQwZjBiZDFlOWE0MTg4
Yzc1NjhjZSIKLVNSQ19VUklbY2xpcHB5LXNuYXBzaG90LXg4Nl82NC5zaGEyNTZzdW1dID0gIjk4
MjQ0MmUzMmFkOGRkM2YwYmIzYTMwZGI3NDAzOGRhNWY3MWZkOWJmMWE4NjVjYzcxZGE4ZWE1ZDRl
YzcxZWMiCi0KLVNSQ19VUklbcnVzdC1zdGQtc25hcHNob3QtaTU4Ni5zaGEyNTZzdW1dID0gIjBk
MmUwNjg3OTM0ZmQ4Zjc5ZTc1YTA5MmU5YTRjMTI0MGNhODM0NmI2MWFhMjJkYWUwOTIxYTNkNjYy
NzRiMTgiCi0KLVNSQ19VUklbcnVzdC1zdGQtc25hcHNob3QtcmlzY3Y2NGEyMy5zaGEyNTZzdW1d
ID0gImU2M2JmNDM0ODIwZDZhMmY5NTM5NjQyOGQxNjU5ZGFjOGVmOTE1YmMxNDMyZDczMDA5MWFl
Mzk5NTE4ZDVmYmUiCi0KLVNSQ19VUklbcnVzdC1zdGQtc25hcHNob3Qtc3BhcmM2NC5zaGEyNTZz
dW1dID0gImVmNDM5OWVkODhmNTI3YmI3MWI5Mzc1ODNhN2U1YmYzNjE3N2Q4M2ZiNTViOGM1ODk3
M2FlMTQ2NTc5YzVlZDYiCi0KLVNSQ19VUkkgKz0gIiBcCi0gICAgJHtSVVNUX0RJU1RfU0VSVkVS
fS9kaXN0LyR7UlVTVF9TVERfU05BUFNIT1R9LnRhci54ejtuYW1lPXJ1c3Qtc3RkLXNuYXBzaG90
LSR7UlVTVF9CVUlMRF9BUkNIfTtzdWJkaXI9cnVzdC1zbmFwc2hvdC1jb21wb25lbnRzIFwKLSAg
ICAke1JVU1RfRElTVF9TRVJWRVJ9L2Rpc3QvJHtSVVNUQ19TTkFQU0hPVH0udGFyLnh6O25hbWU9
cnVzdGMtc25hcHNob3QtJHtSVVNUX0JVSUxEX0FSQ0h9O3N1YmRpcj1ydXN0LXNuYXBzaG90LWNv
bXBvbmVudHMgXAotICAgICR7UlVTVF9ESVNUX1NFUlZFUn0vZGlzdC8ke0NBUkdPX1NOQVBTSE9U
fS50YXIueHo7bmFtZT1jYXJnby1zbmFwc2hvdC0ke1JVU1RfQlVJTERfQVJDSH07c3ViZGlyPXJ1
c3Qtc25hcHNob3QtY29tcG9uZW50cyBcCi0iCi0KLVJVU1RfRElTVF9TRVJWRVIgPSAiaHR0cHM6
Ly9zdGF0aWMucnVzdC1sYW5nLm9yZyIKLQotUlVTVF9TVERfU05BUFNIT1QgPSAicnVzdC1zdGQt
JHtTTkFQU0hPVF9WRVJTSU9OfS0ke1JVU1RfQlVJTERfQVJDSH0tdW5rbm93bi1saW51eC1nbnUi
Ci1SVVNUQ19TTkFQU0hPVCA9ICJydXN0Yy0ke1NOQVBTSE9UX1ZFUlNJT059LSR7UlVTVF9CVUlM
RF9BUkNIfS11bmtub3duLWxpbnV4LWdudSIKLUNBUkdPX1NOQVBTSE9UID0gImNhcmdvLSR7U05B
UFNIT1RfVkVSU0lPTn0tJHtSVVNUX0JVSUxEX0FSQ0h9LXVua25vd24tbGludXgtZ251IgpkaWZm
IC0tZ2l0IGEvbWV0YS9yZWNpcGVzLWRldnRvb2xzL3J1c3QvcnVzdC1zb3VyY2UuaW5jIGIvbWV0
YS9yZWNpcGVzLWRldnRvb2xzL3J1c3QvcnVzdC1zb3VyY2UuaW5jCmRlbGV0ZWQgZmlsZSBtb2Rl
IDEwMDY0NAppbmRleCA5NGEyMGE1MzUwLi4wMDAwMDAwMDAwCi0tLSBhL21ldGEvcmVjaXBlcy1k
ZXZ0b29scy9ydXN0L3J1c3Qtc291cmNlLmluYworKysgL2Rldi9udWxsCkBAIC0xLDIyICswLDAg
QEAKLVJVU1RfVkVSU0lPTiA/PSAiJHtAZC5nZXRWYXIoJ1BWJykuc3BsaXQoJy0nKVswXX0iCi0K
LVNSQ19VUkkgKz0gImh0dHBzOi8vc3RhdGljLnJ1c3QtbGFuZy5vcmcvZGlzdC9ydXN0Yy0ke1JV
U1RfVkVSU0lPTn0tc3JjLnRhci54ejtuYW1lPXJ1c3QgXAotICAgICAgICAgICAgZmlsZTovL3J1
c3Qtb2Utc2VsZnRlc3QucGF0Y2g7cGF0Y2hkaXI9JHtSVVNUU1JDfSBcCi0gICAgICAgICAgICBm
aWxlOi8vY2MtaGFzaC1vYmplY3QtbmFtZXMtcmVsYXRpdmUtdG8tc291cmNlLXJvb3RzLnBhdGNo
O3BhdGNoZGlyPSR7UlVTVFNSQ30gXAotICAgICAgICAgICAgZmlsZTovLzAwMDEtc3JjLWNvcmUt
YnVpbGRfc3RlcHMtdG9vbC5ycy1zd2l0Y2gtb2ZmLWx0by1mb3ItcnVzdC5wYXRjaDtwYXRjaGRp
cj0ke1JVU1RTUkN9IFwKLSAgICAgICAgICAgIGZpbGU6Ly8wMDAyLUZpeC1ydXN0LWJ1aWxkLWZh
aWx1cmUtd2l0aC11bnN0YWJsZS1vcHRpb25zLnBhdGNoO3BhdGNoZGlyPSR7UlVTVFNSQ30gXAot
ICAgICAgICAgICAgZmlsZTovLzAwMDMtY2FyZ28tb21pdC1ob3N0LXRyaXBsZS1mcm9tLXVuaXQt
bWV0YWRhdGEtaGFzaC5wYXRjaDtwYXRjaGRpcj0ke1JVU1RTUkN9IFwKLSAgICAgICAgICAgIGZp
bGU6Ly8wMDA0LVJlLWJsZXNzLXRlc3RzLWFkanVzdC1mb3ItbmV3LUNhcmdvLWxpbnRzLnBhdGNo
O3BhdGNoZGlyPSR7UlVTVFNSQ30gXAotICAgICAgICAgICAgZmlsZTovLzAwMDUtcnVzdGNfbGx2
bS1kcm9wLW5hdGl2ZS1zeXNyb290LUwtd2hlbi1jcm9zcy1idWlsZGluZy5wYXRjaDtwYXRjaGRp
cj0ke1JVU1RTUkN9IFwKLSAgICAgICAgICAgIGZpbGU6Ly8wMDA2LWFsbG9jdGVzdHMtdXNlLXRo
cmVhZC1sb2NhbC1pbi1jX3N0cl9hbGxvY19lcnJvci5wYXRjaDtwYXRjaGRpcj0ke1JVU1RTUkN9
IFwKLSIKLVNSQ19VUklbcnVzdC5zaGEyNTZzdW1dID0gIjkwZGFiOTBiODA4NGViNTdjMzVhZTJi
MWQwYjcwYzhlNTEzOGFjZTYwMjNiMjJjNjBhNWE0MDBmNTg2ZjYzYjIiCi0KLSMgUG9pbnQgVU5Q
QUNLRElSIGludG8gdGhlIHdvcmstc2hhcmVkIGxvY2F0aW9uIHNvIHJ1c3Qtc291cmNlLmJiIGFu
ZCBhbGwKLSMgY29uc3VtZXJzICh2aWEgUy9SVVNUU1JDKSByZWZlcmVuY2UgYSBzaW5nbGUgc2hh
cmVkIHNvdXJjZSB0cmVlLgotVU5QQUNLRElSID0gIiR7VE1QRElSfS93b3JrLXNoYXJlZC9ydXN0
LXNvdXJjZS0ke1BWfS0ke1BSfS9zb3VyY2VzIgotUlVTVFNSQyA9ICIke1VOUEFDS0RJUn0vcnVz
dGMtJHtQVn0tc3JjIgotUyA9ICIke1JVU1RTUkN9IgotCi1VUFNUUkVBTV9DSEVDS19VUkkgPSAi
aHR0cHM6Ly9mb3JnZS5ydXN0LWxhbmcub3JnL2luZnJhL290aGVyLWluc3RhbGxhdGlvbi1tZXRo
b2RzLmh0bWwiCi1VUFNUUkVBTV9DSEVDS19SRUdFWCA9ICJydXN0Yy0oP1A8cHZlcj5cZCsoXC5c
ZCspKyktc3JjIgpkaWZmIC0tZ2l0IGEvbWV0YS9yZWNpcGVzLWRldnRvb2xzL3J1c3QvcnVzdC1z
b3VyY2VfMS4xMDAuMC5iYiBiL21ldGEvcmVjaXBlcy1kZXZ0b29scy9ydXN0L3J1c3Qtc291cmNl
XzEuMTAwLjAuYmIKZGVsZXRlZCBmaWxlIG1vZGUgMTAwNjQ0CmluZGV4IDU2NDljM2U5MzcuLjAw
MDAwMDAwMDAKLS0tIGEvbWV0YS9yZWNpcGVzLWRldnRvb2xzL3J1c3QvcnVzdC1zb3VyY2VfMS4x
MDAuMC5iYgorKysgL2Rldi9udWxsCkBAIC0xLDEyOCArMCwwIEBACi0jIHJ1c3Qtc291cmNlXyR7
UE59LmJiIC0gU2hhcmVkIHNvdXJjZSByZWNpcGUgZm9yIHRoZSBSdXN0IHRvb2xjaGFpbgotIwot
IyBUaGlzIHJlY2lwZSBmZXRjaGVzLCB1bnBhY2tzLCBhbmQgcGF0Y2hlcyB0aGUgcnVzdGMgc291
cmNlIHRyZWUgaW50byBhCi0jIHdvcmstc2hhcmVkIGxvY2F0aW9uIHNvIHRoYXQgcnVzdCwgY2Fy
Z28sIGxpYnN0ZC1ycywgYW5kIHRoZWlyIG5hdGl2ZS9uYXRpdmVzZGsKLSMgdmFyaWFudHMgYWxs
IHNoYXJlIGEgc2luZ2xlIGNvcHkgb2YgdGhlIHNvdXJjZS4gVGhpcyBlbGltaW5hdGVzIGR1cGxp
Y2F0aW9uCi0jICh1cCB0byAxMSBjb3BpZXMgb2YgdGhlIH40LjIgR0Igc291cmNlIHRyZWUgaW4g
bXVsdGlsaWIgKyBuYXRpdmVzZGsgYnVpbGRzKQotIyBhbmQgc2lnbmlmaWNhbnRseSByZWR1Y2Vz
IGRpc2sgdXNhZ2UgKH40Ni4yIEdCIC0+IH40LjIgR0IgZm9yIHJ1c3RjLXNyYykuCi0jCi0jIE9u
bHkgZG9fZmV0Y2gsIGRvX3VucGFjaywgYW5kIGRvX3BhdGNoIGFyZSBtZWFuaW5nZnVsIGhlcmUu
IEFsbCBvdGhlcgotIyB0YXNrcyBhcmUgZGlzYWJsZWQgc2luY2UgdGhpcyByZWNpcGUgZXhpc3Rz
IHNvbGVseSB0byBwcm92aWRlIHNvdXJjZXMuCi0KLVNVTU1BUlkgPSAiUnVzdCBzb3VyY2VzIgot
SE9NRVBBR0UgPSAiaHR0cDovL3d3dy5ydXN0LWxhbmcub3JnIgotU0VDVElPTiA9ICJkZXZlbCIK
LUxJQ0VOU0UgPSAiVW5pY29kZS0zLjAgQU5EIChBcGFjaGUtMi4wIE9SIE1JVCkiCi1MSUNfRklM
RVNfQ0hLU1VNID0gImZpbGU6Ly9DT1BZUklHSFQ7bWQ1PTExYTM4OTk4MjVmNDM3Njg5NmU0Mzhj
OGM3NTNmOGRjIgotCi0jIFRoaXMgcmVjaXBlIG9ubHkgcHJvdmlkZXMgc291cmNlOyBkaXNhYmxl
IGJ1aWxkL2luc3RhbGwvcGFja2FnaW5nIHRhc2tzCi1kZWx0YXNrIGRvX2NvbmZpZ3VyZQotZGVs
dGFzayBkb19jb21waWxlCi1kZWx0YXNrIGRvX2luc3RhbGwKLWRlbHRhc2sgZG9fcG9wdWxhdGVf
c3lzcm9vdAotZGVsdGFzayBkb19wb3B1bGF0ZV9saWMKLQotIyBQcmV2ZW50IHJtX3dvcmsgZnJv
bSByZW1vdmluZyB0aGUgc2hhcmVkIHNvdXJjZSB0cmVlCi1STV9XT1JLX0VYQ0xVREUgKz0gIiR7
UE59IgotCi1yZXF1aXJlIHJ1c3Qtc291cmNlLmluYwotcmVxdWlyZSBydXN0LXNuYXBzaG90Lmlu
YwotCi1pbmhlcml0IGFsbGFyY2ggbm9wYWNrYWdlcwotCi1QTiA9ICJydXN0LXNvdXJjZS0ke1BW
fSIKLUJQTiA9ICJydXN0LXNvdXJjZSIKLQotIyBQbGFjZSBXT1JLRElSIHVuZGVyIHdvcmstc2hh
cmVkIHNvIGFsbCBjb25zdW1lcnMgcmVmZXJlbmNlIHRoZSBzYW1lIGxvY2F0aW9uCi1XT1JLRElS
ID0gIiR7VE1QRElSfS93b3JrLXNoYXJlZC9ydXN0LXNvdXJjZS0ke1BWfS0ke1BSfSIKLVNTVEFU
RV9TV1NQRUMgPSAic3N0YXRlOnJ1c3Qtc291cmNlOjoke1BWfToke1BSfTo6JHtTU1RBVEVfVkVS
U0lPTn06IgotCi0jIFVzZSB3b3JrLXNoYXJlZCBzdGFtcCBkaXJlY3Rvcnkgc28gc3N0YXRlIGlz
IHNoYXJlZCBhY3Jvc3MgYWxsIGFyY2hpdGVjdHVyZXMKLVNUQU1QID0gIiR7U1RBTVBTX0RJUn0v
d29yay1zaGFyZWQvcnVzdC1zb3VyY2UtJHtQVn0tJHtQUn0iCi1TVEFNUENMRUFOID0gIiR7U1RB
TVBTX0RJUn0vd29yay1zaGFyZWQvcnVzdC1zb3VyY2UtJHtQVn0tKiIKLQotREVQRU5EUyA9ICIi
Ci1QQUNLQUdFUyA9ICIiCi1iYXNlbGliID0gImxpYiIKLVBBQ0tBR0VfQVJDSCA9ICJhbGwiCi0K
LUIgPSAiJHtXT1JLRElSfS9idWlsZCIKLQotIyBydXN0LXNvdXJjZS5iYiBkb2VzIG5vdCBpbmhl
cml0IHJ1c3QtY29tbW9uLmJiY2xhc3MgKGl0IGlzIGFsbGFyY2gvbm9wYWNrYWdlcwotIyBhbmQg
aGFzIG5vIHRvb2xjaGFpbiBkZXBlbmRlbmNpZXMpLCBzbyB3ZSBkZWZpbmUgUlVTVF9CVUlMRF9B
UkNIIGxvY2FsbHkgZm9yCi0jIHNuYXBzaG90IFVSTCByZXNvbHV0aW9uIGluIHJ1c3Qtc25hcHNo
b3QuaW5jLgotUlVTVF9CVUlMRF9BUkNIID0gIiR7QHsncHBjJzogJ3Bvd2VycGMnLCAncHBjNjQn
OiAncG93ZXJwYzY0JywgJ3BwYzY0bGUnOiAncG93ZXJwYzY0bGUnLCAncmlzY3Y2NCc6ICdyaXNj
djY0Z2MnfS5nZXQoZC5nZXRWYXIoJ0JVSUxEX0FSQ0gnKSwgZC5nZXRWYXIoJ0JVSUxEX0FSQ0gn
KSl9IgotCi1FWENMVURFX0ZST01fV09STEQgPSAiMSIKLQotYWRkdGFzayBkb191cGRhdGVfc25h
cHNob3QgYWZ0ZXIgZG9fcGF0Y2gKLWRvX3VwZGF0ZV9zbmFwc2hvdFtub3N0YW1wXSA9ICIxIgot
Ci0jIFJ1biB3aXRoIGBiaXRiYWtlIHJ1c3Qtc291cmNlLSR7UFZ9IC1jIHVwZGF0ZV9zbmFwc2hv
dGAgdG8gdXBkYXRlIGBydXN0LXNuYXBzaG90LmluY2AKLSMgd2l0aCB0aGUgY2hlY2tzdW1zIGZv
ciB0aGUgcnVzdCBzbmFwc2hvdCBhc3NvY2lhdGVkIHdpdGggdGhpcyBydXN0Yy1zcmMgdGFyYmFs
bC4KLXB5dGhvbiBkb191cGRhdGVfc25hcHNob3QoKSB7Ci0gICAgaW1wb3J0IGpzb24KLSAgICBp
bXBvcnQgcmUKLSAgICBpbXBvcnQgc3lzCi0KLSAgICBmcm9tIGNvbGxlY3Rpb25zIGltcG9ydCBk
ZWZhdWx0ZGljdAotCi0gICAga2V5X3ZhbHVlX3BhaXJzID0ge30KLSAgICB3aXRoIG9wZW4ob3Mu
cGF0aC5qb2luKGQuZ2V0VmFyKCJTIiksICJzcmMiLCAic3RhZ2UwIikpIGFzIGY6Ci0gICAgICAg
IGZvciBsaW5lIGluIGY6Ci0gICAgICAgICAgICAjIFNraXAgZW1wdHkgbGluZXMgb3IgY29tbWVu
dHMKLSAgICAgICAgICAgIGlmIG5vdCBsaW5lLnN0cmlwKCkgb3IgbGluZS5zdGFydHN3aXRoKCIj
Iik6Ci0gICAgICAgICAgICAgICAgY29udGludWUKLSAgICAgICAgICAgICMgU3BsaXQgdGhlIGxp
bmUgaW50byBrZXkgYW5kIHZhbHVlIHVzaW5nICc9JyBhcyBzZXBhcmF0b3IKLSAgICAgICAgICAg
IG1hdGNoID0gcmUubWF0Y2gocicoXFMrKVxzKj1ccyooXFMrKScsIGxpbmUuc3RyaXAoKSkKLSAg
ICAgICAgICAgIGlmIG1hdGNoOgotICAgICAgICAgICAgICAgIGtleSA9IG1hdGNoLmdyb3VwKDEp
Ci0gICAgICAgICAgICAgICAgdmFsdWUgPSBtYXRjaC5ncm91cCgyKQotICAgICAgICAgICAgICAg
IGtleV92YWx1ZV9wYWlyc1trZXldID0gdmFsdWUKLSAgICAjIEV4dHJhY3QgdGhlIHJlcXVpcmVk
IHZhbHVlcyBmcm9tIGtleV92YWx1ZV9wYWlycwotICAgIGNvbmZpZ19kaXN0X3NlcnZlciA9IGtl
eV92YWx1ZV9wYWlycy5nZXQoJ2Rpc3Rfc2VydmVyJywgJycpCi0gICAgY29tcGlsZXJfZGF0ZSA9
IGtleV92YWx1ZV9wYWlycy5nZXQoJ2NvbXBpbGVyX2RhdGUnLCAnJykKLSAgICBjb21waWxlcl92
ZXJzaW9uID0ga2V5X3ZhbHVlX3BhaXJzLmdldCgnY29tcGlsZXJfdmVyc2lvbicsICcnKQotCi0g
ICAgc3JjX3VyaSA9IGRlZmF1bHRkaWN0KGxpc3QpCi0gICAgIyBBc3N1bWluZyBjaGVja3N1bXNf
c2hhMjU2IGlzIG5vdyBhIGtleS12YWx1ZSBwYWlyIGxpa2U6IGNoZWNrc3VtX2tleSA9IGNoZWNr
c3VtX3ZhbHVlCi0gICAgZm9yIGssIHYgaW4ga2V5X3ZhbHVlX3BhaXJzLml0ZW1zKCk6Ci0gICAg
ICAgICMgTWF0Y2ggdGhlIHBhdHRlcm4gZm9yIGNoZWNrc3VtcwotICAgICAgICBpZiAiZGlzdCIg
aW4gayBhbmQgInRhci54eiIgaW4gazoKLSAgICAgICAgICAgIG0gPSByZS5zZWFyY2goZiJkaXN0
L3tjb21waWxlcl9kYXRlfS8oP1A8Y29tcG9uZW50Pi4qKS17Y29tcGlsZXJfdmVyc2lvbn0tKD9Q
PGFyY2g+LiopLXVua25vd24tbGludXgtZ251XFwudGFyXFwueHoiLCBrKQotICAgICAgICAgICAg
aWYgbToKLSAgICAgICAgICAgICAgICBjb21wb25lbnQgPSBtLmdyb3VwKCdjb21wb25lbnQnKQot
ICAgICAgICAgICAgICAgIGFyY2ggPSBtLmdyb3VwKCdhcmNoJykKLSAgICAgICAgICAgICAgICBz
cmNfdXJpW2FyY2hdLmFwcGVuZChmIlNSQ19VUklbe2NvbXBvbmVudH0tc25hcHNob3Qte2FyY2h9
LnNoYTI1NnN1bV0gPSBcInt2fVwiIikKLSAgICAjIENyZWF0ZSB0aGUgc25hcHNob3Qgc3RyaW5n
IHdpdGggdGhlIGV4dHJhY3RlZCB2YWx1ZXMKLSAgICBzbmFwc2hvdCA9ICIiIlwKLSMjIFRoaXMg
aXMgaW5mb3JtYXRpb24gb24gdGhlIHJ1c3Qtc25hcHNob3QgKGJpbmFyeSkgdXNlZCB0byBidWls
ZCBvdXIgY3VycmVudCByZWxlYXNlLgotIyMgc25hcHNob3QgaW5mbyBpcyB0YWtlbiBmcm9tIHJ1
c3Qvc3JjL3N0YWdlMAotIyMgUnVzdCBpcyBzZWxmLWhvc3RpbmcgYW5kIGJvb3RzdHJhcHMgaXRz
ZWxmIHdpdGggYSBwcmUtYnVpbHQgcHJldmlvdXMgdmVyc2lvbiBvZiBpdHNlbGYuCi0jIyBUaGUg
ZXhhY3QgKHByZXZpb3VzKSB2ZXJzaW9uIHRoYXQgaGFzIGJlZW4gdXNlZCBpcyBzcGVjaWZpZWQg
aW4gdGhlIHNvdXJjZSB0YXJiYWxsLgotIyMgVGhlIHZlcnNpb24gaXMgcmVwbGljYXRlZCBoZXJl
LgotCi1TTkFQU0hPVF9WRVJTSU9OID0gIiVzIgotCi0iIiIgJSBjb21waWxlcl92ZXJzaW9uCi0g
ICAgIyBBZGQgdGhlIGNoZWNrc3VtIGNvbXBvbmVudHMgdG8gdGhlIHNuYXBzaG90Ci0gICAgZm9y
IGFyY2gsIGNvbXBvbmVudHMgaW4gc3JjX3VyaS5pdGVtcygpOgotICAgICAgICBzbmFwc2hvdCAr
PSAiXG4iLmpvaW4oY29tcG9uZW50cykgKyAiXG5cbiIKLSAgICAjIEFkZCB0aGUgYWRkaXRpb25h
bCBzbmFwc2hvdCBVUklzCi0gICAgc25hcHNob3QgKz0gIiIiXAotU1JDX1VSSSArPSAiIFxcCi0g
ICAgJHtSVVNUX0RJU1RfU0VSVkVSfS9kaXN0LyR7UlVTVF9TVERfU05BUFNIT1R9LnRhci54ejtu
YW1lPXJ1c3Qtc3RkLXNuYXBzaG90LSR7UlVTVF9CVUlMRF9BUkNIfTtzdWJkaXI9cnVzdC1zbmFw
c2hvdC1jb21wb25lbnRzIFxcCi0gICAgJHtSVVNUX0RJU1RfU0VSVkVSfS9kaXN0LyR7UlVTVENf
U05BUFNIT1R9LnRhci54ejtuYW1lPXJ1c3RjLXNuYXBzaG90LSR7UlVTVF9CVUlMRF9BUkNIfTtz
dWJkaXI9cnVzdC1zbmFwc2hvdC1jb21wb25lbnRzIFxcCi0gICAgJHtSVVNUX0RJU1RfU0VSVkVS
fS9kaXN0LyR7Q0FSR09fU05BUFNIT1R9LnRhci54ejtuYW1lPWNhcmdvLXNuYXBzaG90LSR7UlVT
VF9CVUlMRF9BUkNIfTtzdWJkaXI9cnVzdC1zbmFwc2hvdC1jb21wb25lbnRzIFxcCi0iCi0KLVJV
U1RfRElTVF9TRVJWRVIgPSAiJXMiCi0KLVJVU1RfU1REX1NOQVBTSE9UID0gInJ1c3Qtc3RkLSR7
U05BUFNIT1RfVkVSU0lPTn0tJHtSVVNUX0JVSUxEX0FSQ0h9LXVua25vd24tbGludXgtZ251Igot
UlVTVENfU05BUFNIT1QgPSAicnVzdGMtJHtTTkFQU0hPVF9WRVJTSU9OfS0ke1JVU1RfQlVJTERf
QVJDSH0tdW5rbm93bi1saW51eC1nbnUiCi1DQVJHT19TTkFQU0hPVCA9ICJjYXJnby0ke1NOQVBT
SE9UX1ZFUlNJT059LSR7UlVTVF9CVUlMRF9BUkNIfS11bmtub3duLWxpbnV4LWdudSIKLSIiIiAl
IGNvbmZpZ19kaXN0X3NlcnZlcgotICAgICMgV3JpdGUgdGhlIHVwZGF0ZWQgc25hcHNob3QgaW5m
b3JtYXRpb24gdG8gdGhlIHJ1c3Qtc25hcHNob3QuaW5jIGZpbGUKLSAgICB3aXRoIG9wZW4ob3Mu
cGF0aC5qb2luKGQuZ2V0VmFyKCJUSElTRElSIiksICJydXN0LXNuYXBzaG90LmluYyIpLCAidyIp
IGFzIGY6Ci0gICAgICAgIGYud3JpdGUoc25hcHNob3QpCi19Ci0tIAoyLjQ3LjEKCg==

--===============5655797196392936670==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="rust-source-1.100.0-changelog.txt"

Version 1.100.1 (2026-11-27)
==========================

<a id="1.100.1"></a>

- [library: fix regression where some types were not inferred as having
  `Iterator` impls]( )
  - This backports a change to the unstable `const` version of `Iterator`, which
    unintentionally caused existing code to not be seen as implementing
    `Iterator`
    when a valid implementation was present.

- [`Box::into_raw_with_allocator`](https://doc.rust-
  lang.org/stable/std/boxed/struct.Box.html#method.into_raw_with_allocator)
- [`Vec::from_parts_in`](https://doc.rust-
  lang.org/stable/std/vec/struct.Vec.html#method.from_parts_in)

--===============5655797196392936670==--
