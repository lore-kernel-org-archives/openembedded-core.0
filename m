Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.7805.1796854631289806636
 for <openembedded-core@lists.openembedded.org>;
 Wed, 09 Dec 2026 14:17:11 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@snap.com header.s=google header.b=arQww1xc;
 spf=pass (domain: snapchat.com, ip: 209.85.221.47, mailfrom: ecordonnier@snapchat.com)
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-490c3ae81d3so853881f8f.2
        for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 14:17:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=snap.com; s=google; t=1796854629; x=1797459429; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=K32jakqk1Fn+34AEkfox00u8g/Ss5KvJewlFtBbSNn0=;
        b=arQww1xc7qno/qfv3DjrLhhl/eooE4GAumYVNiE3spKiwA2cKjAb9vHqK8Do38YoLr
         0sUSa+4qiZsR3//3skubuxB8OG7A933SUjm8BJ9ojxxOAumOoMeNnWEz0iiWly/b6BnS
         pDLGz+ufuKlrcLCxU4P1Irkv0tLg90ZSV3NqI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796854629; x=1797459429;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=K32jakqk1Fn+34AEkfox00u8g/Ss5KvJewlFtBbSNn0=;
        b=NEVWBfUfVTYlwd6uPFT1+8h6oOpPWqjo47HFCn69k1h8lVqoE7ByHXQNo9wTIwpSQx
         Q6cZQE8GI5Iu1+ByXW1hIMRiQltoDvUIECpOtQqGX2l91q1YNfaIFsu6kmPFMv8j555d
         Ax/ngEXkwCExiCK/yuAKfdMheo0ezeFtGAX79nUmnivBjnH8MJhdyWkRNesOKiJIdquV
         VXu6Ch0/XYF5TwD157dGcijldpSlrqDRSy7Ft/Y9LsxFgTedbeVkDzsWYuBgI+O0CIc5
         9mVb1/3r3NlxW9rgAh7NnCqCDzr4r0eR1gr7ZMZxu1upxl+wlM07OrvRCAba2oMa2dZF
         KWLA==
X-Gm-Message-State: AB4q+uE983jTDhkrRJQmeH8aixaWW8Xah84VR7s5kJqNJkfUFmGPonz5
	rPIC0bTOgS4YBmTLVjxSrcN15OW4cIkYBPF1gVJYoR7XmJTdG8bnWKGZrxodETQqE+SPKHXISux
	gGYG0b3M=
X-Gm-Gg: AZFdTZefr3EL8NTNie0S3aXfHWoshjMpvnkC/86Ck+5I/Ed5LLiJR6dv1RuHOt2rRlC
	/mNWWnmdxeEEIRhvub20LYcNMg60MU19d+tM1pnwDr1vt8mWYXbmdoD1fnkUdg0tg+Ft9yWd9uU
	r9nMosi82tpWe1leR95W6XXSNg/rSEAT2kDIxT9GI52BF//lbv7Cff/IRxnofLN6w7qqwZUG6lw
	mWBhd13LXw3atEJhyqBq1HBKwFGo9hwz2MN9DkE9+LeElUIX34pUVQX9PTPrwv8Hy1drAOxgmr6
	MlfaqoqaWn4CBtL2Nrz5TZ66kKYWhXPBXTb1qf52CoaHSAVmwHK0Gb72EIAFMZKwbEc4Z5m304F
	YoO60T1c3XYO10d30btpA1CL2N2k5rDRYmNIVQtGWb1R6V8/tJzMQYswM2aGQ24Y/7rukcaTgHu
	+KpbBA7CzrPCca0yCsptAHVspkYS1m+IBHsNIx1PlKJeftcriS8d4MqVeT/OddLn9byDsYiR62C
	9W8JB3+Yhk8G3WJNkZuL+kcrPGT5ppZSg81d18mdZcQIqnHEr0700i3ZGj8M7uPA59QV+bPCRWB
	EUI0oc3kHBRILofNtPXSyWBsxCxBgiYGrpiiW17jth0dlIWdmAIU1YeO2GABahqZwoNHw/YbG1f
	xNWFt5t5NgCuidQxszxvu+CuOUFaIs27CzCpKURy2DN2vsgYqte99sGJ3To6kWHxCqd5NG+9loQ
	iPspE=
X-Received: by 2002:a5d:650b:0:b0:4aa:9a7c:71ea with SMTP id ffacd0b85a97d-4e04b96b792mr5790337f8f.57.1796854629260;
        Wed, 09 Dec 2026 14:17:09 -0800 (PST)
Return-Path: <ecordonnier@snapchat.com>
Received: from LBM9V6C4 (80-108-196-96.cable.dynamic.surfer.at. [80.108.196.96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e029006a91sm8242936f8f.35.2026.12.09.14.17.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 14:17:08 -0800 (PST)
From: ecordonnier@snap.com
To: openembedded-core@lists.openembedded.org
Cc: Khem Raj <raj.khem@gmail.com>,
	Khem Raj <khem.raj@oss.qualcomm.com>,
	Etienne Cordonnier <ecordonnier@snap.com>,
	Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>,
	Richard Purdie <richard.purdie@linuxfoundation.org>
Subject: [blacksail][PATCH] glibc: Do not use Transparent Huge Pages in malloc by default
Date: Wed,  9 Dec 2026 23:17:02 +0100
Message-ID: <20261209221702.244968-1-ecordonnier@snap.com>
X-Mailer: git-send-email 2.53.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 22:17:14 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252404
Content-Type: text/plain; charset="utf-8"

From: Khem Raj <raj.khem@gmail.com>

Since glibc 2.43 malloc on aarch64 defaults to glibc.malloc.hugetlb=1
with a 2MB THP size and also applies MADV_HUGEPAGE to thread arenas.
This considerably increases memory usage on embedded systems, an aarch64
system with otherwise identical userspace went from 465 MiB AnonPages
with glibc 2.39 to 1105 MiB with 2.43 at idle, 743 MiB of it in
AnonHugePages, and started swapping. glibc 2.44 does not improve it.

The default is a compile-time constant in glibc and GLIBC_TUNABLES does
not reach AT_SECURE programs, /etc/tunables.conf is only read from the
ld.so.cache which ldconfig-native does not generate it into. Add a
configure option to glibc to disable the default and wire it up as the
malloc-default-thp PACKAGECONFIG, which is off by default to get the
pre-2.43 behavior. THP can still be enabled at run time with
glibc.malloc.hugetlb=1, or by default by adding malloc-default-thp to
PACKAGECONFIG.

[YOCTO #16490]

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
Tested-by: Etienne Cordonnier <ecordonnier@snap.com>
Signed-off-by: Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
(cherry picked from commit 766b888b41243980b811e848b40fb09894995ea7)
AI-Generated: Uses Claude Code (DeepSeek V4.1 Flash)
Signed-off-by: Etienne Cordonnier <ecordonnier@snap.com>
---
 ...le-malloc-default-thp-configure-opti.patch | 211 ++++++++++++++++++
 meta/recipes-core/glibc/glibc_2.44.bb         |   7 +
 2 files changed, 218 insertions(+)
 create mode 100644 meta/recipes-core/glibc/glibc/0023-malloc-Add-disable-malloc-default-thp-configure-opti.patch

diff --git a/meta/recipes-core/glibc/glibc/0023-malloc-Add-disable-malloc-default-thp-configure-opti.patch b/meta/recipes-core/glibc/glibc/0023-malloc-Add-disable-malloc-default-thp-configure-opti.patch
new file mode 100644
index 0000000000..ca3ad49102
--- /dev/null
+++ b/meta/recipes-core/glibc/glibc/0023-malloc-Add-disable-malloc-default-thp-configure-opti.patch
@@ -0,0 +1,211 @@
+From 2fdef78855354e7ae389498c7c9eee1c31c0f4dd Mon Sep 17 00:00:00 2001
+From: Khem Raj <raj.khem@gmail.com>
+Date: Mon, 9 Nov 2026 18:57:27 +0000
+Subject: [PATCH] malloc: Add --disable-malloc-default-thp configure option
+
+Since glibc 2.43, malloc on aarch64 defaults to glibc.malloc.hugetlb=1
+with a 2MB THP size (MALLOC_DEFAULT_THP_PAGESIZE), and also applies
+MADV_HUGEPAGE to thread arenas.  On memory constrained embedded systems
+this significantly increases the resident memory of every process.  One
+report on an aarch64 system with otherwise identical userspace showed
+idle AnonPages grow from 465 MiB with glibc 2.39 to 1105 MiB with
+2.43, 743 MiB of it in AnonHugePages, and the system started to swap
+(BZ #34081).
+
+The tunable can be set to 0 at run time, but GLIBC_TUNABLES is not
+honored by AT_SECURE programs and has to be propagated to every
+process, including init.  The default is a compile-time constant, so
+add a configure option, --disable-malloc-default-thp, which makes the
+generic hugepages.h override any target definition of
+MALLOC_DEFAULT_THP_PAGESIZE with 0.  This covers every target which
+enables THP in malloc by default, currently aarch64.  hugepages.h is
+included more than once by some files (e.g. via ldsodefs.h and
+malloc-internal.h in malloc.c), so add an include guard to the aarch64
+header to keep it from redefining MALLOC_DEFAULT_THP_PAGESIZE after the
+generic header has undefined it.  This gives the
+pre-2.43 behavior, glibc.malloc.hugetlb defaults to 0 (also as reported
+by ld.so --list-tunables), and THP can still be enabled at run time
+with glibc.malloc.hugetlb=1.
+
+The default is unchanged.
+
+Upstream-Status: Submitted [https://inbox.sourceware.org/libc-alpha/20261115204701.2368765-1-khem.raj@oss.qualcomm.com/]
+
+Signed-off-by: Khem Raj <raj.khem@gmail.com>
+---
+ INSTALL                                     |  9 +++++++++
+ config.h.in                                 |  4 ++++
+ configure                                   | 21 +++++++++++++++++++++
+ configure.ac                                |  8 ++++++++
+ manual/install.texi                         |  8 ++++++++
+ manual/tunables.texi                        |  3 ++-
+ sysdeps/generic/hugepages.h                 |  4 ++++
+ sysdeps/unix/sysv/linux/aarch64/hugepages.h |  7 +++++++
+ 8 files changed, 63 insertions(+), 1 deletion(-)
+
+diff --git a/INSTALL b/INSTALL
+index bafae84f75..2980a0ac69 100644
+--- a/INSTALL
++++ b/INSTALL
+@@ -230,6 +230,15 @@ passed to 'configure'.  For example:
+      Disable using 'scv' instruction for syscalls.  All syscalls will
+      use 'sc' instead, even if the kernel supports 'scv'.  PowerPC only.
+ 
++'--disable-malloc-default-thp'
++     Do not make 'malloc' use Transparent Huge Pages by default.  This
++     restores the behavior of 'glibc.malloc.hugetlb=0' as the default,
++     which can reduce memory usage on systems with limited memory.  Huge
++     pages can still be enabled at run time by setting the
++     'glibc.malloc.hugetlb' tunable to '1'.  This only affects targets
++     which use Transparent Huge Pages in 'malloc' by default, currently
++     AArch64.
++
+ '--build=BUILD-SYSTEM'
+ '--host=HOST-SYSTEM'
+      These options are for cross-compiling.  If you specify both options
+diff --git a/config.h.in b/config.h.in
+index 17bdd30570..fc1e5268ca 100644
+--- a/config.h.in
++++ b/config.h.in
+@@ -29,6 +29,10 @@
+ /* On powerpc*, define if scv should be used for syscalls (when available).  */
+ #undef USE_PPC_SCV
+ 
++/* Define if malloc should use Transparent Huge Pages by default on
++   targets which define MALLOC_DEFAULT_THP_PAGESIZE.  */
++#undef USE_MALLOC_DEFAULT_THP
++
+ /* Define if _Unwind_Find_FDE should be exported from glibc.  */
+ #undef  EXPORT_UNWIND_FIND_FDE
+ 
+diff --git a/configure b/configure
+index 604279533a..e0658545a1 100755
+--- a/configure
++++ b/configure
+@@ -815,6 +815,7 @@ enable_pt_chown
+ enable_mathvec
+ enable_cet
+ enable_scv
++enable_malloc_default_thp
+ enable_fortify_source
+ enable_sframe
+ with_cpu
+@@ -1495,6 +1496,10 @@ Optional Features:
+                           (CET), x86 only
+   --disable-scv           syscalls will not use scv instruction, even if the
+                           kernel supports it, powerpc only
++  --disable-malloc-default-thp
++                          malloc will not use Transparent Huge Pages by
++                          default on targets which enable them,
++                          glibc.malloc.hugetlb=1 can still enable them
+   --enable-fortify-source[=1|2|3]
+                           Use -D_FORTIFY_SOURCE=[1|2|3] to control code
+                           hardening, defaults to highest possible value
+@@ -4829,6 +4834,22 @@ then :
+ 
+ fi
+ 
++# Check whether --enable-malloc-default-thp was given.
++if test ${enable_malloc_default_thp+y}
++then :
++  enableval=$enable_malloc_default_thp; use_malloc_default_thp=$enableval
++else case e in #(
++  e) use_malloc_default_thp=yes ;;
++esac
++fi
++
++
++if test "$use_malloc_default_thp" != "no"
++then :
++  printf "%s\n" "#define USE_MALLOC_DEFAULT_THP 1" >>confdefs.h
++
++fi
++
+ # Check whether --enable-fortify-source was given.
+ if test ${enable_fortify_source+y}
+ then :
+diff --git a/configure.ac b/configure.ac
+index 2fe7980fc9..89e123529f 100644
+--- a/configure.ac
++++ b/configure.ac
+@@ -401,6 +401,14 @@ AC_ARG_ENABLE([scv],
+ 
+ AS_IF([[test "$use_scv" != "no"]],[AC_DEFINE(USE_PPC_SCV)])
+ 
++AC_ARG_ENABLE([malloc-default-thp],
++	      AS_HELP_STRING([--disable-malloc-default-thp],
++			     [malloc will not use Transparent Huge Pages by default on targets which enable them, glibc.malloc.hugetlb=1 can still enable them]),
++	      [use_malloc_default_thp=$enableval],
++	      [use_malloc_default_thp=yes])
++
++AS_IF([[test "$use_malloc_default_thp" != "no"]],[AC_DEFINE(USE_MALLOC_DEFAULT_THP)])
++
+ dnl Build glibc with _FORTIFY_SOURCE
+ AC_ARG_ENABLE(fortify-source,
+               AS_HELP_STRING([--enable-fortify-source@<:@=1|2|3@:>@],
+diff --git a/manual/install.texi b/manual/install.texi
+index fe4a368385..957b1f541c 100644
+--- a/manual/install.texi
++++ b/manual/install.texi
+@@ -261,6 +261,14 @@ C++ libraries.
+ Disable using @code{scv} instruction for syscalls. All syscalls will use
+ @code{sc} instead, even if the kernel supports @code{scv}. PowerPC only.
+ 
++@item --disable-malloc-default-thp
++Do not make @code{malloc} use Transparent Huge Pages by default.  This
++restores the behavior of @code{glibc.malloc.hugetlb=0} as the default,
++which can reduce memory usage on systems with limited memory.  Huge pages
++can still be enabled at run time by setting the @code{glibc.malloc.hugetlb}
++tunable to @code{1}.  This only affects targets which use Transparent
++Huge Pages in @code{malloc} by default, currently AArch64.
++
+ @item --build=@var{build-system}
+ @itemx --host=@var{host-system}
+ These options are for cross-compiling.  If you specify both options and
+diff --git a/manual/tunables.texi b/manual/tunables.texi
+index b53cfbf4be..c7e9e7b239 100644
+--- a/manual/tunables.texi
++++ b/manual/tunables.texi
+@@ -369,7 +369,8 @@ still be created depending on the OS settings.
+ Setting its value to @code{1} enables the use of @code{madvise} with
+ @code{MADV_HUGEPAGE} after memory allocation with @code{mmap}.  It is enabled
+ only if the system supports Transparent Huge Page (currently only on Linux).
+-This is the default used for AArch64.
++This is the default used for AArch64, unless @theglibc{} was configured
++with @option{--disable-malloc-default-thp}.
+ 
+ When @code{glibc.elf.thp} set to 1, malloc uses the actual kernel THP mode
+ instead of defaulting to madvise mode and madvise_thp will stop issuing
+diff --git a/sysdeps/generic/hugepages.h b/sysdeps/generic/hugepages.h
+index e8fc70fbf9..77856327bc 100644
+--- a/sysdeps/generic/hugepages.h
++++ b/sysdeps/generic/hugepages.h
+@@ -53,6 +53,10 @@ enum thp_mode_t __get_thp_mode (void) attribute_hidden;
+ void __get_hugepage_config (size_t requested, size_t *pagesize, int *flags)
+      attribute_hidden;
+ 
++#ifndef USE_MALLOC_DEFAULT_THP
++# undef MALLOC_DEFAULT_THP_PAGESIZE
++#endif
++
+ #ifndef MALLOC_DEFAULT_THP_PAGESIZE
+ # define MALLOC_DEFAULT_THP_PAGESIZE	0
+ #endif
+diff --git a/sysdeps/unix/sysv/linux/aarch64/hugepages.h b/sysdeps/unix/sysv/linux/aarch64/hugepages.h
+index 4f9de8a394..6711169de2 100644
+--- a/sysdeps/unix/sysv/linux/aarch64/hugepages.h
++++ b/sysdeps/unix/sysv/linux/aarch64/hugepages.h
+@@ -16,6 +16,13 @@
+    License along with the GNU C Library; see the file COPYING.LIB.  If
+    not, see <https://www.gnu.org/licenses/>.  */
+ 
++#ifndef _LINUX_AARCH64_HUGEPAGES_H
++#define _LINUX_AARCH64_HUGEPAGES_H
++
++/* Only define this on the first inclusion, the generic hugepages.h may
++   undefine it if glibc is configured with --disable-malloc-default-thp.  */
+ #define MALLOC_DEFAULT_THP_PAGESIZE	(1UL << 21)
+ 
+ #include_next <hugepages.h>
++
++#endif
diff --git a/meta/recipes-core/glibc/glibc_2.44.bb b/meta/recipes-core/glibc/glibc_2.44.bb
index c3400d9845..f5588d78ae 100644
--- a/meta/recipes-core/glibc/glibc_2.44.bb
+++ b/meta/recipes-core/glibc/glibc_2.44.bb
@@ -59,6 +59,7 @@ SRC_URI =  "${GLIBC_GIT_URI};branch=${SRCBRANCH};name=glibc \
            file://0020-fix-create-thread-failed-in-unprivileged-process-BZ-.patch \
            file://0021-tests-Skip-2-qemu-tests-that-can-hang-in-oe-selftest.patch \
            file://0022-Propagate-ffile-prefix-map-from-CFLAGS-to-ASFLAGS.patch \
+           file://0023-malloc-Add-disable-malloc-default-thp-configure-opti.patch \
 "
 B = "${WORKDIR}/build-${TARGET_SYS}"
 
@@ -95,6 +96,12 @@ PACKAGECONFIG ??= ""
 
 PACKAGECONFIG[nscd] = "--enable-nscd,--disable-nscd"
 
+# Since glibc 2.43 malloc defaults to 2MB Transparent Huge Pages on aarch64,
+# which considerably increases memory usage on embedded systems
+# (https://bugzilla.yoctoproject.org/show_bug.cgi?id=16490). Keep it disabled
+# by default, THP can still be enabled at run time with glibc.malloc.hugetlb=1
+PACKAGECONFIG[malloc-default-thp] = "--enable-malloc-default-thp,--disable-malloc-default-thp"
+
 do_configure () {
 # override this function to avoid the autoconf/automake/aclocal/autoheader
 # calls for now
-- 
2.53.0

