Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.77558.1797261745888322418
 for <openembedded-core@lists.openembedded.org>;
 Mon, 14 Dec 2026 07:22:26 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@linuxfoundation.org header.s=google header.b=UA//EseH;
 spf=pass (domain: linuxfoundation.org, ip: 209.85.221.51, mailfrom: richard.purdie@linuxfoundation.org)
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4a5024b3c28so99788f8f.0
        for <openembedded-core@lists.openembedded.org>; Mon, 14 Dec 2026 07:22:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1797261744; x=1797866544; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Zcr3ZSArVKMVlz3IQ54wikPkfskTeVGlQPlkMeQyFgw=;
        b=UA//EseHXAkhrvWilFN+uAkLYlc5k9DovBeAIBT+2zbQMfGL6b2I3lHFFFrhQqjSDi
         Gf5QUFxDI7i+0EuygpzNVbNKTY4jlmBcELXtOfTOOyA0N0HYMNicPi7onsRMPMzpYRIa
         IGY1iVJ7XXZdKlXY8OoVPK/P8HVZ4wYrxf3oE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797261744; x=1797866544;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=Zcr3ZSArVKMVlz3IQ54wikPkfskTeVGlQPlkMeQyFgw=;
        b=m6LQSVpVcIYksn+YYK/82l8TnY3gcjIQsEqk+INVkiWJzjYipILlwgL4QMkalqgevX
         u5d9fLwyboXVrsHZFhh/1HquvBLoPYn0p9rBDaDOxdzherC7BFh5Bytul9JZgHWYIUIK
         hgEzHBJx66Tk0HM4uJtxRmKZ930wluSFcQ6ail9l0hBVCkBgELHd49tDJTiXLCJzY6HC
         aaed9DuF0mcxow/YzDqf8NpBGGXgO4Yox2EqJEK1vXFuG4R2qYf9AgKrhKzX+2RXJlve
         uZYNCQqy2bHrovl6x8dQJlJoHK9MeQTqnCgjddYDNokmC+OqYmvVWFAtiPaRdcPAh6CV
         dmzA==
X-Gm-Message-State: APuU4Z8fYbtKb+pVrycyiskCUHDlnZZadnPwyPcXTFh9SP+K55I+QkJO
	7khHg3wnHsRSqosPY4Sn1zcScZWfm0zGqU1Q2rNTL7V0BZ9nH/iJRudwC5FTxU6NDjHG4hXXvq5
	9Nk6ld/k=
X-Gm-Gg: AZFdTZc36y8YApWgOrV043huZD4Czs11QzGukvBCoP7ZiVbDy666btdqOQBJA0HUcF+
	+tLqYKHJvVeHM9d3g3m7qmx6lwS5hVcxnKvKGcT+j9ClxGqcBHT8quaZtgQytD2+/H7GWbhln5E
	EeH9EzMmDA4mWSTW/98PtaFn9uA9uzZMod8KcyQyRxr0WlYh9eOaVd8twDQJI1fINfot154Ssme
	5moD90w6T4+GeyjQdD/px2B7jwf2YJChz3di4nO5pq8vfKnW065rbSaBcUm8Spv1nn4ZyvnLHx3
	VOTP5FaT1YfDupdcTxddjknBjO3NmM670EjtDiX/iyFVwurUnVPJKCF4Mh+IMGoJt8o7tCkjcXM
	POsFRKBq5NqMkHJ9BkOB0bxOJUpT5A0TcGc+R9fJ3xrtLnHFLudiye61SRRhr7CkbcVVZPbNLJw
	KYN3rTUKs92H41BTo5nvq6H+YOMF/dL9i4wF4L1RcJxG0Xdfb8zidtB1EdLNGoEMGhwcS6f6Fce
	rq0j4WI11yPuzBwfhFLD02SoxvcDdzWOrJTZStWNX+FpS1ytX+4WvzuB4pOavTs3lBOUS8QQWv4
	/vuOHzYx+6kskHKus5B2h4CW+wIS+VzF4eklIZeRtwmCLlXb8czQ97MR
X-Received: by 2002:a05:600c:1d08:b0:4bc:237b:f2aa with SMTP id 5b1f17b1804b1-4bd8969846amr7903835e9.11.1797261744224;
        Mon, 14 Dec 2026 07:22:24 -0800 (PST)
Return-Path: <richard.purdie@linuxfoundation.org>
Received: from max.int.rpsys.net ([2001:8b0:aba:5f3c:3156:10ef:b35:2278])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd88439372sm16577845e9.1.2026.12.14.07.22.23
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:22:23 -0800 (PST)
From: Richard Purdie <richard.purdie@linuxfoundation.org>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH 20/26] u-boot: Use getBool() for UBOOT_INITIAL_ENV_BINARY and _REDUND
Date: Mon, 14 Dec 2026 15:21:51 +0000
Message-ID: <20261214152157.592491-20-richard.purdie@linuxfoundation.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261214152157.592491-1-richard.purdie@linuxfoundation.org>
References: <20261214152157.592491-1-richard.purdie@linuxfoundation.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 14 Dec 2026 15:22:34 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252833
Content-Type: text/plain; charset="utf-8"

Convert to use a boolean value and getBool as the access mechanism.

AI-Generated: Uses Claude Opus 5.5
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
---
 meta/classes-recipe/uboot-config.bbclass |  8 ++++----
 meta/lib/oeqa/selftest/cases/uboot.py    |  8 ++++----
 meta/recipes-bsp/u-boot/u-boot.inc       | 16 ++++++++--------
 3 files changed, 16 insertions(+), 16 deletions(-)

diff --git a/meta/classes-recipe/uboot-config.bbclass b/meta/classes-recipe/uboot-config.bbclass
index 1ba5c18a2c1..b3b0e823c5d 100644
--- a/meta/classes-recipe/uboot-config.bbclass
+++ b/meta/classes-recipe/uboot-config.bbclass
@@ -106,10 +106,10 @@ UBOOT_ENV_SYMLINK ?= "${UBOOT_ENV}-${MACHINE}.${UBOOT_ENV_SUFFIX}"
 # Enable the build of the U-Boot initial env binary image. The binary size is
 # required (i.e. the U-Boot partition environment size). Since the environment
 # layout with multiple copies is different, set UBOOT_INITIAL_ENV_BINARY_REDUND
-# to "1" if the U-Boot environment redundancy is enabled.
-UBOOT_INITIAL_ENV_BINARY ?= "0"
+# to True if the U-Boot environment redundancy is enabled.
+UBOOT_INITIAL_ENV_BINARY ?= False
 UBOOT_INITIAL_ENV_BINARY_SIZE ?= ""
-UBOOT_INITIAL_ENV_BINARY_REDUND ?= "0"
+UBOOT_INITIAL_ENV_BINARY_REDUND ?= False
 
 # U-Boot EXTLINUX variables. U-Boot searches for /boot/extlinux/extlinux.conf
 # to find EXTLINUX conf file.
@@ -124,7 +124,7 @@ UBOOT_DTB ?= ""
 UBOOT_DTB_BINARY ??= ""
 
 python () {
-    if bb.utils.to_boolean(d.getVar('UBOOT_INITIAL_ENV_BINARY')) and d.getVar('UBOOT_INITIAL_ENV_BINARY_SIZE') == "":
+    if d.getBool('UBOOT_INITIAL_ENV_BINARY') and d.getVar('UBOOT_INITIAL_ENV_BINARY_SIZE') == "":
         bb.fatal("UBOOT_INITIAL_ENV_BINARY requires setting the U-Boot partition environment size with the UBOOT_INITIAL_ENV_BINARY_SIZE variable")
 
     ubootmachine = d.getVar("UBOOT_MACHINE")
diff --git a/meta/lib/oeqa/selftest/cases/uboot.py b/meta/lib/oeqa/selftest/cases/uboot.py
index 4813c6f487b..67e80b2f4c1 100644
--- a/meta/lib/oeqa/selftest/cases/uboot.py
+++ b/meta/lib/oeqa/selftest/cases/uboot.py
@@ -152,9 +152,9 @@ QB_DRIVE_TYPE = "/dev/vd"
         """
 
         self.write_config(textwrap.dedent("""
-            UBOOT_INITIAL_ENV_BINARY = "1"
+            UBOOT_INITIAL_ENV_BINARY = True
             UBOOT_INITIAL_ENV_BINARY_SIZE = "0x4000"
-            UBOOT_INITIAL_ENV_BINARY_REDUND = "1"
+            UBOOT_INITIAL_ENV_BINARY_REDUND = True
         """))
 
         bitbake("u-boot")
@@ -180,9 +180,9 @@ QB_DRIVE_TYPE = "/dev/vd"
             UBOOT_CONFIG = "test"
             UBOOT_CONFIG[test] := "{uboot_machine}"
             UBOOT_MACHINE = ""
-            UBOOT_INITIAL_ENV_BINARY = "1"
+            UBOOT_INITIAL_ENV_BINARY = True
             UBOOT_INITIAL_ENV_BINARY_SIZE = "0x4000"
-            UBOOT_INITIAL_ENV_BINARY_REDUND = "1"
+            UBOOT_INITIAL_ENV_BINARY_REDUND = True
         """))
 
         bitbake("u-boot")
diff --git a/meta/recipes-bsp/u-boot/u-boot.inc b/meta/recipes-bsp/u-boot/u-boot.inc
index af602b7ab01..4e495c2e836 100644
--- a/meta/recipes-bsp/u-boot/u-boot.inc
+++ b/meta/recipes-bsp/u-boot/u-boot.inc
@@ -4,7 +4,7 @@ PROVIDES = "virtual/bootloader"
 PACKAGE_ARCH = "${MACHINE_ARCH}"
 
 DEPENDS += "${@bb.utils.contains('UBOOT_ENV_SUFFIX', 'scr', 'u-boot-mkimage-native', '', d)}"
-DEPENDS += "${@ 'u-boot-mkenvimage-native' if bb.utils.to_boolean(d.getVar('UBOOT_INITIAL_ENV_BINARY')) else ''}"
+DEPENDS += "${@ 'u-boot-mkenvimage-native' if d.getBool('UBOOT_INITIAL_ENV_BINARY') else ''}"
 
 inherit uboot-config uboot-extlinux-config uboot-sign deploy python3native
 
@@ -98,7 +98,7 @@ uboot_compile_config () {
     if [ -n "${UBOOT_INITIAL_ENV}" ]; then
         oe_runmake -C ${S} O=${B}/${builddir} u-boot-initial-env
         cp ${B}/${builddir}/u-boot-initial-env ${B}/${builddir}/u-boot-initial-env-${type}
-        if [ "${UBOOT_INITIAL_ENV_BINARY}" = "1" ] ; then
+        if [ "${@d.getBool('UBOOT_INITIAL_ENV_BINARY')}" = "True" ] ; then
             uboot_compile_initial_env_binary
             cp ${B}/${builddir}/u-boot-initial-env.bin ${B}/${builddir}/u-boot-initial-env-${type}.bin
         fi
@@ -121,7 +121,7 @@ uboot_compile () {
     # Generate the uboot-initial-env
     if [ -n "${UBOOT_INITIAL_ENV}" ]; then
         oe_runmake -C ${S} O=${B} u-boot-initial-env
-        if [ "${UBOOT_INITIAL_ENV_BINARY}" = "1" ] ; then
+        if [ "${@d.getBool('UBOOT_INITIAL_ENV_BINARY')}" = "True" ] ; then
             uboot_compile_initial_env_binary
         fi
     fi
@@ -129,7 +129,7 @@ uboot_compile () {
 
 uboot_compile_initial_env_binary() {
     redund=""
-    if [ "${UBOOT_INITIAL_ENV_BINARY_REDUND}" = "1" ] ; then
+    if [ "${@d.getBool('UBOOT_INITIAL_ENV_BINARY_REDUND')}" = "True" ] ; then
         redund="-r"
     fi
     uboot-mkenvimage -s ${UBOOT_INITIAL_ENV_BINARY_SIZE} ${redund} -o ${B}/${builddir}/u-boot-initial-env.bin ${B}/${builddir}/u-boot-initial-env
@@ -455,13 +455,13 @@ uboot_deploy_config () {
     # Deploy the uboot-initial-env
     if [ -n "${UBOOT_INITIAL_ENV}" ]; then
         install -D -m 644 ${B}/${builddir}/u-boot-initial-env-${type} ${DEPLOYDIR}/${UBOOT_INITIAL_ENV}-${MACHINE}-${type}-${UBOOT_VERSION}
-        if [ "${UBOOT_INITIAL_ENV_BINARY}" = "1" ]; then
+        if [ "${@d.getBool('UBOOT_INITIAL_ENV_BINARY')}" = "True" ]; then
             install -D -m 644 ${B}/${builddir}/u-boot-initial-env-${type}.bin ${DEPLOYDIR}/${UBOOT_INITIAL_ENV}-${MACHINE}-${type}-${UBOOT_VERSION}.bin
         fi
         cd ${DEPLOYDIR}
         ln -sf ${UBOOT_INITIAL_ENV}-${MACHINE}-${type}-${UBOOT_VERSION} ${UBOOT_INITIAL_ENV}-${MACHINE}-${type}
         ln -sf ${UBOOT_INITIAL_ENV}-${MACHINE}-${type}-${UBOOT_VERSION} ${UBOOT_INITIAL_ENV}-${type}
-        if [ "${UBOOT_INITIAL_ENV_BINARY}" = "1" ]; then
+        if [ "${@d.getBool('UBOOT_INITIAL_ENV_BINARY')}" = "True" ]; then
             ln -sf ${UBOOT_INITIAL_ENV}-${MACHINE}-${type}-${UBOOT_VERSION}.bin ${UBOOT_INITIAL_ENV}-${MACHINE}-${type}.bin
             ln -sf ${UBOOT_INITIAL_ENV}-${MACHINE}-${type}-${UBOOT_VERSION}.bin ${UBOOT_INITIAL_ENV}-${type}.bin
         fi
@@ -479,13 +479,13 @@ uboot_deploy () {
     # Deploy the uboot-initial-env
     if [ -n "${UBOOT_INITIAL_ENV}" ]; then
         install -D -m 644 ${B}/u-boot-initial-env ${DEPLOYDIR}/${UBOOT_INITIAL_ENV}-${MACHINE}-${UBOOT_VERSION}
-        if [ "${UBOOT_INITIAL_ENV_BINARY}" = "1" ]; then
+        if [ "${@d.getBool('UBOOT_INITIAL_ENV_BINARY')}" = "True" ]; then
             install -D -m 644 ${B}/u-boot-initial-env.bin ${DEPLOYDIR}/${UBOOT_INITIAL_ENV}-${MACHINE}-${UBOOT_VERSION}.bin
         fi
         cd ${DEPLOYDIR}
         ln -sf ${UBOOT_INITIAL_ENV}-${MACHINE}-${UBOOT_VERSION} ${UBOOT_INITIAL_ENV}-${MACHINE}
         ln -sf ${UBOOT_INITIAL_ENV}-${MACHINE}-${UBOOT_VERSION} ${UBOOT_INITIAL_ENV}
-        if [ "${UBOOT_INITIAL_ENV_BINARY}" = "1" ]; then
+        if [ "${@d.getBool('UBOOT_INITIAL_ENV_BINARY')}" = "True" ]; then
             ln -sf ${UBOOT_INITIAL_ENV}-${MACHINE}-${UBOOT_VERSION}.bin ${UBOOT_INITIAL_ENV}-${MACHINE}.bin
             ln -sf ${UBOOT_INITIAL_ENV}-${MACHINE}-${UBOOT_VERSION}.bin ${UBOOT_INITIAL_ENV}.bin
         fi
