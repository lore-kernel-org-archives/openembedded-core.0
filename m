Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.46612.1797843454704470454
 for <openembedded-core@lists.openembedded.org>;
 Mon, 21 Dec 2026 00:57:35 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=n6Y3Hjrd;
 spf=pass (domain: smile.fr, ip: 209.85.128.45, mailfrom: yoann.congal@smile.fr)
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bdb7bf1054so7249645e9.1
        for <openembedded-core@lists.openembedded.org>; Mon, 21 Dec 2026 00:57:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1797843453; x=1798448253; darn=lists.openembedded.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=V/JNT1q3PnB52YfYTMzm/7daeiFPBTk2Z8o/KjZMH+c=;
        b=n6Y3Hjrd0BWvkl544GURyk1TZxAupRyT+j+RsTLqoZI1XtuebN9H3Qzm9vQQEhSKJi
         KA3w2Td/CW5gZTr5XtVpxy8lCG+oRay5xmAdXaHKvMJdLp6blF3VleQ9uneMb7Rdm2PR
         vgN9hjuDXg8DpglCsMxTFzUigOD9zYgLfhJAc+te+L2u7+fzGDfvHCP8u5lQvULF4wL5
         cQ9M7d0+2DooDUhF5762Jl+7VwA7mw4bgMz/rOaG8PeWfb+iucg7Jy4CayMDhnV2oQ3d
         umgwNpH8RYofXAGuKtf4/LgAm8pefXC83V/HVAPnBWY6YRnMQ6tFQZMx/gqhpSuXG5bd
         JGHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797843453; x=1798448253;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=V/JNT1q3PnB52YfYTMzm/7daeiFPBTk2Z8o/KjZMH+c=;
        b=wXxi1CfVH7VTy5iUPXuBgJtE6tEH2Fjc6MmAcuOlx8IbUufzi4bN1WX6DofTK9xe4y
         j02meqGmTwNOMdmr4Egn/oZFaRrT/tWFUaEY7EKytqThvz9MRHEovg0T/rHvFpg1VglF
         NbYhQ/vEs0pWlAbY+wGLAMpyD096kcX2HqURs7JuY3c/CjxvOeuC27mpdULLDPbOuYmc
         4t9p6HihATQse+gzJDFfQPUsIZDo1Uy/9BjnuIAO5dqd8FNF8xxZSXyuo1haDdBNPprZ
         Y0FmUM2/PNhfU+suoiPAJL4MA6qCYyaFLOpGYoisrDsbrqPiu0TKMKqkuE8bH0eyhVPu
         MP0A==
X-Gm-Message-State: AB4q+uFArdDGaq60zcY1B1huYyBdBjwBEUjUFr3lV7QL7roez2MBPo/Y
	KAO4OW2lhPC8KjNiiRzOJM4Q4i0y3oPstNzvd33E2KKdiLPktOXGFXjyHaia7evMg3UjjbG9lz3
	kPKbDkEs=
X-Gm-Gg: AZFdTZfUgQBK5xapiB+N7J4xZ9aPsexV/sUdFDQ+wX4lXecP7w5ST5JlicEcL6OIgLU
	cmZ7v1PwQmyV6wXIOMUGQsvr2Eb6jkucg8LDkxjOGZCNavOS3F7hS4eVINHrCeHz+Ji0nkB4WPi
	5owbs0xtxak1Zt2B4Kt8MMGugl7mRJ7a4QLZJWDSucE4yrMd2lhCnLj4xGIwwB3zmJaQ1f/TKeA
	nRnLeZKmyHWQjcLb8Hvg2OZbcu9Vy2aRo4X6DBMEaypF52riB1Aa4T0mcGa4nribSFaqfjh+Xto
	pTTOSjMdN+rzO3EeXnUp5/nMspul56jrfvonzG07+K1PqmvWgdiWNRcb0wGkom5iDGBA7oedXmJ
	tr9wrAAs2BGOaICr8uMnWZHZeAr3N+BqR/NADGp0s5zjZlb2uN41YomkW/yHXoobActTjWN53dB
	MzMz3fk9xNLf4NYwciv59YrFmHfXS33UHwbkResdmogvjsxo3bciF3UO2i7zR+YMbW8/AH/SvSv
	nFmGumEWANRwXE/xOc8A+7oNZF8ggU3PgdUjR6qeZleQfc22D28+Tl1rxIpsjm7tV/n71elBrz4
	0nN5egWDC1YTO/Cc1QOG8pv8VZeWXH/5QKGjhJaRZXPw+m7F3Tbdth4yzdO3gNlyFGDcRJLPcku
	3BpSqjEcw75DRzfQHSZefKd0QzEShG/NS5mzf7ArTXqBLjJBQZw==
X-Received: by 2002:a05:600c:4e15:b0:4bc:1a45:73ed with SMTP id 5b1f17b1804b1-4bdb257c95dmr107724865e9.35.1797843453015;
        Mon, 21 Dec 2026 00:57:33 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from FRSMI25-LASER.home (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2a5171sm235273665e9.2.2026.12.21.00.57.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 00:57:32 -0800 (PST)
From: Yoann Congal <yoann.congal@smile.fr>
To: openembedded-core@lists.openembedded.org
Cc: Yoann Congal <yoann.congal@smile.fr>
Subject: [blacksail][PATCH] dropbear: fix CVE-2026-146431
Date: Mon, 21 Dec 2026 09:56:40 +0100
Message-ID: <20261221085643.357152-2-yoann.congal@smile.fr>
X-Mailer: git-send-email 2.55.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 21 Dec 2026 08:57:41 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253448
Content-Type: text/plain; charset="utf-8"

From: Yoann Congal <yoann.congal@smile.fr>

Backport the two upstream commits referenced by NVD[0] and Debian[1]
to fix CVE-2026-146431 in dropbear:
- libtomcrypt: Avoid timing leakage in ltc_ecc_mulmod_timing
  (libtomcrypt is vendored in dropbear sources)
- ecdsa: Apply randomisation to ecdsa signing

Note: the "system-libtom" PACKAGECONFIG uses a system libtomcrypt from
meta-oe (instead of the vendored one), but that has yet to be fixed for
CVE-2026-146431.

[0]: https://nvd.nist.gov/vuln/detail/CVE-2026-146431
[1]: https://security-tracker.debian.org/tracker/CVE-2026-146431

Signed-off-by: Yoann Congal <yoann.congal@smile.fr>
---
 .../dropbear/dropbear/CVE-2026-146431-1.patch |  66 ++++++++++
 .../dropbear/dropbear/CVE-2026-146431-2.patch | 122 ++++++++++++++++++
 .../recipes-core/dropbear/dropbear_2026.94.bb |   2 +
 3 files changed, 190 insertions(+)
 create mode 100644 meta/recipes-core/dropbear/dropbear/CVE-2026-146431-1.patch
 create mode 100644 meta/recipes-core/dropbear/dropbear/CVE-2026-146431-2.patch

diff --git a/meta/recipes-core/dropbear/dropbear/CVE-2026-146431-1.patch b/meta/recipes-core/dropbear/dropbear/CVE-2026-146431-1.patch
new file mode 100644
index 00000000000..a038c452766
--- /dev/null
+++ b/meta/recipes-core/dropbear/dropbear/CVE-2026-146431-1.patch
@@ -0,0 +1,66 @@
+From 851c0bd19f2bf57c9983c1a0b2a7da9939cbdb87 Mon Sep 17 00:00:00 2001
+From: Matt Johnston <matt@ucc.asn.au>
+Date: Sun, 6 Dec 2026 22:04:06 +0800
+Subject: [PATCH] libtomcrypt: Avoid timing leakage in ltc_ecc_mulmod_timing
+MIME-Version: 1.0
+Content-Type: text/plain; charset=UTF-8
+Content-Transfer-Encoding: 8bit
+
+When upper digits in the scalar are all zero, the digit was skipped.
+That leads to a significant timing difference.
+
+Instead use the modulus size, which will apply fake operations for
+those upper bits.
+
+Reported by Lukas Gerlach
+
+Dropbear's exposure:
+Tracked as CVE-2026-146431
+
+The ecc generation function ecc_make_key_ex() is not constant time. The
+difference is around 200us on a modern desktop CPU, enough to be
+observable over the internet. This exposes some bits of the
+per-signature ephemeral key. With repeated signatures this difference
+can expose the long term ECDSA key [1].
+
+ecc_make_key_ex calling ltc_ecc_mulmod_timing.c ltc_ecc_mulmod() skips
+calculation for upper limbs that are all zero. That results in the
+timing difference. For different curves, the rough number of signatures
+expected to extract the private key under ideal timing measurement:
+
+  Curve   Arch    Top bits (b)  Min (B/b)  Practical   Expected handshakes
+  P-256   64-bit  16            16         ~20-30      ~1.3M-2.0M
+  P-256   32-bit   4            64         ~80-100     ~1300-2000
+  P-384   64-bit  24            16         ~20-25      ~335M-420M
+  P-384   32-bit  20            20         ~25-30      ~26M-31M
+  P-521   64-bit  41            13         ~15-20      ~3e13
+  P-521   32-bit  17            31         ~38-45      ~5M-6M
+(values thanks to Lukas)
+
+Calculating those values:
+- On 64-bit systems (60-bit limbs), a P-256 nonce uses 5 limbs. When the
+  top 16 (=256-60*4) bits are zero a limb is skipped. That happens in 1
+  out of 65,536 signatures. A lattice attack needs roughly 20–30 short nonces.
+
+[1] https://www.nccgroup.com/media/ggzhaovd/_rohnp-return-of-the-hidden-number-problem.pdf
+
+Upstream-Status: Backport [https://github.com/mkj/dropbear/commit/851c0bd19f2bf57c9983c1a0b2a7da9939cbdb87]
+CVE: CVE-2026-146431
+Signed-off-by: Yoann Congal <yoann.congal@smile.fr>
+---
+ libtomcrypt/src/pk/ecc/ltc_ecc_mulmod_timing.c | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/libtomcrypt/src/pk/ecc/ltc_ecc_mulmod_timing.c b/libtomcrypt/src/pk/ecc/ltc_ecc_mulmod_timing.c
+index ab26ede2..5399a1dc 100644
+--- a/libtomcrypt/src/pk/ecc/ltc_ecc_mulmod_timing.c
++++ b/libtomcrypt/src/pk/ecc/ltc_ecc_mulmod_timing.c
+@@ -95,7 +95,7 @@ int ltc_ecc_mulmod(void *k, ecc_point *G, ecc_point *R, void *modulus, int map)
+    mode   = 0;
+    bitcnt = 1;
+    buf    = 0;
+-   digidx = mp_get_digit_count(k) - 1;
++   digidx = mp_get_digit_count(modulus) - 1;
+ 
+    /* perform ops */
+    for (;;) {
diff --git a/meta/recipes-core/dropbear/dropbear/CVE-2026-146431-2.patch b/meta/recipes-core/dropbear/dropbear/CVE-2026-146431-2.patch
new file mode 100644
index 00000000000..c8c257b67fe
--- /dev/null
+++ b/meta/recipes-core/dropbear/dropbear/CVE-2026-146431-2.patch
@@ -0,0 +1,122 @@
+From 0a33465c653e7829c390c3d650925649b500b45b Mon Sep 17 00:00:00 2001
+From: Matt Johnston <matt@ucc.asn.au>
+Date: Sun, 6 Dec 2026 21:04:02 +0800
+Subject: [PATCH] ecdsa: Apply randomisation to ecdsa signing
+
+Operations in buf_put_ecdsa_sign() are not constant time. Applying
+randomisation when computing the signature avoids leaking information
+that could expose the long term private key.
+
+Note that the previous commit's fix to ecc_make_key_ex() is much more
+significant in terms of timing variation. Users of system libtomcrypt
+must update their system library separately.
+
+Reported by Lukas Gerlach
+
+Upstream-Status: Backport [https://github.com/mkj/dropbear/commit/0a33465c653e7829c390c3d650925649b500b45b]
+CVE: CVE-2026-146431
+Signed-off-by: Yoann Congal <yoann.congal@smile.fr>
+---
+ src/ecdsa.c | 43 +++++++++++++++++++++++++++++++------------
+ 1 file changed, 31 insertions(+), 12 deletions(-)
+
+diff --git a/src/ecdsa.c b/src/ecdsa.c
+index 8e27ae9b..11c90fec 100644
+--- a/src/ecdsa.c
++++ b/src/ecdsa.c
+@@ -4,6 +4,8 @@
+ #include "ecc.h"
+ #include "ecdsa.h"
+ #include "signkey.h"
++#include "dbrandom.h"
++#include "bignum.h"
+ 
+ #if DROPBEAR_ECDSA
+ 
+@@ -166,14 +168,14 @@ void buf_put_ecdsa_sign(buffer *buf, const ecc_key *key, const buffer *data_buf)
+ 	struct dropbear_ecc_curve *curve = NULL;
+ 	hash_state hs;
+ 	unsigned char hash[64];
+-	void *e = NULL, *p = NULL, *s = NULL, *r;
++	void *e = NULL, *p = NULL, *s = NULL, *r = NULL, *b = NULL, *d = NULL;
+ 	char key_ident[30];
+ 	buffer *sigbuf = NULL;
+ 
+ 	TRACE(("buf_put_ecdsa_sign"))
+ 	curve = curve_for_dp(key->dp);
+ 
+-	if (ltc_init_multi(&r, &s, &p, &e, NULL) != CRYPT_OK) { 
++	if (ltc_init_multi(&r, &s, &p, &e, &b, &d, NULL) != CRYPT_OK) {
+ 		goto out;
+ 	}
+ 
+@@ -191,9 +193,12 @@ void buf_put_ecdsa_sign(buffer *buf, const ecc_key *key, const buffer *data_buf)
+ 
+ 	for (;;) {
+ 		ecc_key R_key; /* ephemeral key */
++		/* Beware that at present ecc_make_key_ex() can have significant timing leakage
++		 * with zeroed top bits. An extra random factor is applied to mitigate this. */
+ 		if (ecc_make_key_ex(NULL, dropbear_ltc_prng, &R_key, key->dp) != CRYPT_OK) {
+ 			goto out;
+ 		}
++		/* r = x mod p */
+ 		if (ltc_mp.mpdiv(R_key.pubkey.x, p, NULL, r) != CRYPT_OK) {
+ 			goto out;
+ 		}
+@@ -202,23 +207,35 @@ void buf_put_ecdsa_sign(buffer *buf, const ecc_key *key, const buffer *data_buf)
+ 			ecc_free(&R_key);
+ 			continue;
+ 		}
+-		/* k = 1/k */
++		/* Random factor b to apply to R_key.k */
++		gen_random_mpint(p, b);
++		/* k*b */
++		if (ltc_mp.mulmod(R_key.k, b, p, R_key.k) != CRYPT_OK) {
++			goto out;
++		}
++		/* kinv = 1/kb */
+ 		if (ltc_mp.invmod(R_key.k, p, R_key.k) != CRYPT_OK) {
+ 			goto out;
+ 		}
+-		/* s = xr */
+-		if (ltc_mp.mulmod(key->k, r, p, s) != CRYPT_OK) {
++		/* d long term private key */
++		/* d = d / kb */
++		if (ltc_mp.mulmod(key->k, R_key.k, p, d) != CRYPT_OK) {
+ 			goto out;
+ 		}
+-		/* s = e +  xr */
+-		if (ltc_mp.add(e, s, s) != CRYPT_OK) {
++		/* s = d*r/kb */
++		if (ltc_mp.mulmod(d, r, p, s) != CRYPT_OK) {
+ 			goto out;
+ 		}
+-		if (ltc_mp.mpdiv(s, p, NULL, s) != CRYPT_OK) {
++		/* e/kb */
++		if (ltc_mp.mulmod(e, R_key.k, p, e) != CRYPT_OK) {
++			goto out;
++		}
++		/* s = e/kb + d*r/kb */
++		if (ltc_mp.add(e, s, s) != CRYPT_OK) {
+ 			goto out;
+ 		}
+-		/* s = (e + xr)/k */
+-		if (ltc_mp.mulmod(s, R_key.k, p, s) != CRYPT_OK) {
++		/* s' = s * b = (e + dr)/k for unblinding */
++		if (ltc_mp.mulmod(s, b, p, s) != CRYPT_OK) {
+ 			goto out;
+ 		}
+ 		ecc_free(&R_key);
+@@ -239,8 +256,10 @@ void buf_put_ecdsa_sign(buffer *buf, const ecc_key *key, const buffer *data_buf)
+ 	err = DROPBEAR_SUCCESS;
+ 
+ out:
+-	if (r && s && p && e) {
+-		ltc_deinit_multi(r, s, p, e, NULL);
++	if (r && s && p && e && b && d) {
++		m_mp_burn(d);
++		m_mp_burn(b);
++		ltc_deinit_multi(r, s, p, e, b, d, NULL);
+ 	}
+ 
+ 	if (sigbuf) {
diff --git a/meta/recipes-core/dropbear/dropbear_2026.94.bb b/meta/recipes-core/dropbear/dropbear_2026.94.bb
index dd9863d96d1..67bc3ae9d60 100644
--- a/meta/recipes-core/dropbear/dropbear_2026.94.bb
+++ b/meta/recipes-core/dropbear/dropbear_2026.94.bb
@@ -19,6 +19,8 @@ RCONFLICTS:${PN} = "openssh-sshd openssh"
 
 SRC_URI = "http://matt.ucc.asn.au/dropbear/releases/dropbear-${PV}.tar.bz2 \
            file://0001-urandom-xauth-changes-to-options.h.patch \
+           file://CVE-2026-146431-1.patch \
+           file://CVE-2026-146431-2.patch \
            file://init \
            file://dropbearkey.service \
            file://dropbear@.service \
