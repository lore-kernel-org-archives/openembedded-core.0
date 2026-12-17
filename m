Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.17460.1797501335925019709
 for <openembedded-core@lists.openembedded.org>;
 Thu, 17 Dec 2026 01:55:36 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@sifive.com header.s=google header.b=TGgDKlp2;
 spf=pass (domain: sifive.com, ip: 74.125.82.171, mailfrom: nylon.chen@sifive.com)
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38a456f1491so1433219eec.1
        for <openembedded-core@lists.openembedded.org>; Thu, 17 Dec 2026 01:55:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sifive.com; s=google; t=1797501335; x=1798106135; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3Q+7nkGGc0ZDpAR+0QrwkeLqZdggPpPelMprCno1cQQ=;
        b=TGgDKlp2UawsMgxuWm+XshkI9nVla3L/oiOPXQFCiqrQg3yINFk0U/fV4+/9UqSVRo
         F5hxbq/XkS6SsLYAO7MqPa9mUq6Q1OEUO8QMXbCNTe6vvfoFbIC5qMoZnbzYjKrvImez
         n0zHtmiTSyleBNc0J+B2I65oxU2lw1IBn9DECelB/lqwR+PStbQKWSwObHRcK4lTMpnv
         bAm0IlnaHjEayERO3bebbvWr1CJBzBKJbARUFmjmSil4FwPxfWLST65p6+5e/uUPzQ7x
         of0GVKyVsOPfcnfmTudB3Uus7koggUdSMrFQFTQ1a1iXMGEXoQbbTz0vzGFHp49jAQVN
         MQlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797501335; x=1798106135;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3Q+7nkGGc0ZDpAR+0QrwkeLqZdggPpPelMprCno1cQQ=;
        b=EOIWc347th2X1G1NwzauqrnEkseA4C7Nodbf8U9jmszVA/iicy8DO7rgHKwzpCTatH
         fEf6GOEE5hiGIJi8y5WbDzmiV1QerQwmnxXssr72bI57QoxcWxh60xMarsb9pyxX1lO0
         IXykcrTaCqYkRe4iEyttXBK9mvWPtcxKsj9VJ6kG2RIxb6ZlvR5L5Y4OZL2Cql4NW0V/
         HdlgahgaZPc2M5UprOl7T/IXIKfnvu1X8jPRMwyTaHjasPsu1t5Kz3hhkKZsxz+LlTWp
         L4wOF26XxrWFVdMXn2E6ST3mbMDPWH398aQM0lSG17PO368vQXZCFcoQQJWEFWDe1feu
         eOoA==
X-Gm-Message-State: AB4q+uEXgjUr4NF8VLo7hU+ELfzH+4gfY/bByRw3nbkInlRkJc8b4vTk
	CyPTXPMvE+shZKA7MlPqacgB9h4xY/71xNjVCUmAvXR76sB2vQ3kvKM5jirFn99dNe7SrkhzN4P
	o5m3dMuEfOeECm5eWMqXJa/Rc2xiolf+m1OfDp2zyVrzeiogZ0hjcud/kfWcsNCIzKhM45sGDA9
	X5yQVbKf6oSOFRfk3EWut+CHY8fozgidoGLtJvs8z71za8cYYQOoAdpbB15B8kIJ+Wygs=
X-Gm-Gg: AZFdTZclZHTYtpq8plCiRKG0KT/X/4QXBc1WuahcliA01iW8R7l1etD7PVVw57QTLWT
	6hn46H/YmUqExeIsDfzTK2802GvbeKSg3xXOm8QTAp4YCi36ZAbG2RriZKq5E7edeuKJZbKXJBS
	dBWQyhKMqK92/k5gvzOll96pzp7/60d5nE5nbfZqaiBhk36gSKpNxu2I/+j9vC1qvCYEvUvZC42
	9GI0280WJW3/ePkWsoTwgxAqTrxsQFgNzqleKDnYIz0iC1kP/e+tzz2M5ocX78aM8IWbduljvkM
	4KaTzwZfjmQ2/JjJ0NEK6+VdGN0E4WdnjFMTs31rGKFpgjpIwNO2S+hsg5ntKHMd1aI11MOIUJy
	NA76FkWRFBMzy7LatfKqqoFwZ9AvR+SoBhFnWCcSVSdK6EbfrZlkgT4TTNSpgP0ZkeJFu5e5ubz
	sAO0KnSXz5xeb6aUiQZn/oXyUfdkyvBcwilLlcJgfQbxiCjTY25PxQVNUzsKbjAVkdpPSxLbucN
	QueKGxRgIFwck2L6GwcS+63kmwZ2/DirFZXDC9KZ7V8JfuiNbn5xG/HXHzF5M45xtleKiXFfNuV
	a8bKh9mcBZlRCUUeTA36iotO1FW0PxXE/s/aTjZmlmh2H518K5lCP1rzYp4ROtoao8e7Tcvfp9n
	+GXut0E3543XK
X-Received: by 2002:a05:7301:9f0a:b0:38a:59bd:592d with SMTP id 5a478bee46e88-38a71e52a83mr1882726eec.0.1797501335048;
        Thu, 17 Dec 2026 01:55:35 -0800 (PST)
Return-Path: <nylon.chen@sifive.com>
Received: from sw07.internal.sifive.com ([4.53.31.132])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a51211590sm13406683eec.19.2026.12.17.01.55.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 01:55:34 -0800 (PST)
From: "Nylon Chen" <nylon.chen@sifive.com>
To: openembedded-core@lists.openembedded.org
Cc: thomas.perrot@bootlin.com,
	ross.burton@arm.com,
	raj.khem@gmail.com,
	quaresma.jose@gmail.com,
	meta-arm@lists.yoctoproject.org,
	peter.lin@sifive.com,
	nylon.chen@sifive.com,
	zong.li@sifive.com,
	greentime.hu@sifive.com,
	michelangelo.desimone@sifive.com
Subject: [RFC PATCH 2/4] optee-client: add recipe for OP-TEE Client API
Date: Thu, 17 Dec 2026 01:55:09 -0800
Message-ID: <20261217095511.909837-3-nylon.chen@sifive.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261217095511.909837-1-nylon.chen@sifive.com>
References: <20261217095511.909837-1-nylon.chen@sifive.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 17 Dec 2026 09:59:50 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253174
Content-Type: text/plain; charset="utf-8"

Move the generic optee-client recipe out of meta-arm. It has no
Arm-specific logic: it builds the normal-world tee-supplicant and
libteec against the host toolchain, so it works unmodified on any
architecture, including RISC-V.

Pinned to upstream release 4.11.0; SRCREV verified against the
upstream 4.11.0 git tag.

Tested by building optee-client for MACHINE=qemuarm64 and
MACHINE=qemuriscv64.

AI-Generated: Claude Code, Claude Sonnet 5.5
Signed-off-by: Nylon Chen <nylon.chen@sifive.com>
---
 meta/conf/distro/include/maintainers.inc      |  1 +
 meta/recipes-security/optee/optee-client.inc  | 61 +++++++++++++++++++
 .../optee/optee-client/tee-supplicant.sh      | 46 ++++++++++++++
 .../optee/optee-client_4.11.0.bb              |  4 ++
 4 files changed, 112 insertions(+)
 create mode 100644 meta/recipes-security/optee/optee-client.inc
 create mode 100644 meta/recipes-security/optee/optee-client/tee-supplicant.sh
 create mode 100644 meta/recipes-security/optee/optee-client_4.11.0.bb

diff --git a/meta/conf/distro/include/maintainers.inc b/meta/conf/distro/include/maintainers.inc
index 03e3afc1c2..093990b1fe 100644
--- a/meta/conf/distro/include/maintainers.inc
+++ b/meta/conf/distro/include/maintainers.inc
@@ -583,6 +583,7 @@ RECIPE_MAINTAINER:pn-opkg = "Alex Stewart <alex.stewart@ni.com>"
 RECIPE_MAINTAINER:pn-opkg-arch-config = "Alex Stewart <alex.stewart@ni.com>"
 RECIPE_MAINTAINER:pn-opkg-keyrings = "Alex Stewart <alex.stewart@ni.com>"
 RECIPE_MAINTAINER:pn-opkg-utils = "Alex Stewart <alex.stewart@ni.com>"
+RECIPE_MAINTAINER:pn-optee-client = "Unassigned <unassigned@yoctoproject.org>"
 RECIPE_MAINTAINER:pn-optee-os = "Unassigned <unassigned@yoctoproject.org>"
 RECIPE_MAINTAINER:pn-optee-os-tadevkit = "Unassigned <unassigned@yoctoproject.org>"
 RECIPE_MAINTAINER:pn-orc = "Unassigned <unassigned@yoctoproject.org>"
diff --git a/meta/recipes-security/optee/optee-client.inc b/meta/recipes-security/optee/optee-client.inc
new file mode 100644
index 0000000000..343d573a9d
--- /dev/null
+++ b/meta/recipes-security/optee/optee-client.inc
@@ -0,0 +1,61 @@
+SUMMARY = "OP-TEE Client API"
+DESCRIPTION = "Open Portable Trusted Execution Environment - Normal World Client side of the TEE"
+HOMEPAGE = "https://www.op-tee.org/"
+
+LICENSE = "BSD-2-Clause"
+LIC_FILES_CHKSUM = "file://LICENSE;md5=69663ab153298557a59c67a60a743e5b"
+
+inherit systemd update-rc.d cmake useradd pkgconfig
+
+DEPENDS += "util-linux"
+EXTRA_OEMAKE += "PKG_CONFIG=pkg-config"
+
+FILESEXTRAPATHS:prepend := "${THISDIR}/optee-client:"
+SRC_URI = " \
+    git://github.com/OP-TEE/optee_client.git;branch=master;protocol=https \
+    file://tee-supplicant.sh \
+"
+
+UPSTREAM_CHECK_GITTAGREGEX = "^(?P<pver>\d+(\.\d+)+)$"
+
+EXTRA_OECMAKE = " \
+    -DBUILD_SHARED_LIBS=ON \
+    -DCFG_USE_PKGCONFIG=ON \
+"
+
+# libts uses /dev/tee devices too. Add a common variable to allow configuring the same group.
+TEE_GROUP_NAME ?= "tee"
+
+EXTRA_OECMAKE += " -DCFG_ENABLE_SYSTEMD=On -DSYSTEMD_UNIT_DIR=${systemd_system_unitdir}/"
+EXTRA_OECMAKE += " -DCFG_ENABLE_UDEV=On -DUDEV_UDEV_DIR=${nonarch_base_libdir}/udev/rules.d/"
+EXTRA_OECMAKE += " -DCFG_TEE_GROUP=${TEE_GROUP_NAME} -DCFG_TEEPRIV_GROUP=teepriv"
+
+EXTRA_OECMAKE:append:toolchain-clang = " -DCFG_WERROR=0"
+
+do_install:append() {
+    if ${@bb.utils.contains('DISTRO_FEATURES', 'sysvinit', 'true', 'false', d)}; then
+        install -D -p -m0755 ${UNPACKDIR}/tee-supplicant.sh ${D}${sysconfdir}/init.d/tee-supplicant
+        sed -i -e s:@sysconfdir@:${sysconfdir}:g \
+               -e s:@sbindir@:${sbindir}:g \
+               -e s:@supluser@:teesuppl:g \
+               -e s:@suplgroup@:teesuppl:g \
+                  ${D}${sysconfdir}/init.d/tee-supplicant
+    fi
+    install -o teesuppl -g teesuppl -m 0700 -d ${D}${localstatedir}/lib/tee
+}
+
+SYSTEMD_SERVICE:${PN} = "tee-supplicant@.service"
+
+INITSCRIPT_PACKAGES = "${PN}"
+INITSCRIPT_NAME:${PN} = "tee-supplicant"
+INITSCRIPT_PARAMS:${PN} = "start 10 1 2 3 4 5 . stop 90 0 6 ."
+
+FILES:${PN} += "${nonarch_base_libdir}/udev/rules.d/"
+
+# Users and groups:
+# TEE_GROUP_NAME group to access /dev/tee*
+# teepriv group to acess /dev/teepriv*, only tee-supplicant
+# teesuppl user and group teesuppl to run tee-supplicant
+USERADD_PACKAGES = "${PN}"
+GROUPADD_PARAM:${PN} = "--system ${TEE_GROUP_NAME}; --system teepriv; --system teesuppl"
+USERADD_PARAM:${PN} = "--system -g teesuppl --groups teepriv --home-dir ${localstatedir}/lib/tee -M --shell /sbin/nologin teesuppl;"
diff --git a/meta/recipes-security/optee/optee-client/tee-supplicant.sh b/meta/recipes-security/optee/optee-client/tee-supplicant.sh
new file mode 100644
index 0000000000..12e8177068
--- /dev/null
+++ b/meta/recipes-security/optee/optee-client/tee-supplicant.sh
@@ -0,0 +1,46 @@
+#!/bin/sh
+
+# Source function library
+. /etc/init.d/functions
+
+NAME=tee-supplicant
+PATH=/sbin:/bin:/usr/sbin:/usr/bin
+DESC="OP-TEE Supplicant"
+
+DAEMON=@sbindir@/$NAME
+
+test -f $DAEMON || exit 0
+
+test -f @sysconfdir@/default/$NAME && . @sysconfdir@/default/$NAME
+test -f @sysconfdir@/default/rcS && . @sysconfdir@/default/rcS
+
+SSD_OPTIONS="-c @supluser@:@suplgroup@ --oknodo --quiet --exec $DAEMON -- -d $OPTARGS"
+
+set -e
+
+case $1 in
+    start)
+	    echo -n "Starting $DESC: "
+	    start-stop-daemon --start $SSD_OPTIONS
+        echo "${DAEMON##*/}."
+        ;;
+    stop)
+	    echo -n "Stopping $DESC: "
+	    start-stop-daemon --stop $SSD_OPTIONS
+        echo "${DAEMON##*/}."
+        ;;
+    restart|force-reload)
+	    $0 stop
+	    sleep 1
+	    $0 start
+        ;;
+    status)
+        status ${DAEMON} || exit $?
+        ;;
+    *)
+        echo "Usage: $0 {start|stop|restart|force-reload|status}" >&2
+        exit 1
+        ;;
+esac
+
+exit 0
diff --git a/meta/recipes-security/optee/optee-client_4.11.0.bb b/meta/recipes-security/optee/optee-client_4.11.0.bb
new file mode 100644
index 0000000000..026ac6bc86
--- /dev/null
+++ b/meta/recipes-security/optee/optee-client_4.11.0.bb
@@ -0,0 +1,4 @@
+require recipes-security/optee/optee-client.inc
+
+# v4.11.0
+SRCREV = "da81fb7b30781029bc9d4acfddc7c60b08deb1f3"
-- 
2.43.7

