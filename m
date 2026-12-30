Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.16770.1798643741571063394
 for <openembedded-core@lists.openembedded.org>;
 Wed, 30 Dec 2026 07:15:41 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=RxYy2vfq;
 spf=pass (domain: gmail.com, ip: 74.125.82.49, mailfrom: yamane07ynct@gmail.com)
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-15ea896ddc8so8658410c88.0
        for <openembedded-core@lists.openembedded.org>; Wed, 30 Dec 2026 07:15:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798643741; x=1799248541; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Y9Jg6LTfz0v41TiqP1vpPWgbzzJh0nX4hAK6gLM0tts=;
        b=RxYy2vfqUKtxBx9GvfpxfokTAvGkqgmJuETJ1SU9176WhRlUNbUMPNfrLxceuL4fSG
         zl3Q/RYnsvw6z57ZlrXE8bn4Xxq2yeTYalhPOFMl5DIvqG2rozSG9Ax3lxu3qr5gjJFv
         6dI50b2Jrh3jjnvwgL1ORw/1VYfgA2iqk7uFXmYDVcRP8QQNyaK02ohegMxTrQOXNK8m
         Sz0TfvBM/rpcrbNJUzqPYXzvMs6dv7jN8G64Sumdjgs3lNeEM1JmbvP8fZ158DCD++q6
         zVOEu7hF5YW/7gga0/KDderFi8tjUfKVt3oP7bp4C3ne9o5+sUfP0vufKEUzsieWexu6
         uFsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798643741; x=1799248541;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Y9Jg6LTfz0v41TiqP1vpPWgbzzJh0nX4hAK6gLM0tts=;
        b=hB47dHD32Ytcb3evdi3JrlYrYXAOwf2CzIDrkA8aXZR3DnqdcrXJqoU7CyUwcBPY0d
         OqL82YJtC+WCq3TlalKqzxHBi79KIRriDZuHT/WfL3yz73ocMOcqOmWNSKENZRzWRlK3
         ywba1jLBB5zt4upejbSC3fjq/d1mXmbuTqjg6Li+JRoXQxgXja4fGFyHnFgxqC9L2ST6
         HSEagZYGbaoB+DFv644vEVIRywR/YZv875QvxKWrIGOU+uKkTghNTJ+xMA5o7fCjZniz
         ehPkQN9btT6Nh0+CVZaYl9Zmj7N9e5hwDLpEQyFatfmSGx249WSt8ILrddGwKYc5H9Uf
         kf9g==
X-Gm-Message-State: AB4q+uFXZ5ELN20uV8FXnIABrLF462IR8Cn/q7q51XduDmxoCdDNq6C3
	pnFiXv0ohyfufRvBEY+LZ2eNYEWlWTVSQ80RbWlrYpd7+/+K1JGM1LGISQsAviKI
X-Gm-Gg: AZFdTZddoF0PlEfCoqwyiZDi6+1AZdXRdr3K4oRCvdw/JkWQ0OxSX85tP6mrFmdZjJE
	Be+/uouB3xe9aGPjl3j/d7jg6JAGrfsoBSezPEH4J1D7oQ6CH+DIsi0XtkXa5G69mBxDMKMLp9n
	PyBm9Gy7u7SY+pfuxUgBv62t2UIF24IgnjeRDSCGvXHRnD5T5u2f5CrRTTzoquyNRm/4ZM94fQC
	xLvRiRvTQ511CpXACO5K754g/3U7Y+Ky8+EV/48CuEbzjTEk6AqKRDZBpy2SKnMzvlc9M9OPeBh
	GW9utQiQ9P7PnKR3B4dGRuDBOA6TAwfZJJzVT0NYph5VRkTlgVhz31dxO61EN7tkqQmXi8i7PBS
	mhQIODyBc1tKS0NvxyOaJ45CccREsOVbGPw9P4AzKWoATw32qPLclGKOnlsyhFlz1CNigp8mTPa
	F8juBq34r0J/39HuxK6JZ0fQSmWnTqOVHJnSB/P8ee41thtiyDWEXYO5h40hsZqhgSmICeF6omS
	j/Q7/slal1Y6o06YtngE6mgSEfOm2BBigV1XU/bfl7C638cYQzc7CXBSeMogV1+ENUSP3+binhY
	o9I8YTIuxlqZ7jwghqR5eiysPKz0r9c7+VIyL8chzHDnidz+hCAUzQi1fRQWQo7lX3bhVK1zvQW
	3ruZGMzO0slJ2Ok0fRA==
X-Received: by 2002:a05:693c:2d8a:b0:389:cc57:b225 with SMTP id 5a478bee46e88-38d7240d5fbmr5932431eec.10.1798643740744;
        Wed, 30 Dec 2026 07:15:40 -0800 (PST)
Return-Path: <yamane07ynct@gmail.com>
Received: from ico (softbank060117076056.bbtec.net. [60.117.76.56])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3c3397f5sm48484177eec.6.2026.12.30.07.15.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 07:15:40 -0800 (PST)
From: Daisuke Yamane <yamane07ynct@gmail.com>
To: openembedded-core@lists.openembedded.org
Cc: Daisuke Yamane <yamane07ynct@gmail.com>
Subject: [PATCH v2 7/8] gettext: do not detect libacl, libattr, json-c and libcurl
Date: Thu, 31 Dec 2026 00:15:26 +0900
Message-ID: <20261230151527.1135568-8-yamane07ynct@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261230151527.1135568-1-yamane07ynct@gmail.com>
References: <20261230151527.1135568-1-yamane07ynct@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 30 Dec 2026 15:15:50 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253861
Content-Type: text/plain; charset="utf-8"

gettext-native was linked with libattr, json-c and libcurl of the build
host when their headers were installed there:

- libattr: disable xattr support unless the selinux PACKAGECONFIG, which
  depends on attr, is enabled.
- json-c and libcurl: they are only used by the C version of the spit
  program, which has no option to disable it, so add one with a patch. The
  Python version is installed instead, as before on hosts without them.

gettext-native was not linked with libacl by default, but libacl was
detected when selinux was enabled. Give libacl a PACKAGECONFIG of its own.

AI-Generated: Uses Claude Code (Claude Opus 5.6)
Signed-off-by: Daisuke Yamane <yamane07ynct@gmail.com>
---
 ...-gettext-tools-add-disable-spit-in-c.patch | 39 +++++++++++++++++++
 meta/recipes-core/gettext/gettext_1.0.bb      |  5 ++-
 2 files changed, 43 insertions(+), 1 deletion(-)
 create mode 100644 meta/recipes-core/gettext/gettext/0001-gettext-tools-add-disable-spit-in-c.patch

diff --git a/meta/recipes-core/gettext/gettext/0001-gettext-tools-add-disable-spit-in-c.patch b/meta/recipes-core/gettext/gettext/0001-gettext-tools-add-disable-spit-in-c.patch
new file mode 100644
index 0000000000..be86852cb6
--- /dev/null
+++ b/meta/recipes-core/gettext/gettext/0001-gettext-tools-add-disable-spit-in-c.patch
@@ -0,0 +1,39 @@
+From 861925fcc086756dac3bea167dd2e0072111dffa Mon Sep 17 00:00:00 2001
+From: Daisuke Yamane <yamane07ynct@gmail.com>
+Date: Wed, 30 Dec 2026 13:26:13 +0900
+Subject: [PATCH] gettext-tools: Add configure option --disable-spit-in-c.
+
+'configure' uses libjson-c and libcurl whenever it finds them, and there
+is no option to prevent it. In the Yocto Project, which cross-builds Linux
+distributions, 'spit' was linked with the libraries installed on the build
+machine, although they were not in the sysroot, and did not run on
+machines without them.
+
+* gettext-tools/configure.ac: Add option --disable-spit-in-c.
+(BUILD_SPIT_IN_C): Set to false if the option is given.
+
+Upstream-Status: Submitted [https://lists.nongnu.org/archive/html/bug-gettext/2026-12/msg00009.html]
+
+AI-Generated: Uses Claude Code (Claude Opus 5.6)
+Signed-off-by: Daisuke Yamane <yamane07ynct@gmail.com>
+---
+ gettext-tools/configure.ac | 6 +++++-
+ 1 file changed, 5 insertions(+), 1 deletion(-)
+
+diff --git a/gettext-tools/configure.ac b/gettext-tools/configure.ac
+index f30f3a6..76fd668 100644
+--- a/gettext-tools/configure.ac
++++ b/gettext-tools/configure.ac
+@@ -563,7 +563,11 @@ fi
+ AC_MSG_RESULT([$gt_libcurl_found])
+ 
+ dnl Check in which form to install the 'spit' program.
+-AM_CONDITIONAL([BUILD_SPIT_IN_C], [test -n "$LIBJSON_C" && test -n "$LIBCURL"])
++AC_ARG_ENABLE([spit-in-c],
++  [  --disable-spit-in-c     do not build the C version of 'spit'],
++  [], [enable_spit_in_c=yes])
++AM_CONDITIONAL([BUILD_SPIT_IN_C],
++  [test "$enable_spit_in_c" != no && test -n "$LIBJSON_C" && test -n "$LIBCURL"])
+ 
+ dnl Check for Emacs and where to install .elc files.
+ dnl Sometimes Emacs is badly installed. Allow the user to work around it.
diff --git a/meta/recipes-core/gettext/gettext_1.0.bb b/meta/recipes-core/gettext/gettext_1.0.bb
index 4bfcee20ee..7613365738 100644
--- a/meta/recipes-core/gettext/gettext_1.0.bb
+++ b/meta/recipes-core/gettext/gettext_1.0.bb
@@ -21,6 +21,7 @@ RCONFLICTS:${PN} = "proxy-libintl"
 
 require gettext-sources.inc
 SRC_URI += " \
+           file://0001-gettext-tools-add-disable-spit-in-c.patch \
            file://use-pkgconfig.patch \
            file://run-ptest \
            file://serial-tests-config.patch \
@@ -38,6 +39,7 @@ export OBJC = "${CC}"
 
 EXTRA_OECONF += "--without-lispdir \
                  --disable-csharp \
+                 --disable-spit-in-c \
                  --disable-libasprintf \
                  --disable-java \
                  --disable-native-java \
@@ -70,7 +72,8 @@ PACKAGECONFIG[libxml] = "--without-included-libxml,--with-included-libxml,libxml
 # or problems if $libdir isn't $prefix/lib.
 PACKAGECONFIG[libunistring] = "--with-libunistring-prefix=${STAGING_DIR_HOST},--with-included-libunistring,libunistring"
 PACKAGECONFIG[msgcat-curses] = "--with-libncurses-prefix=${STAGING_DIR_HOST},--disable-curses,ncurses,"
-PACKAGECONFIG[selinux] = "--with-selinux,--without-selinux --disable-acl,attr libselinux"
+PACKAGECONFIG[selinux] = "--with-selinux,--without-selinux --disable-xattr,attr libselinux"
+PACKAGECONFIG[acl] = "--enable-acl,--disable-acl,acl"
 
 do_install:append:libc-musl () {
 	rm -f ${D}${libdir}/charset.alias
-- 
2.43.0

