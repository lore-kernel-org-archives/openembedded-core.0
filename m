Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.6519.1796809053900417394
 for <openembedded-core@lists.openembedded.org>;
 Wed, 09 Dec 2026 01:37:34 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=nWf96AOf;
 spf=pass (domain: konsulko.com, ip: 209.85.221.47, mailfrom: filipe.pires@konsulko.com)
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4a5024b3c28so1055960f8f.0
        for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 01:37:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1796809052; x=1797413852; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aaLs0+d1MZjMZFUZ1Vl+HkQ0wtFexqVP6NMpuMxb0+E=;
        b=nWf96AOf8v7R0qq8Ct9eEXsktgzw1L2y0scGlhD3S6ImxbF4i1rlWhCn42wyA9Tj/x
         j4RSrixQyMThyqoBMahcSW3rzBoowaq0og9eKJXVRPTRIGWFFeIxozC6EPUQxqajYpo0
         kt2ak0kRTdVlSVomxjfcD1KDkgNbd/doB2/0g=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796809052; x=1797413852;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=aaLs0+d1MZjMZFUZ1Vl+HkQ0wtFexqVP6NMpuMxb0+E=;
        b=Nd4qqpraoBHj+S8QKOuRhN/cpdUQ6rMSEAMm+diBO/D0McIGnYn7xviNJquW5zrFsg
         He92Bnvb7I/csL6dK0xj7txvPQD5Jr4p8W2UeBXgZluyViv6vdvC/ggPWF7rSgYFvSR+
         45F9pAH4Kh0vkUsnruRG9hToQS5FaYuLkmXMkk8tgkAOFyIsxogy+Dqa/SRvERNqlIuX
         wf5pyggR3IQwRA2GY4hWWao/DHEHhlbGL5PKB6+oSrI85rozShFT6gRGs9kxIIfql4Bo
         WFMhl8DsC6n3+l7KtUWl0LdcBCQnWNc0TQ8AuRhIKYH1tSqzBqrQ+41srqCGLmSYjL/O
         sOKw==
X-Gm-Message-State: AB4q+uEc1uDrfeiF8ilVbVoTTraS12PLhDppIkZEIm1CFcEozH/puQdd
	n1evLfEOAAtwNifdJNHhrPnx8VfGgKnkGq1XG80my5h4+dLiwwwBzrrgXZ7Kkp5/FJ2hE1Se1SW
	F+/8FshnsfA==
X-Gm-Gg: AZFdTZe46hgX/TEnzEp8Rz+Z+omedqgWLFvE+yNfcvSncoypXqzb3p1VSjqBeo+oo/+
	kqJoZ+l3+fm9bPzSCK12DS7i9LJ9hKDxIWIr1tdXd5HWhh1yA+78MANvhLb8yrdN/xTpU0esKck
	4ZqAaS9kw3VE9adVeQuo4mQ2bHRvcIfp4zfK2FukGz7g0+qlU6BCg6JTM16Oyp5cUMQKfPZ6VqO
	w+Za8Rp8S/lWaZfetmdrPKZZsJJ/IH3yEvXM/KcOEu1n/nRkx+hDuMSRcKhoyJ4lBIAKuKy3b5s
	3cCfMF3XZproXkYSI1XuU9lgiOReGC3/IbBMBUIs5N06d6CIU/QSWsutjXq54ul7JlOfJsINZzM
	CrBRO2/aqldC69nUvWqmQwYkhH2J1lq4uk6LpT9VX65KezxuFaHW048GACXHfRLi4eLBQAPjLJ3
	cszmf4viQc+IBhVstIJFeq0S9npk5uMYFVG0nIMF1S4WobnHig/hD5H3aFhGIqTbMdvBsGdJ2eN
	TuFTB+nH9BYD+ARd76SF3g6+GqY4e+DhCfXY0msY+1Isxb/btLmYgQR8Kstwl1qrxkQFrxgWjuf
	8hAIuClQhHLnBy21KkYMnsTV1jHTEcXvdG69SyJUrjkhT2J/6Hx2MSzEiTJmkV5kPj8fWXTrjxj
	exz/naFDYhlVn0Ap+vthz6IvQ8S0=
X-Received: by 2002:a05:6000:2209:b0:49d:f98f:4666 with SMTP id ffacd0b85a97d-4e046cc51ebmr4419706f8f.11.1796809052481;
        Wed, 09 Dec 2026 01:37:32 -0800 (PST)
Return-Path: <filipe.pires@konsulko.com>
Received: from thinkpad.lan (184.87.114.89.rev.vodafone.pt. [89.114.87.184])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02df9eb39sm4833431f8f.36.2026.12.09.01.37.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 01:37:32 -0800 (PST)
From: "fpires96" <filipe.pires@konsulko.com>
To: openembedded-core@lists.openembedded.org
Cc: ross.burton@arm.com,
	denis@denix.org,
	MohammedRizwan.AShaikh@windriver.com,
	Filipe Pires <filipe.pires@konsulko.com>
Subject: [PATCH 2/2] bzip2: drop the bzip2-replacement-native provider
Date: Wed,  9 Dec 2026 09:37:29 +0000
Message-ID: <20261209093729.3447950-3-filipe.pires@konsulko.com>
X-Mailer: git-send-email 2.49.0
In-Reply-To: <20261209093729.3447950-1-filipe.pires@konsulko.com>
References: <20261209093729.3447950-1-filipe.pires@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 09:56:33 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252363
Content-Type: text/plain; charset="utf-8"

Now that bzip2-native is no longer in ASSUME_PROVIDED, recipes can
depend on it directly. Switch the users of bzip2-replacement-native
to bzip2-native and install the native binaries in the normal bindir.
Drop the bzip2-native appends in perl, rpm and pbzip2, which already
get it through bzip2 in DEPENDS.

[YOCTO #16255]

Signed-off-by: Filipe Pires <filipe.pires@konsulko.com>
---
 meta/recipes-devtools/cmake/cmake-native_4.5.1.bb     | 2 +-
 meta/recipes-devtools/dpkg/dpkg.inc                   | 2 +-
 meta/recipes-devtools/elfutils/elfutils_0.197.bb      | 2 +-
 meta/recipes-devtools/file/file_5.48.bb               | 2 +-
 meta/recipes-devtools/perl/perl_5.44.0.bb             | 1 -
 meta/recipes-devtools/python/python3_3.15.2.bb        | 2 +-
 meta/recipes-devtools/rpm/rpm_6.1.0.bb                | 2 +-
 meta/recipes-extended/bzip2/bzip2_1.0.8.bb            | 4 ----
 meta/recipes-extended/libarchive/libarchive_3.8.11.bb | 2 +-
 meta/recipes-extended/pbzip2/pbzip2_1.1.13.bb         | 1 -
 10 files changed, 7 insertions(+), 13 deletions(-)

diff --git a/meta/recipes-devtools/cmake/cmake-native_4.5.1.bb b/meta/recipes-devtools/cmake/cmake-native_4.5.1.bb
index 48362195..b90670cb 100644
--- a/meta/recipes-devtools/cmake/cmake-native_4.5.1.bb
+++ b/meta/recipes-devtools/cmake/cmake-native_4.5.1.bb
@@ -1,7 +1,7 @@
 require cmake.inc
 inherit native
 
-DEPENDS += "bzip2-replacement-native xz-native zlib-native ncurses-native zstd-native openssl-native"
+DEPENDS += "bzip2-native xz-native zlib-native ncurses-native zstd-native openssl-native"
 
 SRC_URI += "file://OEToolchainConfig.cmake \
             file://environment.d-cmake.sh \
diff --git a/meta/recipes-devtools/dpkg/dpkg.inc b/meta/recipes-devtools/dpkg/dpkg.inc
index b4e96671..e5a04da7 100644
--- a/meta/recipes-devtools/dpkg/dpkg.inc
+++ b/meta/recipes-devtools/dpkg/dpkg.inc
@@ -5,7 +5,7 @@ DESCRIPTION = "The primary interface for the dpkg suite is the dselect program.
 SECTION = "base"
 
 DEPENDS = "zlib bzip2 perl ncurses libmd"
-DEPENDS:class-native = "bzip2-replacement-native zlib-native virtual/update-alternatives-native gettext-native perl-native libmd-native"
+DEPENDS:class-native = "bzip2-native zlib-native virtual/update-alternatives-native gettext-native perl-native libmd-native"
 RDEPENDS:${PN} = "${VIRTUAL-RUNTIME_update-alternatives} perl"
 RDEPENDS:${PN}:class-native = ""
 
diff --git a/meta/recipes-devtools/elfutils/elfutils_0.197.bb b/meta/recipes-devtools/elfutils/elfutils_0.197.bb
index e5e62c39..c24b2b6b 100644
--- a/meta/recipes-devtools/elfutils/elfutils_0.197.bb
+++ b/meta/recipes-devtools/elfutils/elfutils_0.197.bb
@@ -31,7 +31,7 @@ EXTRA_OECONF = "--program-prefix=eu-"
 # Only used at runtime for make check but we want deterministic makefiles for ptest so hardcode
 CACHED_CONFIGUREVARS += "ac_cv_prog_HAVE_BUNZIP2=yes"
 
-DEPENDS_BZIP2 = "bzip2-replacement-native"
+DEPENDS_BZIP2 = "bzip2-native"
 DEPENDS_BZIP2:class-target = "bzip2"
 
 PACKAGECONFIG ??= "${@bb.utils.contains('DISTRO_FEATURES', 'debuginfod', 'debuginfod libdebuginfod', '', d)} \
diff --git a/meta/recipes-devtools/file/file_5.48.bb b/meta/recipes-devtools/file/file_5.48.bb
index 827227ff..e05feb53 100644
--- a/meta/recipes-devtools/file/file_5.48.bb
+++ b/meta/recipes-devtools/file/file_5.48.bb
@@ -9,7 +9,7 @@ LICENSE = "BSD-2-Clause"
 LIC_FILES_CHKSUM = "file://COPYING;beginline=2;md5=0251eaec1188b20d9a72c502ecfdda1b"
 
 DEPENDS = "file-replacement-native"
-DEPENDS:class-native = "bzip2-replacement-native"
+DEPENDS:class-native = "bzip2-native"
 
 GIT_TAG = "FILE${@d.getVar('PV').replace('.', '_')}"
 SRC_URI = "git://github.com/file/file.git;branch=master;protocol=https;tag=${GIT_TAG} \
diff --git a/meta/recipes-devtools/perl/perl_5.44.0.bb b/meta/recipes-devtools/perl/perl_5.44.0.bb
index 5f2560ce..5dbee9f8 100644
--- a/meta/recipes-devtools/perl/perl_5.44.0.bb
+++ b/meta/recipes-devtools/perl/perl_5.44.0.bb
@@ -34,7 +34,6 @@ B = "${WORKDIR}/perl-${PV}-build"
 inherit upstream-version-is-even update-alternatives upstream-stable-release-point
 
 DEPENDS += "perlcross-native bzip2 zlib virtual/crypt"
-DEPENDS:append:class-native = " bzip2-replacement-native"
 
 # make 4.1 has race issues with the double-colon usage of MakeMaker, see #14096
 DEPENDS += "make-native"
diff --git a/meta/recipes-devtools/python/python3_3.15.2.bb b/meta/recipes-devtools/python/python3_3.15.2.bb
index 6eb74163..ab955986 100644
--- a/meta/recipes-devtools/python/python3_3.15.2.bb
+++ b/meta/recipes-devtools/python/python3_3.15.2.bb
@@ -61,7 +61,7 @@ ALTERNATIVE_TARGET[python3-config] = "${bindir}/python${PYTHON_MAJMIN}-config-${
 DEPENDS = "\
     autoconf-archive-native \
     bzip2 \
-    bzip2-replacement-native \
+    bzip2-native \
     expat \
     libffi \
     ncurses \
diff --git a/meta/recipes-devtools/rpm/rpm_6.1.0.bb b/meta/recipes-devtools/rpm/rpm_6.1.0.bb
index 3c97b4d8..ca0d5c87 100644
--- a/meta/recipes-devtools/rpm/rpm_6.1.0.bb
+++ b/meta/recipes-devtools/rpm/rpm_6.1.0.bb
@@ -48,7 +48,7 @@ PE = "1"
 SRCREV = "f832c7e69945248dd5bcfcacfd10c176ee300fa2"
 
 DEPENDS = "lua libgcrypt file popt xz bzip2 elfutils python3 sqlite3 zstd scdoc-native"
-DEPENDS:append:class-native = " file-replacement-native bzip2-replacement-native"
+DEPENDS:append:class-native = " file-replacement-native"
 
 EXTRA_OECMAKE:append = " -D__CURL:FILEPATH=curl"
 EXTRA_OECMAKE:append:libc-musl = " -DENABLE_NLS=OFF -DENABLE_OPENMP=OFF"
diff --git a/meta/recipes-extended/bzip2/bzip2_1.0.8.bb b/meta/recipes-extended/bzip2/bzip2_1.0.8.bb
index 3bc74d74..4e3f97bc 100644
--- a/meta/recipes-extended/bzip2/bzip2_1.0.8.bb
+++ b/meta/recipes-extended/bzip2/bzip2_1.0.8.bb
@@ -44,9 +44,6 @@ inherit autotools update-alternatives ptest
 ALTERNATIVE_PRIORITY = "100"
 ALTERNATIVE:${PN} = "bunzip2 bzcat bzip2"
 
-#install binaries to bzip2-native under sysroot for replacement-native
-EXTRA_OECONF:append:class-native = " --bindir=${STAGING_BINDIR_NATIVE}/${PN}"
-
 do_configure:prepend () {
     sed -i -e "s|%BZIP2_VERSION%|${PV}|" ${S}/configure.ac
 }
@@ -69,5 +66,4 @@ RDEPENDS:${PN}-ptest += "make bash"
 
 CVE_PRODUCT = "bzip:bzip2 bzip2:bzip2"
 
-PROVIDES:append:class-native = " bzip2-replacement-native"
 BBCLASSEXTEND = "native nativesdk"
diff --git a/meta/recipes-extended/libarchive/libarchive_3.8.11.bb b/meta/recipes-extended/libarchive/libarchive_3.8.11.bb
index 59863eb6..e236a41b 100644
--- a/meta/recipes-extended/libarchive/libarchive_3.8.11.bb
+++ b/meta/recipes-extended/libarchive/libarchive_3.8.11.bb
@@ -9,7 +9,7 @@ DEPENDS = "e2fsprogs-native"
 
 PACKAGECONFIG ?= "zlib bz2 xz zstd ${@bb.utils.filter('DISTRO_FEATURES', 'acl xattr', d)}"
 
-DEPENDS_BZIP2 = "bzip2-replacement-native"
+DEPENDS_BZIP2 = "bzip2-native"
 DEPENDS_BZIP2:class-target = "bzip2"
 
 PACKAGECONFIG[acl] = "--enable-acl,--disable-acl,acl,"
diff --git a/meta/recipes-extended/pbzip2/pbzip2_1.1.13.bb b/meta/recipes-extended/pbzip2/pbzip2_1.1.13.bb
index 063f600b..d5d01eea 100644
--- a/meta/recipes-extended/pbzip2/pbzip2_1.1.13.bb
+++ b/meta/recipes-extended/pbzip2/pbzip2_1.1.13.bb
@@ -9,7 +9,6 @@ LICENSE = "bzip2-1.0.6"
 LIC_FILES_CHKSUM = "file://COPYING;md5=398b8832c6f840cfebd20ab2be6a3743"
 
 DEPENDS = "bzip2"
-DEPENDS:append:class-native = " bzip2-replacement-native"
 
 SRC_URI = "https://launchpad.net/${BPN}/1.1/${PV}/+download/${BP}.tar.gz \
            file://0001-pbzip2-Fix-invalid-suffix-on-literal-C-11-warning.patch \
-- 
2.49.0

