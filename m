Received: from a27-191.smtp-out.us-west-2.amazonses.com (a27-191.smtp-out.us-west-2.amazonses.com [54.240.27.191])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.94997.1797317274436933835
 for <openembedded-core@lists.openembedded.org>;
 Mon, 14 Dec 2026 22:47:54 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@yoctoproject.org header.s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky header.b=BEdTPj06;
 dkim=pass header.i=@amazonses.com header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=wK3hnycL;
 spf=pass (domain: us-west-2.amazonses.com, ip: 54.240.27.191, mailfrom: 010101a278752875-40a7d8cc-472c-4153-b23d-eee33fafdadd-000000@us-west-2.amazonses.com)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky; d=yoctoproject.org;
	t=1797317273;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date;
	bh=KYQNZpN8K9AClDsP+4gCZjFYzlDPlLpPd/URmelqt/I=;
	b=BEdTPj067/0U0cFC7k4/j0fz4uVthrzJKCNN4bXLJa4K+W2zF0Tst3f5BFsgO4OC
	EvGCpRNL7MDL4A4NVhWfay9cUGPKFEgBjS324ptf8aVTg+nf02NAPDMwWNT272miCwf
	oKXq8FtPvyStmyfuMtE3evLvhGf3ck52CgJTPuYc=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1797317273;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date:Feedback-ID;
	bh=KYQNZpN8K9AClDsP+4gCZjFYzlDPlLpPd/URmelqt/I=;
	b=wK3hnycLhHNYuee8zyhnaGdk6jj7SjIyok6w9LTGO2Oexo0EWlDMfgCKCiLy7khN
	UUNMhSZsW7EGVibmja0wRuX+F+J9EaULKHiHHLhE74ZNDPuIrXdkCDAaLhAXdVXKgw5
	wlBnFh9SCbDNzoMbJKqon/cGKKqF2E+AFZyPW9yk=
Content-Type: multipart/mixed; boundary="===============5746298158334831471=="
MIME-Version: 1.0
From: auh@yoctoproject.org
To: Joshua Watt <JPEWhacker@gmail.com>
Cc: openembedded-core@lists.openembedded.org
Subject: [AUH] python3-pycryptodome: upgrading to 4.8.0 SUCCEEDED
Message-ID: <010101a278752875-40a7d8cc-472c-4153-b23d-eee33fafdadd-000000@us-west-2.amazonses.com>
Date: Tue, 15 Dec 2026 06:47:53 +0000
Feedback-ID: ::1.us-west-2.9np3MYPs3fEaOBysGKSlUD4KtcmPijcmS9Az2Hwf7iQ=:AmazonSES
X-SES-Outgoing: 2026.12.15-54.240.27.191
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 06:48:04 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252863

--===============5746298158334831471==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Hello,

this email is a notification from the Auto Upgrade Helper
that the automatic attempt to upgrade the recipe(s) *python3-pycryptodome* to *4.8.0* has Succeeded.

Next steps:
    - apply the patch: git am 0001-python3-pycryptodome-upgrade-4.7.0-4.8.0.patch
    - check the changes to upstream patches and summarize them in the commit message,
    - compile an image that contains the package
    - perform some basic sanity tests
    - amend the patch and sign it off: git commit -s --reset-author --amend
    - send it to the appropriate mailing list

Alternatively, if you believe the recipe should not be upgraded at this time,
you can fill RECIPE_NO_UPDATE_REASON in respective recipe file so that
automatic upgrades would no longer be attempted.

Please review the attached files for further information and build/update failures.
Any problem please file a bug at https://bugzilla.yoctoproject.org/enter_bug.cgi?product=Automated%20Update%20Handler

Regards,
The Upgrade Helper

-- >8 --
From 95f73904e6ced3a7a20d56401630b44ab97c0262 Mon Sep 17 00:00:00 2001
From: Upgrade Helper <auh@yoctoproject.org>
Date: Tue, 15 Dec 2026 05:45:30 +0000
Subject: [PATCH] python3-pycryptodome: upgrade 4.7.0 -> 4.8.0

4.8.0 (13 December 2026)

New features
------------

Resolved issues
---------------
---
 ...hon3-pycryptodome_4.7.0.bb => python3-pycryptodome_4.8.0.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta/recipes-devtools/python/{python3-pycryptodome_4.7.0.bb => python3-pycryptodome_4.8.0.bb} (91%)

diff --git a/meta/recipes-devtools/python/python3-pycryptodome_4.7.0.bb b/meta/recipes-devtools/python/python3-pycryptodome_4.8.0.bb
similarity index 91%
rename from meta/recipes-devtools/python/python3-pycryptodome_4.7.0.bb
rename to meta/recipes-devtools/python/python3-pycryptodome_4.8.0.bb
index c5692f42dd..e186aced44 100644
--- a/meta/recipes-devtools/python/python3-pycryptodome_4.7.0.bb
+++ b/meta/recipes-devtools/python/python3-pycryptodome_4.8.0.bb
@@ -31,6 +31,6 @@ FILES:${PN}-tests = " \
 BBCLASSEXTEND = "native nativesdk"
 inherit python_setuptools_build_meta
 
-SRC_URI[sha256sum] = "64bca4827d2cd3aa068645da98195797283b0ff5a1a4171576539bb537ccda55"
+SRC_URI[sha256sum] = "5b3f2e89b0c2850ece98c8df35aac1b7b5fece17a48bf09b2cab04c64662c562"
 
 CVE_PRODUCT = "pycryptodome:pycryptodome"
-- 
2.47.1


--===============5746298158334831471==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff-full.txt"

packages/x86-64-v3-poky-linux/python3-pycryptodome: SRC_URI changed from "https://files.pythonhosted.org/packages/source/p/pycryptodome/pycryptodome-4.7.0.tar.gz" to "https://files.pythonhosted.org/packages/source/p/pycryptodome/pycryptodome-4.8.0.tar.gz"
packages/x86-64-v3-poky-linux/python3-pycryptodome: PV changed from "4.7.0" to "4.8.0"
packages/x86-64-v3-poky-linux/python3-pycryptodome: PKGV changed from 4.7.0 [default] to 4.8.0 [default]
packages/x86-64-v3-poky-linux/python3-pycryptodome/python3-pycryptodome-dbg: PKGSIZE changed from 5672000 to 5739176 (+1%)
packages/x86-64-v3-poky-linux/python3-pycryptodome/python3-pycryptodome-dbg: PV changed from "4.7.0" to "4.8.0"
packages/x86-64-v3-poky-linux/python3-pycryptodome/python3-pycryptodome-dbg: FILELIST: added "/usr/lib/python3.15/site-packages/Crypto/Cipher/.debug/_raw_ascon.abi3-x86_64-linux-gnu.so /usr/lib/python3.15/site-packages/Crypto/Hash/.debug/_ascon.abi3-x86_64-linux-gnu.so"
packages/x86-64-v3-poky-linux/python3-pycryptodome/python3-pycryptodome-dbg: PKGV changed from 4.7.0 [default] to 4.8.0 [default]
packages/x86-64-v3-poky-linux/python3-pycryptodome/python3-pycryptodome-dev: PV changed from "4.7.0" to "4.8.0"
packages/x86-64-v3-poky-linux/python3-pycryptodome/python3-pycryptodome-dev: PKGV changed from 4.7.0 [default] to 4.8.0 [default]
packages/x86-64-v3-poky-linux/python3-pycryptodome/python3-pycryptodome-doc: PV changed from "4.7.0" to "4.8.0"
packages/x86-64-v3-poky-linux/python3-pycryptodome/python3-pycryptodome-doc: PKGV changed from 4.7.0 [default] to 4.8.0 [default]
packages/x86-64-v3-poky-linux/python3-pycryptodome/python3-pycryptodome-locale: PV changed from "4.7.0" to "4.8.0"
packages/x86-64-v3-poky-linux/python3-pycryptodome/python3-pycryptodome-locale: PKGV changed from 4.7.0 [default] to 4.8.0 [default]
packages/x86-64-v3-poky-linux/python3-pycryptodome/python3-pycryptodome-src: PKGSIZE changed from 1550553 to 1570808 (+1%)
packages/x86-64-v3-poky-linux/python3-pycryptodome/python3-pycryptodome-src: PV changed from "4.7.0" to "4.8.0"
packages/x86-64-v3-poky-linux/python3-pycryptodome/python3-pycryptodome-src: FILELIST: directory renamed /usr/src/debug/python3-pycryptodome/4.7.0/src/mldsa-native/src -> /usr/src/debug/python3-pycryptodome/4.8.0/src/mldsa-native/src, directory renamed /usr/src/debug/python3-pycryptodome/4.7.0/src/mlkem-native/src -> /usr/src/debug/python3-pycryptodome/4.8.0/src/mlkem-native/src, directory renamed /usr/src/debug/python3-pycryptodome/4.7.0/src/mlkem-native/src/fips202 -> /usr/src/debug/python3-pycryptodome/4.8.0/src/mlkem-native/src/fips202, directory renamed /usr/src/debug/python3-pycryptodome/4.7.0/src/mldsa-native/src/fips202 -> /usr/src/debug/python3-pycryptodome/4.8.0/src/mldsa-native/src/fips202, removed "/usr/src/debug/python3-pycryptodome/4.7.0/src/ec_field.h /usr/src/debug/python3-pycryptodome/4.7.0/src/ARC2.c /usr/src/debug/python3-pycryptodome/4.7.0/src/blake2.c /usr/src/debug/python3-pycryptodome/4.7.0/src/blake2b.c /usr/src/debug/python3-pycryptodome/4.7.0/src/ec_special.
 h /usr/src/debug/python3-pycryptodome/4.7.0/src/AES.c /usr/src/debug/python3-pycryptodome/4.7.0/src/DES.c /usr/src/debug/python3-pycryptodome/4.7.0/src/Salsa20.c /usr/src/debug/python3-pycryptodome/4.7.0/src/slhdsa.c /usr/src/debug/python3-pycryptodome/4.7.0/src/chacha20.c /usr/src/debug/python3-pycryptodome/4.7.0/src/DES3.c /usr/src/debug/python3-pycryptodome/4.7.0/src/SHA512.c /usr/src/debug/python3-pycryptodome/4.7.0/src/block_common.c /usr/src/debug/python3-pycryptodome/4.7.0/src/scrypt.c /usr/src/debug/python3-pycryptodome/4.7.0/src/nat_rows.c /usr/src/debug/python3-pycryptodome/4.7.0/src/argon2.c /usr/src/debug/python3-pycryptodome/4.7.0/src/keccak_x4_avx2.c /usr/src/debug/python3-pycryptodome/4.7.0/src/salsa20_core.h /usr/src/debug/python3-pycryptodome/4.7.0/src/pkcs1_decode.c /usr/src/debug/python3-pycryptodome/4.7.0/src/blowfish_init.c /usr/src/debug/python3-pycryptodome/4.7.0/src/endianess.h /usr/src/debug/python3-pycryptodome/4.7.0/src/aegis_aesni.c /usr/src/debug/python3
 -pycryptodome/4.7.0/src/poly1305.c /usr/src/debug/python3-pycryptodome/4.7.0/src/block_base.h /usr/src/debug/python3-pycryptodome/4.7.0/src/keccak.c /usr/src/debug/python3-pycryptodome/4.7.0/src/hash_SHA2_template.c /usr/src/debug/python3-pycryptodome/4.7.0/src/slhdsa_shani.c /usr/src/debug/python3-pycryptodome/4.7.0/src/blowfish_eks.c /usr/src/debug/python3-pycryptodome/4.7.0/src/ec_nat_module.c /usr/src/debug/python3-pycryptodome/4.7.0/src/mldsa.c /usr/src/debug/python3-pycryptodome/4.7.0/src/k12_avx2_bmi2.c /usr/src/debug/python3-pycryptodome/4.7.0/src/nat_mod.c /usr/src/debug/python3-pycryptodome/4.7.0/src/AESNI.c /usr/src/debug/python3-pycryptodome/4.7.0/src/argon2_avx2_bmi2.c /usr/src/debug/python3-pycryptodome/4.7.0/src/Salsa20_avx2_bmi2.c /usr/src/debug/python3-pycryptodome/4.7.0/src/SHA224_shani.c /usr/src/debug/python3-pycryptodome/4.7.0/src/SHA256_shani.c /usr/src/debug/python3-pycryptodome/4.7.0/src/SHA384.c /usr/src/debug/python3-pycryptodome/4.7.0/src/ed25519_table.h /
 usr/src/debug/python3-pycryptodome/4.7.0/src/ghash_clmul.c /usr/src/debug/python3-pycryptodome/4.7.0/src/ec_common.h /usr/src/debug/python3-pycryptodome/4.7.0/src/blowfish.c /usr/src/debug/python3-pycryptodome/4.7.0/src/raw_ofb.c /usr/src/debug/python3-pycryptodome/4.7.0/src/blake2s.c /usr/src/debug/python3-pycryptodome/4.7.0/src/ec_common.c /usr/src/debug/python3-pycryptodome/4.7.0/src/SHA256.c /usr/src/debug/python3-pycryptodome/4.7.0/src/raw_ocb.c /usr/src/debug/python3-pycryptodome/4.7.0/src/raw_cfb.c /usr/src/debug/python3-pycryptodome/4.7.0/src/ec_nat.c /usr/src/debug/python3-pycryptodome/4.7.0/src/mldsa_avx2_bmi2.c /usr/src/debug/python3-pycryptodome/4.7.0/src/raw_cbc.c /usr/src/debug/python3-pycryptodome/4.7.0/src/ec_nat.h /usr/src/debug/python3-pycryptodome/4.7.0/src/nat_bmi2_adx.c /usr/src/debug/python3-pycryptodome/4.7.0/src/MD4.c /usr/src/debug/python3-pycryptodome/4.7.0/src/aegis.c /usr/src/debug/python3-pycryptodome/4.7.0/src/pq_fips202.h /usr/src/debug/python3-pycrypt
 odome/4.7.0/src/aegis.h /usr/src/debug/python3-pycryptodome/4.7.0/src/ghash_portable.c /usr/src/debug/python3-pycryptodome/4.7.0/src/hash_SHA2_compress_shani.c /usr/src/debug/python3-pycryptodome/4.7.0/src/cpuid.c /usr/src/debug/python3-pycryptodome/4.7.0/src/des_tables.h /usr/src/debug/python3-pycryptodome/4.7.0/src/mod25519.c /usr/src/debug/python3-pycryptodome/4.7.0/src/nat.c /usr/src/debug/python3-pycryptodome/4.7.0/src/nat_ct.h /usr/src/debug/python3-pycryptodome/4.7.0/src/nat.h /usr/src/debug/python3-pycryptodome/4.7.0/src/nat_prime.c /usr/src/debug/python3-pycryptodome/4.7.0/src/CAST.c /usr/src/debug/python3-pycryptodome/4.7.0/src/curve448.c /usr/src/debug/python3-pycryptodome/4.7.0/src/curve448.h /usr/src/debug/python3-pycryptodome/4.7.0/src/ed448.c /usr/src/debug/python3-pycryptodome/4.7.0/src/aegis_portable.c /usr/src/debug/python3-pycryptodome/4.7.0/src/ed448.h /usr/src/debug/python3-pycryptodome/4.7.0/src/SHA224.c /usr/src/debug/python3-pycryptodome/4.7.0/src/raw_ecb.c /
 usr/src/debug/python3-pycryptodome/4.7.0/src/MD2.c /usr/src/debug/python3-pycryptodome/4.7.0/src/common.h /usr/src/debug/python3-pycryptodome/4.7.0/src/k12.c /usr/src/debug/python3-pycryptodome/4.7.0/src/ARC4.c /usr/src/debug/python3-pycryptodome/4.7.0/src/ec_nat_bmi2_adx.c /usr/src/debug/python3-pycryptodome/4.7.0/src/mlkem.c /usr/src/debug/python3-pycryptodome/4.7.0/src/MD5.c /usr/src/debug/python3-pycryptodome/4.7.0/src/nat_gcd.c /usr/src/debug/python3-pycryptodome/4.7.0/src/chacha20_avx2_bmi2.c /usr/src/debug/python3-pycryptodome/4.7.0/src/slhdsa_avx2_bmi2.c /usr/src/debug/python3-pycryptodome/4.7.0/src/SHA1.c /usr/src/debug/python3-pycryptodome/4.7.0/src/siphash.h /usr/src/debug/python3-pycryptodome/4.7.0/src/aegis_simd.c /usr/src/debug/python3-pycryptodome/4.7.0/src/nat_div.c /usr/src/debug/python3-pycryptodome/4.7.0/src/curve25519.c /usr/src/debug/python3-pycryptodome/4.7.0/src/RIPEMD160.c /usr/src/debug/python3-pycryptodome/4.7.0/src/curve25519.h /usr/src/debug/python3-pycry
 ptodome/4.7.0/src/mlkem_avx2_bmi2.c /usr/src/debug/python3-pycryptodome/4.7.0/src/strxor.c /usr/src/debug/python3-pycryptodome/4.7.0/src/base64.c /usr/src/debug/python3-pycryptodome/4.7.0/src/mlkem_fips202.h /usr/src/debug/python3-pycryptodome/4.7.0/src/ed25519.c /usr/src/debug/python3-pycryptodome/4.7.0/src/ed25519.h /usr/src/debug/python3-pycryptodome/4.7.0/src/raw_xts.c /usr/src/debug/python3-pycryptodome/4.7.0/src/mldsa_fips202.h /usr/src/debug/python3-pycryptodome/4.7.0/src/keccak_avx2_bmi2.c /usr/src/debug/python3-pycryptodome/4.7.0/src/hash_SHA2_compress_portable.c /usr/src/debug/python3-pycryptodome/4.7.0/src/raw_ctr.c /usr/src/debug/python3-pycryptodome/4.7.0/src/cast5.c /usr/src/debug/python3-pycryptodome/4.7.0/src/sha256_x8_avx2.c", added "/usr/src/debug/python3-pycryptodome/4.8.0/src/ec_field.h /usr/src/debug/python3-pycryptodome/4.8.0/src/ARC2.c /usr/src/debug/python3-pycryptodome/4.8.0/src/blake2.c /usr/src/debug/python3-pycryptodome/4.8.0/src/blake2b.c /usr/src/debug/
 python3-pycryptodome/4.8.0/src/ec_special.h /usr/src/debug/python3-pycryptodome/4.8.0/src/AES.c /usr/src/debug/python3-pycryptodome/4.8.0/src/DES.c /usr/src/debug/python3-pycryptodome/4.8.0/src/Salsa20.c /usr/src/debug/python3-pycryptodome/4.8.0/src/slhdsa.c /usr/src/debug/python3-pycryptodome/4.8.0/src/chacha20.c /usr/src/debug/python3-pycryptodome/4.8.0/src/DES3.c /usr/src/debug/python3-pycryptodome/4.8.0/src/SHA512.c /usr/src/debug/python3-pycryptodome/4.8.0/src/block_common.c /usr/src/debug/python3-pycryptodome/4.8.0/src/scrypt.c /usr/src/debug/python3-pycryptodome/4.8.0/src/nat_rows.c /usr/src/debug/python3-pycryptodome/4.8.0/src/argon2.c /usr/src/debug/python3-pycryptodome/4.8.0/src/keccak_x4_avx2.c /usr/src/debug/python3-pycryptodome/4.8.0/src/salsa20_core.h /usr/src/debug/python3-pycryptodome/4.8.0/src/pkcs1_decode.c /usr/src/debug/python3-pycryptodome/4.8.0/src/blowfish_init.c /usr/src/debug/python3-pycryptodome/4.8.0/src/endianess.h /usr/src/debug/python3-pycryptodome/4.8.
 0/src/aegis_aesni.c /usr/src/debug/python3-pycryptodome/4.8.0/src/poly1305.c /usr/src/debug/python3-pycryptodome/4.8.0/src/block_base.h /usr/src/debug/python3-pycryptodome/4.8.0/src/keccak.c /usr/src/debug/python3-pycryptodome/4.8.0/src/hash_SHA2_template.c /usr/src/debug/python3-pycryptodome/4.8.0/src/slhdsa_shani.c /usr/src/debug/python3-pycryptodome/4.8.0/src/blowfish_eks.c /usr/src/debug/python3-pycryptodome/4.8.0/src/ec_nat_module.c /usr/src/debug/python3-pycryptodome/4.8.0/src/mldsa.c /usr/src/debug/python3-pycryptodome/4.8.0/src/k12_avx2_bmi2.c /usr/src/debug/python3-pycryptodome/4.8.0/src/nat_mod.c /usr/src/debug/python3-pycryptodome/4.8.0/src/AESNI.c /usr/src/debug/python3-pycryptodome/4.8.0/src/argon2_avx2_bmi2.c /usr/src/debug/python3-pycryptodome/4.8.0/src/Salsa20_avx2_bmi2.c /usr/src/debug/python3-pycryptodome/4.8.0/src/SHA224_shani.c /usr/src/debug/python3-pycryptodome/4.8.0/src/SHA256_shani.c /usr/src/debug/python3-pycryptodome/4.8.0/src/SHA384.c /usr/src/debug/python
 3-pycryptodome/4.8.0/src/ed25519_table.h /usr/src/debug/python3-pycryptodome/4.8.0/src/ghash_clmul.c /usr/src/debug/python3-pycryptodome/4.8.0/src/ec_common.h /usr/src/debug/python3-pycryptodome/4.8.0/src/blowfish.c /usr/src/debug/python3-pycryptodome/4.8.0/src/raw_ofb.c /usr/src/debug/python3-pycryptodome/4.8.0/src/blake2s.c /usr/src/debug/python3-pycryptodome/4.8.0/src/ec_common.c /usr/src/debug/python3-pycryptodome/4.8.0/src/SHA256.c /usr/src/debug/python3-pycryptodome/4.8.0/src/raw_ocb.c /usr/src/debug/python3-pycryptodome/4.8.0/src/raw_cfb.c /usr/src/debug/python3-pycryptodome/4.8.0/src/ec_nat.c /usr/src/debug/python3-pycryptodome/4.8.0/src/mldsa_avx2_bmi2.c /usr/src/debug/python3-pycryptodome/4.8.0/src/raw_cbc.c /usr/src/debug/python3-pycryptodome/4.8.0/src/ec_nat.h /usr/src/debug/python3-pycryptodome/4.8.0/src/nat_bmi2_adx.c /usr/src/debug/python3-pycryptodome/4.8.0/src/MD4.c /usr/src/debug/python3-pycryptodome/4.8.0/src/aegis.c /usr/src/debug/python3-pycryptodome/4.8.0/src/p
 q_fips202.h /usr/src/debug/python3-pycryptodome/4.8.0/src/aegis.h /usr/src/debug/python3-pycryptodome/4.8.0/src/ghash_portable.c /usr/src/debug/python3-pycryptodome/4.8.0/src/hash_SHA2_compress_shani.c /usr/src/debug/python3-pycryptodome/4.8.0/src/cpuid.c /usr/src/debug/python3-pycryptodome/4.8.0/src/des_tables.h /usr/src/debug/python3-pycryptodome/4.8.0/src/mod25519.c /usr/src/debug/python3-pycryptodome/4.8.0/src/nat.c /usr/src/debug/python3-pycryptodome/4.8.0/src/nat_ct.h /usr/src/debug/python3-pycryptodome/4.8.0/src/nat.h /usr/src/debug/python3-pycryptodome/4.8.0/src/nat_prime.c /usr/src/debug/python3-pycryptodome/4.8.0/src/CAST.c /usr/src/debug/python3-pycryptodome/4.8.0/src/curve448.c /usr/src/debug/python3-pycryptodome/4.8.0/src/ascon.h /usr/src/debug/python3-pycryptodome/4.8.0/src/curve448.h /usr/src/debug/python3-pycryptodome/4.8.0/src/ed448.c /usr/src/debug/python3-pycryptodome/4.8.0/src/aegis_portable.c /usr/src/debug/python3-pycryptodome/4.8.0/src/ed448.h /usr/src/debug/p
 ython3-pycryptodome/4.8.0/src/SHA224.c /usr/src/debug/python3-pycryptodome/4.8.0/src/raw_ecb.c /usr/src/debug/python3-pycryptodome/4.8.0/src/MD2.c /usr/src/debug/python3-pycryptodome/4.8.0/src/common.h /usr/src/debug/python3-pycryptodome/4.8.0/src/k12.c /usr/src/debug/python3-pycryptodome/4.8.0/src/ARC4.c /usr/src/debug/python3-pycryptodome/4.8.0/src/ec_nat_bmi2_adx.c /usr/src/debug/python3-pycryptodome/4.8.0/src/mlkem.c /usr/src/debug/python3-pycryptodome/4.8.0/src/MD5.c /usr/src/debug/python3-pycryptodome/4.8.0/src/ascon_aead.c /usr/src/debug/python3-pycryptodome/4.8.0/src/ascon_hash.c /usr/src/debug/python3-pycryptodome/4.8.0/src/chacha20_avx2_bmi2.c /usr/src/debug/python3-pycryptodome/4.8.0/src/nat_gcd.c /usr/src/debug/python3-pycryptodome/4.8.0/src/slhdsa_avx2_bmi2.c /usr/src/debug/python3-pycryptodome/4.8.0/src/SHA1.c /usr/src/debug/python3-pycryptodome/4.8.0/src/siphash.h /usr/src/debug/python3-pycryptodome/4.8.0/src/aegis_simd.c /usr/src/debug/python3-pycryptodome/4.8.0/src/
 nat_div.c /usr/src/debug/python3-pycryptodome/4.8.0/src/curve25519.c /usr/src/debug/python3-pycryptodome/4.8.0/src/RIPEMD160.c /usr/src/debug/python3-pycryptodome/4.8.0/src/curve25519.h /usr/src/debug/python3-pycryptodome/4.8.0/src/mlkem_avx2_bmi2.c /usr/src/debug/python3-pycryptodome/4.8.0/src/strxor.c /usr/src/debug/python3-pycryptodome/4.8.0/src/base64.c /usr/src/debug/python3-pycryptodome/4.8.0/src/mlkem_fips202.h /usr/src/debug/python3-pycryptodome/4.8.0/src/ed25519.c /usr/src/debug/python3-pycryptodome/4.8.0/src/ed25519.h /usr/src/debug/python3-pycryptodome/4.8.0/src/raw_xts.c /usr/src/debug/python3-pycryptodome/4.8.0/src/mldsa_fips202.h /usr/src/debug/python3-pycryptodome/4.8.0/src/keccak_avx2_bmi2.c /usr/src/debug/python3-pycryptodome/4.8.0/src/hash_SHA2_compress_portable.c /usr/src/debug/python3-pycryptodome/4.8.0/src/raw_ctr.c /usr/src/debug/python3-pycryptodome/4.8.0/src/cast5.c /usr/src/debug/python3-pycryptodome/4.8.0/src/sha256_x8_avx2.c"
packages/x86-64-v3-poky-linux/python3-pycryptodome/python3-pycryptodome-src: PKGV changed from 4.7.0 [default] to 4.8.0 [default]
packages/x86-64-v3-poky-linux/python3-pycryptodome/python3-pycryptodome-staticdev: PV changed from "4.7.0" to "4.8.0"
packages/x86-64-v3-poky-linux/python3-pycryptodome/python3-pycryptodome-staticdev: PKGV changed from 4.7.0 [default] to 4.8.0 [default]
packages/x86-64-v3-poky-linux/python3-pycryptodome/python3-pycryptodome-tests: PKGSIZE changed from 4673667 to 5060545 (+8%)
packages/x86-64-v3-poky-linux/python3-pycryptodome/python3-pycryptodome-tests: PV changed from "4.7.0" to "4.8.0"
packages/x86-64-v3-poky-linux/python3-pycryptodome/python3-pycryptodome-tests: FILELIST: added "/usr/lib/python3.15/site-packages/Crypto/SelfTest/Signature/test_composite.py /usr/lib/python3.15/site-packages/Crypto/SelfTest/PublicKey/test_export_openssh.py /usr/lib/python3.15/site-packages/Crypto/SelfTest/Cipher/test_Ascon.py /usr/lib/python3.15/site-packages/Crypto/SelfTest/Signature/__pycache__/test_composite.cpython-315.pyc /usr/lib/python3.15/site-packages/Crypto/SelfTest/Hash/__pycache__/test_Ascon.cpython-315.pyc /usr/lib/python3.15/site-packages/Crypto/SelfTest/PublicKey/test_import_Hybrid.py /usr/lib/python3.15/site-packages/Crypto/SelfTest/PublicKey/__pycache__/test_import_Hybrid.cpython-315.pyc /usr/lib/python3.15/site-packages/Crypto/SelfTest/Hash/test_Ascon.py /usr/lib/python3.15/site-packages/Crypto/SelfTest/Cipher/__pycache__/test_Ascon.cpython-315.pyc /usr/lib/python3.15/site-packages/Crypto/SelfTest/PublicKey/__pycache__/test_export_openssh.cpython-315.pyc"
packages/x86-64-v3-poky-linux/python3-pycryptodome/python3-pycryptodome-tests: PKGV changed from 4.7.0 [default] to 4.8.0 [default]
packages/x86-64-v3-poky-linux/python3-pycryptodome/python3-pycryptodome: PKGSIZE changed from 5103704 to 5382172 (+5%)
packages/x86-64-v3-poky-linux/python3-pycryptodome/python3-pycryptodome: PV changed from "4.7.0" to "4.8.0"
packages/x86-64-v3-poky-linux/python3-pycryptodome/python3-pycryptodome: FILELIST: directory renamed /usr/lib/python3.15/site-packages/pycryptodome-4.7.0.dist-info/licenses -> /usr/lib/python3.15/site-packages/pycryptodome-4.8.0.dist-info/licenses, directory renamed /usr/lib/python3.15/site-packages/pycryptodome-4.7.0.dist-info -> /usr/lib/python3.15/site-packages/pycryptodome-4.8.0.dist-info, directory renamed /usr/lib/python3.15/site-packages/pycryptodome-4.7.0.dist-info/licenses/src/mldsa-native -> /usr/lib/python3.15/site-packages/pycryptodome-4.8.0.dist-info/licenses/src/mldsa-native, directory renamed /usr/lib/python3.15/site-packages/pycryptodome-4.7.0.dist-info/licenses/src/mlkem-native -> /usr/lib/python3.15/site-packages/pycryptodome-4.8.0.dist-info/licenses/src/mlkem-native, added "/usr/lib/python3.15/site-packages/Crypto/Signature/composite.py /usr/lib/python3.15/site-packages/Crypto/Hash/AsconXOF128.py /usr/lib/python3.15/site-packages/Crypto/Hash/AsconHash256.py /usr/li
 b/python3.15/site-packages/Crypto/Signature/__pycache__/composite.cpython-315.pyc /usr/lib/python3.15/site-packages/Crypto/Hash/_ascon.abi3-x86_64-linux-gnu.so /usr/lib/python3.15/site-packages/Crypto/Hash/__pycache__/AsconXOF128.cpython-315.pyc /usr/lib/python3.15/site-packages/Crypto/Cipher/__pycache__/Ascon.cpython-315.pyc /usr/lib/python3.15/site-packages/Crypto/Hash/__pycache__/AsconHash256.cpython-315.pyc /usr/lib/python3.15/site-packages/Crypto/Hash/__pycache__/AsconCXOF128.cpython-315.pyc /usr/lib/python3.15/site-packages/Crypto/Cipher/_raw_ascon.abi3-x86_64-linux-gnu.so /usr/lib/python3.15/site-packages/Crypto/Hash/AsconCXOF128.py /usr/lib/python3.15/site-packages/Crypto/Cipher/Ascon.py"
packages/x86-64-v3-poky-linux/python3-pycryptodome/python3-pycryptodome: PKGV changed from 4.7.0 [default] to 4.8.0 [default]
Changes to packages/x86-64-v3-poky-linux/python3-pycryptodome (sysroot):
  /usr/lib/python3.15/site-packages/pycryptodome-4.7.0.dist-info moved to /usr/lib/python3.15/site-packages/pycryptodome-4.8.0.dist-info
  /usr/lib/python3.15/site-packages/Crypto/Cipher/Ascon.py was added
  /usr/lib/python3.15/site-packages/Crypto/Cipher/__pycache__/Ascon.cpython-315.pyc was added
  /usr/lib/python3.15/site-packages/Crypto/Cipher/_raw_ascon.abi3-x86_64-linux-gnu.so was added
  /usr/lib/python3.15/site-packages/Crypto/Hash/_ascon.abi3-x86_64-linux-gnu.so was added
  /usr/lib/python3.15/site-packages/Crypto/Hash/AsconCXOF128.py was added
  /usr/lib/python3.15/site-packages/Crypto/Hash/AsconHash256.py was added
  /usr/lib/python3.15/site-packages/Crypto/Hash/AsconXOF128.py was added
  /usr/lib/python3.15/site-packages/Crypto/Hash/__pycache__/AsconCXOF128.cpython-315.pyc was added
  /usr/lib/python3.15/site-packages/Crypto/Hash/__pycache__/AsconHash256.cpython-315.pyc was added
  /usr/lib/python3.15/site-packages/Crypto/Hash/__pycache__/AsconXOF128.cpython-315.pyc was added
  /usr/lib/python3.15/site-packages/Crypto/SelfTest/Cipher/__pycache__/test_Ascon.cpython-315.pyc was added
  /usr/lib/python3.15/site-packages/Crypto/SelfTest/Cipher/test_Ascon.py was added
  /usr/lib/python3.15/site-packages/Crypto/SelfTest/Hash/__pycache__/test_Ascon.cpython-315.pyc was added
  /usr/lib/python3.15/site-packages/Crypto/SelfTest/Hash/test_Ascon.py was added
  /usr/lib/python3.15/site-packages/Crypto/SelfTest/PublicKey/__pycache__/test_export_openssh.cpython-315.pyc was added
  /usr/lib/python3.15/site-packages/Crypto/SelfTest/PublicKey/__pycache__/test_import_Hybrid.cpython-315.pyc was added
  /usr/lib/python3.15/site-packages/Crypto/SelfTest/PublicKey/test_export_openssh.py was added
  /usr/lib/python3.15/site-packages/Crypto/SelfTest/PublicKey/test_import_Hybrid.py was added
  /usr/lib/python3.15/site-packages/Crypto/SelfTest/Signature/__pycache__/test_composite.cpython-315.pyc was added
  /usr/lib/python3.15/site-packages/Crypto/SelfTest/Signature/test_composite.py was added
  /usr/lib/python3.15/site-packages/Crypto/Signature/composite.py was added
  /usr/lib/python3.15/site-packages/Crypto/Signature/__pycache__/composite.cpython-315.pyc was added

--===============5746298158334831471==
Content-Type: application/octet-stream
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
 filename="0001-python3-pycryptodome-upgrade-4.7.0-4.8.0.patch"

RnJvbSA5NWY3MzkwNGU2Y2VkM2E3YTIwZDU2NDAxNjMwYjQ0YWI5N2MwMjYyIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBVcGdyYWRlIEhlbHBlciA8YXVoQHlvY3RvcHJvamVjdC5vcmc+
CkRhdGU6IFR1ZSwgMTUgRGVjIDIwMjYgMDU6NDU6MzAgKzAwMDAKU3ViamVjdDogW1BBVENIXSBw
eXRob24zLXB5Y3J5cHRvZG9tZTogdXBncmFkZSA0LjcuMCAtPiA0LjguMAoKNC44LjAgKDEzIERl
Y2VtYmVyIDIwMjYpCgpOZXcgZmVhdHVyZXMKLS0tLS0tLS0tLS0tCgpSZXNvbHZlZCBpc3N1ZXMK
LS0tLS0tLS0tLS0tLS0tCi0tLQogLi4uaG9uMy1weWNyeXB0b2RvbWVfNC43LjAuYmIgPT4gcHl0
aG9uMy1weWNyeXB0b2RvbWVfNC44LjAuYmJ9IHwgMiArLQogMSBmaWxlIGNoYW5nZWQsIDEgaW5z
ZXJ0aW9uKCspLCAxIGRlbGV0aW9uKC0pCiByZW5hbWUgbWV0YS9yZWNpcGVzLWRldnRvb2xzL3B5
dGhvbi97cHl0aG9uMy1weWNyeXB0b2RvbWVfNC43LjAuYmIgPT4gcHl0aG9uMy1weWNyeXB0b2Rv
bWVfNC44LjAuYmJ9ICg5MSUpCgpkaWZmIC0tZ2l0IGEvbWV0YS9yZWNpcGVzLWRldnRvb2xzL3B5
dGhvbi9weXRob24zLXB5Y3J5cHRvZG9tZV80LjcuMC5iYiBiL21ldGEvcmVjaXBlcy1kZXZ0b29s
cy9weXRob24vcHl0aG9uMy1weWNyeXB0b2RvbWVfNC44LjAuYmIKc2ltaWxhcml0eSBpbmRleCA5
MSUKcmVuYW1lIGZyb20gbWV0YS9yZWNpcGVzLWRldnRvb2xzL3B5dGhvbi9weXRob24zLXB5Y3J5
cHRvZG9tZV80LjcuMC5iYgpyZW5hbWUgdG8gbWV0YS9yZWNpcGVzLWRldnRvb2xzL3B5dGhvbi9w
eXRob24zLXB5Y3J5cHRvZG9tZV80LjguMC5iYgppbmRleCBjNTY5MmY0MmRkLi5lMTg2YWNlZDQ0
IDEwMDY0NAotLS0gYS9tZXRhL3JlY2lwZXMtZGV2dG9vbHMvcHl0aG9uL3B5dGhvbjMtcHljcnlw
dG9kb21lXzQuNy4wLmJiCisrKyBiL21ldGEvcmVjaXBlcy1kZXZ0b29scy9weXRob24vcHl0aG9u
My1weWNyeXB0b2RvbWVfNC44LjAuYmIKQEAgLTMxLDYgKzMxLDYgQEAgRklMRVM6JHtQTn0tdGVz
dHMgPSAiIFwKIEJCQ0xBU1NFWFRFTkQgPSAibmF0aXZlIG5hdGl2ZXNkayIKIGluaGVyaXQgcHl0
aG9uX3NldHVwdG9vbHNfYnVpbGRfbWV0YQogCi1TUkNfVVJJW3NoYTI1NnN1bV0gPSAiNjRiY2E0
ODI3ZDJjZDNhYTA2ODY0NWRhOTgxOTU3OTcyODNiMGZmNWExYTQxNzE1NzY1MzliYjUzN2NjZGE1
NSIKK1NSQ19VUklbc2hhMjU2c3VtXSA9ICI1YjNmMmU4OWIwYzI4NTBlY2U5OGM4ZGYzNWFhYzFi
N2I1ZmVjZTE3YTQ4YmYwOWIyY2FiMDRjNjQ2NjJjNTYyIgogCiBDVkVfUFJPRFVDVCA9ICJweWNy
eXB0b2RvbWU6cHljcnlwdG9kb21lIgotLSAKMi40Ny4xCgo=

--===============5746298158334831471==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="python3-pycryptodome-changelog.txt"

4.8.0 (13 December 2026)

New features
------------

Resolved issues
---------------

--===============5746298158334831471==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff.txt"

packages/x86-64-v3-poky-linux/python3-pycryptodome/python3-pycryptodome-tests: FILELIST: added "/usr/lib/python3.15/site-packages/Crypto/SelfTest/Hash/test_Ascon.py /usr/lib/python3.15/site-packages/Crypto/SelfTest/PublicKey/__pycache__/test_import_Hybrid.cpython-315.pyc /usr/lib/python3.15/site-packages/Crypto/SelfTest/Cipher/__pycache__/test_Ascon.cpython-315.pyc /usr/lib/python3.15/site-packages/Crypto/SelfTest/Hash/__pycache__/test_Ascon.cpython-315.pyc /usr/lib/python3.15/site-packages/Crypto/SelfTest/Cipher/test_Ascon.py /usr/lib/python3.15/site-packages/Crypto/SelfTest/Signature/__pycache__/test_composite.cpython-315.pyc /usr/lib/python3.15/site-packages/Crypto/SelfTest/PublicKey/test_export_openssh.py /usr/lib/python3.15/site-packages/Crypto/SelfTest/PublicKey/test_import_Hybrid.py /usr/lib/python3.15/site-packages/Crypto/SelfTest/Signature/test_composite.py /usr/lib/python3.15/site-packages/Crypto/SelfTest/PublicKey/__pycache__/test_export_openssh.cpython-315.pyc"
packages/x86-64-v3-poky-linux/python3-pycryptodome/python3-pycryptodome: FILELIST: directory renamed /usr/lib/python3.15/site-packages/pycryptodome-4.7.0.dist-info -> /usr/lib/python3.15/site-packages/pycryptodome-4.8.0.dist-info, directory renamed /usr/lib/python3.15/site-packages/pycryptodome-4.7.0.dist-info/licenses -> /usr/lib/python3.15/site-packages/pycryptodome-4.8.0.dist-info/licenses, directory renamed /usr/lib/python3.15/site-packages/pycryptodome-4.7.0.dist-info/licenses/src/mlkem-native -> /usr/lib/python3.15/site-packages/pycryptodome-4.8.0.dist-info/licenses/src/mldsa-native, directory renamed /usr/lib/python3.15/site-packages/pycryptodome-4.7.0.dist-info/licenses/src/mldsa-native -> /usr/lib/python3.15/site-packages/pycryptodome-4.8.0.dist-info/licenses/src/mlkem-native, added "/usr/lib/python3.15/site-packages/Crypto/Cipher/Ascon.py /usr/lib/python3.15/site-packages/Crypto/Signature/composite.py /usr/lib/python3.15/site-packages/Crypto/Hash/__pycache__/AsconHash256.cp
 ython-315.pyc /usr/lib/python3.15/site-packages/Crypto/Cipher/_raw_ascon.abi3-x86_64-linux-gnu.so /usr/lib/python3.15/site-packages/Crypto/Cipher/__pycache__/Ascon.cpython-315.pyc /usr/lib/python3.15/site-packages/Crypto/Signature/__pycache__/composite.cpython-315.pyc /usr/lib/python3.15/site-packages/Crypto/Hash/AsconXOF128.py /usr/lib/python3.15/site-packages/Crypto/Hash/_ascon.abi3-x86_64-linux-gnu.so /usr/lib/python3.15/site-packages/Crypto/Hash/__pycache__/AsconCXOF128.cpython-315.pyc /usr/lib/python3.15/site-packages/Crypto/Hash/AsconCXOF128.py /usr/lib/python3.15/site-packages/Crypto/Hash/AsconHash256.py /usr/lib/python3.15/site-packages/Crypto/Hash/__pycache__/AsconXOF128.cpython-315.pyc"
Changes to packages/x86-64-v3-poky-linux/python3-pycryptodome (sysroot):
  /usr/lib/python3.15/site-packages/pycryptodome-4.7.0.dist-info moved to /usr/lib/python3.15/site-packages/pycryptodome-4.8.0.dist-info
  /usr/lib/python3.15/site-packages/Crypto/Cipher/Ascon.py was added
  /usr/lib/python3.15/site-packages/Crypto/Cipher/__pycache__/Ascon.cpython-315.pyc was added
  /usr/lib/python3.15/site-packages/Crypto/Cipher/_raw_ascon.abi3-x86_64-linux-gnu.so was added
  /usr/lib/python3.15/site-packages/Crypto/Hash/_ascon.abi3-x86_64-linux-gnu.so was added
  /usr/lib/python3.15/site-packages/Crypto/Hash/AsconCXOF128.py was added
  /usr/lib/python3.15/site-packages/Crypto/Hash/AsconHash256.py was added
  /usr/lib/python3.15/site-packages/Crypto/Hash/AsconXOF128.py was added
  /usr/lib/python3.15/site-packages/Crypto/Hash/__pycache__/AsconCXOF128.cpython-315.pyc was added
  /usr/lib/python3.15/site-packages/Crypto/Hash/__pycache__/AsconHash256.cpython-315.pyc was added
  /usr/lib/python3.15/site-packages/Crypto/Hash/__pycache__/AsconXOF128.cpython-315.pyc was added
  /usr/lib/python3.15/site-packages/Crypto/SelfTest/Cipher/__pycache__/test_Ascon.cpython-315.pyc was added
  /usr/lib/python3.15/site-packages/Crypto/SelfTest/Cipher/test_Ascon.py was added
  /usr/lib/python3.15/site-packages/Crypto/SelfTest/Hash/__pycache__/test_Ascon.cpython-315.pyc was added
  /usr/lib/python3.15/site-packages/Crypto/SelfTest/Hash/test_Ascon.py was added
  /usr/lib/python3.15/site-packages/Crypto/SelfTest/PublicKey/__pycache__/test_export_openssh.cpython-315.pyc was added
  /usr/lib/python3.15/site-packages/Crypto/SelfTest/PublicKey/__pycache__/test_import_Hybrid.cpython-315.pyc was added
  /usr/lib/python3.15/site-packages/Crypto/SelfTest/PublicKey/test_export_openssh.py was added
  /usr/lib/python3.15/site-packages/Crypto/SelfTest/PublicKey/test_import_Hybrid.py was added
  /usr/lib/python3.15/site-packages/Crypto/SelfTest/Signature/__pycache__/test_composite.cpython-315.pyc was added
  /usr/lib/python3.15/site-packages/Crypto/SelfTest/Signature/test_composite.py was added
  /usr/lib/python3.15/site-packages/Crypto/Signature/composite.py was added
  /usr/lib/python3.15/site-packages/Crypto/Signature/__pycache__/composite.cpython-315.pyc was added

--===============5746298158334831471==--
