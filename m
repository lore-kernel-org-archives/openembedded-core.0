Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.7333.1796853304373436781
 for <openembedded-core@lists.openembedded.org>;
 Wed, 09 Dec 2026 13:55:04 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@snap.com header.s=google header.b=fL71JmuO;
 spf=pass (domain: snapchat.com, ip: 74.125.82.169, mailfrom: ecordonnier@snapchat.com)
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-389abda70cbso1922414eec.0
        for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 13:55:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=snap.com; s=google; t=1796853304; x=1797458104; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=lHA2q4oMyamXf4IhtE7CSyZX9qTa8GWTahkq7inu3Os=;
        b=fL71JmuOJDv5i2SP7HrVv1+Mu40mQU7Y0u3h+Rixf8T1oJ9euvuRX8iUw5TD2V8xfc
         K2T6Cv8eO/LLuTMpA1BD8FDp7ArWIivmF6tHMNznutcSjXNMN18LOss7zdli+e0iY6DH
         /GzYi8Cj+0Rtq7GikSyF8jBN0NyfdfAcNbgs8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796853304; x=1797458104;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lHA2q4oMyamXf4IhtE7CSyZX9qTa8GWTahkq7inu3Os=;
        b=mD+DijSwHGlyuToO9amOGi8+8gcYf4ITEuMEjfStp7BeLLaAoWDNMFBNu9jTWXDHvi
         y9AJ95hYOVxpEP2hg2oGiIrRzNynMMeepPHA+miRDr6X+7/B3NxreVP5B+jRwHGFU7Td
         SdsCWLN5jb5T2zo53UjBYYLnrG56CvTNCrW3KSLTBTktQoZ9Kwezs1hk2E1SfzdMiMyG
         V/7Wa2XFC30EizHmPKi+AYSyW9EtFb3174hE8G+LtZ8TdAZMQBRlZ4PpgRWbqJ6hmYV/
         P05tStsOyWI/jyqFw/IMkBY6Lma1Il5CNop++P2Xqs8W4P+0IkuI5LuLzaZVZGil8pLL
         rJjw==
X-Gm-Message-State: AB4q+uEW9u8C2CoGCWxj3iN4UPxDom2OyJOrWqdG2hp05Nj2BP6fqTRb
	UDYu3nzM8U/fR62ywQtnb1rIe/gCLQKMarm324TyI7tH270fy4LuFDbWTcQn95ym/RCfOk5So4+
	w63hCzk4=
X-Gm-Gg: AZFdTZea2q6n4+E5vdFJ5SFRM9RHhow33bRjKLkVb3mjZghESfNuCsy83NQ+TiHUkib
	ioBwhw4gTo/kq7DBk0ieXgolgrxEQQRcD5/7PZNS52uKiadC4fAbuPAa7ElAN/S7/P1gh+NGooM
	rczrnQQEvcu2m8GwiYj4PuNdIzWf3DvfAJF3t0x2IvzindxcoYqJkCi2EKc87p1fODCbG/gNZxR
	X4Djns/f2a6aKQNwDNvDrFsfp66evD+JlxyCJCuWhI61rRnTtbLkmfemZUlDA6YemFPem2pApxW
	6OMQM8aGDvIirnJd+No4NRsyuL32aXovYJpOeBF5x06FL+iyrLTYZexH8S2S1jIryKr2xSVN6rW
	anjpMD7QMoAA7UjqAwJvSikP8BkQVsxW1YPs0sIyBync3oObqnN08I2cCJyQ2A/d5xRsyFF2wVg
	aQ/XbD7pOCQI/oDz65piTRsc0jrdW2Oab9UT6NxRT5mzzJ7FviblltfLuI8h7XNN1swIMv/warc
	Fu0tA5u/5d5c0UK2dYOxWrwjrXJ42iz94no/yf65p4qD4topDLop1bgzBm5qYPAXKxo+JffdUSD
	sVtjJnMM04mZXxxxPVW87GgeyGQlUJ6RVhpCEmXE533the03hlfOu7OI1rmfZd9rAWAfQiyp9gW
	FGhSXVv9MUVUopec0fryJMUrcbncYgmhQ
X-Received: by 2002:a05:7300:8803:b0:36f:2e77:93e2 with SMTP id 5a478bee46e88-389bc61cfd3mr4194365eec.28.1796853303380;
        Wed, 09 Dec 2026 13:55:03 -0800 (PST)
Return-Path: <ecordonnier@snapchat.com>
Received: from lj8k2dq3.sc-core.net ([85.237.126.22])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef6af15sm12043112eec.11.2026.12.09.13.55.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 13:55:02 -0800 (PST)
From: ecordonnier@snap.com
To: openembedded-core@lists.openembedded.org
Cc: Khem Raj <raj.khem@gmail.com>,
	Khem Raj <khem.raj@oss.qualcomm.com>,
	Etienne Cordonnier <ecordonnier@snap.com>,
	Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>,
	Richard Purdie <richard.purdie@linuxfoundation.org>
Subject: [wrynose][PATCH v2] glibc: Do not use Transparent Huge Pages in malloc by default
Date: Wed,  9 Dec 2026 22:54:55 +0100
Message-ID: <20261209215455.2244818-1-ecordonnier@snap.com>
X-Mailer: git-send-email 2.53.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 21:55:14 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252403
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
 ...le-malloc-default-thp-configure-opti.patch | 189 ++++++++++++++++++
 meta/recipes-core/glibc/glibc_2.43.bb         |   7 +
 2 files changed, 196 insertions(+)
 create mode 100644 meta/recipes-core/glibc/glibc/0023-malloc-Add-disable-malloc-default-thp-configure-opti.patch

diff --git a/meta/recipes-core/glibc/glibc/0023-malloc-Add-disable-malloc-default-thp-configure-opti.patch b/meta/recipes-core/glibc/glibc/0023-malloc-Add-disable-malloc-default-thp-configure-opti.patch
new file mode 100644
index 0000000000..9731dc08fd
--- /dev/null
+++ b/meta/recipes-core/glibc/glibc/0023-malloc-Add-disable-malloc-default-thp-configure-opti.patch
@@ -0,0 +1,189 @@
+From f9f37cf138a539263b48e2a6fbe53dce95fe6244 Mon Sep 17 00:00:00 2001
+From: Khem Raj <raj.khem@gmail.com>
+Date: Sat, 14 Nov 2026 21:11:13 +0100
+Subject: [PATCH] malloc: Add --disable-malloc-default-thp configure option
+
+Since glibc 2.43, malloc on aarch64 defaults to glibc.malloc.hugetlb=1
+with a 2MB THP size and also applies MADV_HUGEPAGE to thread arenas.  On
+memory constrained embedded systems this significantly increases the
+resident memory of every process (BZ #34081).
+
+Add a configure option, --disable-malloc-default-thp, which makes the
+generic malloc-hugepages.h override any target definition of
+DEFAULT_THP_PAGESIZE with 0.  The aarch64 header gets an include guard
+so it cannot redefine DEFAULT_THP_PAGESIZE after the generic header has
+undefined it.  This gives the pre-2.43 behavior (glibc.malloc.hugetlb
+defaults to 0, THP can still be enabled at run time with
+glibc.malloc.hugetlb=1).  The default is unchanged.
+
+Upstream-Status: Submitted [https://github.com/kraj/glibc/commit/f42cbe83a44f816cd1780516d738a8681044e9d7]
+
+Backported to glibc 2.43 (pre "hugepages abstraction" refactor): the
+sysdeps hunks apply to sysdeps/generic/malloc-hugepages.h and
+sysdeps/unix/sysv/linux/aarch64/malloc-hugepages.h using
+DEFAULT_THP_PAGESIZE instead of MALLOC_DEFAULT_THP_PAGESIZE, and the
+manual/tunables.texi hunk is dropped.  Functional change is identical.
+
+Signed-off-by: Khem Raj <raj.khem@gmail.com>
+---
+ INSTALL                                       |  9 ++++++++
+ config.h.in                                   |  4 ++++
+ configure                                     | 21 +++++++++++++++++++
+ configure.ac                                  |  8 +++++++
+ manual/install.texi                           |  8 +++++++
+ sysdeps/generic/malloc-hugepages.h            |  4 ++++
+ .../sysv/linux/aarch64/malloc-hugepages.h     |  7 +++++++
+ 7 files changed, 61 insertions(+)
+
+diff --git a/INSTALL b/INSTALL
+index 4174c9661fa..b1388784076 100644
+--- a/INSTALL
++++ b/INSTALL
+@@ -250,6 +250,15 @@ passed to 'configure'.  For example:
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
+index 2cd8c90eb66..74b1a2824c7 100644
+--- a/config.h.in
++++ b/config.h.in
+@@ -29,6 +29,10 @@
+ /* On powerpc*, define if scv should be used for syscalls (when available).  */
+ #undef USE_PPC_SCV
+ 
++/* Define if malloc should use Transparent Huge Pages by default on
++   targets which define DEFAULT_THP_PAGESIZE.  */
++#undef USE_MALLOC_DEFAULT_THP
++
+ /* Define if _Unwind_Find_FDE should be exported from glibc.  */
+ #undef  EXPORT_UNWIND_FIND_FDE
+ 
+diff --git a/configure b/configure
+index 0cd2269859c..d4c8aee085d 100755
+--- a/configure
++++ b/configure
+@@ -820,6 +820,7 @@ enable_pt_chown
+ enable_mathvec
+ enable_cet
+ enable_scv
++enable_malloc_default_thp
+ enable_fortify_source
+ enable_sframe
+ with_cpu
+@@ -1503,6 +1504,10 @@ Optional Features:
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
+@@ -4872,6 +4877,22 @@ then :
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
+index 3e4a601c01f..941babaefd0 100644
+--- a/configure.ac
++++ b/configure.ac
+@@ -429,6 +429,14 @@ AC_ARG_ENABLE([scv],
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
+index 073cda05309..0a6534e3b35 100644
+--- a/manual/install.texi
++++ b/manual/install.texi
+@@ -280,6 +280,14 @@ C++ libraries.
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
+diff --git a/sysdeps/generic/malloc-hugepages.h b/sysdeps/generic/malloc-hugepages.h
+index ab2690f7b8a..23a4cdd5bce 100644
+--- a/sysdeps/generic/malloc-hugepages.h
++++ b/sysdeps/generic/malloc-hugepages.h
+@@ -41,6 +41,10 @@ enum malloc_thp_mode_t __malloc_thp_mode (void) attribute_hidden;
+ void __malloc_hugepage_config (size_t requested, size_t *pagesize, int *flags)
+      attribute_hidden;
+ 
++#ifndef USE_MALLOC_DEFAULT_THP
++# undef DEFAULT_THP_PAGESIZE
++#endif
++
+ #ifndef DEFAULT_THP_PAGESIZE
+ # define DEFAULT_THP_PAGESIZE	0
+ #endif
+diff --git a/sysdeps/unix/sysv/linux/aarch64/malloc-hugepages.h b/sysdeps/unix/sysv/linux/aarch64/malloc-hugepages.h
+index 2204112e4e5..27eef7ecca6 100644
+--- a/sysdeps/unix/sysv/linux/aarch64/malloc-hugepages.h
++++ b/sysdeps/unix/sysv/linux/aarch64/malloc-hugepages.h
+@@ -16,6 +16,13 @@
+    License along with the GNU C Library; see the file COPYING.LIB.  If
+    not, see <https://www.gnu.org/licenses/>.  */
+ 
++#ifndef _LINUX_AARCH64_MALLOC_HUGEPAGES_H
++#define _LINUX_AARCH64_MALLOC_HUGEPAGES_H
++
++/* Only define this on the first inclusion, the generic malloc-hugepages.h may
++   undefine it if glibc is configured with --disable-malloc-default-thp.  */
+ #define DEFAULT_THP_PAGESIZE	(1UL << 21)
+ 
+ #include_next <malloc-hugepages.h>
++
++#endif
diff --git a/meta/recipes-core/glibc/glibc_2.43.bb b/meta/recipes-core/glibc/glibc_2.43.bb
index 5d2344389f..50fb33cca0 100644
--- a/meta/recipes-core/glibc/glibc_2.43.bb
+++ b/meta/recipes-core/glibc/glibc_2.43.bb
@@ -61,6 +61,7 @@ SRC_URI =  "${GLIBC_GIT_URI};branch=${SRCBRANCH};name=glibc \
            file://0020-fix-create-thread-failed-in-unprivileged-process-BZ-.patch \
            file://0021-tests-Skip-2-qemu-tests-that-can-hang-in-oe-selftest.patch \
            file://0022-Propagate-ffile-prefix-map-from-CFLAGS-to-ASFLAGS.patch \
+           file://0023-malloc-Add-disable-malloc-default-thp-configure-opti.patch \
 "
 B = "${WORKDIR}/build-${TARGET_SYS}"
 
@@ -98,6 +99,12 @@ PACKAGECONFIG ??= "nscd memory-tagging"
 PACKAGECONFIG[nscd] = "--enable-nscd,--disable-nscd"
 PACKAGECONFIG[memory-tagging] = "--enable-memory-tagging,--disable-memory-tagging"
 
+# Since glibc 2.43 malloc defaults to 2MB Transparent Huge Pages on aarch64,
+# which considerably increases memory usage on embedded systems
+# (https://bugzilla.yoctoproject.org/show_bug.cgi?id=16490). Keep it disabled
+# by default, THP can still be enabled at run time with glibc.malloc.hugetlb=1
+PACKAGECONFIG[malloc-default-thp] = "--enable-malloc-default-thp,--disable-malloc-default-thp"
+
 do_patch:append() {
     bb.build.exec_func('do_fix_readlib_c', d)
 }
-- 
2.53.0

