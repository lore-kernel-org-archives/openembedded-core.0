Received: from mail-ua1-f51.google.com (mail-ua1-f51.google.com [209.85.222.51])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.77452.1797261556791019088
 for <openembedded-core@lists.openembedded.org>;
 Mon, 14 Dec 2026 07:19:16 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=I4Btvut1;
 spf=pass (domain: gmail.com, ip: 209.85.222.51, mailfrom: bruce.ashfield@gmail.com)
Received: by mail-ua1-f51.google.com with SMTP id a1e0cc1a2514c-9851592ada1so710273241.0
        for <openembedded-core@lists.openembedded.org>; Mon, 14 Dec 2026 07:19:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797261556; x=1797866356; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=th2mcJXItCgXpM1wYQhDNKMJM6dOTrmcLwJ14bF4V90=;
        b=I4Btvut1hCQmueeN6KjHCvV2nMNS2o6w8iDbDd47jBNtGanWZ0nrcOyIx59Cr6PAj+
         lKHFSDs5J5wt/M64Qyob+MtU3fSwtKd6iHVCdz6vs4j9GXneaXZDtfGpgInW0I64mx/V
         Q9D0+2FNVpvO2Fqeur68RpKx9cAQQYxKDINXu8ml24mULsN93LZ2kmgouSKapoOcjGum
         JcWLeoGEC7+ipSlyAB6EdmrQiQ0F++ZwXKmRfQyvVbc9OBW2df4j2VWUIMHPXzuZLFk5
         9qx1MWh733flXQFZ+xUDk94Xqpbc96zT3VHfoSFXqRUXlErwLIfnsGl9o1GId0Cmes3c
         C/Qg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797261556; x=1797866356;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=th2mcJXItCgXpM1wYQhDNKMJM6dOTrmcLwJ14bF4V90=;
        b=WVsbrdVqIRAnY2Fz34cp9eO1sNp1c4ca3xydItc0R+p2u3zosay5cF/kdi6+40O9XH
         qrAAzp0LRKYkbSdkNk2GCrGGJrosAvdj4cxo1smru7Z2QsGf+MKz28PUCGiEXlHnadBV
         wA4xOAUaNWKevPLssg7RY+2njnGYKInWKrynrCWHWOBF+OHuj//BACxkgXQjHovDQCpU
         SLUQGCNIGw+E+1KSBDqMDh7AQIVYgIKQf/cBiJ9bij7AyM7dfZ1R/WUkh9r83KNWEW7/
         6azE8U5YdO/8QpOE/RLiCt88YJYuBBbK+lOSINsFdpvVtvItZ8pIOhqBf6fSE9/WF83Q
         LpdQ==
X-Gm-Message-State: AB4q+uG2ooLdZg5GszsmlAWM83tm56fj4HQhZltOzLtx6k/hS9ojyZSH
	PlsbDIjXZWt7rWzjGttbl+o5XHNtGjd/OQcA8T9IPiJ61wbOel0fzoGuJWmNhm5ToWA=
X-Gm-Gg: AZFdTZdm8fZxSulyjknVdm/h5JHaqtEwvxgGZex6X6N9zF5IH78gWdq8v4GcljfooQt
	miONwPzQbNK8dZBGKbFesaYTn5EdwJ9sSVSKIfmPnaRK11+Gmm6JuHPIyTNVjAHRYN3IhiQW741
	VPDbXFp2P+PjGH6ED6e8QP/yGiLYCZo5365BSmcPDEfW3eIESr0l03Ff+SbDXacI91UBsCeMEGT
	MvXqP9eioA/QFaLzcuB3qKZvJyT3UjeKblfbYciuazPri8kuA1BQlvJPHvJ8i2ZKuA+/GW3TogK
	h55PtpbYj0c2D14sutVzLtKoTVKdhGTHAOQYFd+YsjHsZ0Ekhc4PxKbcrgGyr9PI+rvWAWeNDUP
	YaP0U5petXLRQfjwY27pZGF9ImolDE58Oug/GtdjhfXvoHyWnS+i0zLhWLjmybMDEiJfQIDLU4O
	beoe6YtYU9s+Bii5468Toro+0f2JbQmg4n8KMdPXrW0WmHumgaz26r3bsCdGOx65vgPGF1gUHD0
	q4KtqviOPmaPGc0neCkDNnJjVa/LOl/Fe9oRJDFfKa4lzIsPhbleHfNW/2zZ0N80hCr4niDhUWN
	qJWdwMnoEkjMrWindNUU7sv2UXdQN78bweGCtT0ijUkpMzkLhLCH4LLuCDcUo2dc4Uc2OjNB6rW
	vRD8JuKiBTWA7AkvNrQsveO5P7FMa8JnfxMU/k3kGJ558E9nl9cNHifryqQSi1CVRf8KQozJmob
	gvKKpFzWr2glyMGsmHolGwjLLUM6yOVhzY+rSX+qBObYw=
X-Received: by 2002:a05:6102:41a8:b0:7cd:3218:362e with SMTP id ada2fe7eead31-7db8e1d97c7mr3002462137.29.1797261555469;
        Mon, 14 Dec 2026 07:19:15 -0800 (PST)
Return-Path: <bruce.ashfield@gmail.com>
Received: from bruce-XPS-8940.localdomain (pool-174-112-34-35.cpe.net.cable.rogers.com. [174.112.34.35])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92407c1efb8sm37456066d6.26.2026.12.14.07.19.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:19:15 -0800 (PST)
From: bruce.ashfield@gmail.com
To: richard.purdie@linuxfoundation.org
Cc: openembedded-core@lists.openembedded.org
Subject: [PATCH 1/2] linux-yocto/7.2: riscv: add zawrs, zicboz fragments
Date: Mon, 14 Dec 2026 10:19:13 -0500
Message-ID: <20261214151914.3775620-1-bruce.ashfield@gmail.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 14 Dec 2026 15:19:21 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252809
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
---
 meta/recipes-kernel/linux/linux-yocto-rt_7.2.bb   | 2 +-
 meta/recipes-kernel/linux/linux-yocto-tiny_7.2.bb | 2 +-
 meta/recipes-kernel/linux/linux-yocto_7.2.bb      | 2 +-
 3 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/meta/recipes-kernel/linux/linux-yocto-rt_7.2.bb b/meta/recipes-kernel/linux/linux-yocto-rt_7.2.bb
index 3da45b7403..aeb8218311 100644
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
index 58a3b2218e..07667532ee 100644
--- a/meta/recipes-kernel/linux/linux-yocto-tiny_7.2.bb
+++ b/meta/recipes-kernel/linux/linux-yocto-tiny_7.2.bb
@@ -19,7 +19,7 @@ KMETA = "kernel-meta"
 KCONF_BSP_AUDIT_LEVEL = "2"
 
 SRCREV_machine ?= "97931231e7da5ee013ddbeaf9aabeb7e0cbf7b5f"
-SRCREV_meta ?= "373cedc82c23ad70f86e132e5afd69f3e7bd9695"
+SRCREV_meta ?= "b20ac757b7bca06377e7babaf45b6149bda1073f"
 
 PV = "${LINUX_VERSION}+git"
 
diff --git a/meta/recipes-kernel/linux/linux-yocto_7.2.bb b/meta/recipes-kernel/linux/linux-yocto_7.2.bb
index d02e127ff4..de689a87d2 100644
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
-- 
2.43.0

