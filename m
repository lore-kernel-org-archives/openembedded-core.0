Received: from a27-193.smtp-out.us-west-2.amazonses.com (a27-193.smtp-out.us-west-2.amazonses.com [54.240.27.193])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.5355.1797404084382778742
 for <openembedded-core@lists.openembedded.org>;
 Tue, 15 Dec 2026 22:54:45 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@yoctoproject.org header.s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky header.b=NIusczL6;
 dkim=pass header.i=@amazonses.com header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=Frfg/d/K;
 spf=pass (domain: us-west-2.amazonses.com, ip: 54.240.27.193, mailfrom: 010101a27da1c98d-715e55cf-4a0e-4e4a-ac4c-88cbef4c1649-000000@us-west-2.amazonses.com)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky; d=yoctoproject.org;
	t=1797404084;
	h=Content-Type:MIME-Version:From:To:Subject:Message-Id:Date;
	bh=wAQjr6K2MAlBBRBCcwPMGeu7tFIRuXJhHGNXY7pT3ms=;
	b=NIusczL6zgPe8CIkWEuO1Svyk7lbrRXtyBoQWVE53eiRB/YJxJ5gollRo/w9rn1W
	QaogG1f3S8GRHSxjVVWtPyzgMXCqKmXDfH4t6YRmdDdTN7m7tuooAU+oMmcsF8CbX9F
	tDi2K2Aslwe1SIUvgYkG8RIO95D/sxRaoMu/UGGA=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1797404084;
	h=Content-Type:MIME-Version:From:To:Subject:Message-Id:Date:Feedback-ID;
	bh=wAQjr6K2MAlBBRBCcwPMGeu7tFIRuXJhHGNXY7pT3ms=;
	b=Frfg/d/KDV/evyVYD+g3wOCTeTjiXnD9lcNDC5ojCrWK62ZbAd6RCAZkPhkkAEex
	FYTNVEtjOsTOL5OSfkeLC7reFaxcdY+zsq1rGXo5ufeyCM7EiDQX9FE0WLEqwRDULow
	MMVzpFTLquJ47xe51wqn9H80HdulCspA5LBhzdPk=
Content-Type: multipart/mixed; boundary="===============0964744735204908230=="
MIME-Version: 1.0
From: auh@yoctoproject.org
To: openembedded-core@lists.openembedded.org
Subject: [AUH] libpcre2: upgrading to 10.50 SUCCEEDED
Message-ID: <010101a27da1c98d-715e55cf-4a0e-4e4a-ac4c-88cbef4c1649-000000@us-west-2.amazonses.com>
Date: Wed, 16 Dec 2026 06:54:44 +0000
Feedback-ID: ::1.us-west-2.9np3MYPs3fEaOBysGKSlUD4KtcmPijcmS9Az2Hwf7iQ=:AmazonSES
X-SES-Outgoing: 2026.12.16-54.240.27.193
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 16 Dec 2026 06:54:53 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253058

--===============0964744735204908230==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Hello,

this email is a notification from the Auto Upgrade Helper
that the automatic attempt to upgrade the recipe(s) *libpcre2* to *10.50* has Succeeded.

Next steps:
    - apply the patch: git am 0001-libpcre2-upgrade-10.49-10.50.patch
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
From 7d7a7de2de2457b544691b77ab8ccffcc8ddad59 Mon Sep 17 00:00:00 2001
From: Upgrade Helper <auh@yoctoproject.org>
Date: Wed, 16 Dec 2026 06:54:34 +0000
Subject: [PATCH] libpcre2: upgrade 10.49 -> 10.50

Version 10.50 14-December-2026
------------------------------

1. (#963) pcre2_pattern_convert() with PCRE2_CONVERT_GLOB_NO_WILD_SEPARATOR
could insert a stray character into the conversion of a negated glob class, so
that the converted pattern also excluded an extra character.

2. (#955) The CMake option PCRE2_SUPPORT_JIT now accepts AUTO, and new options
PCRE2_FUZZ_SUPPORT and PCRE2_DIFF_FUZZ_SUPPORT have been added for parity with
Autotools.

3. (#965, #969) pcre2test's #load command now reports an error for a truncated
size header, or a size greater than 1 GiB.

4. (#966) Fixed an out-of-bounds write in pcre2test's pattern expansion.

5. (#973) Added an alternative expected output so that the French locale test
passes on Solaris.

6. (#972) Fixed a heap over-read in pcre2test when retrieving captured
substrings.

7. (#979) Updated the bundled SLJIT, fixing JIT issues on MIPS (R6 and FR
mode) and LoongArch.

8. (#652, #971) The Windows RunTest.bat and RunGrepTest.bat scripts have been
replaced by RunTest.py and RunGrepTest.py, so running the tests on Windows now
requires Python. pcre2grep has a new --lf option to write LF line endings to
standard output on Windows.

9. (#980) In the 16-bit and 32-bit libraries, the JIT could miss matches for
patterns starting with a negated character class that does not exclude \xff,
because the start-of-match scan skipped characters with values above 255.

10. (#921) Added JIT support for DEC Alpha, including accelerated scanning for a
first character, a character pair, and a leading character class.

11. (#941) On x86-64 (other than Win64), the JIT now uses SSE2 or AVX2 to scan
for a leading character class of up to four ranges.

12. (#977) Added eight new functions for reading back values from compile and
match contexts: pcre2_get_bsr(), pcre2_get_depth_limit(),
pcre2_get_heap_limit(), pcre2_get_match_limit(), pcre2_get_max_pattern_length(),
pcre2_get_newline(), pcre2_get_offset_limit(), and
pcre2_get_parens_nest_limit().

13. (f79f77f4, 4f7966bc, 2af4b832, 36fa06ac) The documentation sources are now
AsciiDoc files (doc/*.adoc), from which the HTML, plain text, and man page
versions are generated using Asciidoctor. The installed man pages are now taken
from doc/man. The HTML documentation has been restyled, and its stylesheet and
images are installed alongside it.

14. (#989) The build systems now detect C11 and <stdatomic.h> and use them if
available; C99 remains the minimum requirement. Autoconf 2.71 or later is now
required for clients needing to regenerate the configure script.

15. (#976, #998) With PCRE2_AUTO_CALLOUT, an automatic callout is no longer
added at the end of the pattern when it immediately follows an explicit callout.

16. (#992, #997) pcre2_substitute() now permits a NULL output buffer with a zero
length (for example, when finding the required length), avoiding undefined
behaviour, and returns PCRE2_ERROR_NULL for a NULL buffer with a non-zero
length. A new pcre2test modifier, null_substitute_buffer, tests this.

17. (#999) CMake builds now define HAVE_REALPATH, enabling pcre2grep's
protection against symbolic link loops.

18. (#1001) In static library builds, public symbols now have hidden visibility,
so they are not re-exported from shared libraries that link PCRE2 statically.
Shared library builds are unchanged.

19. (#1002) Added pcre2_get_subject(), which returns the subject pointer that
was passed to the matcher, or the match data's own copy of the subject when
PCRE2_COPY_MATCHED_SUBJECT was used.

20. (#1013) RunGrepTest and RunGrepTest.py now find echo on PATH for the callout
tests, instead of assuming /bin/echo (for example on NixOS).

21. (#1023) Updated the bundled SLJIT. JIT stacks now have guard pages, and JIT
stack allocation fails if the guard pages cannot be set up.

22. (#1020) pcre2grep now tracks file positions using 64-bit integers, so that
the offsets reported for files larger than 2 GiB are correct.

23. (#1009, #1022) regexec() no longer truncates the subject length or match
offsets to int; offsets that do not fit in regoff_t are reported as -1.
regcomp() and regexec() now return REG_INVARG for NULL arguments and for invalid
REG_STARTEND or REG_PEND ranges, and regfree() accepts NULL.

24. (#1010) pcre2_substitute() now returns PCRE2_ERROR_NULL if the code or
blength argument is NULL, and PCRE2_ERROR_BADMAGIC or PCRE2_ERROR_BADMODE for an
invalid compiled pattern or one compiled for a different code unit width.

25. (4b957eea) The message for PCRE2_ERROR_NULL is now "NULL argument passed",
because the error is not only returned for NULL arguments with a non-zero
length.

26. (#1018) pcre2_serialize_encode() now sets its output arguments to NULL and
zero when it fails, and returns PCRE2_ERROR_NOMEMORY if the serialized size
would overflow. pcre2_pattern_info() with a NULL "where" argument now returns
PCRE2_ERROR_BADOPTION for an unknown request instead of a size.

27. (#1019) pcre2_jit_compile() now returns PCRE2_ERROR_BADMAGI

[Changelog truncated as it exceeds 5000 characters;
the full changelog can be found in an attachment to the AUH email]
---
 .../libpcre/{libpcre2_10.49.bb => libpcre2_10.50.bb}            | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta/recipes-support/libpcre/{libpcre2_10.49.bb => libpcre2_10.50.bb} (96%)

diff --git a/meta/recipes-support/libpcre/libpcre2_10.49.bb b/meta/recipes-support/libpcre/libpcre2_10.50.bb
similarity index 96%
rename from meta/recipes-support/libpcre/libpcre2_10.49.bb
rename to meta/recipes-support/libpcre/libpcre2_10.50.bb
index d39a06880f..44d8558e78 100644
--- a/meta/recipes-support/libpcre/libpcre2_10.49.bb
+++ b/meta/recipes-support/libpcre/libpcre2_10.50.bb
@@ -19,7 +19,7 @@ SRC_URI = "${GITHUB_BASE_URI}/download/pcre2-${PV}/pcre2-${PV}.tar.bz2 \
 GITHUB_BASE_URI = "https://github.com/PCRE2Project/pcre2/releases"
 UPSTREAM_CHECK_REGEX = "releases/tag/pcre2-(?P<pver>\d+(\.\d+)+)$"
 
-SRC_URI[sha256sum] = "53c156e1ba416a20da8e65395daa132da0d80e76910424caca3fcdae7831d384"
+SRC_URI[sha256sum] = "7fab184d17d8f24f52deb4eb3782af7484541913cbc75295c5d292b1cf9e1a1d"
 
 CVE_PRODUCT = "pcre2"
 
-- 
2.47.1


--===============0964744735204908230==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff-full.txt"

packages/x86-64-v3-poky-linux/libpcre2: SRC_URI changed from "https://github.com/PCRE2Project/pcre2/releases/download/pcre2-10.49/pcre2-10.49.tar.bz2 file://run-ptest" to "https://github.com/PCRE2Project/pcre2/releases/download/pcre2-10.50/pcre2-10.50.tar.bz2 file://run-ptest"
packages/x86-64-v3-poky-linux/libpcre2: PV changed from "10.49" to "10.50"
packages/x86-64-v3-poky-linux/libpcre2: PKGV changed from 10.49 [default] to 10.50 [default]
packages/x86-64-v3-poky-linux/libpcre2/libpcre2-16: PV changed from "10.49" to "10.50"
packages/x86-64-v3-poky-linux/libpcre2/libpcre2-16: PKGV changed from 10.49 [default] to 10.50 [default]
packages/x86-64-v3-poky-linux/libpcre2/libpcre2-16: FILELIST: removed "/usr/lib/libpcre2-16.so.0.16.1", added "/usr/lib/libpcre2-16.so.0.17.0"
packages/x86-64-v3-poky-linux/libpcre2/libpcre2-16: PKGSIZE changed from 411973 to 416069 (+1%)
packages/x86-64-v3-poky-linux/libpcre2/libpcre2-32: PV changed from "10.49" to "10.50"
packages/x86-64-v3-poky-linux/libpcre2/libpcre2-32: PKGV changed from 10.49 [default] to 10.50 [default]
packages/x86-64-v3-poky-linux/libpcre2/libpcre2-32: FILELIST: removed "/usr/lib/libpcre2-32.so.0.16.1", added "/usr/lib/libpcre2-32.so.0.17.0"
packages/x86-64-v3-poky-linux/libpcre2/libpcre2-32: PKGSIZE changed from 395589 to 403781 (+2%)
packages/x86-64-v3-poky-linux/libpcre2/libpcre2-dbg: PV changed from "10.49" to "10.50"
packages/x86-64-v3-poky-linux/libpcre2/libpcre2-dbg: PKGV changed from 10.49 [default] to 10.50 [default]
packages/x86-64-v3-poky-linux/libpcre2/libpcre2-dbg: FILELIST: removed "/usr/lib/.debug/libpcre2-16.so.0.16.1 /usr/lib/.debug/libpcre2-8.so.0.16.1 /usr/lib/.debug/libpcre2-posix.so.3.0.9 /usr/lib/.debug/libpcre2-32.so.0.16.1", added "/usr/lib/.debug/libpcre2-8.so.0.17.0 /usr/lib/.debug/libpcre2-16.so.0.17.0 /usr/lib/.debug/libpcre2-posix.so.3.0.10 /usr/lib/.debug/libpcre2-32.so.0.17.0"
packages/x86-64-v3-poky-linux/libpcre2/libpcre2-dbg: PKGSIZE changed from 4418552 to 4549520 (+3%)
packages/x86-64-v3-poky-linux/libpcre2/libpcre2-dev: PV changed from "10.49" to "10.50"
packages/x86-64-v3-poky-linux/libpcre2/libpcre2-dev: PKGV changed from 10.49 [default] to 10.50 [default]
packages/x86-64-v3-poky-linux/libpcre2/libpcre2-dev: PKGSIZE changed from 60916 to 81319 (+33%)
packages/x86-64-v3-poky-linux/libpcre2/libpcre2-doc: PV changed from "10.49" to "10.50"
packages/x86-64-v3-poky-linux/libpcre2/libpcre2-doc: PKGV changed from 10.49 [default] to 10.50 [default]
packages/x86-64-v3-poky-linux/libpcre2/libpcre2-doc: FILELIST: removed "/usr/share/doc/pcre2/COPYING /usr/share/doc/pcre2/README", added "/usr/share/man/man3/pcre2_get_offset_limit.3 /usr/share/man/man3/pcre2_get_match_limit.3 /usr/share/doc/pcre2/html/images/pcre2-header-dark.svg /usr/share/doc/pcre2/html/pcre2_get_offset_limit.html /usr/share/doc/pcre2/html/pcre2_get_newline.html /usr/share/doc/pcre2/html/images/pcre2-hero-dark-hover.svg /usr/share/doc/pcre2/html/images/pcre2-hero-light.svg /usr/share/doc/pcre2/html/pcre2_get_heap_limit.html /usr/share/man/man3/pcre2_get_heap_limit.3 /usr/share/man/man3/pcre2_get_bsr.3 /usr/share/doc/pcre2/html/pcre2_get_depth_limit.html /usr/share/doc/pcre2/html/pcre2_get_match_limit.html /usr/share/doc/pcre2/README.md /usr/share/doc/pcre2/html/images/pcre2-hero-dark.svg /usr/share/doc/pcre2/html/images/pcre2-hero-light-hover.svg /usr/share/doc/pcre2/html/pcre2_get_bsr.html /usr/share/doc/pcre2/html/pcre2_get_max_pattern_length.html /usr/share/doc
 /pcre2/html/pcre2_get_subject.html /usr/share/doc/pcre2/html/pcre2_get_parens_nest_limit.html /usr/share/doc/pcre2/html/images/pcre2-header-light.svg /usr/share/doc/pcre2/html/css/document.css /usr/share/man/man3/pcre2_get_depth_limit.3 /usr/share/man/man3/pcre2_get_parens_nest_limit.3 /usr/share/man/man3/pcre2_get_subject.3 /usr/share/man/man3/pcre2_get_max_pattern_length.3 /usr/share/man/man3/pcre2_get_newline.3 /usr/share/doc/pcre2/html/css/standalone.css"
packages/x86-64-v3-poky-linux/libpcre2/libpcre2-doc: PKGSIZE changed from 2867518 to 4211745 (+47%)
packages/x86-64-v3-poky-linux/libpcre2/libpcre2-locale: PV changed from "10.49" to "10.50"
packages/x86-64-v3-poky-linux/libpcre2/libpcre2-locale: PKGV changed from 10.49 [default] to 10.50 [default]
packages/x86-64-v3-poky-linux/libpcre2/libpcre2-ptest: PV changed from "10.49" to "10.50"
packages/x86-64-v3-poky-linux/libpcre2/libpcre2-ptest: PKGV changed from 10.49 [default] to 10.50 [default]
packages/x86-64-v3-poky-linux/libpcre2/libpcre2-ptest: FILELIST: removed "/usr/lib/libpcre2/ptest/testdata/wintestoutput3 /usr/lib/libpcre2/ptest/testdata/wintestinput3", added "/usr/lib/libpcre2/ptest/testdata/testoutput3G /usr/lib/libpcre2/ptest/testdata/testoutput3F /usr/lib/libpcre2/ptest/testdata/testoutput3E /usr/lib/libpcre2/ptest/testdata/testoutput3D /usr/lib/libpcre2/ptest/testdata/testoutput3C"
packages/x86-64-v3-poky-linux/libpcre2/libpcre2-ptest: PKGSIZE changed from 3422091 to 3615978 (+6%)
packages/x86-64-v3-poky-linux/libpcre2/libpcre2-src: PV changed from "10.49" to "10.50"
packages/x86-64-v3-poky-linux/libpcre2/libpcre2-src: PKGV changed from 10.49 [default] to 10.50 [default]
packages/x86-64-v3-poky-linux/libpcre2/libpcre2-src: FILELIST: directory renamed /usr/src/debug/libpcre2/10.49/src -> /usr/src/debug/libpcre2/10.50/src
packages/x86-64-v3-poky-linux/libpcre2/libpcre2-src: PKGSIZE changed from 2926731 to 3162027 (+8%)
packages/x86-64-v3-poky-linux/libpcre2/libpcre2-staticdev: PV changed from "10.49" to "10.50"
packages/x86-64-v3-poky-linux/libpcre2/libpcre2-staticdev: PKGV changed from 10.49 [default] to 10.50 [default]
packages/x86-64-v3-poky-linux/libpcre2/libpcre2: PV changed from "10.49" to "10.50"
packages/x86-64-v3-poky-linux/libpcre2/libpcre2: PKGV changed from 10.49 [default] to 10.50 [default]
packages/x86-64-v3-poky-linux/libpcre2/libpcre2: FILELIST: removed "/usr/lib/libpcre2-8.so.0.16.1 /usr/lib/libpcre2-posix.so.3.0.9", added "/usr/lib/libpcre2-posix.so.3.0.10 /usr/lib/libpcre2-8.so.0.17.0"
packages/x86-64-v3-poky-linux/libpcre2/libpcre2: PKGSIZE changed from 467347 to 446868 (-4%)
packages/x86-64-v3-poky-linux/libpcre2/pcre2grep-doc: PV changed from "10.49" to "10.50"
packages/x86-64-v3-poky-linux/libpcre2/pcre2grep-doc: PKGV changed from 10.49 [default] to 10.50 [default]
packages/x86-64-v3-poky-linux/libpcre2/pcre2grep-doc: PKGSIZE changed from 53290 to 57956 (+9%)
packages/x86-64-v3-poky-linux/libpcre2/pcre2grep: PV changed from "10.49" to "10.50"
packages/x86-64-v3-poky-linux/libpcre2/pcre2grep: PKGV changed from 10.49 [default] to 10.50 [default]
packages/x86-64-v3-poky-linux/libpcre2/pcre2grep: PKGSIZE changed from 57832 to 57872 (+0%)
packages/x86-64-v3-poky-linux/libpcre2/pcre2test-doc: PV changed from "10.49" to "10.50"
packages/x86-64-v3-poky-linux/libpcre2/pcre2test-doc: PKGV changed from 10.49 [default] to 10.50 [default]
packages/x86-64-v3-poky-linux/libpcre2/pcre2test-doc: PKGSIZE changed from 97354 to 104814 (+8%)
packages/x86-64-v3-poky-linux/libpcre2/pcre2test: PV changed from "10.49" to "10.50"
packages/x86-64-v3-poky-linux/libpcre2/pcre2test: PKGV changed from 10.49 [default] to 10.50 [default]
packages/x86-64-v3-poky-linux/libpcre2/pcre2test: PKGSIZE changed from 296944 to 325640 (+10%)
Changes to packages/x86-64-v3-poky-linux/libpcre2 (sysroot):
  /usr/lib/libpcre2-16.so.0 changed symlink target from libpcre2-16.so.0.16.1 to libpcre2-16.so.0.17.0
  /usr/lib/libpcre2-16.so changed symlink target from libpcre2-16.so.0.16.1 to libpcre2-16.so.0.17.0
  /usr/lib/libpcre2-32.so.0 changed symlink target from libpcre2-32.so.0.16.1 to libpcre2-32.so.0.17.0
  /usr/lib/libpcre2-32.so changed symlink target from libpcre2-32.so.0.16.1 to libpcre2-32.so.0.17.0
  /usr/lib/libpcre2-8.so.0 changed symlink target from libpcre2-8.so.0.16.1 to libpcre2-8.so.0.17.0
  /usr/lib/libpcre2-8.so changed symlink target from libpcre2-8.so.0.16.1 to libpcre2-8.so.0.17.0
  /usr/lib/libpcre2-posix.so.3 changed symlink target from libpcre2-posix.so.3.0.9 to libpcre2-posix.so.3.0.10
  /usr/lib/libpcre2-posix.so changed symlink target from libpcre2-posix.so.3.0.9 to libpcre2-posix.so.3.0.10
  /usr/lib/libpcre2-8.so.0.16.1 moved to /usr/lib/libpcre2-8.so.0.17.0
  /usr/lib/libpcre2-16.so.0.17.0 was added
  /usr/lib/libpcre2-32.so.0.17.0 was added
  /usr/lib/libpcre2-posix.so.3.0.10 was added
  /usr/lib/libpcre2-16.so.0.16.1 was removed
  /usr/lib/libpcre2-32.so.0.16.1 was removed
  /usr/lib/libpcre2-posix.so.3.0.9 was removed
Changes to packages/x86_64-linux/elfutils-native (sysroot):
  /usr/bin/eu-stackprof was added
Changes to packages/x86_64-linux/libpcre2-native (sysroot):
  /usr/lib/libpcre2-16.so.0 changed symlink target from libpcre2-16.so.0.16.1 to libpcre2-16.so.0.17.0
  /usr/lib/libpcre2-16.so changed symlink target from libpcre2-16.so.0.16.1 to libpcre2-16.so.0.17.0
  /usr/lib/libpcre2-32.so.0 changed symlink target from libpcre2-32.so.0.16.1 to libpcre2-32.so.0.17.0
  /usr/lib/libpcre2-32.so changed symlink target from libpcre2-32.so.0.16.1 to libpcre2-32.so.0.17.0
  /usr/lib/libpcre2-8.so.0 changed symlink target from libpcre2-8.so.0.16.1 to libpcre2-8.so.0.17.0
  /usr/lib/libpcre2-8.so changed symlink target from libpcre2-8.so.0.16.1 to libpcre2-8.so.0.17.0
  /usr/lib/libpcre2-posix.so.3 changed symlink target from libpcre2-posix.so.3.0.9 to libpcre2-posix.so.3.0.10
  /usr/lib/libpcre2-posix.so changed symlink target from libpcre2-posix.so.3.0.9 to libpcre2-posix.so.3.0.10
  /usr/lib/libpcre2-8.so.0.16.1 moved to /usr/lib/libpcre2-8.so.0.17.0
  /usr/lib/libpcre2-16.so.0.17.0 was added
  /usr/lib/libpcre2-32.so.0.17.0 was added
  /usr/lib/libpcre2-posix.so.3.0.10 was added
  /usr/lib/libpcre2-16.so.0.16.1 was removed
  /usr/lib/libpcre2-32.so.0.16.1 was removed
  /usr/lib/libpcre2-posix.so.3.0.9 was removed

--===============0964744735204908230==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="libpcre2-changelog.txt"

Version 10.50 14-December-2026
------------------------------

1. (#963) pcre2_pattern_convert() with PCRE2_CONVERT_GLOB_NO_WILD_SEPARATOR
could insert a stray character into the conversion of a negated glob class, so
that the converted pattern also excluded an extra character.

2. (#955) The CMake option PCRE2_SUPPORT_JIT now accepts AUTO, and new options
PCRE2_FUZZ_SUPPORT and PCRE2_DIFF_FUZZ_SUPPORT have been added for parity with
Autotools.

3. (#965, #969) pcre2test's #load command now reports an error for a truncated
size header, or a size greater than 1 GiB.

4. (#966) Fixed an out-of-bounds write in pcre2test's pattern expansion.

5. (#973) Added an alternative expected output so that the French locale test
passes on Solaris.

6. (#972) Fixed a heap over-read in pcre2test when retrieving captured
substrings.

7. (#979) Updated the bundled SLJIT, fixing JIT issues on MIPS (R6 and FR
mode) and LoongArch.

8. (#652, #971) The Windows RunTest.bat and RunGrepTest.bat scripts have been
replaced by RunTest.py and RunGrepTest.py, so running the tests on Windows now
requires Python. pcre2grep has a new --lf option to write LF line endings to
standard output on Windows.

9. (#980) In the 16-bit and 32-bit libraries, the JIT could miss matches for
patterns starting with a negated character class that does not exclude \xff,
because the start-of-match scan skipped characters with values above 255.

10. (#921) Added JIT support for DEC Alpha, including accelerated scanning for a
first character, a character pair, and a leading character class.

11. (#941) On x86-64 (other than Win64), the JIT now uses SSE2 or AVX2 to scan
for a leading character class of up to four ranges.

12. (#977) Added eight new functions for reading back values from compile and
match contexts: pcre2_get_bsr(), pcre2_get_depth_limit(),
pcre2_get_heap_limit(), pcre2_get_match_limit(), pcre2_get_max_pattern_length(),
pcre2_get_newline(), pcre2_get_offset_limit(), and
pcre2_get_parens_nest_limit().

13. (f79f77f4, 4f7966bc, 2af4b832, 36fa06ac) The documentation sources are now
AsciiDoc files (doc/*.adoc), from which the HTML, plain text, and man page
versions are generated using Asciidoctor. The installed man pages are now taken
from doc/man. The HTML documentation has been restyled, and its stylesheet and
images are installed alongside it.

14. (#989) The build systems now detect C11 and <stdatomic.h> and use them if
available; C99 remains the minimum requirement. Autoconf 2.71 or later is now
required for clients needing to regenerate the configure script.

15. (#976, #998) With PCRE2_AUTO_CALLOUT, an automatic callout is no longer
added at the end of the pattern when it immediately follows an explicit callout.

16. (#992, #997) pcre2_substitute() now permits a NULL output buffer with a zero
length (for example, when finding the required length), avoiding undefined
behaviour, and returns PCRE2_ERROR_NULL for a NULL buffer with a non-zero
length. A new pcre2test modifier, null_substitute_buffer, tests this.

17. (#999) CMake builds now define HAVE_REALPATH, enabling pcre2grep's
protection against symbolic link loops.

18. (#1001) In static library builds, public symbols now have hidden visibility,
so they are not re-exported from shared libraries that link PCRE2 statically.
Shared library builds are unchanged.

19. (#1002) Added pcre2_get_subject(), which returns the subject pointer that
was passed to the matcher, or the match data's own copy of the subject when
PCRE2_COPY_MATCHED_SUBJECT was used.

20. (#1013) RunGrepTest and RunGrepTest.py now find echo on PATH for the callout
tests, instead of assuming /bin/echo (for example on NixOS).

21. (#1023) Updated the bundled SLJIT. JIT stacks now have guard pages, and JIT
stack allocation fails if the guard pages cannot be set up.

22. (#1020) pcre2grep now tracks file positions using 64-bit integers, so that
the offsets reported for files larger than 2 GiB are correct.

23. (#1009, #1022) regexec() no longer truncates the subject length or match
offsets to int; offsets that do not fit in regoff_t are reported as -1.
regcomp() and regexec() now return REG_INVARG for NULL arguments and for invalid
REG_STARTEND or REG_PEND ranges, and regfree() accepts NULL.

24. (#1010) pcre2_substitute() now returns PCRE2_ERROR_NULL if the code or
blength argument is NULL, and PCRE2_ERROR_BADMAGIC or PCRE2_ERROR_BADMODE for an
invalid compiled pattern or one compiled for a different code unit width.

25. (4b957eea) The message for PCRE2_ERROR_NULL is now "NULL argument passed",
because the error is not only returned for NULL arguments with a non-zero
length.

26. (#1018) pcre2_serialize_encode() now sets its output arguments to NULL and
zero when it fails, and returns PCRE2_ERROR_NOMEMORY if the serialized size
would overflow. pcre2_pattern_info() with a NULL "where" argument now returns
PCRE2_ERROR_BADOPTION for an unknown request instead of a size.

27. (#1019) pcre2_jit_compile() now returns PCRE2_ERROR_BADMAGIC or
PCRE2_ERROR_BADMODE for an invalid compiled pattern or a different code unit
width; pcre2_callout_enumerate() returns PCRE2_ERROR_NULL for a NULL callback;
and pcre2_maketables_free() does nothing when passed NULL.

28. (#1017) The context copy functions pcre2_general_context_copy(),
pcre2_compile_context_copy(), pcre2_match_context_copy(), and
pcre2_convert_context_copy() now return NULL when passed NULL.

29. (#991, #1028) build.zig now supports Zig 0.17 as well as 0.16.

30. (#1027) regcomp() and regexec() now return REG_INVARG for unknown flags, and
more match failures are mapped to POSIX error codes. regexec() now handles
successful matches correctly when not all captures fit in the pmatch vector.
regerror() now reports large error offsets in full, and no longer reads an unset
byte when truncating a message in EBCDIC builds. In EBCDIC builds, the POSIX
library's internal tables are now namespaced, avoiding clashes when linking
statically.

31. (96c584c0) pcre2_get_error_message() now returns a "no error" message for an
error code of zero, and checks the error code before the buffer length. Two
error messages were corrected.

32. (14365ab0) pcre2grep now exits cleanly if an initial memory allocation
fails.

33. (d1860dd4) pcre2_pattern_convert() now escapes a ^ that appears as a literal
character in a glob bracket expression, so it cannot be misread in the converted
pattern. pcre2_set_glob_escape() now accepts only ASCII punctuation (or its
EBCDIC equivalent) other than the glob metacharacters ! * - : ? [ ] ^, and
rejects other characters with PCRE2_ERROR_BADDATA.

34. (509c2285) pcre2_compile() now initializes the alignment padding after the
name table, so that every byte of a compiled pattern is defined, for example
when it is serialized.

35. (c4f7b7a0) pcre2_serialize_decode() and
pcre2_serialize_get_number_of_codes() no longer assume that the serialized data
is suitably aligned.

36. (771550a1) pcre2_serialize_get_number_of_codes() now returns
PCRE2_ERROR_BADSERIALIZEDDATA if the header contains a count that is not
positive.

37. (#1033) Fixed the CMake-generated pkg-config files and pcre2-config script
to use the configured header installation directory and handle absolute header
and library installation directories.

38. (#1031) pcre2_substitute() with PCRE2_SUBSTITUTE_MATCHED freed its internal
copy of the match data using the wrong memory context, so the wrong free
function could be called when separate memory management functions were used.

39. (#1032) pcre2_match() and pcre2_dfa_match() (including JIT matching) now
return the new error PCRE2_ERROR_BADOFFSETLIMITVALUE if the offset limit set by
pcre2_set_offset_limit() is greater than the length of the subject. A limit of
PCRE2_UNSET (no limit) or equal to the subject length is still allowed.

40. (244d241e) The CMake package no longer exports imported targets for
pcre2test and pcre2grep. The programs are still installed.

41. (3b28a01f) In CMake builds, the 16-bit library used the 32-bit library's
Mach-O version settings, and PCRE2_INSTALL_MSVC_PDB installed directories
instead of the PDB files for the 16-bit and 32-bit DLLs.

42. (5f38e63b, 56e0ea38) Pre-release versions in pkg-config files now use a
tilde (for example 10.50~RC1) so that they sort before the final release. The
CMake package version of a pre-release X.Y is now X.(Y-1).99, and a new CMake
variable, PCRE2_VERSION_FULL, gives the full version string.

43. (5ebb40cc) The legacy PCRE2_<COMPONENT>_LIBRARY and PCRE2_LIBRARIES
variables set by the CMake package were empty or NOTFOUND. They are now set
correctly, using the import library for DLLs, and per configuration.

44. (#853, #988) Added a native Meson build (meson.build and meson.options),
including static library naming consistent with CMake.

45. (#1035) Fixed undefined behaviour caused by signed shifts in internal macros
that read multi-unit values. This was mainly visible to tools such as UBSan.

46. (94ab5dd8) Removed the stub COPYING file, which contained no licence text.
The licence is in LICENCE.md.

47. (#1041, #1042) The Zig build has a new build_tests option (default true)
that controls whether pcre2test is built.

48. (5d8c2c56) README and NON-AUTOTOOLS-BUILD are now Markdown files, README.md
and NON-AUTOTOOLS-BUILD.md, and are distributed and installed under those names.

49. (#1034, #1036) Fixed auto-possessification of terminal iterators when the
whole pattern is called recursively, which could prevent valid matches requiring
backtracking after the recursive call.

50. (#1039, #1050) The JIT single-character optimizations could give wrong
results when the pattern contained backtracking control verbs such as (*THEN),
(*PRUNE), or (*SKIP). Those optimizations are no longer applied in such cases.

51. (#1040, #1043) Fixed the start_match field passed to interpreter callouts
after \K resets the start of a match, including restoration on backtracking.

52. (c003a06f, 78caf7e5) CMake fixes for Windows and multi-config generators:
the library names in the generated pkg-config files and pcre2-config script are
now correct; the "-static" suffix is added to static library names only where
they would clash with a DLL's import library, and can be set using the new
PCRE2_STATIC_LIBRARY_POSTFIX option; a user-supplied CMAKE_DEBUG_POSTFIX is
respected; and detection of clang-cl and other MSVC-ABI toolchains has been
improved.

53. (031ed22c) The CMake build no longer leaks an internal macro and
try_compile() result variables into the scope of a parent project that uses
add_subdirectory().

54. (36381681) The Windows resource files pcre2.rc and pcre2posix.rc are now
compiled using CMake's native resource compiler support for all Windows
toolchains, for shared libraries only, and no output is written to the source
directory.

55. (4c7cf47c) The CMake package no longer reports spurious missing components
when the package name is given with different case, for example
find_package(pcre2 COMPONENTS ...).

56. (21d08a3e) The CMake package now gives correct results when
find_package(PCRE2) is used twice in a build tree, reports an error for
conflicting PCRE2_USE_STATIC_LIBS settings, and warns when the requested linkage
is not available.

57. (953f25a0) pcre2-config --libs* now includes the pthread flags where needed,
and exits with a non-zero status when asked for a code unit width that is not
available.

58. (4057ee3f) CMake and Meson builds now report an error if Autotools-generated
src/config.h or src/pcre2.h files are present in the source tree, instead of
deleting them.

59. (de550a9a) Fixed a stray "}" in the Mach-O current_version set by the CMake
build.

60. (4629e78d) Removed the MinGW-only CMake variables NON_STANDARD_LIB_PREFIX
and NON_STANDARD_LIB_SUFFIX. Use the standard CMake variables such as
CMAKE_SHARED_LIBRARY_PREFIX_C instead.

61. (be940c4e) Parent CMake projects can now set more PCRE2 options using normal
variables. PCRE2 uses policy defaults through CMake 3.31 and no longer caches
the ncurses library found for readline.

62. (#1054, #1058, #1075) Fixed JIT possessive repeats of \X when
PCRE2_MATCH_INVALID_UTF is set. Bounded repeats reserved too little local stack
space, and in the 32-bit library unbounded repeats could return a corrupt end
offset.

63. (#1049, #1052) The pcre2_substring_*_byname() functions now return the match
error after a failed match, as the _bynumber() functions do, instead of looking
up the name. The substring functions now return the new error
PCRE2_ERROR_FRESHMATCHDATA when given match data that has never been used for a
match.

64. (#1065) In pcre2_substitute() with PCRE2_SUBSTITUTE_EXTENDED and
PCRE2_SUBSTITUTE_GLOBAL, a \Q that was not closed by \E stayed in effect for the
replacement of the next match, whose text was then copied literally, including
the \Q itself.

65. (#1064) pcre2grep now rejects numeric option values that do not fit the
option's variable, instead of silently wrapping them.

66. (#1071, #1142) Removed the remaining internal support for obsolete five- and
six-byte UTF-8 sequences. The set of accepted UTF-8 strings is unchanged, but
the error code reported for some malformed sequences has changed. In addition,
pcre2grep now recognizes newlines consistently in invalid UTF input, and rejects
surrogate code points in UTF output escapes.

67. (#1008, #1011) In the interpreter, (*ACCEPT) inside a group that is called
as a subroutine from within an assertion now ends only the subroutine call.
Previously this could give wrong results or return an internal error code.

68. (a5da5c7c) The CMake build now sets compile definitions and include
directories per target, avoiding warnings from CMake 4.5.

69. (d8a46959) Added JIT support for big-endian AArch64.

70. (#1045, #1046, #1047, #1062) Fixed (*ACCEPT) inside a group that is called
with a list of capture groups to return. The interpreter could return
PCRE2_ERROR_INTERNAL, the JIT could give wrong results, and the listed groups
could be returned unset. Also, captures set in an assertion that is ended by
(*ACCEPT) inside a called group are now retained for the remainder of the call.

71. (GHSA-rfj8-xwmg-p66r, #1060) Removed a truncating conversion of the frame
size that the JIT saves for atomic groups. In 10.44 to 10.46, JIT matching of an
atomic group containing several thousand capturing groups could truncate this
value, so that backtracking read stale JIT stack slots and could dereference
stale pointers. The truncation was already unreachable from 10.47, as a side
effect of an unrelated change (c1c1b781), so 10.47 to 10.49 are not affected;
this change is hardening for those releases.

72. (24fe6b63) pcre2test now detects overflow in numeric values by checking
errno, so that the largest and smallest values are accepted correctly on
platforms where long is 32 bits.

73. (#1030) The JIT now honours the offset limit when PCRE2_FIRSTLINE is also
set.

74. (#1048, #1082) In the interpreter, the capture count after a recursion that
returns a list of capture groups no longer counts trailing unset groups, which
could give a wrong return code or a spurious zero.

75. (#1081) Negative callout return values are now handled consistently by the
interpreter, JIT, and DFA matchers. PCRE2_ERROR_NOMATCH ends matching with no
match; values less than or equal to the new PCRE2_ERROR_CALLOUT_MAX (-1000) are
returned unchanged; other negative values are reserved and are returned as
PCRE2_ERROR_CALLOUT. Previously some negative values could cause crashes, loops,
or wrong matches.

76. (GHSA-xp6h-2mfg-88g9, #1080) Fixed the JIT frame size computation for some
possessive capturing groups, which could cause memory corruption or a crash
during matching.

77. (GHSA-vr8p-cpfq-gccg, #1088) pcre2_substitute() no longer modifies the
results held in caller-supplied match data. Previously, subsequent substring
calls on that match data could return wrong results or access invalid memory.

78. (daa1429a) pcre2test now allows the copy, get, and getall modifiers to be
used together with replace.

79. (#1091) Fixed the plausibility check of the workspace for pcre2_dfa_match()
with PCRE2_DFA_RESTART, and an overflow when the workspace size exceeds INT_MAX.

80. (#1096, #1098) The Bazel build now sets allow_symlink on copy_file, so a
shell is no longer needed, and bazel_skylib has been updated to 1.9.2.

81. (#1107, #1111, #1114) The JIT could miss matches because a repeat count used
by the first-character scan was not reset after alternations.

82. (#1094) Fixed the callout block passed by pcre2_match() and
pcre2_dfa_match(). subject_length is now always the length passed to the matcher
(it was shorter with PCRE2_MATCH_INVALID_UTF); in pcre2_dfa_match() the first
two ovector entries are unset during callouts; and in the interpreter
capture_last is correct after an assertion whose captures are retained.

83. (#1117) pcre2grep now rejects numeric option values that contain no digits.

84. (#1087) In the 8-bit library with PCRE2_MATCH_INVALID_UTF, the JIT decoded
multibyte characters incorrectly when reading backwards, so that, for example,
\X could miss preceding regional indicators.

85. (6ebe1eea) pcre2_jit_compile() no longer compiles the partial matching modes
for patterns compiled with PCRE2_ENDANCHORED, and pcre2_jit_match() returns
PCRE2_ERROR_JIT_BADOPTION if partial matching is requested for such a pattern.

86. (#1089) The preconditions of the pcre2_jit_match() fast path have been
narrowed and documented. Calls that pcre2_match() would reject, or that pass
options not supported by pcre2_jit_match() (previously documented as ignored),
are undefined and are asserted in debug builds. pcre2test now rejects
unsupported options when the jitfast modifier is used.

87. (#1112) Auto-possessification wrongly treated two different negated Unicode
properties (\P) as disjoint, which could cause missed matches.

88. (#1092, #1121) pcre2_dfa_match() now honours PCRE2_ENDANCHORED when
PCRE2_DFA_SHORTEST is set. The PCRE2_NOTEMPTY, PCRE2_NOTEMPTY_ATSTART,
PCRE2_ENDANCHORED, and PCRE2_DFA_SHORTEST options now apply only to matches of
the whole pattern, not to nested matches such as those of assertions.

89. (GHSA-pf7j-2p4h-chjw, #1085) pcre2_dfa_match() could read before the checked
part of the subject when matching \X in UTF mode.

90. (GHSA-9j6p-q2hq-x8g6, #1132, #1133) pcre2_match() and pcre2_dfa_match()
could read out of bounds when some assertions that look backwards decoded UTF
characters before the checked part of the subject.

91. (#1127, #1137) pcre2grep with -N CR and -B or -C searched backwards for LF
instead of CR when finding previous lines.

92. (#1139) pcre2test's prompt again ends with a space when readline or libedit
is not used. This was a regression in 10.48.

93. (#1102, #1118) Fixed incorrect capture offsets and an out-of-bounds read
in the interpreter when backtracking in UTF mode.

94. (#1129, #1138) pcre2grep -t now prints the total count when reading from
implicit standard input, and -q suppresses it.

95. (#1076, #1136) With PCRE2_MATCH_INVALID_UTF, the JIT did not reject invalid
UTF for some Unicode property and POSIX class tests, which could cause
out-of-bounds reads or wrong matches.

96. (#1078, #1150) In pcre2_substitute() in UTF mode, case forcing (\U, \L, \u,
\l) assumed that inserted text was valid UTF, which could lead to out-of-bounds
reads. Invalid sequences are now copied unchanged, or passed to the case callout
if there is one.

97. (GHSA-mpcf-fc95-ww6h, #1151) Fixed an integer overflow when sizing the list
returned by pcre2_substring_list_get() on platforms with a 32-bit size_t, which
could cause a heap buffer overflow.

98. (GHSA-33wj-pvmj-x8j8, #1152) Fixed an integer overflow in pcre2_compile()
when sizing internal parsed-pattern storage on platforms with a 32-bit size_t,
which could cause a heap buffer overflow.

99. (GHSA-q9x7-hgmq-fm6m, #1153) The JIT reserved too little local storage for
some possessive repeats of back references, which could cause out-of-bounds
writes during matching.

100. (GHSA-v3wh-xwxv-7vgr, #1154) Fixed an integer overflow in pcre2_compile()
when sizing character class range lists on platforms with a 32-bit size_t, which
could cause a heap buffer overflow.

101. (GHSA-q7wc-m69v-h7mm, #1155) Fixed an integer overflow in pcre2_compile()
when sizing capture lists for recursions that refer to duplicate group names on
platforms with a 32-bit size_t, which could cause a heap buffer overflow.

102. (GHSA-x6g7-56qr-5xwv, #1157) Fixed length accounting errors in
pcre2_compile() for some callouts and extended character classes, which could
cause heap buffer overflows.

103. (GHSA-46fg-xrp3-pq67, #1162) Fixed a JIT stack size miscalculation for some
patterns, which could cause out-of-bounds JIT stack accesses and heap corruption
during matching.

104. (GHSA-x6q9-rrjj-fq64, #1163) Fixed heap corruption and incorrect results in
pcre2_match() for some patterns containing open-ended repeats of assertions. The
pcre2pattern documentation now states how such repeats are treated when the
minimum is the largest permitted repeat count.

105. (#1164) pcre2_dfa_match() mishandled possessive groups that can match an
empty string, which could cause missed or wrong matches, or looping until the
match limit was reached.

106. (#1093, #1147) With PCRE2_MATCH_INVALID_UTF, the 8-bit JIT could read
beyond the end of the subject, or fail to terminate, when scanning for newlines
in some newline modes.

107. (#1116, #1119) The JIT could miss matches, or return matches that were too
short, for a capturing group with a possessive repeat whose minimum is 2 or
more, such as (aa|a){2,}+, when an earlier iteration had to backtrack.

--===============0964744735204908230==
Content-Type: application/octet-stream
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
 filename="0001-libpcre2-upgrade-10.49-10.50.patch"

RnJvbSA3ZDdhN2RlMmRlMjQ1N2I1NDQ2OTFiNzdhYjhjY2ZmY2M4ZGRhZDU5IE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBVcGdyYWRlIEhlbHBlciA8YXVoQHlvY3RvcHJvamVjdC5vcmc+
CkRhdGU6IFdlZCwgMTYgRGVjIDIwMjYgMDY6NTQ6MzQgKzAwMDAKU3ViamVjdDogW1BBVENIXSBs
aWJwY3JlMjogdXBncmFkZSAxMC40OSAtPiAxMC41MAoKVmVyc2lvbiAxMC41MCAxNC1EZWNlbWJl
ci0yMDI2Ci0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLQoKMS4gKCM5NjMpIHBjcmUyX3Bh
dHRlcm5fY29udmVydCgpIHdpdGggUENSRTJfQ09OVkVSVF9HTE9CX05PX1dJTERfU0VQQVJBVE9S
CmNvdWxkIGluc2VydCBhIHN0cmF5IGNoYXJhY3RlciBpbnRvIHRoZSBjb252ZXJzaW9uIG9mIGEg
bmVnYXRlZCBnbG9iIGNsYXNzLCBzbwp0aGF0IHRoZSBjb252ZXJ0ZWQgcGF0dGVybiBhbHNvIGV4
Y2x1ZGVkIGFuIGV4dHJhIGNoYXJhY3Rlci4KCjIuICgjOTU1KSBUaGUgQ01ha2Ugb3B0aW9uIFBD
UkUyX1NVUFBPUlRfSklUIG5vdyBhY2NlcHRzIEFVVE8sIGFuZCBuZXcgb3B0aW9ucwpQQ1JFMl9G
VVpaX1NVUFBPUlQgYW5kIFBDUkUyX0RJRkZfRlVaWl9TVVBQT1JUIGhhdmUgYmVlbiBhZGRlZCBm
b3IgcGFyaXR5IHdpdGgKQXV0b3Rvb2xzLgoKMy4gKCM5NjUsICM5NjkpIHBjcmUydGVzdCdzICNs
b2FkIGNvbW1hbmQgbm93IHJlcG9ydHMgYW4gZXJyb3IgZm9yIGEgdHJ1bmNhdGVkCnNpemUgaGVh
ZGVyLCBvciBhIHNpemUgZ3JlYXRlciB0aGFuIDEgR2lCLgoKNC4gKCM5NjYpIEZpeGVkIGFuIG91
dC1vZi1ib3VuZHMgd3JpdGUgaW4gcGNyZTJ0ZXN0J3MgcGF0dGVybiBleHBhbnNpb24uCgo1LiAo
Izk3MykgQWRkZWQgYW4gYWx0ZXJuYXRpdmUgZXhwZWN0ZWQgb3V0cHV0IHNvIHRoYXQgdGhlIEZy
ZW5jaCBsb2NhbGUgdGVzdApwYXNzZXMgb24gU29sYXJpcy4KCjYuICgjOTcyKSBGaXhlZCBhIGhl
YXAgb3Zlci1yZWFkIGluIHBjcmUydGVzdCB3aGVuIHJldHJpZXZpbmcgY2FwdHVyZWQKc3Vic3Ry
aW5ncy4KCjcuICgjOTc5KSBVcGRhdGVkIHRoZSBidW5kbGVkIFNMSklULCBmaXhpbmcgSklUIGlz
c3VlcyBvbiBNSVBTIChSNiBhbmQgRlIKbW9kZSkgYW5kIExvb25nQXJjaC4KCjguICgjNjUyLCAj
OTcxKSBUaGUgV2luZG93cyBSdW5UZXN0LmJhdCBhbmQgUnVuR3JlcFRlc3QuYmF0IHNjcmlwdHMg
aGF2ZSBiZWVuCnJlcGxhY2VkIGJ5IFJ1blRlc3QucHkgYW5kIFJ1bkdyZXBUZXN0LnB5LCBzbyBy
dW5uaW5nIHRoZSB0ZXN0cyBvbiBXaW5kb3dzIG5vdwpyZXF1aXJlcyBQeXRob24uIHBjcmUyZ3Jl
cCBoYXMgYSBuZXcgLS1sZiBvcHRpb24gdG8gd3JpdGUgTEYgbGluZSBlbmRpbmdzIHRvCnN0YW5k
YXJkIG91dHB1dCBvbiBXaW5kb3dzLgoKOS4gKCM5ODApIEluIHRoZSAxNi1iaXQgYW5kIDMyLWJp
dCBsaWJyYXJpZXMsIHRoZSBKSVQgY291bGQgbWlzcyBtYXRjaGVzIGZvcgpwYXR0ZXJucyBzdGFy
dGluZyB3aXRoIGEgbmVnYXRlZCBjaGFyYWN0ZXIgY2xhc3MgdGhhdCBkb2VzIG5vdCBleGNsdWRl
IFx4ZmYsCmJlY2F1c2UgdGhlIHN0YXJ0LW9mLW1hdGNoIHNjYW4gc2tpcHBlZCBjaGFyYWN0ZXJz
IHdpdGggdmFsdWVzIGFib3ZlIDI1NS4KCjEwLiAoIzkyMSkgQWRkZWQgSklUIHN1cHBvcnQgZm9y
IERFQyBBbHBoYSwgaW5jbHVkaW5nIGFjY2VsZXJhdGVkIHNjYW5uaW5nIGZvciBhCmZpcnN0IGNo
YXJhY3RlciwgYSBjaGFyYWN0ZXIgcGFpciwgYW5kIGEgbGVhZGluZyBjaGFyYWN0ZXIgY2xhc3Mu
CgoxMS4gKCM5NDEpIE9uIHg4Ni02NCAob3RoZXIgdGhhbiBXaW42NCksIHRoZSBKSVQgbm93IHVz
ZXMgU1NFMiBvciBBVlgyIHRvIHNjYW4KZm9yIGEgbGVhZGluZyBjaGFyYWN0ZXIgY2xhc3Mgb2Yg
dXAgdG8gZm91ciByYW5nZXMuCgoxMi4gKCM5NzcpIEFkZGVkIGVpZ2h0IG5ldyBmdW5jdGlvbnMg
Zm9yIHJlYWRpbmcgYmFjayB2YWx1ZXMgZnJvbSBjb21waWxlIGFuZAptYXRjaCBjb250ZXh0czog
cGNyZTJfZ2V0X2JzcigpLCBwY3JlMl9nZXRfZGVwdGhfbGltaXQoKSwKcGNyZTJfZ2V0X2hlYXBf
bGltaXQoKSwgcGNyZTJfZ2V0X21hdGNoX2xpbWl0KCksIHBjcmUyX2dldF9tYXhfcGF0dGVybl9s
ZW5ndGgoKSwKcGNyZTJfZ2V0X25ld2xpbmUoKSwgcGNyZTJfZ2V0X29mZnNldF9saW1pdCgpLCBh
bmQKcGNyZTJfZ2V0X3BhcmVuc19uZXN0X2xpbWl0KCkuCgoxMy4gKGY3OWY3N2Y0LCA0Zjc5NjZi
YywgMmFmNGI4MzIsIDM2ZmEwNmFjKSBUaGUgZG9jdW1lbnRhdGlvbiBzb3VyY2VzIGFyZSBub3cK
QXNjaWlEb2MgZmlsZXMgKGRvYy8qLmFkb2MpLCBmcm9tIHdoaWNoIHRoZSBIVE1MLCBwbGFpbiB0
ZXh0LCBhbmQgbWFuIHBhZ2UKdmVyc2lvbnMgYXJlIGdlbmVyYXRlZCB1c2luZyBBc2NpaWRvY3Rv
ci4gVGhlIGluc3RhbGxlZCBtYW4gcGFnZXMgYXJlIG5vdyB0YWtlbgpmcm9tIGRvYy9tYW4uIFRo
ZSBIVE1MIGRvY3VtZW50YXRpb24gaGFzIGJlZW4gcmVzdHlsZWQsIGFuZCBpdHMgc3R5bGVzaGVl
dCBhbmQKaW1hZ2VzIGFyZSBpbnN0YWxsZWQgYWxvbmdzaWRlIGl0LgoKMTQuICgjOTg5KSBUaGUg
YnVpbGQgc3lzdGVtcyBub3cgZGV0ZWN0IEMxMSBhbmQgPHN0ZGF0b21pYy5oPiBhbmQgdXNlIHRo
ZW0gaWYKYXZhaWxhYmxlOyBDOTkgcmVtYWlucyB0aGUgbWluaW11bSByZXF1aXJlbWVudC4gQXV0
b2NvbmYgMi43MSBvciBsYXRlciBpcyBub3cKcmVxdWlyZWQgZm9yIGNsaWVudHMgbmVlZGluZyB0
byByZWdlbmVyYXRlIHRoZSBjb25maWd1cmUgc2NyaXB0LgoKMTUuICgjOTc2LCAjOTk4KSBXaXRo
IFBDUkUyX0FVVE9fQ0FMTE9VVCwgYW4gYXV0b21hdGljIGNhbGxvdXQgaXMgbm8gbG9uZ2VyCmFk
ZGVkIGF0IHRoZSBlbmQgb2YgdGhlIHBhdHRlcm4gd2hlbiBpdCBpbW1lZGlhdGVseSBmb2xsb3dz
IGFuIGV4cGxpY2l0IGNhbGxvdXQuCgoxNi4gKCM5OTIsICM5OTcpIHBjcmUyX3N1YnN0aXR1dGUo
KSBub3cgcGVybWl0cyBhIE5VTEwgb3V0cHV0IGJ1ZmZlciB3aXRoIGEgemVybwpsZW5ndGggKGZv
ciBleGFtcGxlLCB3aGVuIGZpbmRpbmcgdGhlIHJlcXVpcmVkIGxlbmd0aCksIGF2b2lkaW5nIHVu
ZGVmaW5lZApiZWhhdmlvdXIsIGFuZCByZXR1cm5zIFBDUkUyX0VSUk9SX05VTEwgZm9yIGEgTlVM
TCBidWZmZXIgd2l0aCBhIG5vbi16ZXJvCmxlbmd0aC4gQSBuZXcgcGNyZTJ0ZXN0IG1vZGlmaWVy
LCBudWxsX3N1YnN0aXR1dGVfYnVmZmVyLCB0ZXN0cyB0aGlzLgoKMTcuICgjOTk5KSBDTWFrZSBi
dWlsZHMgbm93IGRlZmluZSBIQVZFX1JFQUxQQVRILCBlbmFibGluZyBwY3JlMmdyZXAncwpwcm90
ZWN0aW9uIGFnYWluc3Qgc3ltYm9saWMgbGluayBsb29wcy4KCjE4LiAoIzEwMDEpIEluIHN0YXRp
YyBsaWJyYXJ5IGJ1aWxkcywgcHVibGljIHN5bWJvbHMgbm93IGhhdmUgaGlkZGVuIHZpc2liaWxp
dHksCnNvIHRoZXkgYXJlIG5vdCByZS1leHBvcnRlZCBmcm9tIHNoYXJlZCBsaWJyYXJpZXMgdGhh
dCBsaW5rIFBDUkUyIHN0YXRpY2FsbHkuClNoYXJlZCBsaWJyYXJ5IGJ1aWxkcyBhcmUgdW5jaGFu
Z2VkLgoKMTkuICgjMTAwMikgQWRkZWQgcGNyZTJfZ2V0X3N1YmplY3QoKSwgd2hpY2ggcmV0dXJu
cyB0aGUgc3ViamVjdCBwb2ludGVyIHRoYXQKd2FzIHBhc3NlZCB0byB0aGUgbWF0Y2hlciwgb3Ig
dGhlIG1hdGNoIGRhdGEncyBvd24gY29weSBvZiB0aGUgc3ViamVjdCB3aGVuClBDUkUyX0NPUFlf
TUFUQ0hFRF9TVUJKRUNUIHdhcyB1c2VkLgoKMjAuICgjMTAxMykgUnVuR3JlcFRlc3QgYW5kIFJ1
bkdyZXBUZXN0LnB5IG5vdyBmaW5kIGVjaG8gb24gUEFUSCBmb3IgdGhlIGNhbGxvdXQKdGVzdHMs
IGluc3RlYWQgb2YgYXNzdW1pbmcgL2Jpbi9lY2hvIChmb3IgZXhhbXBsZSBvbiBOaXhPUykuCgoy
MS4gKCMxMDIzKSBVcGRhdGVkIHRoZSBidW5kbGVkIFNMSklULiBKSVQgc3RhY2tzIG5vdyBoYXZl
IGd1YXJkIHBhZ2VzLCBhbmQgSklUCnN0YWNrIGFsbG9jYXRpb24gZmFpbHMgaWYgdGhlIGd1YXJk
IHBhZ2VzIGNhbm5vdCBiZSBzZXQgdXAuCgoyMi4gKCMxMDIwKSBwY3JlMmdyZXAgbm93IHRyYWNr
cyBmaWxlIHBvc2l0aW9ucyB1c2luZyA2NC1iaXQgaW50ZWdlcnMsIHNvIHRoYXQKdGhlIG9mZnNl
dHMgcmVwb3J0ZWQgZm9yIGZpbGVzIGxhcmdlciB0aGFuIDIgR2lCIGFyZSBjb3JyZWN0LgoKMjMu
ICgjMTAwOSwgIzEwMjIpIHJlZ2V4ZWMoKSBubyBsb25nZXIgdHJ1bmNhdGVzIHRoZSBzdWJqZWN0
IGxlbmd0aCBvciBtYXRjaApvZmZzZXRzIHRvIGludDsgb2Zmc2V0cyB0aGF0IGRvIG5vdCBmaXQg
aW4gcmVnb2ZmX3QgYXJlIHJlcG9ydGVkIGFzIC0xLgpyZWdjb21wKCkgYW5kIHJlZ2V4ZWMoKSBu
b3cgcmV0dXJuIFJFR19JTlZBUkcgZm9yIE5VTEwgYXJndW1lbnRzIGFuZCBmb3IgaW52YWxpZApS
RUdfU1RBUlRFTkQgb3IgUkVHX1BFTkQgcmFuZ2VzLCBhbmQgcmVnZnJlZSgpIGFjY2VwdHMgTlVM
TC4KCjI0LiAoIzEwMTApIHBjcmUyX3N1YnN0aXR1dGUoKSBub3cgcmV0dXJucyBQQ1JFMl9FUlJP
Ul9OVUxMIGlmIHRoZSBjb2RlIG9yCmJsZW5ndGggYXJndW1lbnQgaXMgTlVMTCwgYW5kIFBDUkUy
X0VSUk9SX0JBRE1BR0lDIG9yIFBDUkUyX0VSUk9SX0JBRE1PREUgZm9yIGFuCmludmFsaWQgY29t
cGlsZWQgcGF0dGVybiBvciBvbmUgY29tcGlsZWQgZm9yIGEgZGlmZmVyZW50IGNvZGUgdW5pdCB3
aWR0aC4KCjI1LiAoNGI5NTdlZWEpIFRoZSBtZXNzYWdlIGZvciBQQ1JFMl9FUlJPUl9OVUxMIGlz
IG5vdyAiTlVMTCBhcmd1bWVudCBwYXNzZWQiLApiZWNhdXNlIHRoZSBlcnJvciBpcyBub3Qgb25s
eSByZXR1cm5lZCBmb3IgTlVMTCBhcmd1bWVudHMgd2l0aCBhIG5vbi16ZXJvCmxlbmd0aC4KCjI2
LiAoIzEwMTgpIHBjcmUyX3NlcmlhbGl6ZV9lbmNvZGUoKSBub3cgc2V0cyBpdHMgb3V0cHV0IGFy
Z3VtZW50cyB0byBOVUxMIGFuZAp6ZXJvIHdoZW4gaXQgZmFpbHMsIGFuZCByZXR1cm5zIFBDUkUy
X0VSUk9SX05PTUVNT1JZIGlmIHRoZSBzZXJpYWxpemVkIHNpemUKd291bGQgb3ZlcmZsb3cuIHBj
cmUyX3BhdHRlcm5faW5mbygpIHdpdGggYSBOVUxMICJ3aGVyZSIgYXJndW1lbnQgbm93IHJldHVy
bnMKUENSRTJfRVJST1JfQkFET1BUSU9OIGZvciBhbiB1bmtub3duIHJlcXVlc3QgaW5zdGVhZCBv
ZiBhIHNpemUuCgoyNy4gKCMxMDE5KSBwY3JlMl9qaXRfY29tcGlsZSgpIG5vdyByZXR1cm5zIFBD
UkUyX0VSUk9SX0JBRE1BR0kKCltDaGFuZ2Vsb2cgdHJ1bmNhdGVkIGFzIGl0IGV4Y2VlZHMgNTAw
MCBjaGFyYWN0ZXJzOwp0aGUgZnVsbCBjaGFuZ2Vsb2cgY2FuIGJlIGZvdW5kIGluIGFuIGF0dGFj
aG1lbnQgdG8gdGhlIEFVSCBlbWFpbF0KLS0tCiAuLi4vbGlicGNyZS97bGlicGNyZTJfMTAuNDku
YmIgPT4gbGlicGNyZTJfMTAuNTAuYmJ9ICAgICAgICAgICAgfCAyICstCiAxIGZpbGUgY2hhbmdl
ZCwgMSBpbnNlcnRpb24oKyksIDEgZGVsZXRpb24oLSkKIHJlbmFtZSBtZXRhL3JlY2lwZXMtc3Vw
cG9ydC9saWJwY3JlL3tsaWJwY3JlMl8xMC40OS5iYiA9PiBsaWJwY3JlMl8xMC41MC5iYn0gKDk2
JSkKCmRpZmYgLS1naXQgYS9tZXRhL3JlY2lwZXMtc3VwcG9ydC9saWJwY3JlL2xpYnBjcmUyXzEw
LjQ5LmJiIGIvbWV0YS9yZWNpcGVzLXN1cHBvcnQvbGlicGNyZS9saWJwY3JlMl8xMC41MC5iYgpz
aW1pbGFyaXR5IGluZGV4IDk2JQpyZW5hbWUgZnJvbSBtZXRhL3JlY2lwZXMtc3VwcG9ydC9saWJw
Y3JlL2xpYnBjcmUyXzEwLjQ5LmJiCnJlbmFtZSB0byBtZXRhL3JlY2lwZXMtc3VwcG9ydC9saWJw
Y3JlL2xpYnBjcmUyXzEwLjUwLmJiCmluZGV4IGQzOWEwNjg4MGYuLjQ0ZDg1NThlNzggMTAwNjQ0
Ci0tLSBhL21ldGEvcmVjaXBlcy1zdXBwb3J0L2xpYnBjcmUvbGlicGNyZTJfMTAuNDkuYmIKKysr
IGIvbWV0YS9yZWNpcGVzLXN1cHBvcnQvbGlicGNyZS9saWJwY3JlMl8xMC41MC5iYgpAQCAtMTks
NyArMTksNyBAQCBTUkNfVVJJID0gIiR7R0lUSFVCX0JBU0VfVVJJfS9kb3dubG9hZC9wY3JlMi0k
e1BWfS9wY3JlMi0ke1BWfS50YXIuYnoyIFwKIEdJVEhVQl9CQVNFX1VSSSA9ICJodHRwczovL2dp
dGh1Yi5jb20vUENSRTJQcm9qZWN0L3BjcmUyL3JlbGVhc2VzIgogVVBTVFJFQU1fQ0hFQ0tfUkVH
RVggPSAicmVsZWFzZXMvdGFnL3BjcmUyLSg/UDxwdmVyPlxkKyhcLlxkKykrKSQiCiAKLVNSQ19V
Uklbc2hhMjU2c3VtXSA9ICI1M2MxNTZlMWJhNDE2YTIwZGE4ZTY1Mzk1ZGFhMTMyZGEwZDgwZTc2
OTEwNDI0Y2FjYTNmY2RhZTc4MzFkMzg0IgorU1JDX1VSSVtzaGEyNTZzdW1dID0gIjdmYWIxODRk
MTdkOGYyNGY1MmRlYjRlYjM3ODJhZjc0ODQ1NDE5MTNjYmM3NTI5NWM1ZDI5MmIxY2Y5ZTFhMWQi
CiAKIENWRV9QUk9EVUNUID0gInBjcmUyIgogCi0tIAoyLjQ3LjEKCg==

--===============0964744735204908230==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff.txt"

packages/x86-64-v3-poky-linux/libpcre2/libpcre2-16: FILELIST: removed "/usr/lib/libpcre2-16.so.0.16.1", added "/usr/lib/libpcre2-16.so.0.17.0"
packages/x86-64-v3-poky-linux/libpcre2/libpcre2-32: FILELIST: removed "/usr/lib/libpcre2-32.so.0.16.1", added "/usr/lib/libpcre2-32.so.0.17.0"
packages/x86-64-v3-poky-linux/libpcre2/libpcre2-dev: PKGSIZE changed from 60916 to 81319 (+33%)
packages/x86-64-v3-poky-linux/libpcre2/libpcre2-doc: PKGSIZE changed from 2867518 to 4211745 (+47%)
packages/x86-64-v3-poky-linux/libpcre2/libpcre2-doc: FILELIST: removed "/usr/share/doc/pcre2/README /usr/share/doc/pcre2/COPYING", added "/usr/share/doc/pcre2/html/css/standalone.css /usr/share/doc/pcre2/html/pcre2_get_depth_limit.html /usr/share/doc/pcre2/html/pcre2_get_match_limit.html /usr/share/doc/pcre2/html/pcre2_get_bsr.html /usr/share/doc/pcre2/html/pcre2_get_parens_nest_limit.html /usr/share/doc/pcre2/html/images/pcre2-hero-dark-hover.svg /usr/share/doc/pcre2/html/pcre2_get_subject.html /usr/share/man/man3/pcre2_get_max_pattern_length.3 /usr/share/man/man3/pcre2_get_match_limit.3 /usr/share/doc/pcre2/html/images/pcre2-hero-light-hover.svg /usr/share/doc/pcre2/html/images/pcre2-hero-dark.svg /usr/share/man/man3/pcre2_get_newline.3 /usr/share/doc/pcre2/html/pcre2_get_max_pattern_length.html /usr/share/doc/pcre2/html/images/pcre2-header-light.svg /usr/share/man/man3/pcre2_get_parens_nest_limit.3 /usr/share/man/man3/pcre2_get_bsr.3 /usr/share/man/man3/pcre2_get_offset_limit.3 /u
 sr/share/doc/pcre2/html/css/document.css /usr/share/doc/pcre2/html/pcre2_get_offset_limit.html /usr/share/man/man3/pcre2_get_subject.3 /usr/share/doc/pcre2/html/pcre2_get_newline.html /usr/share/doc/pcre2/README.md /usr/share/doc/pcre2/html/pcre2_get_heap_limit.html /usr/share/man/man3/pcre2_get_depth_limit.3 /usr/share/man/man3/pcre2_get_heap_limit.3 /usr/share/doc/pcre2/html/images/pcre2-header-dark.svg /usr/share/doc/pcre2/html/images/pcre2-hero-light.svg"
packages/x86-64-v3-poky-linux/libpcre2/libpcre2-ptest: FILELIST: removed "/usr/lib/libpcre2/ptest/testdata/wintestoutput3 /usr/lib/libpcre2/ptest/testdata/wintestinput3", added "/usr/lib/libpcre2/ptest/testdata/testoutput3E /usr/lib/libpcre2/ptest/testdata/testoutput3D /usr/lib/libpcre2/ptest/testdata/testoutput3G /usr/lib/libpcre2/ptest/testdata/testoutput3F /usr/lib/libpcre2/ptest/testdata/testoutput3C"
packages/x86-64-v3-poky-linux/libpcre2/libpcre2: FILELIST: removed "/usr/lib/libpcre2-posix.so.3.0.9 /usr/lib/libpcre2-8.so.0.16.1", added "/usr/lib/libpcre2-8.so.0.17.0 /usr/lib/libpcre2-posix.so.3.0.10"
Changes to packages/x86-64-v3-poky-linux/libpcre2 (sysroot):
  /usr/lib/libpcre2-16.so.0 changed symlink target from libpcre2-16.so.0.16.1 to libpcre2-16.so.0.17.0
  /usr/lib/libpcre2-16.so changed symlink target from libpcre2-16.so.0.16.1 to libpcre2-16.so.0.17.0
  /usr/lib/libpcre2-32.so.0 changed symlink target from libpcre2-32.so.0.16.1 to libpcre2-32.so.0.17.0
  /usr/lib/libpcre2-32.so changed symlink target from libpcre2-32.so.0.16.1 to libpcre2-32.so.0.17.0
  /usr/lib/libpcre2-8.so.0 changed symlink target from libpcre2-8.so.0.16.1 to libpcre2-8.so.0.17.0
  /usr/lib/libpcre2-8.so changed symlink target from libpcre2-8.so.0.16.1 to libpcre2-8.so.0.17.0
  /usr/lib/libpcre2-posix.so.3 changed symlink target from libpcre2-posix.so.3.0.9 to libpcre2-posix.so.3.0.10
  /usr/lib/libpcre2-posix.so changed symlink target from libpcre2-posix.so.3.0.9 to libpcre2-posix.so.3.0.10
  /usr/lib/libpcre2-8.so.0.16.1 moved to /usr/lib/libpcre2-8.so.0.17.0
  /usr/lib/libpcre2-16.so.0.17.0 was added
  /usr/lib/libpcre2-32.so.0.17.0 was added
  /usr/lib/libpcre2-posix.so.3.0.10 was added
  /usr/lib/libpcre2-16.so.0.16.1 was removed
  /usr/lib/libpcre2-32.so.0.16.1 was removed
  /usr/lib/libpcre2-posix.so.3.0.9 was removed
Changes to packages/x86_64-linux/elfutils-native (sysroot):
  /usr/bin/eu-stackprof was added
Changes to packages/x86_64-linux/libpcre2-native (sysroot):
  /usr/lib/libpcre2-16.so.0 changed symlink target from libpcre2-16.so.0.16.1 to libpcre2-16.so.0.17.0
  /usr/lib/libpcre2-16.so changed symlink target from libpcre2-16.so.0.16.1 to libpcre2-16.so.0.17.0
  /usr/lib/libpcre2-32.so.0 changed symlink target from libpcre2-32.so.0.16.1 to libpcre2-32.so.0.17.0
  /usr/lib/libpcre2-32.so changed symlink target from libpcre2-32.so.0.16.1 to libpcre2-32.so.0.17.0
  /usr/lib/libpcre2-8.so.0 changed symlink target from libpcre2-8.so.0.16.1 to libpcre2-8.so.0.17.0
  /usr/lib/libpcre2-8.so changed symlink target from libpcre2-8.so.0.16.1 to libpcre2-8.so.0.17.0
  /usr/lib/libpcre2-posix.so.3 changed symlink target from libpcre2-posix.so.3.0.9 to libpcre2-posix.so.3.0.10
  /usr/lib/libpcre2-posix.so changed symlink target from libpcre2-posix.so.3.0.9 to libpcre2-posix.so.3.0.10
  /usr/lib/libpcre2-8.so.0.16.1 moved to /usr/lib/libpcre2-8.so.0.17.0
  /usr/lib/libpcre2-16.so.0.17.0 was added
  /usr/lib/libpcre2-32.so.0.17.0 was added
  /usr/lib/libpcre2-posix.so.3.0.10 was added
  /usr/lib/libpcre2-16.so.0.16.1 was removed
  /usr/lib/libpcre2-32.so.0.16.1 was removed
  /usr/lib/libpcre2-posix.so.3.0.9 was removed

--===============0964744735204908230==--
