Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.6516.1798876840088444207
 for <openembedded-core@lists.openembedded.org>;
 Sat, 02 Jan 2027 00:00:40 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=iNo0rAXG;
 spf=pass (domain: gmail.com, ip: 74.125.82.49, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-1d6231bbce7so1069309c88.0
        for <openembedded-core@lists.openembedded.org>; Sat, 02 Jan 2027 00:00:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798876839; x=1799481639; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=oK+/2Z0hHTZmvZs5/JvKS0a7x6rCyBNZEEBl1EpBT0E=;
        b=iNo0rAXGCYek75x6R9pam58IVxG1PgLZ1rfPcLH7X0L0xC81OYv9T4OYnbACCzrOBb
         B972UASVvQ9sbBIIoEH30saY09DP2shF+OZP6bpNzlc5L0DB6TQHzoMKcLo5RKnvmcJ6
         +UTPB/hoxmfVMU6/zBywmKmKGxxRU6wLW3aVmp3lVsEBryT2t0+wX237HOb5y3/ggaXs
         prxYhBiFmm3Sa68RUlMMwzJzTOOGb06Ot5WTEfPN0vQDitpgBAl8CwQ/vUYM6GrKX6UG
         Sz/vJ3Qif7XQvoFqxhbPnCiT+86GqM7FRvaPe1C44/8dlDZigc2tlHgUJabt5U0Cs5Iu
         EZaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798876839; x=1799481639;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=oK+/2Z0hHTZmvZs5/JvKS0a7x6rCyBNZEEBl1EpBT0E=;
        b=TMrNNcTKOF/DnP6QQWFsNyCGHEaAl8qkvNJ0XKJlf2PPzX5oQBtTp4x5+wRHsfEj1G
         1oaikI/OK+MaM8Kf3/w3nM6vauInXE+VeWo/xX3kJzCuMM65oMOdUMIngj4ar+raJQQK
         gjiSLIJDtWTKGaXlNtFnL15eTbqwHSpl68O3JhlSDViCfDDX2jLNot2uBJUm5M7pqYcu
         WYtEm68mk1q2iqGy4hHIAz75Nz7DnXMNOEIW8ScKTpOQwqNJg9BjLfN1UEHhp+r0X0Gd
         7kAvUnUJmrOGgPPa8ih7Ktp8w2EIGnfFNDKqDMD8YYt64tDlBCU0N0LFFxodFWcgexfs
         hPUw==
X-Gm-Message-State: AB4q+uEX98wZN8L9A1QpxR+1G1R7HGdGINJR0W+QuM86Mf19nfNWlI8F
	8KugBqF8+Hj2OuIrb60T/QSyRlhHzek0cV86AVFSqO0tjKuC0t+SnmE2iLdQTBeCWZg=
X-Gm-Gg: AZFdTZehWtBXZDkUi8+nZA46sNaN2cpWERsEmYnYy2zzuC93Uv4vyKljRJiPWKK0zC9
	+avcNh56GJQPM7S69knDoEbJSdMVqLBVOPBp/iuskM/AxbTF1AU1IVG7FvR5rvslpcopOs2yACI
	ZtWcMLBcBmXwzMoJ/H8WVdE21BbLZ3rEENPZfjxgY9EgAGvnjT58maxOjZy1ihDehEjSqrwyU2D
	kpTmhzkaJ0e6jmw9HhLnsuCR3mSF37RV7f83dORM624c+A5bmEBW89WR4V7i2Lqv4E1EFHhdbRG
	MJ0TzyNRJdM+s9mJcOniCY7H7XI1XcgCbEIVX9+NXYOpJWm1h6Ng26afy1A1Sb6+vh2I33J3Cjk
	b516u5yuOx/i63NLePTGkMNSg6t9ii8JIWCyNHDjp9AldCIloi41dmHu8QL2J7j/Peutrce8lix
	JrJFTglY0/gpdq/sPAL/aFfcqhthqHdt90zP0jRnCqi9O4jjl2l7RQI4FeIWCK8xyDXBIiIvG6Z
	EQ7P6GoriRyX/9LEaxpiqq9DQi7ChN0Bc9DkrRHDHDJ+X02gRHvmfftL2WXCQvBI3fxoqUltwuL
	qMKPR2T5JlAfmgT09/lLpSXBzcvalBi4mBkQ9xVKLl9YBRCmk+Khu+cAhlqHVQZD3iRa4Z9S0k0
	1wYgLazqM4w+b2OuKUyKMcn/d0F190Vr0k8ijIVlYZlw6XHNHEu82MdW8FliJrufh1VuGUF/efo
	3txLw3G0yOQP7RBBg13Mq14220Qn+Z2ZKuhjIppH9IXd4TQq0JaxaQjK5xhKLW6APG6Zk6brIlM
	e+zyCwLthHrjlmQM8Nb1ntj3WQU3CYw3JdQqT6Qv6RfDHdL9L6mA/iwujsxK+K8WHDnEoFH4dCZ
	Tw40AbU64aJ04vNoK9lbP2iw0VsllE5pG5QksUVZkUF+47BT
X-Received: by 2002:a05:701a:cbe2:10b0:1b6:195b:e772 with SMTP id a92af1059eb24-1c9b8945a45mr34465501c88.22.1798876837369;
        Sat, 02 Jan 2027 00:00:37 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c160d18635sm118829115c88.15.2027.01.02.00.00.36
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 00:00:36 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH] opkg: fix messages being cut by the output of package scripts
Date: Sat,  2 Jan 2027 00:00:35 -0800
Message-ID: <20270102080035.220767-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sat, 02 Jan 2027 08:00:47 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253922
Content-Type: text/plain; charset="utf-8"

opkg does not flush its stdout before it runs a package or intercept
script. During do_rootfs stdout is not a terminal and hence fully
buffered, so the output of a script can show up before the messages that
precede it, or in the middle of one of them.

Besides making log.do_rootfs hard to read, this leads to false warnings:
when "Configuring pam-plugin-warn." is cut in front of its last word, the
log check finds a line starting with "warn" and do_rootfs reports

  [log_check] <image>: found 1 warning message in the logfile:
  [log_check] warn.

Which images are affected depends on where the buffer happens to fill up,
so the warning comes and goes with unrelated changes to the package set.

Add the patch submitted to opkg, which flushes stdout before running
a script. It comes with a test, which is run by the opkg ptest as well.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 ...stdout-before-running-other-programs.patch | 118 ++++++++++++++++++
 meta/recipes-devtools/opkg/opkg_0.10.0.bb     |   1 +
 2 files changed, 119 insertions(+)
 create mode 100644 meta/recipes-devtools/opkg/opkg/0006-libopkg-flush-stdout-before-running-other-programs.patch

diff --git a/meta/recipes-devtools/opkg/opkg/0006-libopkg-flush-stdout-before-running-other-programs.patch b/meta/recipes-devtools/opkg/opkg/0006-libopkg-flush-stdout-before-running-other-programs.patch
new file mode 100644
index 0000000000..73b6fb1461
--- /dev/null
+++ b/meta/recipes-devtools/opkg/opkg/0006-libopkg-flush-stdout-before-running-other-programs.patch
@@ -0,0 +1,118 @@
+From 246244c88650dbd7faa4ea97090c9e4cb40817d9 Mon Sep 17 00:00:00 2001
+From: Khem Raj <khem.raj@oss.qualcomm.com>
+Date: Fri, 1 Jan 2027 13:32:18 -0800
+Subject: [PATCH] libopkg: flush stdout before running other programs
+
+opkg prints its messages with stdio and then starts package and
+intercept scripts, which inherit its stdout. A terminal is line
+buffered, so everything appears in order. A pipe or a file is fully
+buffered, and the output of a script overtakes the messages that opkg
+has printed before it:
+
+  postinst-output a
+  Installing a (1.0) on root.
+  Configuring a.
+
+When the buffer fills up, stdio writes it out wherever it happens to
+end, so the output of the next script can also land in the middle of a
+message. OpenEmbedded runs opkg like this to create images, and checks
+the log for lines starting with "warn". If "Configuring
+pam-plugin-warn." is cut in front of its last word, the image gets a
+warning about a line which only says "warn.".
+
+Flush stdout in xsystem() before starting the child. There is no need
+for fflush(NULL): stderr is unbuffered, and no other stream is shared
+with the child.
+
+Add a test which installs 120 packages with a postinst script, enough to
+fill the buffer more than once, and checks that the output of each
+script directly follows the message about its package.
+
+Upstream-Status: Submitted [https://lists.yoctoproject.org/g/opkg/message/263]
+AI-Generated: Claude Opus 5.6
+Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
+---
+ libopkg/xsystem.c                    |  5 +++++
+ tests/Makefile                       |  1 +
+ tests/core/55_script_output_order.py | 38 ++++++++++++++++++++++++++++++++++++
+ 3 files changed, 44 insertions(+)
+
+diff --git a/libopkg/xsystem.c b/libopkg/xsystem.c
+index d7cc31e..7c4a559 100644
+--- a/libopkg/xsystem.c
++++ b/libopkg/xsystem.c
+@@ -20,6 +20,7 @@
+ 
+ #include "config.h"
+ 
++#include <stdio.h>
+ #include <sys/types.h>
+ #include <sys/wait.h>
+ #include <unistd.h>
+@@ -41,6 +42,10 @@ int xsystem(const char *argv[])
+     pid_t pid;
+     int r;
+ 
++    /* The child writes to the same stdout: flush our pending messages first,
++     * so that they are not printed after, or in the middle of, its output. */
++    fflush(stdout);
++
+     pid = vfork();
+ 
+     switch (pid) {
+diff --git a/tests/Makefile b/tests/Makefile
+index 15d58fb..9bc7c81 100644
+--- a/tests/Makefile
++++ b/tests/Makefile
+@@ -45,6 +45,7 @@ REGRESSION_TESTS := core/01_install.py \
+ 		    core/43_add_ignore_recommends.py \
+ 		    core/44_search.py \
+ 		    core/45_install_preexisting.py \
++		    core/55_script_output_order.py \
+ 		    regress/issue26.py \
+ 		    regress/issue31.py \
+ 		    regress/issue32.py \
+diff --git a/tests/core/55_script_output_order.py b/tests/core/55_script_output_order.py
+new file mode 100644
+index 0000000..9aa39ca
+--- /dev/null
++++ b/tests/core/55_script_output_order.py
+@@ -0,0 +1,38 @@
++#! /usr/bin/env python3
++# SPDX-License-Identifier: GPL-2.0-only
++#
++# Verifies that the output of a package script directly follows the message
++# that opkg printed before it, when both go to the same pipe. Installs enough
++# packages to fill opkg's stdout buffer more than once, to check that script
++# output never lands in the middle of a message either.
++#
++
++import opk, cfg, opkgcl
++
++COUNT = 120
++
++opk.regress_init()
++
++names = ['script-output-order-{:03d}'.format(i) for i in range(COUNT)]
++o = opk.OpkGroup()
++for name in names:
++    pkg = opk.Opk(Package=name)
++    pkg.postinst = '#!/bin/sh\necho postinst-output {}\n'.format(name)
++    o.addOpk(pkg)
++o.write_opk()
++o.write_list()
++opkgcl.update()
++
++(status, output) = opkgcl.opkgcl('--force-postinstall install ' + ' '.join(names))
++if status != 0:
++    opk.fail('Installing the packages failed:\n' + output)
++lines = output.splitlines()
++
++for name in names:
++    message = 'Configuring {}.'.format(name)
++    script = 'postinst-output {}'.format(name)
++    for line in (message, script):
++        if lines.count(line) != 1:
++            opk.fail("Expected exactly one intact line '{}'.".format(line))
++    if lines.index(script) != lines.index(message) + 1:
++        opk.fail("'{}' does not directly follow '{}'.".format(script, message))
diff --git a/meta/recipes-devtools/opkg/opkg_0.10.0.bb b/meta/recipes-devtools/opkg/opkg_0.10.0.bb
index 79a326ff53..a39cac0b55 100644
--- a/meta/recipes-devtools/opkg/opkg_0.10.0.bb
+++ b/meta/recipes-devtools/opkg/opkg_0.10.0.bb
@@ -19,6 +19,7 @@ SRC_URI = "https://downloads.yoctoproject.org/releases/${BPN}/${BPN}-${PV}.tar.g
            file://0003-CMakeLists-take-the-default-architecture-from-the-ta.patch \
            file://0004-libopkg-fix-use-after-free-in-file-owner-update.patch \
            file://0005-libopkg-fix-leak-in-file_list_remove_elt.patch \
+           file://0006-libopkg-flush-stdout-before-running-other-programs.patch \
            file://run-ptest \
            "
 
