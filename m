Received: from mail-qv1-f44.google.com (mail-qv1-f44.google.com [209.85.219.44])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.3662.1797363033932520563
 for <openembedded-core@lists.openembedded.org>;
 Tue, 15 Dec 2026 11:30:34 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@baylibre.com header.s=google header.b=amdR+dMv;
 spf=pass (domain: baylibre.com, ip: 209.85.219.44, mailfrom: tgamblin@baylibre.com)
Received: by mail-qv1-f44.google.com with SMTP id 6a1803df08f44-921d253bb28so9680576d6.1
        for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 11:30:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797363033; x=1797967833; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=lzgOjVtdPdpuNz1mC9E2bx8jwqwO5Yt92wytjQI1OME=;
        b=amdR+dMvWRNXpbDxQ3gm3FH+d99d79tJUArBVQaM9rkdjrikZq2zHabLYJOkzPTWuw
         ARUcGb3hCmz8J/WbPBkUANAd4Tq+ArHQ8X/8t5gGtCXymulmJINp1NVIG2WjTm3ZAdAQ
         TRQpHJB9PeBTclclV0e3qT02QRPdNl1AznYtNeBuPrhIeI81O3dZ8bM3t40EghxAM8d4
         z/32OCUcLzIAIteS11CRPFRTFldSDBLGNFAKRjK5IPdfCffvZ+0nOtwwoEh7CxlDpTwL
         iEk13GRu7+Dk2fQEHMwhml9Pniwqy2cy2NkE5OaVlgIAi+VaqAdbycoPVYZh6ocOE2hr
         35iQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797363033; x=1797967833;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lzgOjVtdPdpuNz1mC9E2bx8jwqwO5Yt92wytjQI1OME=;
        b=d5G3Idmcq54OoazjkFMgFEqxaqMxiofJUME1ArUprtQpqre0p+V4CIKLhEomFivd5o
         Ye71pI54PLzXfgb12e6YnbdrLYn70fSZ5V/nioasBwImNXL08HWWIknPzsUvoZe6pxfm
         KSo3IvPF20qnyizTLY3gyc5IXMuKU8rblFPZVOD4OcmTDB3Wz9Ywf9nXPafDbGT/paYn
         QzBhWCE89hwxaJ7KEp/NA4FsPugBdTYThs7sOfQBy7kSEEOzvH2BvMIEY+JlScVvJ8tk
         rkhfOqR5W11teyt7JGMN48A+GaEW9xqPNdYHiBO2a0ZZzgIuXMJXPvayy0GrG2YUh5pW
         ZNNw==
X-Gm-Message-State: AB4q+uHX0wRB1D2fc7NyC/Y2BDxjp26Ql/XYG76uBoZT9g9wStBpAPeU
	YXz1Rh7gjkdNpqGyc1ZCna2ih8iOfjbFQR7zuO2M+FHGlAZQxno83X0XYcH1/hFgS3F+MRzE1Od
	6fRURT1Q=
X-Gm-Gg: AZFdTZfGQPhEHZXwl3BvBb7qHcHP0Ecvx7mwC0m93QZqAskJAT6fEEqDy1SQHN5Ni0Z
	bO6npnA0ma9U+N0sVvBNZM+P5suK47/crecPFJP7sJxFefGE6CM3Wdf4P5zl5XSMdHKhRdlQEsY
	EaWLf4jsjzS6DxLFSYTs3KrGMhv2BKUrxtKpmfaX8qh2rI7fbAE4O5sg2kx/dy8Fz55gRHvkpEK
	orLDFqsaF4wp+G0gGbo+iQKQK9SOC9rz68xQw7Hfn2MGS7U8L0O/TvZQLL9jmnt6+lO+g2Ns4Xj
	+7V511avbOmEA96qgJXrZM6HpGuFX025DrrAIbrWXvQzy2209VxWzLGioOAkQBsFoDmRwdcG+Mr
	uvIUfE3PfJeoS35YylUZBUvBQsQ6dZ2vXjKvhSmk2ggDhlzzZds0Fo3VQ6ZdG1pq1U76imjoXqw
	NHV8yfjSs+GyzNRk73AuyRgcKjldYObZfF+Jm50tUtmH4rqciBN0V72zNx/i5qcuDdL0OufFS+t
	RMNdrkR9IVjut1qlxQeTjfwOodTj2/7ztV3/a8qSA8sKBkIoWB20WHpWnn09JVRxwaNQHJvmO4w
	KBjzV92MD+PcPCB/PGSdF5akFlQZ67uk71B82PEgHdE+AT+BL6T27cm6Zt0G9kdya53W+Vp6C/f
	mgZeyLmz/Aw==
X-Received: by 2002:a05:6214:4343:b0:921:de91:baa4 with SMTP id 6a1803df08f44-924358de4a6mr4440376d6.32.1797363031962;
        Tue, 15 Dec 2026 11:30:31 -0800 (PST)
Return-Path: <tgamblin@baylibre.com>
Received: from megalith.oryx-coho.ts.net ([2001:1970:3847:e000:e8bd:ca0f:c232:9f10])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9243581e516sm1607356d6.27.2026.12.15.11.30.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 11:30:31 -0800 (PST)
From: Trevor Gamblin <tgamblin@baylibre.com>
To: openembedded-core@lists.openembedded.org
Cc: raj.khem@gmail.com
Subject: [OE-core][PATCH] clang: default to the tune's -march and -mabi on RISC-V
Date: Tue, 15 Dec 2026 14:30:29 -0500
Message-ID: <20261215193029.4053691-1-tgamblin@baylibre.com>
X-Mailer: git-send-email 2.56.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 19:30:42 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252945
Content-Type: text/plain; charset="utf-8"

clang on the target defaults to rv64gc/lp64d (or rv32gc/ilp32d) whatever
the tune is, so with tunes such as rva23u64, it doesn't use the
extensions that the hardware has. An example with DEFAULTTUNE =
"rva23u64" in local.conf:

|root@qemuriscv64:~# clang --print-enabled-extensions
|clang version 23.1.7
|Target: riscv64-oe-linux
|Thread model: posix
|InstalledDir: /usr/bin
|Extensions enabled for the given RISC-V target
|
|    Name                 Version   Description
|    i                    2.1       'I' (Base Integer Instruction Set)
|    m                    2.0       'M' (Integer Multiplication and Division)
|    a                    2.1       'A' (Atomic Instructions)
|    f                    2.2       'F' (Single-Precision Floating-Point)
|    d                    2.2       'D' (Double-Precision Floating-Point)
|    c                    2.0       'C' (Compressed Instructions)
|    zicsr                2.0       'Zicsr' (CSRs)
|    zmmul                1.0       'Zmmul' (Integer Multiplication)
|    zaamo                1.0       'Zaamo' (Atomic Memory Operations)
|    zalrsc               1.0       'Zalrsc' (Load-Reserved/Store-Conditional)
|    zca                  1.0       'Zca' (part of the C extension, excluding compressed floating point loads/stores)
|    zcd                  1.0       'Zcd' (Compressed Double-Precision Floating-Point Instructions)
|
|Experimental extensions
|
|ISA String: rv64i2p1_m2p0_a2p1_f2p2_d2p2_c2p0_zicsr2p0_zmmul1p0_zaamo1p0_zalrsc1p0_zca1p0_zcd1p0
|root@qemuriscv64:~#

Add the CLANG_TUNE_CONFIG variable with an empty default, so that we can
indicate the options to be used for specific platforms. Then if it's
set, install ${TARGET_SYS}.cfg next to the clang binary specifying
'-march=${TUNE_CCARGS}'.

With the change, we see the same as above with 'clang
--print-enabled-extensions --no-default-config', while with 'clang
--print-enabled-extensions' we get the full list for rva23u64 (omitted
due to size). The config file being referenced in the latter case
(/usr/bin/riscv64-oe-linux.cfg) contains:

|root@qemuriscv64:~# cat /usr/bin/riscv64-oe-linux.cfg
|-march=rv64imafdcv_zic64b_zicbom_zicbop_zicboz_ziccamoa_ziccif_zicclsm_ziccrse_zicntr_zicond_zicsr_zifencei_zihintntl_zihintpause_zihpm_zimop_zmmul_za64rs_zaamo_zalrsc_zawrs_zfa_zfhmin_zca_zcb_zcd_zcmop_zba_zbb_zbs_zkt_zvbb_zve32f_z
|ve32x_zve64d_zve64f_zve64x_zvfhmin_zvkb_zvkt_zvl128b_zvl32b_zvl64b_supm -mabi=lp64d
|root@qemuriscv64:~#

AI-Generated: Uses Claude Code Opus 5.5
Signed-off-by: Trevor Gamblin <tgamblin@baylibre.com>
---
 meta/recipes-devtools/clang/clang_git.bb | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/meta/recipes-devtools/clang/clang_git.bb b/meta/recipes-devtools/clang/clang_git.bb
index 6c149945fd..f6adedbab9 100644
--- a/meta/recipes-devtools/clang/clang_git.bb
+++ b/meta/recipes-devtools/clang/clang_git.bb
@@ -116,6 +116,14 @@ do_install:append() {
     oe_multilib_header clang/Config/config.h
 }
 
+# Options for the target clang to use by default, from a config file for
+# its default triple. On RISC-V, the ABI also depends on the tune: the
+# no-float tunes use ilp32/lp64, which clang's default (ilp32d/lp64d)
+# doesn't match
+CLANG_TUNE_CONFIG ?= ""
+CLANG_TUNE_CONFIG:riscv32:class-target ?= "${TUNE_CCARGS}"
+CLANG_TUNE_CONFIG:riscv64:class-target ?= "${TUNE_CCARGS}"
+
 do_install:append:class-target () {
     if [ -n "${LLVM_LIBDIR_SUFFIX}" ]; then
         mkdir -p ${D}${nonarch_libdir}
@@ -127,6 +135,9 @@ do_install:append:class-target () {
         llvm-addr2line llvm-dwp llvm-size llvm-strings llvm-cov; do
         ln -sf $t ${D}${bindir}/${TARGET_PREFIX}$t
     done
+    if [ -n "${CLANG_TUNE_CONFIG}" ]; then
+        echo "${CLANG_TUNE_CONFIG}" > ${D}${bindir}/${TARGET_SYS}.cfg
+    fi
 }
 
 do_install:append:class-nativesdk () {
-- 
2.56.1

