Received: from mail-qk1-f169.google.com (mail-qk1-f169.google.com [209.85.222.169])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.103036.1797349666025675234
 for <openembedded-core@lists.openembedded.org>;
 Tue, 15 Dec 2026 07:47:46 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@baylibre.com header.s=google header.b=FF0l3xOq;
 spf=pass (domain: baylibre.com, ip: 209.85.222.169, mailfrom: tgamblin@baylibre.com)
Received: by mail-qk1-f169.google.com with SMTP id af79cd13be357-94c71ef500aso65128385a.2
        for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 07:47:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797349665; x=1797954465; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Nic/oHYfUFTYGs7sZtbgCY0JcFZyOy/VEpbkimkR4YM=;
        b=FF0l3xOqjWO50pSInh3JrZI4CY8t3HlfOw0zQ9PbcK9Sbr9X+IWq3plGTwg2szZfpx
         bAOdSWUIyPY10gNajcol5VdX8/9Bbs2CDBGMjp+LGPsB1YrduXwzL/SHxsA8DZhRX1uW
         /Q9ulxNn1fGhSXhn1KZqmh1UXYFlUtoZ/xpw60Ir8WmODfk+TVuCoXkd3TQaJS6+ZILG
         nslzlDaC/SHc6mznyxkFd1/JeCD9Lj9Ay8itpi9wNTq7Ek7myDKA5hwPaRY8NzDl30tX
         OPxSYe0ldmSxCQxXH6TaTTeZLixWeiCvi/f9nTwgnkQCq1hKYGL3b/V+qB1QWMLHdFCO
         7yPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797349665; x=1797954465;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Nic/oHYfUFTYGs7sZtbgCY0JcFZyOy/VEpbkimkR4YM=;
        b=O4kZJRw5m1y5+gK2jOwHQBC8Bd1qDiwY2CNmld9eNkNKZLuX10UJus6v+YXF7cMSON
         d5BvTyrFKWvoxbnb/hEpJkFgaVVjByTYxVBJ7V69GedOfO2IMtulMEgr70CASMtmD8wO
         V9VlmrQ0rUGuGMWxIrdl6K9l9Zo8b/OOMvKDdVCQAix8kr+a6Qg+gcjYZ02v9bTxl2Dp
         yNiSpLkJVMJR+9xi2lmfBRko2J2jThyu0grs2UgXVS6nYAV4KwAygKVynmxOdBt+VtGx
         v3NsffaegJc6gALdPjB8aBJN4ag9ennXxdMnILUjxNupTsyf/ow2MObWeK+r6qnSS+2v
         WPUA==
X-Gm-Message-State: AB4q+uGdaeNfmpFUieEmhZiFPCqnWcXouAbf8Hxpi6G199aKEd0a8BoE
	w7w3v/F7DbqPM7JOQul3Wjrj+B9Assgw0vZq6jdohQMIv6Fj+IDX7ww/uHOWkr1pZr4HgvqNkbA
	7uwXUh5I=
X-Gm-Gg: AZFdTZeacp67QFhhlCO8nayMWEfnx0dkNjP11zyLwnaRg8HJDOZ2zLOJc0/FdbBNiJY
	n0+JDSOEdyx7FdcQbbS6+oCPavCPI1TFMZJV0+XzL0UZ3shtYYF9tcxS6fVqF7TN4+9c+r5C+ks
	XVwOBq+zob2TC15ODWc+LWAmUXlvqwLvzyVx7EbLyMqzDS0v6RRGf0yS2Ebxr2m39XZ9F+Pu2cj
	ALEE8so5vPu55w36W56tA9FGZMqikCE36qPiYHpSjDu6yNs1ERSbfY9/CsCsRYHw+PeX9BwGpDo
	4I2SZBtdpmM4cH4MsJ7NV5UrN0JQ8HNm381dBOX77l30CRKyTxjfSp6wRpid8u6QzcB6cxeMcXY
	MnEe9DEFywCPrXYOc8YdOZzocAJxRLf77KgBNig1MFZ4EQk6ntUakMBZ2M2FTTZmOkRRPq5OuHh
	SnzoQFDvVA8FN9cRMvgV6H2w3ekT+vv4/q5cps72E1uoeKtxdkeCj7nPO3BjkPpD7GUyvfnkHNZ
	W94hP0Fdf+oURWpnzWOH/3WOh4RQFb5ohb051YI+KyExFBSiY4t26fs5YYOVvkfw+kdSxfSNHsZ
	p78x5VzNQUCRaiCEv4ji65fqoRUm3B6VZ+eQzoUXjwGrbAkByyXF1Pt94COqWCnxtYznVnxXfvp
	0z2WsL6h8xQ==
X-Received: by 2002:a05:620a:44d3:b0:94c:901c:85c3 with SMTP id af79cd13be357-94c901c88c1mr1407540785a.51.1797349664795;
        Tue, 15 Dec 2026 07:47:44 -0800 (PST)
Return-Path: <tgamblin@baylibre.com>
Received: from megalith.oryx-coho.ts.net ([2001:1970:3847:e000:e8bd:ca0f:c232:9f10])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94cb3043fe7sm141571385a.43.2026.12.15.07.47.43
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 07:47:44 -0800 (PST)
From: Trevor Gamblin <tgamblin@baylibre.com>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][PATCH 1/2] gcc-target: default to the tune's -march and -mabi on RISC-V
Date: Tue, 15 Dec 2026 10:47:41 -0500
Message-ID: <20261215154742.1986325-1-tgamblin@baylibre.com>
X-Mailer: git-send-email 2.56.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 15:47:52 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252911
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

Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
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

