Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.4393.1796933722289706406
 for <openembedded-core@lists.openembedded.org>;
 Thu, 10 Dec 2026 12:15:22 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=Fw9rqCQM;
 spf=pass (domain: gmail.com, ip: 209.85.128.51, mailfrom: alex.kanavin@gmail.com)
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bc1c8e8e73so1407815e9.1
        for <openembedded-core@lists.openembedded.org>; Thu, 10 Dec 2026 12:15:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796933721; x=1797538521; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=wRLJgHoZVfJiYA5Y+5Zx1g72yt6m1949dpHiNvdLNrY=;
        b=Fw9rqCQMoNugNsDtsr72X/8KjbOWcpTXmZ4yj2WZFxs/57RDte4v1qabgG4742uZzV
         2x7ehbJuqAkZ8tQMpBznHwhVr8jTwXaTdqJT8wNlkFxwLWSVmMoF8CA8scHUcOVzlD0k
         d85AbI+6T8BrBMYLxAH7yopfL4uZCc4k6Ycj3wSYg+rxJ/ZsXLkO4FA7zHPtOA9fFyzq
         LEFVaiEP1y3qFDtVrgaEGHknrjMBrjKs7YqFGrgnvk3GUrXRPWkGpkevbrVjYMnTDdUE
         khYA6mz++fdecj0WzBj9jebML7vnmIcBYNeXJ14/lnSHV9XjHajy9jrnyonK5/JOZe8p
         YrdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796933721; x=1797538521;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wRLJgHoZVfJiYA5Y+5Zx1g72yt6m1949dpHiNvdLNrY=;
        b=LqXEksNY0Nzry2JBUlBO2nGqMXLyjqctubKDQhnj+MH3Ngab9oEzT/SXZeESNKUQ93
         B4HqzLDfhsK4J/mtYTkqv4DFom/C4fdYWFaIPW+aemtwxQJirVG8DAfF5QkTY2Mei1la
         LcnP5E/+oFPcaeCqeYN3VAZFcmkmhTEcEuQ9xWX4Xw+BnGjubiqfzCaMStUdSvGuVnJU
         pBF4QzeY0Rb5VTrrV1CMKqCxbDqopa1IUgRq8cR7lmDVT3sG3JKhL3OZOf8hZNCIkj0o
         35fQZGLdmn2p2QO29mZK5WZogFFSG0fNwvGY99Hjt+vFhmP6VyEo3wC2GmrMf8dtrTZs
         lCIg==
X-Gm-Message-State: APuU4Z8n6t+dxzUG71zrHsUsLW5fk1PzSQeJGWhRqdPIh+wwDdUEUOb7
	iYLRwQU7tXP6Vy++U2GNRv52NfDTTfYPJ4fmEXXR7es9PJGR022jKYG62WVNpw==
X-Gm-Gg: AZFdTZc4O6fFSEm0mbUkrSDIMzPQMuRqcrSgiNZFHdJlsYJi9MtqJ1z6ofoWk8285ou
	ePFU4vlIgXkQcUEopx6gCbXmtT6bD+GmPe4tTJFgd6Qzb/Rl2vblzDxGcT0rJiZcihLWO/OF4uv
	v96cMuTvWDwj1UpTjgcWBHDHhpdp3dsTNe9QQ/FoJxvv+IIh4cdOl7FTC5WkBpXOVrfAONtaDCa
	CQCP17SyojJFBOUwN/cOzo6Hxpj4/zG4evmcyLCwxkCr/uYHq4RVnMSTjjQnuPOvlmm3MbmrADQ
	0nMbcOqhRuryHUsE//loINhd9AwcC6qPBS2mEgIl06YxziYAS5TPnVqfUAjA/qDv1Wc7R/CW/p8
	yLZwX9eyW3gR0VFqX4wffWm88eleByjGM3gN3FUdtXnfzTLb7YaJdrnY4wWfUomwHEMzJaF5b3K
	SI5HW6V2NbrmFeoU7Htpd5bKlHW49ZwT/5Ec2XzxnyJRaqTdjn+wGLl0YBOdFObTBRhwud6j9Fe
	p635ZTs4NIpdk2ad2QqF30Q0TZp4ntlBtJLibab5WIJ14M7TwhlR9Yeo12Szfpn+UR3HyKvvawL
	urCHNBZZ1poiWEfsgZigKGTzz6FJ9Cc755Ck2tJK/+7ABWinBjDka5CtrTbOcQDDfg==
X-Received: by 2002:a05:600c:19d4:b0:4a4:3a2d:15da with SMTP id 5b1f17b1804b1-4bc27a0d8e5mr8460545e9.15.1796933720275;
        Thu, 10 Dec 2026 12:15:20 -0800 (PST)
Return-Path: <alex.kanavin@gmail.com>
Received: from Zen2.lab.linutronix.de. (drugstore.linutronix.de. [80.153.143.164])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc27d31477sm8408145e9.1.2026.12.10.12.15.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 12:15:19 -0800 (PST)
From: Alexander Kanavin <alex.kanavin@gmail.com>
To: openembedded-core@lists.openembedded.org
Cc: Alexander Kanavin <alex@linutronix.de>
Subject: [PATCH 01/25] gawk: upgrade 5.4.1 -> 5.4.2
Date: Thu, 10 Dec 2026 21:14:51 +0100
Message-ID: <20261210201515.809939-1-alex.kanavin@gmail.com>
X-Mailer: git-send-email 2.47.3
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 10 Dec 2026 20:15:23 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252559
Content-Type: text/plain; charset="utf-8"

From: Alexander Kanavin <alex@linutronix.de>

Install an additional file for ptest and disable more ptests.

Changelog:

Remove memory status from arrdbg.ok* results. The numbers
will vary.

Clean up running tests from a different build directory.

Refactor use of checkmany.sh in order to be able to add
z/OS tests.

Move the *-mpfr.ok files to be *.ok-mpfr so that checkmany.sh
can be used with them.  Or at least as much as possible.

Simplify handling tests with multiple OK files.

Signed-off-by: Alexander Kanavin <alex@linutronix.de>
---
 ...ure.ac-re-enable-disabled-printf-features.patch |  8 ++++----
 ...d-undefined-behavior-converting-out-of-ra.patch | 13 +++++--------
 .../gawk/{gawk_5.4.1.bb => gawk_5.4.2.bb}          | 14 ++++++++++----
 3 files changed, 19 insertions(+), 16 deletions(-)
 rename meta/recipes-extended/gawk/{gawk_5.4.1.bb => gawk_5.4.2.bb} (87%)

diff --git a/meta/recipes-extended/gawk/gawk/0001-configure.ac-re-enable-disabled-printf-features.patch b/meta/recipes-extended/gawk/gawk/0001-configure.ac-re-enable-disabled-printf-features.patch
index 882edca1122..697b78499ad 100644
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
index 1a6f4fa3692..9b34518155a 100644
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
similarity index 87%
rename from meta/recipes-extended/gawk/gawk_5.4.1.bb
rename to meta/recipes-extended/gawk/gawk_5.4.2.bb
index d1a5114a4d4..d3e414412be 100644
--- a/meta/recipes-extended/gawk/gawk_5.4.1.bb
+++ b/meta/recipes-extended/gawk/gawk_5.4.2.bb
@@ -31,7 +31,7 @@ SRC_URI = "${GNU_MIRROR}/gawk/gawk-${PV}.tar.xz \
            file://0002-printf-Avoid-undefined-behavior-converting-out-of-ra.patch \
            "
 
-SRC_URI[sha256sum] = "07f6f7342b7febe4313fc2c2542ad93d64fe20ad8717200109f105a826f5fd37"
+SRC_URI[sha256sum] = "b95e4909533b5f988c6b5e5539b3b3ddf76e7d7df02ca2e5b5b7d6f62db78e6a"
 
 inherit autotools gettext texinfo update-alternatives
 
@@ -67,7 +67,7 @@ do_install_ptest() {
 	ln -s ${bindir}/gawk ${D}${PTEST_PATH}/gawk
 	# The list of tests is all targets in Maketests, apart from the dummy Gt-dummy
 	TESTS=$(awk -F: '$1 == "Gt-dummy" { next } /[[:alnum:]]+:$/ { print $1 }' ${S}/test/Maketests)
-	for i in $TESTS Maketests inclib.awk; do
+	for i in $TESTS Maketests inclib.awk checkmany.sh; do
 		cp ${S}/test/$i* ${D}${PTEST_PATH}/test
 	done
 	sed -i \
@@ -92,7 +92,11 @@ do_install_ptest() {
 	# Reported upstream: https://lists.gnu.org/archive/html/bug-gawk/2021-02/msg00005.html
 	rm -f ${D}${PTEST_PATH}/test/clos1way2.*
 	rm -f ${D}${PTEST_PATH}/test/clos1way6.*
-	for t in time timeout randtest clos1way2 clos1way6; do
+	# Requires an old 8 bit greek locale with euro sign, which does exist (in glibc only), but
+	# even in glibc its name is not matching what upstream uses or Debian generates
+	# (so easier to just disable).
+	rm -f ${D}${PTEST_PATH}/test/greek-8bit.*
+	for t in time timeout randtest clos1way2 clos1way6 greek-8bit; do
 		echo $t >> ${D}${PTEST_PATH}/test/skipped.txt
 	done
 }
@@ -105,7 +109,9 @@ do_install_ptest:append:libc-musl() {
 	# The below two need LANG=C inside the make rule for musl
 	rm -f ${D}${PTEST_PATH}/test/rebt8b1.*
 	rm -f ${D}${PTEST_PATH}/test/regx8bit.*
-	for t in backsmalls1 commas rebt8b1 regx8bit; do
+	# Needs en_US.UTF-8 but then does not work with musl
+	rm -f ${D}${PTEST_PATH}/test/case-check.*
+	for t in backsmalls1 commas rebt8b1 regx8bit case-check; do
 		echo $t >> ${D}${PTEST_PATH}/test/skipped.txt
 	done
 }
-- 
2.47.3

