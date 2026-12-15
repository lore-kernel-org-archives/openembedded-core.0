Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.1528.1797378001760191622
 for <openembedded-core@lists.openembedded.org>;
 Tue, 15 Dec 2026 15:40:02 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=bL26t1kf;
 spf=pass (domain: smile.fr, ip: 209.85.221.46, mailfrom: yoann.congal@smile.fr)
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-48e3b22e971so837087f8f.0
        for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 15:40:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1797378000; x=1797982800; darn=lists.openembedded.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=54L40Y14ivcfcPQ8EY381Gk8a1SUnDYzojqHJxuUBgU=;
        b=bL26t1kf8gWsl54ZNbv/trJl619+g7bzD+2Idsw2N4cMZ9kQgZvq74devp2Xm+dC0u
         t5cZ0QfeAtW8djVBZ91EnlA3FXBh/YT9yy+SejvlWvg3nFHWgkSUsGSP6RIHTTNM6Xgl
         3/E0sk6IQ+YHvD87lYMKydWz/nkkQJTfj5c9YKc4qKdHnTDQXBr8AXbb6gnNEJmYiuoY
         sjRJ+fk2dxOfqDxFmJFXq63ZW37UBs3RFqrNhQvGaVu32umRxyNQQiVs7qTRNhUi4qEf
         VKRcm/SH0YuBLnGlLWBFk1DUWM/4HRUT8GfeSmkt0RGHM2d4tKtORBaJLPm7oQnvbxzZ
         gXNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797378000; x=1797982800;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=54L40Y14ivcfcPQ8EY381Gk8a1SUnDYzojqHJxuUBgU=;
        b=dN7v5RALkeknep00dorN/bM+fyt5MU/uZteq3h4JVsib2iPDOpbSQoDY1q16k3j84Y
         NnfC7iaG5rOwsmMaRJZiiCEMThgBFTRRm6xBqDNZEBtYDWDucXk6PlmNY27OTrvgxVsI
         7/N7GMf7aDfzBn7lCVFeOZfFc0xfhdChdEn8VyA9T+LoMalNwv+MFu7R37rsCYwto+5c
         ljZLLAtnNq1ZzRKvz6JUK8t6sNnMr2D1dKENuLs9qiH85kK64exQX8NYqVFUEzfqpI9S
         ENJKO9SGA9NZTq7I3wIX5epzhaDVW3DBQQ7HIUM92jhGvshTIyJtLuO2RdiVydbboaB8
         wQXg==
X-Gm-Message-State: AB4q+uGi5zomJOYoBpCj1BswNLZa3+5MCEb+JCnOMxP9tSsMVN2nFz0g
	tAc4/lHlXSGAg97fyNUc9asd8C/RYUw6fg+N+ZCFGMlaygo3iVUGvx1RVApfr5Xz3pRbMQ/s5cL
	9+GM7Yg4=
X-Gm-Gg: AZFdTZc3Mq19E7V+X4OwI3IQsZRrCL2XowMgiuS6VmdnQTgMBbcdma0bKdwcSYxYYYa
	6d1m1NDzSUASxo/t0GFlmoNHxSMIjahMjlicfklsy7fQiGeNFr14MBljwP8Y/RoTW+f6jlXHDDJ
	uDFI1kUL7UMzFbdC7lh+8AJSMCgg4PycDZl3npOvTmpccnNWT08SODxPnDuZx0w7DcBu5Og0PCb
	TETmH/K+peSdDekF8lXNkQrdM52RQut9i2hvdYYifBxBzYyqsffOFoGLF/6eJyHsSTYX6s2QF4b
	bB22rA+6qXIWwSuCxifbfZhz6XMZby176W59F1+3hGShH5+WFNglUO4fPxP4YSf/dA9P4a2Y3fK
	UWdl+x0RL1I1cOPUQfl+i0Vqnrrsaza1PaorOYPQ/gMrcHwVsXi7RXRTLJWs6NrDYwxiWCGlz6C
	98ugH1iAs4fXXeWCDRVE9RSpqCVw+7XWf1EG9f5lSM5eOt08owenax9aHiN2An0Ikm5/y905Fme
	/VXaniQtvNA3LOZ+Qr7QNEXsxlSARACMuZKA+sRL3Bd/j3uKSfRxVxWyI3P2if5/4KoMjBGVA0j
	eR5WCb16ANoICA5p3/Q9ahYrXWpzHX1o5PeZybcCJljUHbj507wNWruzdxXQR3F05ILUNFH8dpU
	QariVoTt9OlPLTSk+EDOR0qKO8dqDap7Zxaw2b/ohlj1L09VWpQ==
X-Received: by 2002:a05:6000:40c8:b0:4a4:4229:c3a2 with SMTP id ffacd0b85a97d-4ea5ccbf41cmr1610603f8f.11.1797378000324;
        Tue, 15 Dec 2026 15:40:00 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from FRSMI25-LASER.home (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5ccbf3b0sm1571071f8f.58.2026.12.15.15.39.59
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:40:00 -0800 (PST)
From: Yoann Congal <yoann.congal@smile.fr>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][wrynose 46/78] u-boot: Fix CVE-2025-70293
Date: Wed, 16 Dec 2026 00:38:41 +0100
Message-ID: <2cf186f79d9ef2677adeedd073ceaa4c4de16330.1797373627.git.yoann.congal@smile.fr>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1797373627.git.yoann.congal@smile.fr>
References: <cover.1797373627.git.yoann.congal@smile.fr>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 23:40:05 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253003
Content-Type: text/plain; charset="utf-8"

From: Mandar Kamble <MandarMahesh.Kamble@windriver.com>

An issue was discovered in Denx U-Boot before 2026.04. An integer
overflow vulnerability exists in function ext4fs_get_bgdtable, the size
calculation can lead to under allocation and this underallocated buffer
will be used in memcpy() which could lead to arbitrary code execution, a
Denial of service, or other unspecified impacts.

Upstream patch:
[https://git.u-boot-project.org//u-boot/u-boot/-/commit/fc16c847a1c9c6e0ee1f605849cc500a04c21602]

Reference:
[https://nvd.nist.gov/vuln/detail/cve-2025-70293]
[https://security-tracker.debian.org/tracker/CVE-2025-70293]

Signed-off-by: Mandar Kamble <MandarMahesh.Kamble@windriver.com>
Signed-off-by: Yoann Congal <yoann.congal@smile.fr>
---
 .../u-boot/files/CVE-2025-70293.patch         | 46 +++++++++++++++++++
 meta/recipes-bsp/u-boot/u-boot_2026.01.bb     |  1 +
 2 files changed, 47 insertions(+)
 create mode 100644 meta/recipes-bsp/u-boot/files/CVE-2025-70293.patch

diff --git a/meta/recipes-bsp/u-boot/files/CVE-2025-70293.patch b/meta/recipes-bsp/u-boot/files/CVE-2025-70293.patch
new file mode 100644
index 00000000000..4287f4e6803
--- /dev/null
+++ b/meta/recipes-bsp/u-boot/files/CVE-2025-70293.patch
@@ -0,0 +1,46 @@
+From fc16c847a1c9c6e0ee1f605849cc500a04c21602 Mon Sep 17 00:00:00 2001
+From: =?UTF-8?q?Timo=20tp=20Prei=C3=9Fl?= <t.preissl@proton.me>
+Date: Fri, 9 Jan 2026 11:25:07 +0000
+Subject: [PATCH] fs: prevent integer overflow in ext4fs_get_bgdtable
+MIME-Version: 1.0
+Content-Type: text/plain; charset=UTF-8
+Content-Transfer-Encoding: 8bit
+
+An integer overflow in gdsize_total calculation could lead
+to under-allocation and heap buffer overflow.
+
+Signed-off-by: Timo tp Preißl <t.preissl@proton.me>
+Reviewed-by: Simon Glass <simon.glass@canonical.com>
+Reviewed-by: Tom Rini <trini@konsulko.com>
+
+CVE: CVE-2025-70293
+
+Upstream-Status: Backport [https://git.u-boot-project.org//u-boot/u-boot/-/commit/fc16c847a1c9c6e0ee1f605849cc500a04c21602]
+
+Signed-off-by: Mandar Kamble <MandarMahesh.Kamble@windriver.com>
+---
+ fs/ext4/ext4_write.c | 8 +++++++-
+ 1 file changed, 7 insertions(+), 1 deletion(-)
+
+diff --git a/fs/ext4/ext4_write.c b/fs/ext4/ext4_write.c
+index 5b290f0d80d..1483e9955c0 100644
+--- a/fs/ext4/ext4_write.c
++++ b/fs/ext4/ext4_write.c
+@@ -108,7 +108,13 @@ int ext4fs_get_bgdtable(void)
+ {
+ 	int status;
+ 	struct ext_filesystem *fs = get_fs();
+-	int gdsize_total = ROUND(fs->no_blkgrp * fs->gdsize, fs->blksz);
++	size_t alloc;
++	size_t gdsize_total;
++
++	if (__builtin_mul_overflow(fs->no_blkgrp, fs->gdsize, &alloc))
++		return -1;
++
++	gdsize_total = ROUND(alloc, fs->blksz);
+ 	fs->no_blk_pergdt = gdsize_total / fs->blksz;
+ 
+ 	/* allocate memory for gdtable */
+-- 
+GitLab
+
diff --git a/meta/recipes-bsp/u-boot/u-boot_2026.01.bb b/meta/recipes-bsp/u-boot/u-boot_2026.01.bb
index 409e5b67900..ca7126b4854 100644
--- a/meta/recipes-bsp/u-boot/u-boot_2026.01.bb
+++ b/meta/recipes-bsp/u-boot/u-boot_2026.01.bb
@@ -6,6 +6,7 @@ DEPENDS += "bc-native dtc-native gnutls-native python3-pyelftools-native"
 SRC_URI += "file://CVE-2026-46728.patch \
             file://CVE-2026-29009.patch \
             file://CVE-2025-70290.patch \
+            file://CVE-2025-70293.patch \
 "
 
 CVE_STATUS[CVE-2026-33243] = "cpe-incorrect: NVD currently maps this CVE to denx:u-boot, but that mapping is incorrect for U-Boot; the U-Boot-side FIT issue is tracked separately as CVE-2026-46728 and is fixed by the included U-Boot backport."
