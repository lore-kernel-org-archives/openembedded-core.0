Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.63116.1797898948623370502
 for <openembedded-core@lists.openembedded.org>;
 Mon, 21 Dec 2026 16:22:28 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=OMhdxx1W;
 spf=pass (domain: smile.fr, ip: 209.85.128.51, mailfrom: yoann.congal@smile.fr)
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bdc862b885so2703295e9.2
        for <openembedded-core@lists.openembedded.org>; Mon, 21 Dec 2026 16:22:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1797898947; x=1798503747; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=SfXiAu9oRPljXdLhquv4zT+qimUkSxhszGhrBXmyAwc=;
        b=OMhdxx1W3L5U/hdOPcycqTHrjQ+5dagvwXBs6i+Vw3fP/serk2kvn9gjQbjkbtafB9
         wGrsq4R9jWEgVW3eQS7BRxgHTkstRUAH4yJTjtjJzd5GnSqwWA6gIOYdnplOm85xmNmz
         gP0esEVVAhiZGwZWhFkiB2orXDCnpp3zRFzLca4pt6LzNHrvIn8RDYp4zUtjyerMjhGD
         qhm4nDMUT/wwEcclj7Y6A9SbqsgEJjSjws5xR+ArXUlp3G/mz2HW1DHn5JOz10Vscm5H
         7y+xr8i0VeiYhGB4syZsQICHZ94LHQse1tKLYBEApGfCZVRF0ItT2SzWfkHaL62u2RII
         admw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797898947; x=1798503747;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=SfXiAu9oRPljXdLhquv4zT+qimUkSxhszGhrBXmyAwc=;
        b=qleFtX7DnurK+811UOFmUhHcOtZrjUFQxdqyYz5Z2ZLVzoIPMQXE6SYoSYoX7qtuHj
         RXtBiiP0PGKVKb5fEc6t+Yk6a061sU5ozR2UTImN5OkFA8IBu8lqd6p58hVdnLbb5tv1
         +dzsjmwvYm8L9gL1Kt0CYSUyDQapU87fJb0ZlBVW8EnKFJnyGLY8Zhde54y0FXTt4m82
         UDRI0esPfGPsYG2qOLb5ewYVAniHSyA7fgsb8sJB2ArrBP2gLh2zHTP4AlxzJmIB8l3v
         Dp9XBmm1DovZod90KJY7bmA5Rn/f2qThUS7BrTWBW5kfS3ptCIIJeCOOwO0na6T9Nz5S
         eL8g==
X-Gm-Message-State: AB4q+uG32QZC9fmxGNYXvwrXaiK1X2YYYiJ4rwY9hdiNELqAR8rInoO4
	wTUeCDBz4LvlZlf/gQfYiGGABPkNjVhzFauGxarZm44ADwgW/v6oVDWtqpE+lY5Gt1qXTEJc7ny
	yz7KPRZQ=
X-Gm-Gg: AZFdTZfxSXdbzoDqB5Gjngla/6zurmTa4W7S/SMOf3RqxV644QzhOr4nN7Osdx3Apd8
	lKlOmea2J/x6EUBOV507XfVSruXsf6VgCx3vLm7AO4HPlz0PVNQYISxOUzRukuoIE9dXAxhc3z+
	S0aB96bDfQ/SQJF2Erf6M5pk9Jc7XgvSpFCAkadTY73xtbSjl7sLomlxyZZ/BcCl2jNDmV+ek0n
	1x1yRH9JUfNlRc7KaSQngCuSMM083cQY3H07b/MlNykTSGr8nemx6H0A5zUXc3BhmzjCzIcJpCt
	6nqLhHDE+cq+q1HWyLE+f3aHd7QdbShLLjerJG9WIYwTiIr/iFwolHnqM1XQhTqcrPUm2m86/ly
	pEDjx+lv/gr9L2l1g67ULeaNBwrK4VYyIUzhbW1iDHTct3irlrQO5/hBZlqJoGl642+9il9fWUS
	U/GqbMwpblBjfPnG1tFhihhmiu5E02F9IecgOF7EZ3FApjoGRW+m0GOslEHoBNFq7c6uqulBg0I
	TI7PNRu7O4PB8bbOayqcc7nyvHWcylMO8xuxmEPzWlZdsXAilrxiUEcG7JbQom2+WKy/xCtEVCV
	YFlzMcGvPb3wHpOkD5j3ifIqTtv/VQ1UUkHR+92GgM+PIfN52RRQx+KJq/i9ymzil5v/bhGSLvo
	r3aFRSXvU1Xq30ZTOszPRTqbPgeNhBcKb4T1NAThYW+edyLrb9Q==
X-Received: by 2002:a05:600c:8b74:b0:4bc:549a:d53 with SMTP id 5b1f17b1804b1-4bdcf8958e3mr6110425e9.5.1797898946977;
        Mon, 21 Dec 2026 16:22:26 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from FRSMI25-LASER.home (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda46c0163sm196721285e9.3.2026.12.21.16.22.26
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 16:22:26 -0800 (PST)
From: Yoann Congal <yoann.congal@smile.fr>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][blacksail 04/34] linux-yocto/6.18: riscv: add zawrs, zicboz fragments
Date: Tue, 22 Dec 2026 01:21:36 +0100
Message-ID: <8c97ede2f4f917bf155c5e947765640c54d4942f.1797898656.git.yoann.congal@smile.fr>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1797898656.git.yoann.congal@smile.fr>
References: <cover.1797898656.git.yoann.congal@smile.fr>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 22 Dec 2026 00:22:32 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253507
Content-Type: text/plain; charset="utf-8"

From: Bruce Ashfield <bruce.ashfield@gmail.com>

Integrating the following commit(s) to linux-yocto/.:

1/2 [
    Author: Trevor Gamblin
    Email: tgamblin@baylibre.com
    Subject: arch/riscv/tunes: add zawrs
    Date: Fri, 11 Dec 2026 11:47:19 -0500

    zawrs adds wait-on-reservation-set instructions[1]. It has a config
    option in the kernel, but we currently list it in riscv-isa-clear.cfg
    without a corresponding line in KERNEL_FEATURES_RISCV. Add the config
    fragment so we can add it there and enable it when a tune supporting it
    is selected.

    [1]: https://docs.riscv.org/reference/isa/v20260120/unpriv/zawrs.html

    Signed-off-by: Trevor Gamblin <tgamblin@baylibre.com>
    Signed-off-by: Bruce Ashfield <bruce.ashfield@gmail.com>
]

2/2 [
    Author: Trevor Gamblin
    Email: tgamblin@baylibre.com
    Subject: arch/riscv/tunes: add zicboz
    Date: Fri, 11 Dec 2026 11:47:20 -0500

    zicboz is one of RISC-V's cache management operation (CMO)
    extensions[1]. It has a config option in the kernel, but we currently
    list it in riscv-isa-clear.cfg without a corresponding line in
    KERNEL_FEATURES_RISCV. Add the config fragment for it so we can list it
    there and enable it when a tune supporting it is selected.

    [1]: https://docs.riscv.org/reference/isa/v20260120/unpriv/cmo.html

    Signed-off-by: Trevor Gamblin <tgamblin@baylibre.com>
    Signed-off-by: Bruce Ashfield <bruce.ashfield@gmail.com>
]

Signed-off-by: Bruce Ashfield <bruce.ashfield@gmail.com>
Signed-off-by: Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
(cherry picked from commit 68744f340b597a804d4f1e6b097e895e0a8d6922)
Signed-off-by: Yoann Congal <yoann.congal@smile.fr>
---
 meta/recipes-kernel/linux/linux-yocto-rt_6.18.bb   | 2 +-
 meta/recipes-kernel/linux/linux-yocto-tiny_6.18.bb | 2 +-
 meta/recipes-kernel/linux/linux-yocto_6.18.bb      | 2 +-
 3 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/meta/recipes-kernel/linux/linux-yocto-rt_6.18.bb b/meta/recipes-kernel/linux/linux-yocto-rt_6.18.bb
index c913940ac38..d6bbdc0d207 100644
--- a/meta/recipes-kernel/linux/linux-yocto-rt_6.18.bb
+++ b/meta/recipes-kernel/linux/linux-yocto-rt_6.18.bb
@@ -16,7 +16,7 @@ python () {
 }
 
 SRCREV_machine ?= "033151ce313abe9b673cd2f4ada61bbf966e18e5"
-SRCREV_meta ?= "b543d50d558c92a177e8c018d284711690a49d5a"
+SRCREV_meta ?= "bbda19d909ac810a365395ea83dd8ddef75a5e04"
 
 SRC_URI = "git://git.yoctoproject.org/linux-yocto.git;branch=${KBRANCH};name=machine;protocol=https \
            git://git.yoctoproject.org/yocto-kernel-cache;type=kmeta;name=meta;branch=yocto-6.18;destsuffix=${KMETA};protocol=https"
diff --git a/meta/recipes-kernel/linux/linux-yocto-tiny_6.18.bb b/meta/recipes-kernel/linux/linux-yocto-tiny_6.18.bb
index 7decc61bf92..2525b86be80 100644
--- a/meta/recipes-kernel/linux/linux-yocto-tiny_6.18.bb
+++ b/meta/recipes-kernel/linux/linux-yocto-tiny_6.18.bb
@@ -19,7 +19,7 @@ KMETA = "kernel-meta"
 KCONF_BSP_AUDIT_LEVEL = "2"
 
 SRCREV_machine ?= "ff53f64fb1121a108c81bb88d47300c9cc933f48"
-SRCREV_meta ?= "b543d50d558c92a177e8c018d284711690a49d5a"
+SRCREV_meta ?= "bbda19d909ac810a365395ea83dd8ddef75a5e04"
 
 PV = "${LINUX_VERSION}+git"
 
diff --git a/meta/recipes-kernel/linux/linux-yocto_6.18.bb b/meta/recipes-kernel/linux/linux-yocto_6.18.bb
index 80d59edaf2f..c1b19593a49 100644
--- a/meta/recipes-kernel/linux/linux-yocto_6.18.bb
+++ b/meta/recipes-kernel/linux/linux-yocto_6.18.bb
@@ -28,7 +28,7 @@ SRCREV_machine:qemux86 ?= "ff53f64fb1121a108c81bb88d47300c9cc933f48"
 SRCREV_machine:qemux86-64 ?= "ff53f64fb1121a108c81bb88d47300c9cc933f48"
 SRCREV_machine:qemumips64 ?= "9fb4ff0187c85426f21fd40d4c61b742800f65c4"
 SRCREV_machine ?= "ff53f64fb1121a108c81bb88d47300c9cc933f48"
-SRCREV_meta ?= "b543d50d558c92a177e8c018d284711690a49d5a"
+SRCREV_meta ?= "bbda19d909ac810a365395ea83dd8ddef75a5e04"
 
 # set your preferred provider of linux-yocto to 'linux-yocto-upstream', and you'll
 # get the <version>/base branch, which is pure upstream -stable, and the same
