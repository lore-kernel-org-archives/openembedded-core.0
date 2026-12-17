Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.17461.1797501337348195750
 for <openembedded-core@lists.openembedded.org>;
 Thu, 17 Dec 2026 01:55:37 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@sifive.com header.s=google header.b=fc1m2YKg;
 spf=pass (domain: sifive.com, ip: 74.125.82.173, mailfrom: nylon.chen@sifive.com)
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38a2a394335so675564eec.1
        for <openembedded-core@lists.openembedded.org>; Thu, 17 Dec 2026 01:55:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sifive.com; s=google; t=1797501337; x=1798106137; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CHBjvFU0Ltt+WcSk9WawB6jHdoJiqw0wKbGbo5MSomQ=;
        b=fc1m2YKgJI7tIO0qrwucL9Pdw1xalZdohkep4AU2u+/Eq8HQIZzo6cP9Av+c92Nxa5
         l+zhRXCSQpmJOdEc1XimOflfFHN/vqfvVWNYcNwSV2Pdc7RsSetQm2QPJWZoeoEjM9s8
         pMWH0FqFKBd+a9R6Z/ebg2OoQCQn0QrLhmu4h02UT+oeBRKlnv9WztcdikzY7YL0r5s+
         xZljL63qd3BuBV+MzzKCyOokUchFBaRjnTkN52ktmfyvJI/wm3sT6NmybGFPmG7h01Cl
         Zkilro3iUm+8b190sKjIG2ki7G1cGw+r3bC3sbBfYaN1eJLk0OlAEB5NM/9kNSpbXs8X
         jzTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797501337; x=1798106137;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CHBjvFU0Ltt+WcSk9WawB6jHdoJiqw0wKbGbo5MSomQ=;
        b=1V33yXv0UFfFgq0JCzaT54Q0AIB5K9XJ7Aq8XVFlh5Pm+HUvute2OJPldygpWbLJUf
         62Wh6TVvRT5YRSBi0uXJ92Nw6lGVQDflzn1XT+sy/6Rj33BZbZb9Rts4Hn1NI5xs9SOs
         sznvhlA1uh7AhqQzlzhGPWma0QW05MCIRozL/uP7JPsDWTBFxbeZNqqKuUbgTX7/Kf/1
         8gOfcpRQ81tlTIcGAASTmuvPnOvd/jF9tUKl53lijUFn/J09Ug85TvKOFotFNj+1wOKZ
         FEnudjkqt76+L3DbQti+djAUHg5wNprJqRKnpjqHY0L0yaXjFewQhiy6S8+L3k4ASCJ8
         V7vA==
X-Gm-Message-State: AB4q+uGQj1Uf86Y04F2CGA2m/L3Z4IDg5+zF8QCO9ZyV3JpdW47zBfcO
	qE84cE0IYBxx0h3seh0RAPpWGRQUh5eFnW1NKacOjAQjs0K9uli5gLdRTNc1RRGmNTCBFYtBuEB
	CGi4C9gSPu+LS46xAJby6yPgP9ySG8ZDALVIaF57OGInc4ilKpG1LCvNZeeB9i2VUJ36WFclRur
	so2oGlT7Dd5SoJWtScMcfIHfOOKRsPN9zW3sh7R1Cps3QGfk+bROv4cLjt8dCPhui3qXo=
X-Gm-Gg: AZFdTZeBAmn8KtbIesjKNvdCDu4Ch+XRyohBARLmpU+UGFXedf2inyWOdFPwbU10T0v
	gRhDUpf+y9bf6Dx0YDBQaj+P+QwSp0HpNXggPuaJn8AYwwYmGCShuXVpfTTIrb/e3EDH4kM9aHN
	ZuITTq3aI7MY7Xk32FOgo5VHecOAXXpAJgeF3A3xdEbHsd3sCsRjuillT/ZzKZLTCSijRqV22N7
	X5/3cv8GEeAh1Yb8STv3WVIUWg/7klGYJ5fLdrc4C/Fp+ypuEaRUPNHgse2JKvVF3zcmeEU6cIW
	Ca8qR6YnCOoTmytajVOqusGVAduYWTS9szCZhQGZVjDQRoVQ9Mner2CwLSPKlRhuHpHwavzVPEY
	AQbUfoi+czp2oLkZjrDo3AjgQOIF6+SPW+7FNeeIcKOex8w6l9d/CHWR+j8mF8WqxoREq17F4OA
	XiONjex446az5s36DxTTGq60YXiXRUsstz2JH0iuSW/k5+DQea1B3heO3uno/shQB32H+l7whEn
	h8OuRl0iOBZyNWQ2MjB3KrRs01D3ZlJOufR8GUqAhTov3eWJJDhhkFia4jpl0onALPQ12foYbK1
	nUVg+416kkPL38fdwP/oP2snlMqs9HbZHtb3od29cemdwgRYKGAINCwxDXVW0LjUJbM=
X-Received: by 2002:a05:7300:df02:b0:38a:500b:e0a7 with SMTP id 5a478bee46e88-38a72585177mr1772934eec.9.1797501336597;
        Thu, 17 Dec 2026 01:55:36 -0800 (PST)
Return-Path: <nylon.chen@sifive.com>
Received: from sw07.internal.sifive.com ([4.53.31.132])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a51211590sm13406683eec.19.2026.12.17.01.55.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 01:55:36 -0800 (PST)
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
Subject: [RFC PATCH 4/4] optee-examples: add recipe for OP-TEE sample applications
Date: Thu, 17 Dec 2026 01:55:11 -0800
Message-ID: <20261217095511.909837-5-nylon.chen@sifive.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261217095511.909837-1-nylon.chen@sifive.com>
References: <20261217095511.909837-1-nylon.chen@sifive.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 17 Dec 2026 10:00:00 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253176
Content-Type: text/plain; charset="utf-8"

Move the generic optee-examples recipe out of meta-arm. Like
optee-client, it has no Arm-specific logic and depends only on
optee-client and optee-os-tadevkit, so it builds unmodified on
RISC-V.

Pinned to upstream release 4.11.0; SRCREV verified against the
upstream 4.11.0 git tag.

Tested by building optee-examples for MACHINE=qemuarm64 and
MACHINE=qemuriscv64.

AI-Generated: Claude Code, Claude Sonnet 5.5
Signed-off-by: Nylon Chen <nylon.chen@sifive.com>
---
 meta/conf/distro/include/maintainers.inc      |  1 +
 .../recipes-security/optee/optee-examples.inc | 43 +++++++++++++++++++
 .../optee/optee-examples_4.11.0.bb            |  4 ++
 3 files changed, 48 insertions(+)
 create mode 100644 meta/recipes-security/optee/optee-examples.inc
 create mode 100644 meta/recipes-security/optee/optee-examples_4.11.0.bb

diff --git a/meta/conf/distro/include/maintainers.inc b/meta/conf/distro/include/maintainers.inc
index f98db5b3fc..ce560caf9e 100644
--- a/meta/conf/distro/include/maintainers.inc
+++ b/meta/conf/distro/include/maintainers.inc
@@ -584,6 +584,7 @@ RECIPE_MAINTAINER:pn-opkg-arch-config = "Alex Stewart <alex.stewart@ni.com>"
 RECIPE_MAINTAINER:pn-opkg-keyrings = "Alex Stewart <alex.stewart@ni.com>"
 RECIPE_MAINTAINER:pn-opkg-utils = "Alex Stewart <alex.stewart@ni.com>"
 RECIPE_MAINTAINER:pn-optee-client = "Unassigned <unassigned@yoctoproject.org>"
+RECIPE_MAINTAINER:pn-optee-examples = "Unassigned <unassigned@yoctoproject.org>"
 RECIPE_MAINTAINER:pn-optee-os = "Unassigned <unassigned@yoctoproject.org>"
 RECIPE_MAINTAINER:pn-optee-os-tadevkit = "Unassigned <unassigned@yoctoproject.org>"
 RECIPE_MAINTAINER:pn-optee-test = "Unassigned <unassigned@yoctoproject.org>"
diff --git a/meta/recipes-security/optee/optee-examples.inc b/meta/recipes-security/optee/optee-examples.inc
new file mode 100644
index 0000000000..b874127fee
--- /dev/null
+++ b/meta/recipes-security/optee/optee-examples.inc
@@ -0,0 +1,43 @@
+SUMMARY = "OP-TEE examples"
+DESCRIPTION = "Open Portable Trusted Execution Environment - Sample Applications"
+HOMEPAGE = "https://github.com/linaro-swg/optee_examples"
+
+LICENSE = "BSD-2-Clause"
+LIC_FILES_CHKSUM = "file://LICENSE;md5=cd95ab417e23b94f381dafc453d70c30"
+
+DEPENDS = "optee-client optee-os-tadevkit python3-cryptography-native"
+
+inherit python3native
+
+require optee.inc
+
+SRC_URI = "git://github.com/linaro-swg/optee_examples.git;protocol=https;${OPTEE_SRC_URI_BRANCH_OR_TAG} \
+           "
+
+EXTRA_OEMAKE = "TA_DEV_KIT_DIR=${TA_DEV_KIT_DIR} \
+                 CROSS_COMPILE=${HOST_PREFIX} \
+                 OUTPUT_DIR=${B} \
+               "
+
+B = "${WORKDIR}/build"
+
+do_compile() {
+    oe_runmake -C ${S}
+}
+do_compile[cleandirs] = "${B}"
+
+do_install () {
+    mkdir -p ${D}${nonarch_base_libdir}/optee_armtz
+    mkdir -p ${D}${bindir}
+    mkdir -p ${D}${libdir}/tee-supplicant/plugins
+    install -D -p -m0755 ${B}/ca/* ${D}${bindir}
+    install -D -p -m0444 ${B}/ta/* ${D}${nonarch_base_libdir}/optee_armtz
+    install -D -p -m0444 ${B}/plugins/* ${D}${libdir}/tee-supplicant/plugins
+}
+
+FILES:${PN} += "${nonarch_base_libdir}/optee_armtz/ \
+                ${libdir}/tee-supplicant/plugins/ \
+               "
+
+# Imports machine specific configs from staging to build
+PACKAGE_ARCH = "${MACHINE_ARCH}"
diff --git a/meta/recipes-security/optee/optee-examples_4.11.0.bb b/meta/recipes-security/optee/optee-examples_4.11.0.bb
new file mode 100644
index 0000000000..96b1425f40
--- /dev/null
+++ b/meta/recipes-security/optee/optee-examples_4.11.0.bb
@@ -0,0 +1,4 @@
+require recipes-security/optee/optee-examples.inc
+
+# v4.11.0
+SRCREV = "71e8f3f320eef46a9369700bf30b91d67427d535"
-- 
2.43.7

