Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.63119.1797898949455396217
 for <openembedded-core@lists.openembedded.org>;
 Mon, 21 Dec 2026 16:22:29 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=EhQIL8Ue;
 spf=pass (domain: smile.fr, ip: 209.85.128.42, mailfrom: yoann.congal@smile.fr)
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bcb9d0f8c0so4584195e9.0
        for <openembedded-core@lists.openembedded.org>; Mon, 21 Dec 2026 16:22:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1797898948; x=1798503748; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=UWPvsUVVhyPNPR94vdmr/+hvo7Ok9YpXYBTy84qdgmY=;
        b=EhQIL8UeqysBUTI20ULwUpEL2L31wCcNkxsSehB3COP6/WsVX0iLjUCQhtgZLWNIPV
         FciHckHHWIOQjUp5Ey03PTJAkSCaC0vC1zG+Q6mrqQsot51ZXpnqJCKQspL9sh7R15nT
         szC+R401Xze9uK84oA7PgHhQOjbDaKW7j73TasLjwdCURiRTBaxWV/WDy5wiS7Vy9+p5
         Pp/PY7Izl6+14DndieICXwFBAqnRMojOiNDoBflAXA5STos8A480wGWv5UmndSvTpIDX
         K3dzxCYA7j+wBaOz8yHxaP/hOA3eTnsc3Jy0DjkR9reTf47W1n+0LfdIj/Y4yrwKLzWu
         M1iQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797898948; x=1798503748;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=UWPvsUVVhyPNPR94vdmr/+hvo7Ok9YpXYBTy84qdgmY=;
        b=VsOfWOpuhYQuQKSh3woKAj1nhyKnjhxzLDslyN85xd0LdnnB+QYCOsOFYcy/A8mPi6
         zyYdPuU6N0SSyxnuzTaELRSsxjxJXKB9Q4yjhVD3yrRADkJjmoEwMdjFHCjXCfKrwNiN
         7HKIUk3H1Tuye0QOOVy/yUHO0PA0f9XWkxrxDQthRu1CZXEQOaCks8UzWE88lonThx6q
         QvC7/vTUyod13j4sH+YDxSPMbnFhugrVF5zLzyuRdWirOVPyjGhdI37Z8vDa6S+8LYJ2
         edh5YIydDmk4bBrNOO5SpL/xWKSPEnvJp5pBGG/G6iC69GW8sG0EFeLYVS15/C92kZ5a
         hMrA==
X-Gm-Message-State: AB4q+uEuSno2od5K/0Y2QIPVjPT+p9dQbv1QoY3j84Cz2YU06FFNPbTL
	L8v1g5buGslRWZ/GFYRbqzmfk3/Yxcu6qRqMrCkhL35N1eY6pb14RtdLTWPBy7jmOWXngEz5T1m
	Rz0h1Fz8=
X-Gm-Gg: AZFdTZcvgfs6NEPDUaIC0SigQt0zKitT2OvYpgbMJ/VIJIjlgy04G/6GY9h/2RHOWKR
	qrrxwDYZv6UNZSh1UNPqkzE7noX6tTkpiVvr6JDyr1yB6cPYNcbOP+t89vAuL8N+yj3cHS9Zjvm
	/CnFleJIRCRZ8wEcVYdJRoZ8kGwxOGO5sHouIJ0xz1yge9lVMz4y2wiQHhg/UJflTvSP2Ptond+
	R3MMPOHutcSmRXU8JWMKFAKSY8eEnryfGEdprQ0fJrSKFISqwdZph+Qp9DvkVyKCbHhrexUkccR
	va3qEmcmcI5Mr5PcIBLtWujcuT9p5frG8vAvYKtoUriezzS58bKV6hpzkv3yoRc1xLcrUZlymL0
	5+ce86X5fPSPgip2xXW1c10PCnSRriJ7C991faE6sKSWcNIEgggVuYSTt3rohKpSck2fJIbnSj4
	x00RbST43iWlXkJ0ZuXPkyA4N1PqiNxNwySRSWxmfm86yRX3XtdeqPeTdRlG0crp+C625gOaoAq
	FmxskLEoSVEuew9eEXTZQUkG8wKKeTGkFApFDZZ+xQXdBzlDc7RnEn1mEf3JGBmw1NpgsKjasWC
	ngMoYplIAYBygjGvJTdN8prnWGIuA+cjBFzTVhn2GU/+HOrX2vJfM713UAiN/OkOhFQjN8gncXF
	ErWjO/bpo2MffkYv3qomriDW2J5p8FhO0qvVVVrwJ9LRr3oN1fw==
X-Received: by 2002:a05:600c:a0a:b0:4bd:a2c5:1baa with SMTP id 5b1f17b1804b1-4bdcf8abc58mr5843475e9.14.1797898947957;
        Mon, 21 Dec 2026 16:22:27 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from FRSMI25-LASER.home (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda46c0163sm196721285e9.3.2026.12.21.16.22.27
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 16:22:27 -0800 (PST)
From: Yoann Congal <yoann.congal@smile.fr>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][blacksail 06/34] linux-yocto/7.2: riscv: add zawrs, zicboz fragments
Date: Tue, 22 Dec 2026 01:21:38 +0100
Message-ID: <6fab73626a8bcd8b9737ed786df42e6b7791965b.1797898656.git.yoann.congal@smile.fr>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1797898656.git.yoann.congal@smile.fr>
References: <cover.1797898656.git.yoann.congal@smile.fr>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 22 Dec 2026 00:22:33 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253510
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
(cherry picked from commit 4b408545f3e8dc4edfb399889b16b60d4b9e1dab)
Signed-off-by: Yoann Congal <yoann.congal@smile.fr>
---
 meta/recipes-kernel/linux/linux-yocto-rt_7.2.bb   | 2 +-
 meta/recipes-kernel/linux/linux-yocto-tiny_7.2.bb | 2 +-
 meta/recipes-kernel/linux/linux-yocto_7.2.bb      | 2 +-
 3 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/meta/recipes-kernel/linux/linux-yocto-rt_7.2.bb b/meta/recipes-kernel/linux/linux-yocto-rt_7.2.bb
index 3da45b7403a..aeb82183111 100644
--- a/meta/recipes-kernel/linux/linux-yocto-rt_7.2.bb
+++ b/meta/recipes-kernel/linux/linux-yocto-rt_7.2.bb
@@ -16,7 +16,7 @@ python () {
 }
 
 SRCREV_machine ?= "d58784d4e77fa825c54f0f534169cdf5d4a72749"
-SRCREV_meta ?= "373cedc82c23ad70f86e132e5afd69f3e7bd9695"
+SRCREV_meta ?= "b20ac757b7bca06377e7babaf45b6149bda1073f"
 
 SRC_URI = "git://git.yoctoproject.org/linux-yocto.git;branch=${KBRANCH};name=machine;protocol=https \
            git://git.yoctoproject.org/yocto-kernel-cache;type=kmeta;name=meta;branch=yocto-7.2;destsuffix=${KMETA};protocol=https"
diff --git a/meta/recipes-kernel/linux/linux-yocto-tiny_7.2.bb b/meta/recipes-kernel/linux/linux-yocto-tiny_7.2.bb
index 58a3b2218e2..07667532eec 100644
--- a/meta/recipes-kernel/linux/linux-yocto-tiny_7.2.bb
+++ b/meta/recipes-kernel/linux/linux-yocto-tiny_7.2.bb
@@ -19,7 +19,7 @@ KMETA = "kernel-meta"
 KCONF_BSP_AUDIT_LEVEL = "2"
 
 SRCREV_machine ?= "97931231e7da5ee013ddbeaf9aabeb7e0cbf7b5f"
-SRCREV_meta ?= "373cedc82c23ad70f86e132e5afd69f3e7bd9695"
+SRCREV_meta ?= "b20ac757b7bca06377e7babaf45b6149bda1073f"
 
 PV = "${LINUX_VERSION}+git"
 
diff --git a/meta/recipes-kernel/linux/linux-yocto_7.2.bb b/meta/recipes-kernel/linux/linux-yocto_7.2.bb
index d02e127ff43..de689a87d28 100644
--- a/meta/recipes-kernel/linux/linux-yocto_7.2.bb
+++ b/meta/recipes-kernel/linux/linux-yocto_7.2.bb
@@ -28,7 +28,7 @@ SRCREV_machine:qemux86 ?= "97931231e7da5ee013ddbeaf9aabeb7e0cbf7b5f"
 SRCREV_machine:qemux86-64 ?= "97931231e7da5ee013ddbeaf9aabeb7e0cbf7b5f"
 SRCREV_machine:qemumips64 ?= "ab0e33fefa2a3d0366b2b8deb7cfb3be2d8dc436"
 SRCREV_machine ?= "97931231e7da5ee013ddbeaf9aabeb7e0cbf7b5f"
-SRCREV_meta ?= "373cedc82c23ad70f86e132e5afd69f3e7bd9695"
+SRCREV_meta ?= "b20ac757b7bca06377e7babaf45b6149bda1073f"
 
 # set your preferred provider of linux-yocto to 'linux-yocto-upstream', and you'll
 # get the <version>/base branch, which is pure upstream -stable, and the same
