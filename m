Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.8399.1796855587602643670
 for <openembedded-core@lists.openembedded.org>;
 Wed, 09 Dec 2026 14:33:07 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=BnpfVYOr;
 spf=pass (domain: smile.fr, ip: 209.85.128.54, mailfrom: yoann.congal@smile.fr)
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bb6886d30aso14069545e9.3
        for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 14:33:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1796855586; x=1797460386; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=h27nEunCbNOniLGGdugL5cckaPCiirg7aPMFsbYzIjA=;
        b=BnpfVYOrlbHAr1XqGOGp+6rcZcBLYiCBoxFGbc7iufuT0ps46yY2M+mGlLAQhvTwSL
         gKZsPnCcl7h83JhrYoCUOcXVNK+c5E5D9WlmglS4Gmazj6nb7XT9jSw/EtxnmZ3X/9i7
         AASSCznkPB0mCOoNSyGHocqrn8rUVuD6TOFQgZ7OJ41SVpdZI1RBf08Dt9q/n+TyOJ9T
         TEcxtSAS3U76TZ/gXKzqhv6E5jm3pfGTjmld3Hs9AvVXFDAS4uV4ZMH3wQrz569N5s/Q
         NEOlKBVyf5puAFaOrx3AOdya+JCUTPeKSx6VpGQaGokA/+0pcEZa/YkPtqA4DPwrvFa/
         msMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796855586; x=1797460386;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=h27nEunCbNOniLGGdugL5cckaPCiirg7aPMFsbYzIjA=;
        b=iSNh1B4hfYdgqZjgBKRYuaxazUiDQhOk6hLu9WgJS0kquB7Tud3TDqoMlPakLnLA3i
         Ft6K7JpAA1ITx28kYPdxwsaexfzQ5UqL7d/qrMGdko+wP2uEtT9DnVTanIMmJEUQ0h69
         SQt1tu5WAe0QDTb1fRdgzsXiIDif7+2wDqBe5+lUudqo0DAQhbn38Iy30rSW1rIRQKsL
         zLjYJBAmmoChKDhENlemEvDIjOQFt3I2c5ADAaXDla9hcUYwMyKCe9YyoNri3c/7ry8m
         atU+T9v/2krEMv++ukSUMD3OQfKO7CPxVPIiItBIonfwOypLJLY+veRvImfecbQFRM8/
         MUzg==
X-Gm-Message-State: APuU4Z+jAQ68uIrOxnxlKfKiZ7sJTgu+zMUby6d1R32q2hAYPbkghC3k
	SNYdrH6eyrD1qS1v8aAylZFUh4RgETErvWDb7x7aJxykrOfMf5fQzCGvML+PMKeU/45Oq44a25Q
	+nlvV1hI=
X-Gm-Gg: AZFdTZek1vPM+exfbOVddBaJZZN4kAM6Fw/EXpXmB03yiH50vAwJ2Ruwn7i2u30hawn
	AmygnBVsLuPLwmFW//cgLxyQFmk+7zyRaZ0WBtTin+OVL3ap8VuZtxFezp6/wD15MfN8YsHoiaP
	+ixYgAPu1O0PZWZS6PVCO+AQHXRv6pHgIj161BUef6JCr30B79Sdw/tLrz/Qkf+sNGojuZlMBWd
	aEnPK5zF0ipyBKLrS5I6l5aih+XLd78gR0MxbaG4L5JePxuRSi9OvoNU5SpkPaYY7UVL3KPKDGS
	I57oioVm1O1z83Xis1qPoqPDlHuFALuPqi1pF2axfMTx6MCjZVi+eso7OvmqFNNZcJ3Vt7oKqVk
	ZWQaJEouhIWyf0yh37tgQaUQIhXr0amTzwTspjwMLEOm+b96J2HaLIHe/pTwH9Sj6G1NmIW600N
	C8+4a/WlF8wEKt7k97ShtaEkA4TdRAglDHXtSUcSlQCMpJpmHPH0QAkCy6P79cjX5GQCrvrfo+M
	li0BD293VFm1Rvmwk02tvE516W7Tw69kSTsHpgGiUue4DCwa5C67H3h2Y4KbMYkfq84+sOr+rut
	tfcQYOUutS+Gw3VZCWpLpRP69eITPp2U3h2AUPiJ9w2Ht8tkSdRJAAfY95dbNsAPM/LRgiqT2A0
	JR2mPnEiqy9u0BTZGKGRmJe/I7as9gJFATjgbyzjuiNzBQKM7mw==
X-Received: by 2002:a05:600c:a087:b0:4bb:a5f1:fc5f with SMTP id 5b1f17b1804b1-4bc0ed3939fmr78352515e9.26.1796855586120;
        Wed, 09 Dec 2026 14:33:06 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from FRSMI25-LASER.home (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1a981011sm6222315e9.1.2026.12.09.14.33.05
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 14:33:05 -0800 (PST)
From: Yoann Congal <yoann.congal@smile.fr>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][blacksail 52/76] glibc: stable 2.44 branch updates to a19add984c
Date: Wed,  9 Dec 2026 23:31:53 +0100
Message-ID: <de5f5be6a1296b538a7f9c03914fde13a0b4512c.1796836614.git.yoann.congal@smile.fr>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1796836614.git.yoann.congal@smile.fr>
References: <cover.1796836614.git.yoann.congal@smile.fr>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 22:33:13 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252458
Content-Type: text/plain; charset="utf-8"

From: Peter Marko <peter.marko@siemens.com>

Update SRCREV to pull the latest fixes from the upstream
release/2.44/master branch, including fixes for the following CVEs:
* CVE-2026-121757 CVE marked in commit message in commit list below
* CVE-2026-121758 (https://sourceware.org/bugzilla/show_bug.cgi?id=34774)
* CVE-2026-124024 (https://sourceware.org/bugzilla/show_bug.cgi?id=34914)
* CVE-2026-126765 (https://sourceware.org/bugzilla/show_bug.cgi?id=34993)
  per https://sourceware.org/git/?p=glibc.git;a=commitdiff;h=b42be3d484e0593a96215dd315b2c8a4eff1a356

Commits between the old SRCREV (f715e9491c) and the new SRCREV (a19add984c):

a19add984c CVE-2026-121757: Avoid advancing read pointer twice on UHC/CP949 decode error (bug 35016)
556261af84 nptl: Release robust mutex after trylock returns ENOTRECOVERABLE (BZ #27458)
18d998ebe1 iconvdata: IBM1390/IBM1399 encoders read past input bounds (bug 34914)
c7f65355eb math: Sync erfc with CORE-MATH ac1993d8 (BZ 35052)
b42be3d484 Add BZ entries for recent commit to NEWS
94eb1bac6e math: Do not set signgam in lgammaf@GLIBC_2.23 (BZ 35053)
e769121e67 math: Sync tgamma with CORE-MATH
72c99610ae math: Sync lgamma with CORE-MATH
809fd7179d posix: Fix double free after allocation failure in glob (BZ 34993)
d3528b8e93 powerpc: Fix stack buffer overflow in loader error messages (bug 34541)
d64d0b800d elf: Consume hex arguments in _dl_exception_create_format length pass
049ee6efc2 Add a few BZ entries to NEWS
625054f30f iconv: ISO-2022-CN-EXT: fix SO handling without a designation (bug 34774)
c90470a5a0 malloc: Fix mremap_chunk statistics [BZ #34706]
3d15d5591a malloc: Preserve errno in tcache_free_init [BZ #34890]

Testing Results:
+--------------+--------+--------+------+
| Result       | Before | After  | Diff |
+--------------+--------+--------+------+
| FAIL         | 70     | 71     |  +1  |
| PASS         | 6041   | 6045   |  +4  |
| XFAIL        | 16     | 16     |  0   |
| UNSUPPORTED  |        | 590    |  0   |
+--------------+--------+--------+------+

Changes in testcases:                Before  After
iconvdata/tst-bug35016                  ---  PASS
iconvdata/tst-iconv-ibm1390             ---  PASS
math/test-signgam-compat                ---  PASS
nptl/tst-robust-trylock-notrecoverable  ---  FAIL
posix/tst-glob-nospace                  ---  PASS

Signed-off-by: Peter Marko <peter.marko@siemens.com>
Signed-off-by: Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
(cherry picked from commit 0d7c510bcc40a506d39f90099dbeb349b4f888e4)
Signed-off-by: Yoann Congal <yoann.congal@smile.fr>
---
 meta/recipes-core/glibc/glibc-version.inc | 2 +-
 meta/recipes-core/glibc/glibc_2.44.bb     | 3 ++-
 2 files changed, 3 insertions(+), 2 deletions(-)

diff --git a/meta/recipes-core/glibc/glibc-version.inc b/meta/recipes-core/glibc/glibc-version.inc
index 0971422e4a2..4741316ce61 100644
--- a/meta/recipes-core/glibc/glibc-version.inc
+++ b/meta/recipes-core/glibc/glibc-version.inc
@@ -1,6 +1,6 @@
 SRCBRANCH ?= "release/2.44/master"
 PV = "2.44+git"
-SRCREV_glibc ?= "f715e9491c062bbb50d32ccb05a8debc488dda39"
+SRCREV_glibc ?= "a19add984c222ca8da3a788990126a05e358b97f"
 SRCREV_localedef ?= "cba02c503d7c853a38ccfb83c57e343ca5ecd7e5"
 
 GLIBC_GIT_URI ?= "git://sourceware.org/git/glibc.git;protocol=https"
diff --git a/meta/recipes-core/glibc/glibc_2.44.bb b/meta/recipes-core/glibc/glibc_2.44.bb
index c3400d98450..5c23f1cda55 100644
--- a/meta/recipes-core/glibc/glibc_2.44.bb
+++ b/meta/recipes-core/glibc/glibc_2.44.bb
@@ -24,7 +24,8 @@ CVE_STATUS_GROUPS += "CVE_STATUS_STABLE_BACKPORTS"
 CVE_STATUS_STABLE_BACKPORTS = "\
     CVE-2026-5435 CVE-2026-19542 CVE-2026-18374 CVE-2026-19499 CVE-2026-77117 CVE-2026-80489 \
     CVE-2026-8674 CVE-2026-86805 CVE-2026-89092 CVE-2026-95818 CVE-2026-97399 \
-    CVE-2026-84243 CVE-2026-100290 CVE-2026-115819 \
+    CVE-2026-84243 CVE-2026-100290 CVE-2026-115819 CVE-2026-121757 CVE-2026-121758 CVE-2026-124024 \
+    CVE-2026-126765 \
 "
 CVE_STATUS_STABLE_BACKPORTS[status] = "cpe-stable-backport: fix available in used git hash"
 
