Received: from a27-192.smtp-out.us-west-2.amazonses.com (a27-192.smtp-out.us-west-2.amazonses.com [54.240.27.192])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.3175.1796407237584779216
 for <openembedded-core@lists.openembedded.org>;
 Fri, 04 Dec 2026 10:00:41 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@yoctoproject.org header.s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky header.b=qrf53ME8;
 dkim=pass header.i=@amazonses.com header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=reY/9uQI;
 spf=pass (domain: us-west-2.amazonses.com, ip: 54.240.27.192, mailfrom: 010101a242372755-3b2ed68c-42ec-418c-9fcc-2de3cc16a7d8-000000@us-west-2.amazonses.com)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky; d=yoctoproject.org;
	t=1796407240;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date;
	bh=7rn9h4SN8oCkemB80orldFMhz0+EbdPld71v42hIXgY=;
	b=qrf53ME8RUqXZ4ch7P4w6MaF4YBlXuVzpTq6tbNWnj+v/kwl3DzVEMsNpaZtRTBN
	XTeM5AtWKxvA+UF83BrDxTTgzH/gIRyAm4jp6Fps+NXBTVIJi4Tlg6EvemqDDENuUZ8
	Kh9xBMaMkA+XwrgbDoMoDWcpMiTtPa563+czTFnI=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1796407240;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date:Feedback-ID;
	bh=7rn9h4SN8oCkemB80orldFMhz0+EbdPld71v42hIXgY=;
	b=reY/9uQIBKJmfa7opNUCuyLRiCNV1OTCgfb/56tGsWGzK0fKU/qO93ke0T8mvKIh
	lz6Izak+hBfUUShzKpllp0QKC3539nLRNDlU2ieBCGtajoxJ+yGsNToz/ibnI3Ah1ec
	fStY0eHKA5AuiVy8guFQagaRWyidLhTOpfb7ZbHI=
Content-Type: multipart/mixed; boundary="===============3650272502049506903=="
MIME-Version: 1.0
From: auh@yoctoproject.org
To: Aravind Bandari <Aravind.Bandari@windriver.com>
Cc: openembedded-core@lists.openembedded.org
Subject: [AUH] autoconf-archive: upgrading to 2026.11.11 SUCCEEDED
Message-ID: <010101a242372755-3b2ed68c-42ec-418c-9fcc-2de3cc16a7d8-000000@us-west-2.amazonses.com>
Date: Fri, 4 Dec 2026 18:00:40 +0000
Feedback-ID: ::1.us-west-2.9np3MYPs3fEaOBysGKSlUD4KtcmPijcmS9Az2Hwf7iQ=:AmazonSES
X-SES-Outgoing: 2026.12.04-54.240.27.192
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 04 Dec 2026 18:00:43 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252030

--===============3650272502049506903==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Hello,

this email is a notification from the Auto Upgrade Helper
that the automatic attempt to upgrade the recipe(s) *autoconf-archive* to *2026.11.11* has Succeeded.

Next steps:
    - apply the patch: git am 0001-autoconf-archive-upgrade-2024.10.16-2026.11.11.patch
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
From 7e0f7d521bf2e83e97b8111cf000ed7824c130ca Mon Sep 17 00:00:00 2001
From: Upgrade Helper <auh@yoctoproject.org>
Date: Fri, 4 Dec 2026 13:14:58 +0000
Subject: [PATCH] autoconf-archive: upgrade 2024.10.16 -> 2026.11.11

# Copyright (c) 2026 Autoconf Archive Maintainers <autoconf-archive-
maintainers@gnu.org>

Merge pull request #318 from autoconf-archive/revert-288-luajit
Revert "Add LuaJIT support to AX_PROG_LUA macro"

Merge pull request #327 from rrthomas/code_coverage-doc
AX_CODE_COVERAGE: fix documentation

AX_PTHREAD: Fix pthread detection on Solaris 11.4
AX_PTHREAD fails to detect pthread support on Solaris 11.4.  This was
originally noticed with the copy of ax_pthread.m4 in the GCC source tree:

build: Fix ax_pthread.m4 on Solaris 11.4
https://gcc.gnu.org/pipermail/gcc-patches/2026-May/716850.html

It turns out the problem is that AX_PTHREAD expects _REENTRANT to be
defined on Solaris.  However, as described in

https://gcc.gnu.org/gcc-16/porting_to.html#solaris
and
Goodbye (And Good Riddance) to -mt -and -D_REENTRANT
https://www.linker-aliens.org/blogs/ali/entry/mtreentrant/

referenced from there, Solaris 11.4 removed references to _REENTRANT from
the Solaris system headers.  Given that, GCC 16 no longers defines it with
-pthread.

This started when libpthread was folded into libc in Solaris 11.

However, AX_PTHREAD expects _REENTRANT to be defined in multithreaded
programs on Solaris, which is no longer true.  To detect the situation,
this patch checks for XPG7 support which was introduced together with those
changes in Solaris 11.4.

However, the _REENTRANT check is dubious at best.  If a feature isn't
detected, this may be because the corresponding feature test macros isn't
defined.  However, the reverse is not true: a feature way well be available
be default without any feature test macro.

The fix was tested in the GCC tree as described above, and manually on
Solaris 11.3 where _REENTRANT is still referenced and needed.

Closes #341.

ax_lib_hdf5.m4:  fix "The macro 'AC_HAVE_LIBRARY' is obsolete."
- from
  https://www.gnu.org/software/autoconf/manual/autoconf-2.69/html_node/Obsolete-
  Macros.html replaced with AC_CHECK_LIB

Closes #342.

Merge pull request #323 from jas4711/avoid-timestamps
Don't embed build timestamp for AX_AM_MACROS*.

Merge pull request #325 from uckelman-sf/fix_ax_pkg_check_modules_whitespace
AX_PKG_CHECK_MODULES: Remove extra whitespace from PUBLIC-MODULES and PRIVATE-
MODULES arguments

Merge pull request #326 from Tropicao/patch-1
ax_python.m4: add new python version

Merge pull request #333 from DanielEScherzer/patch-1
ax_prog_bison_version.m4: fix incorrect description

Merge pull request #335 from bdrung/boost_python
ax_boost_python.m4: try versioned boost_python first

Merge pull request #336 from BrianAker/ax_check_compile_flag
AX_CHECK_COMPILE_FLAG incorrectly accepts warning flags with GNU compilers

AX_GCC_VAR_ATTRIBUTE: add a case for nonstring
Without one the attribute falls to the generic fallback, which declares
an int:

    int foo __attribute__((nonstring));

nonstring only applies to arrays and pointers of character type, so the
compiler ignores it there and warns:

    warning: 'nonstring' attribute ignored on objects of type 'int'
    [-Wattributes]

The macro reads any warning as the attribute being unsupported, so the
check answers no on every compiler, including the ones that support it.

Test it on a char array instead, which is what the attribute is for.
Checked against gcc 15, gcc 16 and clang 22.

ax_cxx_compile_stdcxx.m4: fix -Wunused issue with C++-17 feature test
Some projects may pass `-Wunused -Werror` in as CXX/CXXFLAGS, resulting
in a build failure when running the C++-17 feature tests that confirm that
`constexpr` lambdas are supported.

Use `static_assert` to test the value set in the test, muting the -Wunused
issue found by the compiler.

AX_CHECK_COMPILE_FLAG incorrectly accept unsupported warning flags with GNU
compilers
AX_CHECK_COMPILE_FLAG could incorrectly accept unsupported warning flags with
GNU compilers because it appended -Werror after the candidate flag being tested.
With GCC/G++, diagnostics for wrong-language or otherwise unsupported warning
options can be order-sensitive, so a warning emitted for the tested flag may not
be promoted to an error when -Werror appears later on the command line. As a
result, the probe could succeed even though the flag should have been rejected.

This change initializes add_gnu_werror explicitly and places -Werror before the
candidate flag in the probe command, so GNU compilers fail these checks
reliably. It fixes false positives during configure-time flag detection,
especially for warning options that are valid in C but not C++.

To highlight how the behavior correct here are two one liners:
printf 'int main(){return 0;}\n' | g++-15 -Wmissing-prototypes -Werror -x c++ -
printf 'int main(){return 0;}\n' | g++-15 -Werror -Wmissing-prototypes -x c++ -

ax_boost_python.m4: try versioned boost_python first
Multiple boot_python libraries might be installed on the system. As of
March 2026 Ubuntu resolute has libraries for Python 3.13 and 3.14:

```
$ ls -1 /usr/lib/x86_64-linux-gnu/libboost_python*.so*
/usr/lib/x

[Changelog truncated as it exceeds 5000 characters;
the full changelog can be found in an attachment to the AUH email]
---
 ...daa3da0eb1a256fda631867e19345d5f6e3a.patch | 33 ----------------
 ...226a2fe3980388abffd6de25ed6b9591cce3.patch | 39 -------------------
 ...8d9e3ead52f998535b86c763065c5b45cc59.patch | 38 ------------------
 ...0.16.bb => autoconf-archive_2026.11.11.bb} |  5 +--
 4 files changed, 1 insertion(+), 114 deletions(-)
 delete mode 100644 meta/recipes-devtools/autoconf-archive/autoconf-archive/3a23daa3da0eb1a256fda631867e19345d5f6e3a.patch
 delete mode 100644 meta/recipes-devtools/autoconf-archive/autoconf-archive/427e226a2fe3980388abffd6de25ed6b9591cce3.patch
 delete mode 100644 meta/recipes-devtools/autoconf-archive/autoconf-archive/e25f8d9e3ead52f998535b86c763065c5b45cc59.patch
 rename meta/recipes-devtools/autoconf-archive/{autoconf-archive_2024.10.16.bb => autoconf-archive_2026.11.11.bb} (64%)

diff --git a/meta/recipes-devtools/autoconf-archive/autoconf-archive/3a23daa3da0eb1a256fda631867e19345d5f6e3a.patch b/meta/recipes-devtools/autoconf-archive/autoconf-archive/3a23daa3da0eb1a256fda631867e19345d5f6e3a.patch
deleted file mode 100644
index 64d73781d3..0000000000
--- a/meta/recipes-devtools/autoconf-archive/autoconf-archive/3a23daa3da0eb1a256fda631867e19345d5f6e3a.patch
+++ /dev/null
@@ -1,33 +0,0 @@
-From 3a23daa3da0eb1a256fda631867e19345d5f6e3a Mon Sep 17 00:00:00 2001
-From: Eli Schwartz <eschwartz93@gmail.com>
-Date: Sat, 19 Oct 2024 21:58:52 -0400
-Subject: [PATCH] ax_switch_flags.m4: properly quote m4_fatal
-
-It needs to only run as an argument of m4_if, not all the time.
-
-Fixes: 2adff78e224c908fd58df91852c8301c25777a8f
-
-Upstream-Status: Backport [https://github.com/autoconf-archive/autoconf-archive/commit/3a23daa3da0eb1a256fda631867e19345d5f6e3a]
-
-Signed-off-by: Markus Volk <f_l_k@t-online.de>
----
- m4/ax_switch_flags.m4 | 4 ++--
- 1 file changed, 2 insertions(+), 2 deletions(-)
-
-diff --git a/m4/ax_switch_flags.m4 b/m4/ax_switch_flags.m4
-index dc79d1e9..777aeb0b 100644
---- a/m4/ax_switch_flags.m4
-+++ b/m4/ax_switch_flags.m4
-@@ -36,10 +36,10 @@
- #   and this notice are preserved. This file is offered as-is, without any
- #   warranty.
- 
--#serial 5
-+#serial 6
- 
- AC_DEFUN([AX_SWITCH_FLAGS], [
--  m4_if($1, [], m4_fatal([$0: namespace is empty]))
-+  m4_if($1, [], [m4_fatal([$0: namespace is empty])])
-   AC_REQUIRE(AX_SAVE_FLAGS)
-   AC_REQUIRE(AX_RESTORE_FLAGS)
-   AX_SAVE_FLAGS($1[])
diff --git a/meta/recipes-devtools/autoconf-archive/autoconf-archive/427e226a2fe3980388abffd6de25ed6b9591cce3.patch b/meta/recipes-devtools/autoconf-archive/autoconf-archive/427e226a2fe3980388abffd6de25ed6b9591cce3.patch
deleted file mode 100644
index 8a86d0a4d8..0000000000
--- a/meta/recipes-devtools/autoconf-archive/autoconf-archive/427e226a2fe3980388abffd6de25ed6b9591cce3.patch
+++ /dev/null
@@ -1,39 +0,0 @@
-From 427e226a2fe3980388abffd6de25ed6b9591cce3 Mon Sep 17 00:00:00 2001
-From: Eli Schwartz <eschwartz93@gmail.com>
-Date: Sat, 19 Oct 2024 21:51:30 -0400
-Subject: [PATCH] ax_check_gl.m4: properly quote m4_fatal
-
-It needs to only run as an argument of m4_if, not all the time.
-
-Fixes: 753493bf7e251997f02559b98fc599d4a337d8cd
-Bug: https://bugs.gentoo.org/941845
-
-Upstream-Status: Backport [https://github.com/autoconf-archive/autoconf-archive/commit/427e226a2fe3980388abffd6de25ed6b9591cce3]
-
-Signed-off-by: Markus Volk <f_l_k@t-online.de>
----
- m4/ax_check_gl.m4 | 4 ++--
- 1 file changed, 2 insertions(+), 2 deletions(-)
-
-diff --git a/m4/ax_check_gl.m4 b/m4/ax_check_gl.m4
-index 850d407d..4c2e4efb 100644
---- a/m4/ax_check_gl.m4
-+++ b/m4/ax_check_gl.m4
-@@ -85,7 +85,7 @@
- #   modified version of the Autoconf Macro, you may extend this special
- #   exception to the GPL to apply to your modified version as well.
- 
--#serial 23
-+#serial 24
- 
- # example gl program
- m4_define([_AX_CHECK_GL_PROGRAM],
-@@ -187,7 +187,7 @@ AC_DEFUN([_AX_CHECK_GL_LINK_CV],
- AC_DEFUN([_AX_CHECK_GL_MANUAL_LIBS_GENERIC], [
-   AS_IF([test -n "$GL_LIBS"],[], [
-     ax_check_gl_manual_libs_generic_extra_libs="$1"
--    m4_if($1, [], m4_fatal([$0: argument must not be empty]))
-+    m4_if($1, [], [m4_fatal([$0: argument must not be empty])])
- 
-     _AX_CHECK_GL_SAVE_FLAGS([CFLAGS])
-     AC_SEARCH_LIBS([glBegin],[$ax_check_gl_manual_libs_generic_extra_libs], [
diff --git a/meta/recipes-devtools/autoconf-archive/autoconf-archive/e25f8d9e3ead52f998535b86c763065c5b45cc59.patch b/meta/recipes-devtools/autoconf-archive/autoconf-archive/e25f8d9e3ead52f998535b86c763065c5b45cc59.patch
deleted file mode 100644
index 9e2689010f..0000000000
--- a/meta/recipes-devtools/autoconf-archive/autoconf-archive/e25f8d9e3ead52f998535b86c763065c5b45cc59.patch
+++ /dev/null
@@ -1,38 +0,0 @@
-From e25f8d9e3ead52f998535b86c763065c5b45cc59 Mon Sep 17 00:00:00 2001
-From: Eli Schwartz <eschwartz93@gmail.com>
-Date: Sat, 19 Oct 2024 21:57:16 -0400
-Subject: [PATCH] ax_check_glx.m4: properly quote m4_fatal
-
-It needs to only run as an argument of m4_if, not all the time.
-
-Fixes: 40ca66e7e52bb63e3eee2514855fcf3ad2df7673
-
-Upstream-Status: Backport [https://github.com/autoconf-archive/autoconf-archive/commit/e25f8d9e3ead52f998535b86c763065c5b45cc59]
-
-Signed-off-by: Markus Volk <f_l_k@t-online.de>
----
- m4/ax_check_glx.m4 | 4 ++--
- 1 file changed, 2 insertions(+), 2 deletions(-)
-
-diff --git a/m4/ax_check_glx.m4 b/m4/ax_check_glx.m4
-index c7890d9c..b5027f9b 100644
---- a/m4/ax_check_glx.m4
-+++ b/m4/ax_check_glx.m4
-@@ -61,7 +61,7 @@
- #   modified version of the Autoconf Macro, you may extend this special
- #   exception to the GPL to apply to your modified version as well.
- 
--#serial 9
-+#serial 10
- 
- # example program
- m4_define([_AX_CHECK_GLX_PROGRAM],
-@@ -183,7 +183,7 @@ AC_DEFUN([_AX_CHECK_GLX_HEADERS],
- AC_DEFUN([_AX_CHECK_GLX_MANUAL_LIBS_GENERIC],
- [dnl
-  ax_check_glx_manual_libs_generic_extra_libs="$1"
-- m4_if($1, [], m4_fatal([$0: argument must not be empty]))
-+ m4_if($1, [], [m4_fatal([$0: argument must not be empty])])
- 
-  AC_LANG_PUSH([C])
-  _AX_CHECK_GLX_SAVE_FLAGS()
diff --git a/meta/recipes-devtools/autoconf-archive/autoconf-archive_2024.10.16.bb b/meta/recipes-devtools/autoconf-archive/autoconf-archive_2026.11.11.bb
similarity index 64%
rename from meta/recipes-devtools/autoconf-archive/autoconf-archive_2024.10.16.bb
rename to meta/recipes-devtools/autoconf-archive/autoconf-archive_2026.11.11.bb
index c243d632c3..abecffba0c 100644
--- a/meta/recipes-devtools/autoconf-archive/autoconf-archive_2024.10.16.bb
+++ b/meta/recipes-devtools/autoconf-archive/autoconf-archive_2026.11.11.bb
@@ -6,10 +6,7 @@ LIC_FILES_CHKSUM = "file://COPYING;md5=11cc2d3ee574f9d6b7ee797bdce4d423 \
     file://COPYING.EXCEPTION;md5=fdef168ebff3bc2f13664c365a5fb515"
 
 SRC_URI = "${GNU_MIRROR}/${BPN}/${BPN}-${PV}.tar.xz"
-SRC_URI += "file://427e226a2fe3980388abffd6de25ed6b9591cce3.patch"
-SRC_URI += "file://3a23daa3da0eb1a256fda631867e19345d5f6e3a.patch"
-SRC_URI += "file://e25f8d9e3ead52f998535b86c763065c5b45cc59.patch"
-SRC_URI[sha256sum] = "7bcd5d001916f3a50ed7436f4f700e3d2b1bade3ed803219c592d62502a57363"
+SRC_URI[sha256sum] = "2c18f15e2b3bb79e09622b27391df07d8608ce9f07fbfc7c1143fa683891ab26"
 
 inherit autotools allarch texinfo
 
-- 
2.47.1


--===============3650272502049506903==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="autoconf-archive-changelog.txt"

# Copyright (c) 2026 Autoconf Archive Maintainers <autoconf-archive-
maintainers@gnu.org>

Merge pull request #318 from autoconf-archive/revert-288-luajit
Revert "Add LuaJIT support to AX_PROG_LUA macro"

Merge pull request #327 from rrthomas/code_coverage-doc
AX_CODE_COVERAGE: fix documentation

AX_PTHREAD: Fix pthread detection on Solaris 11.4
AX_PTHREAD fails to detect pthread support on Solaris 11.4.  This was
originally noticed with the copy of ax_pthread.m4 in the GCC source tree:

build: Fix ax_pthread.m4 on Solaris 11.4
https://gcc.gnu.org/pipermail/gcc-patches/2026-May/716850.html

It turns out the problem is that AX_PTHREAD expects _REENTRANT to be
defined on Solaris.  However, as described in

https://gcc.gnu.org/gcc-16/porting_to.html#solaris
and
Goodbye (And Good Riddance) to -mt -and -D_REENTRANT
https://www.linker-aliens.org/blogs/ali/entry/mtreentrant/

referenced from there, Solaris 11.4 removed references to _REENTRANT from
the Solaris system headers.  Given that, GCC 16 no longers defines it with
-pthread.

This started when libpthread was folded into libc in Solaris 11.

However, AX_PTHREAD expects _REENTRANT to be defined in multithreaded
programs on Solaris, which is no longer true.  To detect the situation,
this patch checks for XPG7 support which was introduced together with those
changes in Solaris 11.4.

However, the _REENTRANT check is dubious at best.  If a feature isn't
detected, this may be because the corresponding feature test macros isn't
defined.  However, the reverse is not true: a feature way well be available
be default without any feature test macro.

The fix was tested in the GCC tree as described above, and manually on
Solaris 11.3 where _REENTRANT is still referenced and needed.

Closes #341.

ax_lib_hdf5.m4:  fix "The macro 'AC_HAVE_LIBRARY' is obsolete."
- from
  https://www.gnu.org/software/autoconf/manual/autoconf-2.69/html_node/Obsolete-
  Macros.html replaced with AC_CHECK_LIB

Closes #342.

Merge pull request #323 from jas4711/avoid-timestamps
Don't embed build timestamp for AX_AM_MACROS*.

Merge pull request #325 from uckelman-sf/fix_ax_pkg_check_modules_whitespace
AX_PKG_CHECK_MODULES: Remove extra whitespace from PUBLIC-MODULES and PRIVATE-
MODULES arguments

Merge pull request #326 from Tropicao/patch-1
ax_python.m4: add new python version

Merge pull request #333 from DanielEScherzer/patch-1
ax_prog_bison_version.m4: fix incorrect description

Merge pull request #335 from bdrung/boost_python
ax_boost_python.m4: try versioned boost_python first

Merge pull request #336 from BrianAker/ax_check_compile_flag
AX_CHECK_COMPILE_FLAG incorrectly accepts warning flags with GNU compilers

AX_GCC_VAR_ATTRIBUTE: add a case for nonstring
Without one the attribute falls to the generic fallback, which declares
an int:

    int foo __attribute__((nonstring));

nonstring only applies to arrays and pointers of character type, so the
compiler ignores it there and warns:

    warning: 'nonstring' attribute ignored on objects of type 'int'
    [-Wattributes]

The macro reads any warning as the attribute being unsupported, so the
check answers no on every compiler, including the ones that support it.

Test it on a char array instead, which is what the attribute is for.
Checked against gcc 15, gcc 16 and clang 22.

ax_cxx_compile_stdcxx.m4: fix -Wunused issue with C++-17 feature test
Some projects may pass `-Wunused -Werror` in as CXX/CXXFLAGS, resulting
in a build failure when running the C++-17 feature tests that confirm that
`constexpr` lambdas are supported.

Use `static_assert` to test the value set in the test, muting the -Wunused
issue found by the compiler.

AX_CHECK_COMPILE_FLAG incorrectly accept unsupported warning flags with GNU
compilers
AX_CHECK_COMPILE_FLAG could incorrectly accept unsupported warning flags with
GNU compilers because it appended -Werror after the candidate flag being tested.
With GCC/G++, diagnostics for wrong-language or otherwise unsupported warning
options can be order-sensitive, so a warning emitted for the tested flag may not
be promoted to an error when -Werror appears later on the command line. As a
result, the probe could succeed even though the flag should have been rejected.

This change initializes add_gnu_werror explicitly and places -Werror before the
candidate flag in the probe command, so GNU compilers fail these checks
reliably. It fixes false positives during configure-time flag detection,
especially for warning options that are valid in C but not C++.

To highlight how the behavior correct here are two one liners:
printf 'int main(){return 0;}\n' | g++-15 -Wmissing-prototypes -Werror -x c++ -
printf 'int main(){return 0;}\n' | g++-15 -Werror -Wmissing-prototypes -x c++ -

ax_boost_python.m4: try versioned boost_python first
Multiple boot_python libraries might be installed on the system. As of
March 2026 Ubuntu resolute has libraries for Python 3.13 and 3.14:

```
$ ls -1 /usr/lib/x86_64-linux-gnu/libboost_python*.so*
/usr/lib/x86_64-linux-gnu/libboost_python313.so.1.90.0
/usr/lib/x86_64-linux-gnu/libboost_python314.so.1.90.0
```

This results in picking the wrong version:

```
checking for Python include path... -I/usr/include/python3.14
checking for Python library path... -L/usr/lib/x86_64-linux-gnu -lpython3.14
checking for Python site-packages path... /usr/lib/python3.14/site-packages
checking for Python platform specific site-packages path...
/usr/lib/python3.14/site-packages
checking python extra libraries... -ldl -lm
checking python extra linking flags... -Xlinker -export-dynamic -Wl,-O1
-Wl,-Bsymbolic-functions
checking consistency of all components of python development environment... yes
checking whether the Boost::Python library is available... yes
checking whether boost_python is the correct library... no
checking whether boost_python313 is the correct library... yes
```

So try a versioned boost_python version first before trying all
available. The for loop will try `boost_python` last anyway.

Bug-Ubuntu: https://launchpad.net/bugs/2143679

ax_prog_bison_version.m4: fix incorrect description
If the bison version is greater than or equal to the version indicated,
commands in `ACTION-IF-TRUE` are executed, otherwise commands in
`ACTION-IF-FALSE` are executed. Update serial to 4.

ax_code_coverage: use --coverage
This GCC option has been available for 20 years, so no need to use the
low-level options it implies.

As a result, switch (back) to using CODE_COVERAGE_LDFLAGS, retaining
CODE_COVERAGE_LIBS for backwards compatibility with earlier versions of this
macro.

AX_CODE_COVERAGE: fix documentation
For automake, we add libraries (*_LIBS variables) to my_program_LDADD or
my_library_LIBADD (not my_program_LIBS).

AX_LIB_READLINE: remove a spurious line from the example usage code

ax_python.m4: add new python version
Projects depending on ax_python detection may fail on systems with latest python
version (3.13)

Add this new version to the list of searched versions

AX_PKG_CHECK_MODULES: Remove extra whitespace from PUBLIC-MODULES and PRIVATE-
MODULES arguments so it doesn't appear in the configure output.

Don't embed build timestamp for AX_AM_MACROS*.
Revert "Add LuaJIT support to AX_PROG_LUA macro"

Merge pull request #317 from rmenke/rmenke/libgcov-check
Make use of libgcov conditional.

Merge pull request #316 from hoodmane/float-words-emscripten-fix
AX_C_FLOAT_WORDS_BIGENDIAN: fix bug with Emscripten target

Make use of libgcov conditional.
Not all operating systems have libgcov as a separate library.  Only
add the library flag if the symbol is not already available.

AX_C_FLOAT_WORDS_BIGENDIAN: fix bug with Emscripten target
Commit 23be7ccd7f306fbc73b3f33e2f5ead716d120eef "Fix AX_C_FLOAT_WORDS_BIGENDIAN
fails whenever interprocedural optimization is enabled." introduced a regression
on the Emscripten target because it switched from grepping the object file where
the float definitely will live, to grepping conftest$EXEEXT which in the case of
Emscripten will be conftest.js but the float is in conftest.wasm. This problem
is unique to Emscripten, it is not present on any other webassembly platform.

To fix, grep `conftest*` for the float.

Merge pull request #291 from eli-schwartz/which-hunt
patch #10416: Drop unreliable dependency on `which` program, publicize settable
variables in --help

ax_switch_flags.m4: properly quote m4_fatal
It needs to only run as an argument of m4_if, not all the time.

Fixes: 2adff78e224c908fd58df91852c8301c25777a8f

ax_check_glx.m4: properly quote m4_fatal
It needs to only run as an argument of m4_if, not all the time.

Fixes: 40ca66e7e52bb63e3eee2514855fcf3ad2df7673

ax_check_gl.m4: properly quote m4_fatal
It needs to only run as an argument of m4_if, not all the time.

Fixes: 753493bf7e251997f02559b98fc599d4a337d8cd
Bug: https://bugs.gentoo.org/941845

Merge pull request #311 from ojwb/AX_CXX_COMPILE_STDCXX-add-missing-quoting
AX_CXX_COMPILE_STDCXX: Add missing quoting

AX_CXX_COMPILE_STDCXX: Add missing quoting
5b0d43b767bf3f800f97892905b6d1ba50150f1a added quoting to the
definitions of _AX_CXX_COMPILE_STDCXX_testbody_11, etc
but _AX_CXX_COMPILE_STDCXX_testbody_23 was missed.  I haven't found
a situation in which this quoting actually makes a difference, but it
does seem more correct to quote here and it really should be done
consistently for all the _AX_CXX_COMPILE_STDCXX_testbody_* definitions.

See #308

Fix AX_CPU_FREQ
- Cache variables must contain _cv_ to be cached otherwise this warning
  is emitted when generating configure script:

  AC_CACHE_VAL(ax_cpu_freq, ...): suspicious cache-id, must contain _cv_
  to be cached

- Arguments quoted
- CPU_FREQ defined to CPU frequency only when it could be determined to
  avoid defining the preprocessor macro to value unknown.
- Files with conftest in their name are already automatically removed by
  Autoconf when finishing the test, so redundant rm -f removed.

Merge pull request #296 from Explorer09/ax-prog-cc-for-build
AX_PROG_CC_FOR_BUILD patches that fix BUILD_{EXE,OBJ}EXT (Autoconf 2.70)

ax_prog_cc_for_build: Support ac_{,cv_}build_prog_cc_stdc
Improve compatibility with Autoconf 2.70 and later. Add support for
these variables for indicating build compiler capabilities:

ax_prog_cc_for_build: Fix ac_cv_prog_cc_c{99,11} regression
Fix regression where the ac_cv_prog_cc_c99 and ac_cv_prog_cc_c11 macros
are not popped after the AX_PROG_CC_FOR_BUILD call. This can cause
subsequents calls of AC_PROG_CC to use wrong cache variables to
indicate C standard support.

(Regression from serial 19 (16790f97456a6c9b4319dd6ef7b73c9ebc8cae84).
Note: It's unlikely for projects to call AC_PROG_CC again after
AX_PROG_CC_FOR_BUILD, but such usage is valid.)

ax_prog_cc_for_build: Tweak ac_cv_c_compiler_gnu code
Adjust the code of setting ac_cv_c_compiler_gnu to align with the code
of ac_cv_exeext and ac_cv_objext. The solution is now permanent rather
than just a workaround.

ax_prog_cc_for_build: Fix BUILD_{EXE,OBJ}EXT for Autoconf 2.70
Autoconf 2.70 introduced a change in AC_SUBST behavior that the variable
name in AC_SUBST no longer gets macro expanded. This breaks the rename
syntaxes of BUILD_EXEEXT and BUILD_OBJEXT in AX_PROG_CC_FOR_BUILD.
Change to an alternative approach of assigning BUILD_EXEEXT and
BUILD_OBJEXT manually. The values of EXEEXT and OBJEXT have to be fixed
too at the end of the AX_PROG_CC_FOR_BUILD code.

Revert broken part of commit 5b0d43b767bf3f800f97892905b6d1ba50150f1a
This commit breaks AX_CXX_COMPILE_STDCXX noext/ext option handling, which
caused
"AX_CXX_COMPILE_STDCXX(20, [noext], [optional])"
to result in
"checking whether g++ supports C++20 features with -std=gnu++20... yes"
which is not the desired outcome when using "noext".
It should check for "-std=c++20" instead for "-std=gnu++20", as it did before.

See
< #issuecomment-2416443298>
and
<https://github.com/autoconf-archive/autoconf-
archive/commit/5b0d43b767bf3f800f97892905b6d1ba50150f1a#commitcomment-147999469>
.

ax_have_qt: migrate from hand-rolled path lookups with `which` to AC_PATH_PROG
The "which" utility is not guaranteed to be installed either, and if it
is, its behavior is not portable either. This means that when Qt is
installed, the `which` check will report a fatal error because the which
tool did not exist and the shell returned a nonzero status when
attempting to fork+exec. If it did exist, it might not be an
implementation of `which` that returns nonzero when commands do not
exist.

The general scripting suggestion is to use the "command -v" shell
builtin is required to exist in all POSIX 2008 compliant shells, and is
thus guaranteed to work everywhere.

For some in-depth discussions on the topic, see:
- https://mywiki.wooledge.org/BashFAQ/081
- https://unix.stackexchange.com/questions/85249/why-not-use-which-what-to-use-
  then/85250#85250

Examples of open-source shells likely to be installed as /bin/sh on
Linux, which implement the 15-year-old standard: ash, bash, busybox,
dash, ksh, mksh and zsh.

Since this is an autoconf extension, however, autoconf provides its own
guarantees: you are always supposed to use AC_PATH_PROG, which is
guaranteed to generate code which does the right thing, and in
particular tends to work even on systems which predate POSIX. It
officially becomes autoconf's job to make sure path detection works.

This has some convenient knock-on effects. In particular, we now permit
users to specify the path via $QT_* variables, which are documented
inline as being set and are now documented as publicly settable too.
This was even already the case with qmake.

ax_have_qt: fix documentation bug for QMAKE description
Fallout from commit c76565884702b1ef663e66a17023b42032d397d3. Using
shell quotes around autoconf macro parameters leads to literal
double-quote chars appearing in ./configure --help output, in this case.

ax_llvm: migrate from hand-rolled path lookups with `which` to AC_PATH_PROG
The "which" utility is not guaranteed to be installed either, and if it
is, its behavior is not portable either. This means that when
llvm-config is installed, the `which` check will report a fatal error
because the which tool did not exist and the shell returned a nonzero
status when attempting to fork+exec. If it did exist, it might not be an
implementation of `which` that returns nonzero when commands do not
exist.

The general scripting suggestion is to use the "command -v" shell
builtin is required to exist in all POSIX 2008 compliant shells, and is
thus guaranteed to work everywhere.

For some in-depth discussions on the topic, see:
- https://mywiki.wooledge.org/BashFAQ/081
- https://unix.stackexchange.com/questions/85249/why-not-use-which-what-to-use-
  then/85250#85250

Examples of open-source shells likely to be installed as /bin/sh on
Linux, which implement the 15-year-old standard: ash, bash, busybox,
dash, ksh, mksh and zsh.

Since this is an autoconf extension, however, autoconf provides its own
guarantees: you are always supposed to use AC_PATH_PROG, which is
guaranteed to generate code which does the right thing, and in
particular tends to work even on systems which predate POSIX. It
officially becomes autoconf's job to make sure path detection works.

This has some convenient knock-on effects. In particular, we now permit
users to specify the path via $LLVM_CONFIG, which is a somewhat standard
approach, and we document it as well.

ax_llvm: fix longstanding documentation bug for --with-llvm=DIR
It accepts a filename, not a directory name, so say that.

--===============3650272502049506903==
Content-Type: application/octet-stream
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
 filename="0001-autoconf-archive-upgrade-2024.10.16-2026.11.11.patch"

RnJvbSA3ZTBmN2Q1MjFiZjJlODNlOTdiODExMWNmMDAwZWQ3ODI0YzEzMGNhIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBVcGdyYWRlIEhlbHBlciA8YXVoQHlvY3RvcHJvamVjdC5vcmc+
CkRhdGU6IEZyaSwgNCBEZWMgMjAyNiAxMzoxNDo1OCArMDAwMApTdWJqZWN0OiBbUEFUQ0hdIGF1
dG9jb25mLWFyY2hpdmU6IHVwZ3JhZGUgMjAyNC4xMC4xNiAtPiAyMDI2LjExLjExCgojIENvcHly
aWdodCAoYykgMjAyNiBBdXRvY29uZiBBcmNoaXZlIE1haW50YWluZXJzIDxhdXRvY29uZi1hcmNo
aXZlLQptYWludGFpbmVyc0BnbnUub3JnPgoKTWVyZ2UgcHVsbCByZXF1ZXN0ICMzMTggZnJvbSBh
dXRvY29uZi1hcmNoaXZlL3JldmVydC0yODgtbHVhaml0ClJldmVydCAiQWRkIEx1YUpJVCBzdXBw
b3J0IHRvIEFYX1BST0dfTFVBIG1hY3JvIgoKTWVyZ2UgcHVsbCByZXF1ZXN0ICMzMjcgZnJvbSBy
cnRob21hcy9jb2RlX2NvdmVyYWdlLWRvYwpBWF9DT0RFX0NPVkVSQUdFOiBmaXggZG9jdW1lbnRh
dGlvbgoKQVhfUFRIUkVBRDogRml4IHB0aHJlYWQgZGV0ZWN0aW9uIG9uIFNvbGFyaXMgMTEuNApB
WF9QVEhSRUFEIGZhaWxzIHRvIGRldGVjdCBwdGhyZWFkIHN1cHBvcnQgb24gU29sYXJpcyAxMS40
LiAgVGhpcyB3YXMKb3JpZ2luYWxseSBub3RpY2VkIHdpdGggdGhlIGNvcHkgb2YgYXhfcHRocmVh
ZC5tNCBpbiB0aGUgR0NDIHNvdXJjZSB0cmVlOgoKYnVpbGQ6IEZpeCBheF9wdGhyZWFkLm00IG9u
IFNvbGFyaXMgMTEuNApodHRwczovL2djYy5nbnUub3JnL3BpcGVybWFpbC9nY2MtcGF0Y2hlcy8y
MDI2LU1heS83MTY4NTAuaHRtbAoKSXQgdHVybnMgb3V0IHRoZSBwcm9ibGVtIGlzIHRoYXQgQVhf
UFRIUkVBRCBleHBlY3RzIF9SRUVOVFJBTlQgdG8gYmUKZGVmaW5lZCBvbiBTb2xhcmlzLiAgSG93
ZXZlciwgYXMgZGVzY3JpYmVkIGluCgpodHRwczovL2djYy5nbnUub3JnL2djYy0xNi9wb3J0aW5n
X3RvLmh0bWwjc29sYXJpcwphbmQKR29vZGJ5ZSAoQW5kIEdvb2QgUmlkZGFuY2UpIHRvIC1tdCAt
YW5kIC1EX1JFRU5UUkFOVApodHRwczovL3d3dy5saW5rZXItYWxpZW5zLm9yZy9ibG9ncy9hbGkv
ZW50cnkvbXRyZWVudHJhbnQvCgpyZWZlcmVuY2VkIGZyb20gdGhlcmUsIFNvbGFyaXMgMTEuNCBy
ZW1vdmVkIHJlZmVyZW5jZXMgdG8gX1JFRU5UUkFOVCBmcm9tCnRoZSBTb2xhcmlzIHN5c3RlbSBo
ZWFkZXJzLiAgR2l2ZW4gdGhhdCwgR0NDIDE2IG5vIGxvbmdlcnMgZGVmaW5lcyBpdCB3aXRoCi1w
dGhyZWFkLgoKVGhpcyBzdGFydGVkIHdoZW4gbGlicHRocmVhZCB3YXMgZm9sZGVkIGludG8gbGli
YyBpbiBTb2xhcmlzIDExLgoKSG93ZXZlciwgQVhfUFRIUkVBRCBleHBlY3RzIF9SRUVOVFJBTlQg
dG8gYmUgZGVmaW5lZCBpbiBtdWx0aXRocmVhZGVkCnByb2dyYW1zIG9uIFNvbGFyaXMsIHdoaWNo
IGlzIG5vIGxvbmdlciB0cnVlLiAgVG8gZGV0ZWN0IHRoZSBzaXR1YXRpb24sCnRoaXMgcGF0Y2gg
Y2hlY2tzIGZvciBYUEc3IHN1cHBvcnQgd2hpY2ggd2FzIGludHJvZHVjZWQgdG9nZXRoZXIgd2l0
aCB0aG9zZQpjaGFuZ2VzIGluIFNvbGFyaXMgMTEuNC4KCkhvd2V2ZXIsIHRoZSBfUkVFTlRSQU5U
IGNoZWNrIGlzIGR1YmlvdXMgYXQgYmVzdC4gIElmIGEgZmVhdHVyZSBpc24ndApkZXRlY3RlZCwg
dGhpcyBtYXkgYmUgYmVjYXVzZSB0aGUgY29ycmVzcG9uZGluZyBmZWF0dXJlIHRlc3QgbWFjcm9z
IGlzbid0CmRlZmluZWQuICBIb3dldmVyLCB0aGUgcmV2ZXJzZSBpcyBub3QgdHJ1ZTogYSBmZWF0
dXJlIHdheSB3ZWxsIGJlIGF2YWlsYWJsZQpiZSBkZWZhdWx0IHdpdGhvdXQgYW55IGZlYXR1cmUg
dGVzdCBtYWNyby4KClRoZSBmaXggd2FzIHRlc3RlZCBpbiB0aGUgR0NDIHRyZWUgYXMgZGVzY3Jp
YmVkIGFib3ZlLCBhbmQgbWFudWFsbHkgb24KU29sYXJpcyAxMS4zIHdoZXJlIF9SRUVOVFJBTlQg
aXMgc3RpbGwgcmVmZXJlbmNlZCBhbmQgbmVlZGVkLgoKQ2xvc2VzICMzNDEuCgpheF9saWJfaGRm
NS5tNDogIGZpeCAiVGhlIG1hY3JvICdBQ19IQVZFX0xJQlJBUlknIGlzIG9ic29sZXRlLiIKLSBm
cm9tCiAgaHR0cHM6Ly93d3cuZ251Lm9yZy9zb2Z0d2FyZS9hdXRvY29uZi9tYW51YWwvYXV0b2Nv
bmYtMi42OS9odG1sX25vZGUvT2Jzb2xldGUtCiAgTWFjcm9zLmh0bWwgcmVwbGFjZWQgd2l0aCBB
Q19DSEVDS19MSUIKCkNsb3NlcyAjMzQyLgoKTWVyZ2UgcHVsbCByZXF1ZXN0ICMzMjMgZnJvbSBq
YXM0NzExL2F2b2lkLXRpbWVzdGFtcHMKRG9uJ3QgZW1iZWQgYnVpbGQgdGltZXN0YW1wIGZvciBB
WF9BTV9NQUNST1MqLgoKTWVyZ2UgcHVsbCByZXF1ZXN0ICMzMjUgZnJvbSB1Y2tlbG1hbi1zZi9m
aXhfYXhfcGtnX2NoZWNrX21vZHVsZXNfd2hpdGVzcGFjZQpBWF9QS0dfQ0hFQ0tfTU9EVUxFUzog
UmVtb3ZlIGV4dHJhIHdoaXRlc3BhY2UgZnJvbSBQVUJMSUMtTU9EVUxFUyBhbmQgUFJJVkFURS0K
TU9EVUxFUyBhcmd1bWVudHMKCk1lcmdlIHB1bGwgcmVxdWVzdCAjMzI2IGZyb20gVHJvcGljYW8v
cGF0Y2gtMQpheF9weXRob24ubTQ6IGFkZCBuZXcgcHl0aG9uIHZlcnNpb24KCk1lcmdlIHB1bGwg
cmVxdWVzdCAjMzMzIGZyb20gRGFuaWVsRVNjaGVyemVyL3BhdGNoLTEKYXhfcHJvZ19iaXNvbl92
ZXJzaW9uLm00OiBmaXggaW5jb3JyZWN0IGRlc2NyaXB0aW9uCgpNZXJnZSBwdWxsIHJlcXVlc3Qg
IzMzNSBmcm9tIGJkcnVuZy9ib29zdF9weXRob24KYXhfYm9vc3RfcHl0aG9uLm00OiB0cnkgdmVy
c2lvbmVkIGJvb3N0X3B5dGhvbiBmaXJzdAoKTWVyZ2UgcHVsbCByZXF1ZXN0ICMzMzYgZnJvbSBC
cmlhbkFrZXIvYXhfY2hlY2tfY29tcGlsZV9mbGFnCkFYX0NIRUNLX0NPTVBJTEVfRkxBRyBpbmNv
cnJlY3RseSBhY2NlcHRzIHdhcm5pbmcgZmxhZ3Mgd2l0aCBHTlUgY29tcGlsZXJzCgpBWF9HQ0Nf
VkFSX0FUVFJJQlVURTogYWRkIGEgY2FzZSBmb3Igbm9uc3RyaW5nCldpdGhvdXQgb25lIHRoZSBh
dHRyaWJ1dGUgZmFsbHMgdG8gdGhlIGdlbmVyaWMgZmFsbGJhY2ssIHdoaWNoIGRlY2xhcmVzCmFu
IGludDoKCiAgICBpbnQgZm9vIF9fYXR0cmlidXRlX18oKG5vbnN0cmluZykpOwoKbm9uc3RyaW5n
IG9ubHkgYXBwbGllcyB0byBhcnJheXMgYW5kIHBvaW50ZXJzIG9mIGNoYXJhY3RlciB0eXBlLCBz
byB0aGUKY29tcGlsZXIgaWdub3JlcyBpdCB0aGVyZSBhbmQgd2FybnM6CgogICAgd2FybmluZzog
J25vbnN0cmluZycgYXR0cmlidXRlIGlnbm9yZWQgb24gb2JqZWN0cyBvZiB0eXBlICdpbnQnCiAg
ICBbLVdhdHRyaWJ1dGVzXQoKVGhlIG1hY3JvIHJlYWRzIGFueSB3YXJuaW5nIGFzIHRoZSBhdHRy
aWJ1dGUgYmVpbmcgdW5zdXBwb3J0ZWQsIHNvIHRoZQpjaGVjayBhbnN3ZXJzIG5vIG9uIGV2ZXJ5
IGNvbXBpbGVyLCBpbmNsdWRpbmcgdGhlIG9uZXMgdGhhdCBzdXBwb3J0IGl0LgoKVGVzdCBpdCBv
biBhIGNoYXIgYXJyYXkgaW5zdGVhZCwgd2hpY2ggaXMgd2hhdCB0aGUgYXR0cmlidXRlIGlzIGZv
ci4KQ2hlY2tlZCBhZ2FpbnN0IGdjYyAxNSwgZ2NjIDE2IGFuZCBjbGFuZyAyMi4KCmF4X2N4eF9j
b21waWxlX3N0ZGN4eC5tNDogZml4IC1XdW51c2VkIGlzc3VlIHdpdGggQysrLTE3IGZlYXR1cmUg
dGVzdApTb21lIHByb2plY3RzIG1heSBwYXNzIGAtV3VudXNlZCAtV2Vycm9yYCBpbiBhcyBDWFgv
Q1hYRkxBR1MsIHJlc3VsdGluZwppbiBhIGJ1aWxkIGZhaWx1cmUgd2hlbiBydW5uaW5nIHRoZSBD
KystMTcgZmVhdHVyZSB0ZXN0cyB0aGF0IGNvbmZpcm0gdGhhdApgY29uc3RleHByYCBsYW1iZGFz
IGFyZSBzdXBwb3J0ZWQuCgpVc2UgYHN0YXRpY19hc3NlcnRgIHRvIHRlc3QgdGhlIHZhbHVlIHNl
dCBpbiB0aGUgdGVzdCwgbXV0aW5nIHRoZSAtV3VudXNlZAppc3N1ZSBmb3VuZCBieSB0aGUgY29t
cGlsZXIuCgpBWF9DSEVDS19DT01QSUxFX0ZMQUcgaW5jb3JyZWN0bHkgYWNjZXB0IHVuc3VwcG9y
dGVkIHdhcm5pbmcgZmxhZ3Mgd2l0aCBHTlUKY29tcGlsZXJzCkFYX0NIRUNLX0NPTVBJTEVfRkxB
RyBjb3VsZCBpbmNvcnJlY3RseSBhY2NlcHQgdW5zdXBwb3J0ZWQgd2FybmluZyBmbGFncyB3aXRo
CkdOVSBjb21waWxlcnMgYmVjYXVzZSBpdCBhcHBlbmRlZCAtV2Vycm9yIGFmdGVyIHRoZSBjYW5k
aWRhdGUgZmxhZyBiZWluZyB0ZXN0ZWQuCldpdGggR0NDL0crKywgZGlhZ25vc3RpY3MgZm9yIHdy
b25nLWxhbmd1YWdlIG9yIG90aGVyd2lzZSB1bnN1cHBvcnRlZCB3YXJuaW5nCm9wdGlvbnMgY2Fu
IGJlIG9yZGVyLXNlbnNpdGl2ZSwgc28gYSB3YXJuaW5nIGVtaXR0ZWQgZm9yIHRoZSB0ZXN0ZWQg
ZmxhZyBtYXkgbm90CmJlIHByb21vdGVkIHRvIGFuIGVycm9yIHdoZW4gLVdlcnJvciBhcHBlYXJz
IGxhdGVyIG9uIHRoZSBjb21tYW5kIGxpbmUuIEFzIGEKcmVzdWx0LCB0aGUgcHJvYmUgY291bGQg
c3VjY2VlZCBldmVuIHRob3VnaCB0aGUgZmxhZyBzaG91bGQgaGF2ZSBiZWVuIHJlamVjdGVkLgoK
VGhpcyBjaGFuZ2UgaW5pdGlhbGl6ZXMgYWRkX2dudV93ZXJyb3IgZXhwbGljaXRseSBhbmQgcGxh
Y2VzIC1XZXJyb3IgYmVmb3JlIHRoZQpjYW5kaWRhdGUgZmxhZyBpbiB0aGUgcHJvYmUgY29tbWFu
ZCwgc28gR05VIGNvbXBpbGVycyBmYWlsIHRoZXNlIGNoZWNrcwpyZWxpYWJseS4gSXQgZml4ZXMg
ZmFsc2UgcG9zaXRpdmVzIGR1cmluZyBjb25maWd1cmUtdGltZSBmbGFnIGRldGVjdGlvbiwKZXNw
ZWNpYWxseSBmb3Igd2FybmluZyBvcHRpb25zIHRoYXQgYXJlIHZhbGlkIGluIEMgYnV0IG5vdCBD
KysuCgpUbyBoaWdobGlnaHQgaG93IHRoZSBiZWhhdmlvciBjb3JyZWN0IGhlcmUgYXJlIHR3byBv
bmUgbGluZXJzOgpwcmludGYgJ2ludCBtYWluKCl7cmV0dXJuIDA7fVxuJyB8IGcrKy0xNSAtV21p
c3NpbmctcHJvdG90eXBlcyAtV2Vycm9yIC14IGMrKyAtCnByaW50ZiAnaW50IG1haW4oKXtyZXR1
cm4gMDt9XG4nIHwgZysrLTE1IC1XZXJyb3IgLVdtaXNzaW5nLXByb3RvdHlwZXMgLXggYysrIC0K
CmF4X2Jvb3N0X3B5dGhvbi5tNDogdHJ5IHZlcnNpb25lZCBib29zdF9weXRob24gZmlyc3QKTXVs
dGlwbGUgYm9vdF9weXRob24gbGlicmFyaWVzIG1pZ2h0IGJlIGluc3RhbGxlZCBvbiB0aGUgc3lz
dGVtLiBBcyBvZgpNYXJjaCAyMDI2IFVidW50dSByZXNvbHV0ZSBoYXMgbGlicmFyaWVzIGZvciBQ
eXRob24gMy4xMyBhbmQgMy4xNDoKCmBgYAokIGxzIC0xIC91c3IvbGliL3g4Nl82NC1saW51eC1n
bnUvbGliYm9vc3RfcHl0aG9uKi5zbyoKL3Vzci9saWIveAoKW0NoYW5nZWxvZyB0cnVuY2F0ZWQg
YXMgaXQgZXhjZWVkcyA1MDAwIGNoYXJhY3RlcnM7CnRoZSBmdWxsIGNoYW5nZWxvZyBjYW4gYmUg
Zm91bmQgaW4gYW4gYXR0YWNobWVudCB0byB0aGUgQVVIIGVtYWlsXQotLS0KIC4uLmRhYTNkYTBl
YjFhMjU2ZmRhNjMxODY3ZTE5MzQ1ZDVmNmUzYS5wYXRjaCB8IDMzIC0tLS0tLS0tLS0tLS0tLS0K
IC4uLjIyNmEyZmUzOTgwMzg4YWJmZmQ2ZGUyNWVkNmI5NTkxY2NlMy5wYXRjaCB8IDM5IC0tLS0t
LS0tLS0tLS0tLS0tLS0KIC4uLjhkOWUzZWFkNTJmOTk4NTM1Yjg2Yzc2MzA2NWM1YjQ1Y2M1OS5w
YXRjaCB8IDM4IC0tLS0tLS0tLS0tLS0tLS0tLQogLi4uMC4xNi5iYiA9PiBhdXRvY29uZi1hcmNo
aXZlXzIwMjYuMTEuMTEuYmJ9IHwgIDUgKy0tCiA0IGZpbGVzIGNoYW5nZWQsIDEgaW5zZXJ0aW9u
KCspLCAxMTQgZGVsZXRpb25zKC0pCiBkZWxldGUgbW9kZSAxMDA2NDQgbWV0YS9yZWNpcGVzLWRl
dnRvb2xzL2F1dG9jb25mLWFyY2hpdmUvYXV0b2NvbmYtYXJjaGl2ZS8zYTIzZGFhM2RhMGViMWEy
NTZmZGE2MzE4NjdlMTkzNDVkNWY2ZTNhLnBhdGNoCiBkZWxldGUgbW9kZSAxMDA2NDQgbWV0YS9y
ZWNpcGVzLWRldnRvb2xzL2F1dG9jb25mLWFyY2hpdmUvYXV0b2NvbmYtYXJjaGl2ZS80MjdlMjI2
YTJmZTM5ODAzODhhYmZmZDZkZTI1ZWQ2Yjk1OTFjY2UzLnBhdGNoCiBkZWxldGUgbW9kZSAxMDA2
NDQgbWV0YS9yZWNpcGVzLWRldnRvb2xzL2F1dG9jb25mLWFyY2hpdmUvYXV0b2NvbmYtYXJjaGl2
ZS9lMjVmOGQ5ZTNlYWQ1MmY5OTg1MzViODZjNzYzMDY1YzViNDVjYzU5LnBhdGNoCiByZW5hbWUg
bWV0YS9yZWNpcGVzLWRldnRvb2xzL2F1dG9jb25mLWFyY2hpdmUve2F1dG9jb25mLWFyY2hpdmVf
MjAyNC4xMC4xNi5iYiA9PiBhdXRvY29uZi1hcmNoaXZlXzIwMjYuMTEuMTEuYmJ9ICg2NCUpCgpk
aWZmIC0tZ2l0IGEvbWV0YS9yZWNpcGVzLWRldnRvb2xzL2F1dG9jb25mLWFyY2hpdmUvYXV0b2Nv
bmYtYXJjaGl2ZS8zYTIzZGFhM2RhMGViMWEyNTZmZGE2MzE4NjdlMTkzNDVkNWY2ZTNhLnBhdGNo
IGIvbWV0YS9yZWNpcGVzLWRldnRvb2xzL2F1dG9jb25mLWFyY2hpdmUvYXV0b2NvbmYtYXJjaGl2
ZS8zYTIzZGFhM2RhMGViMWEyNTZmZGE2MzE4NjdlMTkzNDVkNWY2ZTNhLnBhdGNoCmRlbGV0ZWQg
ZmlsZSBtb2RlIDEwMDY0NAppbmRleCA2NGQ3Mzc4MWQzLi4wMDAwMDAwMDAwCi0tLSBhL21ldGEv
cmVjaXBlcy1kZXZ0b29scy9hdXRvY29uZi1hcmNoaXZlL2F1dG9jb25mLWFyY2hpdmUvM2EyM2Rh
YTNkYTBlYjFhMjU2ZmRhNjMxODY3ZTE5MzQ1ZDVmNmUzYS5wYXRjaAorKysgL2Rldi9udWxsCkBA
IC0xLDMzICswLDAgQEAKLUZyb20gM2EyM2RhYTNkYTBlYjFhMjU2ZmRhNjMxODY3ZTE5MzQ1ZDVm
NmUzYSBNb24gU2VwIDE3IDAwOjAwOjAwIDIwMDEKLUZyb206IEVsaSBTY2h3YXJ0eiA8ZXNjaHdh
cnR6OTNAZ21haWwuY29tPgotRGF0ZTogU2F0LCAxOSBPY3QgMjAyNCAyMTo1ODo1MiAtMDQwMAot
U3ViamVjdDogW1BBVENIXSBheF9zd2l0Y2hfZmxhZ3MubTQ6IHByb3Blcmx5IHF1b3RlIG00X2Zh
dGFsCi0KLUl0IG5lZWRzIHRvIG9ubHkgcnVuIGFzIGFuIGFyZ3VtZW50IG9mIG00X2lmLCBub3Qg
YWxsIHRoZSB0aW1lLgotCi1GaXhlczogMmFkZmY3OGUyMjRjOTA4ZmQ1OGRmOTE4NTJjODMwMWMy
NTc3N2E4ZgotCi1VcHN0cmVhbS1TdGF0dXM6IEJhY2twb3J0IFtodHRwczovL2dpdGh1Yi5jb20v
YXV0b2NvbmYtYXJjaGl2ZS9hdXRvY29uZi1hcmNoaXZlL2NvbW1pdC8zYTIzZGFhM2RhMGViMWEy
NTZmZGE2MzE4NjdlMTkzNDVkNWY2ZTNhXQotCi1TaWduZWQtb2ZmLWJ5OiBNYXJrdXMgVm9sayA8
Zl9sX2tAdC1vbmxpbmUuZGU+Ci0tLS0KLSBtNC9heF9zd2l0Y2hfZmxhZ3MubTQgfCA0ICsrLS0K
LSAxIGZpbGUgY2hhbmdlZCwgMiBpbnNlcnRpb25zKCspLCAyIGRlbGV0aW9ucygtKQotCi1kaWZm
IC0tZ2l0IGEvbTQvYXhfc3dpdGNoX2ZsYWdzLm00IGIvbTQvYXhfc3dpdGNoX2ZsYWdzLm00Ci1p
bmRleCBkYzc5ZDFlOS4uNzc3YWViMGIgMTAwNjQ0Ci0tLS0gYS9tNC9heF9zd2l0Y2hfZmxhZ3Mu
bTQKLSsrKyBiL200L2F4X3N3aXRjaF9mbGFncy5tNAotQEAgLTM2LDEwICszNiwxMCBAQAotICMg
ICBhbmQgdGhpcyBub3RpY2UgYXJlIHByZXNlcnZlZC4gVGhpcyBmaWxlIGlzIG9mZmVyZWQgYXMt
aXMsIHdpdGhvdXQgYW55Ci0gIyAgIHdhcnJhbnR5LgotIAotLSNzZXJpYWwgNQotKyNzZXJpYWwg
NgotIAotIEFDX0RFRlVOKFtBWF9TV0lUQ0hfRkxBR1NdLCBbCi0tICBtNF9pZigkMSwgW10sIG00
X2ZhdGFsKFskMDogbmFtZXNwYWNlIGlzIGVtcHR5XSkpCi0rICBtNF9pZigkMSwgW10sIFttNF9m
YXRhbChbJDA6IG5hbWVzcGFjZSBpcyBlbXB0eV0pXSkKLSAgIEFDX1JFUVVJUkUoQVhfU0FWRV9G
TEFHUykKLSAgIEFDX1JFUVVJUkUoQVhfUkVTVE9SRV9GTEFHUykKLSAgIEFYX1NBVkVfRkxBR1Mo
JDFbXSkKZGlmZiAtLWdpdCBhL21ldGEvcmVjaXBlcy1kZXZ0b29scy9hdXRvY29uZi1hcmNoaXZl
L2F1dG9jb25mLWFyY2hpdmUvNDI3ZTIyNmEyZmUzOTgwMzg4YWJmZmQ2ZGUyNWVkNmI5NTkxY2Nl
My5wYXRjaCBiL21ldGEvcmVjaXBlcy1kZXZ0b29scy9hdXRvY29uZi1hcmNoaXZlL2F1dG9jb25m
LWFyY2hpdmUvNDI3ZTIyNmEyZmUzOTgwMzg4YWJmZmQ2ZGUyNWVkNmI5NTkxY2NlMy5wYXRjaApk
ZWxldGVkIGZpbGUgbW9kZSAxMDA2NDQKaW5kZXggOGE4NmQwYTRkOC4uMDAwMDAwMDAwMAotLS0g
YS9tZXRhL3JlY2lwZXMtZGV2dG9vbHMvYXV0b2NvbmYtYXJjaGl2ZS9hdXRvY29uZi1hcmNoaXZl
LzQyN2UyMjZhMmZlMzk4MDM4OGFiZmZkNmRlMjVlZDZiOTU5MWNjZTMucGF0Y2gKKysrIC9kZXYv
bnVsbApAQCAtMSwzOSArMCwwIEBACi1Gcm9tIDQyN2UyMjZhMmZlMzk4MDM4OGFiZmZkNmRlMjVl
ZDZiOTU5MWNjZTMgTW9uIFNlcCAxNyAwMDowMDowMCAyMDAxCi1Gcm9tOiBFbGkgU2Nod2FydHog
PGVzY2h3YXJ0ejkzQGdtYWlsLmNvbT4KLURhdGU6IFNhdCwgMTkgT2N0IDIwMjQgMjE6NTE6MzAg
LTA0MDAKLVN1YmplY3Q6IFtQQVRDSF0gYXhfY2hlY2tfZ2wubTQ6IHByb3Blcmx5IHF1b3RlIG00
X2ZhdGFsCi0KLUl0IG5lZWRzIHRvIG9ubHkgcnVuIGFzIGFuIGFyZ3VtZW50IG9mIG00X2lmLCBu
b3QgYWxsIHRoZSB0aW1lLgotCi1GaXhlczogNzUzNDkzYmY3ZTI1MTk5N2YwMjU1OWI5OGZjNTk5
ZDRhMzM3ZDhjZAotQnVnOiBodHRwczovL2J1Z3MuZ2VudG9vLm9yZy85NDE4NDUKLQotVXBzdHJl
YW0tU3RhdHVzOiBCYWNrcG9ydCBbaHR0cHM6Ly9naXRodWIuY29tL2F1dG9jb25mLWFyY2hpdmUv
YXV0b2NvbmYtYXJjaGl2ZS9jb21taXQvNDI3ZTIyNmEyZmUzOTgwMzg4YWJmZmQ2ZGUyNWVkNmI5
NTkxY2NlM10KLQotU2lnbmVkLW9mZi1ieTogTWFya3VzIFZvbGsgPGZfbF9rQHQtb25saW5lLmRl
PgotLS0tCi0gbTQvYXhfY2hlY2tfZ2wubTQgfCA0ICsrLS0KLSAxIGZpbGUgY2hhbmdlZCwgMiBp
bnNlcnRpb25zKCspLCAyIGRlbGV0aW9ucygtKQotCi1kaWZmIC0tZ2l0IGEvbTQvYXhfY2hlY2tf
Z2wubTQgYi9tNC9heF9jaGVja19nbC5tNAotaW5kZXggODUwZDQwN2QuLjRjMmU0ZWZiIDEwMDY0
NAotLS0tIGEvbTQvYXhfY2hlY2tfZ2wubTQKLSsrKyBiL200L2F4X2NoZWNrX2dsLm00Ci1AQCAt
ODUsNyArODUsNyBAQAotICMgICBtb2RpZmllZCB2ZXJzaW9uIG9mIHRoZSBBdXRvY29uZiBNYWNy
bywgeW91IG1heSBleHRlbmQgdGhpcyBzcGVjaWFsCi0gIyAgIGV4Y2VwdGlvbiB0byB0aGUgR1BM
IHRvIGFwcGx5IHRvIHlvdXIgbW9kaWZpZWQgdmVyc2lvbiBhcyB3ZWxsLgotIAotLSNzZXJpYWwg
MjMKLSsjc2VyaWFsIDI0Ci0gCi0gIyBleGFtcGxlIGdsIHByb2dyYW0KLSBtNF9kZWZpbmUoW19B
WF9DSEVDS19HTF9QUk9HUkFNXSwKLUBAIC0xODcsNyArMTg3LDcgQEAgQUNfREVGVU4oW19BWF9D
SEVDS19HTF9MSU5LX0NWXSwKLSBBQ19ERUZVTihbX0FYX0NIRUNLX0dMX01BTlVBTF9MSUJTX0dF
TkVSSUNdLCBbCi0gICBBU19JRihbdGVzdCAtbiAiJEdMX0xJQlMiXSxbXSwgWwotICAgICBheF9j
aGVja19nbF9tYW51YWxfbGlic19nZW5lcmljX2V4dHJhX2xpYnM9IiQxIgotLSAgICBtNF9pZigk
MSwgW10sIG00X2ZhdGFsKFskMDogYXJndW1lbnQgbXVzdCBub3QgYmUgZW1wdHldKSkKLSsgICAg
bTRfaWYoJDEsIFtdLCBbbTRfZmF0YWwoWyQwOiBhcmd1bWVudCBtdXN0IG5vdCBiZSBlbXB0eV0p
XSkKLSAKLSAgICAgX0FYX0NIRUNLX0dMX1NBVkVfRkxBR1MoW0NGTEFHU10pCi0gICAgIEFDX1NF
QVJDSF9MSUJTKFtnbEJlZ2luXSxbJGF4X2NoZWNrX2dsX21hbnVhbF9saWJzX2dlbmVyaWNfZXh0
cmFfbGlic10sIFsKZGlmZiAtLWdpdCBhL21ldGEvcmVjaXBlcy1kZXZ0b29scy9hdXRvY29uZi1h
cmNoaXZlL2F1dG9jb25mLWFyY2hpdmUvZTI1ZjhkOWUzZWFkNTJmOTk4NTM1Yjg2Yzc2MzA2NWM1
YjQ1Y2M1OS5wYXRjaCBiL21ldGEvcmVjaXBlcy1kZXZ0b29scy9hdXRvY29uZi1hcmNoaXZlL2F1
dG9jb25mLWFyY2hpdmUvZTI1ZjhkOWUzZWFkNTJmOTk4NTM1Yjg2Yzc2MzA2NWM1YjQ1Y2M1OS5w
YXRjaApkZWxldGVkIGZpbGUgbW9kZSAxMDA2NDQKaW5kZXggOWUyNjg5MDEwZi4uMDAwMDAwMDAw
MAotLS0gYS9tZXRhL3JlY2lwZXMtZGV2dG9vbHMvYXV0b2NvbmYtYXJjaGl2ZS9hdXRvY29uZi1h
cmNoaXZlL2UyNWY4ZDllM2VhZDUyZjk5ODUzNWI4NmM3NjMwNjVjNWI0NWNjNTkucGF0Y2gKKysr
IC9kZXYvbnVsbApAQCAtMSwzOCArMCwwIEBACi1Gcm9tIGUyNWY4ZDllM2VhZDUyZjk5ODUzNWI4
NmM3NjMwNjVjNWI0NWNjNTkgTW9uIFNlcCAxNyAwMDowMDowMCAyMDAxCi1Gcm9tOiBFbGkgU2No
d2FydHogPGVzY2h3YXJ0ejkzQGdtYWlsLmNvbT4KLURhdGU6IFNhdCwgMTkgT2N0IDIwMjQgMjE6
NTc6MTYgLTA0MDAKLVN1YmplY3Q6IFtQQVRDSF0gYXhfY2hlY2tfZ2x4Lm00OiBwcm9wZXJseSBx
dW90ZSBtNF9mYXRhbAotCi1JdCBuZWVkcyB0byBvbmx5IHJ1biBhcyBhbiBhcmd1bWVudCBvZiBt
NF9pZiwgbm90IGFsbCB0aGUgdGltZS4KLQotRml4ZXM6IDQwY2E2NmU3ZTUyYmI2M2UzZWVlMjUx
NDg1NWZjZjNhZDJkZjc2NzMKLQotVXBzdHJlYW0tU3RhdHVzOiBCYWNrcG9ydCBbaHR0cHM6Ly9n
aXRodWIuY29tL2F1dG9jb25mLWFyY2hpdmUvYXV0b2NvbmYtYXJjaGl2ZS9jb21taXQvZTI1Zjhk
OWUzZWFkNTJmOTk4NTM1Yjg2Yzc2MzA2NWM1YjQ1Y2M1OV0KLQotU2lnbmVkLW9mZi1ieTogTWFy
a3VzIFZvbGsgPGZfbF9rQHQtb25saW5lLmRlPgotLS0tCi0gbTQvYXhfY2hlY2tfZ2x4Lm00IHwg
NCArKy0tCi0gMSBmaWxlIGNoYW5nZWQsIDIgaW5zZXJ0aW9ucygrKSwgMiBkZWxldGlvbnMoLSkK
LQotZGlmZiAtLWdpdCBhL200L2F4X2NoZWNrX2dseC5tNCBiL200L2F4X2NoZWNrX2dseC5tNAot
aW5kZXggYzc4OTBkOWMuLmI1MDI3ZjliIDEwMDY0NAotLS0tIGEvbTQvYXhfY2hlY2tfZ2x4Lm00
Ci0rKysgYi9tNC9heF9jaGVja19nbHgubTQKLUBAIC02MSw3ICs2MSw3IEBACi0gIyAgIG1vZGlm
aWVkIHZlcnNpb24gb2YgdGhlIEF1dG9jb25mIE1hY3JvLCB5b3UgbWF5IGV4dGVuZCB0aGlzIHNw
ZWNpYWwKLSAjICAgZXhjZXB0aW9uIHRvIHRoZSBHUEwgdG8gYXBwbHkgdG8geW91ciBtb2RpZmll
ZCB2ZXJzaW9uIGFzIHdlbGwuCi0gCi0tI3NlcmlhbCA5Ci0rI3NlcmlhbCAxMAotIAotICMgZXhh
bXBsZSBwcm9ncmFtCi0gbTRfZGVmaW5lKFtfQVhfQ0hFQ0tfR0xYX1BST0dSQU1dLAotQEAgLTE4
Myw3ICsxODMsNyBAQCBBQ19ERUZVTihbX0FYX0NIRUNLX0dMWF9IRUFERVJTXSwKLSBBQ19ERUZV
TihbX0FYX0NIRUNLX0dMWF9NQU5VQUxfTElCU19HRU5FUklDXSwKLSBbZG5sCi0gIGF4X2NoZWNr
X2dseF9tYW51YWxfbGlic19nZW5lcmljX2V4dHJhX2xpYnM9IiQxIgotLSBtNF9pZigkMSwgW10s
IG00X2ZhdGFsKFskMDogYXJndW1lbnQgbXVzdCBub3QgYmUgZW1wdHldKSkKLSsgbTRfaWYoJDEs
IFtdLCBbbTRfZmF0YWwoWyQwOiBhcmd1bWVudCBtdXN0IG5vdCBiZSBlbXB0eV0pXSkKLSAKLSAg
QUNfTEFOR19QVVNIKFtDXSkKLSAgX0FYX0NIRUNLX0dMWF9TQVZFX0ZMQUdTKCkKZGlmZiAtLWdp
dCBhL21ldGEvcmVjaXBlcy1kZXZ0b29scy9hdXRvY29uZi1hcmNoaXZlL2F1dG9jb25mLWFyY2hp
dmVfMjAyNC4xMC4xNi5iYiBiL21ldGEvcmVjaXBlcy1kZXZ0b29scy9hdXRvY29uZi1hcmNoaXZl
L2F1dG9jb25mLWFyY2hpdmVfMjAyNi4xMS4xMS5iYgpzaW1pbGFyaXR5IGluZGV4IDY0JQpyZW5h
bWUgZnJvbSBtZXRhL3JlY2lwZXMtZGV2dG9vbHMvYXV0b2NvbmYtYXJjaGl2ZS9hdXRvY29uZi1h
cmNoaXZlXzIwMjQuMTAuMTYuYmIKcmVuYW1lIHRvIG1ldGEvcmVjaXBlcy1kZXZ0b29scy9hdXRv
Y29uZi1hcmNoaXZlL2F1dG9jb25mLWFyY2hpdmVfMjAyNi4xMS4xMS5iYgppbmRleCBjMjQzZDYz
MmMzLi5hYmVjZmZiYTBjIDEwMDY0NAotLS0gYS9tZXRhL3JlY2lwZXMtZGV2dG9vbHMvYXV0b2Nv
bmYtYXJjaGl2ZS9hdXRvY29uZi1hcmNoaXZlXzIwMjQuMTAuMTYuYmIKKysrIGIvbWV0YS9yZWNp
cGVzLWRldnRvb2xzL2F1dG9jb25mLWFyY2hpdmUvYXV0b2NvbmYtYXJjaGl2ZV8yMDI2LjExLjEx
LmJiCkBAIC02LDEwICs2LDcgQEAgTElDX0ZJTEVTX0NIS1NVTSA9ICJmaWxlOi8vQ09QWUlORztt
ZDU9MTFjYzJkM2VlNTc0ZjlkNmI3ZWU3OTdiZGNlNGQ0MjMgXAogICAgIGZpbGU6Ly9DT1BZSU5H
LkVYQ0VQVElPTjttZDU9ZmRlZjE2OGViZmYzYmMyZjEzNjY0YzM2NWE1ZmI1MTUiCiAKIFNSQ19V
UkkgPSAiJHtHTlVfTUlSUk9SfS8ke0JQTn0vJHtCUE59LSR7UFZ9LnRhci54eiIKLVNSQ19VUkkg
Kz0gImZpbGU6Ly80MjdlMjI2YTJmZTM5ODAzODhhYmZmZDZkZTI1ZWQ2Yjk1OTFjY2UzLnBhdGNo
IgotU1JDX1VSSSArPSAiZmlsZTovLzNhMjNkYWEzZGEwZWIxYTI1NmZkYTYzMTg2N2UxOTM0NWQ1
ZjZlM2EucGF0Y2giCi1TUkNfVVJJICs9ICJmaWxlOi8vZTI1ZjhkOWUzZWFkNTJmOTk4NTM1Yjg2
Yzc2MzA2NWM1YjQ1Y2M1OS5wYXRjaCIKLVNSQ19VUklbc2hhMjU2c3VtXSA9ICI3YmNkNWQwMDE5
MTZmM2E1MGVkNzQzNmY0ZjcwMGUzZDJiMWJhZGUzZWQ4MDMyMTljNTkyZDYyNTAyYTU3MzYzIgor
U1JDX1VSSVtzaGEyNTZzdW1dID0gIjJjMThmMTVlMmIzYmI3OWUwOTYyMmIyNzM5MWRmMDdkODYw
OGNlOWYwN2ZiZmM3YzExNDNmYTY4Mzg5MWFiMjYiCiAKIGluaGVyaXQgYXV0b3Rvb2xzIGFsbGFy
Y2ggdGV4aW5mbwogCi0tIAoyLjQ3LjEKCg==

--===============3650272502049506903==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff-full.txt"

packages/all-poky-linux/autoconf-archive/autoconf-archive-doc: PKGV changed from 2024.10.16 [default] to 2026.11.11 [default]
packages/all-poky-linux/autoconf-archive/autoconf-archive-doc: PKGSIZE changed from 1187439 to 1187640 (+0%)
packages/all-poky-linux/autoconf-archive/autoconf-archive-doc: PV changed from "2024.10.16" to "2026.11.11"
packages/all-poky-linux/autoconf-archive/autoconf-archive-src: PKGV changed from 2024.10.16 [default] to 2026.11.11 [default]
packages/all-poky-linux/autoconf-archive/autoconf-archive-src: PV changed from "2024.10.16" to "2026.11.11"
packages/all-poky-linux/autoconf-archive/autoconf-archive: PKGV changed from 2024.10.16 [default] to 2026.11.11 [default]
packages/all-poky-linux/autoconf-archive/autoconf-archive: PKGSIZE changed from 2157884 to 2157319 (-0%)
packages/all-poky-linux/autoconf-archive/autoconf-archive: PV changed from "2024.10.16" to "2026.11.11"
packages/all-poky-linux/autoconf-archive: PKGV changed from 2024.10.16 [default] to 2026.11.11 [default]
packages/all-poky-linux/autoconf-archive: SRC_URI changed from "https://ftpmirror.gnu.org//autoconf-archive/autoconf-archive-2024.10.16.tar.xz file://427e226a2fe3980388abffd6de25ed6b9591cce3.patch file://3a23daa3da0eb1a256fda631867e19345d5f6e3a.patch file://e25f8d9e3ead52f998535b86c763065c5b45cc59.patch" to "https://ftpmirror.gnu.org//autoconf-archive/autoconf-archive-2026.11.11.tar.xz"
packages/all-poky-linux/autoconf-archive: PV changed from "2024.10.16" to "2026.11.11"

--===============3650272502049506903==--
