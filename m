Received: from a27-23.smtp-out.us-west-2.amazonses.com (a27-23.smtp-out.us-west-2.amazonses.com [54.240.27.23])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.29268.1797055143250723375
 for <openembedded-core@lists.openembedded.org>;
 Fri, 11 Dec 2026 21:59:03 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@yoctoproject.org header.s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky header.b=llXG2a4w;
 dkim=pass header.i=@amazonses.com header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=jGOD045f;
 spf=pass (domain: us-west-2.amazonses.com, ip: 54.240.27.23, mailfrom: 010101a268d5598a-0513f496-ab80-44f1-b3dc-7a90c7cb1c74-000000@us-west-2.amazonses.com)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky; d=yoctoproject.org;
	t=1797055142;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date;
	bh=cCr+Acy7TwMdreV4B7c1QXHIBAs+iOB3kVpKiy99BiI=;
	b=llXG2a4wLHRACjbrg96kj7LoOKUYuMv0Ud/EptfNs7dqQaQQvYEA/tSo6F6iWBou
	OUIelx1d+p/Ihemma+eYmdWkkW+nWyItecCyF8ADW0OCxC58j9f9Y4KYahayoLCkHDV
	ukclM3VvK/jPoJTPWEDTFI3U2UBt7Z/1ln+qcNGo=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1797055142;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date:Feedback-ID;
	bh=cCr+Acy7TwMdreV4B7c1QXHIBAs+iOB3kVpKiy99BiI=;
	b=jGOD045f5YAod5qWyz2jtHTyLQJ6e0Gwny/KD0R4l+PL5DWQmJgVqMLDTG7/DuPo
	5wY4Yb/ZqmHTlTnO+N8UMODLLATpNcGla+i6ykQU6HQO1Cb89SCXxDRUTJHd28SyM8e
	m4BW3sVZaorVkehs9H1nRy/JZGlbtmCss17QfPZ4=
Content-Type: multipart/mixed; boundary="===============2242932506679610372=="
MIME-Version: 1.0
From: auh@yoctoproject.org
To: Sumanth Gavini <sumanth.gavini@windriver.com>
Cc: openembedded-core@lists.openembedded.org
Subject: [AUH] rpm: upgrading to 6.1.1 SUCCEEDED
Message-ID: <010101a268d5598a-0513f496-ab80-44f1-b3dc-7a90c7cb1c74-000000@us-west-2.amazonses.com>
Date: Sat, 12 Dec 2026 05:59:02 +0000
Feedback-ID: ::1.us-west-2.9np3MYPs3fEaOBysGKSlUD4KtcmPijcmS9Az2Hwf7iQ=:AmazonSES
X-SES-Outgoing: 2026.12.12-54.240.27.23
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sat, 12 Dec 2026 05:59:11 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252689

--===============2242932506679610372==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Hello,

this email is a notification from the Auto Upgrade Helper
that the automatic attempt to upgrade the recipe(s) *rpm* to *6.1.1* has Succeeded.

Next steps:
    - apply the patch: git am 0001-rpm-upgrade-6.1.0-6.1.1.patch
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
From 0c4951388a2756b67abe878ed47175177bbb1805 Mon Sep 17 00:00:00 2001
From: Upgrade Helper <auh@yoctoproject.org>
Date: Sat, 12 Dec 2026 05:29:25 +0000
Subject: [PATCH] rpm: upgrade 6.1.0 -> 6.1.1

Temporarily disable regressed sig corruption test
Preparing for 6.1.1 release
Prevent command injection via spec/source basename
Add a test for CVE-2026-95521
Let headers with a plain string as HEADERI18NTABLE pass for now
Add a beginnings of a unit test for the header API
Fix rpopen()/rpclose() and make them more POSIXy
Sanity check symlink info while iterating an archive (CVE-2026-95520)
Reproducer for the CVE, kinda
Enable quiet mode in sequoia-sq
Remove macro expansion from manifest parsing
Add tests for CVE-2026-95519 manifest injection
Prevent shell injection via RubyGem filenames
Rename a parameter name in doUntar()
Drop leftover filename arg from doUncompress()
Let callers pass the basename to doUntar()
Add a variable argument list to rpopen()
Add a missed test for CVE-2026-84838
Add another test for RubyGem extraction
Tighten up tag type validation on header load
Set td->size for i18n strings as well
Harden file signature data population in the rpmfiles API (CVE-2026-103242)
Add a testcase for CVE-2026-103242
Prevent command injection via rpmbuild -t filename
Add tests for CVE-2026-84837 and CVE-2026-84838
Split out archiver and singleroot in rpmuncompress
Define a nicer alias for the archiveType struct
Fix missing quotes in doUncompress()
Fix an ancient and embarrassing thinko in rasprintf()
Prevent command injection via rpmbuild -t
Enable updates in the test-suite image
Hopefully silence scanners about a can't happen situation
Revert "Return unique top directory iff it exists"
Invert conditional in singleRoot()
Refactor singleRoot()
---
 ...Add-a-color-setting-for-mips64_n32-binaries.patch | 10 +++++-----
 ...s.txt-look-for-lua-with-pkg-config-rather-t.patch |  6 +++---
 ...d-an-unsatisfiable-dependency-when-building.patch |  9 +++++----
 ...rdcode-lib-rpm-as-the-installation-path-for.patch |  6 +++---
 .../0001-Do-not-read-config-files-from-HOME.patch    |  2 +-
 ...set-the-PATH-environment-variable-before-ru.patch |  6 +++---
 ...s-installing-execute-package-scriptlets-wit.patch |  8 ++++----
 ...k.c-do-not-insert-payloadflags-into-.rpm-me.patch |  6 +++---
 .../0001-lib-headerfmt.cc-Remove-format-module.patch |  5 +----
 ...saction.c-fix-file-conflicts-for-MIPS64-N32.patch |  4 ++--
 ...-Set-_pkgverify_level-to-digest-as-RCPM-4.2.patch |  9 +++------
 .../0001-tools-elfdeps.cc-Remove-format-module.patch |  7 ++-----
 ...rt-for-prefixing-etc-from-RPM_ETCCONFIGDIR-.patch |  4 ++--
 ...glob.c-avoid-using-GLOB_BRACE-if-undefined-.patch |  6 +++---
 ...-install-the-pkgconfig-dependency-generator.patch |  5 ++++-
 ....c-change-logging-level-around-scriptlets-t.patch | 12 ++++++------
 .../0017-critically-fail-if-post-install-fails.patch |  7 ++-----
 .../rpm/{rpm_6.1.0.bb => rpm_6.1.1.bb}               |  2 +-
 18 files changed, 53 insertions(+), 61 deletions(-)
 rename meta/recipes-devtools/rpm/{rpm_6.1.0.bb => rpm_6.1.1.bb} (99%)

diff --git a/meta/recipes-devtools/rpm/files/0001-Add-a-color-setting-for-mips64_n32-binaries.patch b/meta/recipes-devtools/rpm/files/0001-Add-a-color-setting-for-mips64_n32-binaries.patch
index a808009058..2d07ec8eb5 100644
--- a/meta/recipes-devtools/rpm/files/0001-Add-a-color-setting-for-mips64_n32-binaries.patch
+++ b/meta/recipes-devtools/rpm/files/0001-Add-a-color-setting-for-mips64_n32-binaries.patch
@@ -1,4 +1,4 @@
-From 38e38437e83ed961dc1fa6d5b534bbdaae5b535e Mon Sep 17 00:00:00 2001
+From b3d3eb15ce83cfc31442aca3e1bc0065416eca3d Mon Sep 17 00:00:00 2001
 From: Alexander Kanavin <alex.kanavin@gmail.com>
 Date: Thu, 9 Mar 2017 18:54:02 +0200
 Subject: [PATCH] Add a color setting for mips64_n32 binaries
@@ -11,14 +11,14 @@ Signed-off-by: Robert Yang <liezhi.yang@windriver.com>
 Signed-off-by: Sumanth Gavini <sumanth.gavini@windriver.com>
 ---
  build/rpmfc.cc | 4 ++++
- rpmrc.in      | 2 ++
+ rpmrc.in       | 2 ++
  2 files changed, 6 insertions(+)
 
 diff --git a/build/rpmfc.cc b/build/rpmfc.cc
-index 833e56fa8..d50a3407f 100644
+index 141c7a8bd..7e2b50306 100644
 --- a/build/rpmfc.cc
 +++ b/build/rpmfc.cc
-@@ -690,6 +690,7 @@ static int rpmfcHelper(rpmfc fc, int *fnx, int nfn, const char *proto,
+@@ -698,6 +698,7 @@ static int rpmfcHelper(rpmfc fc, int *fnx, int nfn, const char *proto,
  static const struct rpmfcTokens_s rpmfcTokens[] = {
    { "directory",		RPMFC_INCLUDE },
  
@@ -26,7 +26,7 @@ index 833e56fa8..d50a3407f 100644
    { "ELF 32-bit",		RPMFC_ELF32|RPMFC_INCLUDE },
    { "ELF 64-bit",		RPMFC_ELF64|RPMFC_INCLUDE },
  
-@@ -1191,6 +1192,9 @@ static uint32_t getElfColor(const char *fn)
+@@ -1199,6 +1200,9 @@ static uint32_t getElfColor(const char *fn)
  		color = 0;
  		break;
  	    }
diff --git a/meta/recipes-devtools/rpm/files/0001-CMakeLists.txt-look-for-lua-with-pkg-config-rather-t.patch b/meta/recipes-devtools/rpm/files/0001-CMakeLists.txt-look-for-lua-with-pkg-config-rather-t.patch
index 83552dd5c2..36e22ee76c 100644
--- a/meta/recipes-devtools/rpm/files/0001-CMakeLists.txt-look-for-lua-with-pkg-config-rather-t.patch
+++ b/meta/recipes-devtools/rpm/files/0001-CMakeLists.txt-look-for-lua-with-pkg-config-rather-t.patch
@@ -1,4 +1,4 @@
-From 99d02b8e8ce2c93c10a7924cd7571b76b0f45eb1 Mon Sep 17 00:00:00 2001
+From 9bb255b6523127e1c4eefff6f03e6f3430741c52 Mon Sep 17 00:00:00 2001
 From: Alexander Kanavin <alex@linutronix.de>
 Date: Wed, 29 Nov 2023 14:06:15 +0100
 Subject: [PATCH] CMakeLists.txt: look for lua with pkg-config rather than
@@ -13,10 +13,10 @@ Signed-off-by: Alexander Kanavin <alex@linutronix.de>
  1 file changed, 1 insertion(+), 1 deletion(-)
 
 diff --git a/CMakeLists.txt b/CMakeLists.txt
-index 9a3aba071..08dabffd3 100644
+index 439d32ffa..5588cee87 100644
 --- a/CMakeLists.txt
 +++ b/CMakeLists.txt
-@@ -196,7 +196,7 @@ set(REQFUNCS
+@@ -203,7 +203,7 @@ set(REQFUNCS
  )
  
  find_package(PkgConfig REQUIRED)
diff --git a/meta/recipes-devtools/rpm/files/0001-Do-not-add-an-unsatisfiable-dependency-when-building.patch b/meta/recipes-devtools/rpm/files/0001-Do-not-add-an-unsatisfiable-dependency-when-building.patch
index 63a10df0d5..3e126ec778 100644
--- a/meta/recipes-devtools/rpm/files/0001-Do-not-add-an-unsatisfiable-dependency-when-building.patch
+++ b/meta/recipes-devtools/rpm/files/0001-Do-not-add-an-unsatisfiable-dependency-when-building.patch
@@ -1,7 +1,8 @@
-From dc40261464de1a1799704967906f5bd113b53793 Mon Sep 17 00:00:00 2001
+From b3877f34129a5059340c31b3518da22aa8616824 Mon Sep 17 00:00:00 2001
 From: Alexander Kanavin <alex.kanavin@gmail.com>
 Date: Mon, 9 Jan 2017 18:52:11 +0200
 Subject: [PATCH] Do not add an unsatisfiable dependency when building rpms in
+
  a short-circuited way.
 
 Upstream permits short-circuiting only for local testing; Yocto on the other
@@ -18,11 +19,11 @@ Signed-off-by: Sumanth Gavini <sumanth.gavini@windriver.com>
  1 file changed, 4 deletions(-)
 
 diff --git a/build/pack.cc b/build/pack.cc
-index 49c9d0a58..b1cda6d75 100644
+index 9045de391..b89b8f273 100644
 --- a/build/pack.cc
 +++ b/build/pack.cc
-@@ -805,10 +805,6 @@ static rpmRC packageBinary(rpmSpec spec, Package pkg, const char *cookie, int ch
-	headerPutBin(pkg->header, RPMTAG_SOURCESIGMD5, spec->sourcePkgId,16);
+@@ -800,10 +800,6 @@ static rpmRC packageBinary(rpmSpec spec, Package pkg, const char *cookie, int ch
+ 	headerPutBin(pkg->header, RPMTAG_SOURCESIGMD5, spec->sourcePkgId,16);
      }
  
 -    if (cheating) {
diff --git a/meta/recipes-devtools/rpm/files/0001-Do-not-hardcode-lib-rpm-as-the-installation-path-for.patch b/meta/recipes-devtools/rpm/files/0001-Do-not-hardcode-lib-rpm-as-the-installation-path-for.patch
index ecb222592c..2e962167f1 100644
--- a/meta/recipes-devtools/rpm/files/0001-Do-not-hardcode-lib-rpm-as-the-installation-path-for.patch
+++ b/meta/recipes-devtools/rpm/files/0001-Do-not-hardcode-lib-rpm-as-the-installation-path-for.patch
@@ -1,4 +1,4 @@
-From 651310691a8a41ab3a766545c53b69e6e0c4f88d Mon Sep 17 00:00:00 2001
+From 09493f319859a96ab653ee0c99bdb362c357306e Mon Sep 17 00:00:00 2001
 From: Alexander Kanavin <alex.kanavin@gmail.com>
 Date: Mon, 27 Feb 2017 09:43:30 +0200
 Subject: [PATCH] Do not hardcode "lib/rpm" as the installation path for
@@ -19,10 +19,10 @@ Signed-off-by: Robert Yang <liezhi.yang@windriver.com>
 Signed-off-by: Sumanth Gavini <sumanth.gavini@windriver.com>
 ---
  CMakeLists.txt | 2 +-
- 1 files changed, 1 insertions(+), 1 deletions(-)
+ 1 file changed, 1 insertion(+), 1 deletion(-)
 
 diff --git a/CMakeLists.txt b/CMakeLists.txt
-index e2a1c5c0b..7e821b1ee 100644
+index f640bdebd..439d32ffa 100644
 --- a/CMakeLists.txt
 +++ b/CMakeLists.txt
 @@ -41,7 +41,7 @@ option(WITH_LIBLZMA "Build with liblzma support" ON)
diff --git a/meta/recipes-devtools/rpm/files/0001-Do-not-read-config-files-from-HOME.patch b/meta/recipes-devtools/rpm/files/0001-Do-not-read-config-files-from-HOME.patch
index ae47499e22..a1eb32c182 100644
--- a/meta/recipes-devtools/rpm/files/0001-Do-not-read-config-files-from-HOME.patch
+++ b/meta/recipes-devtools/rpm/files/0001-Do-not-read-config-files-from-HOME.patch
@@ -1,4 +1,4 @@
-From 874679725c443e5d73e3a33d1158ab25442c8a5f Mon Sep 17 00:00:00 2001
+From cb12e7ecbb46889b53a1eb9208585164cddcc46a Mon Sep 17 00:00:00 2001
 From: Alexander Kanavin <alex.kanavin@gmail.com>
 Date: Tue, 10 Jan 2017 14:11:30 +0200
 Subject: [PATCH] Do not read config files from $HOME
diff --git a/meta/recipes-devtools/rpm/files/0001-Do-not-reset-the-PATH-environment-variable-before-ru.patch b/meta/recipes-devtools/rpm/files/0001-Do-not-reset-the-PATH-environment-variable-before-ru.patch
index 05c8b79f29..26aa890be1 100644
--- a/meta/recipes-devtools/rpm/files/0001-Do-not-reset-the-PATH-environment-variable-before-ru.patch
+++ b/meta/recipes-devtools/rpm/files/0001-Do-not-reset-the-PATH-environment-variable-before-ru.patch
@@ -1,4 +1,4 @@
-From 4cf76bb57d3480420e734da99a5c839ac3a9976a Mon Sep 17 00:00:00 2001
+From be23f11d00981758ef5bf5f1bb8ea7ef3b06b6ac Mon Sep 17 00:00:00 2001
 From: Alexander Kanavin <alex.kanavin@gmail.com>
 Date: Fri, 20 Jan 2017 13:32:06 +0200
 Subject: [PATCH] Do not reset the PATH environment variable before running
@@ -17,10 +17,10 @@ Signed-off-by: Sumanth Gavini<sumanth.gavini@windriver.com>
  1 file changed, 1 insertion(+), 1 deletion(-)
 
 diff --git a/lib/rpmscript.cc b/lib/rpmscript.cc
-index b75a62085..2d7a4c889 100644
+index 0124ac756..ad257b7ab 100644
 --- a/lib/rpmscript.cc
 +++ b/lib/rpmscript.cc
-@@ -260,7 +260,7 @@ static void doScriptExec(ARGV_const_t argv, ARGV_const_t prefixes,
+@@ -277,7 +277,7 @@ static void doScriptExec(ARGV_const_t argv, ARGV_const_t prefixes,
  	if (ipath && ipath[5] != '%')
  	    path = ipath;
  
diff --git a/meta/recipes-devtools/rpm/files/0001-When-cross-installing-execute-package-scriptlets-wit.patch b/meta/recipes-devtools/rpm/files/0001-When-cross-installing-execute-package-scriptlets-wit.patch
index 90f5322573..f4d21bc4a1 100644
--- a/meta/recipes-devtools/rpm/files/0001-When-cross-installing-execute-package-scriptlets-wit.patch
+++ b/meta/recipes-devtools/rpm/files/0001-When-cross-installing-execute-package-scriptlets-wit.patch
@@ -1,4 +1,4 @@
-From 3603cf181b69ab1e0077dcd8a124e669dcb9dd9c Mon Sep 17 00:00:00 2001
+From 03a773ffbee6ff8438b3cb3bc242bb535020a611 Mon Sep 17 00:00:00 2001
 From: Alexander Kanavin <alex.kanavin@gmail.com>
 Date: Tue, 17 Jan 2017 14:07:17 +0200
 Subject: [PATCH] When cross-installing, execute package scriptlets without
@@ -34,10 +34,10 @@ Signed-off-by: Sumanth Gavini <sumanth.gavini@windriver.com>
  1 file changed, 7 insertions(+), 2 deletions(-)
 
 diff --git a/lib/rpmscript.cc b/lib/rpmscript.cc
-index b75a62085..7d667b7f5 100644
+index 4ff6700a8..0124ac756 100644
 --- a/lib/rpmscript.cc
 +++ b/lib/rpmscript.cc
-@@ -456,8 +456,7 @@ exit:
+@@ -473,8 +473,7 @@ exit:
  	Fclose(out);	/* XXX dup'd STDOUT_FILENO */
  
      if (fn) {
@@ -47,7 +47,7 @@ index b75a62085..7d667b7f5 100644
  	free(fn);
      }
      free(mline);
-@@ -491,7 +490,13 @@ rpmRC rpmScriptRun(rpmScript script, int arg1, int arg2, FD_t scriptFd,
+@@ -508,7 +507,13 @@ rpmRC rpmScriptRun(rpmScript script, int arg1, int arg2, FD_t scriptFd,
  
      if (rc != RPMRC_FAIL) {
  	if (script_type & RPMSCRIPTLET_EXEC) {
diff --git a/meta/recipes-devtools/rpm/files/0001-build-pack.c-do-not-insert-payloadflags-into-.rpm-me.patch b/meta/recipes-devtools/rpm/files/0001-build-pack.c-do-not-insert-payloadflags-into-.rpm-me.patch
index fe4e029830..f2a787f69e 100644
--- a/meta/recipes-devtools/rpm/files/0001-build-pack.c-do-not-insert-payloadflags-into-.rpm-me.patch
+++ b/meta/recipes-devtools/rpm/files/0001-build-pack.c-do-not-insert-payloadflags-into-.rpm-me.patch
@@ -1,4 +1,4 @@
-From e688eb54fd54d65181e94b854b3568d99cbf3a24 Mon Sep 17 00:00:00 2001
+From a71ba0d757a24aa39d9d7b421fccc5b495dbb69d Mon Sep 17 00:00:00 2001
 From: Alexander Kanavin <alex@linutronix.de>
 Date: Tue, 31 Aug 2021 10:37:05 +0200
 Subject: [PATCH] build/pack.cc: do not insert payloadflags into .rpm metadata
@@ -18,10 +18,10 @@ Signed-off-by: Sumanth Gavini <sumanth.gavini@windriver.com>
  1 file changed, 1 insertion(+), 1 deletion(-)
 
 diff --git a/build/pack.cc b/build/pack.cc
-index b1cda6d75..1425d27ba 100644
+index b89b8f273..0d1017e53 100644
 --- a/build/pack.cc
 +++ b/build/pack.cc
-@@ -338,7 +338,7 @@ static char *getIOFlags(Package pkg)
+@@ -333,7 +333,7 @@ static char *getIOFlags(Package pkg)
  	    headerPutString(pkg->header, RPMTAG_PAYLOADCOMPRESSOR, compr);
  	buf = xstrdup(rpmio_flags);
  	buf[s - rpmio_flags] = '\0';
diff --git a/meta/recipes-devtools/rpm/files/0001-lib-headerfmt.cc-Remove-format-module.patch b/meta/recipes-devtools/rpm/files/0001-lib-headerfmt.cc-Remove-format-module.patch
index 895e305a9d..c111ebf998 100644
--- a/meta/recipes-devtools/rpm/files/0001-lib-headerfmt.cc-Remove-format-module.patch
+++ b/meta/recipes-devtools/rpm/files/0001-lib-headerfmt.cc-Remove-format-module.patch
@@ -1,4 +1,4 @@
-From b956b03412ff099c7bf2858ece95f856ebbb10f5 Mon Sep 17 00:00:00 2001
+From c1e6d83ae49cb63aa3b0c2bacfacaf0466a16b8a Mon Sep 17 00:00:00 2001
 From: Sumanth Gavini <sumanth.gavini@windriver.com>
 Date: Thu, 19 Nov 2026 13:44:22 +0000
 Subject: [PATCH] lib/headerfmt.cc: Remove format module
@@ -37,6 +37,3 @@ index a188d052b..132cb02da 100644
  
  	rasprintf(&tval, fmtbuf.c_str(), val);
  	free(val);
--- 
-2.54.0
-
diff --git a/meta/recipes-devtools/rpm/files/0001-lib-transaction.c-fix-file-conflicts-for-MIPS64-N32.patch b/meta/recipes-devtools/rpm/files/0001-lib-transaction.c-fix-file-conflicts-for-MIPS64-N32.patch
index 5dc059493c..8b356a3211 100644
--- a/meta/recipes-devtools/rpm/files/0001-lib-transaction.c-fix-file-conflicts-for-MIPS64-N32.patch
+++ b/meta/recipes-devtools/rpm/files/0001-lib-transaction.c-fix-file-conflicts-for-MIPS64-N32.patch
@@ -1,4 +1,4 @@
-From ad530868e37f09e9236c085d25a834304750704b Mon Sep 17 00:00:00 2001
+From c85bc74fe93abff176376d149f171ddc2ea0d98c Mon Sep 17 00:00:00 2001
 From: Changqing Li <changqing.li@windriver.com>
 Date: Thu, 7 May 2020 17:40:58 +0800
 Subject: [PATCH] lib/transaction.cc: fix file conflicts for MIPS64 N32
@@ -36,7 +36,7 @@ Signed-off-by: Sumanth Gavini <sumanth.gavini@windriver.com>
  1 file changed, 12 insertions(+), 1 deletion(-)
 
 diff --git a/lib/transaction.cc b/lib/transaction.cc
-index de7cdabb2..697268733 100644
+index 4d8ba53af..edb2e3c23 100644
 --- a/lib/transaction.cc
 +++ b/lib/transaction.cc
 @@ -375,7 +375,18 @@ static int handleColorConflict(rpmts ts,
diff --git a/meta/recipes-devtools/rpm/files/0001-macros.in-Set-_pkgverify_level-to-digest-as-RCPM-4.2.patch b/meta/recipes-devtools/rpm/files/0001-macros.in-Set-_pkgverify_level-to-digest-as-RCPM-4.2.patch
index 500a667a1b..206ec6d5ef 100644
--- a/meta/recipes-devtools/rpm/files/0001-macros.in-Set-_pkgverify_level-to-digest-as-RCPM-4.2.patch
+++ b/meta/recipes-devtools/rpm/files/0001-macros.in-Set-_pkgverify_level-to-digest-as-RCPM-4.2.patch
@@ -1,4 +1,4 @@
-From 1cb53934b83b794c319813106c9f12d75cce66d2 Mon Sep 17 00:00:00 2001
+From 433601fe9a4b5acf769b20109dcf370b97c80d0d Mon Sep 17 00:00:00 2001
 From: Robert Yang <liezhi.yang@windriver.com>
 Date: Sun, 18 Jan 2026 19:24:42 -0800
 Subject: [PATCH] macros.in: Set _pkgverify_level to digest as RPM 4.20.1
@@ -18,10 +18,10 @@ Signed-off-by: Sumanth Gavini <sumanth.gavini@windriver.com>
  1 file changed, 1 insertion(+), 1 deletion(-)
 
 diff --git a/macros.in b/macros.in
-index 38066f00c..7fe00ad09 100644
+index d29f3d61f..f3e07c379 100644
 --- a/macros.in
 +++ b/macros.in
-@@ -680,7 +680,7 @@ Supplements:   (%{name} = %{version}-%{release} and langpacks-%{1})\
+@@ -683,7 +683,7 @@ Supplements:   (%{name} = %{version}-%{release} and langpacks-%{1})\
  # signature	require valid signature(s)
  # digest	require valid digest(s)
  # none		traditional rpm behavior, nothing required
@@ -30,6 +30,3 @@ index 38066f00c..7fe00ad09 100644
  
  # Disabler flags for package verification (similar to vsflags)
  # Set to 0x0 for full compatibility with v4 packages.
--- 
-2.49.0
-
diff --git a/meta/recipes-devtools/rpm/files/0001-tools-elfdeps.cc-Remove-format-module.patch b/meta/recipes-devtools/rpm/files/0001-tools-elfdeps.cc-Remove-format-module.patch
index 25f5496bde..73f07cdfda 100644
--- a/meta/recipes-devtools/rpm/files/0001-tools-elfdeps.cc-Remove-format-module.patch
+++ b/meta/recipes-devtools/rpm/files/0001-tools-elfdeps.cc-Remove-format-module.patch
@@ -1,4 +1,4 @@
-From 3536ef6bb74144cf9dce10200cd62c2ad9f7cae4 Mon Sep 17 00:00:00 2001
+From 49235434d3568077036b0c00edb9b7f3131337ed Mon Sep 17 00:00:00 2001
 From: Robert Yang <liezhi.yang@windriver.com>
 Date: Thu, 15 Jan 2026 19:36:17 -0800
 Subject: [PATCH] tools/elfdeps.cc: Remove format module
@@ -14,7 +14,7 @@ Signed-off-by: Sumanth Gavini <sumanth.gavini@windriver.com>
  1 file changed, 1 insertion(+), 2 deletions(-)
 
 diff --git a/tools/elfdeps.cc b/tools/elfdeps.cc
-index 17884b24e..33ff8d740 100644
+index 109f7883a..0eecc76b7 100644
 --- a/tools/elfdeps.cc
 +++ b/tools/elfdeps.cc
 @@ -1,6 +1,5 @@
@@ -33,6 +33,3 @@ index 17884b24e..33ff8d740 100644
  	addDep(deps, dep);
      }
  }
--- 
-2.49.0
-
diff --git a/meta/recipes-devtools/rpm/files/0002-Add-support-for-prefixing-etc-from-RPM_ETCCONFIGDIR-.patch b/meta/recipes-devtools/rpm/files/0002-Add-support-for-prefixing-etc-from-RPM_ETCCONFIGDIR-.patch
index 1004253ff8..e98a812fa2 100644
--- a/meta/recipes-devtools/rpm/files/0002-Add-support-for-prefixing-etc-from-RPM_ETCCONFIGDIR-.patch
+++ b/meta/recipes-devtools/rpm/files/0002-Add-support-for-prefixing-etc-from-RPM_ETCCONFIGDIR-.patch
@@ -1,4 +1,4 @@
-From 7cc1c8cfcc620dec284204be0ae4416fd9fed95d Mon Sep 17 00:00:00 2001
+From 28093e9b685c98d060e8e87dc0e65871d167f905 Mon Sep 17 00:00:00 2001
 From: Alexander Kanavin <alex.kanavin@gmail.com>
 Date: Fri, 20 Jan 2017 13:33:05 +0200
 Subject: [PATCH] Add support for prefixing /etc from RPM_ETCCONFIGDIR
@@ -18,7 +18,7 @@ Signed-off-by: Sumanth Gavini <sumanth.gavini@windriver.com>
  1 file changed, 13 insertions(+), 5 deletions(-)
 
 diff --git a/lib/rpmrc.cc b/lib/rpmrc.cc
-index cea6f4bc5..e6cf21e1b 100644
+index cea6f4bc5..3aab665b4 100644
 --- a/lib/rpmrc.cc
 +++ b/lib/rpmrc.cc
 @@ -386,11 +386,14 @@ static void setDefaults(void)
diff --git a/meta/recipes-devtools/rpm/files/0002-rpmio-rpmglob.c-avoid-using-GLOB_BRACE-if-undefined-.patch b/meta/recipes-devtools/rpm/files/0002-rpmio-rpmglob.c-avoid-using-GLOB_BRACE-if-undefined-.patch
index 59855466da..a94df90c8d 100644
--- a/meta/recipes-devtools/rpm/files/0002-rpmio-rpmglob.c-avoid-using-GLOB_BRACE-if-undefined-.patch
+++ b/meta/recipes-devtools/rpm/files/0002-rpmio-rpmglob.c-avoid-using-GLOB_BRACE-if-undefined-.patch
@@ -1,4 +1,4 @@
-From d8972ff7fa0a30e199144ba135223bf561874e01 Mon Sep 17 00:00:00 2001
+From 85c316e9e4919940ba4e5b9569c8e3b12bf52772 Mon Sep 17 00:00:00 2001
 From: Alexander Kanavin <alex@linutronix.de>
 Date: Tue, 16 Jan 2024 09:59:26 +0100
 Subject: [PATCH] rpmio/rpmglob.cc: avoid using GLOB_BRACE if undefined by C
@@ -20,10 +20,10 @@ Signed-off-by: Sumanth Gavini <sumanth.gavini@windriver.com>
  1 file changed, 6 insertions(+)
 
 diff --git a/rpmio/rpmglob.cc b/rpmio/rpmglob.cc
-index eb439cad8..1eef0b851 100644
+index 90426b7a9..d749dd8f8 100644
 --- a/rpmio/rpmglob.cc
 +++ b/rpmio/rpmglob.cc
-@@ -33,6 +33,12 @@
+@@ -31,6 +31,12 @@
  
  #include "debug.h"
  
diff --git a/meta/recipes-devtools/rpm/files/0003-Do-not-install-the-pkgconfig-dependency-generator.patch b/meta/recipes-devtools/rpm/files/0003-Do-not-install-the-pkgconfig-dependency-generator.patch
index ca2bc9f270..d3bf1c3b0e 100644
--- a/meta/recipes-devtools/rpm/files/0003-Do-not-install-the-pkgconfig-dependency-generator.patch
+++ b/meta/recipes-devtools/rpm/files/0003-Do-not-install-the-pkgconfig-dependency-generator.patch
@@ -1,5 +1,6 @@
+From d9df8aa9717741a5a60d9331fa689c65adf74a1b Mon Sep 17 00:00:00 2001
 From: Sumanth Gavini <sumanth.gavini@windriver.com>
-Date: Fri, 29 Aug 2026 00:00:00 -0700
+Date: Sat, 29 Aug 2026 00:00:00 -0700
 Subject: [PATCH] Do not install the pkgconfig dependency generator
 
 RPM 6 dropped the external __find_requires/__find_provides generator and
@@ -32,6 +33,7 @@ Signed-off-by: Sumanth Gavini <sumanth.gavini@windriver.com>
  2 files changed, 1 insertion(+), 2 deletions(-)
 
 diff --git a/fileattrs/CMakeLists.txt b/fileattrs/CMakeLists.txt
+index e27797aaa..79082b3ec 100644
 --- a/fileattrs/CMakeLists.txt
 +++ b/fileattrs/CMakeLists.txt
 @@ -1,6 +1,6 @@
@@ -43,6 +45,7 @@ diff --git a/fileattrs/CMakeLists.txt b/fileattrs/CMakeLists.txt
  	DESTINATION ${RPM_CONFIGDIR}/fileattrs
  )
 diff --git a/scripts/CMakeLists.txt b/scripts/CMakeLists.txt
+index 717c59c3c..677530c7f 100644
 --- a/scripts/CMakeLists.txt
 +++ b/scripts/CMakeLists.txt
 @@ -5,7 +5,6 @@ install(PROGRAMS
diff --git a/meta/recipes-devtools/rpm/files/0016-rpmscript.c-change-logging-level-around-scriptlets-t.patch b/meta/recipes-devtools/rpm/files/0016-rpmscript.c-change-logging-level-around-scriptlets-t.patch
index 84f909c68b..ecb23b018b 100644
--- a/meta/recipes-devtools/rpm/files/0016-rpmscript.c-change-logging-level-around-scriptlets-t.patch
+++ b/meta/recipes-devtools/rpm/files/0016-rpmscript.c-change-logging-level-around-scriptlets-t.patch
@@ -1,4 +1,4 @@
-From 452b696ea3e1975ea30cf7a92678aa4b316e6300 Mon Sep 17 00:00:00 2001
+From 6651d575d96364b297c1e9c8c5c302d25f73b3ec Mon Sep 17 00:00:00 2001
 From: Alexander Kanavin <alex.kanavin@gmail.com>
 Date: Thu, 10 Jan 2019 18:14:18 +0100
 Subject: [PATCH] rpmscript.cc: change logging level around scriptlets to INFO
@@ -19,10 +19,10 @@ Signed-off-by: Sumanth Gavini <sumanth.gavini@windriver.com>
  1 file changed, 4 insertions(+), 4 deletions(-)
 
 diff --git a/lib/rpmscript.cc b/lib/rpmscript.cc
-index fe5fc9138..861fd8ca8 100644
+index ad257b7ab..e7db4c659 100644
 --- a/lib/rpmscript.cc
 +++ b/lib/rpmscript.cc
-@@ -299,7 +299,7 @@ static char * writeScript(const char *cmd, const char *script)
+@@ -316,7 +316,7 @@ static char * writeScript(const char *cmd, const char *script)
      if (Ferror(fd))
  	goto exit;
  
@@ -31,7 +31,7 @@ index fe5fc9138..861fd8ca8 100644
  	static const char set_x[] = "set -x\n";
  	/* Assume failures will be caught by the write below */
  	Fwrite(set_x, sizeof(set_x[0]), sizeof(set_x)-1, fd);
-@@ -330,7 +330,7 @@ static rpmRC runExtScript(rpmPlugins plugins, ARGV_const_t prefixes,
+@@ -347,7 +347,7 @@ static rpmRC runExtScript(rpmPlugins plugins, ARGV_const_t prefixes,
      char *mline = NULL;
      rpmRC rc = RPMRC_FAIL;
  
@@ -40,7 +40,7 @@ index fe5fc9138..861fd8ca8 100644
  
      if (script->body) {
  	fn = writeScript(*argvp[0], script->body);
-@@ -382,7 +382,7 @@ static rpmRC runExtScript(rpmPlugins plugins, ARGV_const_t prefixes,
+@@ -399,7 +399,7 @@ static rpmRC runExtScript(rpmPlugins plugins, ARGV_const_t prefixes,
  		script->descr, strerror(errno));
  	goto exit;
      } else if (pid == 0) {/* Child */
@@ -49,7 +49,7 @@ index fe5fc9138..861fd8ca8 100644
  	       script->descr, *argvp[0], (unsigned)getpid());
  
  	fclose(in);
-@@ -426,7 +426,7 @@ static rpmRC runExtScript(rpmPlugins plugins, ARGV_const_t prefixes,
+@@ -443,7 +443,7 @@ static rpmRC runExtScript(rpmPlugins plugins, ARGV_const_t prefixes,
  	reaped = waitpid(pid, &status, 0);
      } while (reaped == -1 && errno == EINTR);
  
diff --git a/meta/recipes-devtools/rpm/files/0017-critically-fail-if-post-install-fails.patch b/meta/recipes-devtools/rpm/files/0017-critically-fail-if-post-install-fails.patch
index 05e8ba0cf5..db223cdc07 100644
--- a/meta/recipes-devtools/rpm/files/0017-critically-fail-if-post-install-fails.patch
+++ b/meta/recipes-devtools/rpm/files/0017-critically-fail-if-post-install-fails.patch
@@ -1,4 +1,4 @@
-From 390841ea7870408826fbddacf50f07a70778a22b Mon Sep 17 00:00:00 2001
+From 67a3c97c9ac652e52d14b590e16132bc3ef4ee8c Mon Sep 17 00:00:00 2001
 From: Adam Duskett <adam.duskett@amarulasolutions.com>
 Date: Thu, 30 Jul 2026 12:48:24 +0200
 Subject: [PATCH] critically fail if post-install fails
@@ -17,7 +17,7 @@ Signed-off-by: Adam Duskett <adam.duskett@amarulasolutions.com>
  1 file changed, 1 insertion(+), 1 deletion(-)
 
 diff --git a/lib/rpmscript.cc b/lib/rpmscript.cc
-index 97bd8da62..a354d944c 100644
+index e7db4c659..315a7e43a 100644
 --- a/lib/rpmscript.cc
 +++ b/lib/rpmscript.cc
 @@ -60,7 +60,7 @@ static const struct scriptInfo_s scriptInfo[] = {
@@ -29,6 +29,3 @@ index 97bd8da62..a354d944c 100644
      { RPMSCRIPT_POSTUN, "postun", 0,
  	RPMTAG_POSTUN, RPMTAG_POSTUNPROG, RPMTAG_POSTUNFLAGS,
  	0, },
--- 
-2.55.0
-
diff --git a/meta/recipes-devtools/rpm/rpm_6.1.0.bb b/meta/recipes-devtools/rpm/rpm_6.1.1.bb
similarity index 99%
rename from meta/recipes-devtools/rpm/rpm_6.1.0.bb
rename to meta/recipes-devtools/rpm/rpm_6.1.1.bb
index 3c97b4d8ab..0a8e42db06 100644
--- a/meta/recipes-devtools/rpm/rpm_6.1.0.bb
+++ b/meta/recipes-devtools/rpm/rpm_6.1.1.bb
@@ -45,7 +45,7 @@ SRC_URI = "git://github.com/rpm-software-management/rpm;protocol=https;branch=rp
            "
 
 PE = "1"
-SRCREV = "f832c7e69945248dd5bcfcacfd10c176ee300fa2"
+SRCREV = "2522d6d20aea9e2e3c9ea12c6f1e4ab8410b125f"
 
 DEPENDS = "lua libgcrypt file popt xz bzip2 elfutils python3 sqlite3 zstd scdoc-native"
 DEPENDS:append:class-native = " file-replacement-native bzip2-replacement-native"
-- 
2.47.1


--===============2242932506679610372==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff.txt"

packages/x86-64-v3-poky-linux/gcc/gcc-doc: PKGSIZE changed from 117855 to 3364129 (+2754%)
packages/x86-64-v3-poky-linux/rpm/python3-rpm: FILELIST: removed "/usr/lib/python3.15/site-packages/rpm-6.1.0-py3.15.egg-info", added "/usr/lib/python3.15/site-packages/rpm-6.1.1-py3.15.egg-info"
packages/x86-64-v3-poky-linux/rpm/rpm-build: FILELIST: removed "/usr/lib/librpmbuild.so.10.8.0", added "/usr/lib/librpmbuild.so.10.8.1"
packages/x86-64-v3-poky-linux/rpm/rpm-sign: FILELIST: removed "/usr/lib/librpmsign.so.10.8.0", added "/usr/lib/librpmsign.so.10.8.1"
packages/x86-64-v3-poky-linux/rpm/rpm: FILELIST: removed "/usr/lib/rpm/rpmpopt-6.1.0 /usr/lib/librpmio.so.10.8.0 /usr/lib/librpm.so.10.8.0", added "/usr/lib/rpm/rpmpopt-6.1.1 /usr/lib/librpmio.so.10.8.1 /usr/lib/librpm.so.10.8.1"
Changes to packages/x86-64-v3-poky-linux/rpm (sysroot):
  /usr/lib/librpmbuild.so.10 changed symlink target from librpmbuild.so.10.8.0 to librpmbuild.so.10.8.1
  /usr/lib/librpmio.so.10 changed symlink target from librpmio.so.10.8.0 to librpmio.so.10.8.1
  /usr/lib/librpmsign.so.10 changed symlink target from librpmsign.so.10.8.0 to librpmsign.so.10.8.1
  /usr/lib/librpm.so.10 changed symlink target from librpm.so.10.8.0 to librpm.so.10.8.1
  /usr/lib/librpmbuild.so.10.8.0 moved to /usr/lib/librpmbuild.so.10.8.1
  /usr/lib/librpmio.so.10.8.0 moved to /usr/lib/librpmio.so.10.8.1
  /usr/lib/librpmsign.so.10.8.0 moved to /usr/lib/librpmsign.so.10.8.1
  /usr/lib/librpm.so.10.8.0 moved to /usr/lib/librpm.so.10.8.1
  /usr/lib/python3.15/site-packages/rpm-6.1.0-py3.15.egg-info moved to /usr/lib/python3.15/site-packages/rpm-6.1.1-py3.15.egg-info
  /usr/lib/rpm/rpmpopt-6.1.0 moved to /usr/lib/rpm/rpmpopt-6.1.1
Changes to packages/x86_64-linux/rpm-native (sysroot):
  /usr/lib/librpmbuild.so.10 changed symlink target from librpmbuild.so.10.8.0 to librpmbuild.so.10.8.1
  /usr/lib/librpmio.so.10 changed symlink target from librpmio.so.10.8.0 to librpmio.so.10.8.1
  /usr/lib/librpmsign.so.10 changed symlink target from librpmsign.so.10.8.0 to librpmsign.so.10.8.1
  /usr/lib/librpm.so.10 changed symlink target from librpm.so.10.8.0 to librpm.so.10.8.1
  /usr/lib/librpmbuild.so.10.8.0 moved to /usr/lib/librpmbuild.so.10.8.1
  /usr/lib/librpmio.so.10.8.0 moved to /usr/lib/librpmio.so.10.8.1
  /usr/lib/librpmsign.so.10.8.0 moved to /usr/lib/librpmsign.so.10.8.1
  /usr/lib/librpm.so.10.8.0 moved to /usr/lib/librpm.so.10.8.1
  /usr/lib/python3.15/site-packages/rpm-6.1.0-py3.15.egg-info moved to /usr/lib/python3.15/site-packages/rpm-6.1.1-py3.15.egg-info
  /usr/lib/rpm/rpmpopt-6.1.0 moved to /usr/lib/rpm/rpmpopt-6.1.1

--===============2242932506679610372==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff-full.txt"

packages/all-poky-linux/ca-certificates/ca-certificates-dev: FILES: removed "/lib/*.o /lib/lib*.so /lib/*.la"
packages/all-poky-linux/ca-certificates/ca-certificates-staticdev: FILES: removed "/lib/*.a"
packages/all-poky-linux/ca-certificates/ca-certificates: FILES: removed "/bin/* /sbin/* /lib/*.so.*", added "/usr/lib/*.so.*"
packages/all-poky-linux/tzdata/tzdata: FILES: removed "/bin/* /sbin/* /lib/*.so.*", added "/usr/lib/*.so.*"
packages/x86-64-v3-poky-linux/gcc/gcc-doc: PKGSIZE changed from 117855 to 3364129 (+2754%)
packages/x86-64-v3-poky-linux/rpm: SRC_URI changed from "git://github.com/rpm-software-management/rpm;protocol=https;branch=rpm-6.1.x;tag=rpm-6.1.0-release file://0001-Do-not-add-an-unsatisfiable-dependency-when-building.patch file://0001-Do-not-read-config-files-from-HOME.patch file://0001-When-cross-installing-execute-package-scriptlets-wit.patch file://0001-Do-not-reset-the-PATH-environment-variable-before-ru.patch file://0002-Add-support-for-prefixing-etc-from-RPM_ETCCONFIGDIR-.patch file://0001-Do-not-hardcode-lib-rpm-as-the-installation-path-for.patch file://0001-Add-a-color-setting-for-mips64_n32-binaries.patch file://0016-rpmscript.c-change-logging-level-around-scriptlets-t.patch file://0001-lib-transaction.c-fix-file-conflicts-for-MIPS64-N32.patch file://0001-build-pack.c-do-not-insert-payloadflags-into-.rpm-me.patch file://0001-CMakeLists.txt-look-for-lua-with-pkg-config-rather-t.patch file://0002-rpmio-rpmglob.c-avoid-using-GLOB_BRACE-if-undefined-.patch file://0001-tools-
 elfdeps.cc-Remove-format-module.patch file://0001-lib-headerfmt.cc-Remove-format-module.patch file://0001-macros.in-Set-_pkgverify_level-to-digest-as-RCPM-4.2.patch file://0003-Do-not-install-the-pkgconfig-dependency-generator.patch file://0017-critically-fail-if-post-install-fails.patch" to "git://github.com/rpm-software-management/rpm;protocol=https;branch=rpm-6.1.x;tag=rpm-6.1.1-release file://0001-Do-not-add-an-unsatisfiable-dependency-when-building.patch file://0001-Do-not-read-config-files-from-HOME.patch file://0001-When-cross-installing-execute-package-scriptlets-wit.patch file://0001-Do-not-reset-the-PATH-environment-variable-before-ru.patch file://0002-Add-support-for-prefixing-etc-from-RPM_ETCCONFIGDIR-.patch file://0001-Do-not-hardcode-lib-rpm-as-the-installation-path-for.patch file://0001-Add-a-color-setting-for-mips64_n32-binaries.patch file://0016-rpmscript.c-change-logging-level-around-scriptlets-t.patch file://0001-lib-transaction.c-fix-file-conflicts-for-MIPS64-N32
 .patch file://0001-build-pack.c-do-not-insert-payloadflags-into-.rpm-me.patch file://0001-CMakeLists.txt-look-for-lua-with-pkg-config-rather-t.patch file://0002-rpmio-rpmglob.c-avoid-using-GLOB_BRACE-if-undefined-.patch file://0001-tools-elfdeps.cc-Remove-format-module.patch file://0001-lib-headerfmt.cc-Remove-format-module.patch file://0001-macros.in-Set-_pkgverify_level-to-digest-as-RCPM-4.2.patch file://0003-Do-not-install-the-pkgconfig-dependency-generator.patch file://0017-critically-fail-if-post-install-fails.patch"
packages/x86-64-v3-poky-linux/rpm: PKGV changed from 6.1.0 [default] to 6.1.1 [default]
packages/x86-64-v3-poky-linux/rpm: PV changed from "6.1.0" to "6.1.1"
packages/x86-64-v3-poky-linux/rpm/python3-rpm: PKGV changed from 6.1.0 [default] to 6.1.1 [default]
packages/x86-64-v3-poky-linux/rpm/python3-rpm: FILELIST: removed "/usr/lib/python3.15/site-packages/rpm-6.1.0-py3.15.egg-info", added "/usr/lib/python3.15/site-packages/rpm-6.1.1-py3.15.egg-info"
packages/x86-64-v3-poky-linux/rpm/python3-rpm: PV changed from "6.1.0" to "6.1.1"
packages/x86-64-v3-poky-linux/rpm/rpm-archive: PKGV changed from 6.1.0 [default] to 6.1.1 [default]
packages/x86-64-v3-poky-linux/rpm/rpm-archive: PV changed from "6.1.0" to "6.1.1"
packages/x86-64-v3-poky-linux/rpm/rpm-build: PKGV changed from 6.1.0 [default] to 6.1.1 [default]
packages/x86-64-v3-poky-linux/rpm/rpm-build: FILELIST: removed "/usr/lib/librpmbuild.so.10.8.0", added "/usr/lib/librpmbuild.so.10.8.1"
packages/x86-64-v3-poky-linux/rpm/rpm-build: PKGSIZE changed from 443249 to 447345 (+1%)
packages/x86-64-v3-poky-linux/rpm/rpm-build: PV changed from "6.1.0" to "6.1.1"
packages/x86-64-v3-poky-linux/rpm/rpm-dbg: PKGV changed from 6.1.0 [default] to 6.1.1 [default]
packages/x86-64-v3-poky-linux/rpm/rpm-dbg: FILELIST: removed "/usr/lib/.debug/librpm.so.10.8.0 /usr/lib/.debug/librpmbuild.so.10.8.0 /usr/lib/.debug/librpmsign.so.10.8.0 /usr/lib/.debug/librpmio.so.10.8.0", added "/usr/lib/.debug/librpm.so.10.8.1 /usr/lib/.debug/librpmbuild.so.10.8.1 /usr/lib/.debug/librpmio.so.10.8.1 /usr/lib/.debug/librpmsign.so.10.8.1"
packages/x86-64-v3-poky-linux/rpm/rpm-dbg: PKGSIZE changed from 18020640 to 18070096 (+0%)
packages/x86-64-v3-poky-linux/rpm/rpm-dbg: PV changed from "6.1.0" to "6.1.1"
packages/x86-64-v3-poky-linux/rpm/rpm-dev: PKGV changed from 6.1.0 [default] to 6.1.1 [default]
packages/x86-64-v3-poky-linux/rpm/rpm-dev: PV changed from "6.1.0" to "6.1.1"
packages/x86-64-v3-poky-linux/rpm/rpm-doc: PKGV changed from 6.1.0 [default] to 6.1.1 [default]
packages/x86-64-v3-poky-linux/rpm/rpm-doc: PV changed from "6.1.0" to "6.1.1"
packages/x86-64-v3-poky-linux/rpm/rpm-locale: PKGV changed from 6.1.0 [default] to 6.1.1 [default]
packages/x86-64-v3-poky-linux/rpm/rpm-locale: PV changed from "6.1.0" to "6.1.1"
packages/x86-64-v3-poky-linux/rpm/rpm-sign: PKGV changed from 6.1.0 [default] to 6.1.1 [default]
packages/x86-64-v3-poky-linux/rpm/rpm-sign: FILELIST: removed "/usr/lib/librpmsign.so.10.8.0", added "/usr/lib/librpmsign.so.10.8.1"
packages/x86-64-v3-poky-linux/rpm/rpm-sign: PV changed from "6.1.0" to "6.1.1"
packages/x86-64-v3-poky-linux/rpm/rpm-src: PKGV changed from 6.1.0 [default] to 6.1.1 [default]
packages/x86-64-v3-poky-linux/rpm/rpm-src: FILELIST: directory renamed /usr/src/debug/rpm/6.1.0/lib -> /usr/src/debug/rpm/6.1.1/lib, directory renamed /usr/src/debug/rpm/6.1.0/lib/backend -> /usr/src/debug/rpm/6.1.1/lib/backend, directory renamed /usr/src/debug/rpm/6.1.0/tools -> /usr/src/debug/rpm/6.1.1/tools, directory renamed /usr/src/debug/rpm/6.1.0/lib/backend/ndb -> /usr/src/debug/rpm/6.1.1/lib/backend/ndb, directory renamed /usr/src/debug/rpm/6.1.0/sign -> /usr/src/debug/rpm/6.1.1/sign, directory renamed /usr/src/debug/rpm/6.1.0/build -> /usr/src/debug/rpm/6.1.1/build, directory renamed /usr/src/debug/rpm/6.1.0/rpmio -> /usr/src/debug/rpm/6.1.1/rpmio, directory renamed /usr/src/debug/rpm/6.1.0/python -> /usr/src/debug/rpm/6.1.1/python, directory renamed /usr/src/debug/rpm/6.1.0/include/rpm -> /usr/src/debug/rpm/6.1.1/include/rpm, directory renamed /usr/src/debug/rpm/6.1.0/misc -> /usr/src/debug/rpm/6.1.1/misc
packages/x86-64-v3-poky-linux/rpm/rpm-src: PKGSIZE changed from 2334203 to 2337524 (+0%)
packages/x86-64-v3-poky-linux/rpm/rpm-src: PV changed from "6.1.0" to "6.1.1"
packages/x86-64-v3-poky-linux/rpm/rpm-staticdev: PKGV changed from 6.1.0 [default] to 6.1.1 [default]
packages/x86-64-v3-poky-linux/rpm/rpm-staticdev: PV changed from "6.1.0" to "6.1.1"
packages/x86-64-v3-poky-linux/rpm/rpm: PKGV changed from 6.1.0 [default] to 6.1.1 [default]
packages/x86-64-v3-poky-linux/rpm/rpm: FILELIST: removed "/usr/lib/librpmio.so.10.8.0 /usr/lib/librpm.so.10.8.0 /usr/lib/rpm/rpmpopt-6.1.0", added "/usr/lib/librpmio.so.10.8.1 /usr/lib/librpm.so.10.8.1 /usr/lib/rpm/rpmpopt-6.1.1"
packages/x86-64-v3-poky-linux/rpm/rpm: PKGSIZE changed from 2001378 to 2009029 (+0%)
packages/x86-64-v3-poky-linux/rpm/rpm: PV changed from "6.1.0" to "6.1.1"
Changes to packages/x86-64-v3-poky-linux/rpm (sysroot):
  /usr/lib/librpmbuild.so.10 changed symlink target from librpmbuild.so.10.8.0 to librpmbuild.so.10.8.1
  /usr/lib/librpmio.so.10 changed symlink target from librpmio.so.10.8.0 to librpmio.so.10.8.1
  /usr/lib/librpmsign.so.10 changed symlink target from librpmsign.so.10.8.0 to librpmsign.so.10.8.1
  /usr/lib/librpm.so.10 changed symlink target from librpm.so.10.8.0 to librpm.so.10.8.1
  /usr/lib/librpmbuild.so.10.8.0 moved to /usr/lib/librpmbuild.so.10.8.1
  /usr/lib/librpmio.so.10.8.0 moved to /usr/lib/librpmio.so.10.8.1
  /usr/lib/librpmsign.so.10.8.0 moved to /usr/lib/librpmsign.so.10.8.1
  /usr/lib/librpm.so.10.8.0 moved to /usr/lib/librpm.so.10.8.1
  /usr/lib/python3.15/site-packages/rpm-6.1.0-py3.15.egg-info moved to /usr/lib/python3.15/site-packages/rpm-6.1.1-py3.15.egg-info
  /usr/lib/rpm/rpmpopt-6.1.0 moved to /usr/lib/rpm/rpmpopt-6.1.1
Changes to packages/x86_64-linux/rpm-native (sysroot):
  /usr/lib/librpmbuild.so.10 changed symlink target from librpmbuild.so.10.8.0 to librpmbuild.so.10.8.1
  /usr/lib/librpmio.so.10 changed symlink target from librpmio.so.10.8.0 to librpmio.so.10.8.1
  /usr/lib/librpmsign.so.10 changed symlink target from librpmsign.so.10.8.0 to librpmsign.so.10.8.1
  /usr/lib/librpm.so.10 changed symlink target from librpm.so.10.8.0 to librpm.so.10.8.1
  /usr/lib/librpmbuild.so.10.8.0 moved to /usr/lib/librpmbuild.so.10.8.1
  /usr/lib/librpmio.so.10.8.0 moved to /usr/lib/librpmio.so.10.8.1
  /usr/lib/librpmsign.so.10.8.0 moved to /usr/lib/librpmsign.so.10.8.1
  /usr/lib/librpm.so.10.8.0 moved to /usr/lib/librpm.so.10.8.1
  /usr/lib/python3.15/site-packages/rpm-6.1.0-py3.15.egg-info moved to /usr/lib/python3.15/site-packages/rpm-6.1.1-py3.15.egg-info
  /usr/lib/rpm/rpmpopt-6.1.0 moved to /usr/lib/rpm/rpmpopt-6.1.1

--===============2242932506679610372==
Content-Type: application/octet-stream
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: attachment; filename="0001-rpm-upgrade-6.1.0-6.1.1.patch"

RnJvbSAwYzQ5NTEzODhhMjc1NmI2N2FiZTg3OGVkNDcxNzUxNzdiYmIxODA1IE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBVcGdyYWRlIEhlbHBlciA8YXVoQHlvY3RvcHJvamVjdC5vcmc+
CkRhdGU6IFNhdCwgMTIgRGVjIDIwMjYgMDU6Mjk6MjUgKzAwMDAKU3ViamVjdDogW1BBVENIXSBy
cG06IHVwZ3JhZGUgNi4xLjAgLT4gNi4xLjEKClRlbXBvcmFyaWx5IGRpc2FibGUgcmVncmVzc2Vk
IHNpZyBjb3JydXB0aW9uIHRlc3QKUHJlcGFyaW5nIGZvciA2LjEuMSByZWxlYXNlClByZXZlbnQg
Y29tbWFuZCBpbmplY3Rpb24gdmlhIHNwZWMvc291cmNlIGJhc2VuYW1lCkFkZCBhIHRlc3QgZm9y
IENWRS0yMDI2LTk1NTIxCkxldCBoZWFkZXJzIHdpdGggYSBwbGFpbiBzdHJpbmcgYXMgSEVBREVS
STE4TlRBQkxFIHBhc3MgZm9yIG5vdwpBZGQgYSBiZWdpbm5pbmdzIG9mIGEgdW5pdCB0ZXN0IGZv
ciB0aGUgaGVhZGVyIEFQSQpGaXggcnBvcGVuKCkvcnBjbG9zZSgpIGFuZCBtYWtlIHRoZW0gbW9y
ZSBQT1NJWHkKU2FuaXR5IGNoZWNrIHN5bWxpbmsgaW5mbyB3aGlsZSBpdGVyYXRpbmcgYW4gYXJj
aGl2ZSAoQ1ZFLTIwMjYtOTU1MjApClJlcHJvZHVjZXIgZm9yIHRoZSBDVkUsIGtpbmRhCkVuYWJs
ZSBxdWlldCBtb2RlIGluIHNlcXVvaWEtc3EKUmVtb3ZlIG1hY3JvIGV4cGFuc2lvbiBmcm9tIG1h
bmlmZXN0IHBhcnNpbmcKQWRkIHRlc3RzIGZvciBDVkUtMjAyNi05NTUxOSBtYW5pZmVzdCBpbmpl
Y3Rpb24KUHJldmVudCBzaGVsbCBpbmplY3Rpb24gdmlhIFJ1YnlHZW0gZmlsZW5hbWVzClJlbmFt
ZSBhIHBhcmFtZXRlciBuYW1lIGluIGRvVW50YXIoKQpEcm9wIGxlZnRvdmVyIGZpbGVuYW1lIGFy
ZyBmcm9tIGRvVW5jb21wcmVzcygpCkxldCBjYWxsZXJzIHBhc3MgdGhlIGJhc2VuYW1lIHRvIGRv
VW50YXIoKQpBZGQgYSB2YXJpYWJsZSBhcmd1bWVudCBsaXN0IHRvIHJwb3BlbigpCkFkZCBhIG1p
c3NlZCB0ZXN0IGZvciBDVkUtMjAyNi04NDgzOApBZGQgYW5vdGhlciB0ZXN0IGZvciBSdWJ5R2Vt
IGV4dHJhY3Rpb24KVGlnaHRlbiB1cCB0YWcgdHlwZSB2YWxpZGF0aW9uIG9uIGhlYWRlciBsb2Fk
ClNldCB0ZC0+c2l6ZSBmb3IgaTE4biBzdHJpbmdzIGFzIHdlbGwKSGFyZGVuIGZpbGUgc2lnbmF0
dXJlIGRhdGEgcG9wdWxhdGlvbiBpbiB0aGUgcnBtZmlsZXMgQVBJIChDVkUtMjAyNi0xMDMyNDIp
CkFkZCBhIHRlc3RjYXNlIGZvciBDVkUtMjAyNi0xMDMyNDIKUHJldmVudCBjb21tYW5kIGluamVj
dGlvbiB2aWEgcnBtYnVpbGQgLXQgZmlsZW5hbWUKQWRkIHRlc3RzIGZvciBDVkUtMjAyNi04NDgz
NyBhbmQgQ1ZFLTIwMjYtODQ4MzgKU3BsaXQgb3V0IGFyY2hpdmVyIGFuZCBzaW5nbGVyb290IGlu
IHJwbXVuY29tcHJlc3MKRGVmaW5lIGEgbmljZXIgYWxpYXMgZm9yIHRoZSBhcmNoaXZlVHlwZSBz
dHJ1Y3QKRml4IG1pc3NpbmcgcXVvdGVzIGluIGRvVW5jb21wcmVzcygpCkZpeCBhbiBhbmNpZW50
IGFuZCBlbWJhcnJhc3NpbmcgdGhpbmtvIGluIHJhc3ByaW50ZigpClByZXZlbnQgY29tbWFuZCBp
bmplY3Rpb24gdmlhIHJwbWJ1aWxkIC10CkVuYWJsZSB1cGRhdGVzIGluIHRoZSB0ZXN0LXN1aXRl
IGltYWdlCkhvcGVmdWxseSBzaWxlbmNlIHNjYW5uZXJzIGFib3V0IGEgY2FuJ3QgaGFwcGVuIHNp
dHVhdGlvbgpSZXZlcnQgIlJldHVybiB1bmlxdWUgdG9wIGRpcmVjdG9yeSBpZmYgaXQgZXhpc3Rz
IgpJbnZlcnQgY29uZGl0aW9uYWwgaW4gc2luZ2xlUm9vdCgpClJlZmFjdG9yIHNpbmdsZVJvb3Qo
KQotLS0KIC4uLkFkZC1hLWNvbG9yLXNldHRpbmctZm9yLW1pcHM2NF9uMzItYmluYXJpZXMucGF0
Y2ggfCAxMCArKysrKy0tLS0tCiAuLi5zLnR4dC1sb29rLWZvci1sdWEtd2l0aC1wa2ctY29uZmln
LXJhdGhlci10LnBhdGNoIHwgIDYgKysrLS0tCiAuLi5kLWFuLXVuc2F0aXNmaWFibGUtZGVwZW5k
ZW5jeS13aGVuLWJ1aWxkaW5nLnBhdGNoIHwgIDkgKysrKystLS0tCiAuLi5yZGNvZGUtbGliLXJw
bS1hcy10aGUtaW5zdGFsbGF0aW9uLXBhdGgtZm9yLnBhdGNoIHwgIDYgKysrLS0tCiAuLi4vMDAw
MS1Eby1ub3QtcmVhZC1jb25maWctZmlsZXMtZnJvbS1IT01FLnBhdGNoICAgIHwgIDIgKy0KIC4u
LnNldC10aGUtUEFUSC1lbnZpcm9ubWVudC12YXJpYWJsZS1iZWZvcmUtcnUucGF0Y2ggfCAgNiAr
KystLS0KIC4uLnMtaW5zdGFsbGluZy1leGVjdXRlLXBhY2thZ2Utc2NyaXB0bGV0cy13aXQucGF0
Y2ggfCAgOCArKysrLS0tLQogLi4uay5jLWRvLW5vdC1pbnNlcnQtcGF5bG9hZGZsYWdzLWludG8t
LnJwbS1tZS5wYXRjaCB8ICA2ICsrKy0tLQogLi4uLzAwMDEtbGliLWhlYWRlcmZtdC5jYy1SZW1v
dmUtZm9ybWF0LW1vZHVsZS5wYXRjaCB8ICA1ICstLS0tCiAuLi5zYWN0aW9uLmMtZml4LWZpbGUt
Y29uZmxpY3RzLWZvci1NSVBTNjQtTjMyLnBhdGNoIHwgIDQgKystLQogLi4uLVNldC1fcGtndmVy
aWZ5X2xldmVsLXRvLWRpZ2VzdC1hcy1SQ1BNLTQuMi5wYXRjaCB8ICA5ICsrKy0tLS0tLQogLi4u
LzAwMDEtdG9vbHMtZWxmZGVwcy5jYy1SZW1vdmUtZm9ybWF0LW1vZHVsZS5wYXRjaCB8ICA3ICsr
LS0tLS0KIC4uLnJ0LWZvci1wcmVmaXhpbmctZXRjLWZyb20tUlBNX0VUQ0NPTkZJR0RJUi0ucGF0
Y2ggfCAgNCArKy0tCiAuLi5nbG9iLmMtYXZvaWQtdXNpbmctR0xPQl9CUkFDRS1pZi11bmRlZmlu
ZWQtLnBhdGNoIHwgIDYgKysrLS0tCiAuLi4taW5zdGFsbC10aGUtcGtnY29uZmlnLWRlcGVuZGVu
Y3ktZ2VuZXJhdG9yLnBhdGNoIHwgIDUgKysrKy0KIC4uLi5jLWNoYW5nZS1sb2dnaW5nLWxldmVs
LWFyb3VuZC1zY3JpcHRsZXRzLXQucGF0Y2ggfCAxMiArKysrKystLS0tLS0KIC4uLi8wMDE3LWNy
aXRpY2FsbHktZmFpbC1pZi1wb3N0LWluc3RhbGwtZmFpbHMucGF0Y2ggfCAgNyArKy0tLS0tCiAu
Li4vcnBtL3tycG1fNi4xLjAuYmIgPT4gcnBtXzYuMS4xLmJifSAgICAgICAgICAgICAgIHwgIDIg
Ky0KIDE4IGZpbGVzIGNoYW5nZWQsIDUzIGluc2VydGlvbnMoKyksIDYxIGRlbGV0aW9ucygtKQog
cmVuYW1lIG1ldGEvcmVjaXBlcy1kZXZ0b29scy9ycG0ve3JwbV82LjEuMC5iYiA9PiBycG1fNi4x
LjEuYmJ9ICg5OSUpCgpkaWZmIC0tZ2l0IGEvbWV0YS9yZWNpcGVzLWRldnRvb2xzL3JwbS9maWxl
cy8wMDAxLUFkZC1hLWNvbG9yLXNldHRpbmctZm9yLW1pcHM2NF9uMzItYmluYXJpZXMucGF0Y2gg
Yi9tZXRhL3JlY2lwZXMtZGV2dG9vbHMvcnBtL2ZpbGVzLzAwMDEtQWRkLWEtY29sb3Itc2V0dGlu
Zy1mb3ItbWlwczY0X24zMi1iaW5hcmllcy5wYXRjaAppbmRleCBhODA4MDA5MDU4Li4yZDA3ZWM4
ZWI1IDEwMDY0NAotLS0gYS9tZXRhL3JlY2lwZXMtZGV2dG9vbHMvcnBtL2ZpbGVzLzAwMDEtQWRk
LWEtY29sb3Itc2V0dGluZy1mb3ItbWlwczY0X24zMi1iaW5hcmllcy5wYXRjaAorKysgYi9tZXRh
L3JlY2lwZXMtZGV2dG9vbHMvcnBtL2ZpbGVzLzAwMDEtQWRkLWEtY29sb3Itc2V0dGluZy1mb3It
bWlwczY0X24zMi1iaW5hcmllcy5wYXRjaApAQCAtMSw0ICsxLDQgQEAKLUZyb20gMzhlMzg0Mzdl
ODNlZDk2MWRjMWZhNmQ1YjUzNGJiZGFhZTViNTM1ZSBNb24gU2VwIDE3IDAwOjAwOjAwIDIwMDEK
K0Zyb20gYjNkM2ViMTVjZTgzY2ZjMzE0NDJhY2EzZTFiYzAwNjU0MTZlY2EzZCBNb24gU2VwIDE3
IDAwOjAwOjAwIDIwMDEKIEZyb206IEFsZXhhbmRlciBLYW5hdmluIDxhbGV4LmthbmF2aW5AZ21h
aWwuY29tPgogRGF0ZTogVGh1LCA5IE1hciAyMDE3IDE4OjU0OjAyICswMjAwCiBTdWJqZWN0OiBb
UEFUQ0hdIEFkZCBhIGNvbG9yIHNldHRpbmcgZm9yIG1pcHM2NF9uMzIgYmluYXJpZXMKQEAgLTEx
LDE0ICsxMSwxNCBAQCBTaWduZWQtb2ZmLWJ5OiBSb2JlcnQgWWFuZyA8bGllemhpLnlhbmdAd2lu
ZHJpdmVyLmNvbT4KIFNpZ25lZC1vZmYtYnk6IFN1bWFudGggR2F2aW5pIDxzdW1hbnRoLmdhdmlu
aUB3aW5kcml2ZXIuY29tPgogLS0tCiAgYnVpbGQvcnBtZmMuY2MgfCA0ICsrKysKLSBycG1yYy5p
biAgICAgIHwgMiArKworIHJwbXJjLmluICAgICAgIHwgMiArKwogIDIgZmlsZXMgY2hhbmdlZCwg
NiBpbnNlcnRpb25zKCspCiAKIGRpZmYgLS1naXQgYS9idWlsZC9ycG1mYy5jYyBiL2J1aWxkL3Jw
bWZjLmNjCi1pbmRleCA4MzNlNTZmYTguLmQ1MGEzNDA3ZiAxMDA2NDQKK2luZGV4IDE0MWM3YThi
ZC4uN2UyYjUwMzA2IDEwMDY0NAogLS0tIGEvYnVpbGQvcnBtZmMuY2MKICsrKyBiL2J1aWxkL3Jw
bWZjLmNjCi1AQCAtNjkwLDYgKzY5MCw3IEBAIHN0YXRpYyBpbnQgcnBtZmNIZWxwZXIocnBtZmMg
ZmMsIGludCAqZm54LCBpbnQgbmZuLCBjb25zdCBjaGFyICpwcm90bywKK0BAIC02OTgsNiArNjk4
LDcgQEAgc3RhdGljIGludCBycG1mY0hlbHBlcihycG1mYyBmYywgaW50ICpmbngsIGludCBuZm4s
IGNvbnN0IGNoYXIgKnByb3RvLAogIHN0YXRpYyBjb25zdCBzdHJ1Y3QgcnBtZmNUb2tlbnNfcyBy
cG1mY1Rva2Vuc1tdID0gewogICAgeyAiZGlyZWN0b3J5IiwJCVJQTUZDX0lOQ0xVREUgfSwKICAK
QEAgLTI2LDcgKzI2LDcgQEAgaW5kZXggODMzZTU2ZmE4Li5kNTBhMzQwN2YgMTAwNjQ0CiAgICB7
ICJFTEYgMzItYml0IiwJCVJQTUZDX0VMRjMyfFJQTUZDX0lOQ0xVREUgfSwKICAgIHsgIkVMRiA2
NC1iaXQiLAkJUlBNRkNfRUxGNjR8UlBNRkNfSU5DTFVERSB9LAogIAotQEAgLTExOTEsNiArMTE5
Miw5IEBAIHN0YXRpYyB1aW50MzJfdCBnZXRFbGZDb2xvcihjb25zdCBjaGFyICpmbikKK0BAIC0x
MTk5LDYgKzEyMDAsOSBAQCBzdGF0aWMgdWludDMyX3QgZ2V0RWxmQ29sb3IoY29uc3QgY2hhciAq
Zm4pCiAgCQljb2xvciA9IDA7CiAgCQlicmVhazsKICAJICAgIH0KZGlmZiAtLWdpdCBhL21ldGEv
cmVjaXBlcy1kZXZ0b29scy9ycG0vZmlsZXMvMDAwMS1DTWFrZUxpc3RzLnR4dC1sb29rLWZvci1s
dWEtd2l0aC1wa2ctY29uZmlnLXJhdGhlci10LnBhdGNoIGIvbWV0YS9yZWNpcGVzLWRldnRvb2xz
L3JwbS9maWxlcy8wMDAxLUNNYWtlTGlzdHMudHh0LWxvb2stZm9yLWx1YS13aXRoLXBrZy1jb25m
aWctcmF0aGVyLXQucGF0Y2gKaW5kZXggODM1NTJkZDVjMi4uMzZlMjJlZTc2YyAxMDA2NDQKLS0t
IGEvbWV0YS9yZWNpcGVzLWRldnRvb2xzL3JwbS9maWxlcy8wMDAxLUNNYWtlTGlzdHMudHh0LWxv
b2stZm9yLWx1YS13aXRoLXBrZy1jb25maWctcmF0aGVyLXQucGF0Y2gKKysrIGIvbWV0YS9yZWNp
cGVzLWRldnRvb2xzL3JwbS9maWxlcy8wMDAxLUNNYWtlTGlzdHMudHh0LWxvb2stZm9yLWx1YS13
aXRoLXBrZy1jb25maWctcmF0aGVyLXQucGF0Y2gKQEAgLTEsNCArMSw0IEBACi1Gcm9tIDk5ZDAy
YjhlOGNlMmM5M2MxMGE3OTI0Y2Q3NTcxYjc2YjBmNDVlYjEgTW9uIFNlcCAxNyAwMDowMDowMCAy
MDAxCitGcm9tIDliYjI1NWI2NTIzMTI3ZTFjNGVlZmZmNmYwM2U2ZjM0MzA3NDFjNTIgTW9uIFNl
cCAxNyAwMDowMDowMCAyMDAxCiBGcm9tOiBBbGV4YW5kZXIgS2FuYXZpbiA8YWxleEBsaW51dHJv
bml4LmRlPgogRGF0ZTogV2VkLCAyOSBOb3YgMjAyMyAxNDowNjoxNSArMDEwMAogU3ViamVjdDog
W1BBVENIXSBDTWFrZUxpc3RzLnR4dDogbG9vayBmb3IgbHVhIHdpdGggcGtnLWNvbmZpZyByYXRo
ZXIgdGhhbgpAQCAtMTMsMTAgKzEzLDEwIEBAIFNpZ25lZC1vZmYtYnk6IEFsZXhhbmRlciBLYW5h
dmluIDxhbGV4QGxpbnV0cm9uaXguZGU+CiAgMSBmaWxlIGNoYW5nZWQsIDEgaW5zZXJ0aW9uKCsp
LCAxIGRlbGV0aW9uKC0pCiAKIGRpZmYgLS1naXQgYS9DTWFrZUxpc3RzLnR4dCBiL0NNYWtlTGlz
dHMudHh0Ci1pbmRleCA5YTNhYmEwNzEuLjA4ZGFiZmZkMyAxMDA2NDQKK2luZGV4IDQzOWQzMmZm
YS4uNTU4OGNlZTg3IDEwMDY0NAogLS0tIGEvQ01ha2VMaXN0cy50eHQKICsrKyBiL0NNYWtlTGlz
dHMudHh0Ci1AQCAtMTk2LDcgKzE5Niw3IEBAIHNldChSRVFGVU5DUworQEAgLTIwMyw3ICsyMDMs
NyBAQCBzZXQoUkVRRlVOQ1MKICApCiAgCiAgZmluZF9wYWNrYWdlKFBrZ0NvbmZpZyBSRVFVSVJF
RCkKZGlmZiAtLWdpdCBhL21ldGEvcmVjaXBlcy1kZXZ0b29scy9ycG0vZmlsZXMvMDAwMS1Eby1u
b3QtYWRkLWFuLXVuc2F0aXNmaWFibGUtZGVwZW5kZW5jeS13aGVuLWJ1aWxkaW5nLnBhdGNoIGIv
bWV0YS9yZWNpcGVzLWRldnRvb2xzL3JwbS9maWxlcy8wMDAxLURvLW5vdC1hZGQtYW4tdW5zYXRp
c2ZpYWJsZS1kZXBlbmRlbmN5LXdoZW4tYnVpbGRpbmcucGF0Y2gKaW5kZXggNjNhMTBkZjBkNS4u
M2UxMjZlYzc3OCAxMDA2NDQKLS0tIGEvbWV0YS9yZWNpcGVzLWRldnRvb2xzL3JwbS9maWxlcy8w
MDAxLURvLW5vdC1hZGQtYW4tdW5zYXRpc2ZpYWJsZS1kZXBlbmRlbmN5LXdoZW4tYnVpbGRpbmcu
cGF0Y2gKKysrIGIvbWV0YS9yZWNpcGVzLWRldnRvb2xzL3JwbS9maWxlcy8wMDAxLURvLW5vdC1h
ZGQtYW4tdW5zYXRpc2ZpYWJsZS1kZXBlbmRlbmN5LXdoZW4tYnVpbGRpbmcucGF0Y2gKQEAgLTEs
NyArMSw4IEBACi1Gcm9tIGRjNDAyNjE0NjRkZTFhMTc5OTcwNDk2NzkwNmY1YmQxMTNiNTM3OTMg
TW9uIFNlcCAxNyAwMDowMDowMCAyMDAxCitGcm9tIGIzODc3ZjM0MTI5YTUwNTkzNDBjMzFiMzUx
OGRhMjJhYTg2MTY4MjQgTW9uIFNlcCAxNyAwMDowMDowMCAyMDAxCiBGcm9tOiBBbGV4YW5kZXIg
S2FuYXZpbiA8YWxleC5rYW5hdmluQGdtYWlsLmNvbT4KIERhdGU6IE1vbiwgOSBKYW4gMjAxNyAx
ODo1MjoxMSArMDIwMAogU3ViamVjdDogW1BBVENIXSBEbyBub3QgYWRkIGFuIHVuc2F0aXNmaWFi
bGUgZGVwZW5kZW5jeSB3aGVuIGJ1aWxkaW5nIHJwbXMgaW4KKwogIGEgc2hvcnQtY2lyY3VpdGVk
IHdheS4KIAogVXBzdHJlYW0gcGVybWl0cyBzaG9ydC1jaXJjdWl0aW5nIG9ubHkgZm9yIGxvY2Fs
IHRlc3Rpbmc7IFlvY3RvIG9uIHRoZSBvdGhlcgpAQCAtMTgsMTEgKzE5LDExIEBAIFNpZ25lZC1v
ZmYtYnk6IFN1bWFudGggR2F2aW5pIDxzdW1hbnRoLmdhdmluaUB3aW5kcml2ZXIuY29tPgogIDEg
ZmlsZSBjaGFuZ2VkLCA0IGRlbGV0aW9ucygtKQogCiBkaWZmIC0tZ2l0IGEvYnVpbGQvcGFjay5j
YyBiL2J1aWxkL3BhY2suY2MKLWluZGV4IDQ5YzlkMGE1OC4uYjFjZGE2ZDc1IDEwMDY0NAoraW5k
ZXggOTA0NWRlMzkxLi5iODliOGYyNzMgMTAwNjQ0CiAtLS0gYS9idWlsZC9wYWNrLmNjCiArKysg
Yi9idWlsZC9wYWNrLmNjCi1AQCAtODA1LDEwICs4MDUsNiBAQCBzdGF0aWMgcnBtUkMgcGFja2Fn
ZUJpbmFyeShycG1TcGVjIHNwZWMsIFBhY2thZ2UgcGtnLCBjb25zdCBjaGFyICpjb29raWUsIGlu
dCBjaAotCWhlYWRlclB1dEJpbihwa2ctPmhlYWRlciwgUlBNVEFHX1NPVVJDRVNJR01ENSwgc3Bl
Yy0+c291cmNlUGtnSWQsMTYpOworQEAgLTgwMCwxMCArODAwLDYgQEAgc3RhdGljIHJwbVJDIHBh
Y2thZ2VCaW5hcnkocnBtU3BlYyBzcGVjLCBQYWNrYWdlIHBrZywgY29uc3QgY2hhciAqY29va2ll
LCBpbnQgY2gKKyAJaGVhZGVyUHV0QmluKHBrZy0+aGVhZGVyLCBSUE1UQUdfU09VUkNFU0lHTUQ1
LCBzcGVjLT5zb3VyY2VQa2dJZCwxNik7CiAgICAgIH0KICAKIC0gICAgaWYgKGNoZWF0aW5nKSB7
CmRpZmYgLS1naXQgYS9tZXRhL3JlY2lwZXMtZGV2dG9vbHMvcnBtL2ZpbGVzLzAwMDEtRG8tbm90
LWhhcmRjb2RlLWxpYi1ycG0tYXMtdGhlLWluc3RhbGxhdGlvbi1wYXRoLWZvci5wYXRjaCBiL21l
dGEvcmVjaXBlcy1kZXZ0b29scy9ycG0vZmlsZXMvMDAwMS1Eby1ub3QtaGFyZGNvZGUtbGliLXJw
bS1hcy10aGUtaW5zdGFsbGF0aW9uLXBhdGgtZm9yLnBhdGNoCmluZGV4IGVjYjIyMjU5MmMuLjJl
OTYyMTY3ZjEgMTAwNjQ0Ci0tLSBhL21ldGEvcmVjaXBlcy1kZXZ0b29scy9ycG0vZmlsZXMvMDAw
MS1Eby1ub3QtaGFyZGNvZGUtbGliLXJwbS1hcy10aGUtaW5zdGFsbGF0aW9uLXBhdGgtZm9yLnBh
dGNoCisrKyBiL21ldGEvcmVjaXBlcy1kZXZ0b29scy9ycG0vZmlsZXMvMDAwMS1Eby1ub3QtaGFy
ZGNvZGUtbGliLXJwbS1hcy10aGUtaW5zdGFsbGF0aW9uLXBhdGgtZm9yLnBhdGNoCkBAIC0xLDQg
KzEsNCBAQAotRnJvbSA2NTEzMTA2OTFhOGE0MWFiM2E3NjY1NDVjNTNiNjllNmUwYzRmODhkIE1v
biBTZXAgMTcgMDA6MDA6MDAgMjAwMQorRnJvbSAwOTQ5M2YzMTk4NTlhOTZhYjY1M2VlMGM5OWJk
YjM2MmMzNTczMDZlIE1vbiBTZXAgMTcgMDA6MDA6MDAgMjAwMQogRnJvbTogQWxleGFuZGVyIEth
bmF2aW4gPGFsZXgua2FuYXZpbkBnbWFpbC5jb20+CiBEYXRlOiBNb24sIDI3IEZlYiAyMDE3IDA5
OjQzOjMwICswMjAwCiBTdWJqZWN0OiBbUEFUQ0hdIERvIG5vdCBoYXJkY29kZSAibGliL3JwbSIg
YXMgdGhlIGluc3RhbGxhdGlvbiBwYXRoIGZvcgpAQCAtMTksMTAgKzE5LDEwIEBAIFNpZ25lZC1v
ZmYtYnk6IFJvYmVydCBZYW5nIDxsaWV6aGkueWFuZ0B3aW5kcml2ZXIuY29tPgogU2lnbmVkLW9m
Zi1ieTogU3VtYW50aCBHYXZpbmkgPHN1bWFudGguZ2F2aW5pQHdpbmRyaXZlci5jb20+CiAtLS0K
ICBDTWFrZUxpc3RzLnR4dCB8IDIgKy0KLSAxIGZpbGVzIGNoYW5nZWQsIDEgaW5zZXJ0aW9ucygr
KSwgMSBkZWxldGlvbnMoLSkKKyAxIGZpbGUgY2hhbmdlZCwgMSBpbnNlcnRpb24oKyksIDEgZGVs
ZXRpb24oLSkKIAogZGlmZiAtLWdpdCBhL0NNYWtlTGlzdHMudHh0IGIvQ01ha2VMaXN0cy50eHQK
LWluZGV4IGUyYTFjNWMwYi4uN2U4MjFiMWVlIDEwMDY0NAoraW5kZXggZjY0MGJkZWJkLi40Mzlk
MzJmZmEgMTAwNjQ0CiAtLS0gYS9DTWFrZUxpc3RzLnR4dAogKysrIGIvQ01ha2VMaXN0cy50eHQK
IEBAIC00MSw3ICs0MSw3IEBAIG9wdGlvbihXSVRIX0xJQkxaTUEgIkJ1aWxkIHdpdGggbGlibHpt
YSBzdXBwb3J0IiBPTikKZGlmZiAtLWdpdCBhL21ldGEvcmVjaXBlcy1kZXZ0b29scy9ycG0vZmls
ZXMvMDAwMS1Eby1ub3QtcmVhZC1jb25maWctZmlsZXMtZnJvbS1IT01FLnBhdGNoIGIvbWV0YS9y
ZWNpcGVzLWRldnRvb2xzL3JwbS9maWxlcy8wMDAxLURvLW5vdC1yZWFkLWNvbmZpZy1maWxlcy1m
cm9tLUhPTUUucGF0Y2gKaW5kZXggYWU0NzQ5OWUyMi4uYTFlYjMyYzE4MiAxMDA2NDQKLS0tIGEv
bWV0YS9yZWNpcGVzLWRldnRvb2xzL3JwbS9maWxlcy8wMDAxLURvLW5vdC1yZWFkLWNvbmZpZy1m
aWxlcy1mcm9tLUhPTUUucGF0Y2gKKysrIGIvbWV0YS9yZWNpcGVzLWRldnRvb2xzL3JwbS9maWxl
cy8wMDAxLURvLW5vdC1yZWFkLWNvbmZpZy1maWxlcy1mcm9tLUhPTUUucGF0Y2gKQEAgLTEsNCAr
MSw0IEBACi1Gcm9tIDg3NDY3OTcyNWM0NDNlNWQ3M2UzYTMzZDExNThhYjI1NDQyYzhhNWYgTW9u
IFNlcCAxNyAwMDowMDowMCAyMDAxCitGcm9tIGNiMTJlN2VjYmI0Njg4OWI1M2ExZWI5MjA4NTg1
MTY0Y2RkY2M0NmEgTW9uIFNlcCAxNyAwMDowMDowMCAyMDAxCiBGcm9tOiBBbGV4YW5kZXIgS2Fu
YXZpbiA8YWxleC5rYW5hdmluQGdtYWlsLmNvbT4KIERhdGU6IFR1ZSwgMTAgSmFuIDIwMTcgMTQ6
MTE6MzAgKzAyMDAKIFN1YmplY3Q6IFtQQVRDSF0gRG8gbm90IHJlYWQgY29uZmlnIGZpbGVzIGZy
b20gJEhPTUUKZGlmZiAtLWdpdCBhL21ldGEvcmVjaXBlcy1kZXZ0b29scy9ycG0vZmlsZXMvMDAw
MS1Eby1ub3QtcmVzZXQtdGhlLVBBVEgtZW52aXJvbm1lbnQtdmFyaWFibGUtYmVmb3JlLXJ1LnBh
dGNoIGIvbWV0YS9yZWNpcGVzLWRldnRvb2xzL3JwbS9maWxlcy8wMDAxLURvLW5vdC1yZXNldC10
aGUtUEFUSC1lbnZpcm9ubWVudC12YXJpYWJsZS1iZWZvcmUtcnUucGF0Y2gKaW5kZXggMDVjOGI3
OWYyOS4uMjZhYTg5MGJlMSAxMDA2NDQKLS0tIGEvbWV0YS9yZWNpcGVzLWRldnRvb2xzL3JwbS9m
aWxlcy8wMDAxLURvLW5vdC1yZXNldC10aGUtUEFUSC1lbnZpcm9ubWVudC12YXJpYWJsZS1iZWZv
cmUtcnUucGF0Y2gKKysrIGIvbWV0YS9yZWNpcGVzLWRldnRvb2xzL3JwbS9maWxlcy8wMDAxLURv
LW5vdC1yZXNldC10aGUtUEFUSC1lbnZpcm9ubWVudC12YXJpYWJsZS1iZWZvcmUtcnUucGF0Y2gK
QEAgLTEsNCArMSw0IEBACi1Gcm9tIDRjZjc2YmI1N2QzNDgwNDIwZTczNGRhOTlhNWM4MzlhYzNh
OTk3NmEgTW9uIFNlcCAxNyAwMDowMDowMCAyMDAxCitGcm9tIGJlMjNmMTFkMDA5ODE3NThlZjVi
ZjVmMWJiOGVhN2VmM2IwNmI2YWMgTW9uIFNlcCAxNyAwMDowMDowMCAyMDAxCiBGcm9tOiBBbGV4
YW5kZXIgS2FuYXZpbiA8YWxleC5rYW5hdmluQGdtYWlsLmNvbT4KIERhdGU6IEZyaSwgMjAgSmFu
IDIwMTcgMTM6MzI6MDYgKzAyMDAKIFN1YmplY3Q6IFtQQVRDSF0gRG8gbm90IHJlc2V0IHRoZSBQ
QVRIIGVudmlyb25tZW50IHZhcmlhYmxlIGJlZm9yZSBydW5uaW5nCkBAIC0xNywxMCArMTcsMTAg
QEAgU2lnbmVkLW9mZi1ieTogU3VtYW50aCBHYXZpbmk8c3VtYW50aC5nYXZpbmlAd2luZHJpdmVy
LmNvbT4KICAxIGZpbGUgY2hhbmdlZCwgMSBpbnNlcnRpb24oKyksIDEgZGVsZXRpb24oLSkKIAog
ZGlmZiAtLWdpdCBhL2xpYi9ycG1zY3JpcHQuY2MgYi9saWIvcnBtc2NyaXB0LmNjCi1pbmRleCBi
NzVhNjIwODUuLjJkN2E0Yzg4OSAxMDA2NDQKK2luZGV4IDAxMjRhYzc1Ni4uYWQyNTdiN2FiIDEw
MDY0NAogLS0tIGEvbGliL3JwbXNjcmlwdC5jYwogKysrIGIvbGliL3JwbXNjcmlwdC5jYwotQEAg
LTI2MCw3ICsyNjAsNyBAQCBzdGF0aWMgdm9pZCBkb1NjcmlwdEV4ZWMoQVJHVl9jb25zdF90IGFy
Z3YsIEFSR1ZfY29uc3RfdCBwcmVmaXhlcywKK0BAIC0yNzcsNyArMjc3LDcgQEAgc3RhdGljIHZv
aWQgZG9TY3JpcHRFeGVjKEFSR1ZfY29uc3RfdCBhcmd2LCBBUkdWX2NvbnN0X3QgcHJlZml4ZXMs
CiAgCWlmIChpcGF0aCAmJiBpcGF0aFs1XSAhPSAnJScpCiAgCSAgICBwYXRoID0gaXBhdGg7CiAg
CmRpZmYgLS1naXQgYS9tZXRhL3JlY2lwZXMtZGV2dG9vbHMvcnBtL2ZpbGVzLzAwMDEtV2hlbi1j
cm9zcy1pbnN0YWxsaW5nLWV4ZWN1dGUtcGFja2FnZS1zY3JpcHRsZXRzLXdpdC5wYXRjaCBiL21l
dGEvcmVjaXBlcy1kZXZ0b29scy9ycG0vZmlsZXMvMDAwMS1XaGVuLWNyb3NzLWluc3RhbGxpbmct
ZXhlY3V0ZS1wYWNrYWdlLXNjcmlwdGxldHMtd2l0LnBhdGNoCmluZGV4IDkwZjUzMjI1NzMuLmY0
ZDIxYmM0YTEgMTAwNjQ0Ci0tLSBhL21ldGEvcmVjaXBlcy1kZXZ0b29scy9ycG0vZmlsZXMvMDAw
MS1XaGVuLWNyb3NzLWluc3RhbGxpbmctZXhlY3V0ZS1wYWNrYWdlLXNjcmlwdGxldHMtd2l0LnBh
dGNoCisrKyBiL21ldGEvcmVjaXBlcy1kZXZ0b29scy9ycG0vZmlsZXMvMDAwMS1XaGVuLWNyb3Nz
LWluc3RhbGxpbmctZXhlY3V0ZS1wYWNrYWdlLXNjcmlwdGxldHMtd2l0LnBhdGNoCkBAIC0xLDQg
KzEsNCBAQAotRnJvbSAzNjAzY2YxODFiNjlhYjFlMDA3N2RjZDhhMTI0ZTY2OWRjYjlkZDljIE1v
biBTZXAgMTcgMDA6MDA6MDAgMjAwMQorRnJvbSAwM2E3NzNmZmJlZTZmZjg0MzhiM2NiM2JjMjQy
YmI1MzUwMjBhNjExIE1vbiBTZXAgMTcgMDA6MDA6MDAgMjAwMQogRnJvbTogQWxleGFuZGVyIEth
bmF2aW4gPGFsZXgua2FuYXZpbkBnbWFpbC5jb20+CiBEYXRlOiBUdWUsIDE3IEphbiAyMDE3IDE0
OjA3OjE3ICswMjAwCiBTdWJqZWN0OiBbUEFUQ0hdIFdoZW4gY3Jvc3MtaW5zdGFsbGluZywgZXhl
Y3V0ZSBwYWNrYWdlIHNjcmlwdGxldHMgd2l0aG91dApAQCAtMzQsMTAgKzM0LDEwIEBAIFNpZ25l
ZC1vZmYtYnk6IFN1bWFudGggR2F2aW5pIDxzdW1hbnRoLmdhdmluaUB3aW5kcml2ZXIuY29tPgog
IDEgZmlsZSBjaGFuZ2VkLCA3IGluc2VydGlvbnMoKyksIDIgZGVsZXRpb25zKC0pCiAKIGRpZmYg
LS1naXQgYS9saWIvcnBtc2NyaXB0LmNjIGIvbGliL3JwbXNjcmlwdC5jYwotaW5kZXggYjc1YTYy
MDg1Li43ZDY2N2I3ZjUgMTAwNjQ0CitpbmRleCA0ZmY2NzAwYTguLjAxMjRhYzc1NiAxMDA2NDQK
IC0tLSBhL2xpYi9ycG1zY3JpcHQuY2MKICsrKyBiL2xpYi9ycG1zY3JpcHQuY2MKLUBAIC00NTYs
OCArNDU2LDcgQEAgZXhpdDoKK0BAIC00NzMsOCArNDczLDcgQEAgZXhpdDoKICAJRmNsb3NlKG91
dCk7CS8qIFhYWCBkdXAnZCBTVERPVVRfRklMRU5PICovCiAgCiAgICAgIGlmIChmbikgewpAQCAt
NDcsNyArNDcsNyBAQCBpbmRleCBiNzVhNjIwODUuLjdkNjY3YjdmNSAxMDA2NDQKICAJZnJlZShm
bik7CiAgICAgIH0KICAgICAgZnJlZShtbGluZSk7Ci1AQCAtNDkxLDcgKzQ5MCwxMyBAQCBycG1S
QyBycG1TY3JpcHRSdW4ocnBtU2NyaXB0IHNjcmlwdCwgaW50IGFyZzEsIGludCBhcmcyLCBGRF90
IHNjcmlwdEZkLAorQEAgLTUwOCw3ICs1MDcsMTMgQEAgcnBtUkMgcnBtU2NyaXB0UnVuKHJwbVNj
cmlwdCBzY3JpcHQsIGludCBhcmcxLCBpbnQgYXJnMiwgRkRfdCBzY3JpcHRGZCwKICAKICAgICAg
aWYgKHJjICE9IFJQTVJDX0ZBSUwpIHsKICAJaWYgKHNjcmlwdF90eXBlICYgUlBNU0NSSVBUTEVU
X0VYRUMpIHsKZGlmZiAtLWdpdCBhL21ldGEvcmVjaXBlcy1kZXZ0b29scy9ycG0vZmlsZXMvMDAw
MS1idWlsZC1wYWNrLmMtZG8tbm90LWluc2VydC1wYXlsb2FkZmxhZ3MtaW50by0ucnBtLW1lLnBh
dGNoIGIvbWV0YS9yZWNpcGVzLWRldnRvb2xzL3JwbS9maWxlcy8wMDAxLWJ1aWxkLXBhY2suYy1k
by1ub3QtaW5zZXJ0LXBheWxvYWRmbGFncy1pbnRvLS5ycG0tbWUucGF0Y2gKaW5kZXggZmU0ZTAy
OTgzMC4uZjJhNzg3ZjY5ZSAxMDA2NDQKLS0tIGEvbWV0YS9yZWNpcGVzLWRldnRvb2xzL3JwbS9m
aWxlcy8wMDAxLWJ1aWxkLXBhY2suYy1kby1ub3QtaW5zZXJ0LXBheWxvYWRmbGFncy1pbnRvLS5y
cG0tbWUucGF0Y2gKKysrIGIvbWV0YS9yZWNpcGVzLWRldnRvb2xzL3JwbS9maWxlcy8wMDAxLWJ1
aWxkLXBhY2suYy1kby1ub3QtaW5zZXJ0LXBheWxvYWRmbGFncy1pbnRvLS5ycG0tbWUucGF0Y2gK
QEAgLTEsNCArMSw0IEBACi1Gcm9tIGU2ODhlYjU0ZmQ1NGQ2NTE4MWU5NGI4NTRiMzU2OGQ5OWNi
ZjNhMjQgTW9uIFNlcCAxNyAwMDowMDowMCAyMDAxCitGcm9tIGE3MWJhMGQ3NTdhMjRhYTM5ZDlk
N2I0MjFmY2NjNWI0OTVkYmI2OWQgTW9uIFNlcCAxNyAwMDowMDowMCAyMDAxCiBGcm9tOiBBbGV4
YW5kZXIgS2FuYXZpbiA8YWxleEBsaW51dHJvbml4LmRlPgogRGF0ZTogVHVlLCAzMSBBdWcgMjAy
MSAxMDozNzowNSArMDIwMAogU3ViamVjdDogW1BBVENIXSBidWlsZC9wYWNrLmNjOiBkbyBub3Qg
aW5zZXJ0IHBheWxvYWRmbGFncyBpbnRvIC5ycG0gbWV0YWRhdGEKQEAgLTE4LDEwICsxOCwxMCBA
QCBTaWduZWQtb2ZmLWJ5OiBTdW1hbnRoIEdhdmluaSA8c3VtYW50aC5nYXZpbmlAd2luZHJpdmVy
LmNvbT4KICAxIGZpbGUgY2hhbmdlZCwgMSBpbnNlcnRpb24oKyksIDEgZGVsZXRpb24oLSkKIAog
ZGlmZiAtLWdpdCBhL2J1aWxkL3BhY2suY2MgYi9idWlsZC9wYWNrLmNjCi1pbmRleCBiMWNkYTZk
NzUuLjE0MjVkMjdiYSAxMDA2NDQKK2luZGV4IGI4OWI4ZjI3My4uMGQxMDE3ZTUzIDEwMDY0NAog
LS0tIGEvYnVpbGQvcGFjay5jYwogKysrIGIvYnVpbGQvcGFjay5jYwotQEAgLTMzOCw3ICszMzgs
NyBAQCBzdGF0aWMgY2hhciAqZ2V0SU9GbGFncyhQYWNrYWdlIHBrZykKK0BAIC0zMzMsNyArMzMz
LDcgQEAgc3RhdGljIGNoYXIgKmdldElPRmxhZ3MoUGFja2FnZSBwa2cpCiAgCSAgICBoZWFkZXJQ
dXRTdHJpbmcocGtnLT5oZWFkZXIsIFJQTVRBR19QQVlMT0FEQ09NUFJFU1NPUiwgY29tcHIpOwog
IAlidWYgPSB4c3RyZHVwKHJwbWlvX2ZsYWdzKTsKICAJYnVmW3MgLSBycG1pb19mbGFnc10gPSAn
XDAnOwpkaWZmIC0tZ2l0IGEvbWV0YS9yZWNpcGVzLWRldnRvb2xzL3JwbS9maWxlcy8wMDAxLWxp
Yi1oZWFkZXJmbXQuY2MtUmVtb3ZlLWZvcm1hdC1tb2R1bGUucGF0Y2ggYi9tZXRhL3JlY2lwZXMt
ZGV2dG9vbHMvcnBtL2ZpbGVzLzAwMDEtbGliLWhlYWRlcmZtdC5jYy1SZW1vdmUtZm9ybWF0LW1v
ZHVsZS5wYXRjaAppbmRleCA4OTVlMzA1YTlkLi5jMTExZWJmOTk4IDEwMDY0NAotLS0gYS9tZXRh
L3JlY2lwZXMtZGV2dG9vbHMvcnBtL2ZpbGVzLzAwMDEtbGliLWhlYWRlcmZtdC5jYy1SZW1vdmUt
Zm9ybWF0LW1vZHVsZS5wYXRjaAorKysgYi9tZXRhL3JlY2lwZXMtZGV2dG9vbHMvcnBtL2ZpbGVz
LzAwMDEtbGliLWhlYWRlcmZtdC5jYy1SZW1vdmUtZm9ybWF0LW1vZHVsZS5wYXRjaApAQCAtMSw0
ICsxLDQgQEAKLUZyb20gYjk1NmIwMzQxMmZmMDk5YzdiZjI4NThlY2U5NWY4NTZlYmJiMTBmNSBN
b24gU2VwIDE3IDAwOjAwOjAwIDIwMDEKK0Zyb20gYzFlNmQ4M2FlNDljYjYzYWEzYjBjMmJhY2Zh
Y2FmMDQ2NmExNmI4YSBNb24gU2VwIDE3IDAwOjAwOjAwIDIwMDEKIEZyb206IFN1bWFudGggR2F2
aW5pIDxzdW1hbnRoLmdhdmluaUB3aW5kcml2ZXIuY29tPgogRGF0ZTogVGh1LCAxOSBOb3YgMjAy
NiAxMzo0NDoyMiArMDAwMAogU3ViamVjdDogW1BBVENIXSBsaWIvaGVhZGVyZm10LmNjOiBSZW1v
dmUgZm9ybWF0IG1vZHVsZQpAQCAtMzcsNiArMzcsMyBAQCBpbmRleCBhMTg4ZDA1MmIuLjEzMmNi
MDJkYSAxMDA2NDQKICAKICAJcmFzcHJpbnRmKCZ0dmFsLCBmbXRidWYuY19zdHIoKSwgdmFsKTsK
ICAJZnJlZSh2YWwpOwotLS0gCi0yLjU0LjAKLQpkaWZmIC0tZ2l0IGEvbWV0YS9yZWNpcGVzLWRl
dnRvb2xzL3JwbS9maWxlcy8wMDAxLWxpYi10cmFuc2FjdGlvbi5jLWZpeC1maWxlLWNvbmZsaWN0
cy1mb3ItTUlQUzY0LU4zMi5wYXRjaCBiL21ldGEvcmVjaXBlcy1kZXZ0b29scy9ycG0vZmlsZXMv
MDAwMS1saWItdHJhbnNhY3Rpb24uYy1maXgtZmlsZS1jb25mbGljdHMtZm9yLU1JUFM2NC1OMzIu
cGF0Y2gKaW5kZXggNWRjMDU5NDkzYy4uOGIzNTZhMzIxMSAxMDA2NDQKLS0tIGEvbWV0YS9yZWNp
cGVzLWRldnRvb2xzL3JwbS9maWxlcy8wMDAxLWxpYi10cmFuc2FjdGlvbi5jLWZpeC1maWxlLWNv
bmZsaWN0cy1mb3ItTUlQUzY0LU4zMi5wYXRjaAorKysgYi9tZXRhL3JlY2lwZXMtZGV2dG9vbHMv
cnBtL2ZpbGVzLzAwMDEtbGliLXRyYW5zYWN0aW9uLmMtZml4LWZpbGUtY29uZmxpY3RzLWZvci1N
SVBTNjQtTjMyLnBhdGNoCkBAIC0xLDQgKzEsNCBAQAotRnJvbSBhZDUzMDg2OGUzN2YwOWU5MjM2
YzA4NWQyNWE4MzQzMDQ3NTA3MDRiIE1vbiBTZXAgMTcgMDA6MDA6MDAgMjAwMQorRnJvbSBjODVi
Yzc0ZmU5M2FiZmYxNzYzNzZkMTQ5ZjE3MWRkYzJlYTBkOThjIE1vbiBTZXAgMTcgMDA6MDA6MDAg
MjAwMQogRnJvbTogQ2hhbmdxaW5nIExpIDxjaGFuZ3FpbmcubGlAd2luZHJpdmVyLmNvbT4KIERh
dGU6IFRodSwgNyBNYXkgMjAyMCAxNzo0MDo1OCArMDgwMAogU3ViamVjdDogW1BBVENIXSBsaWIv
dHJhbnNhY3Rpb24uY2M6IGZpeCBmaWxlIGNvbmZsaWN0cyBmb3IgTUlQUzY0IE4zMgpAQCAtMzYs
NyArMzYsNyBAQCBTaWduZWQtb2ZmLWJ5OiBTdW1hbnRoIEdhdmluaSA8c3VtYW50aC5nYXZpbmlA
d2luZHJpdmVyLmNvbT4KICAxIGZpbGUgY2hhbmdlZCwgMTIgaW5zZXJ0aW9ucygrKSwgMSBkZWxl
dGlvbigtKQogCiBkaWZmIC0tZ2l0IGEvbGliL3RyYW5zYWN0aW9uLmNjIGIvbGliL3RyYW5zYWN0
aW9uLmNjCi1pbmRleCBkZTdjZGFiYjIuLjY5NzI2ODczMyAxMDA2NDQKK2luZGV4IDRkOGJhNTNh
Zi4uZWRiMmUzYzIzIDEwMDY0NAogLS0tIGEvbGliL3RyYW5zYWN0aW9uLmNjCiArKysgYi9saWIv
dHJhbnNhY3Rpb24uY2MKIEBAIC0zNzUsNyArMzc1LDE4IEBAIHN0YXRpYyBpbnQgaGFuZGxlQ29s
b3JDb25mbGljdChycG10cyB0cywKZGlmZiAtLWdpdCBhL21ldGEvcmVjaXBlcy1kZXZ0b29scy9y
cG0vZmlsZXMvMDAwMS1tYWNyb3MuaW4tU2V0LV9wa2d2ZXJpZnlfbGV2ZWwtdG8tZGlnZXN0LWFz
LVJDUE0tNC4yLnBhdGNoIGIvbWV0YS9yZWNpcGVzLWRldnRvb2xzL3JwbS9maWxlcy8wMDAxLW1h
Y3Jvcy5pbi1TZXQtX3BrZ3ZlcmlmeV9sZXZlbC10by1kaWdlc3QtYXMtUkNQTS00LjIucGF0Y2gK
aW5kZXggNTAwYTY2N2ExYi4uMjA2ZWM2ZDVlZiAxMDA2NDQKLS0tIGEvbWV0YS9yZWNpcGVzLWRl
dnRvb2xzL3JwbS9maWxlcy8wMDAxLW1hY3Jvcy5pbi1TZXQtX3BrZ3ZlcmlmeV9sZXZlbC10by1k
aWdlc3QtYXMtUkNQTS00LjIucGF0Y2gKKysrIGIvbWV0YS9yZWNpcGVzLWRldnRvb2xzL3JwbS9m
aWxlcy8wMDAxLW1hY3Jvcy5pbi1TZXQtX3BrZ3ZlcmlmeV9sZXZlbC10by1kaWdlc3QtYXMtUkNQ
TS00LjIucGF0Y2gKQEAgLTEsNCArMSw0IEBACi1Gcm9tIDFjYjUzOTM0YjgzYjc5NGMzMTk4MTMx
MDZjOWYxMmQ3NWNjZTY2ZDIgTW9uIFNlcCAxNyAwMDowMDowMCAyMDAxCitGcm9tIDQzMzYwMWZl
OWE0YjVhY2Y3NjliMjAxMDlkY2YzNzBiOTdjODBkMGQgTW9uIFNlcCAxNyAwMDowMDowMCAyMDAx
CiBGcm9tOiBSb2JlcnQgWWFuZyA8bGllemhpLnlhbmdAd2luZHJpdmVyLmNvbT4KIERhdGU6IFN1
biwgMTggSmFuIDIwMjYgMTk6MjQ6NDIgLTA4MDAKIFN1YmplY3Q6IFtQQVRDSF0gbWFjcm9zLmlu
OiBTZXQgX3BrZ3ZlcmlmeV9sZXZlbCB0byBkaWdlc3QgYXMgUlBNIDQuMjAuMQpAQCAtMTgsMTAg
KzE4LDEwIEBAIFNpZ25lZC1vZmYtYnk6IFN1bWFudGggR2F2aW5pIDxzdW1hbnRoLmdhdmluaUB3
aW5kcml2ZXIuY29tPgogIDEgZmlsZSBjaGFuZ2VkLCAxIGluc2VydGlvbigrKSwgMSBkZWxldGlv
bigtKQogCiBkaWZmIC0tZ2l0IGEvbWFjcm9zLmluIGIvbWFjcm9zLmluCi1pbmRleCAzODA2NmYw
MGMuLjdmZTAwYWQwOSAxMDA2NDQKK2luZGV4IGQyOWYzZDYxZi4uZjNlMDdjMzc5IDEwMDY0NAog
LS0tIGEvbWFjcm9zLmluCiArKysgYi9tYWNyb3MuaW4KLUBAIC02ODAsNyArNjgwLDcgQEAgU3Vw
cGxlbWVudHM6ICAgKCV7bmFtZX0gPSAle3ZlcnNpb259LSV7cmVsZWFzZX0gYW5kIGxhbmdwYWNr
cy0lezF9KVwKK0BAIC02ODMsNyArNjgzLDcgQEAgU3VwcGxlbWVudHM6ICAgKCV7bmFtZX0gPSAl
e3ZlcnNpb259LSV7cmVsZWFzZX0gYW5kIGxhbmdwYWNrcy0lezF9KVwKICAjIHNpZ25hdHVyZQly
ZXF1aXJlIHZhbGlkIHNpZ25hdHVyZShzKQogICMgZGlnZXN0CXJlcXVpcmUgdmFsaWQgZGlnZXN0
KHMpCiAgIyBub25lCQl0cmFkaXRpb25hbCBycG0gYmVoYXZpb3IsIG5vdGhpbmcgcmVxdWlyZWQK
QEAgLTMwLDYgKzMwLDMgQEAgaW5kZXggMzgwNjZmMDBjLi43ZmUwMGFkMDkgMTAwNjQ0CiAgCiAg
IyBEaXNhYmxlciBmbGFncyBmb3IgcGFja2FnZSB2ZXJpZmljYXRpb24gKHNpbWlsYXIgdG8gdnNm
bGFncykKICAjIFNldCB0byAweDAgZm9yIGZ1bGwgY29tcGF0aWJpbGl0eSB3aXRoIHY0IHBhY2th
Z2VzLgotLS0gCi0yLjQ5LjAKLQpkaWZmIC0tZ2l0IGEvbWV0YS9yZWNpcGVzLWRldnRvb2xzL3Jw
bS9maWxlcy8wMDAxLXRvb2xzLWVsZmRlcHMuY2MtUmVtb3ZlLWZvcm1hdC1tb2R1bGUucGF0Y2gg
Yi9tZXRhL3JlY2lwZXMtZGV2dG9vbHMvcnBtL2ZpbGVzLzAwMDEtdG9vbHMtZWxmZGVwcy5jYy1S
ZW1vdmUtZm9ybWF0LW1vZHVsZS5wYXRjaAppbmRleCAyNWY1NDk2YmRlLi43M2YwN2NkZmRhIDEw
MDY0NAotLS0gYS9tZXRhL3JlY2lwZXMtZGV2dG9vbHMvcnBtL2ZpbGVzLzAwMDEtdG9vbHMtZWxm
ZGVwcy5jYy1SZW1vdmUtZm9ybWF0LW1vZHVsZS5wYXRjaAorKysgYi9tZXRhL3JlY2lwZXMtZGV2
dG9vbHMvcnBtL2ZpbGVzLzAwMDEtdG9vbHMtZWxmZGVwcy5jYy1SZW1vdmUtZm9ybWF0LW1vZHVs
ZS5wYXRjaApAQCAtMSw0ICsxLDQgQEAKLUZyb20gMzUzNmVmNmJiNzQxNDRjZjlkY2UxMDIwMGNk
NjJjMmFkOWY3Y2FlNCBNb24gU2VwIDE3IDAwOjAwOjAwIDIwMDEKK0Zyb20gNDkyMzU0MzRkMzU2
ODA3NzAzNmIwYzAwZWRiOWI3ZjMxMzEzMzdlZCBNb24gU2VwIDE3IDAwOjAwOjAwIDIwMDEKIEZy
b206IFJvYmVydCBZYW5nIDxsaWV6aGkueWFuZ0B3aW5kcml2ZXIuY29tPgogRGF0ZTogVGh1LCAx
NSBKYW4gMjAyNiAxOTozNjoxNyAtMDgwMAogU3ViamVjdDogW1BBVENIXSB0b29scy9lbGZkZXBz
LmNjOiBSZW1vdmUgZm9ybWF0IG1vZHVsZQpAQCAtMTQsNyArMTQsNyBAQCBTaWduZWQtb2ZmLWJ5
OiBTdW1hbnRoIEdhdmluaSA8c3VtYW50aC5nYXZpbmlAd2luZHJpdmVyLmNvbT4KICAxIGZpbGUg
Y2hhbmdlZCwgMSBpbnNlcnRpb24oKyksIDIgZGVsZXRpb25zKC0pCiAKIGRpZmYgLS1naXQgYS90
b29scy9lbGZkZXBzLmNjIGIvdG9vbHMvZWxmZGVwcy5jYwotaW5kZXggMTc4ODRiMjRlLi4zM2Zm
OGQ3NDAgMTAwNjQ0CitpbmRleCAxMDlmNzg4M2EuLjBlZWNjNzZiNyAxMDA2NDQKIC0tLSBhL3Rv
b2xzL2VsZmRlcHMuY2MKICsrKyBiL3Rvb2xzL2VsZmRlcHMuY2MKIEBAIC0xLDYgKzEsNSBAQApA
QCAtMzMsNiArMzMsMyBAQCBpbmRleCAxNzg4NGIyNGUuLjMzZmY4ZDc0MCAxMDA2NDQKICAJYWRk
RGVwKGRlcHMsIGRlcCk7CiAgICAgIH0KICB9Ci0tLSAKLTIuNDkuMAotCmRpZmYgLS1naXQgYS9t
ZXRhL3JlY2lwZXMtZGV2dG9vbHMvcnBtL2ZpbGVzLzAwMDItQWRkLXN1cHBvcnQtZm9yLXByZWZp
eGluZy1ldGMtZnJvbS1SUE1fRVRDQ09ORklHRElSLS5wYXRjaCBiL21ldGEvcmVjaXBlcy1kZXZ0
b29scy9ycG0vZmlsZXMvMDAwMi1BZGQtc3VwcG9ydC1mb3ItcHJlZml4aW5nLWV0Yy1mcm9tLVJQ
TV9FVENDT05GSUdESVItLnBhdGNoCmluZGV4IDEwMDQyNTNmZjguLmU5OGE4MTJmYTIgMTAwNjQ0
Ci0tLSBhL21ldGEvcmVjaXBlcy1kZXZ0b29scy9ycG0vZmlsZXMvMDAwMi1BZGQtc3VwcG9ydC1m
b3ItcHJlZml4aW5nLWV0Yy1mcm9tLVJQTV9FVENDT05GSUdESVItLnBhdGNoCisrKyBiL21ldGEv
cmVjaXBlcy1kZXZ0b29scy9ycG0vZmlsZXMvMDAwMi1BZGQtc3VwcG9ydC1mb3ItcHJlZml4aW5n
LWV0Yy1mcm9tLVJQTV9FVENDT05GSUdESVItLnBhdGNoCkBAIC0xLDQgKzEsNCBAQAotRnJvbSA3
Y2MxYzhjZmNjNjIwZGVjMjg0MjA0YmUwYWU0NDE2ZmQ5ZmVkOTVkIE1vbiBTZXAgMTcgMDA6MDA6
MDAgMjAwMQorRnJvbSAyODA5M2U5YjY4NWM5OGQwNjBlOGU4N2RjMGU2NTg3MWQxNjdmOTA1IE1v
biBTZXAgMTcgMDA6MDA6MDAgMjAwMQogRnJvbTogQWxleGFuZGVyIEthbmF2aW4gPGFsZXgua2Fu
YXZpbkBnbWFpbC5jb20+CiBEYXRlOiBGcmksIDIwIEphbiAyMDE3IDEzOjMzOjA1ICswMjAwCiBT
dWJqZWN0OiBbUEFUQ0hdIEFkZCBzdXBwb3J0IGZvciBwcmVmaXhpbmcgL2V0YyBmcm9tIFJQTV9F
VENDT05GSUdESVIKQEAgLTE4LDcgKzE4LDcgQEAgU2lnbmVkLW9mZi1ieTogU3VtYW50aCBHYXZp
bmkgPHN1bWFudGguZ2F2aW5pQHdpbmRyaXZlci5jb20+CiAgMSBmaWxlIGNoYW5nZWQsIDEzIGlu
c2VydGlvbnMoKyksIDUgZGVsZXRpb25zKC0pCiAKIGRpZmYgLS1naXQgYS9saWIvcnBtcmMuY2Mg
Yi9saWIvcnBtcmMuY2MKLWluZGV4IGNlYTZmNGJjNS4uZTZjZjIxZTFiIDEwMDY0NAoraW5kZXgg
Y2VhNmY0YmM1Li4zYWFiNjY1YjQgMTAwNjQ0CiAtLS0gYS9saWIvcnBtcmMuY2MKICsrKyBiL2xp
Yi9ycG1yYy5jYwogQEAgLTM4NiwxMSArMzg2LDE0IEBAIHN0YXRpYyB2b2lkIHNldERlZmF1bHRz
KHZvaWQpCmRpZmYgLS1naXQgYS9tZXRhL3JlY2lwZXMtZGV2dG9vbHMvcnBtL2ZpbGVzLzAwMDIt
cnBtaW8tcnBtZ2xvYi5jLWF2b2lkLXVzaW5nLUdMT0JfQlJBQ0UtaWYtdW5kZWZpbmVkLS5wYXRj
aCBiL21ldGEvcmVjaXBlcy1kZXZ0b29scy9ycG0vZmlsZXMvMDAwMi1ycG1pby1ycG1nbG9iLmMt
YXZvaWQtdXNpbmctR0xPQl9CUkFDRS1pZi11bmRlZmluZWQtLnBhdGNoCmluZGV4IDU5ODU1NDY2
ZGEuLmE5NGRmOTBjOGQgMTAwNjQ0Ci0tLSBhL21ldGEvcmVjaXBlcy1kZXZ0b29scy9ycG0vZmls
ZXMvMDAwMi1ycG1pby1ycG1nbG9iLmMtYXZvaWQtdXNpbmctR0xPQl9CUkFDRS1pZi11bmRlZmlu
ZWQtLnBhdGNoCisrKyBiL21ldGEvcmVjaXBlcy1kZXZ0b29scy9ycG0vZmlsZXMvMDAwMi1ycG1p
by1ycG1nbG9iLmMtYXZvaWQtdXNpbmctR0xPQl9CUkFDRS1pZi11bmRlZmluZWQtLnBhdGNoCkBA
IC0xLDQgKzEsNCBAQAotRnJvbSBkODk3MmZmN2ZhMGEzMGUxOTkxNDRiYTEzNTIyM2JmNTYxODc0
ZTAxIE1vbiBTZXAgMTcgMDA6MDA6MDAgMjAwMQorRnJvbSA4NWMzMTZlOWU0OTE5OTQwYmE0ZTVi
OTU2OWM4ZTNiMTJiZjUyNzcyIE1vbiBTZXAgMTcgMDA6MDA6MDAgMjAwMQogRnJvbTogQWxleGFu
ZGVyIEthbmF2aW4gPGFsZXhAbGludXRyb25peC5kZT4KIERhdGU6IFR1ZSwgMTYgSmFuIDIwMjQg
MDk6NTk6MjYgKzAxMDAKIFN1YmplY3Q6IFtQQVRDSF0gcnBtaW8vcnBtZ2xvYi5jYzogYXZvaWQg
dXNpbmcgR0xPQl9CUkFDRSBpZiB1bmRlZmluZWQgYnkgQwpAQCAtMjAsMTAgKzIwLDEwIEBAIFNp
Z25lZC1vZmYtYnk6IFN1bWFudGggR2F2aW5pIDxzdW1hbnRoLmdhdmluaUB3aW5kcml2ZXIuY29t
PgogIDEgZmlsZSBjaGFuZ2VkLCA2IGluc2VydGlvbnMoKykKIAogZGlmZiAtLWdpdCBhL3JwbWlv
L3JwbWdsb2IuY2MgYi9ycG1pby9ycG1nbG9iLmNjCi1pbmRleCBlYjQzOWNhZDguLjFlZWYwYjg1
MSAxMDA2NDQKK2luZGV4IDkwNDI2YjdhOS4uZDc0OWRkOGY4IDEwMDY0NAogLS0tIGEvcnBtaW8v
cnBtZ2xvYi5jYwogKysrIGIvcnBtaW8vcnBtZ2xvYi5jYwotQEAgLTMzLDYgKzMzLDEyIEBACitA
QCAtMzEsNiArMzEsMTIgQEAKICAKICAjaW5jbHVkZSAiZGVidWcuaCIKICAKZGlmZiAtLWdpdCBh
L21ldGEvcmVjaXBlcy1kZXZ0b29scy9ycG0vZmlsZXMvMDAwMy1Eby1ub3QtaW5zdGFsbC10aGUt
cGtnY29uZmlnLWRlcGVuZGVuY3ktZ2VuZXJhdG9yLnBhdGNoIGIvbWV0YS9yZWNpcGVzLWRldnRv
b2xzL3JwbS9maWxlcy8wMDAzLURvLW5vdC1pbnN0YWxsLXRoZS1wa2djb25maWctZGVwZW5kZW5j
eS1nZW5lcmF0b3IucGF0Y2gKaW5kZXggY2EyYmM5ZjI3MC4uZDNiZjFjM2IwZSAxMDA2NDQKLS0t
IGEvbWV0YS9yZWNpcGVzLWRldnRvb2xzL3JwbS9maWxlcy8wMDAzLURvLW5vdC1pbnN0YWxsLXRo
ZS1wa2djb25maWctZGVwZW5kZW5jeS1nZW5lcmF0b3IucGF0Y2gKKysrIGIvbWV0YS9yZWNpcGVz
LWRldnRvb2xzL3JwbS9maWxlcy8wMDAzLURvLW5vdC1pbnN0YWxsLXRoZS1wa2djb25maWctZGVw
ZW5kZW5jeS1nZW5lcmF0b3IucGF0Y2gKQEAgLTEsNSArMSw2IEBACitGcm9tIGQ5ZGY4YWE5NzE3
NzQxYTVhNjBkOTMzMWZhNjg5YzY1YWRmNzRhMWIgTW9uIFNlcCAxNyAwMDowMDowMCAyMDAxCiBG
cm9tOiBTdW1hbnRoIEdhdmluaSA8c3VtYW50aC5nYXZpbmlAd2luZHJpdmVyLmNvbT4KLURhdGU6
IEZyaSwgMjkgQXVnIDIwMjYgMDA6MDA6MDAgLTA3MDAKK0RhdGU6IFNhdCwgMjkgQXVnIDIwMjYg
MDA6MDA6MDAgLTA3MDAKIFN1YmplY3Q6IFtQQVRDSF0gRG8gbm90IGluc3RhbGwgdGhlIHBrZ2Nv
bmZpZyBkZXBlbmRlbmN5IGdlbmVyYXRvcgogCiBSUE0gNiBkcm9wcGVkIHRoZSBleHRlcm5hbCBf
X2ZpbmRfcmVxdWlyZXMvX19maW5kX3Byb3ZpZGVzIGdlbmVyYXRvciBhbmQKQEAgLTMyLDYgKzMz
LDcgQEAgU2lnbmVkLW9mZi1ieTogU3VtYW50aCBHYXZpbmkgPHN1bWFudGguZ2F2aW5pQHdpbmRy
aXZlci5jb20+CiAgMiBmaWxlcyBjaGFuZ2VkLCAxIGluc2VydGlvbigrKSwgMiBkZWxldGlvbnMo
LSkKIAogZGlmZiAtLWdpdCBhL2ZpbGVhdHRycy9DTWFrZUxpc3RzLnR4dCBiL2ZpbGVhdHRycy9D
TWFrZUxpc3RzLnR4dAoraW5kZXggZTI3Nzk3YWFhLi43OTA4MmIzZWMgMTAwNjQ0CiAtLS0gYS9m
aWxlYXR0cnMvQ01ha2VMaXN0cy50eHQKICsrKyBiL2ZpbGVhdHRycy9DTWFrZUxpc3RzLnR4dAog
QEAgLTEsNiArMSw2IEBACkBAIC00Myw2ICs0NSw3IEBAIGRpZmYgLS1naXQgYS9maWxlYXR0cnMv
Q01ha2VMaXN0cy50eHQgYi9maWxlYXR0cnMvQ01ha2VMaXN0cy50eHQKICAJREVTVElOQVRJT04g
JHtSUE1fQ09ORklHRElSfS9maWxlYXR0cnMKICApCiBkaWZmIC0tZ2l0IGEvc2NyaXB0cy9DTWFr
ZUxpc3RzLnR4dCBiL3NjcmlwdHMvQ01ha2VMaXN0cy50eHQKK2luZGV4IDcxN2M1OWMzYy4uNjc3
NTMwYzdmIDEwMDY0NAogLS0tIGEvc2NyaXB0cy9DTWFrZUxpc3RzLnR4dAogKysrIGIvc2NyaXB0
cy9DTWFrZUxpc3RzLnR4dAogQEAgLTUsNyArNSw2IEBAIGluc3RhbGwoUFJPR1JBTVMKZGlmZiAt
LWdpdCBhL21ldGEvcmVjaXBlcy1kZXZ0b29scy9ycG0vZmlsZXMvMDAxNi1ycG1zY3JpcHQuYy1j
aGFuZ2UtbG9nZ2luZy1sZXZlbC1hcm91bmQtc2NyaXB0bGV0cy10LnBhdGNoIGIvbWV0YS9yZWNp
cGVzLWRldnRvb2xzL3JwbS9maWxlcy8wMDE2LXJwbXNjcmlwdC5jLWNoYW5nZS1sb2dnaW5nLWxl
dmVsLWFyb3VuZC1zY3JpcHRsZXRzLXQucGF0Y2gKaW5kZXggODRmOTA5YzY4Yi4uZWNiMjNiMDE4
YiAxMDA2NDQKLS0tIGEvbWV0YS9yZWNpcGVzLWRldnRvb2xzL3JwbS9maWxlcy8wMDE2LXJwbXNj
cmlwdC5jLWNoYW5nZS1sb2dnaW5nLWxldmVsLWFyb3VuZC1zY3JpcHRsZXRzLXQucGF0Y2gKKysr
IGIvbWV0YS9yZWNpcGVzLWRldnRvb2xzL3JwbS9maWxlcy8wMDE2LXJwbXNjcmlwdC5jLWNoYW5n
ZS1sb2dnaW5nLWxldmVsLWFyb3VuZC1zY3JpcHRsZXRzLXQucGF0Y2gKQEAgLTEsNCArMSw0IEBA
Ci1Gcm9tIDQ1MmI2OTZlYTNlMTk3NWVhMzBjZjdhOTI2NzhhYTRiMzE2ZTYzMDAgTW9uIFNlcCAx
NyAwMDowMDowMCAyMDAxCitGcm9tIDY2NTFkNTc1ZDk2MzY0YjI5N2MxZTljOGM1YzMwMmQyNWY3
M2IzZWMgTW9uIFNlcCAxNyAwMDowMDowMCAyMDAxCiBGcm9tOiBBbGV4YW5kZXIgS2FuYXZpbiA8
YWxleC5rYW5hdmluQGdtYWlsLmNvbT4KIERhdGU6IFRodSwgMTAgSmFuIDIwMTkgMTg6MTQ6MTgg
KzAxMDAKIFN1YmplY3Q6IFtQQVRDSF0gcnBtc2NyaXB0LmNjOiBjaGFuZ2UgbG9nZ2luZyBsZXZl
bCBhcm91bmQgc2NyaXB0bGV0cyB0byBJTkZPCkBAIC0xOSwxMCArMTksMTAgQEAgU2lnbmVkLW9m
Zi1ieTogU3VtYW50aCBHYXZpbmkgPHN1bWFudGguZ2F2aW5pQHdpbmRyaXZlci5jb20+CiAgMSBm
aWxlIGNoYW5nZWQsIDQgaW5zZXJ0aW9ucygrKSwgNCBkZWxldGlvbnMoLSkKIAogZGlmZiAtLWdp
dCBhL2xpYi9ycG1zY3JpcHQuY2MgYi9saWIvcnBtc2NyaXB0LmNjCi1pbmRleCBmZTVmYzkxMzgu
Ljg2MWZkOGNhOCAxMDA2NDQKK2luZGV4IGFkMjU3YjdhYi4uZTdkYjRjNjU5IDEwMDY0NAogLS0t
IGEvbGliL3JwbXNjcmlwdC5jYwogKysrIGIvbGliL3JwbXNjcmlwdC5jYwotQEAgLTI5OSw3ICsy
OTksNyBAQCBzdGF0aWMgY2hhciAqIHdyaXRlU2NyaXB0KGNvbnN0IGNoYXIgKmNtZCwgY29uc3Qg
Y2hhciAqc2NyaXB0KQorQEAgLTMxNiw3ICszMTYsNyBAQCBzdGF0aWMgY2hhciAqIHdyaXRlU2Ny
aXB0KGNvbnN0IGNoYXIgKmNtZCwgY29uc3QgY2hhciAqc2NyaXB0KQogICAgICBpZiAoRmVycm9y
KGZkKSkKICAJZ290byBleGl0OwogIApAQCAtMzEsNyArMzEsNyBAQCBpbmRleCBmZTVmYzkxMzgu
Ljg2MWZkOGNhOCAxMDA2NDQKICAJc3RhdGljIGNvbnN0IGNoYXIgc2V0X3hbXSA9ICJzZXQgLXhc
biI7CiAgCS8qIEFzc3VtZSBmYWlsdXJlcyB3aWxsIGJlIGNhdWdodCBieSB0aGUgd3JpdGUgYmVs
b3cgKi8KICAJRndyaXRlKHNldF94LCBzaXplb2Yoc2V0X3hbMF0pLCBzaXplb2Yoc2V0X3gpLTEs
IGZkKTsKLUBAIC0zMzAsNyArMzMwLDcgQEAgc3RhdGljIHJwbVJDIHJ1bkV4dFNjcmlwdChycG1Q
bHVnaW5zIHBsdWdpbnMsIEFSR1ZfY29uc3RfdCBwcmVmaXhlcywKK0BAIC0zNDcsNyArMzQ3LDcg
QEAgc3RhdGljIHJwbVJDIHJ1bkV4dFNjcmlwdChycG1QbHVnaW5zIHBsdWdpbnMsIEFSR1ZfY29u
c3RfdCBwcmVmaXhlcywKICAgICAgY2hhciAqbWxpbmUgPSBOVUxMOwogICAgICBycG1SQyByYyA9
IFJQTVJDX0ZBSUw7CiAgCkBAIC00MCw3ICs0MCw3IEBAIGluZGV4IGZlNWZjOTEzOC4uODYxZmQ4
Y2E4IDEwMDY0NAogIAogICAgICBpZiAoc2NyaXB0LT5ib2R5KSB7CiAgCWZuID0gd3JpdGVTY3Jp
cHQoKmFyZ3ZwWzBdLCBzY3JpcHQtPmJvZHkpOwotQEAgLTM4Miw3ICszODIsNyBAQCBzdGF0aWMg
cnBtUkMgcnVuRXh0U2NyaXB0KHJwbVBsdWdpbnMgcGx1Z2lucywgQVJHVl9jb25zdF90IHByZWZp
eGVzLAorQEAgLTM5OSw3ICszOTksNyBAQCBzdGF0aWMgcnBtUkMgcnVuRXh0U2NyaXB0KHJwbVBs
dWdpbnMgcGx1Z2lucywgQVJHVl9jb25zdF90IHByZWZpeGVzLAogIAkJc2NyaXB0LT5kZXNjciwg
c3RyZXJyb3IoZXJybm8pKTsKICAJZ290byBleGl0OwogICAgICB9IGVsc2UgaWYgKHBpZCA9PSAw
KSB7LyogQ2hpbGQgKi8KQEAgLTQ5LDcgKzQ5LDcgQEAgaW5kZXggZmU1ZmM5MTM4Li44NjFmZDhj
YTggMTAwNjQ0CiAgCSAgICAgICBzY3JpcHQtPmRlc2NyLCAqYXJndnBbMF0sICh1bnNpZ25lZCln
ZXRwaWQoKSk7CiAgCiAgCWZjbG9zZShpbik7Ci1AQCAtNDI2LDcgKzQyNiw3IEBAIHN0YXRpYyBy
cG1SQyBydW5FeHRTY3JpcHQocnBtUGx1Z2lucyBwbHVnaW5zLCBBUkdWX2NvbnN0X3QgcHJlZml4
ZXMsCitAQCAtNDQzLDcgKzQ0Myw3IEBAIHN0YXRpYyBycG1SQyBydW5FeHRTY3JpcHQocnBtUGx1
Z2lucyBwbHVnaW5zLCBBUkdWX2NvbnN0X3QgcHJlZml4ZXMsCiAgCXJlYXBlZCA9IHdhaXRwaWQo
cGlkLCAmc3RhdHVzLCAwKTsKICAgICAgfSB3aGlsZSAocmVhcGVkID09IC0xICYmIGVycm5vID09
IEVJTlRSKTsKICAKZGlmZiAtLWdpdCBhL21ldGEvcmVjaXBlcy1kZXZ0b29scy9ycG0vZmlsZXMv
MDAxNy1jcml0aWNhbGx5LWZhaWwtaWYtcG9zdC1pbnN0YWxsLWZhaWxzLnBhdGNoIGIvbWV0YS9y
ZWNpcGVzLWRldnRvb2xzL3JwbS9maWxlcy8wMDE3LWNyaXRpY2FsbHktZmFpbC1pZi1wb3N0LWlu
c3RhbGwtZmFpbHMucGF0Y2gKaW5kZXggMDVlOGJhMGNmNS4uZGIyMjNjZGMwNyAxMDA2NDQKLS0t
IGEvbWV0YS9yZWNpcGVzLWRldnRvb2xzL3JwbS9maWxlcy8wMDE3LWNyaXRpY2FsbHktZmFpbC1p
Zi1wb3N0LWluc3RhbGwtZmFpbHMucGF0Y2gKKysrIGIvbWV0YS9yZWNpcGVzLWRldnRvb2xzL3Jw
bS9maWxlcy8wMDE3LWNyaXRpY2FsbHktZmFpbC1pZi1wb3N0LWluc3RhbGwtZmFpbHMucGF0Y2gK
QEAgLTEsNCArMSw0IEBACi1Gcm9tIDM5MDg0MWVhNzg3MDQwODgyNmZiZGRhY2Y1MGYwN2E3MDc3
OGEyMmIgTW9uIFNlcCAxNyAwMDowMDowMCAyMDAxCitGcm9tIDY3YTNjOTdjOWFjNjUyZTUyZDE0
YjU5MGUxNjEzMmJjM2VmNGVlOGMgTW9uIFNlcCAxNyAwMDowMDowMCAyMDAxCiBGcm9tOiBBZGFt
IER1c2tldHQgPGFkYW0uZHVza2V0dEBhbWFydWxhc29sdXRpb25zLmNvbT4KIERhdGU6IFRodSwg
MzAgSnVsIDIwMjYgMTI6NDg6MjQgKzAyMDAKIFN1YmplY3Q6IFtQQVRDSF0gY3JpdGljYWxseSBm
YWlsIGlmIHBvc3QtaW5zdGFsbCBmYWlscwpAQCAtMTcsNyArMTcsNyBAQCBTaWduZWQtb2ZmLWJ5
OiBBZGFtIER1c2tldHQgPGFkYW0uZHVza2V0dEBhbWFydWxhc29sdXRpb25zLmNvbT4KICAxIGZp
bGUgY2hhbmdlZCwgMSBpbnNlcnRpb24oKyksIDEgZGVsZXRpb24oLSkKIAogZGlmZiAtLWdpdCBh
L2xpYi9ycG1zY3JpcHQuY2MgYi9saWIvcnBtc2NyaXB0LmNjCi1pbmRleCA5N2JkOGRhNjIuLmEz
NTRkOTQ0YyAxMDA2NDQKK2luZGV4IGU3ZGI0YzY1OS4uMzE1YTdlNDNhIDEwMDY0NAogLS0tIGEv
bGliL3JwbXNjcmlwdC5jYwogKysrIGIvbGliL3JwbXNjcmlwdC5jYwogQEAgLTYwLDcgKzYwLDcg
QEAgc3RhdGljIGNvbnN0IHN0cnVjdCBzY3JpcHRJbmZvX3Mgc2NyaXB0SW5mb1tdID0gewpAQCAt
MjksNiArMjksMyBAQCBpbmRleCA5N2JkOGRhNjIuLmEzNTRkOTQ0YyAxMDA2NDQKICAgICAgeyBS
UE1TQ1JJUFRfUE9TVFVOLCAicG9zdHVuIiwgMCwKICAJUlBNVEFHX1BPU1RVTiwgUlBNVEFHX1BP
U1RVTlBST0csIFJQTVRBR19QT1NUVU5GTEFHUywKICAJMCwgfSwKLS0tIAotMi41NS4wCi0KZGlm
ZiAtLWdpdCBhL21ldGEvcmVjaXBlcy1kZXZ0b29scy9ycG0vcnBtXzYuMS4wLmJiIGIvbWV0YS9y
ZWNpcGVzLWRldnRvb2xzL3JwbS9ycG1fNi4xLjEuYmIKc2ltaWxhcml0eSBpbmRleCA5OSUKcmVu
YW1lIGZyb20gbWV0YS9yZWNpcGVzLWRldnRvb2xzL3JwbS9ycG1fNi4xLjAuYmIKcmVuYW1lIHRv
IG1ldGEvcmVjaXBlcy1kZXZ0b29scy9ycG0vcnBtXzYuMS4xLmJiCmluZGV4IDNjOTdiNGQ4YWIu
LjBhOGU0MmRiMDYgMTAwNjQ0Ci0tLSBhL21ldGEvcmVjaXBlcy1kZXZ0b29scy9ycG0vcnBtXzYu
MS4wLmJiCisrKyBiL21ldGEvcmVjaXBlcy1kZXZ0b29scy9ycG0vcnBtXzYuMS4xLmJiCkBAIC00
NSw3ICs0NSw3IEBAIFNSQ19VUkkgPSAiZ2l0Oi8vZ2l0aHViLmNvbS9ycG0tc29mdHdhcmUtbWFu
YWdlbWVudC9ycG07cHJvdG9jb2w9aHR0cHM7YnJhbmNoPXJwCiAgICAgICAgICAgICIKIAogUEUg
PSAiMSIKLVNSQ1JFViA9ICJmODMyYzdlNjk5NDUyNDhkZDViY2ZjYWNmZDEwYzE3NmVlMzAwZmEy
IgorU1JDUkVWID0gIjI1MjJkNmQyMGFlYTllMmUzYzllYTEyYzZmMWU0YWI4NDEwYjEyNWYiCiAK
IERFUEVORFMgPSAibHVhIGxpYmdjcnlwdCBmaWxlIHBvcHQgeHogYnppcDIgZWxmdXRpbHMgcHl0
aG9uMyBzcWxpdGUzIHpzdGQgc2Nkb2MtbmF0aXZlIgogREVQRU5EUzphcHBlbmQ6Y2xhc3MtbmF0
aXZlID0gIiBmaWxlLXJlcGxhY2VtZW50LW5hdGl2ZSBiemlwMi1yZXBsYWNlbWVudC1uYXRpdmUi
Ci0tIAoyLjQ3LjEKCg==

--===============2242932506679610372==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="rpm-changelog.txt"

Temporarily disable regressed sig corruption test
Preparing for 6.1.1 release
Prevent command injection via spec/source basename
Add a test for CVE-2026-95521
Let headers with a plain string as HEADERI18NTABLE pass for now
Add a beginnings of a unit test for the header API
Fix rpopen()/rpclose() and make them more POSIXy
Sanity check symlink info while iterating an archive (CVE-2026-95520)
Reproducer for the CVE, kinda
Enable quiet mode in sequoia-sq
Remove macro expansion from manifest parsing
Add tests for CVE-2026-95519 manifest injection
Prevent shell injection via RubyGem filenames
Rename a parameter name in doUntar()
Drop leftover filename arg from doUncompress()
Let callers pass the basename to doUntar()
Add a variable argument list to rpopen()
Add a missed test for CVE-2026-84838
Add another test for RubyGem extraction
Tighten up tag type validation on header load
Set td->size for i18n strings as well
Harden file signature data population in the rpmfiles API (CVE-2026-103242)
Add a testcase for CVE-2026-103242
Prevent command injection via rpmbuild -t filename
Add tests for CVE-2026-84837 and CVE-2026-84838
Split out archiver and singleroot in rpmuncompress
Define a nicer alias for the archiveType struct
Fix missing quotes in doUncompress()
Fix an ancient and embarrassing thinko in rasprintf()
Prevent command injection via rpmbuild -t
Enable updates in the test-suite image
Hopefully silence scanners about a can't happen situation
Revert "Return unique top directory iff it exists"
Invert conditional in singleRoot()
Refactor singleRoot()

--===============2242932506679610372==--
