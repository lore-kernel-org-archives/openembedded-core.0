Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.1510.1797377980443923787
 for <openembedded-core@lists.openembedded.org>;
 Tue, 15 Dec 2026 15:39:40 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=ZGGTabfk;
 spf=pass (domain: smile.fr, ip: 209.85.221.53, mailfrom: yoann.congal@smile.fr)
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4ea2128ddc9so341304f8f.1
        for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 15:39:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1797377979; x=1797982779; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=vFm45KGdwZRUsoiTUA4Ubjc2u+EJ4nB67XPmlyJPFoQ=;
        b=ZGGTabfko8yMnu6vDG0LnOxzPvrxl095WG71IHiB115dg16siVdvgyVgSMLSumd4mt
         wi4I/GZA+mlECS+gfMqg7z1DsWIDl7r2w14b4jy6XHacTgkdB2Y2X+p2aa8kpHWKBzAx
         WOUBaCuht3+cm3ZI1lFSVGatkoohMmVT9TF5FLbGZWg/Mv15xyuL+ZzyZuQxQLiMo23Z
         6gJnblU1Z2ztH9k+gqx0npLjHQb+gVm9yJkZ8/0Pxz/XGwxCnpiL+RSoXdvEkBozHyKd
         fSz4ZtjsQnpTKGfkxrnY1ctRS8id5VupBZPu9wmFJJR6vZipxuIGILbQ4GF1nxVNPEqz
         dLKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797377979; x=1797982779;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=vFm45KGdwZRUsoiTUA4Ubjc2u+EJ4nB67XPmlyJPFoQ=;
        b=Ez23XEm6vIWzHnymaNYh1mBdcK7HXikVsy3h76o1nxK0ngmXx6gq6BGYjXXj2ivp3A
         mbdv5OFGuaxY1zCN7gH5Jd6+nghoQZOYtGCOLh1V1ZiLRjCTXI5q0/i7hkqdbQCaGtoN
         7oYuMhJaE4Q4plxog9EGfuM7Sb9EnY0X4WsWccIcC5qIYomL7FxtkG1Tk0NLc159HM89
         V0xg++ndPa+DiXxSdsHYC9fbfRp1ZWiP4xVuWH4e5w+lYbZEamEV9unaqzfqoFCfX+Og
         MCIOxPXY8M0X0VevtwA7mVGfbFqp2SBolthY9n8lgrV349T1w/jM5DfMiF7bvHoY6uA8
         FiWg==
X-Gm-Message-State: AB4q+uHh1amo/h3TRoI/ezXMqkRijYpdjK4D7SmK+1KyPBaJh8B/GeZR
	NsUUojgyAWnWg+xNiwpU1jpyjuGzJ/qtXCj+TfaQRCYHCRtVtqrn9xcOp//cI2307FblyjUBjhN
	c+2Wq/eo=
X-Gm-Gg: AZFdTZe1FIJ6gq02R8zHy3+CVwD+PqAWhOQv0ZpE3qZzzwony3DjKvG/0dX42Us4zVn
	AQGeeXOSSqB43XnoRU+or5s80DM8kR4RjRic4gCuaSENkS+GaNGuvXcPfRCOcYmwaGJHELpcAeR
	R8GhJmRaEEoD8GXYdu48/WWPWh2fwMc76/L4ttFahrO7eB3zk+z1MiQYu7yjKQidYPgqKt7ehR7
	gF86DwCr+ZIefLgvwQ5ENBd/CjmyT8i1+yqfopiXbZp7VArj3P88Eq5yiOhnP7ScmxZRMVXeiHV
	BbRbrYofB5ZD420qSVZJG3tmI7g4DGR03tgizOe89Y2UU8BUCRkGyiKVtUOdhAuqUsUgqQE0dH9
	sQXXfs5KVCKMfCmUEmEyR82oBRKq1AAAcSC68TYfJ3VSUmyUE0aS0vH7rLjBTuV5gVr2CrW80/v
	/1mG7PWtdUbSvYalOr85RZl5Q7Kdw9zu6FJR+25fhJ32mn9aQj+XZA8p+see/cMMUWF/a+iBjbJ
	z34TimzTatsgWgyTiyjdZ4QaCZXopFMvi3YC4L2V//FTWGhDNLW2wTnmaLyylOOw83+mIyPxWgC
	DpR4JpmidDRsQq1Eo7TgZvdzQTTn6tkV/gRf2ZeGLOB19bgEbicxbFbR597HIAee/chxVUmdIhe
	mSm+IrGiWJaWY04gNpVcgFXAEJvOZqEzzq27Zn8zkUmXkCqfRFPNxqaIgmhkrGEWB4ukrXg0=
X-Received: by 2002:adf:e19a:0:b0:4b6:2bad:776f with SMTP id ffacd0b85a97d-4ea7f5743c6mr725632f8f.33.1797377978962;
        Tue, 15 Dec 2026 15:39:38 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from FRSMI25-LASER.home (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5ccbf3b0sm1571071f8f.58.2026.12.15.15.39.37
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:39:38 -0800 (PST)
From: Yoann Congal <yoann.congal@smile.fr>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][wrynose 07/78] cups: Fix CVE-2026-107886
Date: Wed, 16 Dec 2026 00:38:02 +0100
Message-ID: <75583bcff2f0a42e7aeb9057655eb7846db79191.1797373627.git.yoann.congal@smile.fr>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1797373627.git.yoann.congal@smile.fr>
References: <cover.1797373627.git.yoann.congal@smile.fr>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 23:39:52 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252964
Content-Type: text/plain; charset="utf-8"

From: Ashishkumar Parmar <asparmar@cisco.com>

This patch applies the upstream fix referenced in [2], using the commit
shown in [1].

[1] https://github.com/OpenPrinting/cups/commit/13bc9d4f8d695403d54469cc3c8b675e34a7037f
[2] https://github.com/OpenPrinting/cups/security/advisories/GHSA-pwg4-pv39-8c22

Signed-off-by: Ashishkumar Parmar <asparmar@cisco.com>
Signed-off-by: Bastien Jauny <bastien.jauny@smile.fr>
Signed-off-by: Yoann Congal <yoann.congal@smile.fr>
---
 meta/recipes-extended/cups/cups.inc           |  1 +
 .../cups/cups/CVE-2026-107886.patch           | 44 +++++++++++++++++++
 2 files changed, 45 insertions(+)
 create mode 100644 meta/recipes-extended/cups/cups/CVE-2026-107886.patch

diff --git a/meta/recipes-extended/cups/cups.inc b/meta/recipes-extended/cups/cups.inc
index 66052360490..547a129ce45 100644
--- a/meta/recipes-extended/cups/cups.inc
+++ b/meta/recipes-extended/cups/cups.inc
@@ -31,6 +31,7 @@ SRC_URI = "${GITHUB_BASE_URI}/download/v${PV}/cups-${PV}-source.tar.gz \
            file://CVE-2026-61702.patch \
            file://CVE-2026-107888.patch \
            file://CVE-2026-107890.patch \
+           file://CVE-2026-107886.patch \
            "
 
 GITHUB_BASE_URI = "https://github.com/OpenPrinting/cups/releases"
diff --git a/meta/recipes-extended/cups/cups/CVE-2026-107886.patch b/meta/recipes-extended/cups/cups/CVE-2026-107886.patch
new file mode 100644
index 00000000000..87c12de6bf9
--- /dev/null
+++ b/meta/recipes-extended/cups/cups/CVE-2026-107886.patch
@@ -0,0 +1,44 @@
+From e1ceac96617dddf48089ea1c06553d778f1f9eba Mon Sep 17 00:00:00 2001
+From: Michael R Sweet <msweet@msweet.org>
+Date: Mon, 5 Oct 2026 10:35:38 -0400
+Subject: [PATCH] Initialize printers array to NULL after freeing
+ (GHSA-pwg4-pv39-8c22)
+
+CVE: CVE-2026-107886
+Upstream-Status: Backport [https://github.com/OpenPrinting/cups/commit/13bc9d4f8d695403d54469cc3c8b675e34a7037f]
+
+Signed-off-by: Ashishkumar Parmar <asparmar@cisco.com>
+---
+ CHANGES.md      | 2 ++
+ scheduler/ipp.c | 2 ++
+ 2 files changed, 4 insertions(+)
+
+diff --git a/CHANGES.md b/CHANGES.md
+index cbeaf841..0142ab12 100644
+--- a/CHANGES.md
++++ b/CHANGES.md
+@@ -9,6 +9,8 @@ Changes in CUPS v2.4.16 (2025-12-04)
+   (GHSA-qqm8-4q5h-jg55)
+ - SECURITY-3.3: The scheduler did not filter out group separators from job
+   submissions (GHSA-wjc4-qhjr-5m5x)
++- SECURITY-2.3: The scheduler could crash when modifying a class
++  (GHSA-pwg4-pv39-8c22)
+ - CVE-2026-27447: The scheduler treated local user and group names as case-
+   insensitive.
+ - Fixed cupsd crash if user does not exist (Issue #1555)
+diff --git a/scheduler/ipp.c b/scheduler/ipp.c
+index 8ea32d4b..35d095c4 100644
+--- a/scheduler/ipp.c
++++ b/scheduler/ipp.c
+@@ -980,6 +980,8 @@ add_class(cupsd_client_t  *con,		/* I - Client connection */
+     if (pclass->num_printers > 0)
+     {
+       free(pclass->printers);
++
++      pclass->printers     = NULL;
+       pclass->num_printers = 0;
+     }
+ 
+-- 
+2.35.6
+
