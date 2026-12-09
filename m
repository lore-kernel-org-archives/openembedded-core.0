Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.8400.1796855588180106777
 for <openembedded-core@lists.openembedded.org>;
 Wed, 09 Dec 2026 14:33:08 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=HyOvzDUM;
 spf=pass (domain: smile.fr, ip: 209.85.128.50, mailfrom: yoann.congal@smile.fr)
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4a9a8d6cea8so3040275e9.1
        for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 14:33:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1796855587; x=1797460387; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=P0k1/UjEdKAgIWtQBVsnKm3rJ5pozrMeOuP8iK7x25k=;
        b=HyOvzDUMsClTlCno5guwl+3FxRB82yX03f/fB3Jj6RF7S9TjQDGL6yTlUSnw2Z1i7J
         sCDg6l968EoVAAXLjHRQjgExLGlEqTZhoSKyD2u4IpEE3XECj5hkBlK8EsuJ31Uu/NdQ
         V34SYj6XFiLTb84fIjzs+SeDziI776cIEbD6ah17khj9nroQV8BE1fX5gqA7MfT82sFf
         UkVd1ZbhSI31cVjHdSSdZeaxd7AI2l0chvFFiSkbPASVnrSRnAeLzQnMugTZktnt9sSo
         O2QVR9e8geGpLS72D4jtyYA3h42fsm5hkfEDVwb1mnAKbCQhlyaWtFy+Rv8hrX8pI0KR
         lsiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796855587; x=1797460387;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=P0k1/UjEdKAgIWtQBVsnKm3rJ5pozrMeOuP8iK7x25k=;
        b=n3UWBrYrB2PJZ1reavFxCMCVyxOdhK62CDCAjpWvpOf+6ZIwzd2kIUdL0TetrHzyfh
         mHKbt3kE0bFGDnTPPhIl9jm+73gjMl8GjiIy9oR6VYkuJZ/VvHfpLjcRbXAObFJd4DF0
         HuomzzYKPNYWTl4DYmgifXrgerSmi9RqcKJ/KhUjnlCWpuqC3wcsrOx40gQ+2hckQ3JK
         QyhMflNt/dJJ5liEP5pjtcseBlPRH32a6Im1siefduIkJ5+nkGdmkY8DqZGvo/cROAPy
         tTPkEivqcAngfzdr6WII8b5lX6L1eC/grKoykA1LzFZPg1V7Mnac5ukKEEJVUqMsmYDi
         x28g==
X-Gm-Message-State: APuU4Z992mSo9flZy7fnK+ntphbotcyBHGMD+9mBlp1NMt+4rBrPqCw0
	r8fnHtHnDXEwIScV5DyRFpfkEgvGkt30AgLbRCg2j5FPfQft8Nt5LdjrtVGuihQB7yqfwNf3eL9
	QrVDVACc=
X-Gm-Gg: AZFdTZeutxhiat1g++8cp4HB1KcWx5lGshY1DAd2fOvmI1ZTFDm5eil0JqgNwT2G8qd
	K4FTBDA652zFe5OA7PS0AZgj6EokrSYKVvbE6U3X01yu9JE2Y5GNzCeWgSqaBAq6RwdiOWBHU9a
	3AtY3TbabvZR8wmrLBuKq+dss71aRI7Ky0RX9NeXTPuLo8Xu6L8Ot2nAiwFQJDWquFdlay9dROk
	F/dqUUIba+oUbWTtA4o0Corvfgzeit6LJPHaR2XiQS7nwrAOnx2q6YCNOFDyHwMjAwig501kuOo
	Ab+EOotf3kPDZVkMnjiSJGSx/YJDi5rWdcWRqTm+ShsSlnAFg4F6z6Ta9SdT1E2WTBMPsJpnOWd
	1CO4/Xb71m2vSwn+mM6b/tSvShPCqeiQbiu8v83j49c2qCgUhA/QJcNeRfHzsS4e7FIBcn6i+cs
	eze0D87YXI1g9iteWVLlPqLh1ucExMeqPVwXlo2T7Y2FpTQJsbv+BJN6VXFLbqESv/4PIGi8/jt
	89R6MEsp2Kgpdw0SH6pu9V4TGmR++PQkbW4taPa3eneWvpzjfm6UzMJ64HmKKWoW6qJgxn1niqX
	2FeTnjMZ1mL8nViuIzClyKFYWE4U/W19iskmZ6JXF83o+saiYKTB9nhmk98Rm+gyiASHG+IxGzO
	Uf36Gue4A3r4GmlwavmlHT6rCtKpZ
X-Received: by 2002:a05:600c:8b56:b0:4a2:1960:6fa with SMTP id 5b1f17b1804b1-4bc19d5a3d8mr14107975e9.4.1796855586708;
        Wed, 09 Dec 2026 14:33:06 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from FRSMI25-LASER.home (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1a981011sm6222315e9.1.2026.12.09.14.33.06
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 14:33:06 -0800 (PST)
From: Yoann Congal <yoann.congal@smile.fr>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][blacksail 53/76] acl: restore ptest
Date: Wed,  9 Dec 2026 23:31:54 +0100
Message-ID: <bcbe80268d631d82f06e9599ade5773fef3c7903.1796836614.git.yoann.congal@smile.fr>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1796836614.git.yoann.congal@smile.fr>
References: <cover.1796836614.git.yoann.congal@smile.fr>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 22:33:13 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252459
Content-Type: text/plain; charset="utf-8"

From: Alexander Kanavin <alex@linutronix.de>

There was a regression in 2.4.0 version update where no tests were run anymore
and that wasn't detected, as acl test harness (./run) returns a success code
when passed in a bogus testcase name, and run-ptest then prints PASS: for it.

Upstream has renamed tests from .test to .run, adjust accordingly.

Obtain a list of tests from final Makefile, as getting them from automake
originals also silently returns nothing.

Add misc.run to the list of problematic tests as it now fails
similarly to the other excluded tests.

Signed-off-by: Alexander Kanavin <alex@linutronix.de>
Signed-off-by: Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
(cherry picked from commit ac4adf69751680b1f1d33c61631c76e2cc446e42)
Signed-off-by: Darsh Kelaiya <dkelaiya@cisco.com>
Signed-off-by: Yoann Congal <yoann.congal@smile.fr>
---
 meta/recipes-support/attr/acl/run-ptest | 2 +-
 meta/recipes-support/attr/acl_2.4.0.bb  | 6 +++---
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/meta/recipes-support/attr/acl/run-ptest b/meta/recipes-support/attr/acl/run-ptest
index f28d8c12122..88dae09fbd1 100644
--- a/meta/recipes-support/attr/acl/run-ptest
+++ b/meta/recipes-support/attr/acl/run-ptest
@@ -4,7 +4,7 @@ failed=0
 all=0
 
 
-for f in *.test; do
+for f in *.run; do
     LD_PRELOAD=$(pwd)/libtestlookup.so ./run $f
     case "$?" in
         0)
diff --git a/meta/recipes-support/attr/acl_2.4.0.bb b/meta/recipes-support/attr/acl_2.4.0.bb
index d470989acc5..a257542185a 100644
--- a/meta/recipes-support/attr/acl_2.4.0.bb
+++ b/meta/recipes-support/attr/acl_2.4.0.bb
@@ -37,16 +37,16 @@ do_install_ptest() {
         install -m644 ${S}/test/*.acl ${D}${PTEST_PATH}/
 
         # Install the tests
-        for t in $(makefile-getvar ${S}/test/Makemodule.am TESTS); do
+        for t in $(makefile-getvar ${B}/Makefile TESTS); do
                 install -m644 ${S}/$t ${D}${PTEST_PATH}/
         done
         # Remove the tests that are expected to fail (they need a NFS server configured)
-        for t in $(makefile-getvar ${S}/test/Makemodule.am XFAIL_TESTS); do
+        for t in $(makefile-getvar ${B}/Makefile XFAIL_TESTS); do
                 rm ${D}${PTEST_PATH}/$(basename $t)
         done
         # These tests need a very specific user/group setup
         # (https://savannah.nongnu.org/bugs/index.php?66927)
-        rm -f ${D}${PTEST_PATH}/getfacl.test ${D}${PTEST_PATH}/permissions.test ${D}${PTEST_PATH}/restore.test ${D}${PTEST_PATH}/setfacl.test
+        rm -f ${D}${PTEST_PATH}/getfacl.run ${D}${PTEST_PATH}/misc.run ${D}${PTEST_PATH}/permissions.run ${D}${PTEST_PATH}/restore.run ${D}${PTEST_PATH}/setfacl.run
 
         ${B}/libtool --mode=install install ${B}/libtestlookup.la ${D}${PTEST_PATH}/
         rm -f ${D}${PTEST_PATH}/*.la
