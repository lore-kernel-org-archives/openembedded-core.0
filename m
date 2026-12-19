Received: from mail-qk1-f178.google.com (mail-qk1-f178.google.com [209.85.222.178])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.8838.1797647128039131203
 for <openembedded-core@lists.openembedded.org>;
 Fri, 18 Dec 2026 18:25:28 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=wy1NcFxh;
 spf=pass (domain: gmail.com, ip: 209.85.222.178, mailfrom: bruce.ashfield@gmail.com)
Received: by mail-qk1-f178.google.com with SMTP id af79cd13be357-94de109e147so159177485a.1
        for <openembedded-core@lists.openembedded.org>; Fri, 18 Dec 2026 18:25:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797647127; x=1798251927; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ERxw9rzz8o89uRdxVsCrRdB92Yye5f++9tLfeupvM4Y=;
        b=wy1NcFxh3DEG7qjPPDCyZJHQZ0jbjoXGIOkh/wHHKCaI1OAA+hRxSkU1K8j+z//g59
         pzRKXgfJ2DJsLRrNTNmRjUjG+VMzpDp949WDkHq+b7vBDOAS5VtJ9FVtGMFXDx1vAoyW
         uaC8kNwp88Raslhnlxg0F++ZN2HYC7iTCx3bM4pIh5WajbKTahnW4KGd7iJu2+3bj+aO
         FyOLBQ2AGo8veJz4/MwUw1t7RinEmrPAaRZ9KBxJRbvXKX3C+qANsi0wUUG2hR5ywrvg
         OP9kaUJC3GRWVpTZpqh+8zVeDd2mDKXah8wbRenjpVef8R4mzvjgLplmIbkM/Bsz7088
         zMpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797647127; x=1798251927;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=ERxw9rzz8o89uRdxVsCrRdB92Yye5f++9tLfeupvM4Y=;
        b=kS6M1CUdN1ip8ikjOKHszsjuzmXaRFgLZQjapgOg6N0WgTM33rUqGlO+jWJpURoRj5
         pEifFOb9gR1IKlrJNynnxuJ4XxKpIYEVzcOaMdRIdN4WdReb7+kkZQvkCRC0kHO+Y518
         fxk4LghwmTNrN7jY4JS4uI3oWAbTGpIIF9l6w+BTs+wLT8hJjqKen8dvnpvuYP6i8GNZ
         U5Z5zEPzra1QTGRY7PCEX/xQVtHRvqrDaqqCDEGsXoT/Zy8f0amOg6YOwOFFmKbvMuNI
         2OFeu4N5N2uldTdSdEllFcMB9w8FOBTcV7Cl8iFARkg4xaY0ThzsPg2Xp/AoXVb8c2Zp
         dMzA==
X-Gm-Message-State: AB4q+uELTGL9JssFX69c3luwWIKKabrWKOxwMkCjYZSXk3EHsj3UmhXf
	VTbOA75GPSBt0OVUedgOtg5svuEHXs4k5SJrET27CU5lrgsV9380hCOKe6nFARt4
X-Gm-Gg: AZFdTZc3YOPSdvkbXfAIpM5ClEn65uwNQ8/0TL2JQWltMqAzmNY4VcCLlnCAWspguAD
	jPu61moboHgJYz6IIZn3xBonlO4THMTOoOS/c0D87t8hEXUx8lYOtOV0ZgEipBFZVGVhjPdi5jJ
	fmjUZdeGDe2SRnbZ2OJbXcg8GQGLauN13oR5Mlf0jpcAcieaopGCHZJTyld0tLTnyL3R40KQHzT
	6fYp5j+bCjrT0ZwcUIsQdguD9Bg5q1q52Q2QS/TAMPkNKjNzYYqiYO8D09EX4lqX6Rm3PJgQ7AL
	W2A5PTvuTf8gAv6EvjoF4/YOXcAJCW1dmHCYmIagvoHBQaqBP30AcoTblifWzExUASTWbZJT22Z
	eBVUmMGFN03pknzgWdtzS+gciUCs0wkMkixizpcPB36kVpVq+YKVUtRiqjdBNPBrdebqtp0eDLS
	NvX46TcoM+//rWqZ9MlOo6CkPWVybNqrd+DOSkN4k5rfV3WIYBlo/Ke3O2ZsuY5Zcw5A752EtAK
	3cQJLH4vleM2wn8ZH4zgDiuV3qyY48NU+kPM9CBJmrbAR0Kwoo6TMGiEye7KcqzNaMs1azY1w7E
	QVoGGUCdYxP1T/Lx+kNxwlO+xasOMT8LGOdWlHzkOYFNIQGHf330CZcH9B5LKAQQwY8nvYFMvM2
	FI6MJBUvbyfc76fjCiFZPMPAAxKNsojQHXrKMohEtbFupiV/GIII5kWAeQ+6w/kaX8yjEZGHLoL
	U0BZy8zVxQdDBQGMzbillhh9IcWfxlqBneM205e110d+Tz0RXk//BDIjFRjurviVjP
X-Received: by 2002:a05:620a:4592:b0:94a:7620:2b91 with SMTP id af79cd13be357-9515cedcc91mr361343385a.34.1797647126744;
        Fri, 18 Dec 2026 18:25:26 -0800 (PST)
Return-Path: <bruce.ashfield@gmail.com>
Received: from bruce-XPS-8940.localdomain (pool-174-112-34-35.cpe.net.cable.rogers.com. [174.112.34.35])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951dc350e64sm31687285a.5.2026.12.18.18.25.26
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 18:25:26 -0800 (PST)
From: bruce.ashfield@gmail.com
To: openembedded-core@lists.openembedded.org
Subject: [PATCH 1/3] kernel-devsrc: document modules_prepare as the on-target target
Date: Fri, 18 Dec 2026 21:25:22 -0500
Message-ID: <20261219022524.3045420-2-bruce.ashfield@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261219022524.3045420-1-bruce.ashfield@gmail.com>
References: <20261219022524.3045420-1-bruce.ashfield@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sat, 19 Dec 2026 02:25:36 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253344
Content-Type: text/plain; charset="utf-8"

From: Bruce Ashfield <bruce.ashfield@gmail.com>

'make modules_prepare' is the kbuild target documented for preparing a
tree for external modules, but kernel-devsrc has always described its
'build' level in terms of 'make scripts prepare'.

That has been enough until now because the two targets did the same
work. modules_prepare depends on prepare, prepare pulls in scripts via
archprepare, and prepare0 built scripts/mod (modpost). The only
difference, since v5.10, is scripts/module.lds. We chose to copy that
file out of the kernel build (here and into kernel-build-artifacts)
rather than change the documented target, because 'make scripts
prepare' was also what the runtime tests and users' instructions ran.

That stops working with the kbuild change queued for v7.5 (in
linux-next as 1b9279a567d0 "kbuild: move scripts/mod target out of
single-build"). scripts/mod moves from prepare0 to a new
modpost_prepare target that only modules_prepare and modpost depend on,
so 'make scripts prepare' no longer builds modpost and external module
builds fail.

The tree already contains what modules_prepare needs on every
supported kernel: all of scripts/ (scripts/mod, module.lds.S),
include/ and arch/${ARCH}/include. So only the documentation changes.
module.lds is still copied for trees prepared the old way.

Signed-off-by: Bruce Ashfield <bruce.ashfield@gmail.com>
---
 meta/recipes-kernel/linux/kernel-devsrc.bb | 17 ++++++++---------
 1 file changed, 8 insertions(+), 9 deletions(-)

diff --git a/meta/recipes-kernel/linux/kernel-devsrc.bb b/meta/recipes-kernel/linux/kernel-devsrc.bb
index e87f62423f..107aceea26 100644
--- a/meta/recipes-kernel/linux/kernel-devsrc.bb
+++ b/meta/recipes-kernel/linux/kernel-devsrc.bb
@@ -30,7 +30,7 @@ PACKAGE_ARCH = "${MACHINE_ARCH}"
 
 # The flags choose what goes in the kernel-devsrc tree:
 #   build:  what is needed to build out of tree modules against the kernel
-#           ('make scripts prepare' on target). The default, and what
+#           ('make modules_prepare' on target). The default, and what
 #           kernel-devsrc has always been.
 #   source: the source needed to debug a kernel built for a specific
 #           MACHINE, see KERNELDEV_SOURCE_SPINE. No runtime dependencies,
@@ -75,7 +75,7 @@ KERNEL_BUILD_ROOT = "${nonarch_base_libdir}/modules/"
 KERNELDEV_VERSIONED_PACKAGE ?= False
 
 # The 'build' level: what is needed to build out of tree modules against the
-# kernel ('make scripts prepare' on target), and what kernel-devsrc has
+# kernel ('make modules_prepare' on target), and what kernel-devsrc has
 # always contained.
 kernel_devsrc_install_build() {
     kerneldir=${D}${KERNEL_BUILD_ROOT}${KERNEL_VERSION}
@@ -112,10 +112,9 @@ kernel_devsrc_install_build() {
         # be dealt with.
         # cp -a scripts $kerneldir/build
 
-        # although module.lds can be regenerated on target via 'make modules_prepare'
-        # there are several places where 'makes scripts prepare' is done, and that won't
-        # regenerate the file. So we copy it onto the target as a migration to using
-        # modules_prepare
+        # 'make modules_prepare' regenerates module.lds on target. It is still
+        # copied so that trees prepared with the older 'make scripts prepare'
+        # have it (v5.10+).
         cp -a --parents scripts/module.lds $kerneldir/build/ 2>/dev/null || :
 
         if [ -d arch/${ARCH}/scripts ]; then
@@ -193,7 +192,7 @@ kernel_devsrc_install_build() {
         rm $kerneldir/build/scripts/mksysmap 2>/dev/null || :
 
         # tools/include is needed by the archscripts host tools that
-        # 'make scripts prepare' rebuilds on target (e.g. x86 vdso2c) and
+        # 'make modules_prepare' rebuilds on target (e.g. x86 vdso2c) and
 	# not checked against objtool as it previously was.
         cp -a --parents tools/include/* $kerneldir/build/
 
@@ -215,7 +214,7 @@ kernel_devsrc_install_build() {
             cp -a --parents $(find tools/arch/${ARCH}/ -type f) $kerneldir/build/
         fi
 
-        # For v5.2+ when BTF is enabled, scripts prepare may rebuild the
+        # For v5.2+ when BTF is enabled, modules_prepare may rebuild the
         # resolve_btfids host tool. Copy the minimal sources it needs instead
         # of coupling this recipe to a specific kernel CONFIG_ symbol.
         cp -a --parents tools/bpf/resolve_btfids/* $kerneldir/build/ 2>/dev/null || :
@@ -610,7 +609,7 @@ KERNELDEV_BUILD_RDEPENDS += "gcc-plugins libmpc-dev"
 # 5.13+ needs grep for powerpc
 KERNELDEV_BUILD_RDEPENDS:append:powerpc = " grep"
 # With the whole tree as well ('full', or 'tarball' unpacked on target), more
-# than 'make scripts prepare' can be built: a whole kernel, modules_install,
+# than 'make modules_prepare' can be built: a whole kernel, modules_install,
 # compressed images and modules, module signing.
 KERNELDEV_FULL_BUILD_RDEPENDS = "perl kmod cpio tar gzip xz zstd lz4 openssl"
 KERNELDEV_BUILD_RDEPENDS += "${@bb.utils.contains_any('PACKAGECONFIG', 'full tarball', '${KERNELDEV_FULL_BUILD_RDEPENDS}', '', d)}"
-- 
2.43.0

