Received: from a27-33.smtp-out.us-west-2.amazonses.com (a27-33.smtp-out.us-west-2.amazonses.com [54.240.27.33])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.3976.1796795595151279971
 for <openembedded-core@lists.openembedded.org>;
 Tue, 08 Dec 2026 21:53:20 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@yoctoproject.org header.s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky header.b=Q0o/ul4X;
 dkim=pass header.i=@amazonses.com header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=DBHPd+u0;
 spf=pass (domain: us-west-2.amazonses.com, ip: 54.240.27.33, mailfrom: 010101a2595d0d7b-1b631c2d-2da5-4088-a274-9e49b1d9120e-000000@us-west-2.amazonses.com)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky; d=yoctoproject.org;
	t=1796795600;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date;
	bh=aQND8Yx0BROxYDoIHb+rLkiHbRlMRKubxYX2uMyuiHA=;
	b=Q0o/ul4XQP9IXC7OdEno++tTalLgebQ8+M8qLQKpYsoQTInF2YRR1QAwnAc5J/hH
	jzn5yxpAWNmmj1T+GckattYcJnA6eKwJNTxhgHsdYEpSTgsPfKoRPXLDHYgXh6K5txO
	E+3mPKSFtU6QBo3L230Oop22NXtcM1/Lk9iMS2+E=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1796795600;
	h=Content-Type:MIME-Version:From:To:Cc:Subject:Message-Id:Date:Feedback-ID;
	bh=aQND8Yx0BROxYDoIHb+rLkiHbRlMRKubxYX2uMyuiHA=;
	b=DBHPd+u0h3znS2w3WnF3dPaXwAco78oSW8fxA90jZH7oXB8b/ERbLV8ktlkLrAwO
	50KmHviwNd5HnzpqroRPvPQq7pU10Mf4A1uUXUFys055MqXzL/g3WtelJEyqpjLLV9g
	EeiaCA3+AotoUxiSyYykqMUJyWfdQLy6Z9inN1kw=
Content-Type: multipart/mixed; boundary="===============2240814733773662363=="
MIME-Version: 1.0
From: auh@yoctoproject.org
To: Harish Kore <harish.kore@windriver.com>
Cc: openembedded-core@lists.openembedded.org
Subject: [AUH] libgcrypt: upgrading to 1.12.5 SUCCEEDED
Message-ID: <010101a2595d0d7b-1b631c2d-2da5-4088-a274-9e49b1d9120e-000000@us-west-2.amazonses.com>
Date: Wed, 9 Dec 2026 05:53:20 +0000
Feedback-ID: ::1.us-west-2.9np3MYPs3fEaOBysGKSlUD4KtcmPijcmS9Az2Hwf7iQ=:AmazonSES
X-SES-Outgoing: 2026.12.09-54.240.27.33
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 05:53:29 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252335

--===============2240814733773662363==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Hello,

this email is a notification from the Auto Upgrade Helper
that the automatic attempt to upgrade the recipe(s) *libgcrypt* to *1.12.5* has Succeeded.

Next steps:
    - apply the patch: git am 0001-libgcrypt-upgrade-1.12.4-1.12.5.patch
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
From 6e91e44ffc8bc56eee59789750dba214dcb78339 Mon Sep 17 00:00:00 2001
From: Upgrade Helper <auh@yoctoproject.org>
Date: Wed, 9 Dec 2026 05:49:47 +0000
Subject: [PATCH] libgcrypt: upgrade 1.12.4 -> 1.12.5

Release 1.12.5.
tests/random: fix recursion on Windows when program path uses '/'
tests: Add some more tests to the testdrv.
tests: Fix testdrv if random(6) is installed, add --valgrind option.
cipher:kyber: Fix decapsulation key check.
sexp: Fix invalid read access after having copied a list.
cipher:ecc:encrypt: Validate public key for Classic curves.
cipher:kem: Fix DHKEM constant for the one with X448.
cipher:kem:kyber: Fix for transient-key generation.
kyber: Allow key generation using standard strong random.
cipher:kem:kyber: Add input validations of FIPS 203.
sexp: Avoid calling BUG() for a corrupted list.
malloc/malloc_secure: Allow zero size allocation.
serpent-avx512-x86: use depth-optimized vpternlogd S-boxes.
cipher:elgamal: Validate input public key in elg_verify.
mpi: Fix NULL pointer dereference in mpi_invm for a zero.
cipher:mldsa: Fix key generation without a seed.
random:csprng: Fix clearing KEYPOOL.
cipher:kyber: Use NOINLINE_FUNC for crypto_kem_keypair_derand_*.
cipher:kem:ecc: Use GCRYECC_FLAG_LEAST_LEAK.
ecc: Fix keygrip computation for SAFECURVE.
tests/t-sntrup761: add checksum test from libntruprime.
salsa20: allow setting block counter with 16-byte IV.
sntrup761: fix implicit rejection key in decapsulation.
aria: add x86_64 GFNI/AVX512 1-block implementation.
aria: add x86_64 GFNI/AVX 1-block implementation.
aria: add x86_64 AESNI/AVX 1-block implementation.
aria: use little-endian word order for encrypt/decrypt.
Add OIDs for AESWRAP and GCRY_PK_MLKEM.
random: Make sure GCRYCTL_CLOSE_RANDOM_DEVICE finish nonce buffer.
camellia-gfni-avx512: speed up 1-block implementation.
tests/testdrv: fix const qualifier warning with C23 strrchr.
twofish: add bulk CTR32LE mode for GCM-SIV.
tests/basic: add GCM-SIV bulk test for all 128-bit block ciphers.
cipher: keep context copy for reset only for ciphers that need it.
rijndael-riscv-zvkned: use Zvbc for XTS tweak multiplication.
rijndael-riscv-zvkned: shorten CBC/CFB encryption dependency chain.
sha1: add RISC-V Zvkb intrinsics implementation.
simd-common-riscv: faster vector register clearing.
cipher-gcm-riscv-zvkg: use fractional LMUL for POLYVAL byte reversal.
rijndael-vp-riscv: use LMUL that gives 128-bit register group.
rijndael-riscv-zvkned: optimize OCB offset generation.
sm4: add RISC-V Zvksed intrinsics implementation.
sm3: add RISC-V Zvksh intrinsics implementation.
sha2-riscv-zvknh: note fractional LMUL blocked by QEMU bug.
sha512-riscv-zvknhb-zvkb: use LMUL=1 with VLEN>=256.
poly1305: add RISC-V vector intrinsics implementation.
chacha20-riscv: use generic C for less than four remaining blocks.
chacha20-riscv: use 4-field segment load/store in multi-block path.
chacha20: add RISC-V Zvkb intrinsics implementation.
tests/bench-slope: add --buf-start option.
dilithium: Allow signing from unexpanded private key.
dilithium: Allow for an empty label parameter also for signing.
dilithium: Allow for an empty label parameter.
doc: Adjust upload rule to the new new server.
cipher: add dependency tracking to custom compile rules.
rijndael-vaes: simplify OCB L-array setup.
hwf-x86: detect Zen5 by family and model.
poly1305-avx512: fix lost carry and bit 130 in base 2^44 conversions.
poly1305-p10le: fix lost carry in conversion from base 2^26.
rijndael-riscv-zvkned: VLEN agnostic bulk block processing.
hwf-riscv: detect Zvkb also from Zvbb.
aarch64-asm: use common CLEAR_REG definition.
build: set symbol underscore prefix for all Darwin hosts.
aarch64-asm: fix macOS build and enable asm implementations.
tests/basic: fix -Wstringop-overflow warning in ctr_reset.
tests/basic: add MAC verify API test for bad tag length.
tests/basic: deduplicate vector cluttering hwf detection.
tests/basic: add vector cluttering for ppc64.
tests/basic: add vector cluttering for riscv.
tests/basic: clutter YMM and ZMM registers on i386 and AMD64.
cipher: remove unneeded vzeroupper from AVX implementations.
---
 ...01-libgcrypt-fix-m4-file-for-oe-core.patch |  2 +-
 ...s-Fix-link-errors-for-t-thread-local.patch |  2 +-
 ...m-fix-undefined-reference-to-pthread.patch |  2 +-
 .../libgcrypt/files/no-bench-slope.patch      | 10 ++++----
 .../libgcrypt/files/no-native-gpg-error.patch |  4 +--
 ...ibgcrypt_1.12.4.bb => libgcrypt_1.12.5.bb} | 25 +++++++++++++++++--
 6 files changed, 33 insertions(+), 12 deletions(-)
 rename meta/recipes-support/libgcrypt/{libgcrypt_1.12.4.bb => libgcrypt_1.12.5.bb} (72%)

diff --git a/meta/recipes-support/libgcrypt/files/0001-libgcrypt-fix-m4-file-for-oe-core.patch b/meta/recipes-support/libgcrypt/files/0001-libgcrypt-fix-m4-file-for-oe-core.patch
index 1000bfdec4..2212afdf32 100644
--- a/meta/recipes-support/libgcrypt/files/0001-libgcrypt-fix-m4-file-for-oe-core.patch
+++ b/meta/recipes-support/libgcrypt/files/0001-libgcrypt-fix-m4-file-for-oe-core.patch
@@ -1,4 +1,4 @@
-From 647eb747057fc56104eeae7108ac772612725326 Mon Sep 17 00:00:00 2001
+From c35e63fc600aea699fde94b14ef0cf422af0c3d2 Mon Sep 17 00:00:00 2001
 From: Trevor Gamblin <trevor.gamblin@windriver.com>
 Date: Tue, 29 Oct 2019 14:08:32 -0400
 Subject: [PATCH] libgcrypt: fix m4 file for oe-core
diff --git a/meta/recipes-support/libgcrypt/files/0001-tests-Fix-link-errors-for-t-thread-local.patch b/meta/recipes-support/libgcrypt/files/0001-tests-Fix-link-errors-for-t-thread-local.patch
index 51d310317a..72cc052e0c 100644
--- a/meta/recipes-support/libgcrypt/files/0001-tests-Fix-link-errors-for-t-thread-local.patch
+++ b/meta/recipes-support/libgcrypt/files/0001-tests-Fix-link-errors-for-t-thread-local.patch
@@ -1,4 +1,4 @@
-From 322faef0418e345d012b9fd6d0bc2b2e3655621a Mon Sep 17 00:00:00 2001
+From fee4e435c429062cc5406cc5ef4a856e8b9ca8ef Mon Sep 17 00:00:00 2001
 From: Collin Funk <collin.funk1@gmail.com>
 Date: Wed, 27 Aug 2025 11:49:06 +0800
 Subject: [PATCH] tests: Fix link errors for t-thread-local.
diff --git a/meta/recipes-support/libgcrypt/files/0004-tests-Makefile.am-fix-undefined-reference-to-pthread.patch b/meta/recipes-support/libgcrypt/files/0004-tests-Makefile.am-fix-undefined-reference-to-pthread.patch
index cd63c5486e..3300eafd9c 100644
--- a/meta/recipes-support/libgcrypt/files/0004-tests-Makefile.am-fix-undefined-reference-to-pthread.patch
+++ b/meta/recipes-support/libgcrypt/files/0004-tests-Makefile.am-fix-undefined-reference-to-pthread.patch
@@ -1,4 +1,4 @@
-From 7394a5bf89760822515ea5b153c83f6d90ef95ab Mon Sep 17 00:00:00 2001
+From 6f449e87a46f232df2270c806e6a1feadd16b3b5 Mon Sep 17 00:00:00 2001
 From: Hongxu Jia <hongxu.jia@windriver.com>
 Date: Wed, 27 Aug 2025 11:46:17 +0800
 Subject: [PATCH] tests/Makefile.am: fix undefined reference to
diff --git a/meta/recipes-support/libgcrypt/files/no-bench-slope.patch b/meta/recipes-support/libgcrypt/files/no-bench-slope.patch
index 907aa0999d..2b87567b22 100644
--- a/meta/recipes-support/libgcrypt/files/no-bench-slope.patch
+++ b/meta/recipes-support/libgcrypt/files/no-bench-slope.patch
@@ -1,4 +1,4 @@
-From 24172e2cac95d2f4d66ce55575ff14bd23e48674 Mon Sep 17 00:00:00 2001
+From 5124efb5a3c0632e0abf5e091f6c138e36352925 Mon Sep 17 00:00:00 2001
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
diff --git a/meta/recipes-support/libgcrypt/files/no-native-gpg-error.patch b/meta/recipes-support/libgcrypt/files/no-native-gpg-error.patch
index e5e3b7cfff..e149b08cbc 100644
--- a/meta/recipes-support/libgcrypt/files/no-native-gpg-error.patch
+++ b/meta/recipes-support/libgcrypt/files/no-native-gpg-error.patch
@@ -1,4 +1,4 @@
-From d757657cfecf9d1268b4a004546cf15562d58a49 Mon Sep 17 00:00:00 2001
+From c480d92f9bc874b8c20c7c5cd6c5ad3e191c56df Mon Sep 17 00:00:00 2001
 From: Ross Burton <ross.burton@arm.com>
 Date: Fri, 26 Aug 2022 15:23:37 +0100
 Subject: [PATCH] libgcrypt: rewrite ptest
@@ -13,7 +13,7 @@ Signed-off-by: Ross Burton <ross.burton@arm.com>
  1 file changed, 1 deletion(-)
 
 diff --git a/tests/testdrv.c b/tests/testdrv.c
-index 7743258..bffa3cc 100644
+index e3bc2b9..6aa6f1c 100644
 --- a/tests/testdrv.c
 +++ b/tests/testdrv.c
 @@ -32,7 +32,6 @@
diff --git a/meta/recipes-support/libgcrypt/libgcrypt_1.12.4.bb b/meta/recipes-support/libgcrypt/libgcrypt_1.12.5.bb
similarity index 72%
rename from meta/recipes-support/libgcrypt/libgcrypt_1.12.4.bb
rename to meta/recipes-support/libgcrypt/libgcrypt_1.12.5.bb
index 1b2b1dc13b..8d813a6354 100644
--- a/meta/recipes-support/libgcrypt/libgcrypt_1.12.4.bb
+++ b/meta/recipes-support/libgcrypt/libgcrypt_1.12.5.bb
@@ -1,3 +1,24 @@
+# FIXME: the LIC_FILES_CHKSUM values have been updated by 'devtool upgrade'.
+# The following is the difference between the old and the new license text.
+# Please update the LICENSE value if needed, and summarize the changes in
+# the commit message via 'License-Update:' tag.
+# (example: 'License-Update: copyright years updated.')
+#
+# The changes:
+#
+# --- LICENSES
+# +++ LICENSES
+# @@ -170,6 +170,7 @@
+#    For files:
+#    - cipher/cipher-gcm-ppc.c
+#    - cipher/keccak-amd64-avx512.S
+# +  - cipher/poly1305-riscv-v.c
+#  
+#  #+begin_quote
+#   Copyright (c) 2006, CRYPTOGAMS by <appro@openssl.org>
+# 
+#
+
 SUMMARY = "General purpose cryptographic library based on the code from GnuPG"
 DESCRIPTION = "A cryptography library developed as a separated module of GnuPG. \
 It can also be used independently of GnuPG, but depends on its error-reporting \
@@ -12,7 +33,7 @@ LICENSE:${PN}-dev = "GPL-2.0-or-later AND LGPL-2.1-or-later"
 
 LIC_FILES_CHKSUM = "file://COPYING;md5=570a9b3749dd0463a1778803b12a6dce \
                     file://COPYING.LIB;md5=4bf661c1e3793e55c8d1051bc5e0ae21 \
-                    file://LICENSES;md5=47e346a71a2593d19f741408407fe91f \
+                    file://LICENSES;md5=382d1502190eca7e776cfe96e97a0b81 \
                     "
 
 DEPENDS = "libgpg-error"
@@ -26,7 +47,7 @@ SRC_URI = "${GNUPG_MIRROR}/libgcrypt/libgcrypt-${PV}.tar.bz2 \
            file://no-bench-slope.patch \
            file://run-ptest \
            "
-SRC_URI[sha256sum] = "d77f68f48879510e79a2f65977ccc68981781ea0923e5bdffac2a193ea3d660e"
+SRC_URI[sha256sum] = "e44f3071bd66b6b06b7982af42bef28001984f7ea240f9fa74b575202686cbdd"
 
 BINCONFIG = "${bindir}/libgcrypt-config"
 
-- 
2.47.1


--===============2240814733773662363==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff.txt"

packages/x86-64-v3-poky-linux/libgcrypt/libgcrypt-ptest: FILELIST: added "/usr/lib/libgcrypt/ptest/t-kem /usr/lib/libgcrypt/ptest/t-ecdsa /usr/lib/libgcrypt/ptest/t-ecdsa.inp /usr/lib/libgcrypt/ptest/t-sntrup761"
packages/x86-64-v3-poky-linux/libgcrypt/libgcrypt: FILELIST: removed "/usr/lib/libgcrypt.so.20.8.9", added "/usr/lib/libgcrypt.so.20.9.0"
Changes to packages/x86-64-v3-poky-linux/libgcrypt (sysroot):
  /usr/lib/libgcrypt.so.20 changed symlink target from libgcrypt.so.20.8.9 to libgcrypt.so.20.9.0
  /usr/lib/libgcrypt.so changed symlink target from libgcrypt.so.20.8.9 to libgcrypt.so.20.9.0
  /usr/lib/libgcrypt.so.20.8.9 moved to /usr/lib/libgcrypt.so.20.9.0
Changes to packages/x86_64-linux/libgcrypt-native (sysroot):
  /usr/lib/libgcrypt.so.20 changed symlink target from libgcrypt.so.20.8.9 to libgcrypt.so.20.9.0
  /usr/lib/libgcrypt.so changed symlink target from libgcrypt.so.20.8.9 to libgcrypt.so.20.9.0
  /usr/lib/libgcrypt.so.20.8.9 moved to /usr/lib/libgcrypt.so.20.9.0

--===============2240814733773662363==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff-full.txt"

packages/x86-64-v3-poky-linux/libgcrypt: PV changed from "1.12.4" to "1.12.5"
packages/x86-64-v3-poky-linux/libgcrypt: PKGV changed from 1.12.4 [default] to 1.12.5 [default]
packages/x86-64-v3-poky-linux/libgcrypt: SRC_URI changed from "https://www.gnupg.org/ftp/gcrypt/libgcrypt/libgcrypt-1.12.4.tar.bz2 file://0001-libgcrypt-fix-m4-file-for-oe-core.patch file://0004-tests-Makefile.am-fix-undefined-reference-to-pthread.patch file://0001-tests-Fix-link-errors-for-t-thread-local.patch file://no-native-gpg-error.patch file://no-bench-slope.patch file://run-ptest" to "https://www.gnupg.org/ftp/gcrypt/libgcrypt/libgcrypt-1.12.5.tar.bz2 file://0001-libgcrypt-fix-m4-file-for-oe-core.patch file://0004-tests-Makefile.am-fix-undefined-reference-to-pthread.patch file://0001-tests-Fix-link-errors-for-t-thread-local.patch file://no-native-gpg-error.patch file://no-bench-slope.patch file://run-ptest"
packages/x86-64-v3-poky-linux/libgcrypt/libgcrypt-dbg: PV changed from "1.12.4" to "1.12.5"
packages/x86-64-v3-poky-linux/libgcrypt/libgcrypt-dbg: PKGSIZE changed from 19491832 to 19777976 (+1%)
packages/x86-64-v3-poky-linux/libgcrypt/libgcrypt-dbg: FILELIST: removed "/usr/lib/.debug/libgcrypt.so.20.8.9", added "/usr/lib/libgcrypt/ptest/.debug/t-kem /usr/lib/libgcrypt/ptest/.debug/t-sntrup761 /usr/lib/.debug/libgcrypt.so.20.9.0 /usr/lib/libgcrypt/ptest/.debug/t-ecdsa"
packages/x86-64-v3-poky-linux/libgcrypt/libgcrypt-dbg: PKGV changed from 1.12.4 [default] to 1.12.5 [default]
packages/x86-64-v3-poky-linux/libgcrypt/libgcrypt-dev: PV changed from "1.12.4" to "1.12.5"
packages/x86-64-v3-poky-linux/libgcrypt/libgcrypt-dev: PKGSIZE changed from 132254 to 132309 (+0%)
packages/x86-64-v3-poky-linux/libgcrypt/libgcrypt-dev: PKGV changed from 1.12.4 [default] to 1.12.5 [default]
packages/x86-64-v3-poky-linux/libgcrypt/libgcrypt-doc: PV changed from "1.12.4" to "1.12.5"
packages/x86-64-v3-poky-linux/libgcrypt/libgcrypt-doc: PKGSIZE changed from 357772 to 362758 (+1%)
packages/x86-64-v3-poky-linux/libgcrypt/libgcrypt-doc: PKGV changed from 1.12.4 [default] to 1.12.5 [default]
packages/x86-64-v3-poky-linux/libgcrypt/libgcrypt-locale: PV changed from "1.12.4" to "1.12.5"
packages/x86-64-v3-poky-linux/libgcrypt/libgcrypt-locale: PKGV changed from 1.12.4 [default] to 1.12.5 [default]
packages/x86-64-v3-poky-linux/libgcrypt/libgcrypt-ptest: PV changed from "1.12.4" to "1.12.5"
packages/x86-64-v3-poky-linux/libgcrypt/libgcrypt-ptest: PKGSIZE changed from 51422884 to 51794425 (+1%)
packages/x86-64-v3-poky-linux/libgcrypt/libgcrypt-ptest: FILELIST: added "/usr/lib/libgcrypt/ptest/t-ecdsa /usr/lib/libgcrypt/ptest/t-ecdsa.inp /usr/lib/libgcrypt/ptest/t-kem /usr/lib/libgcrypt/ptest/t-sntrup761"
packages/x86-64-v3-poky-linux/libgcrypt/libgcrypt-ptest: PKGV changed from 1.12.4 [default] to 1.12.5 [default]
packages/x86-64-v3-poky-linux/libgcrypt/libgcrypt-src: PV changed from "1.12.4" to "1.12.5"
packages/x86-64-v3-poky-linux/libgcrypt/libgcrypt-src: PKGSIZE changed from 6050486 to 6152144 (+2%)
packages/x86-64-v3-poky-linux/libgcrypt/libgcrypt-src: FILELIST: directory renamed /usr/src/debug/libgcrypt/1.12.4/cipher -> /usr/src/debug/libgcrypt/1.12.5/cipher, directory renamed /usr/src/debug/libgcrypt/1.12.4/random -> /usr/src/debug/libgcrypt/1.12.5/random, directory renamed /usr/src/debug/libgcrypt/1.12.4/mpi -> /usr/src/debug/libgcrypt/1.12.5/mpi, directory renamed /usr/src/debug/libgcrypt/1.12.4/src -> /usr/src/debug/libgcrypt/1.12.5/src, directory renamed /usr/src/debug/libgcrypt/1.12.4/compat -> /usr/src/debug/libgcrypt/1.12.5/compat, removed "/usr/src/debug/libgcrypt/1.12.4/tests/t-sexp.c /usr/src/debug/libgcrypt/1.12.4/tests/testdrv.c /usr/src/debug/libgcrypt/1.12.4/tests/pkcs1v2-v15s.h /usr/src/debug/libgcrypt/1.12.4/tests/pubkey.c /usr/src/debug/libgcrypt/1.12.4/tests/t-x448.c /usr/src/debug/libgcrypt/1.12.4/tests/hmac.c /usr/src/debug/libgcrypt/1.12.4/tests/hashtest.c /usr/src/debug/libgcrypt/1.12.4/tests/t-mlkem.c /usr/src/debug/libgcrypt/1.12.4/tests/basic.c /usr/s
 rc/debug/libgcrypt/1.12.4/tests/benchmark.c /usr/src/debug/libgcrypt/1.12.4/tests/t-ed448.c /usr/src/debug/libgcrypt/1.12.4/tests/prime.c /usr/src/debug/libgcrypt/1.12.4/tests/pkcs1v2-oaep.h /usr/src/debug/libgcrypt/1.12.4/tests/version.c /usr/src/debug/libgcrypt/1.12.4/tests/pkcs1v2.c /usr/src/debug/libgcrypt/1.12.4/tests/mpitests.c /usr/src/debug/libgcrypt/1.12.4/tests/pkcs1v2-pss.h /usr/src/debug/libgcrypt/1.12.4/tests/t-mldsa.c /usr/src/debug/libgcrypt/1.12.4/tests/t-kdf.c /usr/src/debug/libgcrypt/1.12.4/tests/t-ed25519.c /usr/src/debug/libgcrypt/1.12.4/tests/keygrip.c /usr/src/debug/libgcrypt/1.12.4/tests/t-mpi-point.c /usr/src/debug/libgcrypt/1.12.4/tests/t-mpi-bit.c /usr/src/debug/libgcrypt/1.12.4/tests/stopwatch.h /usr/src/debug/libgcrypt/1.12.4/tests/t-convert.c /usr/src/debug/libgcrypt/1.12.4/tests/t-cv25519.c /usr/src/debug/libgcrypt/1.12.4/tests/t-secmem.c /usr/src/debug/libgcrypt/1.12.4/tests/curves.c /usr/src/debug/libgcrypt/1.12.4/tests/aeswrap.c /usr/src/debug/libgcr
 ypt/1.12.4/tests/t-rsa-pss.c /usr/src/debug/libgcrypt/1.12.4/tests/random.c /usr/src/debug/libgcrypt/1.12.4/tests/keygen.c /usr/src/debug/libgcrypt/1.12.4/tests/fips186-dsa.c /usr/src/debug/libgcrypt/1.12.4/tests/t-lock.c /usr/src/debug/libgcrypt/1.12.4/tests/dsa-rfc6979.c /usr/src/debug/libgcrypt/1.12.4/tests/pkcs1v2-v15c.h /usr/src/debug/libgcrypt/1.12.4/tests/t-common.h", added "/usr/src/debug/libgcrypt/1.12.5/tests/t-sexp.c /usr/src/debug/libgcrypt/1.12.5/tests/testdrv.c /usr/src/debug/libgcrypt/1.12.5/tests/pkcs1v2-v15s.h /usr/src/debug/libgcrypt/1.12.5/tests/pubkey.c /usr/src/debug/libgcrypt/1.12.5/tests/t-x448.c /usr/src/debug/libgcrypt/1.12.5/tests/t-ecdsa.c /usr/src/debug/libgcrypt/1.12.5/tests/hmac.c /usr/src/debug/libgcrypt/1.12.5/tests/hashtest.c /usr/src/debug/libgcrypt/1.12.5/tests/t-mlkem.c /usr/src/debug/libgcrypt/1.12.5/tests/basic.c /usr/src/debug/libgcrypt/1.12.5/tests/benchmark.c /usr/src/debug/libgcrypt/1.12.5/tests/t-ed448.c /usr/src/debug/libgcrypt/1.12.5/test
 s/prime.c /usr/src/debug/libgcrypt/1.12.5/tests/pkcs1v2-oaep.h /usr/src/debug/libgcrypt/1.12.5/tests/version.c /usr/src/debug/libgcrypt/1.12.5/tests/pkcs1v2.c /usr/src/debug/libgcrypt/1.12.5/tests/mpitests.c /usr/src/debug/libgcrypt/1.12.5/tests/pkcs1v2-pss.h /usr/src/debug/libgcrypt/1.12.5/tests/t-mldsa.c /usr/src/debug/libgcrypt/1.12.5/tests/t-kdf.c /usr/src/debug/libgcrypt/1.12.5/tests/t-ed25519.c /usr/src/debug/libgcrypt/1.12.5/tests/keygrip.c /usr/src/debug/libgcrypt/1.12.5/tests/t-mpi-point.c /usr/src/debug/libgcrypt/1.12.5/tests/t-mpi-bit.c /usr/src/debug/libgcrypt/1.12.5/tests/t-kem.c /usr/src/debug/libgcrypt/1.12.5/tests/stopwatch.h /usr/src/debug/libgcrypt/1.12.5/tests/t-convert.c /usr/src/debug/libgcrypt/1.12.5/tests/t-cv25519.c /usr/src/debug/libgcrypt/1.12.5/tests/t-secmem.c /usr/src/debug/libgcrypt/1.12.5/tests/curves.c /usr/src/debug/libgcrypt/1.12.5/tests/t-sntrup761.c /usr/src/debug/libgcrypt/1.12.5/tests/aeswrap.c /usr/src/debug/libgcrypt/1.12.5/tests/t-rsa-pss.c /
 usr/src/debug/libgcrypt/1.12.5/tests/random.c /usr/src/debug/libgcrypt/1.12.5/tests/keygen.c /usr/src/debug/libgcrypt/1.12.5/tests/fips186-dsa.c /usr/src/debug/libgcrypt/1.12.5/tests/t-lock.c /usr/src/debug/libgcrypt/1.12.5/tests/dsa-rfc6979.c /usr/src/debug/libgcrypt/1.12.5/tests/pkcs1v2-v15c.h /usr/src/debug/libgcrypt/1.12.5/tests/t-common.h"
packages/x86-64-v3-poky-linux/libgcrypt/libgcrypt-src: PKGV changed from 1.12.4 [default] to 1.12.5 [default]
packages/x86-64-v3-poky-linux/libgcrypt/libgcrypt-staticdev: PV changed from "1.12.4" to "1.12.5"
packages/x86-64-v3-poky-linux/libgcrypt/libgcrypt-staticdev: PKGV changed from 1.12.4 [default] to 1.12.5 [default]
packages/x86-64-v3-poky-linux/libgcrypt/libgcrypt: PV changed from "1.12.4" to "1.12.5"
packages/x86-64-v3-poky-linux/libgcrypt/libgcrypt: PKGSIZE changed from 1217051 to 1221147 (+0%)
packages/x86-64-v3-poky-linux/libgcrypt/libgcrypt: FILELIST: removed "/usr/lib/libgcrypt.so.20.8.9", added "/usr/lib/libgcrypt.so.20.9.0"
packages/x86-64-v3-poky-linux/libgcrypt/libgcrypt: PKGV changed from 1.12.4 [default] to 1.12.5 [default]
Changes to packages/x86-64-v3-poky-linux/libgcrypt (sysroot):
  /usr/lib/libgcrypt.so.20 changed symlink target from libgcrypt.so.20.8.9 to libgcrypt.so.20.9.0
  /usr/lib/libgcrypt.so changed symlink target from libgcrypt.so.20.8.9 to libgcrypt.so.20.9.0
  /usr/lib/libgcrypt.so.20.8.9 moved to /usr/lib/libgcrypt.so.20.9.0
Changes to packages/x86_64-linux/libgcrypt-native (sysroot):
  /usr/lib/libgcrypt.so.20 changed symlink target from libgcrypt.so.20.8.9 to libgcrypt.so.20.9.0
  /usr/lib/libgcrypt.so changed symlink target from libgcrypt.so.20.8.9 to libgcrypt.so.20.9.0
  /usr/lib/libgcrypt.so.20.8.9 moved to /usr/lib/libgcrypt.so.20.9.0

--===============2240814733773662363==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="libgcrypt-changelog.txt"

Release 1.12.5.
tests/random: fix recursion on Windows when program path uses '/'
tests: Add some more tests to the testdrv.
tests: Fix testdrv if random(6) is installed, add --valgrind option.
cipher:kyber: Fix decapsulation key check.
sexp: Fix invalid read access after having copied a list.
cipher:ecc:encrypt: Validate public key for Classic curves.
cipher:kem: Fix DHKEM constant for the one with X448.
cipher:kem:kyber: Fix for transient-key generation.
kyber: Allow key generation using standard strong random.
cipher:kem:kyber: Add input validations of FIPS 203.
sexp: Avoid calling BUG() for a corrupted list.
malloc/malloc_secure: Allow zero size allocation.
serpent-avx512-x86: use depth-optimized vpternlogd S-boxes.
cipher:elgamal: Validate input public key in elg_verify.
mpi: Fix NULL pointer dereference in mpi_invm for a zero.
cipher:mldsa: Fix key generation without a seed.
random:csprng: Fix clearing KEYPOOL.
cipher:kyber: Use NOINLINE_FUNC for crypto_kem_keypair_derand_*.
cipher:kem:ecc: Use GCRYECC_FLAG_LEAST_LEAK.
ecc: Fix keygrip computation for SAFECURVE.
tests/t-sntrup761: add checksum test from libntruprime.
salsa20: allow setting block counter with 16-byte IV.
sntrup761: fix implicit rejection key in decapsulation.
aria: add x86_64 GFNI/AVX512 1-block implementation.
aria: add x86_64 GFNI/AVX 1-block implementation.
aria: add x86_64 AESNI/AVX 1-block implementation.
aria: use little-endian word order for encrypt/decrypt.
Add OIDs for AESWRAP and GCRY_PK_MLKEM.
random: Make sure GCRYCTL_CLOSE_RANDOM_DEVICE finish nonce buffer.
camellia-gfni-avx512: speed up 1-block implementation.
tests/testdrv: fix const qualifier warning with C23 strrchr.
twofish: add bulk CTR32LE mode for GCM-SIV.
tests/basic: add GCM-SIV bulk test for all 128-bit block ciphers.
cipher: keep context copy for reset only for ciphers that need it.
rijndael-riscv-zvkned: use Zvbc for XTS tweak multiplication.
rijndael-riscv-zvkned: shorten CBC/CFB encryption dependency chain.
sha1: add RISC-V Zvkb intrinsics implementation.
simd-common-riscv: faster vector register clearing.
cipher-gcm-riscv-zvkg: use fractional LMUL for POLYVAL byte reversal.
rijndael-vp-riscv: use LMUL that gives 128-bit register group.
rijndael-riscv-zvkned: optimize OCB offset generation.
sm4: add RISC-V Zvksed intrinsics implementation.
sm3: add RISC-V Zvksh intrinsics implementation.
sha2-riscv-zvknh: note fractional LMUL blocked by QEMU bug.
sha512-riscv-zvknhb-zvkb: use LMUL=1 with VLEN>=256.
poly1305: add RISC-V vector intrinsics implementation.
chacha20-riscv: use generic C for less than four remaining blocks.
chacha20-riscv: use 4-field segment load/store in multi-block path.
chacha20: add RISC-V Zvkb intrinsics implementation.
tests/bench-slope: add --buf-start option.
dilithium: Allow signing from unexpanded private key.
dilithium: Allow for an empty label parameter also for signing.
dilithium: Allow for an empty label parameter.
doc: Adjust upload rule to the new new server.
cipher: add dependency tracking to custom compile rules.
rijndael-vaes: simplify OCB L-array setup.
hwf-x86: detect Zen5 by family and model.
poly1305-avx512: fix lost carry and bit 130 in base 2^44 conversions.
poly1305-p10le: fix lost carry in conversion from base 2^26.
rijndael-riscv-zvkned: VLEN agnostic bulk block processing.
hwf-riscv: detect Zvkb also from Zvbb.
aarch64-asm: use common CLEAR_REG definition.
build: set symbol underscore prefix for all Darwin hosts.
aarch64-asm: fix macOS build and enable asm implementations.
tests/basic: fix -Wstringop-overflow warning in ctr_reset.
tests/basic: add MAC verify API test for bad tag length.
tests/basic: deduplicate vector cluttering hwf detection.
tests/basic: add vector cluttering for ppc64.
tests/basic: add vector cluttering for riscv.
tests/basic: clutter YMM and ZMM registers on i386 and AMD64.
cipher: remove unneeded vzeroupper from AVX implementations.

--===============2240814733773662363==
Content-Type: application/octet-stream
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
 filename="0001-libgcrypt-upgrade-1.12.4-1.12.5.patch"

RnJvbSA2ZTkxZTQ0ZmZjOGJjNTZlZWU1OTc4OTc1MGRiYTIxNGRjYjc4MzM5IE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBVcGdyYWRlIEhlbHBlciA8YXVoQHlvY3RvcHJvamVjdC5vcmc+
CkRhdGU6IFdlZCwgOSBEZWMgMjAyNiAwNTo0OTo0NyArMDAwMApTdWJqZWN0OiBbUEFUQ0hdIGxp
YmdjcnlwdDogdXBncmFkZSAxLjEyLjQgLT4gMS4xMi41CgpSZWxlYXNlIDEuMTIuNS4KdGVzdHMv
cmFuZG9tOiBmaXggcmVjdXJzaW9uIG9uIFdpbmRvd3Mgd2hlbiBwcm9ncmFtIHBhdGggdXNlcyAn
LycKdGVzdHM6IEFkZCBzb21lIG1vcmUgdGVzdHMgdG8gdGhlIHRlc3RkcnYuCnRlc3RzOiBGaXgg
dGVzdGRydiBpZiByYW5kb20oNikgaXMgaW5zdGFsbGVkLCBhZGQgLS12YWxncmluZCBvcHRpb24u
CmNpcGhlcjpreWJlcjogRml4IGRlY2Fwc3VsYXRpb24ga2V5IGNoZWNrLgpzZXhwOiBGaXggaW52
YWxpZCByZWFkIGFjY2VzcyBhZnRlciBoYXZpbmcgY29waWVkIGEgbGlzdC4KY2lwaGVyOmVjYzpl
bmNyeXB0OiBWYWxpZGF0ZSBwdWJsaWMga2V5IGZvciBDbGFzc2ljIGN1cnZlcy4KY2lwaGVyOmtl
bTogRml4IERIS0VNIGNvbnN0YW50IGZvciB0aGUgb25lIHdpdGggWDQ0OC4KY2lwaGVyOmtlbTpr
eWJlcjogRml4IGZvciB0cmFuc2llbnQta2V5IGdlbmVyYXRpb24uCmt5YmVyOiBBbGxvdyBrZXkg
Z2VuZXJhdGlvbiB1c2luZyBzdGFuZGFyZCBzdHJvbmcgcmFuZG9tLgpjaXBoZXI6a2VtOmt5YmVy
OiBBZGQgaW5wdXQgdmFsaWRhdGlvbnMgb2YgRklQUyAyMDMuCnNleHA6IEF2b2lkIGNhbGxpbmcg
QlVHKCkgZm9yIGEgY29ycnVwdGVkIGxpc3QuCm1hbGxvYy9tYWxsb2Nfc2VjdXJlOiBBbGxvdyB6
ZXJvIHNpemUgYWxsb2NhdGlvbi4Kc2VycGVudC1hdng1MTIteDg2OiB1c2UgZGVwdGgtb3B0aW1p
emVkIHZwdGVybmxvZ2QgUy1ib3hlcy4KY2lwaGVyOmVsZ2FtYWw6IFZhbGlkYXRlIGlucHV0IHB1
YmxpYyBrZXkgaW4gZWxnX3ZlcmlmeS4KbXBpOiBGaXggTlVMTCBwb2ludGVyIGRlcmVmZXJlbmNl
IGluIG1waV9pbnZtIGZvciBhIHplcm8uCmNpcGhlcjptbGRzYTogRml4IGtleSBnZW5lcmF0aW9u
IHdpdGhvdXQgYSBzZWVkLgpyYW5kb206Y3Nwcm5nOiBGaXggY2xlYXJpbmcgS0VZUE9PTC4KY2lw
aGVyOmt5YmVyOiBVc2UgTk9JTkxJTkVfRlVOQyBmb3IgY3J5cHRvX2tlbV9rZXlwYWlyX2RlcmFu
ZF8qLgpjaXBoZXI6a2VtOmVjYzogVXNlIEdDUllFQ0NfRkxBR19MRUFTVF9MRUFLLgplY2M6IEZp
eCBrZXlncmlwIGNvbXB1dGF0aW9uIGZvciBTQUZFQ1VSVkUuCnRlc3RzL3Qtc250cnVwNzYxOiBh
ZGQgY2hlY2tzdW0gdGVzdCBmcm9tIGxpYm50cnVwcmltZS4Kc2Fsc2EyMDogYWxsb3cgc2V0dGlu
ZyBibG9jayBjb3VudGVyIHdpdGggMTYtYnl0ZSBJVi4Kc250cnVwNzYxOiBmaXggaW1wbGljaXQg
cmVqZWN0aW9uIGtleSBpbiBkZWNhcHN1bGF0aW9uLgphcmlhOiBhZGQgeDg2XzY0IEdGTkkvQVZY
NTEyIDEtYmxvY2sgaW1wbGVtZW50YXRpb24uCmFyaWE6IGFkZCB4ODZfNjQgR0ZOSS9BVlggMS1i
bG9jayBpbXBsZW1lbnRhdGlvbi4KYXJpYTogYWRkIHg4Nl82NCBBRVNOSS9BVlggMS1ibG9jayBp
bXBsZW1lbnRhdGlvbi4KYXJpYTogdXNlIGxpdHRsZS1lbmRpYW4gd29yZCBvcmRlciBmb3IgZW5j
cnlwdC9kZWNyeXB0LgpBZGQgT0lEcyBmb3IgQUVTV1JBUCBhbmQgR0NSWV9QS19NTEtFTS4KcmFu
ZG9tOiBNYWtlIHN1cmUgR0NSWUNUTF9DTE9TRV9SQU5ET01fREVWSUNFIGZpbmlzaCBub25jZSBi
dWZmZXIuCmNhbWVsbGlhLWdmbmktYXZ4NTEyOiBzcGVlZCB1cCAxLWJsb2NrIGltcGxlbWVudGF0
aW9uLgp0ZXN0cy90ZXN0ZHJ2OiBmaXggY29uc3QgcXVhbGlmaWVyIHdhcm5pbmcgd2l0aCBDMjMg
c3RycmNoci4KdHdvZmlzaDogYWRkIGJ1bGsgQ1RSMzJMRSBtb2RlIGZvciBHQ00tU0lWLgp0ZXN0
cy9iYXNpYzogYWRkIEdDTS1TSVYgYnVsayB0ZXN0IGZvciBhbGwgMTI4LWJpdCBibG9jayBjaXBo
ZXJzLgpjaXBoZXI6IGtlZXAgY29udGV4dCBjb3B5IGZvciByZXNldCBvbmx5IGZvciBjaXBoZXJz
IHRoYXQgbmVlZCBpdC4KcmlqbmRhZWwtcmlzY3YtenZrbmVkOiB1c2UgWnZiYyBmb3IgWFRTIHR3
ZWFrIG11bHRpcGxpY2F0aW9uLgpyaWpuZGFlbC1yaXNjdi16dmtuZWQ6IHNob3J0ZW4gQ0JDL0NG
QiBlbmNyeXB0aW9uIGRlcGVuZGVuY3kgY2hhaW4uCnNoYTE6IGFkZCBSSVNDLVYgWnZrYiBpbnRy
aW5zaWNzIGltcGxlbWVudGF0aW9uLgpzaW1kLWNvbW1vbi1yaXNjdjogZmFzdGVyIHZlY3RvciBy
ZWdpc3RlciBjbGVhcmluZy4KY2lwaGVyLWdjbS1yaXNjdi16dmtnOiB1c2UgZnJhY3Rpb25hbCBM
TVVMIGZvciBQT0xZVkFMIGJ5dGUgcmV2ZXJzYWwuCnJpam5kYWVsLXZwLXJpc2N2OiB1c2UgTE1V
TCB0aGF0IGdpdmVzIDEyOC1iaXQgcmVnaXN0ZXIgZ3JvdXAuCnJpam5kYWVsLXJpc2N2LXp2a25l
ZDogb3B0aW1pemUgT0NCIG9mZnNldCBnZW5lcmF0aW9uLgpzbTQ6IGFkZCBSSVNDLVYgWnZrc2Vk
IGludHJpbnNpY3MgaW1wbGVtZW50YXRpb24uCnNtMzogYWRkIFJJU0MtViBadmtzaCBpbnRyaW5z
aWNzIGltcGxlbWVudGF0aW9uLgpzaGEyLXJpc2N2LXp2a25oOiBub3RlIGZyYWN0aW9uYWwgTE1V
TCBibG9ja2VkIGJ5IFFFTVUgYnVnLgpzaGE1MTItcmlzY3YtenZrbmhiLXp2a2I6IHVzZSBMTVVM
PTEgd2l0aCBWTEVOPj0yNTYuCnBvbHkxMzA1OiBhZGQgUklTQy1WIHZlY3RvciBpbnRyaW5zaWNz
IGltcGxlbWVudGF0aW9uLgpjaGFjaGEyMC1yaXNjdjogdXNlIGdlbmVyaWMgQyBmb3IgbGVzcyB0
aGFuIGZvdXIgcmVtYWluaW5nIGJsb2Nrcy4KY2hhY2hhMjAtcmlzY3Y6IHVzZSA0LWZpZWxkIHNl
Z21lbnQgbG9hZC9zdG9yZSBpbiBtdWx0aS1ibG9jayBwYXRoLgpjaGFjaGEyMDogYWRkIFJJU0Mt
ViBadmtiIGludHJpbnNpY3MgaW1wbGVtZW50YXRpb24uCnRlc3RzL2JlbmNoLXNsb3BlOiBhZGQg
LS1idWYtc3RhcnQgb3B0aW9uLgpkaWxpdGhpdW06IEFsbG93IHNpZ25pbmcgZnJvbSB1bmV4cGFu
ZGVkIHByaXZhdGUga2V5LgpkaWxpdGhpdW06IEFsbG93IGZvciBhbiBlbXB0eSBsYWJlbCBwYXJh
bWV0ZXIgYWxzbyBmb3Igc2lnbmluZy4KZGlsaXRoaXVtOiBBbGxvdyBmb3IgYW4gZW1wdHkgbGFi
ZWwgcGFyYW1ldGVyLgpkb2M6IEFkanVzdCB1cGxvYWQgcnVsZSB0byB0aGUgbmV3IG5ldyBzZXJ2
ZXIuCmNpcGhlcjogYWRkIGRlcGVuZGVuY3kgdHJhY2tpbmcgdG8gY3VzdG9tIGNvbXBpbGUgcnVs
ZXMuCnJpam5kYWVsLXZhZXM6IHNpbXBsaWZ5IE9DQiBMLWFycmF5IHNldHVwLgpod2YteDg2OiBk
ZXRlY3QgWmVuNSBieSBmYW1pbHkgYW5kIG1vZGVsLgpwb2x5MTMwNS1hdng1MTI6IGZpeCBsb3N0
IGNhcnJ5IGFuZCBiaXQgMTMwIGluIGJhc2UgMl40NCBjb252ZXJzaW9ucy4KcG9seTEzMDUtcDEw
bGU6IGZpeCBsb3N0IGNhcnJ5IGluIGNvbnZlcnNpb24gZnJvbSBiYXNlIDJeMjYuCnJpam5kYWVs
LXJpc2N2LXp2a25lZDogVkxFTiBhZ25vc3RpYyBidWxrIGJsb2NrIHByb2Nlc3NpbmcuCmh3Zi1y
aXNjdjogZGV0ZWN0IFp2a2IgYWxzbyBmcm9tIFp2YmIuCmFhcmNoNjQtYXNtOiB1c2UgY29tbW9u
IENMRUFSX1JFRyBkZWZpbml0aW9uLgpidWlsZDogc2V0IHN5bWJvbCB1bmRlcnNjb3JlIHByZWZp
eCBmb3IgYWxsIERhcndpbiBob3N0cy4KYWFyY2g2NC1hc206IGZpeCBtYWNPUyBidWlsZCBhbmQg
ZW5hYmxlIGFzbSBpbXBsZW1lbnRhdGlvbnMuCnRlc3RzL2Jhc2ljOiBmaXggLVdzdHJpbmdvcC1v
dmVyZmxvdyB3YXJuaW5nIGluIGN0cl9yZXNldC4KdGVzdHMvYmFzaWM6IGFkZCBNQUMgdmVyaWZ5
IEFQSSB0ZXN0IGZvciBiYWQgdGFnIGxlbmd0aC4KdGVzdHMvYmFzaWM6IGRlZHVwbGljYXRlIHZl
Y3RvciBjbHV0dGVyaW5nIGh3ZiBkZXRlY3Rpb24uCnRlc3RzL2Jhc2ljOiBhZGQgdmVjdG9yIGNs
dXR0ZXJpbmcgZm9yIHBwYzY0Lgp0ZXN0cy9iYXNpYzogYWRkIHZlY3RvciBjbHV0dGVyaW5nIGZv
ciByaXNjdi4KdGVzdHMvYmFzaWM6IGNsdXR0ZXIgWU1NIGFuZCBaTU0gcmVnaXN0ZXJzIG9uIGkz
ODYgYW5kIEFNRDY0LgpjaXBoZXI6IHJlbW92ZSB1bm5lZWRlZCB2emVyb3VwcGVyIGZyb20gQVZY
IGltcGxlbWVudGF0aW9ucy4KLS0tCiAuLi4wMS1saWJnY3J5cHQtZml4LW00LWZpbGUtZm9yLW9l
LWNvcmUucGF0Y2ggfCAgMiArLQogLi4ucy1GaXgtbGluay1lcnJvcnMtZm9yLXQtdGhyZWFkLWxv
Y2FsLnBhdGNoIHwgIDIgKy0KIC4uLm0tZml4LXVuZGVmaW5lZC1yZWZlcmVuY2UtdG8tcHRocmVh
ZC5wYXRjaCB8ICAyICstCiAuLi4vbGliZ2NyeXB0L2ZpbGVzL25vLWJlbmNoLXNsb3BlLnBhdGNo
ICAgICAgfCAxMCArKysrLS0tLQogLi4uL2xpYmdjcnlwdC9maWxlcy9uby1uYXRpdmUtZ3BnLWVy
cm9yLnBhdGNoIHwgIDQgKy0tCiAuLi5pYmdjcnlwdF8xLjEyLjQuYmIgPT4gbGliZ2NyeXB0XzEu
MTIuNS5iYn0gfCAyNSArKysrKysrKysrKysrKysrKy0tCiA2IGZpbGVzIGNoYW5nZWQsIDMzIGlu
c2VydGlvbnMoKyksIDEyIGRlbGV0aW9ucygtKQogcmVuYW1lIG1ldGEvcmVjaXBlcy1zdXBwb3J0
L2xpYmdjcnlwdC97bGliZ2NyeXB0XzEuMTIuNC5iYiA9PiBsaWJnY3J5cHRfMS4xMi41LmJifSAo
NzIlKQoKZGlmZiAtLWdpdCBhL21ldGEvcmVjaXBlcy1zdXBwb3J0L2xpYmdjcnlwdC9maWxlcy8w
MDAxLWxpYmdjcnlwdC1maXgtbTQtZmlsZS1mb3Itb2UtY29yZS5wYXRjaCBiL21ldGEvcmVjaXBl
cy1zdXBwb3J0L2xpYmdjcnlwdC9maWxlcy8wMDAxLWxpYmdjcnlwdC1maXgtbTQtZmlsZS1mb3It
b2UtY29yZS5wYXRjaAppbmRleCAxMDAwYmZkZWM0Li4yMjEyYWZkZjMyIDEwMDY0NAotLS0gYS9t
ZXRhL3JlY2lwZXMtc3VwcG9ydC9saWJnY3J5cHQvZmlsZXMvMDAwMS1saWJnY3J5cHQtZml4LW00
LWZpbGUtZm9yLW9lLWNvcmUucGF0Y2gKKysrIGIvbWV0YS9yZWNpcGVzLXN1cHBvcnQvbGliZ2Ny
eXB0L2ZpbGVzLzAwMDEtbGliZ2NyeXB0LWZpeC1tNC1maWxlLWZvci1vZS1jb3JlLnBhdGNoCkBA
IC0xLDQgKzEsNCBAQAotRnJvbSA2NDdlYjc0NzA1N2ZjNTYxMDRlZWFlNzEwOGFjNzcyNjEyNzI1
MzI2IE1vbiBTZXAgMTcgMDA6MDA6MDAgMjAwMQorRnJvbSBjMzVlNjNmYzYwMGFlYTY5OWZkZTk0
YjE0ZWYwY2Y0MjJhZjBjM2QyIE1vbiBTZXAgMTcgMDA6MDA6MDAgMjAwMQogRnJvbTogVHJldm9y
IEdhbWJsaW4gPHRyZXZvci5nYW1ibGluQHdpbmRyaXZlci5jb20+CiBEYXRlOiBUdWUsIDI5IE9j
dCAyMDE5IDE0OjA4OjMyIC0wNDAwCiBTdWJqZWN0OiBbUEFUQ0hdIGxpYmdjcnlwdDogZml4IG00
IGZpbGUgZm9yIG9lLWNvcmUKZGlmZiAtLWdpdCBhL21ldGEvcmVjaXBlcy1zdXBwb3J0L2xpYmdj
cnlwdC9maWxlcy8wMDAxLXRlc3RzLUZpeC1saW5rLWVycm9ycy1mb3ItdC10aHJlYWQtbG9jYWwu
cGF0Y2ggYi9tZXRhL3JlY2lwZXMtc3VwcG9ydC9saWJnY3J5cHQvZmlsZXMvMDAwMS10ZXN0cy1G
aXgtbGluay1lcnJvcnMtZm9yLXQtdGhyZWFkLWxvY2FsLnBhdGNoCmluZGV4IDUxZDMxMDMxN2Eu
LjcyY2MwNTJlMGMgMTAwNjQ0Ci0tLSBhL21ldGEvcmVjaXBlcy1zdXBwb3J0L2xpYmdjcnlwdC9m
aWxlcy8wMDAxLXRlc3RzLUZpeC1saW5rLWVycm9ycy1mb3ItdC10aHJlYWQtbG9jYWwucGF0Y2gK
KysrIGIvbWV0YS9yZWNpcGVzLXN1cHBvcnQvbGliZ2NyeXB0L2ZpbGVzLzAwMDEtdGVzdHMtRml4
LWxpbmstZXJyb3JzLWZvci10LXRocmVhZC1sb2NhbC5wYXRjaApAQCAtMSw0ICsxLDQgQEAKLUZy
b20gMzIyZmFlZjA0MThlMzQ1ZDAxMmI5ZmQ2ZDBiYzJiMmUzNjU1NjIxYSBNb24gU2VwIDE3IDAw
OjAwOjAwIDIwMDEKK0Zyb20gZmVlNGU0MzVjNDI5MDYyY2M1NDA2Y2M1ZWY0YTg1NmU4YjljYThl
ZiBNb24gU2VwIDE3IDAwOjAwOjAwIDIwMDEKIEZyb206IENvbGxpbiBGdW5rIDxjb2xsaW4uZnVu
azFAZ21haWwuY29tPgogRGF0ZTogV2VkLCAyNyBBdWcgMjAyNSAxMTo0OTowNiArMDgwMAogU3Vi
amVjdDogW1BBVENIXSB0ZXN0czogRml4IGxpbmsgZXJyb3JzIGZvciB0LXRocmVhZC1sb2NhbC4K
ZGlmZiAtLWdpdCBhL21ldGEvcmVjaXBlcy1zdXBwb3J0L2xpYmdjcnlwdC9maWxlcy8wMDA0LXRl
c3RzLU1ha2VmaWxlLmFtLWZpeC11bmRlZmluZWQtcmVmZXJlbmNlLXRvLXB0aHJlYWQucGF0Y2gg
Yi9tZXRhL3JlY2lwZXMtc3VwcG9ydC9saWJnY3J5cHQvZmlsZXMvMDAwNC10ZXN0cy1NYWtlZmls
ZS5hbS1maXgtdW5kZWZpbmVkLXJlZmVyZW5jZS10by1wdGhyZWFkLnBhdGNoCmluZGV4IGNkNjNj
NTQ4NmUuLjMzMDBlYWZkOWMgMTAwNjQ0Ci0tLSBhL21ldGEvcmVjaXBlcy1zdXBwb3J0L2xpYmdj
cnlwdC9maWxlcy8wMDA0LXRlc3RzLU1ha2VmaWxlLmFtLWZpeC11bmRlZmluZWQtcmVmZXJlbmNl
LXRvLXB0aHJlYWQucGF0Y2gKKysrIGIvbWV0YS9yZWNpcGVzLXN1cHBvcnQvbGliZ2NyeXB0L2Zp
bGVzLzAwMDQtdGVzdHMtTWFrZWZpbGUuYW0tZml4LXVuZGVmaW5lZC1yZWZlcmVuY2UtdG8tcHRo
cmVhZC5wYXRjaApAQCAtMSw0ICsxLDQgQEAKLUZyb20gNzM5NGE1YmY4OTc2MDgyMjUxNWVhNWIx
NTNjODNmNmQ5MGVmOTVhYiBNb24gU2VwIDE3IDAwOjAwOjAwIDIwMDEKK0Zyb20gNmY0NDllODdh
NDZmMjMyZGYyMjcwYzgwNmU2YTFmZWFkZDE2YjNiNSBNb24gU2VwIDE3IDAwOjAwOjAwIDIwMDEK
IEZyb206IEhvbmd4dSBKaWEgPGhvbmd4dS5qaWFAd2luZHJpdmVyLmNvbT4KIERhdGU6IFdlZCwg
MjcgQXVnIDIwMjUgMTE6NDY6MTcgKzA4MDAKIFN1YmplY3Q6IFtQQVRDSF0gdGVzdHMvTWFrZWZp
bGUuYW06IGZpeCB1bmRlZmluZWQgcmVmZXJlbmNlIHRvCmRpZmYgLS1naXQgYS9tZXRhL3JlY2lw
ZXMtc3VwcG9ydC9saWJnY3J5cHQvZmlsZXMvbm8tYmVuY2gtc2xvcGUucGF0Y2ggYi9tZXRhL3Jl
Y2lwZXMtc3VwcG9ydC9saWJnY3J5cHQvZmlsZXMvbm8tYmVuY2gtc2xvcGUucGF0Y2gKaW5kZXgg
OTA3YWEwOTk5ZC4uMmI4NzU2N2IyMiAxMDA2NDQKLS0tIGEvbWV0YS9yZWNpcGVzLXN1cHBvcnQv
bGliZ2NyeXB0L2ZpbGVzL25vLWJlbmNoLXNsb3BlLnBhdGNoCisrKyBiL21ldGEvcmVjaXBlcy1z
dXBwb3J0L2xpYmdjcnlwdC9maWxlcy9uby1iZW5jaC1zbG9wZS5wYXRjaApAQCAtMSw0ICsxLDQg
QEAKLUZyb20gMjQxNzJlMmNhYzk1ZDJmNGQ2NmNlNTU1NzVmZjE0YmQyM2U0ODY3NCBNb24gU2Vw
IDE3IDAwOjAwOjAwIDIwMDEKK0Zyb20gNTEyNGVmYjVhM2MwNjMyZTBhYmY1ZTA5MWY2YzEzOGUz
NjM1MjkyNSBNb24gU2VwIDE3IDAwOjAwOjAwIDIwMDEKIEZyb206IFJvc3MgQnVydG9uIDxyb3Nz
LmJ1cnRvbkBhcm0uY29tPgogRGF0ZTogRnJpLCA5IFNlcCAyMDIyIDExOjEzOjM3ICswMTAwCiBT
dWJqZWN0OiBbUEFUQ0hdIGxpYmdjcnlwdDogZGlzYWJsZSBiZW5jaC1zbG9wZSB0ZXN0IGNhc2UK
QEAgLTE1LDEyICsxNSwxMiBAQCBTaWduZWQtb2ZmLWJ5OiBSb3NzIEJ1cnRvbiA8cm9zcy5idXJ0
b25AYXJtLmNvbT4KICAxIGZpbGUgY2hhbmdlZCwgMSBkZWxldGlvbigtKQogCiBkaWZmIC0tZ2l0
IGEvdGVzdHMvdGVzdGRydi5jIGIvdGVzdHMvdGVzdGRydi5jCi1pbmRleCBiZmZhM2NjLi5hMjI4
YTI4IDEwMDY0NAoraW5kZXggNmFhNmYxYy4uMmE4OWI0ZCAxMDA2NDQKIC0tLSBhL3Rlc3RzL3Rl
c3RkcnYuYwogKysrIGIvdGVzdHMvdGVzdGRydi5jCi1AQCAtNzksNyArNzksNiBAQCBzdGF0aWMg
c3RydWN0IHsKLSAgICB7ICJ0LW1sa2VtIiAgICAgfSwKLSAgICB7ICJ0LW1sZHNhIiAgICAgfSwK
K0BAIC04Myw3ICs4Myw2IEBAIHN0YXRpYyBzdHJ1Y3QgeworICAgIHsgInQtc250cnVwNzYxIiB9
LAorICAgIHsgInQta2VtIiAgICAgICB9LAogICAgIHsgImJlbmNobWFyayIgICB9LAogLSAgIHsg
ImJlbmNoLXNsb3BlIiB9LAogICAgIHsgImhhc2h0ZXN0LTZnIiwgImhhc2h0ZXN0IiwgIi0taHVn
ZWJsb2NrIC0tZ2lncyA2IFNIQTEgU0hBMjU2IFNIQTUxMiAiCmRpZmYgLS1naXQgYS9tZXRhL3Jl
Y2lwZXMtc3VwcG9ydC9saWJnY3J5cHQvZmlsZXMvbm8tbmF0aXZlLWdwZy1lcnJvci5wYXRjaCBi
L21ldGEvcmVjaXBlcy1zdXBwb3J0L2xpYmdjcnlwdC9maWxlcy9uby1uYXRpdmUtZ3BnLWVycm9y
LnBhdGNoCmluZGV4IGU1ZTNiN2NmZmYuLmUxNDliMDhjYmMgMTAwNjQ0Ci0tLSBhL21ldGEvcmVj
aXBlcy1zdXBwb3J0L2xpYmdjcnlwdC9maWxlcy9uby1uYXRpdmUtZ3BnLWVycm9yLnBhdGNoCisr
KyBiL21ldGEvcmVjaXBlcy1zdXBwb3J0L2xpYmdjcnlwdC9maWxlcy9uby1uYXRpdmUtZ3BnLWVy
cm9yLnBhdGNoCkBAIC0xLDQgKzEsNCBAQAotRnJvbSBkNzU3NjU3Y2ZlY2Y5ZDEyNjhiNGEwMDQ1
NDZjZjE1NTYyZDU4YTQ5IE1vbiBTZXAgMTcgMDA6MDA6MDAgMjAwMQorRnJvbSBjNDgwZDkyZjli
Yzg3NGI4YzIwYzdjNWNkNmM1YWQzZTE5MWM1NmRmIE1vbiBTZXAgMTcgMDA6MDA6MDAgMjAwMQog
RnJvbTogUm9zcyBCdXJ0b24gPHJvc3MuYnVydG9uQGFybS5jb20+CiBEYXRlOiBGcmksIDI2IEF1
ZyAyMDIyIDE1OjIzOjM3ICswMTAwCiBTdWJqZWN0OiBbUEFUQ0hdIGxpYmdjcnlwdDogcmV3cml0
ZSBwdGVzdApAQCAtMTMsNyArMTMsNyBAQCBTaWduZWQtb2ZmLWJ5OiBSb3NzIEJ1cnRvbiA8cm9z
cy5idXJ0b25AYXJtLmNvbT4KICAxIGZpbGUgY2hhbmdlZCwgMSBkZWxldGlvbigtKQogCiBkaWZm
IC0tZ2l0IGEvdGVzdHMvdGVzdGRydi5jIGIvdGVzdHMvdGVzdGRydi5jCi1pbmRleCA3NzQzMjU4
Li5iZmZhM2NjIDEwMDY0NAoraW5kZXggZTNiYzJiOS4uNmFhNmYxYyAxMDA2NDQKIC0tLSBhL3Rl
c3RzL3Rlc3RkcnYuYwogKysrIGIvdGVzdHMvdGVzdGRydi5jCiBAQCAtMzIsNyArMzIsNiBAQApk
aWZmIC0tZ2l0IGEvbWV0YS9yZWNpcGVzLXN1cHBvcnQvbGliZ2NyeXB0L2xpYmdjcnlwdF8xLjEy
LjQuYmIgYi9tZXRhL3JlY2lwZXMtc3VwcG9ydC9saWJnY3J5cHQvbGliZ2NyeXB0XzEuMTIuNS5i
YgpzaW1pbGFyaXR5IGluZGV4IDcyJQpyZW5hbWUgZnJvbSBtZXRhL3JlY2lwZXMtc3VwcG9ydC9s
aWJnY3J5cHQvbGliZ2NyeXB0XzEuMTIuNC5iYgpyZW5hbWUgdG8gbWV0YS9yZWNpcGVzLXN1cHBv
cnQvbGliZ2NyeXB0L2xpYmdjcnlwdF8xLjEyLjUuYmIKaW5kZXggMWIyYjFkYzEzYi4uOGQ4MTNh
NjM1NCAxMDA2NDQKLS0tIGEvbWV0YS9yZWNpcGVzLXN1cHBvcnQvbGliZ2NyeXB0L2xpYmdjcnlw
dF8xLjEyLjQuYmIKKysrIGIvbWV0YS9yZWNpcGVzLXN1cHBvcnQvbGliZ2NyeXB0L2xpYmdjcnlw
dF8xLjEyLjUuYmIKQEAgLTEsMyArMSwyNCBAQAorIyBGSVhNRTogdGhlIExJQ19GSUxFU19DSEtT
VU0gdmFsdWVzIGhhdmUgYmVlbiB1cGRhdGVkIGJ5ICdkZXZ0b29sIHVwZ3JhZGUnLgorIyBUaGUg
Zm9sbG93aW5nIGlzIHRoZSBkaWZmZXJlbmNlIGJldHdlZW4gdGhlIG9sZCBhbmQgdGhlIG5ldyBs
aWNlbnNlIHRleHQuCisjIFBsZWFzZSB1cGRhdGUgdGhlIExJQ0VOU0UgdmFsdWUgaWYgbmVlZGVk
LCBhbmQgc3VtbWFyaXplIHRoZSBjaGFuZ2VzIGluCisjIHRoZSBjb21taXQgbWVzc2FnZSB2aWEg
J0xpY2Vuc2UtVXBkYXRlOicgdGFnLgorIyAoZXhhbXBsZTogJ0xpY2Vuc2UtVXBkYXRlOiBjb3B5
cmlnaHQgeWVhcnMgdXBkYXRlZC4nKQorIworIyBUaGUgY2hhbmdlczoKKyMKKyMgLS0tIExJQ0VO
U0VTCisjICsrKyBMSUNFTlNFUworIyBAQCAtMTcwLDYgKzE3MCw3IEBACisjICAgIEZvciBmaWxl
czoKKyMgICAgLSBjaXBoZXIvY2lwaGVyLWdjbS1wcGMuYworIyAgICAtIGNpcGhlci9rZWNjYWst
YW1kNjQtYXZ4NTEyLlMKKyMgKyAgLSBjaXBoZXIvcG9seTEzMDUtcmlzY3Ytdi5jCisjICAKKyMg
ICMrYmVnaW5fcXVvdGUKKyMgICBDb3B5cmlnaHQgKGMpIDIwMDYsIENSWVBUT0dBTVMgYnkgPGFw
cHJvQG9wZW5zc2wub3JnPgorIyAKKyMKKwogU1VNTUFSWSA9ICJHZW5lcmFsIHB1cnBvc2UgY3J5
cHRvZ3JhcGhpYyBsaWJyYXJ5IGJhc2VkIG9uIHRoZSBjb2RlIGZyb20gR251UEciCiBERVNDUklQ
VElPTiA9ICJBIGNyeXB0b2dyYXBoeSBsaWJyYXJ5IGRldmVsb3BlZCBhcyBhIHNlcGFyYXRlZCBt
b2R1bGUgb2YgR251UEcuIFwKIEl0IGNhbiBhbHNvIGJlIHVzZWQgaW5kZXBlbmRlbnRseSBvZiBH
bnVQRywgYnV0IGRlcGVuZHMgb24gaXRzIGVycm9yLXJlcG9ydGluZyBcCkBAIC0xMiw3ICszMyw3
IEBAIExJQ0VOU0U6JHtQTn0tZGV2ID0gIkdQTC0yLjAtb3ItbGF0ZXIgQU5EIExHUEwtMi4xLW9y
LWxhdGVyIgogCiBMSUNfRklMRVNfQ0hLU1VNID0gImZpbGU6Ly9DT1BZSU5HO21kNT01NzBhOWIz
NzQ5ZGQwNDYzYTE3Nzg4MDNiMTJhNmRjZSBcCiAgICAgICAgICAgICAgICAgICAgIGZpbGU6Ly9D
T1BZSU5HLkxJQjttZDU9NGJmNjYxYzFlMzc5M2U1NWM4ZDEwNTFiYzVlMGFlMjEgXAotICAgICAg
ICAgICAgICAgICAgICBmaWxlOi8vTElDRU5TRVM7bWQ1PTQ3ZTM0NmE3MWEyNTkzZDE5Zjc0MTQw
ODQwN2ZlOTFmIFwKKyAgICAgICAgICAgICAgICAgICAgZmlsZTovL0xJQ0VOU0VTO21kNT0zODJk
MTUwMjE5MGVjYTdlNzc2Y2ZlOTZlOTdhMGI4MSBcCiAgICAgICAgICAgICAgICAgICAgICIKIAog
REVQRU5EUyA9ICJsaWJncGctZXJyb3IiCkBAIC0yNiw3ICs0Nyw3IEBAIFNSQ19VUkkgPSAiJHtH
TlVQR19NSVJST1J9L2xpYmdjcnlwdC9saWJnY3J5cHQtJHtQVn0udGFyLmJ6MiBcCiAgICAgICAg
ICAgIGZpbGU6Ly9uby1iZW5jaC1zbG9wZS5wYXRjaCBcCiAgICAgICAgICAgIGZpbGU6Ly9ydW4t
cHRlc3QgXAogICAgICAgICAgICAiCi1TUkNfVVJJW3NoYTI1NnN1bV0gPSAiZDc3ZjY4ZjQ4ODc5
NTEwZTc5YTJmNjU5NzdjY2M2ODk4MTc4MWVhMDkyM2U1YmRmZmFjMmExOTNlYTNkNjYwZSIKK1NS
Q19VUklbc2hhMjU2c3VtXSA9ICJlNDRmMzA3MWJkNjZiNmIwNmI3OTgyYWY0MmJlZjI4MDAxOTg0
ZjdlYTI0MGY5ZmE3NGI1NzUyMDI2ODZjYmRkIgogCiBCSU5DT05GSUcgPSAiJHtiaW5kaXJ9L2xp
YmdjcnlwdC1jb25maWciCiAKLS0gCjIuNDcuMQoK

--===============2240814733773662363==--
