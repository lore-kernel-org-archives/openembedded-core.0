Received: from a27-192.smtp-out.us-west-2.amazonses.com (a27-192.smtp-out.us-west-2.amazonses.com [54.240.27.192])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.10906.1797661073168179798
 for <openembedded-core@lists.openembedded.org>;
 Fri, 18 Dec 2026 22:17:53 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@yoctoproject.org header.s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky header.b=LzvJFzWD;
 dkim=pass header.i=@amazonses.com header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=os9tf5Bh;
 spf=pass (domain: us-west-2.amazonses.com, ip: 54.240.27.192, mailfrom: 010101a28cf31bf7-1a1e4580-094a-437b-b207-67313f5d7f64-000000@us-west-2.amazonses.com)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky; d=yoctoproject.org;
	t=1797661072;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date;
	bh=iesRJi7f95QayeDCujS4d2ahZWTB9xlOv4trkAvFDWU=;
	b=LzvJFzWDKTTo2stzCXEGwXpG37GYFYf33m45tw9Uh4yNHtRijogm0aczQdxwLqL2
	HSe+iFPl9E5DW5Ukrw/0NimsbiTr1msjuysN1egGiPlykc03fz/Od1dFueYuO2PwNvZ
	HpFCSPiahCGSW+B6pPyagIpeXPGfeOZ2vv8ffq1I=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1797661072;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date:Feedback-ID;
	bh=iesRJi7f95QayeDCujS4d2ahZWTB9xlOv4trkAvFDWU=;
	b=os9tf5BhMZxVFXBX2wC4C5jjHgGlA7dEibm2Wapv8CkQvZtHLyLipGjSdWU7Smb+
	XXDBZ3EnHmplmFFmrVVF1ng7fZ8sA+Ipo3k39UHovnP19PiJkLMGjCc5u+EvJnmh6Uc
	+lzViUF+AGqLB6PayJMgBo90fZ8Mzxxd/XZvF+XQ=
Content-Type: multipart/mixed; boundary="===============4988486984794631488=="
MIME-Version: 1.0
From: auh@yoctoproject.org
To: Venkatasainath Ravikanti <venkatasainath.ravikanti@windriver.com>
Cc: openembedded-core@lists.openembedded.org
Subject: [AUH] flex: upgrading to 2.7.24 SUCCEEDED
Message-ID: <010101a28cf31bf7-1a1e4580-094a-437b-b207-67313f5d7f64-000000@us-west-2.amazonses.com>
Date: Sat, 19 Dec 2026 06:17:52 +0000
Feedback-ID: ::1.us-west-2.9np3MYPs3fEaOBysGKSlUD4KtcmPijcmS9Az2Hwf7iQ=:AmazonSES
X-SES-Outgoing: 2026.12.19-54.240.27.192
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sat, 19 Dec 2026 06:17:57 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253355

--===============4988486984794631488==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Hello,

this email is a notification from the Auto Upgrade Helper
that the automatic attempt to upgrade the recipe(s) *flex* to *2.7.24* has Succeeded.

Next steps:
    - apply the patch: git am 0001-flex-upgrade-2.7.18-2.7.24.patch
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
From acd61fda7a692a4916c0e41444f0a8c29d77b6a7 Mon Sep 17 00:00:00 2001
From: Upgrade Helper <auh@yoctoproject.org>
Date: Sat, 19 Dec 2026 05:57:47 +0000
Subject: [PATCH] flex: upgrade 2.7.18 -> 2.7.24

[github/codeql-action/analyze](https://github.com/github/codeql-action).Updates
`github/codeql-action/init` from 4.39.5 to 4.39.6 - [Release
notes](https://github.com/github/codeql-action/releases) -

[Changelog](https://github.com/github/codeql-action/blob/main/CHANGELOG.md)-

[Commits](https://github.com/github/codeql-action/compare/915412ff23e8b7659517e6
07487dbeae018f2934...819595899d1cfe1cc8699600736abce75d59edb3)Updates
`github/codeql-action/analyze` from 4.39.5 to 4.39.6 - [Release
notes](https://github.com/github/codeql-action/releases) -

[Changelog](https://github.com/github/codeql-action/blob/main/CHANGELOG.md)-

[Commits](https://github.com/github/codeql-action/compare/915412ff23e8b7659517e6
07487dbeae018f2934...819595899d1cfe1cc8699600736abce75d59edb3)--- updated-
dependencies: - dependency-name: github/codeql-action/init   dependency-version:
4.39.6   dependency-type: direct:production   update-type: version-
update:semver-patch   dependency-group: github-actions - dependency-name:
github/codeql-action/analyze   dependency-version: 4.39.6   dependency-type:
direct:production   update-type: version-update:semver-patch   dependency-group:
github-actions ...  Signed-off-by: dependabot[bot] <support@github.com>

ghcr.io/westes/flex-
ci@sha256:b3022b4a0631c728fc76172fc92b515d831d7b53a954b6dde6217791bf272fb7.
---
 ...ompat.nc-skip-the-test-when-the-C-compiler-cann.patch | 5 +----
 ...-add-a-target-for-building-tests-without-runnin.patch | 9 +++------
 .../flex/{flex_2.7.18.bb => flex_2.7.24.bb}              | 2 +-
 3 files changed, 5 insertions(+), 11 deletions(-)
 rename meta/recipes-devtools/flex/{flex_2.7.18.bb => flex_2.7.24.bb} (97%)

diff --git a/meta/recipes-devtools/flex/flex/0001-names_compat.nc-skip-the-test-when-the-C-compiler-cann.patch b/meta/recipes-devtools/flex/flex/0001-names_compat.nc-skip-the-test-when-the-C-compiler-cann.patch
index b4f0ffe213..268a3736a1 100644
--- a/meta/recipes-devtools/flex/flex/0001-names_compat.nc-skip-the-test-when-the-C-compiler-cann.patch
+++ b/meta/recipes-devtools/flex/flex/0001-names_compat.nc-skip-the-test-when-the-C-compiler-cann.patch
@@ -1,4 +1,4 @@
-From f24fd4fe4e5fd9011b1aa9d7d2e6560d39487a07 Mon Sep 17 00:00:00 2001
+From 21f19dc296726dd5e5d1b408855b8dd481252370 Mon Sep 17 00:00:00 2001
 From: Venkatasainath Ravikanti <venkatasainath.ravikanti@windriver.com>
 Date: Mon, 30 Nov 2026 20:03:41 +0000
 Subject: [PATCH] names_compat.nc: skip the test when the C compiler cannot
@@ -34,6 +34,3 @@ index 0693548..6bdaf0f 100644
  cat > "$work/own_type.l" <<'EOT'
  %top{
  struct yyguts_t;
--- 
-2.54.0
-
diff --git a/meta/recipes-devtools/flex/flex/0001-tests-add-a-target-for-building-tests-without-runnin.patch b/meta/recipes-devtools/flex/flex/0001-tests-add-a-target-for-building-tests-without-runnin.patch
index 56ae496c9c..6e57e690b9 100644
--- a/meta/recipes-devtools/flex/flex/0001-tests-add-a-target-for-building-tests-without-runnin.patch
+++ b/meta/recipes-devtools/flex/flex/0001-tests-add-a-target-for-building-tests-without-runnin.patch
@@ -1,4 +1,4 @@
-From b4aa18d939fc0c8825fa584dfcee1a7da61099cf Mon Sep 17 00:00:00 2001
+From bccf3cdf6e181e608d81a579ec0de60bbd35d8d5 Mon Sep 17 00:00:00 2001
 From: Alexander Kanavin <alex.kanavin@gmail.com>
 Date: Thu, 10 Dec 2015 16:09:26 +0200
 Subject: [PATCH] tests: add a target for building tests without running them
@@ -10,12 +10,12 @@ Signed-off-by: Alexander Kanavin <alex.kanavin@gmail.com>
  1 file changed, 3 insertions(+)
 
 diff --git a/tests/Makefile.am b/tests/Makefile.am
-index 84aa370..0d95090 100644
+index e94f936..e2d2b02 100644
 --- a/tests/Makefile.am
 +++ b/tests/Makefile.am
 @@ -23,6 +23,9 @@ AM_CFLAGS = $(WARNINGFLAGS)
  
- TESTS = $(check_PROGRAMS) options.cn skel_option.skel m4_injection.inj header_file_error.hfe fallthrough.ft bufsiz.bs flexlexer_header.hdr prefix_odr.odr names_compat.nc quoted_nul.nul line_placement.lp define_option.def call_arguments.ca
+ TESTS = $(check_PROGRAMS) options.cn skel_option.skel m4_injection.inj header_file_error.hfe fallthrough.ft bufsiz.bs flexlexer_header.hdr prefix_odr.odr names_compat.nc quoted_nul.nul line_placement.lp line_filename.lf define_option.def call_arguments.ca option_value.ov yywrap_declaration.ywd outfile_delete.od recursive_definition.rd
  
 +# This allows building tests without running them
 +buildtests: $(TESTS)
@@ -23,6 +23,3 @@ index 84aa370..0d95090 100644
  # The script testwrapper.sh will run most tests as is. A couple tests
  # in the suite end in .direct, .cn. and the like so that we can pass
  # different arguments to the test runner. We list those extensions so
--- 
-2.54.0
-
diff --git a/meta/recipes-devtools/flex/flex_2.7.18.bb b/meta/recipes-devtools/flex/flex_2.7.24.bb
similarity index 97%
rename from meta/recipes-devtools/flex/flex_2.7.18.bb
rename to meta/recipes-devtools/flex/flex_2.7.24.bb
index ce0902871c..dee3b72d74 100644
--- a/meta/recipes-devtools/flex/flex_2.7.18.bb
+++ b/meta/recipes-devtools/flex/flex_2.7.24.bb
@@ -18,7 +18,7 @@ SRC_URI = "${GITHUB_BASE_URI}/download/v${PV}/flex-${PV}.tar.gz \
            file://0001-names_compat.nc-skip-the-test-when-the-C-compiler-cann.patch \
            "
 
-SRC_URI[sha256sum] = "c4c3c44ba8b8688b5004224a4667ba86a5a896b513ed67559bc63f474e58f261"
+SRC_URI[sha256sum] = "d680ebfea5d955693cc0a61076962cac547403d79c041208677c4a98ffee749b"
 
 GITHUB_BASE_URI = "https://github.com/westes/flex/releases"
 
-- 
2.47.1


--===============4988486984794631488==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff-full.txt"

packages/x86-64-v3-poky-linux/flex/flex-dbg: PKGSIZE changed from 15337008 to 16436696 (+7%)
packages/x86-64-v3-poky-linux/flex/flex-dbg: FILELIST: added "/usr/lib/flex/ptest/.debug/yyinput_eof_r /usr/lib/flex/ptest/.debug/bufsize_const_c99 /usr/lib/flex/ptest/.debug/start_stack_top_cxx /usr/lib/flex/ptest/.debug/yyinput_eof /usr/lib/flex/ptest/.debug/noyypanic_cxx /usr/lib/flex/ptest/.debug/start_stack_top_reentrant /usr/lib/flex/ptest/.debug/restart_null_c99 /usr/lib/flex/ptest/.debug/cxx_yyinput_eof /usr/lib/flex/ptest/.debug/restart_null_r /usr/lib/flex/ptest/.debug/start_stack_top /usr/lib/flex/ptest/.debug/noyypanic_reentrant /usr/lib/flex/ptest/.debug/restart_null /usr/lib/flex/ptest/.debug/start_stack_top_c99 /usr/lib/flex/ptest/.debug/yyinput_eof_c99 /usr/lib/flex/ptest/.debug/noyypanic"
packages/x86-64-v3-poky-linux/flex/flex-dbg: PKGV changed from 2.7.18 [default] to 2.7.24 [default]
packages/x86-64-v3-poky-linux/flex/flex-dbg: PV changed from "2.7.18" to "2.7.24"
packages/x86-64-v3-poky-linux/flex/flex-dev: PKGV changed from 2.7.18 [default] to 2.7.24 [default]
packages/x86-64-v3-poky-linux/flex/flex-dev: PV changed from "2.7.18" to "2.7.24"
packages/x86-64-v3-poky-linux/flex/flex-doc: PKGSIZE changed from 506931 to 512667 (+1%)
packages/x86-64-v3-poky-linux/flex/flex-doc: PKGV changed from 2.7.18 [default] to 2.7.24 [default]
packages/x86-64-v3-poky-linux/flex/flex-doc: PV changed from "2.7.18" to "2.7.24"
packages/x86-64-v3-poky-linux/flex/flex-libfl: PKGV changed from 2.7.18 [default] to 2.7.24 [default]
packages/x86-64-v3-poky-linux/flex/flex-libfl: PV changed from "2.7.18" to "2.7.24"
packages/x86-64-v3-poky-linux/flex/flex-locale-bg: PKGSIZE changed from 27092 to 27239 (+1%)
packages/x86-64-v3-poky-linux/flex/flex-locale-bg: PKGV changed from 2.7.18 [default] to 2.7.24 [default]
packages/x86-64-v3-poky-linux/flex/flex-locale-bg: PV changed from "2.7.18" to "2.7.24"
packages/x86-64-v3-poky-linux/flex/flex-locale-ca: PKGSIZE changed from 19323 to 19431 (+1%)
packages/x86-64-v3-poky-linux/flex/flex-locale-ca: PKGV changed from 2.7.18 [default] to 2.7.24 [default]
packages/x86-64-v3-poky-linux/flex/flex-locale-ca: PV changed from "2.7.18" to "2.7.24"
packages/x86-64-v3-poky-linux/flex/flex-locale-da: PKGSIZE changed from 18183 to 18287 (+1%)
packages/x86-64-v3-poky-linux/flex/flex-locale-da: PKGV changed from 2.7.18 [default] to 2.7.24 [default]
packages/x86-64-v3-poky-linux/flex/flex-locale-da: PV changed from "2.7.18" to "2.7.24"
packages/x86-64-v3-poky-linux/flex/flex-locale-de: PKGSIZE changed from 19176 to 19282 (+1%)
packages/x86-64-v3-poky-linux/flex/flex-locale-de: PKGV changed from 2.7.18 [default] to 2.7.24 [default]
packages/x86-64-v3-poky-linux/flex/flex-locale-de: PV changed from "2.7.18" to "2.7.24"
packages/x86-64-v3-poky-linux/flex/flex-locale-en+boldquot: PKGSIZE changed from 19079 to 19339 (+1%)
packages/x86-64-v3-poky-linux/flex/flex-locale-en+boldquot: PKGV changed from 2.7.18 [default] to 2.7.24 [default]
packages/x86-64-v3-poky-linux/flex/flex-locale-en+boldquot: PV changed from "2.7.18" to "2.7.24"
packages/x86-64-v3-poky-linux/flex/flex-locale-en+quot: PKGSIZE changed from 18915 to 19167 (+1%)
packages/x86-64-v3-poky-linux/flex/flex-locale-en+quot: PKGV changed from 2.7.18 [default] to 2.7.24 [default]
packages/x86-64-v3-poky-linux/flex/flex-locale-en+quot: PV changed from "2.7.18" to "2.7.24"
packages/x86-64-v3-poky-linux/flex/flex-locale-eo: PKGSIZE changed from 18025 to 18127 (+1%)
packages/x86-64-v3-poky-linux/flex/flex-locale-eo: PKGV changed from 2.7.18 [default] to 2.7.24 [default]
packages/x86-64-v3-poky-linux/flex/flex-locale-eo: PV changed from "2.7.18" to "2.7.24"
packages/x86-64-v3-poky-linux/flex/flex-locale-es: PKGSIZE changed from 19270 to 19375 (+1%)
packages/x86-64-v3-poky-linux/flex/flex-locale-es: PKGV changed from 2.7.18 [default] to 2.7.24 [default]
packages/x86-64-v3-poky-linux/flex/flex-locale-es: PV changed from "2.7.18" to "2.7.24"
packages/x86-64-v3-poky-linux/flex/flex-locale-fi: PKGSIZE changed from 18997 to 19097 (+1%)
packages/x86-64-v3-poky-linux/flex/flex-locale-fi: PKGV changed from 2.7.18 [default] to 2.7.24 [default]
packages/x86-64-v3-poky-linux/flex/flex-locale-fi: PV changed from "2.7.18" to "2.7.24"
packages/x86-64-v3-poky-linux/flex/flex-locale-fr: PKGSIZE changed from 21339 to 21449 (+1%)
packages/x86-64-v3-poky-linux/flex/flex-locale-fr: PKGV changed from 2.7.18 [default] to 2.7.24 [default]
packages/x86-64-v3-poky-linux/flex/flex-locale-fr: PV changed from "2.7.18" to "2.7.24"
packages/x86-64-v3-poky-linux/flex/flex-locale-ga: PKGSIZE changed from 19179 to 19278 (+1%)
packages/x86-64-v3-poky-linux/flex/flex-locale-ga: PKGV changed from 2.7.18 [default] to 2.7.24 [default]
packages/x86-64-v3-poky-linux/flex/flex-locale-ga: PV changed from "2.7.18" to "2.7.24"
packages/x86-64-v3-poky-linux/flex/flex-locale-hr: PKGSIZE changed from 18516 to 18619 (+1%)
packages/x86-64-v3-poky-linux/flex/flex-locale-hr: PKGV changed from 2.7.18 [default] to 2.7.24 [default]
packages/x86-64-v3-poky-linux/flex/flex-locale-hr: PV changed from "2.7.18" to "2.7.24"
packages/x86-64-v3-poky-linux/flex/flex-locale-ka: PKGSIZE changed from 5040 to 5225 (+4%)
packages/x86-64-v3-poky-linux/flex/flex-locale-ka: PKGV changed from 2.7.18 [default] to 2.7.24 [default]
packages/x86-64-v3-poky-linux/flex/flex-locale-ka: PV changed from "2.7.18" to "2.7.24"
packages/x86-64-v3-poky-linux/flex/flex-locale-ko: PKGSIZE changed from 19484 to 19584 (+1%)
packages/x86-64-v3-poky-linux/flex/flex-locale-ko: PKGV changed from 2.7.18 [default] to 2.7.24 [default]
packages/x86-64-v3-poky-linux/flex/flex-locale-ko: PV changed from "2.7.18" to "2.7.24"
packages/x86-64-v3-poky-linux/flex/flex-locale-lv: PKGSIZE changed from 20131 to 20230 (+0%)
packages/x86-64-v3-poky-linux/flex/flex-locale-lv: PKGV changed from 2.7.18 [default] to 2.7.24 [default]
packages/x86-64-v3-poky-linux/flex/flex-locale-lv: PV changed from "2.7.18" to "2.7.24"
packages/x86-64-v3-poky-linux/flex/flex-locale-nl: PKGSIZE changed from 19979 to 20082 (+1%)
packages/x86-64-v3-poky-linux/flex/flex-locale-nl: PKGV changed from 2.7.18 [default] to 2.7.24 [default]
packages/x86-64-v3-poky-linux/flex/flex-locale-nl: PV changed from "2.7.18" to "2.7.24"
packages/x86-64-v3-poky-linux/flex/flex-locale-pl: PKGSIZE changed from 20265 to 20373 (+1%)
packages/x86-64-v3-poky-linux/flex/flex-locale-pl: PKGV changed from 2.7.18 [default] to 2.7.24 [default]
packages/x86-64-v3-poky-linux/flex/flex-locale-pl: PV changed from "2.7.18" to "2.7.24"
packages/x86-64-v3-poky-linux/flex/flex-locale-pt-br: PKGSIZE changed from 20368 to 20472 (+1%)
packages/x86-64-v3-poky-linux/flex/flex-locale-pt-br: PKGV changed from 2.7.18 [default] to 2.7.24 [default]
packages/x86-64-v3-poky-linux/flex/flex-locale-pt-br: PV changed from "2.7.18" to "2.7.24"
packages/x86-64-v3-poky-linux/flex/flex-locale-pt: PKGSIZE changed from 20068 to 20174 (+1%)
packages/x86-64-v3-poky-linux/flex/flex-locale-pt: PKGV changed from 2.7.18 [default] to 2.7.24 [default]
packages/x86-64-v3-poky-linux/flex/flex-locale-pt: PV changed from "2.7.18" to "2.7.24"
packages/x86-64-v3-poky-linux/flex/flex-locale-ro: PKGSIZE changed from 21269 to 21383 (+1%)
packages/x86-64-v3-poky-linux/flex/flex-locale-ro: PKGV changed from 2.7.18 [default] to 2.7.24 [default]
packages/x86-64-v3-poky-linux/flex/flex-locale-ro: PV changed from "2.7.18" to "2.7.24"
packages/x86-64-v3-poky-linux/flex/flex-locale-ru: PKGSIZE changed from 24488 to 24624 (+1%)
packages/x86-64-v3-poky-linux/flex/flex-locale-ru: PKGV changed from 2.7.18 [default] to 2.7.24 [default]
packages/x86-64-v3-poky-linux/flex/flex-locale-ru: PV changed from "2.7.18" to "2.7.24"
packages/x86-64-v3-poky-linux/flex/flex-locale-sr: PKGSIZE changed from 22953 to 23083 (+1%)
packages/x86-64-v3-poky-linux/flex/flex-locale-sr: PKGV changed from 2.7.18 [default] to 2.7.24 [default]
packages/x86-64-v3-poky-linux/flex/flex-locale-sr: PV changed from "2.7.18" to "2.7.24"
packages/x86-64-v3-poky-linux/flex/flex-locale-sv: PKGSIZE changed from 19766 to 19872 (+1%)
packages/x86-64-v3-poky-linux/flex/flex-locale-sv: PKGV changed from 2.7.18 [default] to 2.7.24 [default]
packages/x86-64-v3-poky-linux/flex/flex-locale-sv: PV changed from "2.7.18" to "2.7.24"
packages/x86-64-v3-poky-linux/flex/flex-locale-tr: PKGSIZE changed from 18677 to 18783 (+1%)
packages/x86-64-v3-poky-linux/flex/flex-locale-tr: PKGV changed from 2.7.18 [default] to 2.7.24 [default]
packages/x86-64-v3-poky-linux/flex/flex-locale-tr: PV changed from "2.7.18" to "2.7.24"
packages/x86-64-v3-poky-linux/flex/flex-locale-uk: PKGSIZE changed from 26195 to 26325 (+0%)
packages/x86-64-v3-poky-linux/flex/flex-locale-uk: PKGV changed from 2.7.18 [default] to 2.7.24 [default]
packages/x86-64-v3-poky-linux/flex/flex-locale-uk: PV changed from "2.7.18" to "2.7.24"
packages/x86-64-v3-poky-linux/flex/flex-locale-vi: PKGSIZE changed from 19978 to 20089 (+1%)
packages/x86-64-v3-poky-linux/flex/flex-locale-vi: PKGV changed from 2.7.18 [default] to 2.7.24 [default]
packages/x86-64-v3-poky-linux/flex/flex-locale-vi: PV changed from "2.7.18" to "2.7.24"
packages/x86-64-v3-poky-linux/flex/flex-locale-zh-cn: PKGSIZE changed from 17348 to 17441 (+1%)
packages/x86-64-v3-poky-linux/flex/flex-locale-zh-cn: PKGV changed from 2.7.18 [default] to 2.7.24 [default]
packages/x86-64-v3-poky-linux/flex/flex-locale-zh-cn: PV changed from "2.7.18" to "2.7.24"
packages/x86-64-v3-poky-linux/flex/flex-locale-zh-tw: PKGSIZE changed from 17503 to 17596 (+1%)
packages/x86-64-v3-poky-linux/flex/flex-locale-zh-tw: PKGV changed from 2.7.18 [default] to 2.7.24 [default]
packages/x86-64-v3-poky-linux/flex/flex-locale-zh-tw: PV changed from "2.7.18" to "2.7.24"
packages/x86-64-v3-poky-linux/flex/flex-ptest: PKGSIZE changed from 47788806 to 50977719 (+7%)
packages/x86-64-v3-poky-linux/flex/flex-ptest: FILELIST: added "/usr/lib/flex/ptest/start_stack_top_reentrant.o /usr/lib/flex/ptest/start_stack_top_reentrant.l /usr/lib/flex/ptest/start_stack_top_reentrant.c /usr/lib/flex/ptest/start_stack_top_c99.o /usr/lib/flex/ptest/start_stack_top_c99.l /usr/lib/flex/ptest/start_stack_top_cxx.o /usr/lib/flex/ptest/bufsize_const_c99 /usr/lib/flex/ptest/outfile_delete.od /usr/lib/flex/ptest/noyypanic_cxx.ll /usr/lib/flex/ptest/start_stack_top_c99.c /usr/lib/flex/ptest/start_stack_top_cxx.cc /usr/lib/flex/ptest/cxx_yyinput_eof.cc /usr/lib/flex/ptest/yyinput_eof.c /usr/lib/flex/ptest/restart_null_r.o /usr/lib/flex/ptest/yyinput_eof /usr/lib/flex/ptest/restart_null_c99 /usr/lib/flex/ptest/restart_null_r.l /usr/lib/flex/ptest/restart_null_r.c /usr/lib/flex/ptest/restart_null_c99.o /usr/lib/flex/ptest/cxx_yyinput_eof.o /usr/lib/flex/ptest/yyinput_eof.o /usr/lib/flex/ptest/yyinput_eof.l /usr/lib/flex/ptest/restart_null_c99.l /usr/lib/flex/ptest/yyinput_e
 of_r /usr/lib/flex/ptest/start_stack_top_c99 /usr/lib/flex/ptest/start_stack_top.c /usr/lib/flex/ptest/noyypanic.c /usr/lib/flex/ptest/noyypanic.o /usr/lib/flex/ptest/start_stack_top_cxx.ll /usr/lib/flex/ptest/noyypanic_cxx /usr/lib/flex/ptest/line_filename.lf /usr/lib/flex/ptest/option_value.ov /usr/lib/flex/ptest/start_stack_top.l /usr/lib/flex/ptest/start_stack_top.o /usr/lib/flex/ptest/noyypanic_cxx.cc /usr/lib/flex/ptest/cxx_yyinput_eof.ll /usr/lib/flex/ptest/bufsize_const_c99.l /usr/lib/flex/ptest/bufsize_const_c99.o /usr/lib/flex/ptest/noyypanic.l /usr/lib/flex/ptest/noyypanic_reentrant.c /usr/lib/flex/ptest/restart_null_r /usr/lib/flex/ptest/cxx_yyinput_eof /usr/lib/flex/ptest/noyypanic_reentrant.l /usr/lib/flex/ptest/noyypanic_reentrant.o /usr/lib/flex/ptest/bufsize_const_c99.c /usr/lib/flex/ptest/noyypanic_cxx.o /usr/lib/flex/ptest/recursive_definition.rd /usr/lib/flex/ptest/yyinput_eof_c99.c /usr/lib/flex/ptest/start_stack_top /usr/lib/flex/ptest/restart_null.c /usr/lib/f
 lex/ptest/yywrap_declaration.ywd /usr/lib/flex/ptest/restart_null.o /usr/lib/flex/ptest/restart_null.l /usr/lib/flex/ptest/restart_null_c99.c /usr/lib/flex/ptest/yyinput_eof_c99.l /usr/lib/flex/ptest/noyypanic /usr/lib/flex/ptest/yyinput_eof_r.c /usr/lib/flex/ptest/yyinput_eof_c99.o /usr/lib/flex/ptest/start_stack_top_cxx /usr/lib/flex/ptest/restart_null /usr/lib/flex/ptest/start_stack_top_reentrant /usr/lib/flex/ptest/yyinput_eof_r.l /usr/lib/flex/ptest/yyinput_eof_c99 /usr/lib/flex/ptest/noyypanic_reentrant /usr/lib/flex/ptest/yyinput_eof_r.o"
packages/x86-64-v3-poky-linux/flex/flex-ptest: PKGV changed from 2.7.18 [default] to 2.7.24 [default]
packages/x86-64-v3-poky-linux/flex/flex-ptest: PV changed from "2.7.18" to "2.7.24"
packages/x86-64-v3-poky-linux/flex/flex-src: PKGSIZE changed from 20715442 to 21934131 (+6%)
packages/x86-64-v3-poky-linux/flex/flex-src: FILELIST: directory renamed /usr/src/debug/flex/2.7.18/src -> /usr/src/debug/flex/2.7.24/src, removed "/usr/src/debug/flex/2.7.18/tests/bison_nr_scanner.h /usr/src/debug/flex/2.7.18/tests/bison_nr_scanner.c /usr/src/debug/flex/2.7.18/tests/yymoreunput_c99.c /usr/src/debug/flex/2.7.18/tests/yylessbol0_r.c /usr/src/debug/flex/2.7.18/tests/flex_debug_prefix_nr_main.c /usr/src/debug/flex/2.7.18/tests/tableopts_opt_c99-Cae.opt.c /usr/src/debug/flex/2.7.18/tests/tableopts_opt_c99-Cam.opt.c /usr/src/debug/flex/2.7.18/tests/tableopts_opt_c99-Cem.opt.c /usr/src/debug/flex/2.7.18/tests/tableopts_opt_c99-CxF.opt.c /usr/src/debug/flex/2.7.18/tests/basic_c99.c /usr/src/debug/flex/2.7.18/tests/yyextra_c99.c /usr/src/debug/flex/2.7.18/tests/yytext_input.c /usr/src/debug/flex/2.7.18/tests/include_by_push.direct.c /usr/src/debug/flex/2.7.18/tests/quoteincomment_r.c /usr/src/debug/flex/2.7.18/tests/yyunput_c99.c /usr/src/debug/flex/2.7.18/tests/preposix_r.c
  /usr/src/debug/flex/2.7.18/tests/yymorearrayless_nr.c /usr/src/debug/flex/2.7.18/tests/tableopts_opt_r-Caef.opt.c /usr/src/debug/flex/2.7.18/tests/tableopts_opt_r-Caem.opt.c /usr/src/debug/flex/2.7.18/tests/tableopts_ser_r-Caef.ser.c /usr/src/debug/flex/2.7.18/tests/tableopts_opt_c99-Caef.opt.c /usr/src/debug/flex/2.7.18/tests/tableopts_opt_c99-Caem.opt.c /usr/src/debug/flex/2.7.18/tests/tableopts_ser_r-Caem.ser.c /usr/src/debug/flex/2.7.18/tests/tableopts_ver_r-Caef.ver.c /usr/src/debug/flex/2.7.18/tests/tableopts_ver_r-Caem.ver.c /usr/src/debug/flex/2.7.18/tests/reject_r.c /usr/src/debug/flex/2.7.18/tests/basic_nr.c /usr/src/debug/flex/2.7.18/tests/reject_c99.c /usr/src/debug/flex/2.7.18/tests/fast_nul_tables.c /usr/src/debug/flex/2.7.18/tests/at_bol_member.c /usr/src/debug/flex/2.7.18/tests/yylessbol_nr.c /usr/src/debug/flex/2.7.18/tests/array_r.c /usr/src/debug/flex/2.7.18/tests/tableopts_opt_c99-Ca.opt.c /usr/src/debug/flex/2.7.18/tests/tableopts_opt_c99-Ce.opt.c /usr/src/debu
 g/flex/2.7.18/tests/tableopts_opt_c99-Cf.opt.c /usr/src/debug/flex/2.7.18/tests/tableopts_opt_c99-Cm.opt.c /usr/src/debug/flex/2.7.18/tests/prefix_nr.c /usr/src/debug/flex/2.7.18/tests/mem_r.c /usr/src/debug/flex/2.7.18/tests/tableopts_opt_r-Ca.opt.c /usr/src/debug/flex/2.7.18/tests/tableopts_opt_r-Ce.opt.c /usr/src/debug/flex/2.7.18/tests/tableopts_opt_r-Cf.opt.c /usr/src/debug/flex/2.7.18/tests/tableopts_opt_r-Cm.opt.c /usr/src/debug/flex/2.7.18/tests/tableopts_ser_r-Ca.ser.c /usr/src/debug/flex/2.7.18/tests/tableopts_ser_r-Ce.ser.c /usr/src/debug/flex/2.7.18/tests/tableopts_ser_r-Cf.ser.c /usr/src/debug/flex/2.7.18/tests/tableopts_ser_r-Cm.ser.c /usr/src/debug/flex/2.7.18/tests/tableopts_ver_r-Ca.ver.c /usr/src/debug/flex/2.7.18/tests/tableopts_ver_r-Ce.ver.c /usr/src/debug/flex/2.7.18/tests/extended_r.c /usr/src/debug/flex/2.7.18/tests/yyterminate.c /usr/src/debug/flex/2.7.18/tests/alloc_extra_r.c /usr/src/debug/flex/2.7.18/tests/cxx_c_buffer_state_main.cc /usr/src/debug/flex/2.
 7.18/tests/start_stack_underflow.c /usr/src/debug/flex/2.7.18/tests/flex_debug_nr_scanner.c /usr/src/debug/flex/2.7.18/tests/scan_length_c99.c /usr/src/debug/flex/2.7.18/tests/top_main.c /usr/src/debug/flex/2.7.18/tests/yyinput_buffer.c /usr/src/debug/flex/2.7.18/tests/tableopts_ser_c99-Caef.ser.c /usr/src/debug/flex/2.7.18/tests/tableopts_ser_c99-Caem.ser.c /usr/src/debug/flex/2.7.18/tests/tableopts_opt_c99-CaexF.opt.c /usr/src/debug/flex/2.7.18/tests/cxx_nodefault.cc /usr/src/debug/flex/2.7.18/tests/tables_fload_bad.c /usr/src/debug/flex/2.7.18/tests/cxx_yy_input.cc /usr/src/debug/flex/2.7.18/tests/fatal_error_name.c /usr/src/debug/flex/2.7.18/tests/yyless_r.c /usr/src/debug/flex/2.7.18/tests/yymore_r.c /usr/src/debug/flex/2.7.18/tests/array_nr.c /usr/src/debug/flex/2.7.18/tests/legacy_hooks.c /usr/src/debug/flex/2.7.18/tests/yyless_c99.c /usr/src/debug/flex/2.7.18/tests/yymore_c99.c /usr/src/debug/flex/2.7.18/tests/tableopts_ser_nr-Ca.ser.c /usr/src/debug/flex/2.7.18/tests/tableo
 pts_ser_nr-Ce.ser.c /usr/src/debug/flex/2.7.18/tests/tableopts_ser_nr-Cf.ser.c /usr/src/debug/flex/2.7.18/tests/tableopts_ser_nr-Cm.ser.c /usr/src/debug/flex/2.7.18/tests/yyunput_nr.c /usr/src/debug/flex/2.7.18/tests/yyextra_nr.c /usr/src/debug/flex/2.7.18/tests/tableopts_ver_nr-Ca.ver.c /usr/src/debug/flex/2.7.18/tests/tableopts_ver_nr-Ce.ver.c /usr/src/debug/flex/2.7.18/tests/tableopts_ver_nr-Cf.ver.c /usr/src/debug/flex/2.7.18/tests/tableopts_ver_nr-Cm.ver.c /usr/src/debug/flex/2.7.18/tests/yyless_nr.c /usr/src/debug/flex/2.7.18/tests/yymore_nr.c /usr/src/debug/flex/2.7.18/tests/yymorearrayswitchafter_c99.c /usr/src/debug/flex/2.7.18/tests/yymoreunput_nr.c /usr/src/debug/flex/2.7.18/tests/yylessbol_r.c /usr/src/debug/flex/2.7.18/tests/yylessbol_c99.c /usr/src/debug/flex/2.7.18/tests/multiple_scanners_nr_1.c /usr/src/debug/flex/2.7.18/tests/multiple_scanners_nr_2.c /usr/src/debug/flex/2.7.18/tests/include_by_reentrant.direct.c /usr/src/debug/flex/2.7.18/tests/multiple_scanners_nr_
 2.h /usr/src/debug/flex/2.7.18/tests/bol_nr.c /usr/src/debug/flex/2.7.18/tests/multiple_scanners_nr_1.h /usr/src/debug/flex/2.7.18/tests/user_yy_functions.c /usr/src/debug/flex/2.7.18/tests/top.h /usr/src/debug/flex/2.7.18/tests/quoteincomment_nr.c /usr/src/debug/flex/2.7.18/tests/top.c /usr/src/debug/flex/2.7.18/tests/buffer_typedef_legacy.c /usr/src/debug/flex/2.7.18/tests/yyinput_buffer_c99.c /usr/src/debug/flex/2.7.18/tests/posix_c99.c /usr/src/debug/flex/2.7.18/tests/tableopts_r.c /usr/src/debug/flex/2.7.18/tests/cxx_c_buffer_state_c.cc /usr/src/debug/flex/2.7.18/tests/declared_yyinput_r.c /usr/src/debug/flex/2.7.18/tests/tableopts_opt_nr-Ca.opt.c /usr/src/debug/flex/2.7.18/tests/tableopts_opt_nr-Ce.opt.c /usr/src/debug/flex/2.7.18/tests/tableopts_opt_nr-Cf.opt.c /usr/src/debug/flex/2.7.18/tests/tableopts_opt_nr-Cm.opt.c /usr/src/debug/flex/2.7.18/tests/fixedtrailing_c99.c /usr/src/debug/flex/2.7.18/tests/multiple_scanners_nr_main.c /usr/src/debug/flex/2.7.18/tests/yytext_input
 _c99.c /usr/src/debug/flex/2.7.18/tests/bison_nr_main.c /usr/src/debug/flex/2.7.18/tests/at_bol_fast.c /usr/src/debug/flex/2.7.18/tests/debug_nr.c /usr/src/debug/flex/2.7.18/tests/lineno_r.c /usr/src/debug/flex/2.7.18/tests/yymoreunput_r.c /usr/src/debug/flex/2.7.18/tests/lineno_c99.c /usr/src/debug/flex/2.7.18/tests/vartrailing_c99.c /usr/src/debug/flex/2.7.18/tests/yymorearrayswitch_c99.c /usr/src/debug/flex/2.7.18/tests/yymorearray_nr.c /usr/src/debug/flex/2.7.18/tests/yymorearrayswitchafter_nr.c /usr/src/debug/flex/2.7.18/tests/cxx_yyunput_member.cc /usr/src/debug/flex/2.7.18/tests/yyterminate_cxx.cc /usr/src/debug/flex/2.7.18/tests/bison_yylloc_parser.c /usr/src/debug/flex/2.7.18/tests/bison_yylval_parser.c /usr/src/debug/flex/2.7.18/tests/header_nr_main.c /usr/src/debug/flex/2.7.18/tests/bison_yylloc_parser.h /usr/src/debug/flex/2.7.18/tests/bison_yylval_parser.h /usr/src/debug/flex/2.7.18/tests/bison_yylloc_parser.y /usr/src/debug/flex/2.7.18/tests/bison_yylval_parser.y /usr/
 src/debug/flex/2.7.18/tests/quoteincomment_c99.c /usr/src/debug/flex/2.7.18/tests/cxx_multiple_scanners_1.cc /usr/src/debug/flex/2.7.18/tests/cxx_multiple_scanners_2.cc /usr/src/debug/flex/2.7.18/tests/extended_c99.c /usr/src/debug/flex/2.7.18/tests/quotes.c /usr/src/debug/flex/2.7.18/tests/flex_debug_nr_main.c /usr/src/debug/flex/2.7.18/tests/no_backing_up.c /usr/src/debug/flex/2.7.18/tests/rescan_nr.direct.c /usr/src/debug/flex/2.7.18/tests/array_c99.c /usr/src/debug/flex/2.7.18/tests/cxx_yydecl_yyclass.cc /usr/src/debug/flex/2.7.18/tests/cxx_buffer_stack.cc /usr/src/debug/flex/2.7.18/tests/vartrailing_nr.c /usr/src/debug/flex/2.7.18/tests/cxx_buffer_typedef_legacy.cc /usr/src/debug/flex/2.7.18/tests/start_stack_underflow_c99.c /usr/src/debug/flex/2.7.18/tests/fast_nul.c /usr/src/debug/flex/2.7.18/tests/cxx_multiple_scanners_main.cc /usr/src/debug/flex/2.7.18/tests/cxx_legacy_members.cc /usr/src/debug/flex/2.7.18/tests/string_r.c /usr/src/debug/flex/2.7.18/tests/string_c99.c /usr/
 src/debug/flex/2.7.18/tests/cxx_basic.cc /usr/src/debug/flex/2.7.18/tests/yylessbol0_nr.c /usr/src/debug/flex/2.7.18/tests/debug_r.c /usr/src/debug/flex/2.7.18/tests/scan_length.direct.c /usr/src/debug/flex/2.7.18/tests/noyyread.c /usr/src/debug/flex/2.7.18/tests/lineno_generated.c /usr/src/debug/flex/2.7.18/tests/yymorearrayswitchafter_r.c /usr/src/debug/flex/2.7.18/tests/user_input_r.c /usr/src/debug/flex/2.7.18/tests/lineno_generated.l /usr/src/debug/flex/2.7.18/tests/noyyread_cxx.cc /usr/src/debug/flex/2.7.18/tests/cxx_restart.cc /usr/src/debug/flex/2.7.18/tests/multiple_scanners_r_1.c /usr/src/debug/flex/2.7.18/tests/multiple_scanners_r_1.h /usr/src/debug/flex/2.7.18/tests/yymorearrayrefill_r.c /usr/src/debug/flex/2.7.18/tests/tableopts_ser_r-CaexF.ser.c /usr/src/debug/flex/2.7.18/tests/tableopts_ver_r-CaexF.ver.c /usr/src/debug/flex/2.7.18/tests/tableopts_ser_c99-CaexF.ser.c /usr/src/debug/flex/2.7.18/tests/legacy_defines_nr.c /usr/src/debug/flex/2.7.18/tests/header_r_main.c /
 usr/src/debug/flex/2.7.18/tests/state_buf_push.direct.c /usr/src/debug/flex/2.7.18/tests/yymorearrayrefill_nr.c /usr/src/debug/flex/2.7.18/tests/tables_verify_bad.c /usr/src/debug/flex/2.7.18/tests/mem_c99.c /usr/src/debug/flex/2.7.18/tests/tableopts_opt_r-CxF.opt.c /usr/src/debug/flex/2.7.18/tests/tableopts_ser_r-Cae.ser.c /usr/src/debug/flex/2.7.18/tests/defaultrule_nr.c /usr/src/debug/flex/2.7.18/tests/no_input_unput_r.c /usr/src/debug/flex/2.7.18/tests/lineno_nr.c /usr/src/debug/flex/2.7.18/tests/header_nr_scanner.c /usr/src/debug/flex/2.7.18/tests/header_nr_scanner.h /usr/src/debug/flex/2.7.18/tests/tableopts_ver_c99-Caef.ver.c /usr/src/debug/flex/2.7.18/tests/tableopts_ver_c99-Caem.ver.c /usr/src/debug/flex/2.7.18/tests/defaultrule_r.c /usr/src/debug/flex/2.7.18/tests/bison_yylloc_main.c /usr/src/debug/flex/2.7.18/tests/bison_yylval_main.c /usr/src/debug/flex/2.7.18/tests/tableopts_opt_nr-Cae.opt.c /usr/src/debug/flex/2.7.18/tests/tableopts_opt_nr-Cam.opt.c /usr/src/debug/flex
 /2.7.18/tests/tableopts_opt_nr-Cem.opt.c /usr/src/debug/flex/2.7.18/tests/tableopts_opt_nr-CxF.opt.c /usr/src/debug/flex/2.7.18/tests/tableopts_opt_nr-Caef.opt.c /usr/src/debug/flex/2.7.18/tests/tableopts_ser_nr-Cam.ser.c /usr/src/debug/flex/2.7.18/tests/tableopts_ser_nr-Cem.ser.c /usr/src/debug/flex/2.7.18/tests/tableopts_ver_nr-CxF.ver.c /usr/src/debug/flex/2.7.18/tests/tableopts_ser_nr-CxF.ser.c /usr/src/debug/flex/2.7.18/tests/tableopts_ver_nr-Cae.ver.c /usr/src/debug/flex/2.7.18/tests/tableopts_ver_nr-Cam.ver.c /usr/src/debug/flex/2.7.18/tests/tableopts_ver_nr-Cem.ver.c /usr/src/debug/flex/2.7.18/tests/ccl_nr.c /usr/src/debug/flex/2.7.18/tests/tableopts_opt_nr-Caem.opt.c /usr/src/debug/flex/2.7.18/tests/tableopts_ser_nr-Cae.ser.c /usr/src/debug/flex/2.7.18/tests/posixlycorrect_nr.c /usr/src/debug/flex/2.7.18/tests/yywrap_r.i3.c /usr/src/debug/flex/2.7.18/tests/tableopts_ver_r-Cf.ver.c /usr/src/debug/flex/2.7.18/tests/tableopts_ver_r-Cm.ver.c /usr/src/debug/flex/2.7.18/tests/ccl
 _r.c /usr/src/debug/flex/2.7.18/tests/alloc_extra_c99.c /usr/src/debug/flex/2.7.18/tests/tableopts_ser_c99-Cae.ser.c /usr/src/debug/flex/2.7.18/tests/tableopts_ser_c99-Cam.ser.c /usr/src/debug/flex/2.7.18/tests/tableopts_ser_c99-Cem.ser.c /usr/src/debug/flex/2.7.18/tests/tableopts_ser_c99-CxF.ser.c /usr/src/debug/flex/2.7.18/tests/tableopts_ver_c99-Cae.ver.c /usr/src/debug/flex/2.7.18/tests/tableopts_ver_c99-Cam.ver.c /usr/src/debug/flex/2.7.18/tests/tableopts_ver_c99-Cem.ver.c /usr/src/debug/flex/2.7.18/tests/tableopts_ver_c99-CxF.ver.c /usr/src/debug/flex/2.7.18/tests/bison_nr_parser.c /usr/src/debug/flex/2.7.18/tests/defaultrule_c99.c /usr/src/debug/flex/2.7.18/tests/line_directives.c /usr/src/debug/flex/2.7.18/tests/bison_nr_parser.h /usr/src/debug/flex/2.7.18/tests/bison_nr_parser.y /usr/src/debug/flex/2.7.18/tests/yymorearrayrefill_c99.c /usr/src/debug/flex/2.7.18/tests/basic_r.c /usr/src/debug/flex/2.7.18/tests/bol_c99.c /usr/src/debug/flex/2.7.18/tests/yymorearrayswitch_r.c 
 /usr/src/debug/flex/2.7.18/tests/yy_break.c /usr/src/debug/flex/2.7.18/tests/bison_yylloc_scanner.h /usr/src/debug/flex/2.7.18/tests/bison_yylval_scanner.h /usr/src/debug/flex/2.7.18/tests/flexname_r.c /usr/src/debug/flex/2.7.18/tests/bison_yylloc_scanner.c /usr/src/debug/flex/2.7.18/tests/bison_yylval_scanner.c /usr/src/debug/flex/2.7.18/tests/yymorearrayswitch_nr.c /usr/src/debug/flex/2.7.18/tests/preposix_nr.c /usr/src/debug/flex/2.7.18/tests/tableopts_ser_nr-CaexF.ser.c /usr/src/debug/flex/2.7.18/tests/yyunput_r.c /usr/src/debug/flex/2.7.18/tests/buf_size_section1.c /usr/src/debug/flex/2.7.18/tests/yymorearrayless_r.c /usr/src/debug/flex/2.7.18/tests/tableopts_ver_c99-CaexF.ver.c /usr/src/debug/flex/2.7.18/tests/multiple_scanners_r_main.c /usr/src/debug/flex/2.7.18/tests/header_r_scanner.h /usr/src/debug/flex/2.7.18/tests/full_8bit.c /usr/src/debug/flex/2.7.18/tests/header_r_scanner.c /usr/src/debug/flex/2.7.18/tests/yymorearraybol_r.c /usr/src/debug/flex/2.7.18/tests/fixedtrail
 ing_r.c /usr/src/debug/flex/2.7.18/tests/echo_override_r.c /usr/src/debug/flex/2.7.18/tests/debug_c99.c /usr/src/debug/flex/2.7.18/tests/tableopts_opt_nr-CaexF.opt.c /usr/src/debug/flex/2.7.18/tests/batch_nul_c99.c /usr/src/debug/flex/2.7.18/tests/scan_length.h /usr/src/debug/flex/2.7.18/tests/rescan_r.direct.c /usr/src/debug/flex/2.7.18/tests/multiple_scanners_r_2.c /usr/src/debug/flex/2.7.18/tests/yymorearray_r.c /usr/src/debug/flex/2.7.18/tests/multiple_scanners_r_2.h /usr/src/debug/flex/2.7.18/tests/cxx_c_buffer_state_flex_first.cc /usr/src/debug/flex/2.7.18/tests/input_yyless_c99.c /usr/src/debug/flex/2.7.18/tests/posix_nr.c /usr/src/debug/flex/2.7.18/tests/prefix_r.c /usr/src/debug/flex/2.7.18/tests/prefix_c99.c /usr/src/debug/flex/2.7.18/tests/ccl_c99.c /usr/src/debug/flex/2.7.18/tests/input_yyless.c /usr/src/debug/flex/2.7.18/tests/reject_nr.c /usr/src/debug/flex/2.7.18/tests/fixedtrailing_nr.c /usr/src/debug/flex/2.7.18/tests/cxx_c_buffer_state_cpp.cc /usr/src/debug/flex/2.
 7.18/tests/tableopts_nr.c /usr/src/debug/flex/2.7.18/tests/extended_nr.c /usr/src/debug/flex/2.7.18/tests/cxx_yywrap.cc /usr/src/debug/flex/2.7.18/tests/include_by_buffer.direct.c /usr/src/debug/flex/2.7.18/tests/mem_nr.c /usr/src/debug/flex/2.7.18/tests/tableopts_opt_r-CaexF.opt.c /usr/src/debug/flex/2.7.18/tests/tables_bad.h /usr/src/debug/flex/2.7.18/tests/tableopts_ser_c99-Ca.ser.c /usr/src/debug/flex/2.7.18/tests/tableopts_ser_c99-Ce.ser.c /usr/src/debug/flex/2.7.18/tests/tableopts_ser_c99-Cf.ser.c /usr/src/debug/flex/2.7.18/tests/tableopts_ser_c99-Cm.ser.c /usr/src/debug/flex/2.7.18/tests/tableopts_ver_c99-Ca.ver.c /usr/src/debug/flex/2.7.18/tests/tableopts_ver_c99-Ce.ver.c /usr/src/debug/flex/2.7.18/tests/tableopts_ver_c99-Cf.ver.c /usr/src/debug/flex/2.7.18/tests/tableopts_ver_c99-Cm.ver.c /usr/src/debug/flex/2.7.18/tests/unput_input.c /usr/src/debug/flex/2.7.18/tests/flexname_c99.c /usr/src/debug/flex/2.7.18/tests/cxx_reject.cc /usr/src/debug/flex/2.7.18/tests/large_tables.
 c /usr/src/debug/flex/2.7.18/tests/yymorearrayless_c99.c /usr/src/debug/flex/2.7.18/tests/eof_continued.c /usr/src/debug/flex/2.7.18/tests/declared_yyinput.c /usr/src/debug/flex/2.7.18/tests/declared_yyunput.c /usr/src/debug/flex/2.7.18/tests/cxx_c_buffer_state_c.h /usr/src/debug/flex/2.7.18/tests/tableopts_c99.c /usr/src/debug/flex/2.7.18/tests/yymorearray_c99.c /usr/src/debug/flex/2.7.18/tests/yymorearraybol_nr.c /usr/src/debug/flex/2.7.18/tests/flex_debug_prefix_nr_scanner.c /usr/src/debug/flex/2.7.18/tests/yylessbol0_c99.c /usr/src/debug/flex/2.7.18/tests/pthread.c /usr/src/debug/flex/2.7.18/tests/posix_r.c /usr/src/debug/flex/2.7.18/tests/flexname_nr.c /usr/src/debug/flex/2.7.18/tests/batch_nul.c /usr/src/debug/flex/2.7.18/tests/string_nr.c /usr/src/debug/flex/2.7.18/tests/vartrailing_r.c /usr/src/debug/flex/2.7.18/tests/lexcompat_nr.c /usr/src/debug/flex/2.7.18/tests/tableopts_ser_nr-Caef.ser.c /usr/src/debug/flex/2.7.18/tests/tableopts_ser_nr-Caem.ser.c /usr/src/debug/flex/2.
 7.18/tests/tableopts_ver_nr-Caef.ver.c /usr/src/debug/flex/2.7.18/tests/tableopts_ver_nr-Caem.ver.c /usr/src/debug/flex/2.7.18/tests/noyyread_r.c /usr/src/debug/flex/2.7.18/tests/tableopts_ver_r-CxF.ver.c /usr/src/debug/flex/2.7.18/tests/tableopts_opt_r-Cae.opt.c /usr/src/debug/flex/2.7.18/tests/tableopts_opt_r-Cam.opt.c /usr/src/debug/flex/2.7.18/tests/tableopts_opt_r-Cem.opt.c /usr/src/debug/flex/2.7.18/tests/tableopts_ser_r-Cam.ser.c /usr/src/debug/flex/2.7.18/tests/tableopts_ser_r-Cem.ser.c /usr/src/debug/flex/2.7.18/tests/tableopts_ser_r-CxF.ser.c /usr/src/debug/flex/2.7.18/tests/tableopts_ver_r-Cae.ver.c /usr/src/debug/flex/2.7.18/tests/tableopts_ver_r-Cam.ver.c /usr/src/debug/flex/2.7.18/tests/tableopts_ver_r-Cem.ver.c /usr/src/debug/flex/2.7.18/tests/preposix_c99.c /usr/src/debug/flex/2.7.18/tests/tableopts_ver_nr-CaexF.ver.c /usr/src/debug/flex/2.7.18/tests/bol_r.c /usr/src/debug/flex/2.7.18/tests/yymorearraybol_c99.c /usr/src/debug/flex/2.7.18/tests/long_call_c99.c", added
  "/usr/src/debug/flex/2.7.24/tests/tableopts_ver_c99-CaexF.ver.c /usr/src/debug/flex/2.7.24/tests/no_input_unput_r.c /usr/src/debug/flex/2.7.24/tests/yymore_c99.c /usr/src/debug/flex/2.7.24/tests/yyless_c99.c /usr/src/debug/flex/2.7.24/tests/header_r_main.c /usr/src/debug/flex/2.7.24/tests/bison_yylloc_scanner.h /usr/src/debug/flex/2.7.24/tests/bison_yylval_scanner.h /usr/src/debug/flex/2.7.24/tests/start_stack_top_reentrant.c /usr/src/debug/flex/2.7.24/tests/bison_yylloc_scanner.c /usr/src/debug/flex/2.7.24/tests/bison_yylval_scanner.c /usr/src/debug/flex/2.7.24/tests/preposix_nr.c /usr/src/debug/flex/2.7.24/tests/yymorearrayrefill_nr.c /usr/src/debug/flex/2.7.24/tests/top_main.c /usr/src/debug/flex/2.7.24/tests/fixedtrailing_c99.c /usr/src/debug/flex/2.7.24/tests/noyypanic_cxx.cc /usr/src/debug/flex/2.7.24/tests/multiple_scanners_nr_1.h /usr/src/debug/flex/2.7.24/tests/multiple_scanners_nr_2.h /usr/src/debug/flex/2.7.24/tests/quotes.c /usr/src/debug/flex/2.7.24/tests/multiple_scan
 ners_nr_1.c /usr/src/debug/flex/2.7.24/tests/multiple_scanners_nr_2.c /usr/src/debug/flex/2.7.24/tests/tableopts_ser_r-CaexF.ser.c /usr/src/debug/flex/2.7.24/tests/tableopts_ver_r-CaexF.ver.c /usr/src/debug/flex/2.7.24/tests/legacy_defines_nr.c /usr/src/debug/flex/2.7.24/tests/declared_yyinput_r.c /usr/src/debug/flex/2.7.24/tests/tableopts_ser_r-Cm.ser.c /usr/src/debug/flex/2.7.24/tests/tableopts_ver_r-Ca.ver.c /usr/src/debug/flex/2.7.24/tests/tableopts_ser_r-Ce.ser.c /usr/src/debug/flex/2.7.24/tests/tableopts_opt_r-Ca.opt.c /usr/src/debug/flex/2.7.24/tests/tableopts_opt_r-Ce.opt.c /usr/src/debug/flex/2.7.24/tests/tableopts_opt_r-Cf.opt.c /usr/src/debug/flex/2.7.24/tests/tableopts_opt_r-Cm.opt.c /usr/src/debug/flex/2.7.24/tests/multiple_scanners_r_2.c /usr/src/debug/flex/2.7.24/tests/tableopts_ser_r-Ca.ser.c /usr/src/debug/flex/2.7.24/tests/tableopts_ser_r-Cf.ser.c /usr/src/debug/flex/2.7.24/tests/multiple_scanners_r_2.h /usr/src/debug/flex/2.7.24/tests/tableopts_opt_nr-Ca.opt.c /us
 r/src/debug/flex/2.7.24/tests/tableopts_opt_nr-Ce.opt.c /usr/src/debug/flex/2.7.24/tests/debug_r.c /usr/src/debug/flex/2.7.24/tests/bison_yylloc_main.c /usr/src/debug/flex/2.7.24/tests/bison_yylval_main.c /usr/src/debug/flex/2.7.24/tests/lineno_nr.c /usr/src/debug/flex/2.7.24/tests/tableopts_opt_nr-Cam.opt.c /usr/src/debug/flex/2.7.24/tests/tableopts_opt_nr-Cem.opt.c /usr/src/debug/flex/2.7.24/tests/tableopts_opt_nr-CxF.opt.c /usr/src/debug/flex/2.7.24/tests/tableopts_opt_nr-Cae.opt.c /usr/src/debug/flex/2.7.24/tests/yymorearraybol_nr.c /usr/src/debug/flex/2.7.24/tests/yymorearrayrefill_c99.c /usr/src/debug/flex/2.7.24/tests/tableopts_ser_c99-CaexF.ser.c /usr/src/debug/flex/2.7.24/tests/cxx_nodefault.cc /usr/src/debug/flex/2.7.24/tests/tableopts_opt_c99-CaexF.opt.c /usr/src/debug/flex/2.7.24/tests/start_stack_underflow_c99.c /usr/src/debug/flex/2.7.24/tests/batch_nul.c /usr/src/debug/flex/2.7.24/tests/yymoreunput_c99.c /usr/src/debug/flex/2.7.24/tests/yymorearray_r.c /usr/src/debug/
 flex/2.7.24/tests/quoteincomment_c99.c /usr/src/debug/flex/2.7.24/tests/legacy_hooks.c /usr/src/debug/flex/2.7.24/tests/vartrailing_c99.c /usr/src/debug/flex/2.7.24/tests/header_nr_scanner.c /usr/src/debug/flex/2.7.24/tests/header_nr_scanner.h /usr/src/debug/flex/2.7.24/tests/start_stack_top_c99.c /usr/src/debug/flex/2.7.24/tests/quoteincomment_nr.c /usr/src/debug/flex/2.7.24/tests/yymorearrayswitchafter_nr.c /usr/src/debug/flex/2.7.24/tests/debug_nr.c /usr/src/debug/flex/2.7.24/tests/lineno_r.c /usr/src/debug/flex/2.7.24/tests/yymorearrayswitch_c99.c /usr/src/debug/flex/2.7.24/tests/yymoreunput_r.c /usr/src/debug/flex/2.7.24/tests/full_8bit.c /usr/src/debug/flex/2.7.24/tests/ccl_c99.c /usr/src/debug/flex/2.7.24/tests/string_nr.c /usr/src/debug/flex/2.7.24/tests/ccl_r.c /usr/src/debug/flex/2.7.24/tests/cxx_basic.cc /usr/src/debug/flex/2.7.24/tests/header_r_scanner.h /usr/src/debug/flex/2.7.24/tests/header_r_scanner.c /usr/src/debug/flex/2.7.24/tests/buffer_typedef_legacy.c /usr/src/
 debug/flex/2.7.24/tests/string_c99.c /usr/src/debug/flex/2.7.24/tests/yymorearraybol_c99.c /usr/src/debug/flex/2.7.24/tests/yyterminate_cxx.cc /usr/src/debug/flex/2.7.24/tests/bufsize_const_c99.c /usr/src/debug/flex/2.7.24/tests/fast_nul.c /usr/src/debug/flex/2.7.24/tests/tableopts_opt_c99-Ca.opt.c /usr/src/debug/flex/2.7.24/tests/tableopts_opt_c99-Ce.opt.c /usr/src/debug/flex/2.7.24/tests/tableopts_opt_c99-Cf.opt.c /usr/src/debug/flex/2.7.24/tests/tableopts_opt_c99-Cm.opt.c /usr/src/debug/flex/2.7.24/tests/tableopts_ser_c99-Caef.ser.c /usr/src/debug/flex/2.7.24/tests/tableopts_ser_c99-Caem.ser.c /usr/src/debug/flex/2.7.24/tests/tableopts_opt_r-CaexF.opt.c /usr/src/debug/flex/2.7.24/tests/user_input_r.c /usr/src/debug/flex/2.7.24/tests/yymorearrayswitchafter_r.c /usr/src/debug/flex/2.7.24/tests/array_nr.c /usr/src/debug/flex/2.7.24/tests/yyinput_eof_c99.c /usr/src/debug/flex/2.7.24/tests/yyless_r.c /usr/src/debug/flex/2.7.24/tests/yymore_r.c /usr/src/debug/flex/2.7.24/tests/yylessbo
 l0_r.c /usr/src/debug/flex/2.7.24/tests/yymorearrayswitchafter_c99.c /usr/src/debug/flex/2.7.24/tests/ccl_nr.c /usr/src/debug/flex/2.7.24/tests/yytext_input_c99.c /usr/src/debug/flex/2.7.24/tests/alloc_extra_r.c /usr/src/debug/flex/2.7.24/tests/yymoreunput_nr.c /usr/src/debug/flex/2.7.24/tests/yyinput_buffer.c /usr/src/debug/flex/2.7.24/tests/preposix_r.c /usr/src/debug/flex/2.7.24/tests/yylessbol_c99.c /usr/src/debug/flex/2.7.24/tests/basic_r.c /usr/src/debug/flex/2.7.24/tests/bol_c99.c /usr/src/debug/flex/2.7.24/tests/reject_nr.c /usr/src/debug/flex/2.7.24/tests/tableopts_ver_nr-CaexF.ver.c /usr/src/debug/flex/2.7.24/tests/extended_r.c /usr/src/debug/flex/2.7.24/tests/yylessbol0_nr.c /usr/src/debug/flex/2.7.24/tests/tableopts_ser_c99-Cae.ser.c /usr/src/debug/flex/2.7.24/tests/tableopts_ser_c99-Cam.ser.c /usr/src/debug/flex/2.7.24/tests/tableopts_ser_c99-Cem.ser.c /usr/src/debug/flex/2.7.24/tests/tableopts_ser_c99-CxF.ser.c /usr/src/debug/flex/2.7.24/tests/tableopts_ver_c99-Cae.ver
 .c /usr/src/debug/flex/2.7.24/tests/tableopts_ver_c99-Cam.ver.c /usr/src/debug/flex/2.7.24/tests/tableopts_ver_c99-Cem.ver.c /usr/src/debug/flex/2.7.24/tests/tableopts_ver_c99-CxF.ver.c /usr/src/debug/flex/2.7.24/tests/yyinput_eof_r.c /usr/src/debug/flex/2.7.24/tests/cxx_c_buffer_state_main.cc /usr/src/debug/flex/2.7.24/tests/prefix_c99.c /usr/src/debug/flex/2.7.24/tests/echo_override_r.c /usr/src/debug/flex/2.7.24/tests/yyunput_r.c /usr/src/debug/flex/2.7.24/tests/cxx_yy_input.cc /usr/src/debug/flex/2.7.24/tests/input_yyless.c /usr/src/debug/flex/2.7.24/tests/cxx_yywrap.cc /usr/src/debug/flex/2.7.24/tests/yytext_input.c /usr/src/debug/flex/2.7.24/tests/include_by_push.direct.c /usr/src/debug/flex/2.7.24/tests/tableopts_opt_nr-Caef.opt.c /usr/src/debug/flex/2.7.24/tests/tableopts_opt_nr-Caem.opt.c /usr/src/debug/flex/2.7.24/tests/input_yyless_c99.c /usr/src/debug/flex/2.7.24/tests/scan_length.h /usr/src/debug/flex/2.7.24/tests/cxx_multiple_scanners_main.cc /usr/src/debug/flex/2.7.24
 /tests/noyyread.c /usr/src/debug/flex/2.7.24/tests/multiple_scanners_r_1.c /usr/src/debug/flex/2.7.24/tests/multiple_scanners_r_1.h /usr/src/debug/flex/2.7.24/tests/tableopts_r.c /usr/src/debug/flex/2.7.24/tests/debug_c99.c /usr/src/debug/flex/2.7.24/tests/array_r.c /usr/src/debug/flex/2.7.24/tests/cxx_restart.cc /usr/src/debug/flex/2.7.24/tests/large_tables.c /usr/src/debug/flex/2.7.24/tests/cxx_buffer_stack.cc /usr/src/debug/flex/2.7.24/tests/yyless_nr.c /usr/src/debug/flex/2.7.24/tests/yymore_nr.c /usr/src/debug/flex/2.7.24/tests/at_bol_member.c /usr/src/debug/flex/2.7.24/tests/cxx_c_buffer_state_cpp.cc /usr/src/debug/flex/2.7.24/tests/start_stack_underflow.c /usr/src/debug/flex/2.7.24/tests/tableopts_ver_c99-Ca.ver.c /usr/src/debug/flex/2.7.24/tests/tableopts_ver_c99-Ce.ver.c /usr/src/debug/flex/2.7.24/tests/tableopts_ver_c99-Cf.ver.c /usr/src/debug/flex/2.7.24/tests/tableopts_ver_c99-Cm.ver.c /usr/src/debug/flex/2.7.24/tests/tableopts_ser_c99-Ca.ser.c /usr/src/debug/flex/2.7.24
 /tests/tableopts_ser_c99-Ce.ser.c /usr/src/debug/flex/2.7.24/tests/tableopts_ser_c99-Cf.ser.c /usr/src/debug/flex/2.7.24/tests/tableopts_ser_c99-Cm.ser.c /usr/src/debug/flex/2.7.24/tests/yylessbol_r.c /usr/src/debug/flex/2.7.24/tests/bison_nr_scanner.h /usr/src/debug/flex/2.7.24/tests/yy_break.c /usr/src/debug/flex/2.7.24/tests/bison_nr_scanner.c /usr/src/debug/flex/2.7.24/tests/yymorearraybol_r.c /usr/src/debug/flex/2.7.24/tests/noyypanic.c /usr/src/debug/flex/2.7.24/tests/start_stack_top_cxx.cc /usr/src/debug/flex/2.7.24/tests/yyinput_eof.c /usr/src/debug/flex/2.7.24/tests/user_yy_functions.c /usr/src/debug/flex/2.7.24/tests/lineno_generated.c /usr/src/debug/flex/2.7.24/tests/fixedtrailing_r.c /usr/src/debug/flex/2.7.24/tests/lineno_generated.l /usr/src/debug/flex/2.7.24/tests/unput_input.c /usr/src/debug/flex/2.7.24/tests/bison_yylloc_parser.h /usr/src/debug/flex/2.7.24/tests/bison_yylval_parser.h /usr/src/debug/flex/2.7.24/tests/yyinput_buffer_c99.c /usr/src/debug/flex/2.7.24/te
 sts/bison_yylloc_parser.c /usr/src/debug/flex/2.7.24/tests/bison_yylval_parser.c /usr/src/debug/flex/2.7.24/tests/declared_yyinput.c /usr/src/debug/flex/2.7.24/tests/declared_yyunput.c /usr/src/debug/flex/2.7.24/tests/include_by_buffer.direct.c /usr/src/debug/flex/2.7.24/tests/bison_yylloc_parser.y /usr/src/debug/flex/2.7.24/tests/bison_yylval_parser.y /usr/src/debug/flex/2.7.24/tests/noyypanic_reentrant.c /usr/src/debug/flex/2.7.24/tests/tableopts_ser_nr-CaexF.ser.c /usr/src/debug/flex/2.7.24/tests/extended_nr.c /usr/src/debug/flex/2.7.24/tests/yymorearrayrefill_r.c /usr/src/debug/flex/2.7.24/tests/bison_nr_parser.y /usr/src/debug/flex/2.7.24/tests/include_by_reentrant.direct.c /usr/src/debug/flex/2.7.24/tests/string_r.c /usr/src/debug/flex/2.7.24/tests/bison_nr_parser.c /usr/src/debug/flex/2.7.24/tests/defaultrule_c99.c /usr/src/debug/flex/2.7.24/tests/line_directives.c /usr/src/debug/flex/2.7.24/tests/yymorearray_c99.c /usr/src/debug/flex/2.7.24/tests/bison_nr_parser.h /usr/src/d
 ebug/flex/2.7.24/tests/mem_nr.c /usr/src/debug/flex/2.7.24/tests/defaultrule_r.c /usr/src/debug/flex/2.7.24/tests/flex_debug_prefix_nr_main.c /usr/src/debug/flex/2.7.24/tests/fatal_error_name.c /usr/src/debug/flex/2.7.24/tests/tableopts_ser_nr-Caef.ser.c /usr/src/debug/flex/2.7.24/tests/tableopts_ser_nr-Caem.ser.c /usr/src/debug/flex/2.7.24/tests/eof_continued.c /usr/src/debug/flex/2.7.24/tests/tableopts_ser_r-Caef.ser.c /usr/src/debug/flex/2.7.24/tests/tableopts_ser_r-Caem.ser.c /usr/src/debug/flex/2.7.24/tests/tableopts_ver_nr-Caef.ver.c /usr/src/debug/flex/2.7.24/tests/tableopts_ver_nr-Caem.ver.c /usr/src/debug/flex/2.7.24/tests/tableopts_ver_r-Caef.ver.c /usr/src/debug/flex/2.7.24/tests/tableopts_ver_r-Caem.ver.c /usr/src/debug/flex/2.7.24/tests/posix_r.c /usr/src/debug/flex/2.7.24/tests/pthread.c /usr/src/debug/flex/2.7.24/tests/yymorearrayswitch_r.c /usr/src/debug/flex/2.7.24/tests/prefix_nr.c /usr/src/debug/flex/2.7.24/tests/quoteincomment_r.c /usr/src/debug/flex/2.7.24/tests
 /tableopts_opt_r-Caef.opt.c /usr/src/debug/flex/2.7.24/tests/tableopts_opt_r-Caem.opt.c /usr/src/debug/flex/2.7.24/tests/yywrap_r.i3.c /usr/src/debug/flex/2.7.24/tests/yylessbol0_c99.c /usr/src/debug/flex/2.7.24/tests/yyterminate.c /usr/src/debug/flex/2.7.24/tests/cxx_yyunput_member.cc /usr/src/debug/flex/2.7.24/tests/multiple_scanners_nr_main.c /usr/src/debug/flex/2.7.24/tests/reject_c99.c /usr/src/debug/flex/2.7.24/tests/tableopts_opt_nr-CaexF.opt.c /usr/src/debug/flex/2.7.24/tests/vartrailing_nr.c /usr/src/debug/flex/2.7.24/tests/cxx_yyinput_eof.cc /usr/src/debug/flex/2.7.24/tests/top.h /usr/src/debug/flex/2.7.24/tests/top.c /usr/src/debug/flex/2.7.24/tests/cxx_multiple_scanners_1.cc /usr/src/debug/flex/2.7.24/tests/cxx_multiple_scanners_2.cc /usr/src/debug/flex/2.7.24/tests/defaultrule_nr.c /usr/src/debug/flex/2.7.24/tests/yymorearray_nr.c /usr/src/debug/flex/2.7.24/tests/cxx_reject.cc /usr/src/debug/flex/2.7.24/tests/no_backing_up.c /usr/src/debug/flex/2.7.24/tests/posix_nr.c /
 usr/src/debug/flex/2.7.24/tests/prefix_r.c /usr/src/debug/flex/2.7.24/tests/start_stack_top.c /usr/src/debug/flex/2.7.24/tests/rescan_r.direct.c /usr/src/debug/flex/2.7.24/tests/bol_nr.c /usr/src/debug/flex/2.7.24/tests/restart_null.c /usr/src/debug/flex/2.7.24/tests/preposix_c99.c /usr/src/debug/flex/2.7.24/tests/header_nr_main.c /usr/src/debug/flex/2.7.24/tests/scan_length.direct.c /usr/src/debug/flex/2.7.24/tests/tables_bad.h /usr/src/debug/flex/2.7.24/tests/restart_null_r.c /usr/src/debug/flex/2.7.24/tests/vartrailing_r.c /usr/src/debug/flex/2.7.24/tests/batch_nul_c99.c /usr/src/debug/flex/2.7.24/tests/basic_c99.c /usr/src/debug/flex/2.7.24/tests/tableopts_c99.c /usr/src/debug/flex/2.7.24/tests/cxx_buffer_typedef_legacy.cc /usr/src/debug/flex/2.7.24/tests/extended_c99.c /usr/src/debug/flex/2.7.24/tests/cxx_c_buffer_state_c.h /usr/src/debug/flex/2.7.24/tests/state_buf_push.direct.c /usr/src/debug/flex/2.7.24/tests/bison_nr_main.c /usr/src/debug/flex/2.7.24/tests/scan_length_c99.c
  /usr/src/debug/flex/2.7.24/tests/yylessbol_nr.c /usr/src/debug/flex/2.7.24/tests/yymorearrayless_nr.c /usr/src/debug/flex/2.7.24/tests/yyextra_c99.c /usr/src/debug/flex/2.7.24/tests/yyunput_c99.c /usr/src/debug/flex/2.7.24/tests/mem_r.c /usr/src/debug/flex/2.7.24/tests/flex_debug_nr_scanner.c /usr/src/debug/flex/2.7.24/tests/posixlycorrect_nr.c /usr/src/debug/flex/2.7.24/tests/alloc_extra_c99.c /usr/src/debug/flex/2.7.24/tests/flexname_nr.c /usr/src/debug/flex/2.7.24/tests/tables_fload_bad.c /usr/src/debug/flex/2.7.24/tests/tableopts_ver_c99-Caef.ver.c /usr/src/debug/flex/2.7.24/tests/tableopts_ver_c99-Caem.ver.c /usr/src/debug/flex/2.7.24/tests/yyextra_nr.c /usr/src/debug/flex/2.7.24/tests/yyunput_nr.c /usr/src/debug/flex/2.7.24/tests/cxx_c_buffer_state_flex_first.cc /usr/src/debug/flex/2.7.24/tests/lexcompat_nr.c /usr/src/debug/flex/2.7.24/tests/array_c99.c /usr/src/debug/flex/2.7.24/tests/yymorearrayless_c99.c /usr/src/debug/flex/2.7.24/tests/cxx_yydecl_yyclass.cc /usr/src/debug
 /flex/2.7.24/tests/flexname_r.c /usr/src/debug/flex/2.7.24/tests/tableopts_opt_c99-Caef.opt.c /usr/src/debug/flex/2.7.24/tests/cxx_legacy_members.cc /usr/src/debug/flex/2.7.24/tests/tableopts_opt_c99-Caem.opt.c /usr/src/debug/flex/2.7.24/tests/multiple_scanners_r_main.c /usr/src/debug/flex/2.7.24/tests/lineno_c99.c /usr/src/debug/flex/2.7.24/tests/tableopts_opt_nr-Cf.opt.c /usr/src/debug/flex/2.7.24/tests/tableopts_opt_nr-Cm.opt.c /usr/src/debug/flex/2.7.24/tests/tableopts_ser_nr-Ca.ser.c /usr/src/debug/flex/2.7.24/tests/tableopts_ser_nr-Ce.ser.c /usr/src/debug/flex/2.7.24/tests/tableopts_ser_nr-Cf.ser.c /usr/src/debug/flex/2.7.24/tests/tableopts_ser_nr-Cm.ser.c /usr/src/debug/flex/2.7.24/tests/tableopts_ver_nr-Ca.ver.c /usr/src/debug/flex/2.7.24/tests/tableopts_ver_nr-Ce.ver.c /usr/src/debug/flex/2.7.24/tests/tableopts_ver_nr-Cf.ver.c /usr/src/debug/flex/2.7.24/tests/tableopts_ver_nr-Cm.ver.c /usr/src/debug/flex/2.7.24/tests/flexname_c99.c /usr/src/debug/flex/2.7.24/tests/rescan_nr
 .direct.c /usr/src/debug/flex/2.7.24/tests/tableopts_ver_r-Ce.ver.c /usr/src/debug/flex/2.7.24/tests/tableopts_ver_r-Cf.ver.c /usr/src/debug/flex/2.7.24/tests/tableopts_ver_r-Cm.ver.c /usr/src/debug/flex/2.7.24/tests/tableopts_opt_c99-Cae.opt.c /usr/src/debug/flex/2.7.24/tests/tableopts_opt_c99-Cam.opt.c /usr/src/debug/flex/2.7.24/tests/tableopts_opt_c99-Cem.opt.c /usr/src/debug/flex/2.7.24/tests/tableopts_opt_c99-CxF.opt.c /usr/src/debug/flex/2.7.24/tests/tables_verify_bad.c /usr/src/debug/flex/2.7.24/tests/fast_nul_tables.c /usr/src/debug/flex/2.7.24/tests/long_call_c99.c /usr/src/debug/flex/2.7.24/tests/buf_size_section1.c /usr/src/debug/flex/2.7.24/tests/bol_r.c /usr/src/debug/flex/2.7.24/tests/cxx_c_buffer_state_c.cc /usr/src/debug/flex/2.7.24/tests/flex_debug_nr_main.c /usr/src/debug/flex/2.7.24/tests/basic_nr.c /usr/src/debug/flex/2.7.24/tests/reject_r.c /usr/src/debug/flex/2.7.24/tests/restart_null_c99.c /usr/src/debug/flex/2.7.24/tests/tableopts_ser_nr-Cae.ser.c /usr/src/de
 bug/flex/2.7.24/tests/tableopts_ser_nr-Cam.ser.c /usr/src/debug/flex/2.7.24/tests/tableopts_ser_nr-Cem.ser.c /usr/src/debug/flex/2.7.24/tests/tableopts_ver_nr-Cae.ver.c /usr/src/debug/flex/2.7.24/tests/tableopts_ver_nr-Cam.ver.c /usr/src/debug/flex/2.7.24/tests/tableopts_ver_nr-Cem.ver.c /usr/src/debug/flex/2.7.24/tests/tableopts_ver_nr-CxF.ver.c /usr/src/debug/flex/2.7.24/tests/fixedtrailing_nr.c /usr/src/debug/flex/2.7.24/tests/tableopts_ser_nr-CxF.ser.c /usr/src/debug/flex/2.7.24/tests/yymorearrayless_r.c /usr/src/debug/flex/2.7.24/tests/flex_debug_prefix_nr_scanner.c /usr/src/debug/flex/2.7.24/tests/tableopts_nr.c /usr/src/debug/flex/2.7.24/tests/yymorearrayswitch_nr.c /usr/src/debug/flex/2.7.24/tests/noyyread_cxx.cc /usr/src/debug/flex/2.7.24/tests/posix_c99.c /usr/src/debug/flex/2.7.24/tests/mem_c99.c /usr/src/debug/flex/2.7.24/tests/tableopts_ver_r-Cae.ver.c /usr/src/debug/flex/2.7.24/tests/tableopts_ver_r-Cam.ver.c /usr/src/debug/flex/2.7.24/tests/tableopts_ser_r-Cem.ser.c /
 usr/src/debug/flex/2.7.24/tests/tableopts_ver_r-Cem.ver.c /usr/src/debug/flex/2.7.24/tests/tableopts_ser_r-CxF.ser.c /usr/src/debug/flex/2.7.24/tests/tableopts_ver_r-CxF.ver.c /usr/src/debug/flex/2.7.24/tests/tableopts_opt_r-Cae.opt.c /usr/src/debug/flex/2.7.24/tests/tableopts_opt_r-Cam.opt.c /usr/src/debug/flex/2.7.24/tests/noyyread_r.c /usr/src/debug/flex/2.7.24/tests/tableopts_opt_r-Cem.opt.c /usr/src/debug/flex/2.7.24/tests/tableopts_opt_r-CxF.opt.c /usr/src/debug/flex/2.7.24/tests/tableopts_ser_r-Cae.ser.c /usr/src/debug/flex/2.7.24/tests/tableopts_ser_r-Cam.ser.c /usr/src/debug/flex/2.7.24/tests/at_bol_fast.c"
packages/x86-64-v3-poky-linux/flex/flex-src: PKGV changed from 2.7.18 [default] to 2.7.24 [default]
packages/x86-64-v3-poky-linux/flex/flex-src: PV changed from "2.7.18" to "2.7.24"
packages/x86-64-v3-poky-linux/flex/flex-staticdev: PKGV changed from 2.7.18 [default] to 2.7.24 [default]
packages/x86-64-v3-poky-linux/flex/flex-staticdev: PV changed from "2.7.18" to "2.7.24"
packages/x86-64-v3-poky-linux/flex/flex: PKGSIZE changed from 777964 to 791340 (+2%)
packages/x86-64-v3-poky-linux/flex/flex: PKGV changed from 2.7.18 [default] to 2.7.24 [default]
packages/x86-64-v3-poky-linux/flex/flex: PV changed from "2.7.18" to "2.7.24"
packages/x86-64-v3-poky-linux/flex: SRC_URI changed from "https://github.com/westes/flex/releases/download/v2.7.18/flex-2.7.18.tar.gz file://run-ptest file://0001-tests-add-a-target-for-building-tests-without-runnin.patch file://0001-names_compat.nc-skip-the-test-when-the-C-compiler-cann.patch" to "https://github.com/westes/flex/releases/download/v2.7.24/flex-2.7.24.tar.gz file://run-ptest file://0001-tests-add-a-target-for-building-tests-without-runnin.patch file://0001-names_compat.nc-skip-the-test-when-the-C-compiler-cann.patch"
packages/x86-64-v3-poky-linux/flex: PKGV changed from 2.7.18 [default] to 2.7.24 [default]
packages/x86-64-v3-poky-linux/flex: PV changed from "2.7.18" to "2.7.24"
Changes to packages/x86_64-linux/elfutils-native (sysroot):
  /usr/bin/eu-stackprof was added

--===============4988486984794631488==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff.txt"

packages/x86-64-v3-poky-linux/flex/flex-ptest: FILELIST: added "/usr/lib/flex/ptest/start_stack_top.l /usr/lib/flex/ptest/start_stack_top.o /usr/lib/flex/ptest/line_filename.lf /usr/lib/flex/ptest/yyinput_eof /usr/lib/flex/ptest/cxx_yyinput_eof.ll /usr/lib/flex/ptest/restart_null_r.l /usr/lib/flex/ptest/start_stack_top /usr/lib/flex/ptest/restart_null_r.c /usr/lib/flex/ptest/start_stack_top.c /usr/lib/flex/ptest/restart_null.o /usr/lib/flex/ptest/restart_null.l /usr/lib/flex/ptest/yyinput_eof_c99.c /usr/lib/flex/ptest/noyypanic_cxx.o /usr/lib/flex/ptest/yyinput_eof_c99.l /usr/lib/flex/ptest/yyinput_eof_c99.o /usr/lib/flex/ptest/restart_null.c /usr/lib/flex/ptest/restart_null /usr/lib/flex/ptest/noyypanic_cxx.cc /usr/lib/flex/ptest/noyypanic_reentrant /usr/lib/flex/ptest/start_stack_top_cxx.cc /usr/lib/flex/ptest/yyinput_eof_r.c /usr/lib/flex/ptest/start_stack_top_c99.o /usr/lib/flex/ptest/start_stack_top_c99.l /usr/lib/flex/ptest/start_stack_top_cxx.o /usr/lib/flex/ptest/noyypanic_re
 entrant.l /usr/lib/flex/ptest/start_stack_top_c99.c /usr/lib/flex/ptest/noyypanic_reentrant.o /usr/lib/flex/ptest/noyypanic.o /usr/lib/flex/ptest/yyinput_eof_r.l /usr/lib/flex/ptest/noyypanic.l /usr/lib/flex/ptest/noyypanic_reentrant.c /usr/lib/flex/ptest/yyinput_eof_r.o /usr/lib/flex/ptest/start_stack_top_reentrant.c /usr/lib/flex/ptest/noyypanic.c /usr/lib/flex/ptest/bufsize_const_c99.c /usr/lib/flex/ptest/cxx_yyinput_eof.o /usr/lib/flex/ptest/bufsize_const_c99 /usr/lib/flex/ptest/start_stack_top_c99 /usr/lib/flex/ptest/start_stack_top_reentrant.o /usr/lib/flex/ptest/bufsize_const_c99.l /usr/lib/flex/ptest/bufsize_const_c99.o /usr/lib/flex/ptest/start_stack_top_reentrant.l /usr/lib/flex/ptest/start_stack_top_cxx.ll /usr/lib/flex/ptest/yyinput_eof.o /usr/lib/flex/ptest/yyinput_eof.l /usr/lib/flex/ptest/yyinput_eof.c /usr/lib/flex/ptest/recursive_definition.rd /usr/lib/flex/ptest/noyypanic_cxx /usr/lib/flex/ptest/start_stack_top_reentrant /usr/lib/flex/ptest/yyinput_eof_r /usr/lib/f
 lex/ptest/yywrap_declaration.ywd /usr/lib/flex/ptest/outfile_delete.od /usr/lib/flex/ptest/restart_null_r /usr/lib/flex/ptest/noyypanic /usr/lib/flex/ptest/yyinput_eof_c99 /usr/lib/flex/ptest/restart_null_c99.c /usr/lib/flex/ptest/restart_null_c99.o /usr/lib/flex/ptest/cxx_yyinput_eof.cc /usr/lib/flex/ptest/restart_null_c99.l /usr/lib/flex/ptest/cxx_yyinput_eof /usr/lib/flex/ptest/restart_null_c99 /usr/lib/flex/ptest/start_stack_top_cxx /usr/lib/flex/ptest/noyypanic_cxx.ll /usr/lib/flex/ptest/restart_null_r.o /usr/lib/flex/ptest/option_value.ov"
Changes to packages/x86_64-linux/elfutils-native (sysroot):
  /usr/bin/eu-stackprof was added

--===============4988486984794631488==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="flex-changelog.txt"

[github/codeql-action/analyze](https://github.com/github/codeql-action).Updates
`github/codeql-action/init` from 4.39.5 to 4.39.6 - [Release
notes](https://github.com/github/codeql-action/releases) -

[Changelog](https://github.com/github/codeql-action/blob/main/CHANGELOG.md)-

[Commits](https://github.com/github/codeql-action/compare/915412ff23e8b7659517e6
07487dbeae018f2934...819595899d1cfe1cc8699600736abce75d59edb3)Updates
`github/codeql-action/analyze` from 4.39.5 to 4.39.6 - [Release
notes](https://github.com/github/codeql-action/releases) -

[Changelog](https://github.com/github/codeql-action/blob/main/CHANGELOG.md)-

[Commits](https://github.com/github/codeql-action/compare/915412ff23e8b7659517e6
07487dbeae018f2934...819595899d1cfe1cc8699600736abce75d59edb3)--- updated-
dependencies: - dependency-name: github/codeql-action/init   dependency-version:
4.39.6   dependency-type: direct:production   update-type: version-
update:semver-patch   dependency-group: github-actions - dependency-name:
github/codeql-action/analyze   dependency-version: 4.39.6   dependency-type:
direct:production   update-type: version-update:semver-patch   dependency-group:
github-actions ...  Signed-off-by: dependabot[bot] <support@github.com>

ghcr.io/westes/flex-
ci@sha256:b3022b4a0631c728fc76172fc92b515d831d7b53a954b6dde6217791bf272fb7.

--===============4988486984794631488==
Content-Type: application/octet-stream
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
 filename="0001-flex-upgrade-2.7.18-2.7.24.patch"

RnJvbSBhY2Q2MWZkYTdhNjkyYTQ5MTZjMGU0MTQ0NGYwYThjMjlkNzdiNmE3IE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBVcGdyYWRlIEhlbHBlciA8YXVoQHlvY3RvcHJvamVjdC5vcmc+
CkRhdGU6IFNhdCwgMTkgRGVjIDIwMjYgMDU6NTc6NDcgKzAwMDAKU3ViamVjdDogW1BBVENIXSBm
bGV4OiB1cGdyYWRlIDIuNy4xOCAtPiAyLjcuMjQKCltnaXRodWIvY29kZXFsLWFjdGlvbi9hbmFs
eXplXShodHRwczovL2dpdGh1Yi5jb20vZ2l0aHViL2NvZGVxbC1hY3Rpb24pLlVwZGF0ZXMKYGdp
dGh1Yi9jb2RlcWwtYWN0aW9uL2luaXRgIGZyb20gNC4zOS41IHRvIDQuMzkuNiAtIFtSZWxlYXNl
Cm5vdGVzXShodHRwczovL2dpdGh1Yi5jb20vZ2l0aHViL2NvZGVxbC1hY3Rpb24vcmVsZWFzZXMp
IC0KCltDaGFuZ2Vsb2ddKGh0dHBzOi8vZ2l0aHViLmNvbS9naXRodWIvY29kZXFsLWFjdGlvbi9i
bG9iL21haW4vQ0hBTkdFTE9HLm1kKS0KCltDb21taXRzXShodHRwczovL2dpdGh1Yi5jb20vZ2l0
aHViL2NvZGVxbC1hY3Rpb24vY29tcGFyZS85MTU0MTJmZjIzZThiNzY1OTUxN2U2CjA3NDg3ZGJl
YWUwMThmMjkzNC4uLjgxOTU5NTg5OWQxY2ZlMWNjODY5OTYwMDczNmFiY2U3NWQ1OWVkYjMpVXBk
YXRlcwpgZ2l0aHViL2NvZGVxbC1hY3Rpb24vYW5hbHl6ZWAgZnJvbSA0LjM5LjUgdG8gNC4zOS42
IC0gW1JlbGVhc2UKbm90ZXNdKGh0dHBzOi8vZ2l0aHViLmNvbS9naXRodWIvY29kZXFsLWFjdGlv
bi9yZWxlYXNlcykgLQoKW0NoYW5nZWxvZ10oaHR0cHM6Ly9naXRodWIuY29tL2dpdGh1Yi9jb2Rl
cWwtYWN0aW9uL2Jsb2IvbWFpbi9DSEFOR0VMT0cubWQpLQoKW0NvbW1pdHNdKGh0dHBzOi8vZ2l0
aHViLmNvbS9naXRodWIvY29kZXFsLWFjdGlvbi9jb21wYXJlLzkxNTQxMmZmMjNlOGI3NjU5NTE3
ZTYKMDc0ODdkYmVhZTAxOGYyOTM0Li4uODE5NTk1ODk5ZDFjZmUxY2M4Njk5NjAwNzM2YWJjZTc1
ZDU5ZWRiMyktLS0gdXBkYXRlZC0KZGVwZW5kZW5jaWVzOiAtIGRlcGVuZGVuY3ktbmFtZTogZ2l0
aHViL2NvZGVxbC1hY3Rpb24vaW5pdCAgIGRlcGVuZGVuY3ktdmVyc2lvbjoKNC4zOS42ICAgZGVw
ZW5kZW5jeS10eXBlOiBkaXJlY3Q6cHJvZHVjdGlvbiAgIHVwZGF0ZS10eXBlOiB2ZXJzaW9uLQp1
cGRhdGU6c2VtdmVyLXBhdGNoICAgZGVwZW5kZW5jeS1ncm91cDogZ2l0aHViLWFjdGlvbnMgLSBk
ZXBlbmRlbmN5LW5hbWU6CmdpdGh1Yi9jb2RlcWwtYWN0aW9uL2FuYWx5emUgICBkZXBlbmRlbmN5
LXZlcnNpb246IDQuMzkuNiAgIGRlcGVuZGVuY3ktdHlwZToKZGlyZWN0OnByb2R1Y3Rpb24gICB1
cGRhdGUtdHlwZTogdmVyc2lvbi11cGRhdGU6c2VtdmVyLXBhdGNoICAgZGVwZW5kZW5jeS1ncm91
cDoKZ2l0aHViLWFjdGlvbnMgLi4uICBTaWduZWQtb2ZmLWJ5OiBkZXBlbmRhYm90W2JvdF0gPHN1
cHBvcnRAZ2l0aHViLmNvbT4KCmdoY3IuaW8vd2VzdGVzL2ZsZXgtCmNpQHNoYTI1NjpiMzAyMmI0
YTA2MzFjNzI4ZmM3NjE3MmZjOTJiNTE1ZDgzMWQ3YjUzYTk1NGI2ZGRlNjIxNzc5MWJmMjcyZmI3
LgotLS0KIC4uLm9tcGF0Lm5jLXNraXAtdGhlLXRlc3Qtd2hlbi10aGUtQy1jb21waWxlci1jYW5u
LnBhdGNoIHwgNSArLS0tLQogLi4uLWFkZC1hLXRhcmdldC1mb3ItYnVpbGRpbmctdGVzdHMtd2l0
aG91dC1ydW5uaW4ucGF0Y2ggfCA5ICsrKy0tLS0tLQogLi4uL2ZsZXgve2ZsZXhfMi43LjE4LmJi
ID0+IGZsZXhfMi43LjI0LmJifSAgICAgICAgICAgICAgfCAyICstCiAzIGZpbGVzIGNoYW5nZWQs
IDUgaW5zZXJ0aW9ucygrKSwgMTEgZGVsZXRpb25zKC0pCiByZW5hbWUgbWV0YS9yZWNpcGVzLWRl
dnRvb2xzL2ZsZXgve2ZsZXhfMi43LjE4LmJiID0+IGZsZXhfMi43LjI0LmJifSAoOTclKQoKZGlm
ZiAtLWdpdCBhL21ldGEvcmVjaXBlcy1kZXZ0b29scy9mbGV4L2ZsZXgvMDAwMS1uYW1lc19jb21w
YXQubmMtc2tpcC10aGUtdGVzdC13aGVuLXRoZS1DLWNvbXBpbGVyLWNhbm4ucGF0Y2ggYi9tZXRh
L3JlY2lwZXMtZGV2dG9vbHMvZmxleC9mbGV4LzAwMDEtbmFtZXNfY29tcGF0Lm5jLXNraXAtdGhl
LXRlc3Qtd2hlbi10aGUtQy1jb21waWxlci1jYW5uLnBhdGNoCmluZGV4IGI0ZjBmZmUyMTMuLjI2
OGEzNzM2YTEgMTAwNjQ0Ci0tLSBhL21ldGEvcmVjaXBlcy1kZXZ0b29scy9mbGV4L2ZsZXgvMDAw
MS1uYW1lc19jb21wYXQubmMtc2tpcC10aGUtdGVzdC13aGVuLXRoZS1DLWNvbXBpbGVyLWNhbm4u
cGF0Y2gKKysrIGIvbWV0YS9yZWNpcGVzLWRldnRvb2xzL2ZsZXgvZmxleC8wMDAxLW5hbWVzX2Nv
bXBhdC5uYy1za2lwLXRoZS10ZXN0LXdoZW4tdGhlLUMtY29tcGlsZXItY2Fubi5wYXRjaApAQCAt
MSw0ICsxLDQgQEAKLUZyb20gZjI0ZmQ0ZmU0ZTVmZDkwMTFiMWFhOWQ3ZDJlNjU2MGQzOTQ4N2Ew
NyBNb24gU2VwIDE3IDAwOjAwOjAwIDIwMDEKK0Zyb20gMjFmMTlkYzI5NjcyNmRkNWU1ZDFiNDA4
ODU1YjhkZDQ4MTI1MjM3MCBNb24gU2VwIDE3IDAwOjAwOjAwIDIwMDEKIEZyb206IFZlbmthdGFz
YWluYXRoIFJhdmlrYW50aSA8dmVua2F0YXNhaW5hdGgucmF2aWthbnRpQHdpbmRyaXZlci5jb20+
CiBEYXRlOiBNb24sIDMwIE5vdiAyMDI2IDIwOjAzOjQxICswMDAwCiBTdWJqZWN0OiBbUEFUQ0hd
IG5hbWVzX2NvbXBhdC5uYzogc2tpcCB0aGUgdGVzdCB3aGVuIHRoZSBDIGNvbXBpbGVyIGNhbm5v
dApAQCAtMzQsNiArMzQsMyBAQCBpbmRleCAwNjkzNTQ4Li42YmRhZjBmIDEwMDY0NAogIGNhdCA+
ICIkd29yay9vd25fdHlwZS5sIiA8PCdFT1QnCiAgJXRvcHsKICBzdHJ1Y3QgeXlndXRzX3Q7Ci0t
LSAKLTIuNTQuMAotCmRpZmYgLS1naXQgYS9tZXRhL3JlY2lwZXMtZGV2dG9vbHMvZmxleC9mbGV4
LzAwMDEtdGVzdHMtYWRkLWEtdGFyZ2V0LWZvci1idWlsZGluZy10ZXN0cy13aXRob3V0LXJ1bm5p
bi5wYXRjaCBiL21ldGEvcmVjaXBlcy1kZXZ0b29scy9mbGV4L2ZsZXgvMDAwMS10ZXN0cy1hZGQt
YS10YXJnZXQtZm9yLWJ1aWxkaW5nLXRlc3RzLXdpdGhvdXQtcnVubmluLnBhdGNoCmluZGV4IDU2
YWU0OTZjOWMuLjZlNTdlNjkwYjkgMTAwNjQ0Ci0tLSBhL21ldGEvcmVjaXBlcy1kZXZ0b29scy9m
bGV4L2ZsZXgvMDAwMS10ZXN0cy1hZGQtYS10YXJnZXQtZm9yLWJ1aWxkaW5nLXRlc3RzLXdpdGhv
dXQtcnVubmluLnBhdGNoCisrKyBiL21ldGEvcmVjaXBlcy1kZXZ0b29scy9mbGV4L2ZsZXgvMDAw
MS10ZXN0cy1hZGQtYS10YXJnZXQtZm9yLWJ1aWxkaW5nLXRlc3RzLXdpdGhvdXQtcnVubmluLnBh
dGNoCkBAIC0xLDQgKzEsNCBAQAotRnJvbSBiNGFhMThkOTM5ZmMwYzg4MjVmYTU4NGRmY2VlMWE3
ZGE2MTA5OWNmIE1vbiBTZXAgMTcgMDA6MDA6MDAgMjAwMQorRnJvbSBiY2NmM2NkZjZlMTgxZTYw
OGQ4MWE1NzllYzBkZTYwYmJkMzVkOGQ1IE1vbiBTZXAgMTcgMDA6MDA6MDAgMjAwMQogRnJvbTog
QWxleGFuZGVyIEthbmF2aW4gPGFsZXgua2FuYXZpbkBnbWFpbC5jb20+CiBEYXRlOiBUaHUsIDEw
IERlYyAyMDE1IDE2OjA5OjI2ICswMjAwCiBTdWJqZWN0OiBbUEFUQ0hdIHRlc3RzOiBhZGQgYSB0
YXJnZXQgZm9yIGJ1aWxkaW5nIHRlc3RzIHdpdGhvdXQgcnVubmluZyB0aGVtCkBAIC0xMCwxMiAr
MTAsMTIgQEAgU2lnbmVkLW9mZi1ieTogQWxleGFuZGVyIEthbmF2aW4gPGFsZXgua2FuYXZpbkBn
bWFpbC5jb20+CiAgMSBmaWxlIGNoYW5nZWQsIDMgaW5zZXJ0aW9ucygrKQogCiBkaWZmIC0tZ2l0
IGEvdGVzdHMvTWFrZWZpbGUuYW0gYi90ZXN0cy9NYWtlZmlsZS5hbQotaW5kZXggODRhYTM3MC4u
MGQ5NTA5MCAxMDA2NDQKK2luZGV4IGU5NGY5MzYuLmUyZDJiMDIgMTAwNjQ0CiAtLS0gYS90ZXN0
cy9NYWtlZmlsZS5hbQogKysrIGIvdGVzdHMvTWFrZWZpbGUuYW0KIEBAIC0yMyw2ICsyMyw5IEBA
IEFNX0NGTEFHUyA9ICQoV0FSTklOR0ZMQUdTKQogIAotIFRFU1RTID0gJChjaGVja19QUk9HUkFN
Uykgb3B0aW9ucy5jbiBza2VsX29wdGlvbi5za2VsIG00X2luamVjdGlvbi5pbmogaGVhZGVyX2Zp
bGVfZXJyb3IuaGZlIGZhbGx0aHJvdWdoLmZ0IGJ1ZnNpei5icyBmbGV4bGV4ZXJfaGVhZGVyLmhk
ciBwcmVmaXhfb2RyLm9kciBuYW1lc19jb21wYXQubmMgcXVvdGVkX251bC5udWwgbGluZV9wbGFj
ZW1lbnQubHAgZGVmaW5lX29wdGlvbi5kZWYgY2FsbF9hcmd1bWVudHMuY2EKKyBURVNUUyA9ICQo
Y2hlY2tfUFJPR1JBTVMpIG9wdGlvbnMuY24gc2tlbF9vcHRpb24uc2tlbCBtNF9pbmplY3Rpb24u
aW5qIGhlYWRlcl9maWxlX2Vycm9yLmhmZSBmYWxsdGhyb3VnaC5mdCBidWZzaXouYnMgZmxleGxl
eGVyX2hlYWRlci5oZHIgcHJlZml4X29kci5vZHIgbmFtZXNfY29tcGF0Lm5jIHF1b3RlZF9udWwu
bnVsIGxpbmVfcGxhY2VtZW50LmxwIGxpbmVfZmlsZW5hbWUubGYgZGVmaW5lX29wdGlvbi5kZWYg
Y2FsbF9hcmd1bWVudHMuY2Egb3B0aW9uX3ZhbHVlLm92IHl5d3JhcF9kZWNsYXJhdGlvbi55d2Qg
b3V0ZmlsZV9kZWxldGUub2QgcmVjdXJzaXZlX2RlZmluaXRpb24ucmQKICAKICsjIFRoaXMgYWxs
b3dzIGJ1aWxkaW5nIHRlc3RzIHdpdGhvdXQgcnVubmluZyB0aGVtCiArYnVpbGR0ZXN0czogJChU
RVNUUykKQEAgLTIzLDYgKzIzLDMgQEAgaW5kZXggODRhYTM3MC4uMGQ5NTA5MCAxMDA2NDQKICAj
IFRoZSBzY3JpcHQgdGVzdHdyYXBwZXIuc2ggd2lsbCBydW4gbW9zdCB0ZXN0cyBhcyBpcy4gQSBj
b3VwbGUgdGVzdHMKICAjIGluIHRoZSBzdWl0ZSBlbmQgaW4gLmRpcmVjdCwgLmNuLiBhbmQgdGhl
IGxpa2Ugc28gdGhhdCB3ZSBjYW4gcGFzcwogICMgZGlmZmVyZW50IGFyZ3VtZW50cyB0byB0aGUg
dGVzdCBydW5uZXIuIFdlIGxpc3QgdGhvc2UgZXh0ZW5zaW9ucyBzbwotLS0gCi0yLjU0LjAKLQpk
aWZmIC0tZ2l0IGEvbWV0YS9yZWNpcGVzLWRldnRvb2xzL2ZsZXgvZmxleF8yLjcuMTguYmIgYi9t
ZXRhL3JlY2lwZXMtZGV2dG9vbHMvZmxleC9mbGV4XzIuNy4yNC5iYgpzaW1pbGFyaXR5IGluZGV4
IDk3JQpyZW5hbWUgZnJvbSBtZXRhL3JlY2lwZXMtZGV2dG9vbHMvZmxleC9mbGV4XzIuNy4xOC5i
YgpyZW5hbWUgdG8gbWV0YS9yZWNpcGVzLWRldnRvb2xzL2ZsZXgvZmxleF8yLjcuMjQuYmIKaW5k
ZXggY2UwOTAyODcxYy4uZGVlM2I3MmQ3NCAxMDA2NDQKLS0tIGEvbWV0YS9yZWNpcGVzLWRldnRv
b2xzL2ZsZXgvZmxleF8yLjcuMTguYmIKKysrIGIvbWV0YS9yZWNpcGVzLWRldnRvb2xzL2ZsZXgv
ZmxleF8yLjcuMjQuYmIKQEAgLTE4LDcgKzE4LDcgQEAgU1JDX1VSSSA9ICIke0dJVEhVQl9CQVNF
X1VSSX0vZG93bmxvYWQvdiR7UFZ9L2ZsZXgtJHtQVn0udGFyLmd6IFwKICAgICAgICAgICAgZmls
ZTovLzAwMDEtbmFtZXNfY29tcGF0Lm5jLXNraXAtdGhlLXRlc3Qtd2hlbi10aGUtQy1jb21waWxl
ci1jYW5uLnBhdGNoIFwKICAgICAgICAgICAgIgogCi1TUkNfVVJJW3NoYTI1NnN1bV0gPSAiYzRj
M2M0NGJhOGI4Njg4YjUwMDQyMjRhNDY2N2JhODZhNWE4OTZiNTEzZWQ2NzU1OWJjNjNmNDc0ZTU4
ZjI2MSIKK1NSQ19VUklbc2hhMjU2c3VtXSA9ICJkNjgwZWJmZWE1ZDk1NTY5M2NjMGE2MTA3Njk2
MmNhYzU0NzQwM2Q3OWMwNDEyMDg2NzdjNGE5OGZmZWU3NDliIgogCiBHSVRIVUJfQkFTRV9VUkkg
PSAiaHR0cHM6Ly9naXRodWIuY29tL3dlc3Rlcy9mbGV4L3JlbGVhc2VzIgogCi0tIAoyLjQ3LjEK
Cg==

--===============4988486984794631488==--
