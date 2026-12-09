Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.4379.1796797326178407217
 for <openembedded-core@lists.openembedded.org>;
 Tue, 08 Dec 2026 22:22:06 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=tDWs/2MQ;
 spf=pass (domain: gmail.com, ip: 74.125.82.175, mailfrom: rybczynska@gmail.com)
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38692f62b22so1206050eec.0
        for <openembedded-core@lists.openembedded.org>; Tue, 08 Dec 2026 22:22:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796797326; x=1797402126; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=XhGXbdBlbrBnoyoPD07UyOfkzT+YH5Lh8UQjLiBZk04=;
        b=tDWs/2MQ7n09RIegVukl/5ONgvXCnS00VjO/5wEsbfq/NX/BQ3+dTg1O3kYXVg0xWz
         jfNiJjJcN6eKTewsN55+4EhZ2+m2VpvStb1dSQAWAv2PQ8HYqq8fvVtC5zRcVwf8tkEy
         kEt6aq7WYuWH6oFkqdAe6ORQB+LiH0lMpU6DDYrk/Z7KUwBI2VSU/Z37zoxPX6o1g5vZ
         zRGOgkjvECq7ijLELtfkm77Po6OYUMnRJpkU0AQrcdp1k/daVX8DoBTQFaQS+lUaNY3C
         tW14gjePk/uwIa8a0+r2NPmEvhUCcTUxeaBZXL7zo0H2yMEYLd6ELaApayvLlfZMkaLj
         x5UQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796797326; x=1797402126;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XhGXbdBlbrBnoyoPD07UyOfkzT+YH5Lh8UQjLiBZk04=;
        b=P62GlEakw/G5wHYXWJBF8SUtSaG8roi+dBy42Qu7weYH6lLm21Rwzpe/+EHd/GMucb
         7q3NnlHbExStFam2vy4DS+5mgYz1Zq2mSN1Q/J0kK7ZhNvS/v3DhEwV7qd7vzxp63Xfx
         ijSStKKoQoI8X9VaI+w7iOJv33vnpE4KORVZLPZgmFi5Z2s4O7UTdSP4RTqyl+DxG1Ic
         S6OQmvIVbvWXrJd6l/AFppVmWGhSXuFr9gRq2KPTyM3c7JPkPl7pZJh1CULEZdAxAz+8
         lAo96wjN2zA7YQN9DCzuXN8mraJFm3ZN/n9TOI0fgtBUFm/1IJD9WKCCVLPw+cYC8BIR
         /Gag==
X-Gm-Message-State: AB4q+uFriaBYLOIA0Od/sQpinWBfpSsvFtJe1DFMIF8mzQ8b4ABj/AMb
	LCAS98XeENTnpMBYhwvk7+T+ooWY9u/9/LuHv/xpb1DTU9DLkqJydOiPo1mfXgjh
X-Gm-Gg: AZFdTZe2Sw8W/2jpegw7TiBXOnf6vsz9/gS3MJgKb12thw3A7xie7R/ClVZJniJeLE6
	5Krsl5nx14MBNoM0+MH0GcLL9ysU+j4wAquxmlfuXQZzQOL5XLw1565GooivFv8NkTdaIe1VwtZ
	Q+UpAP/wLtXrAj+30iQi1fM5WTSyG6MRJrlU2EQTpJ3F0kgj/i15BKdvtRcbMP7te5iFMyJK6vq
	HcUxKgGp9Fp6+Fc54Ni94rUuVhJxpOCv0AbGUy5VFs4pu8S3cpWs8g+pVYIY5TWWn1OjjlSgGak
	1+o4u82BtzTcezHunzXtl/DIbrBHREXKY+Puhex/awOOIWdv9C3yKnu4wUTHRPdy/MwhvI/rtY9
	NfnQSyLr4tJ6178BOijX5CNXTWLKCjiOuWCVTLiDPuFSJh//iH/Dn7rkTAw2JmwYf69dwYrlYkL
	1m320frcyo5copfimOig3ppQGxOkuTGt5QslaO5NXn9Gqmfgxs8jhSzIeyeYpridlghQ5HtJaVU
	PTS0qs25qoLmqtrx/LQw5TwDelzDu35TH+TUAtLjKvDBVTVyWNU/wka/92RXKFIFYG362V6xQwD
	R51c9s/F9pGz/eteEWvZqtnkAT+t9MEVv1M9Ls5YokWuODeZvCgdTwh7ALRtyLWQ8U3Op5XRxO6
	5C4Ox+WOzQ2drsVgZExujeIlyF+MtNLqeDPOqh0JILYuWzuSiPTE1IO+pUSLB28WxbVGsRQeumb
	n5
X-Received: by 2002:a05:7301:1407:b0:387:49ca:50e5 with SMTP id 5a478bee46e88-389bc522080mr1751056eec.20.1796797325448;
        Tue, 08 Dec 2026 22:22:05 -0800 (PST)
Return-Path: <rybczynska@gmail.com>
Received: from penguin.lxd (fs96f9c361.tkyc007.ap.nuro.jp. [150.249.195.97])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befc17c7sm5706592eec.22.2026.12.08.22.22.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 22:22:05 -0800 (PST)
From: Marta Rybczynska <rybczynska@gmail.com>
To: openembedded-core@lists.openembedded.org
Cc: adrian.freihofer@siemens.com,
	Marta Rybczynska <rybczynska@gmail.com>
Subject: [RFC][PATCH] uboot-sign: migrate from rsa2048 to rsa3072
Date: Wed,  9 Dec 2026 07:21:53 +0100
Message-Id: <20261209062153.7816-1-rybczynska@gmail.com>
X-Mailer: git-send-email 2.39.5
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 06:22:11 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252342
Content-Type: text/plain; charset="utf-8"

Increase the default RSA key size from 2048 to 3072 bits for FIT image signing.

This is not (yet) a migration to post-quantum.

Background:
Security organizations recomment moving to larger RSA sizes, for example:
- NIST SP 800-57 Part 1 Rev. 5 beyond 2030
- ANSSI-PG-083 v3.00 considers it already the best practice

Given the lifetime of embedded devices, we should already consider the situation
beyond 2030. This length is already supported by U-Boot without changes to the FIT
format.

References:
- NIST SP800 https://doi.org/10.6028/NIST.SP.800-57pt1r5
- ANSSI guide https://messervices.cyber.gouv.fr/documents-guides/anssi-guide-mecanismes-crypto-3.00.pdf

Signed-off-by: Marta Rybczynska <rybczynska@gmail.com>
---
 meta/classes-recipe/uboot-sign.bbclass   |  4 ++--
 meta/conf/image-fitimage.conf            |  4 ++--
 meta/lib/oeqa/selftest/cases/fitimage.py | 14 +++++++-------
 3 files changed, 11 insertions(+), 11 deletions(-)

diff --git a/meta/classes-recipe/uboot-sign.bbclass b/meta/classes-recipe/uboot-sign.bbclass
index 1aa7e04f4d..32b076bfbe 100644
--- a/meta/classes-recipe/uboot-sign.bbclass
+++ b/meta/classes-recipe/uboot-sign.bbclass
@@ -83,13 +83,13 @@ UBOOT_FIT_MKIMAGE_EXTRA_OPTS ?= ""
 UBOOT_FIT_HASH_ALG ?= "sha256"
 
 # U-Boot fitImage Signature Algo
-UBOOT_FIT_SIGN_ALG ?= "rsa2048"
+UBOOT_FIT_SIGN_ALG ?= "rsa3072"
 
 # Generate keys for signing U-Boot fitImage
 UBOOT_FIT_GENERATE_KEYS ?= "0"
 
 # Size of private keys in number of bits
-UBOOT_FIT_SIGN_NUMBITS ?= "2048"
+UBOOT_FIT_SIGN_NUMBITS ?= "3072"
 
 # args to openssl genrsa (Default is just the public exponent)
 UBOOT_FIT_KEY_GENRSA_ARGS ?= "-F4"
diff --git a/meta/conf/image-fitimage.conf b/meta/conf/image-fitimage.conf
index e712e8bae5..5414bdcfd5 100644
--- a/meta/conf/image-fitimage.conf
+++ b/meta/conf/image-fitimage.conf
@@ -8,7 +8,7 @@ FIT_DESC ?= "Kernel fitImage for ${DISTRO_NAME}/${PV}/${MACHINE}"
 FIT_HASH_ALG ?= "sha256"
 
 # Kernel fitImage Signature Algo
-FIT_SIGN_ALG ?= "rsa2048"
+FIT_SIGN_ALG ?= "rsa3072"
 
 # Kernel / U-Boot fitImage Padding Algo
 FIT_PAD_ALG ?= "pkcs-1.5"
@@ -17,7 +17,7 @@ FIT_PAD_ALG ?= "pkcs-1.5"
 FIT_GENERATE_KEYS ?= "0"
 
 # Size of private keys in number of bits
-FIT_SIGN_NUMBITS ?= "2048"
+FIT_SIGN_NUMBITS ?= "3072"
 
 # args to openssl genrsa (Default is just the public exponent)
 FIT_KEY_GENRSA_ARGS ?= "-F4"
diff --git a/meta/lib/oeqa/selftest/cases/fitimage.py b/meta/lib/oeqa/selftest/cases/fitimage.py
index ee7f52e1ca..e30aa95d44 100644
--- a/meta/lib/oeqa/selftest/cases/fitimage.py
+++ b/meta/lib/oeqa/selftest/cases/fitimage.py
@@ -25,7 +25,7 @@ class BbVarsMockGenKeys:
             'FIT_KEY_REQ_ARGS': "-batch -new",
             'FIT_KEY_SIGN_PKCS': "-x509",
             'FIT_SIGN_INDIVIDUAL': sign_ind,
-            'FIT_SIGN_NUMBITS': "2048",
+            'FIT_SIGN_NUMBITS': "3072",
             'UBOOT_SIGN_ENABLE': sign_enabled,
             'UBOOT_SIGN_IMG_KEYNAME': img_keyname,
             'UBOOT_SIGN_KEYDIR': keydir,
@@ -61,7 +61,7 @@ class FitImageTestCase(OESelftestTestCase):
     """
 
     MKIMAGE_HASH_LENGTHS = { 'sha256': 64, 'sha384': 96, 'sha512': 128 }
-    MKIMAGE_SIGNATURE_LENGTHS = { 'rsa2048': 512 }
+    MKIMAGE_SIGNATURE_LENGTHS = { 'rsa2048': 512, 'rsa3072' : 768 }
 
     # Machine-specific bitbake variable settings for OE-core machines.
     # Each entry maps a MACHINE name to the bitbake config lines that tests need
@@ -261,7 +261,7 @@ class FitImageTestCase(OESelftestTestCase):
         """
 
         # Define some variables which are usually defined by image-fitimage.conf
-        fit_sign_numbits = bb_vars.get('FIT_SIGN_NUMBITS', "2048")
+        fit_sign_numbits = bb_vars.get('FIT_SIGN_NUMBITS', "3072")
         fit_key_genrsa_args = bb_vars.get('FIT_KEY_GENRSA_ARGS', "-F4")
         fit_key_req_args =  bb_vars.get('FIT_KEY_REQ_ARGS', "-batch -new")
         fit_key_sign_pkcs = bb_vars.get('FIT_KEY_SIGN_PKCS', "-x509")
@@ -1520,9 +1520,9 @@ class FitImagePyTests(KernelFitImageBase):
             'FIT_LINUX_BIN': "linux.bin",
             'FIT_OS': "linux",
             'FIT_PAD_ALG': "pkcs-1.5",
-            'FIT_SIGN_ALG': "rsa2048",
+            'FIT_SIGN_ALG': "rsa3072",
             'FIT_SIGN_INDIVIDUAL': "0",
-            'FIT_SIGN_NUMBITS': "2048",
+            'FIT_SIGN_NUMBITS': "3072",
             'FIT_SUPPORTED_INITRAMFS_FSTYPES': "cpio.lz4 cpio.lzo cpio.lzma cpio.xz cpio.zst cpio.gz ext2.gz cpio",
             'FIT_UBOOT_ENV': "",
             # kernel.bbclass
@@ -2119,12 +2119,12 @@ class UBootFitImageTests(FitImageTestCase):
             signature {
                 key-the-kernel-image-key {
                 required = "image";
-                algo = "sha256,rsa2048";
+                algo = "sha256,rsa3072";
                 ...
             };
             key-the-kernel-config-key {
                 required = "conf";
-                algo = "sha256,rsa2048";
+                algo = "sha256,rsa3072";
                 ...
             };
         };
-- 
2.39.5

