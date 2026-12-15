Received: from mail-qk1-f170.google.com (mail-qk1-f170.google.com [209.85.222.170])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.103710.1797351021733706868
 for <openembedded-core@lists.openembedded.org>;
 Tue, 15 Dec 2026 08:10:22 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@baylibre.com header.s=google header.b=SvzmcU5R;
 spf=pass (domain: baylibre.com, ip: 209.85.222.170, mailfrom: tgamblin@baylibre.com)
Received: by mail-qk1-f170.google.com with SMTP id af79cd13be357-94c649bfeb0so80600285a.3
        for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 08:10:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797351021; x=1797955821; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ASRjg7hMbkyKxQQJfb9eGLlA3gLYy20wCMqxPkzMWdM=;
        b=SvzmcU5RXgv/xRdMDw6fc9wsUKs84rWBNdODkV+HdOUacEKwNPzrr8E7U+7kdyBZQw
         kYrfcpJtrLvgEifl5o1DuD5sr/41Jq9CzQ+i2AmTJHlzpVtazgvMteaQrkZyQn5wiBdo
         DebxNi/AM5PL3YYC9yHfxq16Mj+NyzIeBsgOrcZvoADwrK7KTD+dCY9va1rLQ8/b7KFa
         pBFFCzAs1CglbVwV1PKOvNzIXg1g+45/L+3drXhAuETeBWCv/ClJ9EP8Ni1Yn0Kv3CTg
         Wyh4N7zoAbpIGYhPL2/Z2hYlRn82HEzo5sPZdzSmVnPh95qb8fH+Fb6J3d9c6OR1Y4A1
         ZvnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797351021; x=1797955821;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ASRjg7hMbkyKxQQJfb9eGLlA3gLYy20wCMqxPkzMWdM=;
        b=oe+MlA2hzPrH134DARYr7BMo2HCyDraXIsQqeSWl2DxDDePgN2XBMWQJyAdODEdxny
         gUSJIwzM2g1+hMpaTpOH+UnvANpjUBmUKofIHeWeIErKBC+GENqzMZDMB3UUx2kL66LV
         I/g5n1HmouZdzKTvcXRw4CMxcPUC8mGFYe5eJFulTjHNxiEHoRzdpMpwcFF7wN5fydAw
         FzbJefOzM7O9N8SRwHbN2okmVopb3FglWOZVUQqgjUiCHZ9/oSdzncQlnSXm63Q2h3d+
         LJCa52Hmbn7PC6JsJkQPhnnrx8ZKn63hPUC6v1TmA328bZXlyHkfTl2f/+onykjRA1ih
         WbYQ==
X-Gm-Message-State: AB4q+uGgtoAITvDSYQEVoPum+lPUk5VTRbEQR/G+LO6EGb1NZF7EzARz
	KMvhSZ+hSe8wg1XbmKlKpHXlCr4K+we0jpNulWACYVMQt0s5NvVRXKzxI8jiL0M4wdsmguxz2yz
	cfpdZPAM=
X-Gm-Gg: AZFdTZcENN+7B5lYI8YgzinvJa+Fzg9W6MSvBeBYKhFjk9pst2uxouiWjqwfMRqMPCh
	OCVeOUcL9/t7OvADrdLZ/7d0hx7ZbBqs2x+4lb56PMMOzXxn4VhGMwSZW26H32fBC1jLKCGfGoY
	brV76sd03obzyK7wwASVu0zLkCNrviwwfuwxafB9vokQcFTnPdcj2oboCptmVqve7sMyizyXY1X
	hyeASoWcc1DMcNJ8FG9/zyvSpl6XZIVzS1ajCHWRV2iHjTO/3OrxIISQi9SjpxZpsldINBI1Qco
	1hGFhtsS2Xmv0Jo2wNpLQCQEogLS5EpnPi4CRUi8ked7h2wPQiqG1CqqEE1UAsVX4u73s/cSGbt
	4+U/mSNmC4A+Vb0PhXXrRa/PXKfs9xYTN430HJ64SKwIZlIXYb3FAGSYp3EY64Qt26JDbvA43Pl
	C3UM2P4S0z9nqFJzS5pEB3Pyhh6rFHPgRRePoQKEPZoEtTGIIo/8q/HxeZ2wZdzy49LMFBFXi1E
	2Rdq2georIaqo2OxAMoY47TNZaV0Zeh4VePSPSU+kO8AsOOuP4wZZkWrfaNmAuOGgtJReZd1d1Q
	IlVXrmQ3b9fjyo6IjbpBZcrEMLzXoheNidEZEoTBZIe9Sm2q5TOJ2bzCPM32rQnIXkxg5Ok3NSf
	A3FIfrdqCxg==
X-Received: by 2002:a05:620a:5384:20b0:94b:e58c:ddf6 with SMTP id af79cd13be357-94be58cef35mr1139224685a.4.1797351020658;
        Tue, 15 Dec 2026 08:10:20 -0800 (PST)
Return-Path: <tgamblin@baylibre.com>
Received: from megalith.oryx-coho.ts.net ([2001:1970:3847:e000:e8bd:ca0f:c232:9f10])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94cb2efae85sm147012285a.21.2026.12.15.08.10.19
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 08:10:20 -0800 (PST)
From: Trevor Gamblin <tgamblin@baylibre.com>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][RESEND][PATCH 1/2] gcc-target: default to the tune's -march and -mabi on RISC-V
Date: Tue, 15 Dec 2026 11:10:17 -0500
Message-ID: <20261215161018.3427864-1-tgamblin@baylibre.com>
X-Mailer: git-send-email 2.56.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 16:10:24 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252923
Content-Type: text/plain; charset="utf-8"

For RISC-V, gcc built and installed on target systems reflects the default
tuning ('riscv64gc') even when a different one is set. For example, set the
following in local.conf and build core-image-minimal:

|DEFAULTTUNE = "rva23u64"
|IMAGE_INSTALL:append = " gcc"

Then:

|root@qemuriscv64:~# riscv64-oe-linux-gcc -Q --help=target | grep -E '^ +-m(arch|abi)='
|  -mabi=                                lp64d
|  -march=                               rv64imafdc_zicsr_zifencei_zmmul_zaamo_zalrsc_zca_zcd
|  -march=help                           [disabled]

gcc-target.inc already sets --with-arch or --with-cpu for ARM, ARC and x86-64,
but not RISC-V. Pass TUNE_RISCV_MARCH and TUNE_RISCV_ABI, which TUNE_CCARGS is
built from, as --with-arch and --with-abi. gcc's configure accepts any -march
string starting with rv32 or rv64, as the tune's are, and canonicalizes it with
config/riscv/arch-canonicalize.

With the change, '-mabi' and '-march' show:

|root@qemuriscv64:~# riscv64-oe-linux-gcc -Q --help=target | grep -E '^ +-m(arch|abi)='
|  -mabi=                                lp64d
|  -march=                               rv64imafdcbv_zic64b_zicbom_zicbop_zicboz_ziccamoa_ziccif_zicclsm_ziccrse_zicntr_zicond_zicsr_zifencei_zihintntl_zihintpause_zihpm_zimop_zmmul_za64rs_zaamo_zalrsc_zawrs_zfa_zfhmin_zca_zcb_zcd_z
|cmop_zba_zbb_zbs_zkt_zvbb_zve32f_zve32x_zve64d_zve64f_zve64x_
|  -march=help                           [disabled]

AI-Generated: Uses Claude Code Opus 5.5
Signed-off-by: Trevor Gamblin <tgamblin@baylibre.com>
---
 meta/recipes-devtools/gcc/gcc-target.inc | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/meta/recipes-devtools/gcc/gcc-target.inc b/meta/recipes-devtools/gcc/gcc-target.inc
index 40e026f59e..c15e8727d2 100644
--- a/meta/recipes-devtools/gcc/gcc-target.inc
+++ b/meta/recipes-devtools/gcc/gcc-target.inc
@@ -19,6 +19,10 @@ EXTRA_OECONF:append:armv7a:class-target = " --with-arch=armv7-a${ARMFPARCHEXT}"
 EXTRA_OECONF:append:armv7ve:class-target = " --with-arch=armv7ve${ARMFPARCHEXT}"
 EXTRA_OECONF:append:arc:class-target = " --with-cpu=${TUNE_PKGARCH}"
 EXTRA_OECONF:append:x86-64:class-target = " ${@get_gcc_x86_64_arch_setting(bb, d)}"
+# On RISC-V, the ABI also depends on the tune: the no-float tunes use
+# ilp32/lp64, which gcc's default (ilp32d/lp64d) doesn't match
+EXTRA_OECONF:append:riscv32:class-target = " --with-arch=${TUNE_RISCV_MARCH} --with-abi=${TUNE_RISCV_ABI}"
+EXTRA_OECONF:append:riscv64:class-target = " --with-arch=${TUNE_RISCV_MARCH} --with-abi=${TUNE_RISCV_ABI}"
 
 # libcc1 requres gcc_cv_objdump when cross build, but gcc_cv_objdump is
 # set in subdir gcc, so subdir libcc1 can't use it, export it here to
-- 
2.56.1

