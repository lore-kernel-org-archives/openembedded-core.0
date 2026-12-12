Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.34050.1797077509358469531
 for <openembedded-core@lists.openembedded.org>;
 Sat, 12 Dec 2026 04:11:49 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=Itu4F271;
 spf=pass (domain: gmail.com, ip: 209.85.210.181, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8e9cec84da4so244178b3a.3
        for <openembedded-core@lists.openembedded.org>; Sat, 12 Dec 2026 04:11:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797077509; x=1797682309; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6MDm5rSNt4G/55MHpswmmQqChqjlTuqSKSMZTAghFaM=;
        b=Itu4F2713VUH9eGxkPROE83UbgES3e3VLc7R+4RAwddsPVbRSiaEWvct71HNSUnnoJ
         aZbG6UOqUhYP32Xawjd6YPkiZMLJKBmQvFc7p6cY2wyAc7wdbvucLbQDHONgN2tO4+Y5
         SM3eg/UPRN/dyhGaefVM6iB0X2YRgmQWxNEkV82OSa/JvLku8E09n0jPHjQGvua2k3YM
         R2GAwx+b5G0eb58cP49+nTFgamgk7ZOONl4BIjzb8YsgGN4U5j+mMEul2DM9LH59x72E
         PEc1RsGPyYM5r7ewJfa4N/b7/ajUEMlibTiupLxZNsOyPsI4nCJAw+orl5BnZwwhPeJ+
         zWtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797077509; x=1797682309;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6MDm5rSNt4G/55MHpswmmQqChqjlTuqSKSMZTAghFaM=;
        b=FvKveubw3tKsQlutz8eQ6nN/bekzdcmeQ3F12RtpT8S8aneh9YSe7e1GFONvM4dTF5
         wfqY3KA+hJaCdyR4kfWQ93xUeF+07QCkHWAxx7Mr3sDwua6RpwfIU/Ey7FaF6MkJkuKY
         xjWZ2Wwtq+Cz3juKWzLXWtEnY+uBkqhH6ulWsKzATc0+JoAua1DpAYp92KkkYhjHp+tC
         6Ze2pyLtKYN8lBetckbh5hw1r4PHKEnNXroPbwd4nv+1RifKGFRFmI+xOyhskjw/WIiR
         LXWkhep0jso6lrr+VN3sLFCX1kNOUSN3Xbbw2yHmoTlfistETrSOgWK2ymbznsemqtRc
         Ojpw==
X-Gm-Message-State: AB4q+uGEgTJIgLNQLLXbYKcfAlNp1lnp0LueQPrlcWa3DrqWhX7//6dU
	AthEIB5wZ5TXU505TaVpRN8Nv6EOpbKO5n/+Gx7UQpYdSD7urGtEV2WBzPU3Tg==
X-Gm-Gg: AZFdTZfhwPchouRjOCMmamiYTmvIPAcRpIUaiRbERrdLX5ySctkHZ2tUjRM3Nb5IpEo
	GQLslpvpjvdvuRPlp1tEz8nEG9kDXrvTpuOyEMBcik+PdtPeFEOKkL+gnUcsflhp6nICgRDmtVi
	eW60SsY/fVU7wZkcikforT0+oF5b5WKsE/IZZn/fUjQLv6kc13FCiQOyS1QkQOjFZKrQ2DSl5sJ
	xgwxLgIm0uMc+c19o7+sKULGT6VTH4Ma+vC0D31q2oo5U0EVdRnpPOl/X5Y3tL87Tetcf2fman5
	eQSiyphmGuXcgChf0tKfBsU7nFoe/YigQP3/979iBb2X7FhZ9oxgQUl+8mu7/TF/jWMkF4QHhEa
	mvDbdIS+OledpBZKfwYMw+eIZuZeqRolQQZQMDVj2qvsnuws1oalBDyMaBZ+Vj/oozAAGwjds0H
	xaVPHgstG0aGlgasswn5E+o///U0JGYG43UPweE5CpGSbLP8w9Fd7frQAtzW53fTRlg9fw2RvCs
	z5vfowr6/baNmUI5JQR4Uc4RY9T/qg2PtzTlvIenJ+032Xf9qpKcyXOi0gYOzYb5xEs7Zkv480m
	b8fDxNM5I2gb8hn3j4pFdpbNSuJEGbGDO/s16/ew5V7BRYOORhwQB2Zj43B1wqJ2XMvdGK93ikz
	BzRnjPqQRQQIPXsSWrK39K8RczA==
X-Received: by 2002:a05:6a00:4f87:b0:8e1:db8a:55d7 with SMTP id d2e1a72fcca58-8e981278699mr1206724b3a.8.1797077508695;
        Sat, 12 Dec 2026 04:11:48 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.216.252])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea448adc28sm139774b3a.10.2026.12.12.04.11.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 04:11:48 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-core@lists.openembedded.org
Cc: Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [OE-core][PATCH 2/6] libgcrypt: upgrade 1.12.4 -> 1.12.5
Date: Sun, 13 Dec 2026 01:11:31 +1300
Message-ID: <20261212121135.416772-2-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261212121135.416772-1-ankur.tyagi85@gmail.com>
References: <20261212121135.416772-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sat, 12 Dec 2026 12:11:54 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252696
Content-Type: text/plain; charset="utf-8"

From: Ankur Tyagi <ankur.tyagi85@gmail.com>

License-Update: added cipher/poly1305-riscv-v.c

Also refresh patch for new version.

Changelog:
  - Fix macOS build and enable asm implementations.
  - Fix poly1305-p10 wrong tag calculation for some inputs.
  - Make sure GCRYCTL_CLOSE_RANDOM_DEVICE also finishs the nonce
    buffer.
  - Fix implicit rejection key in decapsulation of sntrup761.
  - Fix keygrip computation for SAFECURVE when using compressed point
    format.
  - Use GCRYECC_FLAG_LEAST_LEAK for KEM ECDH.
  - Fix key generation without a seed for ML-DSA.
  - Fix NULL pointer dereference in mpi_invm for a 0.
  - Validate input public key in elg_verify.
  - Avoid calling BUG for a corrupted s-expression list.
  - Fix DHKEM constant for the one with X448.
  - Validate public key when encrypting with Classic curves.
* Performance:
  - aes: Various RISCV improvements.
  - chacha20: Add RISC-V Zvkb intrinsics implementation.
  - sha1: Add RISC-V Zvkb intrinsics implementation.
  - Allow key generation using standard strong random for Kyber when
    using the transient-key flag.
  - Many more performance improvements, in particular for RISCV.
* Other:
  - dilithium: Allow for an empty label parameter.
    [rC57d00b4121,T8517]
  - dilithium: Allow signing from unexpanded private key.
  - salsa20: Allow setting block counter with 16-byte IV.
  - Allow zero size allocation for malloc and malloc_secure.
  - Add input validations of FIPS-203 to ML-KEM.
  - Add some more tests to the testdrv tool.
  - Add OIDs for AESWRAP and GCRY_PK_MLKEM.

Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 .../libgcrypt/files/no-bench-slope.patch               | 10 +++++-----
 .../{libgcrypt_1.12.4.bb => libgcrypt_1.12.5.bb}       |  4 ++--
 2 files changed, 7 insertions(+), 7 deletions(-)
 rename meta/recipes-support/libgcrypt/{libgcrypt_1.12.4.bb => libgcrypt_1.12.5.bb} (92%)

diff --git a/meta/recipes-support/libgcrypt/files/no-bench-slope.patch b/meta/recipes-support/libgcrypt/files/no-bench-slope.patch
index 907aa0999d..541a8b59e9 100644
--- a/meta/recipes-support/libgcrypt/files/no-bench-slope.patch
+++ b/meta/recipes-support/libgcrypt/files/no-bench-slope.patch
@@ -1,4 +1,4 @@
-From 24172e2cac95d2f4d66ce55575ff14bd23e48674 Mon Sep 17 00:00:00 2001
+From 2a523c303f3a8abd3fde8bd8f3f0fb0ff66092d0 Mon Sep 17 00:00:00 2001
 From: Ross Burton <ross.burton@arm.com>
 Date: Fri, 9 Sep 2022 11:13:37 +0100
 Subject: [PATCH] libgcrypt: disable bench-slope test case
@@ -15,12 +15,12 @@ Signed-off-by: Ross Burton <ross.burton@arm.com>
  1 file changed, 1 deletion(-)
 
 diff --git a/tests/testdrv.c b/tests/testdrv.c
-index bffa3cc..a228a28 100644
+index 6aa6f1c..2a89b4d 100644
 --- a/tests/testdrv.c
 +++ b/tests/testdrv.c
-@@ -79,7 +79,6 @@ static struct {
-    { "t-mlkem"     },
-    { "t-mldsa"     },
+@@ -83,7 +83,6 @@ static struct {
+    { "t-sntrup761" },
+    { "t-kem"       },
     { "benchmark"   },
 -   { "bench-slope" },
     { "hashtest-6g", "hashtest", "--hugeblock --gigs 6 SHA1 SHA256 SHA512 "
diff --git a/meta/recipes-support/libgcrypt/libgcrypt_1.12.4.bb b/meta/recipes-support/libgcrypt/libgcrypt_1.12.5.bb
similarity index 92%
rename from meta/recipes-support/libgcrypt/libgcrypt_1.12.4.bb
rename to meta/recipes-support/libgcrypt/libgcrypt_1.12.5.bb
index 1b2b1dc13b..4842d0af7d 100644
--- a/meta/recipes-support/libgcrypt/libgcrypt_1.12.4.bb
+++ b/meta/recipes-support/libgcrypt/libgcrypt_1.12.5.bb
@@ -12,7 +12,7 @@ LICENSE:${PN}-dev = "GPL-2.0-or-later AND LGPL-2.1-or-later"
 
 LIC_FILES_CHKSUM = "file://COPYING;md5=570a9b3749dd0463a1778803b12a6dce \
                     file://COPYING.LIB;md5=4bf661c1e3793e55c8d1051bc5e0ae21 \
-                    file://LICENSES;md5=47e346a71a2593d19f741408407fe91f \
+                    file://LICENSES;md5=382d1502190eca7e776cfe96e97a0b81 \
                     "
 
 DEPENDS = "libgpg-error"
@@ -26,7 +26,7 @@ SRC_URI = "${GNUPG_MIRROR}/libgcrypt/libgcrypt-${PV}.tar.bz2 \
            file://no-bench-slope.patch \
            file://run-ptest \
            "
-SRC_URI[sha256sum] = "d77f68f48879510e79a2f65977ccc68981781ea0923e5bdffac2a193ea3d660e"
+SRC_URI[sha256sum] = "e44f3071bd66b6b06b7982af42bef28001984f7ea240f9fa74b575202686cbdd"
 
 BINCONFIG = "${bindir}/libgcrypt-config"
 
