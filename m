Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.8393.1796855582674893906
 for <openembedded-core@lists.openembedded.org>;
 Wed, 09 Dec 2026 14:33:02 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=TIa5B3Yx;
 spf=pass (domain: smile.fr, ip: 209.85.128.47, mailfrom: yoann.congal@smile.fr)
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bb6ba3b244so248805e9.3
        for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 14:33:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1796855581; x=1797460381; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=z4aHgenBoEzZGLkhs4R5Y9R0vGSOCZ5QgLAox4q/UFs=;
        b=TIa5B3YxRWiypLxfPWZcx1KObUviTgQfFXVWHvqkkiTByVvletANbVhcqkNgVm7Eb9
         b5SwBbAcXgmqK5NnB/7vMuP+TAFQ8QaIn7gSdSkH7AeQ4aJCO+zQbId3wd2oAQNnPY58
         s1Vrr8NpWEvz5o7YzHX42b1cbWuCE7uZShXSBLpXC7dq6lFeN4DN3nQg/Q8hg/n0ekxO
         RMAU2/KOnK88JwaXAOhw3/fjOcNFtILi0xq3HRB4mOShCIbN2Q3lb37oSMqjkFFDWCUf
         CltLrqg22UM/oF+oqvnTZ/9pEio6d499iR24oSpTeaHFmzTg4FG4rNl2ilTu6wv1xfKC
         1Erg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796855581; x=1797460381;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=z4aHgenBoEzZGLkhs4R5Y9R0vGSOCZ5QgLAox4q/UFs=;
        b=Ziyk5aOHFrXLgIiJdq+BZDZmR8vLX9la5dD3l6B6DZCRGPYp7IqU85cfDsCfYFiyvH
         AIRLee5Qj1afATRV8nG1vmqfEOBoxQvcJvZxvPG/rGbxUAV3J54hpWUBLrPh0Md3rLHO
         3jVX3wBDmKX+19m+DPRrNpOfthYu6Wzziwg35NN4rNquzNNVbB/8QHfMKOQb2SewXoQh
         rhhgu4JblJ4Zs2YLGuxofs92AeWOxRU4DW9zZGmLZA1Vy0xTrs7Ld34WFZ4IsTEvgelA
         WuAQJaA8mnAEPhbKB/GA77DcrOPg6Zzz8K6xTY2RQJX6RQN2lmKWr6KAA7ikD3DVfbwA
         rOFQ==
X-Gm-Message-State: APuU4Z/mVZv30A1dHdCmzmvMsso0qkRkZPqyX1LjkW0A8jq28j9ffXbQ
	78L5oBYXlLvLAJfN+luZ3d/UPHK0tehN2Uj+O/nYTQH6dTBfBOHsrYuZWYvfGxdA7j6P9iJiuDi
	IGBuy7hU=
X-Gm-Gg: AZFdTZcUv9sow4JJpPU2Tlx8+FvkCLmWNfBoDU6XPZ/LA9ewH479MmrdqqVrGRCprz0
	IviH9cJXO13P3qEt3vbRZzZhMEF3b9X4G6C/+RCv/dKYqb2RZuhGpV7Xa1TK5yaIpgFeVL9PwnP
	LHm4HNKOkuFMKIOea9McKL/6eQz5sqMJND7TAqCMrpRBqD7M5roSaqJj/98etKpKStEh90ozjSG
	10f3VQfjWxHIHQaMHL1eUT/I04goIq2uBRRip9CDFdlDBg8/q2ocbR1V3JjQgkLpJ+lP2NjK3Mx
	9byGm7HlQmDVmbp3E8oLW8OjmKZnnGPwCeG8cYAePnhJ77DzcFqCHI2hmthGCZQqKYYS9rguW5T
	P490K4oxY3mJFvuPo2IdO8F/CGUVqkJ4qApfsMkBRgtuJ9DJfyfl3aX23/v1MHGS/OF15rYCbsA
	InLbKx6U/nsjOx5HXFtDG2EEz0r4pP+kn866pRT0y9Dt61SCpQr2qmeHywciUjel6AxsRjDQqOa
	OGe8hOVvUv7gp7iiJutpqdQYO2U2hZUYPSz6fB7VS+FM/xeQjzzg5rHrzdVl3sSH5wCmkkhVPEG
	NZwVsfaZ4FEcMu2NKJfmM7A8RiAT2G80uFTNYr5PrhwpSiQlffyAknl2oibmiHsGgPkF1OSzpSY
	JG+Vo1UrNFXwbsfOdWnqCWIM5MSLq
X-Received: by 2002:a05:600c:1390:b0:4bc:4e6:6a6a with SMTP id 5b1f17b1804b1-4bc0ecc486amr75611665e9.3.1796855581261;
        Wed, 09 Dec 2026 14:33:01 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from FRSMI25-LASER.home (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1a981011sm6222315e9.1.2026.12.09.14.33.00
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 14:33:01 -0800 (PST)
From: Yoann Congal <yoann.congal@smile.fr>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][blacksail 44/76] gnutls: patch CVE-2026-127039
Date: Wed,  9 Dec 2026 23:31:45 +0100
Message-ID: <df8c2a1ab405ce9bacd1794a71cc25ba9911fd77.1796836614.git.yoann.congal@smile.fr>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1796836614.git.yoann.congal@smile.fr>
References: <cover.1796836614.git.yoann.congal@smile.fr>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 22:33:12 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252450
Content-Type: text/plain; charset="utf-8"

From: Peter Marko <peter.marko@siemens.com>

Pick patch referencing this CVE.

Signed-off-by: Peter Marko <peter.marko@siemens.com>
Signed-off-by: Yoann Congal <yoann.congal@smile.fr>
---
 .../gnutls/gnutls/CVE-2026-127039.patch       | 65 +++++++++++++++++++
 meta/recipes-support/gnutls/gnutls_3.8.13.bb  |  1 +
 2 files changed, 66 insertions(+)
 create mode 100644 meta/recipes-support/gnutls/gnutls/CVE-2026-127039.patch

diff --git a/meta/recipes-support/gnutls/gnutls/CVE-2026-127039.patch b/meta/recipes-support/gnutls/gnutls/CVE-2026-127039.patch
new file mode 100644
index 00000000000..798aaa20140
--- /dev/null
+++ b/meta/recipes-support/gnutls/gnutls/CVE-2026-127039.patch
@@ -0,0 +1,65 @@
+From 0cf60141ca2c1289e96847261ff355010cb6f3a8 Mon Sep 17 00:00:00 2001
+From: Zoltan Fridrich <zfridric@redhat.com>
+Date: Mon, 4 May 2026 11:33:15 +0200
+Subject: [PATCH] _gnutls_pcert_to_auth_info: always zeroize cert list after
+ cleaning it up
+
+Fixes: #1863
+Fixes: CVE-2026-127039
+Fixes: GNUTLS-SA-2026-11-18-1
+Severity: Low
+Introduced-in: bb3bc56370e3b291219695bec5d4e1cbfc3241be 2.5.9
+Reported-by: Joshua Rogers of AISLE Research Team <joshua@joshua.hu>
+Signed-off-by: Zoltan Fridrich <zfridric@redhat.com>
+
+CVE: CVE-2026-127039
+Upstream-Status: Backport [https://gitlab.com/gnutls/gnutls/-/commit/0cf60141ca2c1289e96847261ff355010cb6f3a8]
+Signed-off-by: Peter Marko <peter.marko@siemens.com>
+---
+ lib/auth/cert.c | 21 ++++++++-------------
+ 1 file changed, 8 insertions(+), 13 deletions(-)
+
+diff --git a/lib/auth/cert.c b/lib/auth/cert.c
+index 71f87c237..fbdc84036 100644
+--- a/lib/auth/cert.c
++++ b/lib/auth/cert.c
+@@ -83,31 +83,26 @@ enum CertificateSigTypeFlags {
+ int _gnutls_pcert_to_auth_info(cert_auth_info_t info, gnutls_pcert_st *certs,
+ 			       size_t ncerts)
+ {
+-	size_t i, j;
+-
+ 	if (info->raw_certificate_list != NULL) {
+-		for (j = 0; j < info->ncerts; j++)
+-			_gnutls_free_datum(&info->raw_certificate_list[j]);
++		for (size_t i = 0; i < info->ncerts; i++)
++			_gnutls_free_datum(&info->raw_certificate_list[i]);
+ 		gnutls_free(info->raw_certificate_list);
+ 	}
++	info->raw_certificate_list = NULL;
++	info->ncerts = 0;
+ 
+-	if (ncerts == 0) {
+-		info->raw_certificate_list = NULL;
+-		info->ncerts = 0;
++	if (ncerts == 0)
+ 		return 0;
+-	}
+ 
+ 	info->raw_certificate_list =
+ 		gnutls_calloc(ncerts, sizeof(gnutls_datum_t));
+-	if (info->raw_certificate_list == NULL) {
+-		gnutls_assert();
+-		return GNUTLS_E_MEMORY_ERROR;
+-	}
++	if (info->raw_certificate_list == NULL)
++		return gnutls_assert_val(GNUTLS_E_MEMORY_ERROR);
+ 
+ 	info->cert_type = certs[0].type;
+ 	info->ncerts = ncerts;
+ 
+-	for (i = 0; i < ncerts; i++) {
++	for (size_t i = 0; i < ncerts; i++) {
+ 		info->raw_certificate_list[i].data = certs[i].cert.data;
+ 		info->raw_certificate_list[i].size = certs[i].cert.size;
+ 		certs[i].cert.data = NULL;
diff --git a/meta/recipes-support/gnutls/gnutls_3.8.13.bb b/meta/recipes-support/gnutls/gnutls_3.8.13.bb
index 88b6135bf1f..1605dce0b9c 100644
--- a/meta/recipes-support/gnutls/gnutls_3.8.13.bb
+++ b/meta/recipes-support/gnutls/gnutls_3.8.13.bb
@@ -25,6 +25,7 @@ SRC_URI = "https://www.gnupg.org/ftp/gcrypt/gnutls/v${SHRT_VER}/gnutls-${PV}.tar
            file://Add-ptest-support.patch \
            file://0001-tests-pkcs11-trust-list-fault-fix-issues-in-linking.patch \
            file://0001-tests-mini-dtls-framents-link-to-gnulib.patch \
+           file://CVE-2026-127039.patch \
            "
 
 SRC_URI[sha256sum] = "ffed8ec1bf09c2426d4f14aae377de4753b53e537d685e604e99a8b16ca9c97e"
