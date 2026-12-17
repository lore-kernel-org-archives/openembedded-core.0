Received: from mx0a-0064b401.pphosted.com (mx0a-0064b401.pphosted.com [205.220.166.238])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.12262.1797474997264773383
 for <openembedded-core@lists.openembedded.org>;
 Wed, 16 Dec 2026 18:36:37 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@windriver.com header.s=PPS06212021 header.b=H1cIKef9;
 spf=none, err=permanent DNS error (domain: oak-lpgbuild08.wrs.com, ip: 205.220.166.238, mailfrom: prvs=681169f817=sgavini@oak-lpgbuild08.wrs.com)
Received: from pps.filterd (m0250810.ppops.net [127.0.0.1])
	by mx0a-0064b401.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH172rp3847491;
	Wed, 16 Dec 2026 18:36:31 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=windriver.com;
	 h=cc:content-transfer-encoding:content-type:date:from
	:in-reply-to:message-id:mime-version:references:subject:to; s=
	PPS06212021; bh=oY+e1v/RDgEV9H0TdEw6hsOguwSwZiHUNjQ3gPhegjQ=; b=
	H1cIKef9SJBcDiPfPBTugpJF80wxUaqmHkukSUx1rWRydPsnDxbL37v/BpGkKKQd
	mRJlwdXj5Y5cDKt/egBy+WxJxsiL8h6kGgfa4D3ynXfi7KJE3kH6cp/0/lWu1+zk
	j6AaqaGzIrkLlGxeCv0YPt9gH/II0Zs7Wz90NxEGNQVvMWLmWDgw/8quDNkvBQP1
	jDWdNBvn976GdrOb87v/Jod1Q8mFmjTJH0aLkO3OpqRf7h00JNFXcuY4X7l24spC
	nimd5pLHEVfZbNxA/ksC77S+FfCmwqT/kciAa0snv5/2cHvgsKmwLM0hM6fp0XnE
	u746dMoy7l7Rav40tbFJCA==
Received: from ala-exchng01.corp.ad.wrs.com (ala-exchng01.wrs.com [128.224.246.36])
	by mx0a-0064b401.pphosted.com (PPS) with ESMTPS id 4jh2e3xpxv-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 16 Dec 2026 18:36:31 -0800 (PST)
Received: from ala-exchng01.corp.ad.wrs.com (10.11.224.121) by
 ala-exchng01.corp.ad.wrs.com (10.11.224.121) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.1.2507.61; Wed, 16 Dec 2026 18:36:30 -0800
Received: from oak-lpgbuild08.wrs.com (10.11.232.110) by
 ala-exchng01.corp.ad.wrs.com (10.11.224.121) with Microsoft SMTP Server id
 15.1.2507.61 via Frontend Transport; Wed, 16 Dec 2026 18:36:30 -0800
Received: by oak-lpgbuild08.wrs.com (Postfix, from userid 1762445539)
	id D39E341C0A96; Thu, 17 Dec 2026 02:36:30 +0000 (UTC)
From: Sumanth Gavini <sumanth.gavini@windriver.com>
To: <openembedded-core@lists.openembedded.org>
CC: <randy.macleod@windriver.com>, <jaipaul.cheernam@est.tech>,
        <sumanth.gavini@windriver.com>
Subject: [PATCH RESEND 1/1] rpm: upgrade 6.1.0 -> 6.1.1
Date: Thu, 17 Dec 2026 02:36:30 +0000
Message-ID: <20261217023630.3157209-2-sumanth.gavini@windriver.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261217023630.3157209-1-sumanth.gavini@windriver.com>
References: <20261217023630.3157209-1-sumanth.gavini@windriver.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=SvAFe/O0 c=1 sm=1 tr=0 ts=6b234aaf cx=c_pps
 a=AbJuCvi4Y3V6hpbCNWx0WA==:117 a=AbJuCvi4Y3V6hpbCNWx0WA==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=bi6dqmuHe4P4UrxVR6um:22
 a=HK-ge7EqtdluswH-FwHe:22 a=t7CeM3EgAAAA:8 a=pGLkceISAAAA:8 a=iP-xVBlJAAAA:8
 a=NEAV23lmAAAA:8 a=do6Y6nU49egPFo6Ob2AA:9 a=rjkJo4a_zkNmA4hN:21
 a=O8hF6Hzn-FEA:10 a=FdTzh2GWekK77mhwV6Dw:22 a=lHLH-nfn2y1bM_0xSXwp:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAxMCBTYWx0ZWRfXxUsVeLmsWPWR
 gegH02l9bfbXOfSiVfEKzM5JIXkLVbKnuCDz396li0q02Q1DZcLHqfH2kGunHmoWaHo/tIcQbrZ
 9TlHzaLB11DMr3LQIhklUyqahVrMt9WUvpIXXtDDNO07ttuNneByUxxqmrEZTtFNQBWmXxIze7P
 LiFI2Hwa8VvcB5gNkOSW7dVJjOpMCotoEVFmYMSptZPxpuzR6g6iYI/M6sF/T99dlDMGHpv5jJe
 fW2PTZ4YA/B0mngYILyqSWCiPT1FxmUDb90D3cmzJ6uhcbWb7j5iRp3s91FnJtNGlwZwUhvjVay
 TLR44Xon7ge9kYqE3qnSb9ACQjGbKF3g6w+R+Nvd3LSRALsSJ97P2+lEDeb7FEk325ysZtLk9Wf
 71SGeRSHXbmGhCjrTNoi6kPbTlc6Vk3EI/yeg8vPorsVlXPl+/Siho6QCceZaz0fWQz0Aq5pAEP
 cM6hFx5mKcZ3H27YdiQ==
X-Proofpoint-ORIG-GUID: Uq1eauiLNGhpqaMInroDbHTaZ8ZY_sIg
X-Proofpoint-GUID: Uq1eauiLNGhpqaMInroDbHTaZ8ZY_sIg
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAxMCBTYWx0ZWRfX2cwMU3R59zJr
 cRpEsr147GzFif61lJWwk3ECj99je+cDW4s3MgV/kXqleM0O9EMQL4OSg/hMmikf388IKYqgUkb
 EYNibnR9TRvqCziPllkV8QOmSKDF5naCz7FLensj/rJT3rsT21lO
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_06,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 adultscore=0 clxscore=1015 impostorscore=0
 bulkscore=0 suspectscore=0 priorityscore=1501 malwarescore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170010
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 17 Dec 2026 02:36:43 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253132
Content-Type: text/plain; charset="utf-8"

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

Signed-off-by: Sumanth Gavini <sumanth.gavini@windriver.com>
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
