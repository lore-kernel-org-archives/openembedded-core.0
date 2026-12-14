Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.77568.1797261742348258986
 for <openembedded-core@lists.openembedded.org>;
 Mon, 14 Dec 2026 07:22:22 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@linuxfoundation.org header.s=google header.b=c44d44Hp;
 spf=pass (domain: linuxfoundation.org, ip: 209.85.128.45, mailfrom: richard.purdie@linuxfoundation.org)
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bd8159a322so10045235e9.1
        for <openembedded-core@lists.openembedded.org>; Mon, 14 Dec 2026 07:22:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1797261741; x=1797866541; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=weo52NQa4zBEvt6u+Fg/JjuEigXi841soRWssFkMtOI=;
        b=c44d44Hp4wh0GrBInbFP1ln4EjP8YJ9ro+zR16vckxWTfmJz37WE8MFrH7Opupik6R
         bS7GrYRQ8/8JSfZ5Z23PJN/HN5yI2vz4JRDl461/0MEZyJFlH7q8fWi3R8kgBLhgfr6q
         hXTT+xFedw7QOLAFTLTZiQakBuw2Lp32ccQHc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797261741; x=1797866541;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=weo52NQa4zBEvt6u+Fg/JjuEigXi841soRWssFkMtOI=;
        b=Ea1Ic8rYxGLiflXg57KOQqJyQ9VUydf7fqN/e2Kq5oQdbLK+X7we/v1lZqr259W4NB
         O34vsmOItOkRl6drdeNhYePvHEK0/lMg48e2QsOszNMbSA+Z2fAvvJiAVUrHVV4LxmHS
         C3j2tfAA1OvV+kVtCJlNN1JijhP7keTUEVuTbL/o83TCNNGiAKeUaBvRS7/rrscwU12T
         FldTCIVFMeLjzG3CPqOZOVP8WvqFXc1KGckejaeSANW1ZKm2t1DL0u1XjTXZqww6HzmW
         vQqfTU7G+YlzJSHHaYlyYS4GbOtDtE2qqBDuPYNHDF/eAuVd8r+XUTlsZNqKRWydjxXO
         PMXQ==
X-Gm-Message-State: APuU4Z+lwcaq7gHvfQKDbgSkKuhcAy0Q8qPCp/+0BoOpsr9dNjsIp/3Z
	ywit+tunoyx1U5DdbrrW1QuWmdXMRgqgCN+os2K1QveqoHePlryQ+ZJvhywyPEN9O5OTbnrN7U1
	sw/BsxI0=
X-Gm-Gg: AZFdTZdk+iiOYxpvvpLytmicjGau28X5M0R+KKtkHxH3D7by/UeFNL5Gw+4ij9mrK0g
	esnwrCMeZU7TJo/nRdgZ/IVq0zMGQosXxlMq1I7CPSV8kpOROcYYCF2mIAf6ogMMMMIL0ZJSnj+
	5GY+fNNbtQy9T+ybtw5a/mnHTg55HSVFhGjVCboRFrA9qnJlETLoThnNnvp/AhIRZ7N5HIVaQwI
	dEHEVtN7gfFBHQoKkwLP1ZMozIyr8IxVJVVGv3qadJD8OgdjH41bpkKnf4cBwvSLWMdywk5DXQR
	XR32MN+b4+A3Sob9RaB5z1VjrpuuDpQyIDb/mCUfk3C1sPWpeUq6VFpmN89laUcPlMzPM9pwSXh
	A7D7PYmKqVYzKiarUAYTBKh3z1Ry3qNIcA5vvftCruvGAB8z4kcw3CD82WxCIfgJYudsQBzFBk6
	NPrvJw0qblwMYrUggNsnm++5FaJvRrtlyiVfQiVWtBaO3iVP9F686iCVDTAB0IJB+U9fUpDSkxq
	lgHvlq8O/oTsPDzZESjOxJRUB8r2rvsZaOhgF9etyTgr5/CGlJeg7w6yNCHl3SLR+PCEig/19s1
	A7AHb+1xqanb3mQw7BMpTPhQn1shJOO/qQK9KewfvdiIW4DFEx8kqASC
X-Received: by 2002:a05:600c:310f:b0:4bb:d968:7cd6 with SMTP id 5b1f17b1804b1-4bc3688d821mr117566395e9.8.1797261740719;
        Mon, 14 Dec 2026 07:22:20 -0800 (PST)
Return-Path: <richard.purdie@linuxfoundation.org>
Received: from max.int.rpsys.net ([2001:8b0:aba:5f3c:3156:10ef:b35:2278])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd88439372sm16577845e9.1.2026.12.14.07.22.19
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:22:20 -0800 (PST)
From: Richard Purdie <richard.purdie@linuxfoundation.org>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH 17/26] ncurses/mc: Use getBool() for ENABLE_WIDEC
Date: Mon, 14 Dec 2026 15:21:48 +0000
Message-ID: <20261214152157.592491-17-richard.purdie@linuxfoundation.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261214152157.592491-1-richard.purdie@linuxfoundation.org>
References: <20261214152157.592491-1-richard.purdie@linuxfoundation.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 14 Dec 2026 15:22:24 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252830
Content-Type: text/plain; charset="utf-8"

ncurses used the value directly as a shell command ("true"/"false"),
which breaks once it is a boolean. Default it to True and have the
shell tests expand d.getBool() to true/false, and read it with
d.getBool() in mc. Distros disabling it need False rather than "false".

AI-Generated: Uses Claude Opus 5.5
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
---
 meta/recipes-core/ncurses/ncurses.inc | 12 ++++++------
 meta/recipes-extended/mc/mc_4.8.33.bb |  2 +-
 2 files changed, 7 insertions(+), 7 deletions(-)

diff --git a/meta/recipes-core/ncurses/ncurses.inc b/meta/recipes-core/ncurses/ncurses.inc
index 102ed0e5a23..151f339178a 100644
--- a/meta/recipes-core/ncurses/ncurses.inc
+++ b/meta/recipes-core/ncurses/ncurses.inc
@@ -24,7 +24,7 @@ CACHED_CONFIGUREVARS:append:linux = " cf_cv_working_poll=yes"
 # Whether to enable separate widec libraries; must be 'true' or 'false'
 #
 # TODO: remove this variable when widec is supported in every setup?
-ENABLE_WIDEC ?= "true"
+ENABLE_WIDEC ?= True
 
 # _GNU_SOURCE is required for widec stuff and is not detected automatically
 CPPFLAGS += "-D_GNU_SOURCE"
@@ -108,7 +108,7 @@ do_configure() {
 	( cd ${S}; gnu-configize --force )
 	ncurses_configure "narrowc" || \
 		return 1
-	! ${ENABLE_WIDEC} || \
+	! ${@'true' if d.getBool('ENABLE_WIDEC') else 'false'} || \
 		ncurses_configure "widec" "--enable-widec" "--without-progs"
 
 }
@@ -117,7 +117,7 @@ do_compile() {
         oe_runmake -C narrowc libs
         oe_runmake -C narrowc/progs
 
-        ! ${ENABLE_WIDEC} || \
+        ! ${@'true' if d.getBool('ENABLE_WIDEC') else 'false'} || \
             oe_runmake -C widec libs
 }
 
@@ -134,7 +134,7 @@ _unifdef_cleanup = " \
 do_test[depends] = "unifdef-native:do_populate_sysroot"
 do_test[dirs] = "${S}"
 do_test() {
-        ${ENABLE_WIDEC} || return 0
+        ${@'true' if d.getBool('ENABLE_WIDEC') else 'false'} || return 0
 
         # make sure that the narrow and widec header are compatible
         # and differ only in minor details.
@@ -179,7 +179,7 @@ do_install() {
         oe_runmake -C narrowc ${_install_cfgs} \
                 install.data
 
-        ! ${ENABLE_WIDEC} || \
+        ! ${@'true' if d.getBool('ENABLE_WIDEC') else 'false'} || \
             oe_runmake -C widec ${_install_cfgs} ${_install_opts}
 
         cd narrowc
@@ -210,7 +210,7 @@ do_install() {
             # case will skip this code
             mkdir -p ${D}${base_libdir}
             mv ${D}${libdir}/libncurses.so.* ${D}${base_libdir}
-            ! ${ENABLE_WIDEC} || \
+            ! ${@'true' if d.getBool('ENABLE_WIDEC') else 'false'} || \
                 mv ${D}${libdir}/libncursesw.so.* ${D}${base_libdir}
 
             mv ${D}${libdir}/libtinfo.so.* ${D}${base_libdir}
diff --git a/meta/recipes-extended/mc/mc_4.8.33.bb b/meta/recipes-extended/mc/mc_4.8.33.bb
index 8f4af28d059..7e0b796549d 100644
--- a/meta/recipes-extended/mc/mc_4.8.33.bb
+++ b/meta/recipes-extended/mc/mc_4.8.33.bb
@@ -23,7 +23,7 @@ PACKAGECONFIG[sftp] = "--enable-vfs-sftp,--disable-vfs-sftp,libssh2,"
 
 # enable NCURSES_WIDECHAR=1 only if ENABLE_WIDEC has not been explicitly disabled (e.g. by the distro config).
 # When compiling against the ncurses library, NCURSES_WIDECHAR needs to explicitly set to 0 in this case.
-CFLAGS:append:libc-musl = "${@' -DNCURSES_WIDECHAR=1' if bb.utils.to_boolean((d.getVar('ENABLE_WIDEC') or 'True')) else ' -DNCURSES_WIDECHAR=0'}"
+CFLAGS:append:libc-musl = "${@' -DNCURSES_WIDECHAR=1' if d.getBool('ENABLE_WIDEC', default=True) else ' -DNCURSES_WIDECHAR=0'}"
 EXTRA_OECONF = "--with-screen=ncurses --without-gpm-mouse --without-x --disable-configure-args"
 EXTRANATIVEPATH += "file-native"
 
