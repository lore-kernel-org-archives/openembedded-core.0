Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.98802.1797337934310842060
 for <openembedded-core@lists.openembedded.org>;
 Tue, 15 Dec 2026 04:32:14 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@linuxfoundation.org header.s=google header.b=ggyeHpz7;
 spf=pass (domain: linuxfoundation.org, ip: 209.85.221.43, mailfrom: richard.purdie@linuxfoundation.org)
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-498f5fa5103so439186f8f.2
        for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 04:32:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1797337933; x=1797942733; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=pGFKKko2DFFHsVjLxQc/r1eQQRsrmh1TD0F7p3qT110=;
        b=ggyeHpz75JeBtQgwdHNxyAgBsXbTyKdbe6JTzu8jAZYs4pNoNrD35f63m+3VUiQ30/
         zFiRe7sNCSV4VGOuWWUyyUGMYuWQWywF+CYXGWNkkmMqqylejdRSbSMcLpgXsPlh/Za5
         eqb+PEOrO8bI4VUFYhks0jmrD22d3vncOgkMA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797337933; x=1797942733;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=pGFKKko2DFFHsVjLxQc/r1eQQRsrmh1TD0F7p3qT110=;
        b=HZvQ4zSXDLn/sZwMRjvmiOKM5aRVrE8jja7fLDrK5IcwxDRqckXBIIgbG3n/In9wIv
         /CIL06ZiJrP6rxq5x3BfVGHhyCyFK+xkncj0iGYYub3RRuwFDnDiWLv6CaH8YD7loPnA
         qf3PHBWX5Sj0XjUmSoYdX/h/H2LG17F4Rfzf0L93Y2+E9/7nrxUBEWtmV0OEFY+cHmQz
         cof6dMmIdQaa1l7KNbr/4WldDJ0owfBA+62Mm7m46x7WakBRzpmEYjWfpj0ILrXbICOq
         z8euuLAfloLa3U9mSyaX+t+cQaAXZgCX7Z8FA3IRwkpL0TK3rn9FGDGuRmcPKB66nFES
         D/cA==
X-Gm-Message-State: AB4q+uGJkTLq7NKbtmSBs9DLB304i/Z110tGXhsN5CuwbqiQdPOgq/ld
	C5uhDvMogh7EHstI2h69UHlc7jJkyjuKlDHR9PCNZj4+Kik2/WznMV7zpFf26iZsJP7jPcNwx/g
	UUWZrzJI=
X-Gm-Gg: AZFdTZckLywkWSiG7te98qvqIKu4W5XrZG1EJgtzRPzrrgYbX5XANnex6C4+Ah5Fszt
	29SWn6pAU8Cq+vuNsT9TwOBHLyWrz8PE5CTc6cyEwQh2aSCIjR+IeqAnYOKOYbeC4cn9mPNDlhg
	m7+GjGLlz3nJnFtTPe2tNxxYO4dXeiwIrXBhXydE2TqhaYWxZaQ87GF/kdzKmlY22S/IcDFpRrJ
	v0tEt2U7uhwRCeMrDMmM01l4LEguMqYWcXJWXe61C83P+i/ZZeLHjTTfvCQiY8drx9CmXuugG0B
	g/yZDdJsTjiy4Sacu5TZB/WOjKcc2HB2PveA7OTCUfb3IDHjHlPFID8IZWQwxCPoOx92rSYyO0i
	HLckPQPy5yx1ZKb3i7ysGA0CYKhOp43uugi6Kn3ztwnJeB+9lM//pqKJ9aa0gf4QPd9EGo8ljtv
	GBGVbUM3fvYidjhUHlrH1DdLkVYjDhFckGfr94iajIOpcbwqj4alDD/0JF0DJ8GcDVq0S3nhGoJ
	eg+cTNGtli3VQoUOQ0/bgKi+kHpXPXyIKQBvqHg68lx5nszO0/Hm6+vxzBj8FjDDdOHnrwqF6q8
	HdgmiwzjSYsn17Ve5SYoJTAHlkFCTpW6wCN8w/KIMvH0Qg9WUEumP/sz
X-Received: by 2002:a05:6000:481d:b0:4e4:f6e0:bfb3 with SMTP id ffacd0b85a97d-4e55a8cecefmr16134221f8f.20.1797337932454;
        Tue, 15 Dec 2026 04:32:12 -0800 (PST)
Return-Path: <richard.purdie@linuxfoundation.org>
Received: from max.int.rpsys.net ([2001:8b0:aba:5f3c:bee:5c92:494d:deb6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95e429b22sm3364849f8f.13.2026.12.15.04.32.11
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 04:32:11 -0800 (PST)
From: Richard Purdie <richard.purdie@linuxfoundation.org>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH 5/7] classes/recipes: Use a boolean for CLEANBROKEN
Date: Tue, 15 Dec 2026 12:32:04 +0000
Message-ID: <20261215123206.255801-5-richard.purdie@linuxfoundation.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261215123206.255801-1-richard.purdie@linuxfoundation.org>
References: <20261215123206.255801-1-richard.purdie@linuxfoundation.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 12:32:18 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252891
Content-Type: text/plain; charset="utf-8"

Covert to a boolean type and access with getBool().

AI-Generated: Uses Claude Opus 5.5
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
---
 meta/classes-global/base.bbclass                              | 4 ++--
 meta/classes-recipe/autotools.bbclass                         | 2 +-
 meta/classes-recipe/scons.bbclass                             | 2 +-
 meta/classes/externalsrc.bbclass                              | 2 +-
 meta/recipes-bsp/efibootmgr/efibootmgr_18.bb                  | 2 +-
 meta/recipes-bsp/efivar/efivar_39.bb                          | 2 +-
 meta/recipes-devtools/btrfs-tools/btrfs-tools_7.3.bb          | 2 +-
 meta/recipes-devtools/gnu-config/gnu-config_git.bb            | 2 +-
 meta/recipes-devtools/opkg-utils/opkg-utils_0.7.0.bb          | 2 +-
 meta/recipes-devtools/quilt/quilt.inc                         | 2 +-
 meta/recipes-devtools/xmlto/xmlto_0.0.29.bb                   | 2 +-
 meta/recipes-extended/asciidoc/asciidoc_10.2.1.bb             | 2 +-
 meta/recipes-extended/cups/cups.inc                           | 2 +-
 meta/recipes-extended/lsb/lsb-release_1.4.bb                  | 2 +-
 meta/recipes-extended/slang/slang_2.3.3.bb                    | 2 +-
 meta/recipes-kernel/cryptodev/cryptodev.inc                   | 2 +-
 meta/recipes-kernel/linux-firmware/linux-firmware_20261124.bb | 2 +-
 meta/recipes-multimedia/alsa/alsa-tools_1.2.15.bb             | 2 +-
 meta/recipes-support/vim/vim.inc                              | 2 +-
 19 files changed, 20 insertions(+), 20 deletions(-)

diff --git a/meta/classes-global/base.bbclass b/meta/classes-global/base.bbclass
index f303f9806ee..c2867e0fe1b 100644
--- a/meta/classes-global/base.bbclass
+++ b/meta/classes-global/base.bbclass
@@ -398,7 +398,7 @@ python base_eventhandler() {
 }
 
 CONFIGURESTAMPFILE = "${WORKDIR}/configure.sstate"
-CLEANBROKEN = "0"
+CLEANBROKEN = False
 
 addtask configure after do_patch
 do_configure[dirs] = "${B}"
@@ -406,7 +406,7 @@ base_do_configure() {
 	if [ -n "${CONFIGURESTAMPFILE}" -a -e "${CONFIGURESTAMPFILE}" ]; then
 		if [ "`cat ${CONFIGURESTAMPFILE}`" != "${BB_TASKHASH}" ]; then
 			cd ${B}
-			if [ "${CLEANBROKEN}" != "1" -a \( -e Makefile -o -e makefile -o -e GNUmakefile \) ]; then
+			if [ "${@d.getBool('CLEANBROKEN')}" != "True" -a \( -e Makefile -o -e makefile -o -e GNUmakefile \) ]; then
 				oe_runmake clean
 			fi
 			# -ignore_readdir_race does not work correctly with -delete;
diff --git a/meta/classes-recipe/autotools.bbclass b/meta/classes-recipe/autotools.bbclass
index 4dddae06781..fe2dbfbe965 100644
--- a/meta/classes-recipe/autotools.bbclass
+++ b/meta/classes-recipe/autotools.bbclass
@@ -113,7 +113,7 @@ autotools_preconfigure() {
 				# At least remove the .la files since automake won't automatically
 				# regenerate them even if CFLAGS/LDFLAGS are different
 				cd ${S}
-				if [ "${CLEANBROKEN}" != "1" -a \( -e Makefile -o -e makefile -o -e GNUmakefile \) ]; then
+				if [ "${@d.getBool('CLEANBROKEN')}" != "True" -a \( -e Makefile -o -e makefile -o -e GNUmakefile \) ]; then
 					oe_runmake clean
 				fi
 				find ${S} -ignore_readdir_race -name \*.la -delete
diff --git a/meta/classes-recipe/scons.bbclass b/meta/classes-recipe/scons.bbclass
index 1cb375522d6..b21e0151c5e 100644
--- a/meta/classes-recipe/scons.bbclass
+++ b/meta/classes-recipe/scons.bbclass
@@ -14,7 +14,7 @@ SCONS_MAXLINELENGTH ?= "MAXLINELENGTH=2097152"
 EXTRA_OESCONS:append = " ${SCONS_MAXLINELENGTH}"
 scons_do_configure() {
 	if [ -n "${CONFIGURESTAMPFILE}" -a "${S}" = "${B}" ]; then
-		if [ -e "${CONFIGURESTAMPFILE}" -a "`cat ${CONFIGURESTAMPFILE}`" != "${BB_TASKHASH}" -a "${CLEANBROKEN}" != "1" ]; then
+		if [ -e "${CONFIGURESTAMPFILE}" -a "`cat ${CONFIGURESTAMPFILE}`" != "${BB_TASKHASH}" -a "${@d.getBool('CLEANBROKEN')}" != "True" ]; then
 			${STAGING_BINDIR_NATIVE}/scons --directory=${S} --clean PREFIX=${prefix} prefix=${prefix} ${EXTRA_OESCONS}
 		fi
 
diff --git a/meta/classes/externalsrc.bbclass b/meta/classes/externalsrc.bbclass
index 048731f10cb..26ba42c31e9 100644
--- a/meta/classes/externalsrc.bbclass
+++ b/meta/classes/externalsrc.bbclass
@@ -211,7 +211,7 @@ do_buildclean[doc] = "Call 'make clean' or equivalent in ${B}"
 externalsrc_do_buildclean() {
 	if [ -e Makefile -o -e makefile -o -e GNUmakefile ]; then
 		rm -f ${@' '.join([x.split(':')[0] for x in (d.getVar('EXTERNALSRC_SYMLINKS') or '').split()])}
-		if [ "${CLEANBROKEN}" != "1" ]; then
+		if [ "${@d.getBool('CLEANBROKEN')}" != "True" ]; then
 			oe_runmake clean || die "make failed"
 		fi
 	else
diff --git a/meta/recipes-bsp/efibootmgr/efibootmgr_18.bb b/meta/recipes-bsp/efibootmgr/efibootmgr_18.bb
index 8d580830c52..96607f70f16 100644
--- a/meta/recipes-bsp/efibootmgr/efibootmgr_18.bb
+++ b/meta/recipes-bsp/efibootmgr/efibootmgr_18.bb
@@ -29,4 +29,4 @@ do_install () {
 	oe_runmake install DESTDIR="${D}"
 }
 
-CLEANBROKEN = "1"
+CLEANBROKEN = True
diff --git a/meta/recipes-bsp/efivar/efivar_39.bb b/meta/recipes-bsp/efivar/efivar_39.bb
index 869f4af5e48..0b970bcf8b4 100644
--- a/meta/recipes-bsp/efivar/efivar_39.bb
+++ b/meta/recipes-bsp/efivar/efivar_39.bb
@@ -32,4 +32,4 @@ BBCLASSEXTEND = "native"
 
 RRECOMMENDS:${PN}:class-target = "kernel-module-efivarfs"
 
-CLEANBROKEN = "1"
+CLEANBROKEN = True
diff --git a/meta/recipes-devtools/btrfs-tools/btrfs-tools_7.3.bb b/meta/recipes-devtools/btrfs-tools/btrfs-tools_7.3.bb
index 647b1bfa1f3..072766d4165 100644
--- a/meta/recipes-devtools/btrfs-tools/btrfs-tools_7.3.bb
+++ b/meta/recipes-devtools/btrfs-tools/btrfs-tools_7.3.bb
@@ -43,7 +43,7 @@ PACKAGECONFIG[crypto-libkcapi] = "--with-crypto=libkcapi,,libkcapi"
 inherit autotools-brokensep pkgconfig manpages
 inherit_defer ${@bb.utils.contains('PACKAGECONFIG', 'python', 'setuptools3-base', '', d)}
 
-CLEANBROKEN = "1"
+CLEANBROKEN = True
 
 EXTRA_OECONF = "--enable-largefile"
 EXTRA_OECONF:append:libc-musl = " --disable-backtrace "
diff --git a/meta/recipes-devtools/gnu-config/gnu-config_git.bb b/meta/recipes-devtools/gnu-config/gnu-config_git.bb
index 3b9027330e5..6b7ec0b7eac 100644
--- a/meta/recipes-devtools/gnu-config/gnu-config_git.bb
+++ b/meta/recipes-devtools/gnu-config/gnu-config_git.bb
@@ -16,7 +16,7 @@ SRC_URI = "git://git.savannah.gnu.org/git/config.git;protocol=https;branch=maste
            file://gnu-configize.in"
 UPSTREAM_CHECK_COMMITS = "1"
 
-CLEANBROKEN = "1"
+CLEANBROKEN = True
 
 do_compile[noexec] = True
 
diff --git a/meta/recipes-devtools/opkg-utils/opkg-utils_0.7.0.bb b/meta/recipes-devtools/opkg-utils/opkg-utils_0.7.0.bb
index 50d7b10bcc0..de3fbb4d6ef 100644
--- a/meta/recipes-devtools/opkg-utils/opkg-utils_0.7.0.bb
+++ b/meta/recipes-devtools/opkg-utils/opkg-utils_0.7.0.bb
@@ -60,4 +60,4 @@ pkg_postrm:update-alternatives-opkg() {
 
 BBCLASSEXTEND = "native nativesdk"
 
-CLEANBROKEN = "1"
+CLEANBROKEN = True
diff --git a/meta/recipes-devtools/quilt/quilt.inc b/meta/recipes-devtools/quilt/quilt.inc
index 202c2103fbc..7a1e565f504 100644
--- a/meta/recipes-devtools/quilt/quilt.inc
+++ b/meta/recipes-devtools/quilt/quilt.inc
@@ -23,7 +23,7 @@ inherit autotools-brokensep ptest
 INHIBIT_AUTOTOOLS_DEPS:class-native = "1"
 PATCHTOOL:class-native = "patch"
 
-CLEANBROKEN = "1"
+CLEANBROKEN = True
 
 EXTRA_OECONF = "--with-perl='${USRBINPATH}/env perl' --with-patch=patch --without-sendmail"
 EXTRA_OECONF:append:class-native = " --disable-nls"
diff --git a/meta/recipes-devtools/xmlto/xmlto_0.0.29.bb b/meta/recipes-devtools/xmlto/xmlto_0.0.29.bb
index 29652bd7d64..ae557521770 100644
--- a/meta/recipes-devtools/xmlto/xmlto_0.0.29.bb
+++ b/meta/recipes-devtools/xmlto/xmlto_0.0.29.bb
@@ -11,7 +11,7 @@ SRC_URI = "git://codeberg.org/xmlto/xmlto.git;protocol=https;branch=master;tag=$
 
 inherit autotools
 
-CLEANBROKEN = "1"
+CLEANBROKEN = True
 
 DEPENDS = "libxml2-native libxslt-native flex-native docbook-xml-dtd4-native docbook-xsl-stylesheets-native"
 
diff --git a/meta/recipes-extended/asciidoc/asciidoc_10.2.1.bb b/meta/recipes-extended/asciidoc/asciidoc_10.2.1.bb
index 44587e94fbe..d36f2b22a21 100644
--- a/meta/recipes-extended/asciidoc/asciidoc_10.2.1.bb
+++ b/meta/recipes-extended/asciidoc/asciidoc_10.2.1.bb
@@ -19,7 +19,7 @@ DEPENDS = "libxml2-native libxslt-native docbook-xml-dtd4-native docbook-xsl-sty
 export SGML_CATALOG_FILES = "file://${STAGING_ETCDIR_NATIVE}/xml/catalog"
 
 inherit setuptools3
-CLEANBROKEN = "1"
+CLEANBROKEN = True
 
 BBCLASSEXTEND = "native nativesdk"
 
diff --git a/meta/recipes-extended/cups/cups.inc b/meta/recipes-extended/cups/cups.inc
index b7579ff70a6..3afa85f6861 100644
--- a/meta/recipes-extended/cups/cups.inc
+++ b/meta/recipes-extended/cups/cups.inc
@@ -27,7 +27,7 @@ CVE_STATUS[CVE-2022-26691] = "fixed-version: This is fixed in 2.4.2 but the cve-
 
 LEAD_SONAME = "libcupsdriver.so"
 
-CLEANBROKEN = "1"
+CLEANBROKEN = True
 
 inherit autotools-brokensep binconfig useradd systemd pkgconfig multilib_script github-releases
 
diff --git a/meta/recipes-extended/lsb/lsb-release_1.4.bb b/meta/recipes-extended/lsb/lsb-release_1.4.bb
index a7039ea4d19..131ff4567e6 100644
--- a/meta/recipes-extended/lsb/lsb-release_1.4.bb
+++ b/meta/recipes-extended/lsb/lsb-release_1.4.bb
@@ -19,7 +19,7 @@ SRC_URI[sha256sum] = "99321288f8d62e7a1d485b7c6bdccf06766fb8ca603c6195806e4457fd
 UPSTREAM_CHECK_URI = "https://sourceforge.net/projects/lsb/files/lsb_release/"
 UPSTREAM_CHECK_REGEX = "/lsb_release/(?P<pver>(\d+[\.\-_]*)+)/"
 
-CLEANBROKEN = "1"
+CLEANBROKEN = True
 
 do_install() {
 	oe_runmake install prefix=${D}${root_prefix} mandir=${D}${datadir}/man/ DESTDIR=${D}
diff --git a/meta/recipes-extended/slang/slang_2.3.3.bb b/meta/recipes-extended/slang/slang_2.3.3.bb
index 7155969a723..cc6315c88b1 100644
--- a/meta/recipes-extended/slang/slang_2.3.3.bb
+++ b/meta/recipes-extended/slang/slang_2.3.3.bb
@@ -30,7 +30,7 @@ UPSTREAM_CHECK_URI = "http://www.jedsoft.org/releases/slang/"
 PREMIRRORS:append = " http://www.jedsoft.org/releases/slang/.* http://www.jedsoft.org/releases/slang/old/"
 
 inherit autotools-brokensep ptest
-CLEANBROKEN = "1"
+CLEANBROKEN = True
 
 EXTRA_OECONF = "--without-onig"
 # There's no way to turn off rpaths and slang will -rpath to the default search
diff --git a/meta/recipes-kernel/cryptodev/cryptodev.inc b/meta/recipes-kernel/cryptodev/cryptodev.inc
index 8b209e92bac..0d0c35f6559 100644
--- a/meta/recipes-kernel/cryptodev/cryptodev.inc
+++ b/meta/recipes-kernel/cryptodev/cryptodev.inc
@@ -13,4 +13,4 @@ SRC_URI = "git://github.com/cryptodev-linux/cryptodev-linux;branch=master;protoc
 SRCREV = "08644db02d43478f802755903212f5ee506af73b"
 PV = "1.14+git"
 
-CLEANBROKEN = "1"
+CLEANBROKEN = True
diff --git a/meta/recipes-kernel/linux-firmware/linux-firmware_20261124.bb b/meta/recipes-kernel/linux-firmware/linux-firmware_20261124.bb
index 21b47920d1b..5ab37b5cb06 100644
--- a/meta/recipes-kernel/linux-firmware/linux-firmware_20261124.bb
+++ b/meta/recipes-kernel/linux-firmware/linux-firmware_20261124.bb
@@ -429,7 +429,7 @@ SRC_URI[sha256sum] = "2cabe10253005f55bf4bbc0ebb25c0964d66f7c4121ffa47853ff1e70e
 
 inherit allarch
 
-CLEANBROKEN = "1"
+CLEANBROKEN = True
 
 PACKAGECONFIG ??= ""
 PACKAGECONFIG[deduplicate] = ",,rdfind-native"
diff --git a/meta/recipes-multimedia/alsa/alsa-tools_1.2.15.bb b/meta/recipes-multimedia/alsa/alsa-tools_1.2.15.bb
index b58f106cecf..4391975d463 100644
--- a/meta/recipes-multimedia/alsa/alsa-tools_1.2.15.bb
+++ b/meta/recipes-multimedia/alsa/alsa-tools_1.2.15.bb
@@ -18,7 +18,7 @@ SRC_URI[sha256sum] = "800498d35233672ef67f4bf74cc6e1d37e1fe70c0540e2d2e062f2319e
 
 inherit autotools-brokensep pkgconfig
 # brokensep as as10k1 (and probably more) fail out of tree
-CLEANBROKEN = "1"
+CLEANBROKEN = True
 
 # Here we use PACKAGECONFIG options to pick which directories we configure/build.
 # Remember on upgrades to check that no new tools have been added.
diff --git a/meta/recipes-support/vim/vim.inc b/meta/recipes-support/vim/vim.inc
index f17a0d529fa..85f95b4710f 100644
--- a/meta/recipes-support/vim/vim.inc
+++ b/meta/recipes-support/vim/vim.inc
@@ -30,7 +30,7 @@ VIMDIR = "vim${@d.getVar('PV').split('.')[0]}${@d.getVar('PV').split('.')[1]}"
 
 inherit autotools-brokensep update-alternatives pkgconfig
 
-CLEANBROKEN = "1"
+CLEANBROKEN = True
 
 # vim configure.in contains functions which got 'dropped' by autotools.bbclass
 do_configure () {
