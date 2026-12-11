Received: from foss.arm.com (foss.arm.com [217.140.110.172])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.18358.1797013249622441224
 for <openembedded-core@lists.openembedded.org>;
 Fri, 11 Dec 2026 10:20:50 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@arm.com header.s=foss header.b=ql0opIYD;
 spf=pass (domain: arm.com, ip: 217.140.110.172, mailfrom: ross.burton@arm.com)
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 1FB191476
	for <openembedded-core@lists.openembedded.org>; Fri, 11 Dec 2026 10:20:46 -0800 (PST)
Received: from cesw-amp-gbt-1s-m12830-04.lab.cambridge.arm.com (usa-sjc-imap-foss1.foss.arm.com [10.121.207.14])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id 0B7E13F632
	for <openembedded-core@lists.openembedded.org>; Fri, 11 Dec 2026 10:20:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797013248; bh=A0pl0UNpaCd+kNlD9tJedw+YOLx/HwFH01XjEdw8BHE=;
	h=From:To:Subject:Date:From;
	b=ql0opIYDnN9bXnqms5c1+H90NREaKosDvHFL7fWtNSl6rXKWqNsVBjQUXhclQV2Jf
	 XguUIFhAoy2mU4584Fi9nLlGVB+4JtqYJrEhPIJHGJA3C1yRWofe3mP3kwaVDlEUjF
	 ADo4sAGfE6iQNezJgg4p9zEwhuHZJAG0G9P1ugZM=
From: Ross Burton <ross.burton@arm.com>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH] unzip: remove recipe (moving to meta-oe)
Date: Fri, 11 Dec 2026 18:20:42 +0000
Message-ID: <20261211182042.2368768-1-ross.burton@arm.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
X-ARM-No-Footer: NoDisclaimer
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 11 Dec 2026 18:20:59 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252672
Content-Type: text/plain; charset="utf-8"

Nothing in core uses unzip, now that unpacking is done with libarchive's
bsdunzip.

As this is a source of security issues and has been unmaintained since
2009, remove it from oe-core.

Signed-off-by: Ross Burton <ross.burton@arm.com>
---
 meta/conf/distro/include/maintainers.inc      |   1 -
 ...rrect-system-headers-and-prototypes-.patch | 112 -----
 ...ass-LDFLAGS-to-tests-doing-link-step.patch | 137 ------
 ...-fix-detection-for-cross-compilation.patch | 103 -----
 .../0001-unzip-fix-CVE-2018-1000035.patch     |  48 ---
 ...unzip60-alt-iconv-utf8_CVE-2015-1315.patch | 403 ------------------
 .../unzip/09-cve-2014-8139-crc-overflow.patch |  53 ---
 .../10-cve-2014-8140-test-compr-eb.patch      |  36 --
 .../unzip/11-cve-2014-8141-getzip64data.patch | 145 -------
 ...-cve-2014-9913-unzip-buffer-overflow.patch |  33 --
 ...ve-2016-9844-zipinfo-buffer-overflow.patch |  32 --
 .../unzip/unzip/CVE-2015-7696.patch           |  39 --
 .../unzip/unzip/CVE-2015-7697.patch           |  32 --
 .../unzip/unzip/CVE-2018-18384.patch          |  39 --
 .../unzip/unzip/CVE-2019-13232_p1.patch       |  33 --
 .../unzip/unzip/CVE-2019-13232_p2.patch       | 356 ----------------
 .../unzip/unzip/CVE-2019-13232_p3.patch       | 121 ------
 .../unzip/unzip/CVE-2021-4217.patch           |  67 ---
 .../unzip/unzip/CVE-2022-0529.patch           |  39 --
 .../unzip/unzip/CVE-2022-0530.patch           |  33 --
 .../unzip/unzip/avoid-strip.patch             |  50 ---
 .../unzip/unzip/cve-2014-9636.patch           |  46 --
 .../unzip/unzip/define-ldflags.patch          |  18 -
 .../unzip/unzip/fix-security-format.patch     |  97 -----
 meta/recipes-extended/unzip/unzip/gcc15.patch |  17 -
 .../unzip/unzip/symlink.patch                 |  26 --
 .../unzip/unzip/unzip_optimization.patch      | 127 ------
 meta/recipes-extended/unzip/unzip_6.0.bb      |  71 ---
 28 files changed, 2314 deletions(-)
 delete mode 100644 meta/recipes-extended/unzip/unzip/0001-configure-Add-=
correct-system-headers-and-prototypes-.patch
 delete mode 100644 meta/recipes-extended/unzip/unzip/0001-configure-Pass=
-LDFLAGS-to-tests-doing-link-step.patch
 delete mode 100644 meta/recipes-extended/unzip/unzip/0001-unix-configure=
-fix-detection-for-cross-compilation.patch
 delete mode 100644 meta/recipes-extended/unzip/unzip/0001-unzip-fix-CVE-=
2018-1000035.patch
 delete mode 100644 meta/recipes-extended/unzip/unzip/06-unzip60-alt-icon=
v-utf8_CVE-2015-1315.patch
 delete mode 100644 meta/recipes-extended/unzip/unzip/09-cve-2014-8139-cr=
c-overflow.patch
 delete mode 100644 meta/recipes-extended/unzip/unzip/10-cve-2014-8140-te=
st-compr-eb.patch
 delete mode 100644 meta/recipes-extended/unzip/unzip/11-cve-2014-8141-ge=
tzip64data.patch
 delete mode 100644 meta/recipes-extended/unzip/unzip/18-cve-2014-9913-un=
zip-buffer-overflow.patch
 delete mode 100644 meta/recipes-extended/unzip/unzip/19-cve-2016-9844-zi=
pinfo-buffer-overflow.patch
 delete mode 100644 meta/recipes-extended/unzip/unzip/CVE-2015-7696.patch
 delete mode 100644 meta/recipes-extended/unzip/unzip/CVE-2015-7697.patch
 delete mode 100644 meta/recipes-extended/unzip/unzip/CVE-2018-18384.patc=
h
 delete mode 100644 meta/recipes-extended/unzip/unzip/CVE-2019-13232_p1.p=
atch
 delete mode 100644 meta/recipes-extended/unzip/unzip/CVE-2019-13232_p2.p=
atch
 delete mode 100644 meta/recipes-extended/unzip/unzip/CVE-2019-13232_p3.p=
atch
 delete mode 100644 meta/recipes-extended/unzip/unzip/CVE-2021-4217.patch
 delete mode 100644 meta/recipes-extended/unzip/unzip/CVE-2022-0529.patch
 delete mode 100644 meta/recipes-extended/unzip/unzip/CVE-2022-0530.patch
 delete mode 100644 meta/recipes-extended/unzip/unzip/avoid-strip.patch
 delete mode 100644 meta/recipes-extended/unzip/unzip/cve-2014-9636.patch
 delete mode 100644 meta/recipes-extended/unzip/unzip/define-ldflags.patc=
h
 delete mode 100644 meta/recipes-extended/unzip/unzip/fix-security-format=
.patch
 delete mode 100644 meta/recipes-extended/unzip/unzip/gcc15.patch
 delete mode 100644 meta/recipes-extended/unzip/unzip/symlink.patch
 delete mode 100644 meta/recipes-extended/unzip/unzip/unzip_optimization.=
patch
 delete mode 100644 meta/recipes-extended/unzip/unzip_6.0.bb

diff --git a/meta/conf/distro/include/maintainers.inc b/meta/conf/distro/=
include/maintainers.inc
index 2a0876f226d..88285c29585 100644
--- a/meta/conf/distro/include/maintainers.inc
+++ b/meta/conf/distro/include/maintainers.inc
@@ -863,7 +863,6 @@ RECIPE_MAINTAINER:pn-udev-extraconf =3D "Ross Burton =
<ross.burton@arm.com>"
 RECIPE_MAINTAINER:pn-unfs3 =3D "Ross Burton <ross.burton@arm.com>"
 RECIPE_MAINTAINER:pn-unifdef =3D "Ross Burton <ross.burton@arm.com>"
 RECIPE_MAINTAINER:pn-uninative-tarball =3D "Richard Purdie <richard.purd=
ie@linuxfoundation.org>"
-RECIPE_MAINTAINER:pn-unzip =3D "Denys Dmytriyenko <denis@denix.org>"
 RECIPE_MAINTAINER:pn-update-rc.d =3D "Ross Burton <ross.burton@arm.com>"
 RECIPE_MAINTAINER:pn-usbutils =3D "Unassigned <unassigned@yoctoproject.o=
rg>"
 RECIPE_MAINTAINER:pn-utfcpp =3D "Unassigned <unassigned@yoctoproject.org=
>"
diff --git a/meta/recipes-extended/unzip/unzip/0001-configure-Add-correct=
-system-headers-and-prototypes-.patch b/meta/recipes-extended/unzip/unzip=
/0001-configure-Add-correct-system-headers-and-prototypes-.patch
deleted file mode 100644
index f7e0854cd9f..00000000000
--- a/meta/recipes-extended/unzip/unzip/0001-configure-Add-correct-system=
-headers-and-prototypes-.patch
+++ /dev/null
@@ -1,112 +0,0 @@
-From 5ac5885d35257888d0e4a9dda903405314f9fc84 Mon Sep 17 00:00:00 2001
-From: Khem Raj <raj.khem@gmail.com>
-Date: Wed, 10 Aug 2022 17:53:13 -0700
-Subject: [PATCH] configure: Add correct system headers and prototypes to=
 tests
-
-Newer compilers e.g. clang-15+ have turned stricter towards these
-warnings and turned them into errors which results in subtle failures
-during build, therefore make the testcases use the needed headers and
-modern C
-
-Upstream-Status: Inactive-Upstream
-
-Signed-off-by: Khem Raj <raj.khem@gmail.com>
----
- unix/configure | 51 +++++++++++++++++++++++++++++++++++++++-----------
- 1 file changed, 40 insertions(+), 11 deletions(-)
-
-diff --git a/unix/configure b/unix/configure
-index 49579f3..8fd82dd 100755
---- a/unix/configure
-+++ b/unix/configure
-@@ -379,14 +379,37 @@ $CC $CFLAGS -c conftest.c >/dev/null 2>/dev/null
-=20
- # Check for missing functions
- # add NO_'function_name' to flags if missing
--for func in fchmod fchown lchown nl_langinfo
--do
--  echo Check for $func
--  echo "int main(){ $func(); return 0; }" > conftest.c
--  $CC $BFLAG $LDFLAGS -o conftest conftest.c >/dev/null 2>/dev/null
--  [ $? -ne 0 ] && CFLAGSR=3D"${CFLAGSR} -DNO_`echo $func | tr '[a-z]' '=
[A-Z]'`"
--done
-+echo Check for fchmod
-+cat > conftest.c << _EOF_
-+#include <sys/stat.h>
-+int main(){ fchmod(0,0); return 0; }
-+_EOF_
-+$CC $BFLAG $LDFLAGS -o conftest conftest.c >/dev/null 2>/dev/null
-+[ $? -ne 0 ] && CFLAGSR=3D"${CFLAGSR} -DNO_FCHMOD"
-=20
-+echo Check for fchown
-+cat > conftest.c << _EOF_
-+#include <unistd.h>
-+int main(){ fchown(0,0,0); return 0; }
-+_EOF_
-+$CC $BFLAG $LDFLAGS -o conftest conftest.c >/dev/null 2>/dev/null
-+[ $? -ne 0 ] && CFLAGSR=3D"${CFLAGSR} -DNO_FCHOWN"
-+
-+echo Check for lchown
-+cat > conftest.c << _EOF_
-+#include <unistd.h>
-+int main(){ lchown(NULL,0,0); return 0; }
-+_EOF_
-+$CC $BFLAG $LDFLAGS -o conftest conftest.c >/dev/null 2>/dev/null
-+[ $? -ne 0 ] && CFLAGSR=3D"${CFLAGSR} -DNO_LCHOWN"
-+
-+echo Check for nl_langinfo
-+cat > conftest.c << _EOF_
-+#include <langinfo.h>
-+int main(){ nl_langinfo(0); return 0; }
-+_EOF_
-+$CC $BFLAG $LDFLAGS -o conftest conftest.c >/dev/null 2>/dev/null
-+[ $? -ne 0 ] && CFLAGSR=3D"${CFLAGSR} -DNO_NL_LANGINFO"
- # Check (seriously) for a working lchmod.
- echo 'Check for lchmod'
- temp_file=3D"/tmp/unzip_test_$$"
-@@ -401,14 +424,17 @@ ln -s "${temp_link}" "${temp_file}" && \
- rm -f "${temp_file}"
-=20
- echo Check for memset
--echo "int main(){ char k; memset(&k,0,0); return 0; }" > conftest.c
-+cat > conftest.c << _EOF_
-+#include <string.h>
-+int main(){ char k; memset(&k,0,0); return 0; }
-+_EOF_
- $CC $CFLAGS $LDFLAGS -o conftest conftest.c >/dev/null 2>/dev/null
- [ $? -ne 0 ] && CFLAGSR=3D"${CFLAGSR} -DZMEM"
-=20
- echo Check for errno declaration
- cat > conftest.c << _EOF_
- #include <errno.h>
--main()
-+int main()
- {
-   errno =3D 0;
-   return 0;
-@@ -419,6 +445,8 @@ $CC $CFLAGS -c conftest.c >/dev/null 2>/dev/null
-=20
- echo Check for directory libraries
- cat > conftest.c << _EOF_
-+#include <sys/types.h>
-+#include <dirent.h>
- int main() { return closedir(opendir(".")); }
- _EOF_
-=20
-@@ -523,10 +551,11 @@ fi
- # needed for AIX (and others ?) when mmap is used
- echo Check for valloc
- cat > conftest.c << _EOF_
--main()
-+#include <stdlib.h>
-+int main()
- {
- #ifdef MMAP
--    valloc();
-+    valloc(0);
- #endif
- }
- _EOF_
---=20
-2.37.1
-
diff --git a/meta/recipes-extended/unzip/unzip/0001-configure-Pass-LDFLAG=
S-to-tests-doing-link-step.patch b/meta/recipes-extended/unzip/unzip/0001=
-configure-Pass-LDFLAGS-to-tests-doing-link-step.patch
deleted file mode 100644
index 5a6d1946f6d..00000000000
--- a/meta/recipes-extended/unzip/unzip/0001-configure-Pass-LDFLAGS-to-te=
sts-doing-link-step.patch
+++ /dev/null
@@ -1,137 +0,0 @@
-From da29ba6a27d8e78562052c79061476848915eb2a Mon Sep 17 00:00:00 2001
-From: Khem Raj <raj.khem@gmail.com>
-Date: Wed, 9 Mar 2022 12:13:28 -0800
-Subject: [PATCH] configure: Pass LDFLAGS to tests doing link step
-
-Ensures that right flags from recipes are honored, otherwise tests fail
-which otherwise should not.
-
-Upstream-Status: Inactive-Upstream
-Signed-off-by: Khem Raj <raj.khem@gmail.com>
----
- unix/configure | 28 ++++++++++++++--------------
- 1 file changed, 14 insertions(+), 14 deletions(-)
-
-diff --git a/unix/configure b/unix/configure
-index d4b0a8e..49579f3 100755
---- a/unix/configure
-+++ b/unix/configure
-@@ -116,7 +116,7 @@ _EOF_
- 	# Special Mac OS X shared library "ld" option?
-         if test ` uname -s 2> /dev/null ` =3D 'Darwin'; then
-           lf=3D'-Wl,-search_paths_first'
--          $CC $CFLAGS $lf conftest.c > /dev/null 2>/dev/null
-+          $CC $CFLAGS $LDFLAGS $lf conftest.c > /dev/null 2>/dev/null
-           if test $? -eq 0; then
-             BZLF=3D${lf}
-           fi
-@@ -276,7 +276,7 @@ int main()
- }
- _EOF_
- # compile it
--$CC -o conftest conftest.c >/dev/null 2>/dev/null
-+$CC $CFLAGS $LDFLAGS -o conftest conftest.c >/dev/null 2>/dev/null
- if [ $? -ne 0 ]; then
-   echo -- no Large File Support
- else
-@@ -322,7 +322,7 @@ int main()
- }
- _EOF_
- # compile it
--$CC -o conftest conftest.c >/dev/null 2>/dev/null
-+$CC $CFLAGS $LDFLAGS -o conftest conftest.c >/dev/null 2>/dev/null
- if [ $? -ne 0 ]; then
-   echo "-- no Unicode (wchar_t) support"
- else
-@@ -383,7 +383,7 @@ for func in fchmod fchown lchown nl_langinfo
- do
-   echo Check for $func
-   echo "int main(){ $func(); return 0; }" > conftest.c
--  $CC $BFLAG -o conftest conftest.c >/dev/null 2>/dev/null
-+  $CC $BFLAG $LDFLAGS -o conftest conftest.c >/dev/null 2>/dev/null
-   [ $? -ne 0 ] && CFLAGSR=3D"${CFLAGSR} -DNO_`echo $func | tr '[a-z]' '=
[A-Z]'`"
- done
-=20
-@@ -395,14 +395,14 @@ temp_link=3D"link_$$"
-   echo "int main() { lchmod(\"${temp_file}\", 0666); }" \
- ) > conftest.c
- ln -s "${temp_link}" "${temp_file}" && \
-- $CC $BFLAG -o conftest conftest.c >/dev/null 2>/dev/null && \
-+ $CC $BFLAG $LDFLAGS -o conftest conftest.c >/dev/null 2>/dev/null && \
-  ./conftest
- [ $? -ne 0 ] && CFLAGSR=3D"${CFLAGSR} -DNO_LCHMOD"
- rm -f "${temp_file}"
-=20
- echo Check for memset
- echo "int main(){ char k; memset(&k,0,0); return 0; }" > conftest.c
--$CC -o conftest conftest.c >/dev/null 2>/dev/null
-+$CC $CFLAGS $LDFLAGS -o conftest conftest.c >/dev/null 2>/dev/null
- [ $? -ne 0 ] && CFLAGSR=3D"${CFLAGSR} -DZMEM"
-=20
- echo Check for errno declaration
-@@ -422,12 +422,12 @@ cat > conftest.c << _EOF_
- int main() { return closedir(opendir(".")); }
- _EOF_
-=20
--$CC -o conftest conftest.c >/dev/null 2>/dev/null
-+$CC $CFLAGS $LDFLAGS -o conftest conftest.c >/dev/null 2>/dev/null
- if [ $? -ne 0 ]; then
-   OPT=3D""
-   for lib in ndir dir ucb bsd BSD PW x dirent
-   do
--    $CC -o conftest conftest.c -l$lib >/dev/null 2>/dev/null
-+    $CC $CLFAGS $LDFLAGS -o conftest conftest.c -l$lib >/dev/null 2>/de=
v/null
-     [ $? -eq 0 ] && OPT=3D-l$lib && break
-   done
-   if [ ${OPT} ]; then
-@@ -440,9 +440,9 @@ fi
- # Dynix/ptx 1.3 needed this
- echo Check for readlink
- echo "int main(){ return readlink(); }" > conftest.c
--$CC -o conftest conftest.c >/dev/null 2>/dev/null
-+$CC $CFLAGS $LDFLAGS -o conftest conftest.c >/dev/null 2>/dev/null
- if [ $? -ne 0 ]; then
--  $CC -o conftest conftest.c -lseq >/dev/null 2>/dev/null
-+  $CC $CFLAGS $LDFLAGS -o conftest conftest.c -lseq >/dev/null 2>/dev/n=
ull
-   [ $? -eq 0 ] && LFLAGS2=3D"${LFLAGS2} -lseq"
- fi
-=20
-@@ -501,7 +501,7 @@ int main()
- }
- _EOF_
- # compile it
--$CC ${CFLAGS} ${CFLAGSR} -o conftest conftest.c >/dev/null 2>/dev/null
-+$CC ${CFLAGS} ${CFLAGSR} $LDFLAGS -o conftest conftest.c >/dev/null 2>/=
dev/null
- if [ $? -ne 0 ]; then
-   echo "-- no MBCS support"
-   CFLAGSR=3D"${CFLAGSR} -DNO_MBCS"
-@@ -515,7 +515,7 @@ else
-   do
-     echo Check for MBCS $func
-     echo "int main() { $func(); return 0; }" > conftest.c
--    $CC $BFLAG -o conftest conftest.c >/dev/null 2>/dev/null
-+    $CC $BFLAG $LDFLAGS -o conftest conftest.c >/dev/null 2>/dev/null
-     [ $? -eq 0 ] && CFLAGSR=3D"${CFLAGSR} -D`echo $func | tr '[a-z]' '[=
A-Z]'`=3D$func"
-   done
- fi
-@@ -557,7 +557,7 @@ elif [ -f /xenix ]; then
- elif uname -X >/dev/null 2>/dev/null; then
- # SCO shared library check
-   echo "int main() { return 0;}" > conftest.c
--  $CC -o conftest conftest.c -lc_s -nointl >/dev/null 2> /dev/null
-+  $CC $CFLAGS $LDFLAGS -o conftest conftest.c -lc_s -nointl >/dev/null =
2> /dev/null
-   [ $? -eq 0 ] && LFLAGS2=3D"-lc_s -nointl"
- else
-   SYSTEM=3D`uname -s 2>/dev/null` || SYSTEM=3D"unknown"
-@@ -565,7 +565,7 @@ else
-   case $SYSTEM in
-      OSF1|ULTRIX)
-         echo Check for -Olimit option
--        $CC ${CFLAGS} -Olimit 1000 -o conftest conftest.c >/dev/null 2>=
/dev/null
-+        $CC ${CFLAGS} ${LDFLAGS} -Olimit 1000 -o conftest conftest.c >/=
dev/null 2>/dev/null
-         [ $? -eq 0 ] && CFLAGSR=3D"${CFLAGSR} -Olimit 1000"
-         ;;
- ###     HP-UX)
---=20
-2.35.1
-
diff --git a/meta/recipes-extended/unzip/unzip/0001-unix-configure-fix-de=
tection-for-cross-compilation.patch b/meta/recipes-extended/unzip/unzip/0=
001-unix-configure-fix-detection-for-cross-compilation.patch
deleted file mode 100644
index 2fa7f481b78..00000000000
--- a/meta/recipes-extended/unzip/unzip/0001-unix-configure-fix-detection=
-for-cross-compilation.patch
+++ /dev/null
@@ -1,103 +0,0 @@
-From 5cbf901b5c3b6a7d1d0ed91b6df4194bb6d25a40 Mon Sep 17 00:00:00 2001
-From: Chen Qi <Qi.Chen@windriver.com>
-Date: Thu, 15 Jun 2023 07:14:17 -0700
-Subject: [PATCH] unix/configure: fix detection for cross compilation
-
-We're doing cross compilation, running a cross-compiled problem
-on host to detemine feature is not correct. So we change runtime
-check into compile-time check to detect the features.
-
-Upstream-Status: Inactive-Upstream
-
-Signed-off-by: Chen Qi <Qi.Chen@windriver.com>
----
- unix/configure | 44 +++++++++++++++-----------------------------
- 1 file changed, 15 insertions(+), 29 deletions(-)
-
-diff --git a/unix/configure b/unix/configure
-index 8fd82dd..68dee98 100755
---- a/unix/configure
-+++ b/unix/configure
-@@ -259,6 +259,10 @@ cat > conftest.c << _EOF_
- #include <sys/stat.h>
- #include <unistd.h>
- #include <stdio.h>
-+
-+_Static_assert(sizeof(off_t) < 8, "sizeof off_t < 8 failed");
-+_Static_assert(sizeof((struct stat){0}.st_size) < 8, "sizeof st_size < =
8 failed");
-+
- int main()
- {
-   off_t offset;
-@@ -278,21 +282,10 @@ _EOF_
- # compile it
- $CC $CFLAGS $LDFLAGS -o conftest conftest.c >/dev/null 2>/dev/null
- if [ $? -ne 0 ]; then
--  echo -- no Large File Support
-+  echo -- yes we have Large File Support!
-+  CFLAGSR=3D"${CFLAGSR} -DLARGE_FILE_SUPPORT"
- else
--# run it
--  ./conftest
--  r=3D$?
--  if [ $r -eq 1 ]; then
--    echo -- no Large File Support - no 64-bit off_t
--  elif [ $r -eq 2 ]; then
--    echo -- no Large File Support - no 64-bit stat
--  elif [ $r -eq 3 ]; then
--    echo -- yes we have Large File Support!
--    CFLAGSR=3D"${CFLAGSR} -DLARGE_FILE_SUPPORT"
--  else
--    echo -- no Large File Support - conftest returned $r
--  fi
-+  echo -- no Large File Support
- fi
-=20
- # Added 11/24/2005 EG
-@@ -302,6 +295,11 @@ cat > conftest.c << _EOF_
- #include <stdlib.h>
- #include <stdio.h>
- #include <wchar.h>
-+
-+#ifndef __STDC_ISO_10646__
-+#error "__STDC_ISO_10646__ not defined
-+#endif
-+
- int main()
- {
-   size_t wsize;
-@@ -327,19 +325,8 @@ if [ $? -ne 0 ]; then
-   echo "-- no Unicode (wchar_t) support"
- else
- # have wide char support
--# run it
--  ./conftest
--  r=3D$?
--  if [ $r -eq 0 ]; then
--    echo -- no Unicode wchar_t support - wchar_t allocation error
--  elif [ $r -eq 1 ]; then
--    echo -- no Unicode support - wchar_t encoding unspecified
--  elif [ $r -eq 2 ]; then
--    echo -- have wchar_t with known UCS encoding - enabling Unicode sup=
port!
--    CFLAGSR=3D"${CFLAGSR} -DUNICODE_SUPPORT -DUNICODE_WCHAR"
--  else
--    echo "-- no Unicode (wchar_t) support - conftest returned $r"
--  fi
-+  echo -- have wchar_t with known UCS encoding - enabling Unicode suppo=
rt!
-+  CFLAGSR=3D"${CFLAGSR} -DUNICODE_SUPPORT -DUNICODE_WCHAR"
- fi
-=20
- echo "Check for setlocale support (needed for UNICODE Native check)"
-@@ -418,8 +405,7 @@ temp_link=3D"link_$$"
-   echo "int main() { lchmod(\"${temp_file}\", 0666); }" \
- ) > conftest.c
- ln -s "${temp_link}" "${temp_file}" && \
-- $CC $BFLAG $LDFLAGS -o conftest conftest.c >/dev/null 2>/dev/null && \
-- ./conftest
-+ $CC -Werror=3Dimplicit-function-declaration $BFLAG $LDFLAGS -o conftes=
t conftest.c >/dev/null
- [ $? -ne 0 ] && CFLAGSR=3D"${CFLAGSR} -DNO_LCHMOD"
- rm -f "${temp_file}"
-=20
---=20
-2.34.1
-
diff --git a/meta/recipes-extended/unzip/unzip/0001-unzip-fix-CVE-2018-10=
00035.patch b/meta/recipes-extended/unzip/unzip/0001-unzip-fix-CVE-2018-1=
000035.patch
deleted file mode 100644
index 37289d1a539..00000000000
--- a/meta/recipes-extended/unzip/unzip/0001-unzip-fix-CVE-2018-1000035.p=
atch
+++ /dev/null
@@ -1,48 +0,0 @@
-From 349f566e6e757458843fa164a0f0584280e1501e Mon Sep 17 00:00:00 2001
-From: Changqing Li <changqing.li@windriver.com>
-Date: Wed, 15 Aug 2018 16:20:53 +0800
-Subject: [PATCH] unzip: fix CVE-2018-1000035
-
-Upstream-Status: Backport
-
-CVE: CVE-2018-1000035
-
-backport from unzip6.10c23
-
-Signed-off-by: Changqing Li <changqing.li@windriver.com>
----
- fileio.c | 11 ++++++++---
- 1 file changed, 8 insertions(+), 3 deletions(-)
-
-diff --git a/fileio.c b/fileio.c
-index 36bfea3..7605a29 100644
---- a/fileio.c
-+++ b/fileio.c
-@@ -1582,6 +1582,8 @@ int UZ_EXP UzpPassword (pG, rcnt, pwbuf, size, zfn=
, efn)
-     int r =3D IZ_PW_ENTERED;
-     char *m;
-     char *prompt;
-+    char *ep;
-+    char *zp;
-=20
- #ifndef REENTRANT
-     /* tell picky compilers to shut up about "unused variable" warnings=
 */
-@@ -1590,9 +1592,12 @@ int UZ_EXP UzpPassword (pG, rcnt, pwbuf, size, zf=
n, efn)
-=20
-     if (*rcnt =3D=3D 0) {           /* First call for current entry */
-         *rcnt =3D 2;
--        if ((prompt =3D (char *)malloc(2*FILNAMSIZ + 15)) !=3D (char *)=
NULL) {
--            sprintf(prompt, LoadFarString(PasswPrompt),
--                    FnFilter1(zfn), FnFilter2(efn));
-+        zp =3D FnFilter1( zfn);
-+        ep =3D FnFilter2( efn);
-+        prompt =3D (char *)malloc(    /* Slightly too long (2* "%s"). *=
/
-+         sizeof( PasswPrompt)+ strlen( zp)+ strlen( ep));
-+        if (prompt !=3D (char *)NULL) {
-+            sprintf(prompt, LoadFarString(PasswPrompt), zp, ep);
-             m =3D prompt;
-         } else
-             m =3D (char *)LoadFarString(PasswPrompt2);
---=20
-2.7.4
-
diff --git a/meta/recipes-extended/unzip/unzip/06-unzip60-alt-iconv-utf8_=
CVE-2015-1315.patch b/meta/recipes-extended/unzip/unzip/06-unzip60-alt-ic=
onv-utf8_CVE-2015-1315.patch
deleted file mode 100644
index afc4c734a75..00000000000
--- a/meta/recipes-extended/unzip/unzip/06-unzip60-alt-iconv-utf8_CVE-201=
5-1315.patch
+++ /dev/null
@@ -1,403 +0,0 @@
-From: Giovanni Scafora <giovanni.archlinux.org>
-Subject: unzip files encoded with non-latin, non-unicode file names
-Last-Update: 2015-02-11
-
-Upstream-Status: Backport
-CVE: CVE-2015-1315
-
-Updated 2015-02-11 by Marc Deslauriers <marc.deslauriers@canonical.com>
-to fix buffer overflow in charset_to_intern()
-
-Signed-off-by: Marc Deslauriers <marc.deslauriers@canonical.com>
-
-Index: unzip-6.0/unix/unix.c
-=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
---- unzip-6.0.orig/unix/unix.c	2015-02-11 08:46:43.675324290 -0500
-+++ unzip-6.0/unix/unix.c	2015-02-11 09:18:04.902081319 -0500
-@@ -30,6 +30,9 @@
- #define UNZIP_INTERNAL
- #include "unzip.h"
-=20
-+#include <iconv.h>
-+#include <langinfo.h>
-+
- #ifdef SCO_XENIX
- #  define SYSNDIR
- #else  /* SCO Unix, AIX, DNIX, TI SysV, Coherent 4.x, ... */
-@@ -1874,3 +1877,102 @@
-     }
- }
- #endif /* QLZIP */
-+
-+
-+typedef struct {
-+    char *local_charset;
-+    char *archive_charset;
-+} CHARSET_MAP;
-+
-+/* A mapping of local <-> archive charsets used by default to convert f=
ilenames
-+ * of DOS/Windows Zip archives. Currently very basic. */
-+static CHARSET_MAP dos_charset_map[] =3D {
-+    { "ANSI_X3.4-1968", "CP850" },
-+    { "ISO-8859-1", "CP850" },
-+    { "CP1252", "CP850" },
-+    { "UTF-8", "CP866" },
-+    { "KOI8-R", "CP866" },
-+    { "KOI8-U", "CP866" },
-+    { "ISO-8859-5", "CP866" }
-+};
-+
-+char OEM_CP[MAX_CP_NAME] =3D "";
-+char ISO_CP[MAX_CP_NAME] =3D "";
-+
-+/* Try to guess the default value of OEM_CP based on the current locale=
.
-+ * ISO_CP is left alone for now. */
-+void init_conversion_charsets()
-+{
-+    const char *local_charset;
-+    int i;
-+
-+    /* Make a guess only if OEM_CP not already set. */=20
-+    if(*OEM_CP =3D=3D '\0') {
-+    	local_charset =3D nl_langinfo(CODESET);
-+    	for(i =3D 0; i < sizeof(dos_charset_map)/sizeof(CHARSET_MAP); i++)
-+    		if(!strcasecmp(local_charset, dos_charset_map[i].local_charset)) =
{
-+    			strncpy(OEM_CP, dos_charset_map[i].archive_charset,
-+    					sizeof(OEM_CP));
-+    			break;
-+    		}
-+    }
-+}
-+
-+/* Convert a string from one encoding to the current locale using iconv=
().
-+ * Be as non-intrusive as possible. If error is encountered during cove=
rtion
-+ * just leave the string intact. */
-+static void charset_to_intern(char *string, char *from_charset)
-+{
-+    iconv_t cd;
-+    char *s,*d, *buf;
-+    size_t slen, dlen, buflen;
-+    const char *local_charset;
-+
-+    if(*from_charset =3D=3D '\0')
-+    	return;
-+
-+    buf =3D NULL;
-+    local_charset =3D nl_langinfo(CODESET);
-+
-+    if((cd =3D iconv_open(local_charset, from_charset)) =3D=3D (iconv_t=
)-1)
-+        return;
-+
-+    slen =3D strlen(string);
-+    s =3D string;
-+
-+    /*  Make sure OUTBUFSIZ + 1 never ends up smaller than FILNAMSIZ
-+     *  as this function also gets called with G.outbuf in fileio.c
-+     */
-+    buflen =3D FILNAMSIZ;
-+    if (OUTBUFSIZ + 1 < FILNAMSIZ)
-+    {
-+        buflen =3D OUTBUFSIZ + 1;
-+    }
-+
-+    d =3D buf =3D malloc(buflen);
-+    if(!d)
-+    	goto cleanup;
-+
-+    bzero(buf,buflen);
-+    dlen =3D buflen - 1;
-+
-+    if(iconv(cd, &s, &slen, &d, &dlen) =3D=3D (size_t)-1)
-+    	goto cleanup;
-+    strncpy(string, buf, buflen);
-+
-+    cleanup:
-+    free(buf);
-+    iconv_close(cd);
-+}
-+
-+/* Convert a string from OEM_CP to the current locale charset. */
-+inline void oem_intern(char *string)
-+{
-+    charset_to_intern(string, OEM_CP);
-+}
-+
-+/* Convert a string from ISO_CP to the current locale charset. */
-+inline void iso_intern(char *string)
-+{
-+    charset_to_intern(string, ISO_CP);
-+}
-Index: unzip-6.0/unix/unxcfg.h
-=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
---- unzip-6.0.orig/unix/unxcfg.h	2015-02-11 08:46:43.675324290 -0500
-+++ unzip-6.0/unix/unxcfg.h	2015-02-11 08:46:43.671324260 -0500
-@@ -228,4 +228,30 @@
- /* wild_dir, dirname, wildname, matchname[], dirnamelen, have_dirname, =
*/
- /*    and notfirstcall are used by do_wild().                          =
*/
-=20
-+
-+#define MAX_CP_NAME 25=20
-+  =20
-+#ifdef SETLOCALE
-+#  undef SETLOCALE
-+#endif
-+#define SETLOCALE(category, locale) setlocale(category, locale)
-+#include <locale.h>
-+  =20
-+#ifdef _ISO_INTERN
-+#  undef _ISO_INTERN
-+#endif
-+#define _ISO_INTERN(str1) iso_intern(str1)
-+
-+#ifdef _OEM_INTERN
-+#  undef _OEM_INTERN
-+#endif
-+#ifndef IZ_OEM2ISO_ARRAY
-+#  define IZ_OEM2ISO_ARRAY
-+#endif
-+#define _OEM_INTERN(str1) oem_intern(str1)
-+
-+void iso_intern(char *);
-+void oem_intern(char *);
-+void init_conversion_charsets(void);
-+  =20
- #endif /* !__unxcfg_h */
-Index: unzip-6.0/unzip.c
-=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
---- unzip-6.0.orig/unzip.c	2015-02-11 08:46:43.675324290 -0500
-+++ unzip-6.0/unzip.c	2015-02-11 08:46:43.675324290 -0500
-@@ -327,11 +327,21 @@
-   -2  just filenames but allow -h/-t/-z  -l  long Unix \"ls -l\" format=
\n\
-                                          -v  verbose, multi-page format=
\n";
-=20
-+#ifndef UNIX
- static ZCONST char Far ZipInfoUsageLine3[] =3D "miscellaneous options:\=
n\
-   -h  print header line       -t  print totals for listed files or for =
all\n\
-   -z  print zipfile comment   -T  print file times in sortable decimal =
format\
- \n  -C  be case-insensitive   %s\
-   -x  exclude filenames that follow from listing\n";
-+#else /* UNIX */
-+static ZCONST char Far ZipInfoUsageLine3[] =3D "miscellaneous options:\=
n\
-+  -h  print header line       -t  print totals for listed files or for =
all\n\
-+  -z  print zipfile comment  %c-T%c print file times in sortable decima=
l format\
-+\n %c-C%c be case-insensitive   %s\
-+  -x  exclude filenames that follow from listing\n\
-+  -O CHARSET  specify a character encoding for DOS, Windows and OS/2 ar=
chives\n\
-+  -I CHARSET  specify a character encoding for UNIX and other archives\=
n";
-+#endif /* !UNIX */
- #ifdef MORE
-    static ZCONST char Far ZipInfoUsageLine4[] =3D
-      "  -M  page output through built-in \"more\"\n";
-@@ -664,6 +674,17 @@
-   -U  use escapes for all non-ASCII Unicode  -UU ignore any Unicode fie=
lds\n\
-   -C  match filenames case-insensitively     -L  make (some) names \
- lowercase\n %-42s  -V  retain VMS version numbers\n%s";
-+#elif (defined UNIX)
-+static ZCONST char Far UnzipUsageLine4[] =3D "\
-+modifiers:\n\
-+  -n  never overwrite existing files         -q  quiet mode (-qq =3D> q=
uieter)\n\
-+  -o  overwrite files WITHOUT prompting      -a  auto-convert any text =
files\n\
-+  -j  junk paths (do not make directories)   -aa treat ALL files as tex=
t\n\
-+  -U  use escapes for all non-ASCII Unicode  -UU ignore any Unicode fie=
lds\n\
-+  -C  match filenames case-insensitively     -L  make (some) names \
-+lowercase\n %-42s  -V  retain VMS version numbers\n%s\
-+  -O CHARSET  specify a character encoding for DOS, Windows and OS/2 ar=
chives\n\
-+  -I CHARSET  specify a character encoding for UNIX and other archives\=
n\n";
- #else /* !VMS */
- static ZCONST char Far UnzipUsageLine4[] =3D "\
- modifiers:\n\
-@@ -802,6 +823,10 @@
- #endif /* UNICODE_SUPPORT */
-=20
-=20
-+#ifdef UNIX
-+    init_conversion_charsets();
-+#endif
-+
- #if (defined(__IBMC__) && defined(__DEBUG_ALLOC__))
-     extern void DebugMalloc(void);
-=20
-@@ -1335,6 +1360,11 @@
-     argc =3D *pargc;
-     argv =3D *pargv;
-=20
-+#ifdef UNIX
-+    extern char OEM_CP[MAX_CP_NAME];
-+    extern char ISO_CP[MAX_CP_NAME];
-+#endif
-+   =20
-     while (++argv, (--argc > 0 && *argv !=3D NULL && **argv =3D=3D '-')=
) {
-         s =3D *argv + 1;
-         while ((c =3D *s++) !=3D 0) {    /* "!=3D 0":  prevent Turbo C =
warning */
-@@ -1516,6 +1546,35 @@
-                     }
-                     break;
- #endif  /* MACOS */
-+#ifdef UNIX
-+    			case ('I'):
-+                    if (negative) {
-+                        Info(slide, 0x401, ((char *)slide,
-+                          "error:  encodings can't be negated"));
-+                        return(PK_PARAM);
-+    				} else {
-+    					if(*s) { /* Handle the -Icharset case */
-+    						/* Assume that charsets can't start with a dash to spot argum=
ents misuse */
-+    						if(*s =3D=3D '-') {=20
-+    	                        Info(slide, 0x401, ((char *)slide,
-+        		                  "error:  a valid character encoding should =
follow the -I argument"));
-+    	                        return(PK_PARAM);=20
-+    						}
-+    						strncpy(ISO_CP, s, sizeof(ISO_CP));
-+    					} else { /* -I charset */
-+    						++argv;
-+    						if(!(--argc > 0 && *argv !=3D NULL && **argv !=3D '-')) {
-+    	                        Info(slide, 0x401, ((char *)slide,
-+        		                  "error:  a valid character encoding should =
follow the -I argument"));
-+    	                        return(PK_PARAM);=20
-+    						}
-+    						s =3D *argv;
-+    						strncpy(ISO_CP, s, sizeof(ISO_CP));
-+    					}
-+    					while(*(++s)); /* No params straight after charset name */
-+    				}
-+    				break;
-+#endif /* ?UNIX */
-                 case ('j'):    /* junk pathnames/directory structure */
-                     if (negative)
-                         uO.jflag =3D FALSE, negative =3D 0;
-@@ -1591,6 +1650,35 @@
-                     } else
-                         ++uO.overwrite_all;
-                     break;
-+#ifdef UNIX
-+    			case ('O'):
-+                    if (negative) {
-+                        Info(slide, 0x401, ((char *)slide,
-+                          "error:  encodings can't be negated"));
-+                        return(PK_PARAM);
-+    				} else {
-+    					if(*s) { /* Handle the -Ocharset case */
-+    						/* Assume that charsets can't start with a dash to spot argum=
ents misuse */
-+    						if(*s =3D=3D '-') {=20
-+    	                        Info(slide, 0x401, ((char *)slide,
-+        		                  "error:  a valid character encoding should =
follow the -I argument"));
-+    	                        return(PK_PARAM);=20
-+    						}
-+    						strncpy(OEM_CP, s, sizeof(OEM_CP));
-+    					} else { /* -O charset */
-+    						++argv;
-+    						if(!(--argc > 0 && *argv !=3D NULL && **argv !=3D '-')) {
-+    	                        Info(slide, 0x401, ((char *)slide,
-+        		                  "error:  a valid character encoding should =
follow the -O argument"));
-+    	                        return(PK_PARAM);=20
-+    						}
-+    						s =3D *argv;
-+    						strncpy(OEM_CP, s, sizeof(OEM_CP));
-+    					}
-+    					while(*(++s)); /* No params straight after charset name */
-+    				}
-+    				break;
-+#endif /* ?UNIX */
-                 case ('p'):    /* pipes:  extract to stdout, no message=
s */
-                     if (negative) {
-                         uO.cflag =3D FALSE;
-Index: unzip-6.0/unzpriv.h
-=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
---- unzip-6.0.orig/unzpriv.h	2015-02-11 08:46:43.675324290 -0500
-+++ unzip-6.0/unzpriv.h	2015-02-11 08:46:43.675324290 -0500
-@@ -3008,7 +3008,7 @@
-          !(((islochdr) || (isuxatt)) && \
-            ((hostver) =3D=3D 25 || (hostver) =3D=3D 26 || (hostver) =3D=
=3D 40))) || \
-         (hostnum) =3D=3D FS_HPFS_ || \
--        ((hostnum) =3D=3D FS_NTFS_ && (hostver) =3D=3D 50)) { \
-+        ((hostnum) =3D=3D FS_NTFS_ /* && (hostver) =3D=3D 50 */ )) { \
-         _OEM_INTERN((string)); \
-     } else { \
-         _ISO_INTERN((string)); \
-Index: unzip-6.0/zipinfo.c
-=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
---- unzip-6.0.orig/zipinfo.c	2015-02-11 08:46:43.675324290 -0500
-+++ unzip-6.0/zipinfo.c	2015-02-11 08:46:43.675324290 -0500
-@@ -457,6 +457,10 @@
-     int    tflag_slm=3DTRUE, tflag_2v=3DFALSE;
-     int    explicit_h=3DFALSE, explicit_t=3DFALSE;
-=20
-+#ifdef UNIX
-+    extern char OEM_CP[MAX_CP_NAME];
-+    extern char ISO_CP[MAX_CP_NAME];
-+#endif
-=20
- #ifdef MACOS
-     uO.lflag =3D LFLAG;         /* reset default on each call */
-@@ -501,6 +505,35 @@
-                             uO.lflag =3D 0;
-                     }
-                     break;
-+#ifdef UNIX
-+    			case ('I'):
-+                    if (negative) {
-+                        Info(slide, 0x401, ((char *)slide,
-+                          "error:  encodings can't be negated"));
-+                        return(PK_PARAM);
-+    				} else {
-+    					if(*s) { /* Handle the -Icharset case */
-+    						/* Assume that charsets can't start with a dash to spot argum=
ents misuse */
-+    						if(*s =3D=3D '-') {=20
-+    	                        Info(slide, 0x401, ((char *)slide,
-+        		                  "error:  a valid character encoding should =
follow the -I argument"));
-+    	                        return(PK_PARAM);=20
-+    						}
-+    						strncpy(ISO_CP, s, sizeof(ISO_CP));
-+    					} else { /* -I charset */
-+    						++argv;
-+    						if(!(--argc > 0 && *argv !=3D NULL && **argv !=3D '-')) {
-+    	                        Info(slide, 0x401, ((char *)slide,
-+        		                  "error:  a valid character encoding should =
follow the -I argument"));
-+    	                        return(PK_PARAM);=20
-+    						}
-+    						s =3D *argv;
-+    						strncpy(ISO_CP, s, sizeof(ISO_CP));
-+    					}
-+    					while(*(++s)); /* No params straight after charset name */
-+    				}
-+    				break;
-+#endif /* ?UNIX */
-                 case 'l':      /* longer form of "ls -l" type listing *=
/
-                     if (negative)
-                         uO.lflag =3D -2, negative =3D 0;
-@@ -521,6 +554,35 @@
-                         G.M_flag =3D TRUE;
-                     break;
- #endif
-+#ifdef UNIX
-+    			case ('O'):
-+                    if (negative) {
-+                        Info(slide, 0x401, ((char *)slide,
-+                          "error:  encodings can't be negated"));
-+                        return(PK_PARAM);
-+    				} else {
-+    					if(*s) { /* Handle the -Ocharset case */
-+    						/* Assume that charsets can't start with a dash to spot argum=
ents misuse */
-+    						if(*s =3D=3D '-') {=20
-+    	                        Info(slide, 0x401, ((char *)slide,
-+        		                  "error:  a valid character encoding should =
follow the -I argument"));
-+    	                        return(PK_PARAM);=20
-+    						}
-+    						strncpy(OEM_CP, s, sizeof(OEM_CP));
-+    					} else { /* -O charset */
-+    						++argv;
-+    						if(!(--argc > 0 && *argv !=3D NULL && **argv !=3D '-')) {
-+    	                        Info(slide, 0x401, ((char *)slide,
-+        		                  "error:  a valid character encoding should =
follow the -O argument"));
-+    	                        return(PK_PARAM);=20
-+    						}
-+    						s =3D *argv;
-+    						strncpy(OEM_CP, s, sizeof(OEM_CP));
-+    					}
-+    					while(*(++s)); /* No params straight after charset name */
-+    				}
-+    				break;
-+#endif /* ?UNIX */
-                 case 's':      /* default:  shorter "ls -l" type listin=
g */
-                     if (negative)
-                         uO.lflag =3D -2, negative =3D 0;
diff --git a/meta/recipes-extended/unzip/unzip/09-cve-2014-8139-crc-overf=
low.patch b/meta/recipes-extended/unzip/unzip/09-cve-2014-8139-crc-overfl=
ow.patch
deleted file mode 100644
index 0e497cc65fb..00000000000
--- a/meta/recipes-extended/unzip/unzip/09-cve-2014-8139-crc-overflow.pat=
ch
+++ /dev/null
@@ -1,53 +0,0 @@
-From: sms
-Subject: Fix CVE-2014-8139: CRC32 verification heap-based overflow
-Bug-Debian: http://bugs.debian.org/773722
-
-The patch comes from unzip_6.0-8+deb7u2.debian.tar.gz
-
-Upstream-Status: Backport
-CVE: CVE-2014-8139
-
-Signed-off-by: Roy Li <rongqing.li@windriver.com>
-
---- a/extract.c
-+++ b/extract.c
-@@ -298,6 +298,8 @@
- #ifndef SFX
-    static ZCONST char Far InconsistEFlength[] =3D "bad extra-field entr=
y:\n \
-      EF block length (%u bytes) exceeds remaining EF data (%u bytes)\n"=
;
-+   static ZCONST char Far TooSmallEBlength[] =3D "bad extra-field entry=
:\n \
-+     EF block length (%u bytes) invalid (< %d)\n";
-    static ZCONST char Far InvalidComprDataEAs[] =3D
-      " invalid compressed data for EAs\n";
- #  if (defined(WIN32) && defined(NTSD_EAS))
-@@ -2023,7 +2025,8 @@
-         ebID =3D makeword(ef);
-         ebLen =3D (unsigned)makeword(ef+EB_LEN);
-=20
--        if (ebLen > (ef_len - EB_HEADSIZE)) {
-+        if (ebLen > (ef_len - EB_HEADSIZE))
-+        {
-            /* Discovered some extra field inconsistency! */
-             if (uO.qflag)
-                 Info(slide, 1, ((char *)slide, "%-22s ",
-@@ -2158,11 +2161,19 @@
-                 }
-                 break;
-             case EF_PKVMS:
--                if (makelong(ef+EB_HEADSIZE) !=3D
-+                if (ebLen < 4)
-+                {
-+                    Info(slide, 1,
-+                     ((char *)slide, LoadFarString(TooSmallEBlength),
-+                     ebLen, 4));
-+                }
-+                else if (makelong(ef+EB_HEADSIZE) !=3D
-                     crc32(CRCVAL_INITIAL, ef+(EB_HEADSIZE+4),
-                           (extent)(ebLen-4)))
-+                {
-                     Info(slide, 1, ((char *)slide,
-                       LoadFarString(BadCRC_EAs)));
-+                }
-                 break;
-             case EF_PKW32:
-             case EF_PKUNIX:
diff --git a/meta/recipes-extended/unzip/unzip/10-cve-2014-8140-test-comp=
r-eb.patch b/meta/recipes-extended/unzip/unzip/10-cve-2014-8140-test-comp=
r-eb.patch
deleted file mode 100644
index ca4aaadffe1..00000000000
--- a/meta/recipes-extended/unzip/unzip/10-cve-2014-8140-test-compr-eb.pa=
tch
+++ /dev/null
@@ -1,36 +0,0 @@
-From: sms
-Subject: Fix CVE-2014-8140: out-of-bounds write issue in test_compr_eb()
-Bug-Debian: http://bugs.debian.org/773722
-
-The patch comes from unzip_6.0-8+deb7u2.debian.tar.gz
-
-Upstream-Status: Backport
-CVE: CVE-2014-8140
-
-Signed-off-by: Roy Li <rongqing.li@windriver.com>
-
-Index: unzip60/extract.c
-=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
---- unzip60.orig/extract.c
-+++ unzip60/extract.c
-@@ -2233,10 +2233,17 @@ static int test_compr_eb(__G__ eb, eb_si
-     if (compr_offset < 4)                /* field is not compressed: */
-         return PK_OK;                    /* do nothing and signal OK */
-=20
-+    /* Return no/bad-data error status if any problem is found:
-+     *    1. eb_size is too small to hold the uncompressed size
-+     *       (eb_ucsize).  (Else extract eb_ucsize.)
-+     *    2. eb_ucsize is zero (invalid).  2014-12-04 SMS.
-+     *    3. eb_ucsize is positive, but eb_size is too small to hold
-+     *       the compressed data header.
-+     */
-     if ((eb_size < (EB_UCSIZE_P + 4)) ||
--        ((eb_ucsize =3D makelong(eb+(EB_HEADSIZE+EB_UCSIZE_P))) > 0L &&
--         eb_size <=3D (compr_offset + EB_CMPRHEADLEN)))
--        return IZ_EF_TRUNC;               /* no compressed data! */
-+     ((eb_ucsize =3D makelong( eb+ (EB_HEADSIZE+ EB_UCSIZE_P))) =3D=3D =
0L) ||
-+     ((eb_ucsize > 0L) && (eb_size <=3D (compr_offset + EB_CMPRHEADLEN)=
)))
-+        return IZ_EF_TRUNC;             /* no/bad compressed data! */
-=20
-     method =3D makeword(eb + (EB_HEADSIZE + compr_offset));
-     if ((method =3D=3D STORED) &&
diff --git a/meta/recipes-extended/unzip/unzip/11-cve-2014-8141-getzip64d=
ata.patch b/meta/recipes-extended/unzip/unzip/11-cve-2014-8141-getzip64da=
ta.patch
deleted file mode 100644
index c48c23f3046..00000000000
--- a/meta/recipes-extended/unzip/unzip/11-cve-2014-8141-getzip64data.pat=
ch
+++ /dev/null
@@ -1,145 +0,0 @@
-From: sms
-Subject: Fix CVE-2014-8141: out-of-bounds read issues in getZip64Data()
-Bug-Debian: http://bugs.debian.org/773722
-
-The patch comes from unzip_6.0-8+deb7u2.debian.tar.gz
-
-Upstream-Status: Backport
-CVE: CVE-2014-8141
-
-Signed-off-by: Roy Li <rongqing.li@windriver.com>
-
-
---- a/fileio.c
-+++ b/fileio.c
-@@ -176,6 +176,8 @@
- #endif
- static ZCONST char Far ExtraFieldTooLong[] =3D
-   "warning:  extra field too long (%d).  Ignoring...\n";
-+static ZCONST char Far ExtraFieldCorrupt[] =3D
-+  "warning:  extra field (type: 0x%04x) corrupt.  Continuing...\n";
-=20
- #ifdef WINDLL
-    static ZCONST char Far DiskFullQuery[] =3D
-@@ -2295,7 +2297,12 @@
-             if (readbuf(__G__ (char *)G.extra_field, length) =3D=3D 0)
-                 return PK_EOF;
-             /* Looks like here is where extra fields are read */
--            getZip64Data(__G__ G.extra_field, length);
-+            if (getZip64Data(__G__ G.extra_field, length) !=3D PK_COOL)
-+            {
-+                Info(slide, 0x401, ((char *)slide,
-+                 LoadFarString( ExtraFieldCorrupt), EF_PKSZ64));
-+                error =3D PK_WARN;
-+            }
- #ifdef UNICODE_SUPPORT
-             G.unipath_filename =3D NULL;
-             if (G.UzO.U_flag < 2) {
---- a/process.c
-+++ b/process.c
-@@ -1,5 +1,5 @@
- /*
--  Copyright (c) 1990-2009 Info-ZIP.  All rights reserved.
-+  Copyright (c) 1990-2014 Info-ZIP.  All rights reserved.
-=20
-   See the accompanying file LICENSE, version 2009-Jan-02 or later
-   (the contents of which are also included in unzip.h) for terms of use=
.
-@@ -1901,48 +1901,82 @@
-     and a 4-byte version of disk start number.
-     Sets both local header and central header fields.  Not terribly cle=
ver,
-     but it means that this procedure is only called in one place.
-+
-+    2014-12-05 SMS.
-+    Added checks to ensure that enough data are available before callin=
g
-+    makeint64() or makelong().  Replaced various sizeof() values with
-+    simple ("4" or "8") constants.  (The Zip64 structures do not depend
-+    on our variable sizes.)  Error handling is crude, but we should now
-+    stay within the buffer.
-   ---------------------------------------------------------------------=
------*/
-=20
-+#define Z64FLGS 0xffff
-+#define Z64FLGL 0xffffffff
-+
-     if (ef_len =3D=3D 0 || ef_buf =3D=3D NULL)
-         return PK_COOL;
-=20
-     Trace((stderr,"\ngetZip64Data: scanning extra field of length %u\n"=
,
-       ef_len));
-=20
--    while (ef_len >=3D EB_HEADSIZE) {
-+    while (ef_len >=3D EB_HEADSIZE)
-+    {
-         eb_id =3D makeword(EB_ID + ef_buf);
-         eb_len =3D makeword(EB_LEN + ef_buf);
-=20
--        if (eb_len > (ef_len - EB_HEADSIZE)) {
--            /* discovered some extra field inconsistency! */
-+        if (eb_len > (ef_len - EB_HEADSIZE))
-+        {
-+            /* Extra block length exceeds remaining extra field length.=
 */
-             Trace((stderr,
-               "getZip64Data: block length %u > rest ef_size %u\n", eb_l=
en,
-               ef_len - EB_HEADSIZE));
-             break;
-         }
--        if (eb_id =3D=3D EF_PKSZ64) {
--
-+        if (eb_id =3D=3D EF_PKSZ64)
-+        {
-           int offset =3D EB_HEADSIZE;
-=20
--          if (G.crec.ucsize =3D=3D 0xffffffff || G.lrec.ucsize =3D=3D 0=
xffffffff){
--            G.lrec.ucsize =3D G.crec.ucsize =3D makeint64(offset + ef_b=
uf);
--            offset +=3D sizeof(G.crec.ucsize);
-+          if ((G.crec.ucsize =3D=3D Z64FLGL) || (G.lrec.ucsize =3D=3D Z=
64FLGL))
-+          {
-+            if (offset+ 8 > ef_len)
-+              return PK_ERR;
-+
-+            G.crec.ucsize =3D G.lrec.ucsize =3D makeint64(offset + ef_b=
uf);
-+            offset +=3D 8;
-           }
--          if (G.crec.csize =3D=3D 0xffffffff || G.lrec.csize =3D=3D 0xf=
fffffff){
--            G.csize =3D G.lrec.csize =3D G.crec.csize =3D makeint64(off=
set + ef_buf);
--            offset +=3D sizeof(G.crec.csize);
-+
-+          if ((G.crec.csize =3D=3D Z64FLGL) || (G.lrec.csize =3D=3D Z64=
FLGL))
-+          {
-+            if (offset+ 8 > ef_len)
-+              return PK_ERR;
-+
-+            G.csize =3D G.crec.csize =3D G.lrec.csize =3D makeint64(off=
set + ef_buf);
-+            offset +=3D 8;
-           }
--          if (G.crec.relative_offset_local_header =3D=3D 0xffffffff){
-+
-+          if (G.crec.relative_offset_local_header =3D=3D Z64FLGL)
-+          {
-+            if (offset+ 8 > ef_len)
-+              return PK_ERR;
-+
-             G.crec.relative_offset_local_header =3D makeint64(offset + =
ef_buf);
--            offset +=3D sizeof(G.crec.relative_offset_local_header);
-+            offset +=3D 8;
-           }
--          if (G.crec.disk_number_start =3D=3D 0xffff){
-+
-+          if (G.crec.disk_number_start =3D=3D Z64FLGS)
-+          {
-+            if (offset+ 4 > ef_len)
-+              return PK_ERR;
-+
-             G.crec.disk_number_start =3D (zuvl_t)makelong(offset + ef_b=
uf);
--            offset +=3D sizeof(G.crec.disk_number_start);
-+            offset +=3D 4;
-           }
-+#if 0
-+          break;                /* Expect only one EF_PKSZ64 block. */
-+#endif /* 0 */
-         }
-=20
--        /* Skip this extra field block */
-+        /* Skip this extra field block. */
-         ef_buf +=3D (eb_len + EB_HEADSIZE);
-         ef_len -=3D (eb_len + EB_HEADSIZE);
-     }
diff --git a/meta/recipes-extended/unzip/unzip/18-cve-2014-9913-unzip-buf=
fer-overflow.patch b/meta/recipes-extended/unzip/unzip/18-cve-2014-9913-u=
nzip-buffer-overflow.patch
deleted file mode 100644
index 3c02d596ccc..00000000000
--- a/meta/recipes-extended/unzip/unzip/18-cve-2014-9913-unzip-buffer-ove=
rflow.patch
+++ /dev/null
@@ -1,33 +0,0 @@
-From: "Steven M. Schweda" <sms@antinode.info>
-Subject: Fix CVE-2014-9913, buffer overflow in unzip
-Bug: https://sourceforge.net/p/infozip/bugs/27/
-Bug-Debian: https://bugs.debian.org/847485
-Bug-Ubuntu: https://launchpad.net/bugs/387350
-X-Debian-version: 6.0-21
-
-Upstream-Status: Backport
-CVE: CVE-2014-9913
-Signed-off-by: Zhixiong Chi <zhixiong.chi@windriver.com>
-
---- a/list.c
-+++ b/list.c
-@@ -339,7 +339,18 @@
-                 G.crec.compression_method =3D=3D ENHDEFLATED) {
-                 methbuf[5] =3D dtype[(G.crec.general_purpose_bit_flag>>=
1) & 3];
-             } else if (methnum >=3D NUM_METHODS) {
--                sprintf(&methbuf[4], "%03u", G.crec.compression_method)=
;
-+                /* 2013-02-26 SMS.
-+                 * http://sourceforge.net/p/infozip/bugs/27/  CVE-2014-=
9913.
-+                 * Unexpectedly large compression methods overflow
-+                 * &methbuf[].  Use the old, three-digit decimal format
-+                 * for values which fit.  Otherwise, sacrifice the
-+                 * colon, and use four-digit hexadecimal.
-+                 */
-+                if (G.crec.compression_method <=3D 999) {
-+                    sprintf( &methbuf[ 4], "%03u", G.crec.compression_m=
ethod);
-+                } else {
-+                    sprintf( &methbuf[ 3], "%04X", G.crec.compression_m=
ethod);
-+                }
-             }
-=20
- #if 0       /* GRR/Euro:  add this? */
diff --git a/meta/recipes-extended/unzip/unzip/19-cve-2016-9844-zipinfo-b=
uffer-overflow.patch b/meta/recipes-extended/unzip/unzip/19-cve-2016-9844=
-zipinfo-buffer-overflow.patch
deleted file mode 100644
index ffadbc2efa4..00000000000
--- a/meta/recipes-extended/unzip/unzip/19-cve-2016-9844-zipinfo-buffer-o=
verflow.patch
+++ /dev/null
@@ -1,32 +0,0 @@
-From: "Steven M. Schweda" <sms@antinode.info>
-Subject: Fix CVE-2016-9844, buffer overflow in zipinfo
-Bug-Debian: https://bugs.debian.org/847486
-Bug-Ubuntu: https://launchpad.net/bugs/1643750
-X-Debian-version: 6.0-21
-
-Upstream-Status: Backport
-CVE: CVE-2016-9844
-Signed-off-by: Zhixiong Chi <zhixiong.chi@windriver.com>
-
---- a/zipinfo.c
-+++ b/zipinfo.c
-@@ -1921,7 +1921,18 @@
-         ush  dnum=3D(ush)((G.crec.general_purpose_bit_flag>>1) & 3);
-         methbuf[3] =3D dtype[dnum];
-     } else if (methnum >=3D NUM_METHODS) {   /* unknown */
--        sprintf(&methbuf[1], "%03u", G.crec.compression_method);
-+        /* 2016-12-05 SMS.
-+         * https://launchpad.net/bugs/1643750
-+         * Unexpectedly large compression methods overflow
-+         * &methbuf[].  Use the old, three-digit decimal format
-+         * for values which fit.  Otherwise, sacrifice the "u",
-+         * and use four-digit hexadecimal.
-+         */
-+        if (G.crec.compression_method <=3D 999) {
-+            sprintf( &methbuf[ 1], "%03u", G.crec.compression_method);
-+        } else {
-+            sprintf( &methbuf[ 0], "%04X", G.crec.compression_method);
-+        }
-     }
-=20
-     for (k =3D 0;  k < 15;  ++k)
diff --git a/meta/recipes-extended/unzip/unzip/CVE-2015-7696.patch b/meta=
/recipes-extended/unzip/unzip/CVE-2015-7696.patch
deleted file mode 100644
index 87eed965d03..00000000000
--- a/meta/recipes-extended/unzip/unzip/CVE-2015-7696.patch
+++ /dev/null
@@ -1,39 +0,0 @@
-Upstream-Status: Backport
-CVE: CVE-2015-7696
-Signed-off-by: Tudor Florea <tudor.flore@enea.com>
-
-From 68efed87fabddd450c08f3112f62a73f61d493c9 Mon Sep 17 00:00:00 2001
-From: Petr Stodulka <pstodulk@redhat.com>
-Date: Mon, 14 Sep 2015 18:23:17 +0200
-Subject: [PATCH 1/2] upstream fix for heap overflow
-
-https://bugzilla.redhat.com/attachment.cgi?id=3D1073002
----
- crypt.c | 12 +++++++++++-
- 1 file changed, 11 insertions(+), 1 deletion(-)
-
-diff --git a/crypt.c b/crypt.c
-index 784e411..a8975f2 100644
---- a/crypt.c
-+++ b/crypt.c
-@@ -465,7 +465,17 @@ int decrypt(__G__ passwrd)
-     GLOBAL(pInfo->encrypted) =3D FALSE;
-     defer_leftover_input(__G);
-     for (n =3D 0; n < RAND_HEAD_LEN; n++) {
--        b =3D NEXTBYTE;
-+        /* 2012-11-23 SMS.  (OUSPG report.)
-+         * Quit early if compressed size < HEAD_LEN.  The resulting
-+         * error message ("unable to get password") could be improved,
-+         * but it's better than trying to read nonexistent data, and
-+         * then continuing with a negative G.csize.  (See
-+         * fileio.c:readbyte()).
-+         */
-+        if ((b =3D NEXTBYTE) =3D=3D (ush)EOF)
-+        {
-+            return PK_ERR;
-+        }
-         h[n] =3D (uch)b;
-         Trace((stdout, " (%02x)", h[n]));
-     }
---=20
-2.4.6
diff --git a/meta/recipes-extended/unzip/unzip/CVE-2015-7697.patch b/meta=
/recipes-extended/unzip/unzip/CVE-2015-7697.patch
deleted file mode 100644
index a8f293674b9..00000000000
--- a/meta/recipes-extended/unzip/unzip/CVE-2015-7697.patch
+++ /dev/null
@@ -1,32 +0,0 @@
-Upstream-Status: Backport
-CVE: CVE-2015-7697
-Signed-off-by: Tudor Florea <tudor.flore@enea.com>
-
-From bd8a743ee0a77e65ad07ef4196c4cd366add3f26 Mon Sep 17 00:00:00 2001
-From: Kamil Dudka <kdudka@redhat.com>
-Date: Mon, 14 Sep 2015 18:24:56 +0200
-Subject: [PATCH 2/2] fix infinite loop when extracting empty bzip2 data
-
----
- extract.c | 6 ++++++
- 1 file changed, 6 insertions(+)
-
-diff --git a/extract.c b/extract.c
-index 7134bfe..29db027 100644
---- a/extract.c
-+++ b/extract.c
-@@ -2733,6 +2733,12 @@ __GDEF
-     int repeated_buf_err;
-     bz_stream bstrm;
-=20
-+    if (G.incnt <=3D 0 && G.csize <=3D 0L) {
-+        /* avoid an infinite loop */
-+        Trace((stderr, "UZbunzip2() got empty input\n"));
-+        return 2;
-+    }
-+
- #if (defined(DLL) && !defined(NO_SLIDE_REDIR))
-     if (G.redirect_slide)
-         wsize =3D G.redirect_size, redirSlide =3D G.redirect_buffer;
---=20
-2.4.6
diff --git a/meta/recipes-extended/unzip/unzip/CVE-2018-18384.patch b/met=
a/recipes-extended/unzip/unzip/CVE-2018-18384.patch
deleted file mode 100644
index cc9e2c1ea1a..00000000000
--- a/meta/recipes-extended/unzip/unzip/CVE-2018-18384.patch
+++ /dev/null
@@ -1,39 +0,0 @@
-Upstream-Status: Backport [https://sourceforge.net/p/infozip/bugs/53/]
-CVE: CVE-2018-18384
-Signed-off-by: Changqing Li <changqing.li@windriver.com>
-
---- unzip60/list.c=09
-+++ unzip60/list.c=09
-@@ -97,7 +97,7 @@ int list_files(__G)    /* return PK-type
- {
-     int do_this_file=3DFALSE, cfactor, error, error_in_archive=3DPK_COO=
L;
- #ifndef WINDLL
--    char sgn, cfactorstr[10];
-+    char sgn, cfactorstr[1+10+1+1];	/* <sgn><int>%NUL */
-     int longhdr=3D(uO.vflag>1);
- #endif
-     int date_format;
-@@ -389,9 +389,9 @@ int list_files(__G)    /* return PK-type
-             }
- #else /* !WINDLL */
-             if (cfactor =3D=3D 100)
--                sprintf(cfactorstr, LoadFarString(CompFactor100));
-+                snprintf(cfactorstr, sizeof(cfactorstr), LoadFarString(=
CompFactor100));
-             else
--                sprintf(cfactorstr, LoadFarString(CompFactorStr), sgn, =
cfactor);
-+                snprintf(cfactorstr, sizeof(cfactorstr), LoadFarString(=
CompFactorStr), sgn, cfactor);
-             if (longhdr)
-                 Info(slide, 0, ((char *)slide, LoadFarString(LongHdrSta=
ts),
-                   FmZofft(G.crec.ucsize, "8", "u"), methbuf,
-@@ -471,9 +471,9 @@ int list_files(__G)    /* return PK-type
-=20
- #else /* !WINDLL */
-         if (cfactor =3D=3D 100)
--            sprintf(cfactorstr, LoadFarString(CompFactor100));
-+            snprintf(cfactorstr, sizeof(cfactorstr), LoadFarString(Comp=
Factor100));
-         else
--            sprintf(cfactorstr, LoadFarString(CompFactorStr), sgn, cfac=
tor);
-+            snprintf(cfactorstr, sizeof(cfactorstr), LoadFarString(Comp=
FactorStr), sgn, cfactor);
-         if (longhdr) {
-             Info(slide, 0, ((char *)slide, LoadFarString(LongFileTraile=
r),
-               FmZofft(tot_ucsize, "8", "u"), FmZofft(tot_csize, "8", "u=
"),
diff --git a/meta/recipes-extended/unzip/unzip/CVE-2019-13232_p1.patch b/=
meta/recipes-extended/unzip/unzip/CVE-2019-13232_p1.patch
deleted file mode 100644
index d485a1bd6ee..00000000000
--- a/meta/recipes-extended/unzip/unzip/CVE-2019-13232_p1.patch
+++ /dev/null
@@ -1,33 +0,0 @@
-From 080d52c3c9416c731f637f9c6e003961ef43f079 Mon Sep 17 00:00:00 2001
-From: Mark Adler <madler@alumni.caltech.edu>
-Date: Mon, 27 May 2019 08:20:32 -0700
-Subject: [PATCH 1/3] Fix bug in undefer_input() that misplaced the input
- state.
-
-CVE: CVE-2019-13232
-Upstream-Status: Backport
-[https://github.com/madler/unzip/commit/41beb477c5744bc396fa1162ee0c1421=
8ec12213]
-
-Signed-off-by: Dan Tran <dantran@microsoft.com>
----
- fileio.c | 4 +++-
- 1 file changed, 3 insertions(+), 1 deletion(-)
-
-diff --git a/fileio.c b/fileio.c
-index 7605a29..14460f3 100644
---- a/fileio.c
-+++ b/fileio.c
-@@ -532,8 +532,10 @@ void undefer_input(__G)
-          * This condition was checked when G.incnt_leftover was set > 0=
 in
-          * defer_leftover_input(), and it is NOT allowed to touch G.csi=
ze
-          * before calling undefer_input() when (G.incnt_leftover > 0)
--         * (single exception: see read_byte()'s  "G.csize <=3D 0" handl=
ing) !!
-+         * (single exception: see readbyte()'s  "G.csize <=3D 0" handli=
ng) !!
-          */
-+        if (G.csize < 0L)
-+            G.csize =3D 0L;
-         G.incnt =3D G.incnt_leftover + (int)G.csize;
-         G.inptr =3D G.inptr_leftover - (int)G.csize;
-         G.incnt_leftover =3D 0;
---=20
-2.22.0.vfs.1.1.57.gbaf16c8
diff --git a/meta/recipes-extended/unzip/unzip/CVE-2019-13232_p2.patch b/=
meta/recipes-extended/unzip/unzip/CVE-2019-13232_p2.patch
deleted file mode 100644
index 41037a8e24d..00000000000
--- a/meta/recipes-extended/unzip/unzip/CVE-2019-13232_p2.patch
+++ /dev/null
@@ -1,356 +0,0 @@
-From 1aae47fa8935654a84403768f32c03ecbb1be470 Mon Sep 17 00:00:00 2001
-From: Mark Adler <madler@alumni.caltech.edu>
-Date: Tue, 11 Jun 2019 22:01:18 -0700
-Subject: [PATCH 2/3] Detect and reject a zip bomb using overlapped entri=
es.
-
-This detects an invalid zip file that has at least one entry that
-overlaps with another entry or with the central directory to the
-end of the file. A Fifield zip bomb uses overlapped local entries
-to vastly increase the potential inflation ratio. Such an invalid
-zip file is rejected.
-
-See https://www.bamsoftware.com/hacks/zipbomb/ for David Fifield's
-analysis, construction, and examples of such zip bombs.
-
-The detection maintains a list of covered spans of the zip files
-so far, where the central directory to the end of the file and any
-bytes preceding the first entry at zip file offset zero are
-considered covered initially. Then as each entry is decompressed
-or tested, it is considered covered. When a new entry is about to
-be processed, its initial offset is checked to see if it is
-contained by a covered span. If so, the zip file is rejected as
-invalid.
-
-This commit depends on a preceding commit: "Fix bug in
-undefer_input() that misplaced the input state."
-
-CVE: CVE-2019-13232
-Upstream-Status: Backport
-[https://github.com/madler/unzip/commit/47b3ceae397d21bf822bc2ac73052a4b=
1daf8e1c]
-
-Signed-off-by: Dan Tran <dantran@microsoft.com>
----
- extract.c | 190 +++++++++++++++++++++++++++++++++++++++++++++++++++++-
- globals.c |   1 +
- globals.h |   3 +
- process.c |  10 +++
- unzip.h   |   1 +
- 5 files changed, 204 insertions(+), 1 deletion(-)
-
-diff --git a/extract.c b/extract.c
-index 24db2a8..2bb72ba 100644
---- a/extract.c
-+++ b/extract.c
-@@ -321,6 +321,125 @@ static ZCONST char Far UnsupportedExtraField[] =3D
-   "\nerror:  unsupported extra-field compression type (%u)--skipping\n"=
;
- static ZCONST char Far BadExtraFieldCRC[] =3D
-   "error [%s]:  bad extra-field CRC %08lx (should be %08lx)\n";
-+static ZCONST char Far NotEnoughMemCover[] =3D
-+  "error: not enough memory for bomb detection\n";
-+static ZCONST char Far OverlappedComponents[] =3D
-+  "error: invalid zip file with overlapped components (possible zip bom=
b)\n";
-+
-+
-+
-+
-+
-+/* A growable list of spans. */
-+typedef zoff_t bound_t;
-+typedef struct {
-+    bound_t beg;        /* start of the span */
-+    bound_t end;        /* one past the end of the span */
-+} span_t;
-+typedef struct {
-+    span_t *span;       /* allocated, distinct, and sorted list of span=
s */
-+    size_t num;         /* number of spans in the list */
-+    size_t max;         /* allocated number of spans (num <=3D max) */
-+} cover_t;
-+
-+/*
-+ * Return the index of the first span in cover whose beg is greater tha=
n val.
-+ * If there is no such span, then cover->num is returned.
-+ */
-+static size_t cover_find(cover, val)
-+    cover_t *cover;
-+    bound_t val;
-+{
-+    size_t lo =3D 0, hi =3D cover->num;
-+    while (lo < hi) {
-+        size_t mid =3D (lo + hi) >> 1;
-+        if (val < cover->span[mid].beg)
-+            hi =3D mid;
-+        else
-+            lo =3D mid + 1;
-+    }
-+    return hi;
-+}
-+
-+/* Return true if val lies within any one of the spans in cover. */
-+static int cover_within(cover, val)
-+    cover_t *cover;
-+    bound_t val;
-+{
-+    size_t pos =3D cover_find(cover, val);
-+    return pos > 0 && val < cover->span[pos - 1].end;
-+}
-+
-+/*
-+ * Add a new span to the list, but only if the new span does not overla=
p any
-+ * spans already in the list. The new span covers the values beg..end-1=
. beg
-+ * must be less than end.
-+ *
-+ * Keep the list sorted and merge adjacent spans. Grow the allocated sp=
ace for
-+ * the list as needed. On success, 0 is returned. If the new span overl=
aps any
-+ * existing spans, then 1 is returned and the new span is not added to =
the
-+ * list. If the new span is invalid because beg is greater than or equa=
l to
-+ * end, then -1 is returned. If the list needs to be grown but the memo=
ry
-+ * allocation fails, then -2 is returned.
-+ */
-+static int cover_add(cover, beg, end)
-+    cover_t *cover;
-+    bound_t beg;
-+    bound_t end;
-+{
-+    size_t pos;
-+    int prec, foll;
-+
-+    if (beg >=3D end)
-+    /* The new span is invalid. */
-+        return -1;
-+
-+    /* Find where the new span should go, and make sure that it does no=
t
-+       overlap with any existing spans. */
-+    pos =3D cover_find(cover, beg);
-+    if ((pos > 0 && beg < cover->span[pos - 1].end) ||
-+        (pos < cover->num && end > cover->span[pos].beg))
-+        return 1;
-+
-+    /* Check for adjacencies. */
-+    prec =3D pos > 0 && beg =3D=3D cover->span[pos - 1].end;
-+    foll =3D pos < cover->num && end =3D=3D cover->span[pos].beg;
-+    if (prec && foll) {
-+        /* The new span connects the preceding and following spans. Mer=
ge the
-+           following span into the preceding span, and delete the follo=
wing
-+           span. */
-+        cover->span[pos - 1].end =3D cover->span[pos].end;
-+        cover->num--;
-+        memmove(cover->span + pos, cover->span + pos + 1,
-+                (cover->num - pos) * sizeof(span_t));
-+    }
-+    else if (prec)
-+        /* The new span is adjacent only to the preceding span. Extend =
the end
-+           of the preceding span. */
-+        cover->span[pos - 1].end =3D end;
-+    else if (foll)
-+        /* The new span is adjacent only to the following span. Extend =
the
-+           beginning of the following span. */
-+        cover->span[pos].beg =3D beg;
-+    else {
-+        /* The new span has gaps between both the preceding and the fol=
lowing
-+           spans. Assure that there is room and insert the span.  */
-+        if (cover->num =3D=3D cover->max) {
-+            size_t max =3D cover->max =3D=3D 0 ? 16 : cover->max << 1;
-+            span_t *span =3D realloc(cover->span, max * sizeof(span_t))=
;
-+            if (span =3D=3D NULL)
-+                return -2;
-+            cover->span =3D span;
-+            cover->max =3D max;
-+        }
-+        memmove(cover->span + pos + 1, cover->span + pos,
-+                (cover->num - pos) * sizeof(span_t));
-+        cover->num++;
-+        cover->span[pos].beg =3D beg;
-+        cover->span[pos].end =3D end;
-+    }
-+    return 0;
-+}
-=20
-=20
-=20
-@@ -376,6 +495,29 @@ int extract_or_test_files(__G)    /* return PK-type=
 error code */
-     }
- #endif /* !SFX || SFX_EXDIR */
-=20
-+    /* One more: initialize cover structure for bomb detection. Start w=
ith a
-+       span that covers the central directory though the end of the fil=
e. */
-+    if (G.cover =3D=3D NULL) {
-+        G.cover =3D malloc(sizeof(cover_t));
-+        if (G.cover =3D=3D NULL) {
-+            Info(slide, 0x401, ((char *)slide,
-+              LoadFarString(NotEnoughMemCover)));
-+            return PK_MEM;
-+        }
-+        ((cover_t *)G.cover)->span =3D NULL;
-+        ((cover_t *)G.cover)->max =3D 0;
-+    }
-+    ((cover_t *)G.cover)->num =3D 0;
-+    if ((G.extra_bytes !=3D 0 &&
-+         cover_add((cover_t *)G.cover, 0, G.extra_bytes) !=3D 0) ||
-+        cover_add((cover_t *)G.cover,
-+                  G.extra_bytes + G.ecrec.offset_start_central_director=
y,
-+                  G.ziplen) !=3D 0) {
-+        Info(slide, 0x401, ((char *)slide,
-+          LoadFarString(NotEnoughMemCover)));
-+        return PK_MEM;
-+    }
-+
- /*---------------------------------------------------------------------=
------
-     The basic idea of this function is as follows.  Since the central d=
i-
-     rectory lies at the end of the zipfile and the member files lie at =
the
-@@ -593,7 +735,8 @@ int extract_or_test_files(__G)    /* return PK-type =
error code */
-             if (error > error_in_archive)
-                 error_in_archive =3D error;
-             /* ...and keep going (unless disk full or user break) */
--            if (G.disk_full > 1 || error_in_archive =3D=3D IZ_CTRLC) {
-+            if (G.disk_full > 1 || error_in_archive =3D=3D IZ_CTRLC ||
-+                error =3D=3D PK_BOMB) {
-                 /* clear reached_end to signal premature stop ... */
-                 reached_end =3D FALSE;
-                 /* ... and cancel scanning the central directory */
-@@ -1062,6 +1205,11 @@ static int extract_or_test_entrylist(__G__ numchu=
nk,
-=20
-         /* seek_zipf(__G__ pInfo->offset);  */
-         request =3D G.pInfo->offset + G.extra_bytes;
-+        if (cover_within((cover_t *)G.cover, request)) {
-+            Info(slide, 0x401, ((char *)slide,
-+              LoadFarString(OverlappedComponents)));
-+            return PK_BOMB;
-+        }
-         inbuf_offset =3D request % INBUFSIZ;
-         bufstart =3D request - inbuf_offset;
-=20
-@@ -1593,6 +1741,18 @@ reprompt:
-             return IZ_CTRLC;        /* cancel operation by user request=
 */
-         }
- #endif
-+        error =3D cover_add((cover_t *)G.cover, request,
-+                          G.cur_zipfile_bufstart + (G.inptr - G.inbuf))=
;
-+        if (error < 0) {
-+            Info(slide, 0x401, ((char *)slide,
-+              LoadFarString(NotEnoughMemCover)));
-+            return PK_MEM;
-+        }
-+        if (error !=3D 0) {
-+            Info(slide, 0x401, ((char *)slide,
-+              LoadFarString(OverlappedComponents)));
-+            return PK_BOMB;
-+        }
- #ifdef MACOS  /* MacOS is no preemptive OS, thus call event-handling by=
 hand */
-         UserStop();
- #endif
-@@ -1994,6 +2154,34 @@ static int extract_or_test_member(__G)    /* retu=
rn PK-type error code */
-     }
-=20
-     undefer_input(__G);
-+
-+    if ((G.lrec.general_purpose_bit_flag & 8) !=3D 0) {
-+        /* skip over data descriptor (harder than it sounds, due to sig=
nature
-+         * ambiguity)
-+         */
-+#       define SIG 0x08074b50
-+#       define LOW 0xffffffff
-+        uch buf[12];
-+        unsigned shy =3D 12 - readbuf((char *)buf, 12);
-+        ulg crc =3D shy ? 0 : makelong(buf);
-+        ulg clen =3D shy ? 0 : makelong(buf + 4);
-+        ulg ulen =3D shy ? 0 : makelong(buf + 8); /* or high clen if ZI=
P64 */
-+        if (crc =3D=3D SIG &&                       /* if not SIG, no s=
ignature */
-+            (G.lrec.crc32 !=3D SIG ||             /* if not SIG, have s=
ignature */
-+             (clen =3D=3D SIG &&                    /* if not SIG, no s=
ignature */
-+              ((G.lrec.csize & LOW) !=3D SIG ||   /* if not SIG, have s=
ignature */
-+               (ulen =3D=3D SIG &&                  /* if not SIG, no s=
ignature */
-+                (G.zip64 ? G.lrec.csize >> 32 : G.lrec.ucsize) !=3D SIG
-+                                                /* if not SIG, have sig=
nature */
-+                )))))
-+                   /* skip four more bytes to account for signature */
-+                   shy +=3D 4 - readbuf((char *)buf, 4);
-+        if (G.zip64)
-+            shy +=3D 8 - readbuf((char *)buf, 8); /* skip eight more fo=
r ZIP64 */
-+        if (shy)
-+            error =3D PK_ERR;
-+    }
-+
-     return error;
-=20
- } /* end function extract_or_test_member() */
-diff --git a/globals.c b/globals.c
-index fa8cca5..1e0f608 100644
---- a/globals.c
-+++ b/globals.c
-@@ -181,6 +181,7 @@ Uz_Globs *globalsCtor()
- # if (!defined(NO_TIMESTAMPS))
-     uO.D_flag=3D1;    /* default to '-D', no restoration of dir timesta=
mps */
- # endif
-+    G.cover =3D NULL;     /* not allocated yet */
- #endif
-=20
-     uO.lflag=3D(-1);
-diff --git a/globals.h b/globals.h
-index 11b7215..2bdcdeb 100644
---- a/globals.h
-+++ b/globals.h
-@@ -260,12 +260,15 @@ typedef struct Globals {
-     ecdir_rec       ecrec;         /* used in unzip.c, extract.c */
-     z_stat   statbuf;              /* used by main, mapname, check_for_=
newer */
-=20
-+    int zip64;                     /* true if Zip64 info in extra field=
 */
-+
-     int      mem_mode;
-     uch      *outbufptr;           /* extract.c static */
-     ulg      outsize;              /* extract.c static */
-     int      reported_backslash;   /* extract.c static */
-     int      disk_full;
-     int      newfile;
-+    void     **cover;              /* used in extract.c for bomb detect=
ion */
-=20
-     int      didCRlast;            /* fileio static */
-     ulg      numlines;             /* fileio static: number of lines pr=
inted */
-diff --git a/process.c b/process.c
-index a3c1a4d..208619c 100644
---- a/process.c
-+++ b/process.c
-@@ -637,6 +637,13 @@ void free_G_buffers(__G)     /* releases all memory=
 allocated in global vars */
-     }
- #endif
-=20
-+    /* Free the cover span list and the cover structure. */
-+    if (G.cover !=3D NULL) {
-+        free(*(G.cover));
-+        free(G.cover);
-+        G.cover =3D NULL;
-+    }
-+
- } /* end function free_G_buffers() */
-=20
-=20
-@@ -1905,6 +1912,7 @@ int getZip64Data(__G__ ef_buf, ef_len)
-=20
- #define Z64FLGS 0xffff
- #define Z64FLGL 0xffffffff
-+    G.zip64 =3D FALSE;
-=20
-     if (ef_len =3D=3D 0 || ef_buf =3D=3D NULL)
-         return PK_COOL;
-@@ -1964,6 +1972,8 @@ int getZip64Data(__G__ ef_buf, ef_len)
-             G.crec.disk_number_start =3D (zuvl_t)makelong(offset + ef_b=
uf);
-             offset +=3D 4;
-           }
-+
-+          G.zip64 =3D TRUE;
- #if 0
-           break;                /* Expect only one EF_PKSZ64 block. */
- #endif /* 0 */
-diff --git a/unzip.h b/unzip.h
-index 5b2a326..ed24a5b 100644
---- a/unzip.h
-+++ b/unzip.h
-@@ -645,6 +645,7 @@ typedef struct _Uzp_cdir_Rec {
- #define PK_NOZIP           9   /* zipfile not found */
- #define PK_PARAM          10   /* bad or illegal parameters specified *=
/
- #define PK_FIND           11   /* no files found */
-+#define PK_BOMB           12   /* likely zip bomb */
- #define PK_DISK           50   /* disk full */
- #define PK_EOF            51   /* unexpected EOF */
-=20
---=20
-2.22.0.vfs.1.1.57.gbaf16c8
diff --git a/meta/recipes-extended/unzip/unzip/CVE-2019-13232_p3.patch b/=
meta/recipes-extended/unzip/unzip/CVE-2019-13232_p3.patch
deleted file mode 100644
index fd26fdd8331..00000000000
--- a/meta/recipes-extended/unzip/unzip/CVE-2019-13232_p3.patch
+++ /dev/null
@@ -1,121 +0,0 @@
-From be88aa4811af47ca06d8b7dcda294f899eba70ea Mon Sep 17 00:00:00 2001
-From: Mark Adler <madler@alumni.caltech.edu>
-Date: Thu, 25 Jul 2019 20:43:17 -0700
-Subject: [PATCH 3/3] Do not raise a zip bomb alert for a misplaced centr=
al
- directory.
-
-There is a zip-like file in the Firefox distribution, omni.ja,
-which is a zip container with the central directory placed at the
-start of the file instead of after the local entries as required
-by the zip standard. This commit marks the actual location of the
-central directory, as well as the end of central directory records,
-as disallowed locations. This now permits such containers to not
-raise a zip bomb alert, where in fact there are no overlaps.
-
-CVE: CVE-2019-13232
-Upstream-Status: Backport
-[https://github.com/madler/unzip/commit/6d351831be705cc26d897db44f878a97=
8f4138fc]
-
-Signed-off-by: Dan Tran <dantran@microsoft.com>
----
- extract.c | 25 +++++++++++++++++++------
- process.c |  6 ++++++
- unzpriv.h | 10 ++++++++++
- 3 files changed, 35 insertions(+), 6 deletions(-)
-
-diff --git a/extract.c b/extract.c
-index 2bb72ba..a9dcca8 100644
---- a/extract.c
-+++ b/extract.c
-@@ -495,8 +495,11 @@ int extract_or_test_files(__G)    /* return PK-type=
 error code */
-     }
- #endif /* !SFX || SFX_EXDIR */
-=20
--    /* One more: initialize cover structure for bomb detection. Start w=
ith a
--       span that covers the central directory though the end of the fil=
e. */
-+    /* One more: initialize cover structure for bomb detection. Start w=
ith
-+       spans that cover any extra bytes at the start, the central direc=
tory,
-+       the end of central directory record (including the Zip64 end of =
central
-+       directory locator, if present), and the Zip64 end of central dir=
ectory
-+       record, if present. */
-     if (G.cover =3D=3D NULL) {
-         G.cover =3D malloc(sizeof(cover_t));
-         if (G.cover =3D=3D NULL) {
-@@ -508,15 +511,25 @@ int extract_or_test_files(__G)    /* return PK-typ=
e error code */
-         ((cover_t *)G.cover)->max =3D 0;
-     }
-     ((cover_t *)G.cover)->num =3D 0;
--    if ((G.extra_bytes !=3D 0 &&
--         cover_add((cover_t *)G.cover, 0, G.extra_bytes) !=3D 0) ||
--        cover_add((cover_t *)G.cover,
-+    if (cover_add((cover_t *)G.cover,
-                   G.extra_bytes + G.ecrec.offset_start_central_director=
y,
--                  G.ziplen) !=3D 0) {
-+                  G.extra_bytes + G.ecrec.offset_start_central_director=
y +
-+                  G.ecrec.size_central_directory) !=3D 0) {
-         Info(slide, 0x401, ((char *)slide,
-           LoadFarString(NotEnoughMemCover)));
-         return PK_MEM;
-     }
-+    if ((G.extra_bytes !=3D 0 &&
-+         cover_add((cover_t *)G.cover, 0, G.extra_bytes) !=3D 0) ||
-+        (G.ecrec.have_ecr64 &&
-+         cover_add((cover_t *)G.cover, G.ecrec.ec64_start,
-+                   G.ecrec.ec64_end) !=3D 0) ||
-+        cover_add((cover_t *)G.cover, G.ecrec.ec_start,
-+                  G.ecrec.ec_end) !=3D 0) {
-+        Info(slide, 0x401, ((char *)slide,
-+          LoadFarString(OverlappedComponents)));
-+        return PK_BOMB;
-+    }
-=20
- /*---------------------------------------------------------------------=
------
-     The basic idea of this function is as follows.  Since the central d=
i-
-diff --git a/process.c b/process.c
-index 208619c..5f8f6c6 100644
---- a/process.c
-+++ b/process.c
-@@ -1408,6 +1408,10 @@ static int find_ecrec64(__G__ searchlen)         =
/* return PK-class error */
-=20
-     /* Now, we are (almost) sure that we have a Zip64 archive. */
-     G.ecrec.have_ecr64 =3D 1;
-+    G.ecrec.ec_start -=3D ECLOC64_SIZE+4;
-+    G.ecrec.ec64_start =3D ecrec64_start_offset;
-+    G.ecrec.ec64_end =3D ecrec64_start_offset +
-+                       12 + makeint64(&byterec[ECREC64_LENGTH]);
-=20
-     /* Update the "end-of-central-dir offset" for later checks. */
-     G.real_ecrec_offset =3D ecrec64_start_offset;
-@@ -1542,6 +1546,8 @@ static int find_ecrec(__G__ searchlen)          /*=
 return PK-class error */
-       makelong(&byterec[OFFSET_START_CENTRAL_DIRECTORY]);
-     G.ecrec.zipfile_comment_length =3D
-       makeword(&byterec[ZIPFILE_COMMENT_LENGTH]);
-+    G.ecrec.ec_start =3D G.real_ecrec_offset;
-+    G.ecrec.ec_end =3D G.ecrec.ec_start + 22 + G.ecrec.zipfile_comment_=
length;
-=20
-     /* Now, we have to read the archive comment, BEFORE the file pointe=
r
-        is moved away backwards to seek for a Zip64 ECLOC64 structure.
-diff --git a/unzpriv.h b/unzpriv.h
-index c8d3eab..5e177c7 100644
---- a/unzpriv.h
-+++ b/unzpriv.h
-@@ -2185,6 +2185,16 @@ typedef struct VMStimbuf {
-        int have_ecr64;                  /* valid Zip64 ecdir-record exi=
sts */
-        int is_zip64_archive;            /* Zip64 ecdir-record is mandat=
ory */
-        ush zipfile_comment_length;
-+       zusz_t ec_start, ec_end;         /* offsets of start and end of =
the
-+                                           end of central directory rec=
ord,
-+                                           including if present the Zip=
64
-+                                           end of central directory loc=
ator,
-+                                           which immediately precedes t=
he
-+                                           end of central directory rec=
ord */
-+       zusz_t ec64_start, ec64_end;     /* if have_ecr64 is true, then =
these
-+                                           are the offsets of the start=
 and
-+                                           end of the Zip64 end of cent=
ral
-+                                           directory record */
-    } ecdir_rec;
-=20
-=20
---=20
-2.22.0.vfs.1.1.57.gbaf16c8
-
diff --git a/meta/recipes-extended/unzip/unzip/CVE-2021-4217.patch b/meta=
/recipes-extended/unzip/unzip/CVE-2021-4217.patch
deleted file mode 100644
index c0103444fc6..00000000000
--- a/meta/recipes-extended/unzip/unzip/CVE-2021-4217.patch
+++ /dev/null
@@ -1,67 +0,0 @@
-From 731d698377dbd1f5b1b90efeb8094602ed59fc40 Mon Sep 17 00:00:00 2001
-From: Nils Bars <nils.bars@t-online.de>
-Date: Mon, 17 Jan 2022 16:53:16 +0000
-Subject: [PATCH] Fix null pointer dereference and use of uninitialized d=
ata
-
-This fixes a bug that causes use of uninitialized heap data if `readbuf`=
 fails
-to read as many bytes as indicated by the extra field length attribute.
-Furthermore, this fixes a null pointer dereference if an archive contain=
s an
-`EF_UNIPATH` extra field but does not have a filename set.
----
- fileio.c  | 5 ++++-
- process.c | 6 +++++-
- 2 files changed, 9 insertions(+), 2 deletions(-)=20
----
-
-Patch from:
-https://bugs.launchpad.net/ubuntu/+source/unzip/+bug/1957077
-https://launchpadlibrarian.net/580782282/0001-Fix-null-pointer-dereferen=
ce-and-use-of-uninitialized-data.patch
-Regenerated to apply without offsets.
-
-CVE: CVE-2021-4217
-
-Upstream-Status: Inactive-Upstream [infozip upstream inactive]
-
-Signed-off-by: Joe Slater <joe.slater@windriver.com>
-
-
-diff --git a/fileio.c b/fileio.c
-index 14460f3..1dc319e 100644
---- a/fileio.c
-+++ b/fileio.c
-@@ -2301,8 +2301,11 @@ int do_string(__G__ length, option)   /* return P=
K-type error code */
-             seek_zipf(__G__ G.cur_zipfile_bufstart - G.extra_bytes +
-                       (G.inptr-G.inbuf) + length);
-         } else {
--            if (readbuf(__G__ (char *)G.extra_field, length) =3D=3D 0)
-+            unsigned bytes_read =3D readbuf(__G__ (char *)G.extra_field=
, length);
-+            if (bytes_read =3D=3D 0)
-                 return PK_EOF;
-+            if (bytes_read !=3D length)
-+                return PK_ERR;
-             /* Looks like here is where extra fields are read */
-             if (getZip64Data(__G__ G.extra_field, length) !=3D PK_COOL)
-             {
-diff --git a/process.c b/process.c
-index 5f8f6c6..de843a5 100644
---- a/process.c
-+++ b/process.c
-@@ -2058,10 +2058,14 @@ int getUnicodeData(__G__ ef_buf, ef_len)
-           G.unipath_checksum =3D makelong(offset + ef_buf);
-           offset +=3D 4;
-=20
-+          if (!G.filename_full) {
-+            /* Check if we have a unicode extra section but no filename=
 set */
-+            return PK_ERR;
-+          }
-+
-           /*
-            * Compute 32-bit crc
-            */
--
-           chksum =3D crc32(chksum, (uch *)(G.filename_full),
-                          strlen(G.filename_full));
-=20
---=20
-2.32.0
-
diff --git a/meta/recipes-extended/unzip/unzip/CVE-2022-0529.patch b/meta=
/recipes-extended/unzip/unzip/CVE-2022-0529.patch
deleted file mode 100644
index 1c1e120deb6..00000000000
--- a/meta/recipes-extended/unzip/unzip/CVE-2022-0529.patch
+++ /dev/null
@@ -1,39 +0,0 @@
-https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=3D1010355
-
-CVE: CVE-2022-0529
-Upstream-Status: Inactive-Upstream [need a new release]
-
-diff --git a/process.c b/process.c
-index d2a846e..99b9c7b 100644
---- a/process.c
-+++ b/process.c
-@@ -2507,13 +2507,15 @@ char *wide_to_local_string(wide_string, escape_a=
ll)
-   char buf[9];
-   char *buffer =3D NULL;
-   char *local_string =3D NULL;
-+  size_t buffer_size;
-=20
-   for (wsize =3D 0; wide_string[wsize]; wsize++) ;
-=20
-   if (max_bytes < MAX_ESCAPE_BYTES)
-     max_bytes =3D MAX_ESCAPE_BYTES;
-=20
--  if ((buffer =3D (char *)malloc(wsize * max_bytes + 1)) =3D=3D NULL) {
-+  buffer_size =3D wsize * max_bytes + 1;
-+  if ((buffer =3D (char *)malloc(buffer_size)) =3D=3D NULL) {
-     return NULL;
-   }
-=20
-@@ -2552,7 +2554,11 @@ char *wide_to_local_string(wide_string, escape_al=
l)
-       /* no MB for this wide */
-         /* use escape for wide character */
-         char *escape_string =3D wide_to_escape_string(wide_string[i]);
--        strcat(buffer, escape_string);
-+        size_t buffer_len =3D strlen(buffer);
-+        size_t escape_string_len =3D strlen(escape_string);
-+        if (buffer_len + escape_string_len + 1 > buffer_size)
-+          escape_string_len =3D buffer_size - buffer_len - 1;
-+        strncat(buffer, escape_string, escape_string_len);
-         free(escape_string);
-     }
-   }
diff --git a/meta/recipes-extended/unzip/unzip/CVE-2022-0530.patch b/meta=
/recipes-extended/unzip/unzip/CVE-2022-0530.patch
deleted file mode 100644
index 363dafddc94..00000000000
--- a/meta/recipes-extended/unzip/unzip/CVE-2022-0530.patch
+++ /dev/null
@@ -1,33 +0,0 @@
-https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=3D1010355
-
-CVE: CVE-2022-0530
-Upstream-Status: Inactive-Upstream [need a new release]
-
-diff --git a/fileio.c b/fileio.c
-index 6290824..77e4b5f 100644
---- a/fileio.c
-+++ b/fileio.c
-@@ -2361,6 +2361,9 @@ int do_string(__G__ length, option)   /* return PK=
-type error code */
-                   /* convert UTF-8 to local character set */
-                   fn =3D utf8_to_local_string(G.unipath_filename,
-                                             G.unicode_escape_all);
-+                  if (fn =3D=3D NULL)
-+                    return PK_ERR;
-+
-                   /* make sure filename is short enough */
-                   if (strlen(fn) >=3D FILNAMSIZ) {
-                     fn[FILNAMSIZ - 1] =3D '\0';
-diff --git a/process.c b/process.c
-index d2a846e..715bc0f 100644
---- a/process.c
-+++ b/process.c
-@@ -2605,6 +2605,8 @@ char *utf8_to_local_string(utf8_string, escape_all=
)
-   int escape_all;
- {
-   zwchar *wide =3D utf8_to_wide_string(utf8_string);
-+  if (wide =3D=3D NULL)
-+    return NULL;
-   char *loc =3D wide_to_local_string(wide, escape_all);
-   free(wide);
-   return loc;
-
diff --git a/meta/recipes-extended/unzip/unzip/avoid-strip.patch b/meta/r=
ecipes-extended/unzip/unzip/avoid-strip.patch
deleted file mode 100644
index 70bedc83813..00000000000
--- a/meta/recipes-extended/unzip/unzip/avoid-strip.patch
+++ /dev/null
@@ -1,50 +0,0 @@
-Upstream-Status: Inactive-Upstream [need a new release]
-
-unix/Makefile: remove hard coded strip commands
-
-Remove the hard coded strip commands, both LF2 (used in linking) and
-STRIP used alone.
-
-Signed-off-by: Mark Hatle <mark.hatle@windriver.com>
-
-diff -ur unzip60.orig/unix/configure unzip60/unix/configure
---- unzip60.orig/unix/configure	2009-04-16 14:25:12.000000000 -0500
-+++ unzip60/unix/configure	2011-06-21 11:23:36.822849960 -0500
-@@ -17,7 +17,7 @@
- IZ_BZIP2=3D${3}
- CFLAGS=3D"${CFLAGS} -I. -DUNIX"
- LFLAGS1=3D""
--LFLAGS2=3D"-s"
-+LFLAGS2=3D""
- LN=3D"ln -s"
-=20
- CFLAGS_OPT=3D''
-diff -ur unzip60.orig/unix/Makefile unzip60/unix/Makefile
---- unzip60.orig/unix/Makefile	2009-01-18 16:41:18.000000000 -0600
-+++ unzip60/unix/Makefile	2011-06-21 11:12:22.900003388 -0500
-@@ -52,7 +52,7 @@
- CF =3D $(CFLAGS) $(CF_NOOPT)
- LFLAGS1 =3D
- LF =3D -o unzip$E $(LFLAGS1)
--LF2 =3D -s
-+LF2 =3D=20
-=20
- # UnZipSFX flags
- SL =3D -o unzipsfx$E $(LFLAGS1)
-@@ -70,7 +70,7 @@
- CHMOD =3D chmod
- BINPERMS =3D 755
- MANPERMS =3D 644
--STRIP =3D strip
-+STRIP =3D
- E =3D
- O =3D .o
- M =3D unix
-@@ -776,7 +776,6 @@
- #
- gcc:		unix_make
- 	$(MAKE) unzips CC=3Dgcc LD=3Dgcc CFLAGS=3D"-O3" LF2=3D""
--	$(STRIP) $(UNZIPS)
-=20
- # Heurikon HK68 (68010), UniPlus+ System V 5.0, Green Hills C-68000
- hk68:		unix_make
diff --git a/meta/recipes-extended/unzip/unzip/cve-2014-9636.patch b/meta=
/recipes-extended/unzip/unzip/cve-2014-9636.patch
deleted file mode 100644
index 5fcd318b253..00000000000
--- a/meta/recipes-extended/unzip/unzip/cve-2014-9636.patch
+++ /dev/null
@@ -1,46 +0,0 @@
-From 190040ebfcf5395a6ccedede2cc9343d34f0a108 Mon Sep 17 00:00:00 2001
-From: mancha <mancha1 AT zoho DOT com>
-Date: Wed, 11 Feb 2015
-Subject: Info-ZIP UnZip buffer overflow
-
-Upstream-Status: Backport
-CVE: CVE-2014-9636
-
-By carefully crafting a corrupt ZIP archive with "extra fields" that
-purport to have compressed blocks larger than the corresponding
-uncompressed blocks in STORED no-compression mode, an attacker can
-trigger a heap overflow that can result in application crash or
-possibly have other unspecified impact.
-
-This patch ensures that when extra fields use STORED mode, the
-"compressed" and uncompressed block sizes match.
-
-Signed-off-by: mancha <mancha1 AT zoho DOT com>
----
- extract.c |    8 ++++++++
- 1 file changed, 8 insertions(+)
-
---- a/extract.c
-+++ b/extract.c
-@@ -2217,6 +2217,7 @@ static int test_compr_eb(__G__ eb, eb_si
-     ulg eb_ucsize;
-     uch *eb_ucptr;
-     int r;
-+    ush method;
-=20
-     if (compr_offset < 4)                /* field is not compressed: */
-         return PK_OK;                    /* do nothing and signal OK */
-@@ -2226,6 +2227,13 @@ static int test_compr_eb(__G__ eb, eb_si
-          eb_size <=3D (compr_offset + EB_CMPRHEADLEN)))
-         return IZ_EF_TRUNC;               /* no compressed data! */
-=20
-+    method =3D makeword(eb + (EB_HEADSIZE + compr_offset));
-+    if ((method =3D=3D STORED) &&
-+        (eb_size - compr_offset - EB_CMPRHEADLEN !=3D eb_ucsize))
-+	return PK_ERR;			  /* compressed & uncompressed
-+					   * should match in STORED
-+					   * method */
-+
-     if (
- #ifdef INT_16BIT
-         (((ulg)(extent)eb_ucsize) !=3D eb_ucsize) ||
diff --git a/meta/recipes-extended/unzip/unzip/define-ldflags.patch b/met=
a/recipes-extended/unzip/unzip/define-ldflags.patch
deleted file mode 100644
index dd01c01400c..00000000000
--- a/meta/recipes-extended/unzip/unzip/define-ldflags.patch
+++ /dev/null
@@ -1,18 +0,0 @@
-Pass LDFLAGS to the linker=20
-
-Upstream-Status: Inactive-Upstream [need a new release]
-
-Signed-off-by: Mikhail Durnev <Mikhail_Durnev@mentor.com>
-
-diff -Naur old/unix/configure new/unix/configure
---- old/unix/configure	2014-01-13 21:59:27.000000000 +1100
-+++ new/unix/configure	2014-01-14 16:36:02.000000000 +1100
-@@ -16,7 +16,7 @@
- CFLAGSR=3D${CFLAGS}
- IZ_BZIP2=3D${3}
- CFLAGS=3D"${CFLAGS} -I. -DUNIX"
--LFLAGS1=3D""
-+LFLAGS1=3D${LDFLAGS}
- LFLAGS2=3D""
- LN=3D"ln -s"
-=20
diff --git a/meta/recipes-extended/unzip/unzip/fix-security-format.patch =
b/meta/recipes-extended/unzip/unzip/fix-security-format.patch
deleted file mode 100644
index 2889c652d43..00000000000
--- a/meta/recipes-extended/unzip/unzip/fix-security-format.patch
+++ /dev/null
@@ -1,97 +0,0 @@
-unzip: Fixing security formatting issues
-
-Fix security formatting issues related to sprintf parameters expeted.=20
-
-[YOCTO #9551]
-[https://bugzilla.yoctoproject.org/show_bug.cgi?id=3D9551]
-
-Upstream-Status: Inactive-Upstream [need a new release]
-
-Signed-off-by: Edwin Plauchu <edwin.plauchu.camacho@intel.com>
-
-diff --git a/extract.c b/extract.c
-index 7cd9123..25c5a62 100644
---- a/extract.c
-+++ b/extract.c
-@@ -475,7 +475,7 @@ int extract_or_test_files(__G)    /* return PK-type =
error code */
-                     Info(slide, 0x401, ((char *)slide,
-                       LoadFarString(CentSigMsg), j + blknum*DIR_BLKSIZ =
+ 1));
-                     Info(slide, 0x401, ((char *)slide,
--                      LoadFarString(ReportMsg)));
-+                      "%s",LoadFarString(ReportMsg)));
-                     error_in_archive =3D PK_BADERR;
-                 }
-                 reached_end =3D TRUE;     /* ...so no more left to do *=
/
-@@ -754,8 +754,8 @@ int extract_or_test_files(__G)    /* return PK-type =
error code */
-
- #ifndef SFX
-     if (no_endsig_found) {                      /* just to make sure */
--        Info(slide, 0x401, ((char *)slide, LoadFarString(EndSigMsg)));
--        Info(slide, 0x401, ((char *)slide, LoadFarString(ReportMsg)));
-+        Info(slide, 0x401, ((char *)slide, "%s", LoadFarString(EndSigMs=
g)));
-+        Info(slide, 0x401, ((char *)slide, "%s", LoadFarString(ReportMs=
g)));
-         if (!error_in_archive)       /* don't overwrite stronger error =
*/
-             error_in_archive =3D PK_WARN;
-     }
-diff --git a/list.c b/list.c
-index 15e0011..0b484f6 100644
---- a/list.c
-+++ b/list.c
-@@ -181,7 +181,7 @@ int list_files(__G)    /* return PK-type error code =
*/
-                 Info(slide, 0x401,
-                      ((char *)slide, LoadFarString(CentSigMsg), j));
-                 Info(slide, 0x401,
--                     ((char *)slide, LoadFarString(ReportMsg)));
-+                     ((char *)slide, "%s", LoadFarString(ReportMsg)));
-                 return PK_BADERR;   /* sig not found */
-             }
-         }
-@@ -507,7 +507,7 @@ int list_files(__G)    /* return PK-type error code =
*/
-             && (!G.ecrec.is_zip64_archive)
-             && (memcmp(G.sig, end_central_sig, 4) !=3D 0)
-            ) {          /* just to make sure again */
--            Info(slide, 0x401, ((char *)slide, LoadFarString(EndSigMsg)=
));
-+            Info(slide, 0x401, ((char *)slide, "%s", LoadFarString(EndS=
igMsg)));
-             error_in_archive =3D PK_WARN;   /* didn't find sig */
-         }
-
-@@ -591,7 +591,7 @@ int get_time_stamp(__G__ last_modtime, nmember)  /* =
return PK-type error code */
-                 Info(slide, 0x401,
-                      ((char *)slide, LoadFarString(CentSigMsg), j));
-                 Info(slide, 0x401,
--                     ((char *)slide, LoadFarString(ReportMsg)));
-+                     ((char *)slide, "%s", LoadFarString(ReportMsg)));
-                 return PK_BADERR;   /* sig not found */
-             }
-         }
-@@ -674,7 +674,7 @@ int get_time_stamp(__G__ last_modtime, nmember)  /* =
return PK-type error code */
-   ---------------------------------------------------------------------=
------*/
-=20
-     if (memcmp(G.sig, end_central_sig, 4)) {    /* just to make sure ag=
ain */
--        Info(slide, 0x401, ((char *)slide, LoadFarString(EndSigMsg)));
-+        Info(slide, 0x401, ((char *)slide, "%s", LoadFarString(EndSigMs=
g)));
-         error_in_archive =3D PK_WARN;
-     }
-     if (*nmember =3D=3D 0L && error_in_archive <=3D PK_WARN)
-diff --git a/zipinfo.c b/zipinfo.c
-index 0ac75b3..1e7fa82 100644
---- a/zipinfo.c
-+++ b/zipinfo.c
-@@ -833,7 +833,7 @@ int zipinfo(__G)   /* return PK-type error code */
-                 Info(slide, 0x401,
-                      ((char *)slide, LoadFarString(CentSigMsg), j));
-                 Info(slide, 0x401,
--                     ((char *)slide, LoadFarString(ReportMsg)));
-+                     ((char *)slide, "%s", LoadFarString(ReportMsg)));
-                 error_in_archive =3D PK_BADERR;   /* sig not found */
-                 break;
-             }
-@@ -1022,7 +1022,7 @@ int zipinfo(__G)   /* return PK-type error code */
-             && (!G.ecrec.is_zip64_archive)
-             && (memcmp(G.sig, end_central_sig, 4) !=3D 0)
-            ) {          /* just to make sure again */
--            Info(slide, 0x401, ((char *)slide, LoadFarString(EndSigMsg)=
));
-+            Info(slide, 0x401, ((char *)slide, "%s", LoadFarString(EndS=
igMsg)));
-             error_in_archive =3D PK_WARN;   /* didn't find sig */
-         }
-=20
diff --git a/meta/recipes-extended/unzip/unzip/gcc15.patch b/meta/recipes=
-extended/unzip/unzip/gcc15.patch
deleted file mode 100644
index 42a2f81681e..00000000000
--- a/meta/recipes-extended/unzip/unzip/gcc15.patch
+++ /dev/null
@@ -1,17 +0,0 @@
-Do not redefine gmtime(), localtime()
-
-They are already provided by system time.h header
-
-Upstream-Status: Inactive-Upstream [need a new release]
-
-Sign-off-by: Khem Raj <raj.khem@gmail.com>
---- a/unix/unxcfg.h
-+++ b/unix/unxcfg.h
-@@ -117,7 +117,6 @@ typedef struct stat z_stat;
- #  endif
- #else
- #  include <time.h>
--   struct tm *gmtime(), *localtime();
- #endif
-=20
- #if (defined(BSD4_4) || (defined(SYSV) && defined(MODERN)))
diff --git a/meta/recipes-extended/unzip/unzip/symlink.patch b/meta/recip=
es-extended/unzip/unzip/symlink.patch
deleted file mode 100644
index 26f1c8ba86a..00000000000
--- a/meta/recipes-extended/unzip/unzip/symlink.patch
+++ /dev/null
@@ -1,26 +0,0 @@
-Unzip doesn't handle large zip files well and crashes:
-
-"This only happens if you have more then 16k entries and when one of
-the 16k entry infos is reused it happend to be previously used for
-a symlink entry."
-
-This patch is taken from Fedora (https://bugzilla.redhat.com/show_bug.cg=
i?id=3D972427)
-
-Upstream-Status: Inactive-Upstream [need a new release]
-Signed-off-by: Ross Burton <ross.burton@intel.com>
-
---- unzip60/process.c.sav	2013-06-09 12:08:57.070392264 +0200
-+++ unzip60/process.c	2013-06-09 12:10:08.641696988 +0200
-@@ -1751,6 +1751,12 @@
-         =3D (G.crec.general_purpose_bit_flag & (1 << 11)) =3D=3D (1 << =
11);
- #endif
-=20
-+#ifdef SYMLINKS
-+    /* Initialize the symlink flag, may be set by the platform-specific
-+       mapattr function.  */
-+    G.pInfo->symlink =3D 0;
-+#endif=20
-+
-     return PK_COOL;
-=20
- } /* end function process_cdir_file_hdr() */
diff --git a/meta/recipes-extended/unzip/unzip/unzip_optimization.patch b=
/meta/recipes-extended/unzip/unzip/unzip_optimization.patch
deleted file mode 100644
index 4bab7b26afc..00000000000
--- a/meta/recipes-extended/unzip/unzip/unzip_optimization.patch
+++ /dev/null
@@ -1,127 +0,0 @@
-unzip: use optimization from bitbake
-
-Remove -O3 optimizations to use bitbake default optimization levels.
-
-Upstream-Status: Inappropriate [configuration]
-
-Signed-off-by: Mikko Rapeli <mikko.rapeli@bmw.de>
-
-diff -rup unix-orig/configure unix/configure
---- a/unix-orig/configure	2021-04-16 10:25:03.120858292 +0000
-+++ b/unix/configure	2021-04-16 10:46:43.292546138 +0000
-@@ -70,7 +70,7 @@ int main()
- _EOF_
-   $CC $CFLAGS -c conftest.c > /dev/null 2>/dev/null
-   if test $? -eq 0; then
--    CFLAGS_OPT=3D'-O3'
-+    CFLAGS_OPT=3D''
-     echo "  DEC C ($CFLAGS_OPT)"
-   else
-     # HP-UX HP C?
-@@ -111,7 +111,7 @@ int main()
- _EOF_
-       $CC $CFLAGS -c conftest.c > /dev/null 2>/dev/null
-       if test $? -eq 0; then
--        CFLAGS_OPT=3D'-O3'
-+        CFLAGS_OPT=3D''
-         echo "  GNU C ($CFLAGS_OPT)"
- 	# Special Mac OS X shared library "ld" option?
-         if test ` uname -s 2> /dev/null ` =3D 'Darwin'; then
-diff -rup unix-orig/Makefile unix/Makefile
---- a/unix-orig/Makefile	2021-04-16 10:25:03.000863878 +0000
-+++ b/unix/Makefile	2021-04-16 10:47:31.658299278 +0000
-@@ -47,7 +47,7 @@ LD =3D $(CC)#	must match, else "unresolved
- AS =3D as
- LOC =3D $(D_USE_BZ2) $(LOCAL_UNZIP)
- AF =3D $(LOC)
--CFLAGS =3D -O
-+CFLAGS =3D=20
- CF_NOOPT =3D -I. -I$(IZ_BZIP2) -DUNIX $(LOC)
- CF =3D $(CFLAGS) $(CF_NOOPT)
- LFLAGS1 =3D
-@@ -594,12 +594,12 @@ generic_shlib:	unix_make
- 	@echo\
-  'which is UnZip linked with the DLL).  This target is an example only.=
'
- 	@echo ""
--	$(MAKE) objsdll CC=3Dgcc CFLAGS=3D"-O3 -Wall -fPIC -DDLL"
-+	$(MAKE) objsdll CC=3Dgcc CFLAGS=3D"-Wall -fPIC -DDLL"
- 	gcc -shared -Wl,-soname,libunzip.so.0 -o libunzip.so.0.4 $(OBJSDLL)
- 	$(RM) libunzip.so.0 libunzip.so
- 	$(LN) -s libunzip.so.0.4 libunzip.so.0
- 	$(LN) -s libunzip.so.0 libunzip.so
--	gcc -c -O unzipstb.c
-+	gcc -c unzipstb.c
- 	gcc -o unzip_shlib unzipstb.o -L. -lunzip
-=20
- #----------------------------------------------------------------------=
------
-@@ -775,7 +775,7 @@ freebsd:		unix_make
- # with "echo" instead).
- #
- gcc:		unix_make
--	$(MAKE) unzips CC=3Dgcc LD=3Dgcc CFLAGS=3D"-O3" LF2=3D""
-+	$(MAKE) unzips CC=3Dgcc LD=3Dgcc CFLAGS=3D"" LF2=3D""
-=20
- # Heurikon HK68 (68010), UniPlus+ System V 5.0, Green Hills C-68000
- hk68:		unix_make
-@@ -792,7 +792,7 @@ isc:		unix_make
- isc_gcc:	unix_make
- 	$(MAKE) unzips AS=3Dgcc CC=3Dgcc LD=3Dgcc CRCA_O=3Dcrc_gcc$O \
- 	 LF=3D"-shlib $(LF)" SL=3D"-shlib $(SL)" FL=3D"-shlib $(FL)" LF2=3D"" =
\
--	 CFLAGS=3D"-O3" LOC=3D"-DSYSV -DASM_CRC -DNO_UID_GID -DNEED_PTEM -DNO_=
LCHOWN -DNO_LCHMOD $(LOC)" \
-+	 CFLAGS=3D"" LOC=3D"-DSYSV -DASM_CRC -DNO_UID_GID -DNEED_PTEM -DNO_LCH=
OWN -DNO_LCHMOD $(LOC)" \
- 	 AF=3D"-DNO_UNDERLINE -Djecxz=3Djcxz -DALIGNMENT=3D'.align 16' $(AF)"
- 	$(STRIP) $(UNZIPS)
-=20
-@@ -808,7 +808,7 @@ isi:		unix_make
- linux:		unix_make
- 	@echo 'NOTE:  use linux_noasm target for non-Intel Linux compiles.'
- 	$(MAKE) unzips CC=3Dgcc LD=3Dgcc AS=3Dgcc\
--	 CFLAGS=3D"-O3 -Wall -DASM_CRC"\
-+	 CFLAGS=3D"-Wall -DASM_CRC"\
- 	 AF=3D"-Di386 $(AF)" CRCA_O=3Dcrc_gcc$O
- # GRR:  this echo is pointless; if user gets this far, no difference to=
 install
- #	@echo 'Be sure to use the install_asm target rather than the install =
target'
-@@ -818,14 +818,14 @@ linux_asm:	linux
- # Linux (Posix, approximately SysV):  virtually any version since befor=
e 0.96,
- # for any platform.  Change "-O" to "-O3" or whatever, as desired...
- linux_noasm:	unix_make
--	$(MAKE) unzips CC=3Dgcc LD=3Dgcc CFLAGS=3D"-O -Wall"
-+	$(MAKE) unzips CC=3Dgcc LD=3Dgcc CFLAGS=3D"-Wall"
-=20
- # Linux with lcc compiler:  __inline__ (stat.h) not recognized, and mus=
t edit
- # /usr/include/gnu/types.h to get rid of "long long" if __LCC__ defined=
.  -O3
- # (or -O2 or -O) is ignored.  [GRR 960828: test target only]
- #
- linux_lcc:	unix_make
--	$(MAKE) unzips CC=3Dlcc LD=3Dlcc CFLAGS=3D"-O3 -Wall -D__inline__=3D "
-+	$(MAKE) unzips CC=3Dlcc LD=3Dlcc CFLAGS=3D"-Wall -D__inline__=3D "
-=20
- # Linux host with go32 (djgpp) cross-compiler (go32crs.tgz) for 32-bit =
DOS.
- linux_dos:	unix_make
-@@ -844,7 +844,7 @@ linux_dos:	unix_make
- # library).
- #
- linux_shlib:	unix_make
--	$(MAKE) objsdll CC=3Dgcc CFLAGS=3D"-O3 -Wall -fPIC"\
-+	$(MAKE) objsdll CC=3Dgcc CFLAGS=3D"-Wall -fPIC"\
- 	 LOC=3D"-DDLL -DASM_CRC $(LOC)"\
- 	 AS=3Dgcc AF=3D"-fPIC -Di386 $(AF)" CRCA_O=3Dcrc_gcc$O
- 	gcc -shared -Wl,-soname,libunzip.so.0 -o libunzip.so.0.4 $(OBJSDLL)\
-@@ -858,7 +858,7 @@ linux_shlib:	unix_make
- # instead of the original UnZip version.  (libz was libgz prior to 0.94=
)
- linux_shlibz:	unix_make
- 	$(MAKE) objsdll CC=3Dgcc AS=3Dgcc AF=3D"-fPIC -Di386 $(AF)" CRCA_O=3Dc=
rc_gcc$O\
--	 CFLAGS=3D"-O3 -Wall -fPIC" LOC=3D"-DDLL -DUSE_ZLIB -DASM_CRC $(LOC)"
-+	 CFLAGS=3D"-Wall -fPIC" LOC=3D"-DDLL -DUSE_ZLIB -DASM_CRC $(LOC)"
- 	gcc -shared -Wl,-soname,libunzip.so.0 -o libunzip.so.0.4 $(OBJSDLL)\
- 	 crc_gcc.pic.o
- 	ln -sf libunzip.so.0.4 libunzip.so.0
-@@ -871,7 +871,7 @@ lynx:		unix_make
-=20
- # Macintosh MacOS X (Unix-compatible enviroment), using standard compil=
er
- macosx:	unix_make
--	$(MAKE) unzips CFLAGS=3D"-O3 -Wall -DBSD" LF2=3D""
-+	$(MAKE) unzips CFLAGS=3D"-Wall -DBSD" LF2=3D""
- 	$(STRIP) $(UNZIPS)
-=20
- # Macintosh MacOS X (Unix-compatible enviroment), using gcc
diff --git a/meta/recipes-extended/unzip/unzip_6.0.bb b/meta/recipes-exte=
nded/unzip/unzip_6.0.bb
deleted file mode 100644
index 1d22855e1c1..00000000000
--- a/meta/recipes-extended/unzip/unzip_6.0.bb
+++ /dev/null
@@ -1,71 +0,0 @@
-SUMMARY =3D "Utilities for extracting and viewing files in .zip archives=
"
-HOMEPAGE =3D "http://www.info-zip.org"
-DESCRIPTION =3D "Info-ZIP's purpose is to provide free, portable, high-q=
uality versions of the Zip and UnZip compressor-archiver utilities that a=
re compatible with the DOS-based PKZIP by PKWARE, Inc."
-SECTION =3D "console/utils"
-LICENSE =3D "Info-ZIP"
-LIC_FILES_CHKSUM =3D "file://LICENSE;md5=3D94caec5a51ef55ef711ee4e8b1c69=
e29"
-PE =3D "1"
-
-SRC_URI =3D "${SOURCEFORGE_MIRROR}/infozip/UnZip%206.x%20%28latest%29/Un=
Zip%206.0/unzip60.tar.gz \
-	file://avoid-strip.patch \
-	file://define-ldflags.patch \
-	file://06-unzip60-alt-iconv-utf8_CVE-2015-1315.patch \
-	file://cve-2014-9636.patch \
-	file://09-cve-2014-8139-crc-overflow.patch \
-	file://10-cve-2014-8140-test-compr-eb.patch \
-	file://11-cve-2014-8141-getzip64data.patch \
-	file://CVE-2015-7696.patch \
-	file://CVE-2015-7697.patch \
-	file://fix-security-format.patch \
-	file://18-cve-2014-9913-unzip-buffer-overflow.patch \
-	file://19-cve-2016-9844-zipinfo-buffer-overflow.patch \
-	file://symlink.patch \
-	file://0001-unzip-fix-CVE-2018-1000035.patch \
-	file://CVE-2018-18384.patch \
-	file://CVE-2019-13232_p1.patch \
-	file://CVE-2019-13232_p2.patch \
-	file://CVE-2019-13232_p3.patch \
-	file://unzip_optimization.patch \
-        file://0001-configure-Pass-LDFLAGS-to-tests-doing-link-step.patc=
h \
-        file://CVE-2021-4217.patch \
-        file://CVE-2022-0529.patch \
-        file://CVE-2022-0530.patch \
-        file://0001-configure-Add-correct-system-headers-and-prototypes-=
.patch \
-        file://0001-unix-configure-fix-detection-for-cross-compilation.p=
atch \
-        file://gcc15.patch \
-"
-UPSTREAM_VERSION_UNKNOWN =3D "1"
-
-SRC_URI[sha256sum] =3D "036d96991646d0449ed0aa952e4fbe21b476ce994abc276e=
49d30e686708bd37"
-
-S =3D "${UNPACKDIR}/unzip60"
-
-# Makefile uses CF_NOOPT instead of CFLAGS.  We lifted the values from
-# Makefile and add CFLAGS.  Optimization will be overriden by unzip
-# configure to be -O3.
-#
-EXTRA_OEMAKE =3D "-e MAKEFLAGS=3D STRIP=3Dtrue LF2=3D'' \
-                'CF_NOOPT=3D-I. -Ibzip2 -DUNIX ${CFLAGS}'"
-
-export LD =3D "${CC}"
-LD:class-native =3D "${CC}"
-
-do_compile() {
-        oe_runmake -f unix/Makefile generic
-}
-
-do_install() {
-        oe_runmake -f unix/Makefile install prefix=3D${D}${prefix}
-	install -d ${D}${mandir}
-	mv ${D}${prefix}/man/* ${D}${mandir}
-	rmdir ${D}${prefix}/man/
-}
-
-inherit update-alternatives
-
-ALTERNATIVE_PRIORITY =3D "100"
-
-ALTERNATIVE:${PN} =3D "unzip"
-ALTERNATIVE_LINK_NAME[unzip] =3D "${bindir}/unzip"
-
-BBCLASSEXTEND =3D "native nativesdk"
--=20
2.43.0

