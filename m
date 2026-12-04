Received: from a27-23.smtp-out.us-west-2.amazonses.com (a27-23.smtp-out.us-west-2.amazonses.com [54.240.27.23])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.3059.1796407240711017781
 for <openembedded-core@lists.openembedded.org>;
 Fri, 04 Dec 2026 10:00:51 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@yoctoproject.org header.s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky header.b=QHtfRsJG;
 dkim=pass header.i=@amazonses.com header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=fU4Jrm3z;
 spf=pass (domain: us-west-2.amazonses.com, ip: 54.240.27.23, mailfrom: 010101a2423750c5-3aa75eea-c998-4313-aa5a-e94da3fe254c-000000@us-west-2.amazonses.com)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky; d=yoctoproject.org;
	t=1796407251;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date;
	bh=ZVfpYKHAfPt0ZLB9a7EJeXpm6+KMcSbnuFxnCNB2/lw=;
	b=QHtfRsJGCe7AzdRQwB6GaSqyMUypsj6ODVdSTlirVK10mo7CRQRves2wFpWVwFOf
	RvU2wHyx0JKpedU/ERx4hAC45c5IqIDBCkVcCA80aoaNfIyuQQs7aI6ph90o3/m3PZl
	pTiC8nomZ0g1WVojKYJnRsSHEp8bbZLknBjPF/lA=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1796407251;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date:Feedback-ID;
	bh=ZVfpYKHAfPt0ZLB9a7EJeXpm6+KMcSbnuFxnCNB2/lw=;
	b=fU4Jrm3zKWEl++zeUHfCKYqg7f5ngDpEl8MQwUlgC4IUQ4ak+Y2AHmtcYuL1fW5E
	IwfBO86mYy/9oPzQJrzT2qRha2RNCj+cQbWeXekPP4mYsa9b2U4o6IVDlFmApy47B/c
	TOFhMt/YWTD4eI4UpwSkkzp9nqWT4ID4Niv2zyTQ=
Content-Type: multipart/mixed; boundary="===============3414178636823200483=="
MIME-Version: 1.0
From: auh@yoctoproject.org
To: Kusuma Dirisala <kusuma.dirisala@windriver.com>
Cc: openembedded-core@lists.openembedded.org
Subject: [AUH] gawk: upgrading to 5.4.2 SUCCEEDED
Message-ID: <010101a2423750c5-3aa75eea-c998-4313-aa5a-e94da3fe254c-000000@us-west-2.amazonses.com>
Date: Fri, 4 Dec 2026 18:00:51 +0000
Feedback-ID: ::1.us-west-2.9np3MYPs3fEaOBysGKSlUD4KtcmPijcmS9Az2Hwf7iQ=:AmazonSES
X-SES-Outgoing: 2026.12.04-54.240.27.23
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 04 Dec 2026 18:00:56 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252067

--===============3414178636823200483==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Hello,

this email is a notification from the Auto Upgrade Helper
that the automatic attempt to upgrade the recipe(s) *gawk* to *5.4.2* has Succeeded.

Next steps:
    - apply the patch: git am 0001-gawk-upgrade-5.4.1-5.4.2.patch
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
From 9352e42603773bfb2557810bab93303aeaf78fd7 Mon Sep 17 00:00:00 2001
From: Upgrade Helper <auh@yoctoproject.org>
Date: Fri, 4 Dec 2026 15:23:13 +0000
Subject: [PATCH] gawk: upgrade 5.4.1 -> 5.4.2

Unrelated:

Remove memory status from arrdbg.ok* results. The numbers
will vary.

Clean up running tests from a different build directory.
Unrelated:
Unrelated:
Unrelated:

Refactor use of checkmany.sh in order to be able to add
z/OS tests.

Move the *-mpfr.ok files to be *.ok-mpfr so that checkmany.sh
can be used with them.  Or at least as much as possible.

Simplify handling tests with multiple OK files.
---
 ...gure.ac-re-enable-disabled-printf-features.patch |  8 ++++----
 ...id-undefined-behavior-converting-out-of-ra.patch | 13 +++++--------
 .../gawk/{gawk_5.4.1.bb => gawk_5.4.2.bb}           |  2 +-
 3 files changed, 10 insertions(+), 13 deletions(-)
 rename meta/recipes-extended/gawk/{gawk_5.4.1.bb => gawk_5.4.2.bb} (98%)

diff --git a/meta/recipes-extended/gawk/gawk/0001-configure.ac-re-enable-disabled-printf-features.patch b/meta/recipes-extended/gawk/gawk/0001-configure.ac-re-enable-disabled-printf-features.patch
index 882edca112..697b78499a 100644
--- a/meta/recipes-extended/gawk/gawk/0001-configure.ac-re-enable-disabled-printf-features.patch
+++ b/meta/recipes-extended/gawk/gawk/0001-configure.ac-re-enable-disabled-printf-features.patch
@@ -1,4 +1,4 @@
-From 53808cbdab1d12c99a4fbadf4ea134b98664e8c7 Mon Sep 17 00:00:00 2001
+From 5f019690e4f723b9250a82f77f3c4888944ac494 Mon Sep 17 00:00:00 2001
 From: Alexander Kanavin <alex@linutronix.de>
 Date: Fri, 22 Nov 2024 12:13:58 +0100
 Subject: [PATCH] configure.ac: re-enable disabled printf features
@@ -12,10 +12,10 @@ Signed-off-by: Alexander Kanavin <alex@linutronix.de>
  1 file changed, 2 insertions(+), 2 deletions(-)
 
 diff --git a/configure.ac b/configure.ac
-index 471fbc1..d7d173a 100644
+index 77a12b8..6cd5f50 100644
 --- a/configure.ac
 +++ b/configure.ac
-@@ -402,7 +402,7 @@ int main()
+@@ -397,7 +397,7 @@ int main()
  ])],
  	has_f_format=yes,
  	has_f_format=no,
@@ -24,7 +24,7 @@ index 471fbc1..d7d173a 100644
  )
  if test "$has_f_format" = yes
  then
-@@ -431,7 +431,7 @@ int main()
+@@ -426,7 +426,7 @@ int main()
  ])],
  	has_a_format=yes,
  	has_a_format=no,
diff --git a/meta/recipes-extended/gawk/gawk/0002-printf-Avoid-undefined-behavior-converting-out-of-ra.patch b/meta/recipes-extended/gawk/gawk/0002-printf-Avoid-undefined-behavior-converting-out-of-ra.patch
index 1a6f4fa369..9b34518155 100644
--- a/meta/recipes-extended/gawk/gawk/0002-printf-Avoid-undefined-behavior-converting-out-of-ra.patch
+++ b/meta/recipes-extended/gawk/gawk/0002-printf-Avoid-undefined-behavior-converting-out-of-ra.patch
@@ -1,4 +1,4 @@
-From e00db6a8ee76f2618f38c0dde477cb111fb0df41 Mon Sep 17 00:00:00 2001
+From ad870ae0dd773aef358ad004befbdef920bfb836 Mon Sep 17 00:00:00 2001
 From: Khem Raj <khem.raj@oss.qualcomm.com>
 Date: Fri, 16 Oct 2026 08:14:03 +0000
 Subject: [PATCH] printf: Avoid undefined behavior converting out of range
@@ -22,13 +22,13 @@ Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
  1 file changed, 12 insertions(+), 17 deletions(-)
 
 diff --git a/printf.c b/printf.c
-index 0264692..dd80b80 100644
+index 0264692..28463e6 100644
 --- a/printf.c
 +++ b/printf.c
 @@ -925,26 +925,21 @@ format_integer_digits(NODE *arg, struct flags *flags, bool *used_float)
  		// octal or hex or unsigned decimal
  		chbuf = (flags->format == 'X' ? Uchbuf : lchbuf);
-
+ 
 -		if (tmpval < 0) {
 -			uval = (uintmax_t) (intmax_t) tmpval;
 -			if ((AWKNUM)(intmax_t)uval != double_to_int(tmpval)) {
@@ -50,12 +50,12 @@ index 0264692..dd80b80 100644
 +			flags->format = 'g';
 +			free((void *) buf);
 +			*used_float = true;
-
+ 
 -				return format_float(arg, flags);
 -			}
 +			return format_float(arg, flags);
  		}
-
+ 
 +		if (tmpval < 0)
 +			uval = (uintmax_t) (intmax_t) tmpval;
 +		else
@@ -64,6 +64,3 @@ index 0264692..dd80b80 100644
  		// generate the digits backwards.
  		do {
  			if (cp >= buf + buflen)
---
-2.43.0
-
diff --git a/meta/recipes-extended/gawk/gawk_5.4.1.bb b/meta/recipes-extended/gawk/gawk_5.4.2.bb
similarity index 98%
rename from meta/recipes-extended/gawk/gawk_5.4.1.bb
rename to meta/recipes-extended/gawk/gawk_5.4.2.bb
index d1a5114a4d..7b3ad41fd5 100644
--- a/meta/recipes-extended/gawk/gawk_5.4.1.bb
+++ b/meta/recipes-extended/gawk/gawk_5.4.2.bb
@@ -31,7 +31,7 @@ SRC_URI = "${GNU_MIRROR}/gawk/gawk-${PV}.tar.xz \
            file://0002-printf-Avoid-undefined-behavior-converting-out-of-ra.patch \
            "
 
-SRC_URI[sha256sum] = "07f6f7342b7febe4313fc2c2542ad93d64fe20ad8717200109f105a826f5fd37"
+SRC_URI[sha256sum] = "b95e4909533b5f988c6b5e5539b3b3ddf76e7d7df02ca2e5b5b7d6f62db78e6a"
 
 inherit autotools gettext texinfo update-alternatives
 
-- 
2.47.1


--===============3414178636823200483==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff-full.txt"

packages/x86-64-v3-poky-linux/gawk/gawk-dbg: PKGV changed from 5.4.1 [default] to 5.4.2 [default]
packages/x86-64-v3-poky-linux/gawk/gawk-dbg: PKGSIZE changed from 3616984 to 3642448 (+1%)
packages/x86-64-v3-poky-linux/gawk/gawk-dbg: PV changed from "5.4.1" to "5.4.2"
packages/x86-64-v3-poky-linux/gawk/gawk-dev: PKGV changed from 5.4.1 [default] to 5.4.2 [default]
packages/x86-64-v3-poky-linux/gawk/gawk-dev: PV changed from "5.4.1" to "5.4.2"
packages/x86-64-v3-poky-linux/gawk/gawk-doc: PKGV changed from 5.4.1 [default] to 5.4.2 [default]
packages/x86-64-v3-poky-linux/gawk/gawk-doc: PKGSIZE changed from 2518754 to 2508305 (-0%)
packages/x86-64-v3-poky-linux/gawk/gawk-doc: PV changed from "5.4.1" to "5.4.2"
packages/x86-64-v3-poky-linux/gawk/gawk-gawkbug: PKGV changed from 5.4.1 [default] to 5.4.2 [default]
packages/x86-64-v3-poky-linux/gawk/gawk-gawkbug: PV changed from "5.4.1" to "5.4.2"
packages/x86-64-v3-poky-linux/gawk/gawk-locale-ar: PKGV changed from 5.4.1 [default] to 5.4.2 [default]
packages/x86-64-v3-poky-linux/gawk/gawk-locale-ar: PKGSIZE changed from 107223 to 106606 (-1%)
packages/x86-64-v3-poky-linux/gawk/gawk-locale-ar: PV changed from "5.4.1" to "5.4.2"
packages/x86-64-v3-poky-linux/gawk/gawk-locale-bg: PKGV changed from 5.4.1 [default] to 5.4.2 [default]
packages/x86-64-v3-poky-linux/gawk/gawk-locale-bg: PKGSIZE changed from 128056 to 127325 (-1%)
packages/x86-64-v3-poky-linux/gawk/gawk-locale-bg: PV changed from "5.4.1" to "5.4.2"
packages/x86-64-v3-poky-linux/gawk/gawk-locale-de: PKGV changed from 5.4.1 [default] to 5.4.2 [default]
packages/x86-64-v3-poky-linux/gawk/gawk-locale-de: PKGSIZE changed from 98839 to 98261 (-1%)
packages/x86-64-v3-poky-linux/gawk/gawk-locale-de: PV changed from "5.4.1" to "5.4.2"
packages/x86-64-v3-poky-linux/gawk/gawk-locale-es: PKGV changed from 5.4.1 [default] to 5.4.2 [default]
packages/x86-64-v3-poky-linux/gawk/gawk-locale-es: PKGSIZE changed from 97735 to 97194 (-1%)
packages/x86-64-v3-poky-linux/gawk/gawk-locale-es: PV changed from "5.4.1" to "5.4.2"
packages/x86-64-v3-poky-linux/gawk/gawk-locale-fr: PKGV changed from 5.4.1 [default] to 5.4.2 [default]
packages/x86-64-v3-poky-linux/gawk/gawk-locale-fr: PKGSIZE changed from 99076 to 98498 (-1%)
packages/x86-64-v3-poky-linux/gawk/gawk-locale-fr: PV changed from "5.4.1" to "5.4.2"
packages/x86-64-v3-poky-linux/gawk/gawk-locale-he: PKGV changed from 5.4.1 [default] to 5.4.2 [default]
packages/x86-64-v3-poky-linux/gawk/gawk-locale-he: PKGSIZE changed from 86827 to 86330 (-1%)
packages/x86-64-v3-poky-linux/gawk/gawk-locale-he: PV changed from "5.4.1" to "5.4.2"
packages/x86-64-v3-poky-linux/gawk/gawk-locale-id: PKGV changed from 5.4.1 [default] to 5.4.2 [default]
packages/x86-64-v3-poky-linux/gawk/gawk-locale-id: PKGSIZE changed from 93278 to 92748 (-1%)
packages/x86-64-v3-poky-linux/gawk/gawk-locale-id: PV changed from "5.4.1" to "5.4.2"
packages/x86-64-v3-poky-linux/gawk/gawk-locale-it: PKGV changed from 5.4.1 [default] to 5.4.2 [default]
packages/x86-64-v3-poky-linux/gawk/gawk-locale-it: PKGSIZE changed from 95333 to 95504 (+0%)
packages/x86-64-v3-poky-linux/gawk/gawk-locale-it: PV changed from "5.4.1" to "5.4.2"
packages/x86-64-v3-poky-linux/gawk/gawk-locale-ka: PKGV changed from 5.4.1 [default] to 5.4.2 [default]
packages/x86-64-v3-poky-linux/gawk/gawk-locale-ka: PV changed from "5.4.1" to "5.4.2"
packages/x86-64-v3-poky-linux/gawk/gawk-locale-ko: PKGV changed from 5.4.1 [default] to 5.4.2 [default]
packages/x86-64-v3-poky-linux/gawk/gawk-locale-ko: PKGSIZE changed from 102621 to 102009 (-1%)
packages/x86-64-v3-poky-linux/gawk/gawk-locale-ko: PV changed from "5.4.1" to "5.4.2"
packages/x86-64-v3-poky-linux/gawk/gawk-locale-nl: PKGV changed from 5.4.1 [default] to 5.4.2 [default]
packages/x86-64-v3-poky-linux/gawk/gawk-locale-nl: PKGSIZE changed from 77277 to 76807 (-1%)
packages/x86-64-v3-poky-linux/gawk/gawk-locale-nl: PV changed from "5.4.1" to "5.4.2"
packages/x86-64-v3-poky-linux/gawk/gawk-locale-pl: PKGV changed from 5.4.1 [default] to 5.4.2 [default]
packages/x86-64-v3-poky-linux/gawk/gawk-locale-pl: PKGSIZE changed from 96733 to 96112 (-1%)
packages/x86-64-v3-poky-linux/gawk/gawk-locale-pl: PV changed from "5.4.1" to "5.4.2"
packages/x86-64-v3-poky-linux/gawk/gawk-locale-pt-br: PKGV changed from 5.4.1 [default] to 5.4.2 [default]
packages/x86-64-v3-poky-linux/gawk/gawk-locale-pt-br: PKGSIZE changed from 84649 to 84101 (-1%)
packages/x86-64-v3-poky-linux/gawk/gawk-locale-pt-br: PV changed from "5.4.1" to "5.4.2"
packages/x86-64-v3-poky-linux/gawk/gawk-locale-pt: PKGV changed from 5.4.1 [default] to 5.4.2 [default]
packages/x86-64-v3-poky-linux/gawk/gawk-locale-pt: PKGSIZE changed from 93683 to 93153 (-1%)
packages/x86-64-v3-poky-linux/gawk/gawk-locale-pt: PV changed from "5.4.1" to "5.4.2"
packages/x86-64-v3-poky-linux/gawk/gawk-locale-ro: PKGV changed from 5.4.1 [default] to 5.4.2 [default]
packages/x86-64-v3-poky-linux/gawk/gawk-locale-ro: PKGSIZE changed from 99851 to 99284 (-1%)
packages/x86-64-v3-poky-linux/gawk/gawk-locale-ro: PV changed from "5.4.1" to "5.4.2"
packages/x86-64-v3-poky-linux/gawk/gawk-locale-sr: PKGV changed from 5.4.1 [default] to 5.4.2 [default]
packages/x86-64-v3-poky-linux/gawk/gawk-locale-sr: PKGSIZE changed from 119300 to 119604 (+0%)
packages/x86-64-v3-poky-linux/gawk/gawk-locale-sr: PV changed from "5.4.1" to "5.4.2"
packages/x86-64-v3-poky-linux/gawk/gawk-locale-sv: PKGV changed from 5.4.1 [default] to 5.4.2 [default]
packages/x86-64-v3-poky-linux/gawk/gawk-locale-sv: PKGSIZE changed from 94647 to 94115 (-1%)
packages/x86-64-v3-poky-linux/gawk/gawk-locale-sv: PV changed from "5.4.1" to "5.4.2"
packages/x86-64-v3-poky-linux/gawk/gawk-locale-tr: PKGV changed from 5.4.1 [default] to 5.4.2 [default]
packages/x86-64-v3-poky-linux/gawk/gawk-locale-tr: PKGSIZE changed from 88725 to 88191 (-1%)
packages/x86-64-v3-poky-linux/gawk/gawk-locale-tr: PV changed from "5.4.1" to "5.4.2"
packages/x86-64-v3-poky-linux/gawk/gawk-locale-uk: PKGV changed from 5.4.1 [default] to 5.4.2 [default]
packages/x86-64-v3-poky-linux/gawk/gawk-locale-uk: PKGSIZE changed from 122991 to 122264 (-1%)
packages/x86-64-v3-poky-linux/gawk/gawk-locale-uk: PV changed from "5.4.1" to "5.4.2"
packages/x86-64-v3-poky-linux/gawk/gawk-locale-zh-cn: PKGV changed from 5.4.1 [default] to 5.4.2 [default]
packages/x86-64-v3-poky-linux/gawk/gawk-locale-zh-cn: PKGSIZE changed from 85361 to 84800 (-1%)
packages/x86-64-v3-poky-linux/gawk/gawk-locale-zh-cn: PV changed from "5.4.1" to "5.4.2"
packages/x86-64-v3-poky-linux/gawk/gawk-ptest: FILELIST: removed "/usr/lib/gawk/ptest/test/arraytype-mpfr.ok /usr/lib/gawk/ptest/test/fnarydel-mpfr.ok /usr/lib/gawk/ptest/test/rand-mpfr.ok /usr/lib/gawk/ptest/test/fnparydl-mpfr.ok /usr/lib/gawk/ptest/test/asortsymtab-mpfr.ok /usr/lib/gawk/ptest/test/numrange-mpfr.ok /usr/lib/gawk/ptest/test/printf-corners-mpfr.ok", added "/usr/lib/gawk/ptest/test/case-check.ok-zos /usr/lib/gawk/ptest/test/greek-8bit.ok2 /usr/lib/gawk/ptest/test/printhuge.ok-zos /usr/lib/gawk/ptest/test/wideidx2.ok-zos /usr/lib/gawk/ptest/test/widesub2.ok-zos /usr/lib/gawk/ptest/test/ignrcas2.ok-zos /usr/lib/gawk/ptest/test/indirectbuiltin9.ok /usr/lib/gawk/ptest/test/mbprintf5.awk /usr/lib/gawk/ptest/test/widesub3.ok-zos /usr/lib/gawk/ptest/test/greek-utf.ok-zos /usr/lib/gawk/ptest/test/mbprintf5.ok /usr/lib/gawk/ptest/test/hexfloat.ok-zos /usr/lib/gawk/ptest/test/rri1.ok-zos /usr/lib/gawk/ptest/test/nlstringtest.ok /usr/lib/gawk/ptest/test/nlstringtest.po /usr/lib/g
 awk/ptest/test/concat4.ok-zos /usr/lib/gawk/ptest/test/sortfor.ok-zos /usr/lib/gawk/ptest/test/subi18n.ok-zos /usr/lib/gawk/ptest/test/symtab1.ok-zos /usr/lib/gawk/ptest/test/aasorti.ok-zos /usr/lib/gawk/ptest/test/elemnew7.awk /usr/lib/gawk/ptest/test/wideidx.ok-zos /usr/lib/gawk/ptest/test/widesub.ok-zos /usr/lib/gawk/ptest/test/numrange.ok-mpfr /usr/lib/gawk/ptest/test/indirectbuiltin7.ok /usr/lib/gawk/ptest/test/case-check.ok /usr/lib/gawk/ptest/test/sortu.ok-zos /usr/lib/gawk/ptest/test/indirectbuiltin10.ok /usr/lib/gawk/ptest/test/negexp2.awk /usr/lib/gawk/ptest/test/dfamb1.ok-zos /usr/lib/gawk/ptest/test/reint2.ok-zos /usr/lib/gawk/ptest/test/rand.ok-mpfr /usr/lib/gawk/ptest/test/nonfatal2.ok-zos /usr/lib/gawk/ptest/test/fnarydel.ok-mpfr /usr/lib/gawk/ptest/test/fnparydl.ok-mpfr /usr/lib/gawk/ptest/test/getlndir.ok-zos /usr/lib/gawk/ptest/test/printf-corners.ok-zos /usr/lib/gawk/ptest/test/forcenum.ok-zos /usr/lib/gawk/ptest/test/gsubnulli18n.ok-zos /usr/lib/gawk/ptest/test/n
 lstringtest.awk /usr/lib/gawk/ptest/test/symtab13.ok /usr/lib/gawk/ptest/test/dbugarray4.ok-zos /usr/lib/gawk/ptest/test/unicode1.ok-zos /usr/lib/gawk/ptest/test/sigpipe1.ok-zos /usr/lib/gawk/ptest/test/symtab11.ok-zos /usr/lib/gawk/ptest/test/case-check.awk /usr/lib/gawk/ptest/test/inf-nan-torture.ok-zos /usr/lib/gawk/ptest/test/indirectbuiltin9.awk /usr/lib/gawk/ptest/test/nlstringtest.ok-nogettext /usr/lib/gawk/ptest/test/cmdlinefsbacknl2.ok-zos /usr/lib/gawk/ptest/test/exit.ok-zos /usr/lib/gawk/ptest/test/indirectbuiltin8.awk /usr/lib/gawk/ptest/test/indirectbuiltin7.awk /usr/lib/gawk/ptest/test/greek-8bit.ok /usr/lib/gawk/ptest/test/negexp2.ok-zos /usr/lib/gawk/ptest/test/double1.ok-zos /usr/lib/gawk/ptest/test/double2.ok-zos /usr/lib/gawk/ptest/test/greek-8bit.awk /usr/lib/gawk/ptest/test/arraytype.ok-mpfr /usr/lib/gawk/ptest/test/regexpbad.ok-zos /usr/lib/gawk/ptest/test/elemnew4.ok-zos /usr/lib/gawk/ptest/test/asortsymtab.ok-mpfr /usr/lib/gawk/ptest/test/case-check.ok2 /usr/
 lib/gawk/ptest/test/case-check.ok3 /usr/lib/gawk/ptest/test/arraysort.ok-zos /usr/lib/gawk/ptest/test/indirectbuiltin8.ok /usr/lib/gawk/ptest/test/widesub4.ok-zos /usr/lib/gawk/ptest/test/numrange.ok-zos /usr/lib/gawk/ptest/test/regrange.ok-zos /usr/lib/gawk/ptest/test/posix-inf.ok-zos /usr/lib/gawk/ptest/test/elemnew7.ok /usr/lib/gawk/ptest/test/mbprintf5.in /usr/lib/gawk/ptest/test/negexp2.ok /usr/lib/gawk/ptest/test/greek-equiv.ok-zos /usr/lib/gawk/ptest/test/subamp.ok-zos /usr/lib/gawk/ptest/test/aasort.ok-zos /usr/lib/gawk/ptest/test/printf-corners.ok-mpfr /usr/lib/gawk/ptest/test/posix_compare.ok-zos /usr/lib/gawk/ptest/test/symtab13.awk /usr/lib/gawk/ptest/test/gsubtst5.ok-zos /usr/lib/gawk/ptest/test/indirectbuiltin10.awk"
packages/x86-64-v3-poky-linux/gawk/gawk-ptest: PKGV changed from 5.4.1 [default] to 5.4.2 [default]
packages/x86-64-v3-poky-linux/gawk/gawk-ptest: PKGSIZE changed from 1430259 to 1457185 (+2%)
packages/x86-64-v3-poky-linux/gawk/gawk-ptest: PV changed from "5.4.1" to "5.4.2"
packages/x86-64-v3-poky-linux/gawk/gawk-src: FILELIST: directory renamed /usr/src/debug/gawk/5.4.1/support/malloc -> /usr/src/debug/gawk/5.4.2/support/malloc, directory renamed /usr/src/debug/gawk/5.4.1/extension -> /usr/src/debug/gawk/5.4.2/extension, directory renamed /usr/src/debug/gawk/5.4.1/posix -> /usr/src/debug/gawk/5.4.2/posix, directory renamed /usr/src/debug/gawk/5.4.1/awklib -> /usr/src/debug/gawk/5.4.2/awklib, directory renamed /usr/src/debug/gawk/5.4.1/support -> /usr/src/debug/gawk/5.4.2/support, directory renamed /usr/src/debug/gawk/5.4.1 -> /usr/src/debug/gawk/5.4.2
packages/x86-64-v3-poky-linux/gawk/gawk-src: PKGV changed from 5.4.1 [default] to 5.4.2 [default]
packages/x86-64-v3-poky-linux/gawk/gawk-src: PKGSIZE changed from 2722174 to 2736166 (+1%)
packages/x86-64-v3-poky-linux/gawk/gawk-src: PV changed from "5.4.1" to "5.4.2"
packages/x86-64-v3-poky-linux/gawk/gawk-staticdev: PKGV changed from 5.4.1 [default] to 5.4.2 [default]
packages/x86-64-v3-poky-linux/gawk/gawk-staticdev: PV changed from "5.4.1" to "5.4.2"
packages/x86-64-v3-poky-linux/gawk/gawk: FILELIST: removed "/usr/bin/gawk-5.4.1", added "/usr/share/awk/gensub2.awk /usr/bin/gawk-5.4.2"
packages/x86-64-v3-poky-linux/gawk/gawk: PKGV changed from 5.4.1 [default] to 5.4.2 [default]
packages/x86-64-v3-poky-linux/gawk/gawk: PKGSIZE changed from 1532198 to 1549326 (+1%)
packages/x86-64-v3-poky-linux/gawk/gawk: PV changed from "5.4.1" to "5.4.2"
packages/x86-64-v3-poky-linux/gawk: SRC_URI changed from "https://ftpmirror.gnu.org//gawk/gawk-5.4.1.tar.xz file://run-ptest file://0001-configure.ac-re-enable-disabled-printf-features.patch file://0002-printf-Avoid-undefined-behavior-converting-out-of-ra.patch" to "https://ftpmirror.gnu.org//gawk/gawk-5.4.2.tar.xz file://run-ptest file://0001-configure.ac-re-enable-disabled-printf-features.patch file://0002-printf-Avoid-undefined-behavior-converting-out-of-ra.patch"
packages/x86-64-v3-poky-linux/gawk: PKGV changed from 5.4.1 [default] to 5.4.2 [default]
packages/x86-64-v3-poky-linux/gawk: PACKAGES: added "gawk-locale-lv gawk-locale-zh-tw"
packages/x86-64-v3-poky-linux/gawk: PV changed from "5.4.1" to "5.4.2"
Changes to packages/x86-64-v3-poky-linux/gawk (sysroot):
  /usr/share/awk/gensub2.awk was added
packages/x86-64-v3-poky-linux/glibc/glibc-src: PKGSIZE changed from 20554322 to 20554299 (-0%)
Changes to packages/x86_64-linux/gawk-native (sysroot):
  /usr/bin/gawk-5.4.1 moved to /usr/bin/gawk-5.4.2
  /usr/share/awk/gensub2.awk was added

--===============3414178636823200483==
Content-Type: application/octet-stream
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
 filename="0001-gawk-upgrade-5.4.1-5.4.2.patch"

RnJvbSA5MzUyZTQyNjAzNzczYmZiMjU1NzgxMGJhYjkzMzAzYWVhZjc4ZmQ3IE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBVcGdyYWRlIEhlbHBlciA8YXVoQHlvY3RvcHJvamVjdC5vcmc+
CkRhdGU6IEZyaSwgNCBEZWMgMjAyNiAxNToyMzoxMyArMDAwMApTdWJqZWN0OiBbUEFUQ0hdIGdh
d2s6IHVwZ3JhZGUgNS40LjEgLT4gNS40LjIKClVucmVsYXRlZDoKClJlbW92ZSBtZW1vcnkgc3Rh
dHVzIGZyb20gYXJyZGJnLm9rKiByZXN1bHRzLiBUaGUgbnVtYmVycwp3aWxsIHZhcnkuCgpDbGVh
biB1cCBydW5uaW5nIHRlc3RzIGZyb20gYSBkaWZmZXJlbnQgYnVpbGQgZGlyZWN0b3J5LgpVbnJl
bGF0ZWQ6ClVucmVsYXRlZDoKVW5yZWxhdGVkOgoKUmVmYWN0b3IgdXNlIG9mIGNoZWNrbWFueS5z
aCBpbiBvcmRlciB0byBiZSBhYmxlIHRvIGFkZAp6L09TIHRlc3RzLgoKTW92ZSB0aGUgKi1tcGZy
Lm9rIGZpbGVzIHRvIGJlICoub2stbXBmciBzbyB0aGF0IGNoZWNrbWFueS5zaApjYW4gYmUgdXNl
ZCB3aXRoIHRoZW0uICBPciBhdCBsZWFzdCBhcyBtdWNoIGFzIHBvc3NpYmxlLgoKU2ltcGxpZnkg
aGFuZGxpbmcgdGVzdHMgd2l0aCBtdWx0aXBsZSBPSyBmaWxlcy4KLS0tCiAuLi5ndXJlLmFjLXJl
LWVuYWJsZS1kaXNhYmxlZC1wcmludGYtZmVhdHVyZXMucGF0Y2ggfCAgOCArKysrLS0tLQogLi4u
aWQtdW5kZWZpbmVkLWJlaGF2aW9yLWNvbnZlcnRpbmctb3V0LW9mLXJhLnBhdGNoIHwgMTMgKysr
KystLS0tLS0tLQogLi4uL2dhd2sve2dhd2tfNS40LjEuYmIgPT4gZ2F3a181LjQuMi5iYn0gICAg
ICAgICAgIHwgIDIgKy0KIDMgZmlsZXMgY2hhbmdlZCwgMTAgaW5zZXJ0aW9ucygrKSwgMTMgZGVs
ZXRpb25zKC0pCiByZW5hbWUgbWV0YS9yZWNpcGVzLWV4dGVuZGVkL2dhd2sve2dhd2tfNS40LjEu
YmIgPT4gZ2F3a181LjQuMi5iYn0gKDk4JSkKCmRpZmYgLS1naXQgYS9tZXRhL3JlY2lwZXMtZXh0
ZW5kZWQvZ2F3ay9nYXdrLzAwMDEtY29uZmlndXJlLmFjLXJlLWVuYWJsZS1kaXNhYmxlZC1wcmlu
dGYtZmVhdHVyZXMucGF0Y2ggYi9tZXRhL3JlY2lwZXMtZXh0ZW5kZWQvZ2F3ay9nYXdrLzAwMDEt
Y29uZmlndXJlLmFjLXJlLWVuYWJsZS1kaXNhYmxlZC1wcmludGYtZmVhdHVyZXMucGF0Y2gKaW5k
ZXggODgyZWRjYTExMi4uNjk3Yjc4NDk5YSAxMDA2NDQKLS0tIGEvbWV0YS9yZWNpcGVzLWV4dGVu
ZGVkL2dhd2svZ2F3ay8wMDAxLWNvbmZpZ3VyZS5hYy1yZS1lbmFibGUtZGlzYWJsZWQtcHJpbnRm
LWZlYXR1cmVzLnBhdGNoCisrKyBiL21ldGEvcmVjaXBlcy1leHRlbmRlZC9nYXdrL2dhd2svMDAw
MS1jb25maWd1cmUuYWMtcmUtZW5hYmxlLWRpc2FibGVkLXByaW50Zi1mZWF0dXJlcy5wYXRjaApA
QCAtMSw0ICsxLDQgQEAKLUZyb20gNTM4MDhjYmRhYjFkMTJjOTlhNGZiYWRmNGVhMTM0Yjk4NjY0
ZThjNyBNb24gU2VwIDE3IDAwOjAwOjAwIDIwMDEKK0Zyb20gNWYwMTk2OTBlNGY3MjNiOTI1MGE4
MmY3N2YzYzQ4ODg5NDRhYzQ5NCBNb24gU2VwIDE3IDAwOjAwOjAwIDIwMDEKIEZyb206IEFsZXhh
bmRlciBLYW5hdmluIDxhbGV4QGxpbnV0cm9uaXguZGU+CiBEYXRlOiBGcmksIDIyIE5vdiAyMDI0
IDEyOjEzOjU4ICswMTAwCiBTdWJqZWN0OiBbUEFUQ0hdIGNvbmZpZ3VyZS5hYzogcmUtZW5hYmxl
IGRpc2FibGVkIHByaW50ZiBmZWF0dXJlcwpAQCAtMTIsMTAgKzEyLDEwIEBAIFNpZ25lZC1vZmYt
Ynk6IEFsZXhhbmRlciBLYW5hdmluIDxhbGV4QGxpbnV0cm9uaXguZGU+CiAgMSBmaWxlIGNoYW5n
ZWQsIDIgaW5zZXJ0aW9ucygrKSwgMiBkZWxldGlvbnMoLSkKIAogZGlmZiAtLWdpdCBhL2NvbmZp
Z3VyZS5hYyBiL2NvbmZpZ3VyZS5hYwotaW5kZXggNDcxZmJjMS4uZDdkMTczYSAxMDA2NDQKK2lu
ZGV4IDc3YTEyYjguLjZjZDVmNTAgMTAwNjQ0CiAtLS0gYS9jb25maWd1cmUuYWMKICsrKyBiL2Nv
bmZpZ3VyZS5hYwotQEAgLTQwMiw3ICs0MDIsNyBAQCBpbnQgbWFpbigpCitAQCAtMzk3LDcgKzM5
Nyw3IEBAIGludCBtYWluKCkKICBdKV0sCiAgCWhhc19mX2Zvcm1hdD15ZXMsCiAgCWhhc19mX2Zv
cm1hdD1ubywKQEAgLTI0LDcgKzI0LDcgQEAgaW5kZXggNDcxZmJjMS4uZDdkMTczYSAxMDA2NDQK
ICApCiAgaWYgdGVzdCAiJGhhc19mX2Zvcm1hdCIgPSB5ZXMKICB0aGVuCi1AQCAtNDMxLDcgKzQz
MSw3IEBAIGludCBtYWluKCkKK0BAIC00MjYsNyArNDI2LDcgQEAgaW50IG1haW4oKQogIF0pXSwK
ICAJaGFzX2FfZm9ybWF0PXllcywKICAJaGFzX2FfZm9ybWF0PW5vLApkaWZmIC0tZ2l0IGEvbWV0
YS9yZWNpcGVzLWV4dGVuZGVkL2dhd2svZ2F3ay8wMDAyLXByaW50Zi1Bdm9pZC11bmRlZmluZWQt
YmVoYXZpb3ItY29udmVydGluZy1vdXQtb2YtcmEucGF0Y2ggYi9tZXRhL3JlY2lwZXMtZXh0ZW5k
ZWQvZ2F3ay9nYXdrLzAwMDItcHJpbnRmLUF2b2lkLXVuZGVmaW5lZC1iZWhhdmlvci1jb252ZXJ0
aW5nLW91dC1vZi1yYS5wYXRjaAppbmRleCAxYTZmNGZhMzY5Li45YjM0NTE4MTU1IDEwMDY0NAot
LS0gYS9tZXRhL3JlY2lwZXMtZXh0ZW5kZWQvZ2F3ay9nYXdrLzAwMDItcHJpbnRmLUF2b2lkLXVu
ZGVmaW5lZC1iZWhhdmlvci1jb252ZXJ0aW5nLW91dC1vZi1yYS5wYXRjaAorKysgYi9tZXRhL3Jl
Y2lwZXMtZXh0ZW5kZWQvZ2F3ay9nYXdrLzAwMDItcHJpbnRmLUF2b2lkLXVuZGVmaW5lZC1iZWhh
dmlvci1jb252ZXJ0aW5nLW91dC1vZi1yYS5wYXRjaApAQCAtMSw0ICsxLDQgQEAKLUZyb20gZTAw
ZGI2YThlZTc2ZjI2MThmMzhjMGRkZTQ3N2NiMTExZmIwZGY0MSBNb24gU2VwIDE3IDAwOjAwOjAw
IDIwMDEKK0Zyb20gYWQ4NzBhZTBkZDc3M2FlZjM1OGFkMDA0YmVmYmRlZjkyMGJmYjgzNiBNb24g
U2VwIDE3IDAwOjAwOjAwIDIwMDEKIEZyb206IEtoZW0gUmFqIDxraGVtLnJhakBvc3MucXVhbGNv
bW0uY29tPgogRGF0ZTogRnJpLCAxNiBPY3QgMjAyNiAwODoxNDowMyArMDAwMAogU3ViamVjdDog
W1BBVENIXSBwcmludGY6IEF2b2lkIHVuZGVmaW5lZCBiZWhhdmlvciBjb252ZXJ0aW5nIG91dCBv
ZiByYW5nZQpAQCAtMjIsMTMgKzIyLDEzIEBAIFNpZ25lZC1vZmYtYnk6IEtoZW0gUmFqIDxraGVt
LnJhakBvc3MucXVhbGNvbW0uY29tPgogIDEgZmlsZSBjaGFuZ2VkLCAxMiBpbnNlcnRpb25zKCsp
LCAxNyBkZWxldGlvbnMoLSkKIAogZGlmZiAtLWdpdCBhL3ByaW50Zi5jIGIvcHJpbnRmLmMKLWlu
ZGV4IDAyNjQ2OTIuLmRkODBiODAgMTAwNjQ0CitpbmRleCAwMjY0NjkyLi4yODQ2M2U2IDEwMDY0
NAogLS0tIGEvcHJpbnRmLmMKICsrKyBiL3ByaW50Zi5jCiBAQCAtOTI1LDI2ICs5MjUsMjEgQEAg
Zm9ybWF0X2ludGVnZXJfZGlnaXRzKE5PREUgKmFyZywgc3RydWN0IGZsYWdzICpmbGFncywgYm9v
bCAqdXNlZF9mbG9hdCkKICAJCS8vIG9jdGFsIG9yIGhleCBvciB1bnNpZ25lZCBkZWNpbWFsCiAg
CQljaGJ1ZiA9IChmbGFncy0+Zm9ybWF0ID09ICdYJyA/IFVjaGJ1ZiA6IGxjaGJ1Zik7Ci0KKyAK
IC0JCWlmICh0bXB2YWwgPCAwKSB7CiAtCQkJdXZhbCA9ICh1aW50bWF4X3QpIChpbnRtYXhfdCkg
dG1wdmFsOwogLQkJCWlmICgoQVdLTlVNKShpbnRtYXhfdCl1dmFsICE9IGRvdWJsZV90b19pbnQo
dG1wdmFsKSkgewpAQCAtNTAsMTIgKzUwLDEyIEBAIGluZGV4IDAyNjQ2OTIuLmRkODBiODAgMTAw
NjQ0CiArCQkJZmxhZ3MtPmZvcm1hdCA9ICdnJzsKICsJCQlmcmVlKCh2b2lkICopIGJ1Zik7CiAr
CQkJKnVzZWRfZmxvYXQgPSB0cnVlOwotCisgCiAtCQkJCXJldHVybiBmb3JtYXRfZmxvYXQoYXJn
LCBmbGFncyk7CiAtCQkJfQogKwkJCXJldHVybiBmb3JtYXRfZmxvYXQoYXJnLCBmbGFncyk7CiAg
CQl9Ci0KKyAKICsJCWlmICh0bXB2YWwgPCAwKQogKwkJCXV2YWwgPSAodWludG1heF90KSAoaW50
bWF4X3QpIHRtcHZhbDsKICsJCWVsc2UKQEAgLTY0LDYgKzY0LDMgQEAgaW5kZXggMDI2NDY5Mi4u
ZGQ4MGI4MCAxMDA2NDQKICAJCS8vIGdlbmVyYXRlIHRoZSBkaWdpdHMgYmFja3dhcmRzLgogIAkJ
ZG8gewogIAkJCWlmIChjcCA+PSBidWYgKyBidWZsZW4pCi0tLQotMi40My4wCi0KZGlmZiAtLWdp
dCBhL21ldGEvcmVjaXBlcy1leHRlbmRlZC9nYXdrL2dhd2tfNS40LjEuYmIgYi9tZXRhL3JlY2lw
ZXMtZXh0ZW5kZWQvZ2F3ay9nYXdrXzUuNC4yLmJiCnNpbWlsYXJpdHkgaW5kZXggOTglCnJlbmFt
ZSBmcm9tIG1ldGEvcmVjaXBlcy1leHRlbmRlZC9nYXdrL2dhd2tfNS40LjEuYmIKcmVuYW1lIHRv
IG1ldGEvcmVjaXBlcy1leHRlbmRlZC9nYXdrL2dhd2tfNS40LjIuYmIKaW5kZXggZDFhNTExNGE0
ZC4uN2IzYWQ0MWZkNSAxMDA2NDQKLS0tIGEvbWV0YS9yZWNpcGVzLWV4dGVuZGVkL2dhd2svZ2F3
a181LjQuMS5iYgorKysgYi9tZXRhL3JlY2lwZXMtZXh0ZW5kZWQvZ2F3ay9nYXdrXzUuNC4yLmJi
CkBAIC0zMSw3ICszMSw3IEBAIFNSQ19VUkkgPSAiJHtHTlVfTUlSUk9SfS9nYXdrL2dhd2stJHtQ
Vn0udGFyLnh6IFwKICAgICAgICAgICAgZmlsZTovLzAwMDItcHJpbnRmLUF2b2lkLXVuZGVmaW5l
ZC1iZWhhdmlvci1jb252ZXJ0aW5nLW91dC1vZi1yYS5wYXRjaCBcCiAgICAgICAgICAgICIKIAot
U1JDX1VSSVtzaGEyNTZzdW1dID0gIjA3ZjZmNzM0MmI3ZmViZTQzMTNmYzJjMjU0MmFkOTNkNjRm
ZTIwYWQ4NzE3MjAwMTA5ZjEwNWE4MjZmNWZkMzciCitTUkNfVVJJW3NoYTI1NnN1bV0gPSAiYjk1
ZTQ5MDk1MzNiNWY5ODhjNmI1ZTU1MzliM2IzZGRmNzZlN2Q3ZGYwMmNhMmU1YjViN2Q2ZjYyZGI3
OGU2YSIKIAogaW5oZXJpdCBhdXRvdG9vbHMgZ2V0dGV4dCB0ZXhpbmZvIHVwZGF0ZS1hbHRlcm5h
dGl2ZXMKIAotLSAKMi40Ny4xCgo=

--===============3414178636823200483==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff.txt"

packages/x86-64-v3-poky-linux/gawk/gawk-ptest: FILELIST: removed "/usr/lib/gawk/ptest/test/arraytype-mpfr.ok /usr/lib/gawk/ptest/test/rand-mpfr.ok /usr/lib/gawk/ptest/test/printf-corners-mpfr.ok /usr/lib/gawk/ptest/test/numrange-mpfr.ok /usr/lib/gawk/ptest/test/fnarydel-mpfr.ok /usr/lib/gawk/ptest/test/fnparydl-mpfr.ok /usr/lib/gawk/ptest/test/asortsymtab-mpfr.ok", added "/usr/lib/gawk/ptest/test/greek-8bit.awk /usr/lib/gawk/ptest/test/case-check.ok /usr/lib/gawk/ptest/test/indirectbuiltin8.awk /usr/lib/gawk/ptest/test/negexp2.ok /usr/lib/gawk/ptest/test/mbprintf5.ok /usr/lib/gawk/ptest/test/gsubnulli18n.ok-zos /usr/lib/gawk/ptest/test/sortu.ok-zos /usr/lib/gawk/ptest/test/exit.ok-zos /usr/lib/gawk/ptest/test/arraysort.ok-zos /usr/lib/gawk/ptest/test/rand.ok-mpfr /usr/lib/gawk/ptest/test/nlstringtest.ok /usr/lib/gawk/ptest/test/indirectbuiltin7.awk /usr/lib/gawk/ptest/test/indirectbuiltin8.ok /usr/lib/gawk/ptest/test/gsubtst5.ok-zos /usr/lib/gawk/ptest/test/nlstringtest.awk /usr/lib/
 gawk/ptest/test/negexp2.ok-zos /usr/lib/gawk/ptest/test/double2.ok-zos /usr/lib/gawk/ptest/test/double1.ok-zos /usr/lib/gawk/ptest/test/forcenum.ok-zos /usr/lib/gawk/ptest/test/printf-corners.ok-mpfr /usr/lib/gawk/ptest/test/case-check.ok-zos /usr/lib/gawk/ptest/test/mbprintf5.in /usr/lib/gawk/ptest/test/greek-8bit.ok /usr/lib/gawk/ptest/test/widesub4.ok-zos /usr/lib/gawk/ptest/test/reint2.ok-zos /usr/lib/gawk/ptest/test/dfamb1.ok-zos /usr/lib/gawk/ptest/test/elemnew4.ok-zos /usr/lib/gawk/ptest/test/greek-utf.ok-zos /usr/lib/gawk/ptest/test/indirectbuiltin9.awk /usr/lib/gawk/ptest/test/indirectbuiltin7.ok /usr/lib/gawk/ptest/test/indirectbuiltin9.ok /usr/lib/gawk/ptest/test/nlstringtest.po /usr/lib/gawk/ptest/test/printf-corners.ok-zos /usr/lib/gawk/ptest/test/regexpbad.ok-zos /usr/lib/gawk/ptest/test/symtab13.ok /usr/lib/gawk/ptest/test/nonfatal2.ok-zos /usr/lib/gawk/ptest/test/fnarydel.ok-mpfr /usr/lib/gawk/ptest/test/fnparydl.ok-mpfr /usr/lib/gawk/ptest/test/dbugarray4.ok-zos /us
 r/lib/gawk/ptest/test/arraytype.ok-mpfr /usr/lib/gawk/ptest/test/cmdlinefsbacknl2.ok-zos /usr/lib/gawk/ptest/test/sigpipe1.ok-zos /usr/lib/gawk/ptest/test/symtab11.ok-zos /usr/lib/gawk/ptest/test/unicode1.ok-zos /usr/lib/gawk/ptest/test/greek-equiv.ok-zos /usr/lib/gawk/ptest/test/widesub3.ok-zos /usr/lib/gawk/ptest/test/indirectbuiltin10.awk /usr/lib/gawk/ptest/test/inf-nan-torture.ok-zos /usr/lib/gawk/ptest/test/mbprintf5.awk /usr/lib/gawk/ptest/test/nlstringtest.ok-nogettext /usr/lib/gawk/ptest/test/rri1.ok-zos /usr/lib/gawk/ptest/test/greek-8bit.ok2 /usr/lib/gawk/ptest/test/negexp2.awk /usr/lib/gawk/ptest/test/wideidx2.ok-zos /usr/lib/gawk/ptest/test/widesub2.ok-zos /usr/lib/gawk/ptest/test/ignrcas2.ok-zos /usr/lib/gawk/ptest/test/printhuge.ok-zos /usr/lib/gawk/ptest/test/elemnew7.ok /usr/lib/gawk/ptest/test/widesub.ok-zos /usr/lib/gawk/ptest/test/sortfor.ok-zos /usr/lib/gawk/ptest/test/subi18n.ok-zos /usr/lib/gawk/ptest/test/symtab1.ok-zos /usr/lib/gawk/ptest/test/concat4.ok-zos
  /usr/lib/gawk/ptest/test/case-check.awk /usr/lib/gawk/ptest/test/wideidx.ok-zos /usr/lib/gawk/ptest/test/aasorti.ok-zos /usr/lib/gawk/ptest/test/symtab13.awk /usr/lib/gawk/ptest/test/posix-inf.ok-zos /usr/lib/gawk/ptest/test/asortsymtab.ok-mpfr /usr/lib/gawk/ptest/test/regrange.ok-zos /usr/lib/gawk/ptest/test/numrange.ok-zos /usr/lib/gawk/ptest/test/indirectbuiltin10.ok /usr/lib/gawk/ptest/test/getlndir.ok-zos /usr/lib/gawk/ptest/test/case-check.ok2 /usr/lib/gawk/ptest/test/case-check.ok3 /usr/lib/gawk/ptest/test/posix_compare.ok-zos /usr/lib/gawk/ptest/test/subamp.ok-zos /usr/lib/gawk/ptest/test/aasort.ok-zos /usr/lib/gawk/ptest/test/numrange.ok-mpfr /usr/lib/gawk/ptest/test/elemnew7.awk /usr/lib/gawk/ptest/test/hexfloat.ok-zos"
packages/x86-64-v3-poky-linux/gawk/gawk: FILELIST: removed "/usr/bin/gawk-5.4.1", added "/usr/share/awk/gensub2.awk /usr/bin/gawk-5.4.2"
packages/x86-64-v3-poky-linux/gawk: PACKAGES: added "gawk-locale-lv gawk-locale-zh-tw"
Changes to packages/x86-64-v3-poky-linux/gawk (sysroot):
  /usr/share/awk/gensub2.awk was added
Changes to packages/x86_64-linux/gawk-native (sysroot):
  /usr/bin/gawk-5.4.1 moved to /usr/bin/gawk-5.4.2
  /usr/share/awk/gensub2.awk was added

--===============3414178636823200483==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="gawk-changelog.txt"

Unrelated:

Remove memory status from arrdbg.ok* results. The numbers
will vary.

Clean up running tests from a different build directory.
Unrelated:
Unrelated:
Unrelated:

Refactor use of checkmany.sh in order to be able to add
z/OS tests.

Move the *-mpfr.ok files to be *.ok-mpfr so that checkmany.sh
can be used with them.  Or at least as much as possible.

Simplify handling tests with multiple OK files.

--===============3414178636823200483==--
