Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.1547.1797378011112297154
 for <openembedded-core@lists.openembedded.org>;
 Tue, 15 Dec 2026 15:40:11 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=d4Q8i7sU;
 spf=pass (domain: smile.fr, ip: 209.85.221.53, mailfrom: yoann.congal@smile.fr)
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-490d59c3edaso871711f8f.1
        for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 15:40:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1797378010; x=1797982810; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=5eWggV08C99eRbYdmTFOFMgW+V2zElyqa2wqE1VH20c=;
        b=d4Q8i7sUqlRwWWheZ/PfKyH/Tq1MlxCB9b2vmHUXzG5wYQlsr3rJZVsJBqXU4pgaqx
         BWoHqpIwdF+rwjpv7DyOqUDLtMcAn0Ia7VFqg/HKgSboH5ILUFiqBQt3I6FIHZtYbQfA
         Z3C79xuNNZ4OoXM40E2rc8nWoZaHK6bAFIH5To75mWP1o1XMVFNXvJdYxVLYroiNUQ1I
         a3k2823d/zNc6h7YaF0ZokBwGIDdrZa1IqwRMzJLU3BUFfNK6E14ZuCkjhDSY276FSwo
         4DrKehksc93p8R+TH7NqgiWLwwBtQ0rLmVwHQgKaaJiG9+1X80twe8pTvLHc57mzsVfA
         eFew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797378010; x=1797982810;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=5eWggV08C99eRbYdmTFOFMgW+V2zElyqa2wqE1VH20c=;
        b=X0X79kKnggHoi9KE6oYVZZk+qPjvPAKAsw1lrohRlJljxdR79BUj1nkzmSrzgmSnQh
         bIEPRM+CqxveQL9jS9RWJ3qybt3ve/sCDMG3NhRQayjYKGUNfpiVb2rocndCTQUuOxDA
         hvzr3J6xfzBUcvC2BojmDMY1FcL+p+ya7XnR4Lk7l2tiWbPaA9SgBe1+13RYR6a6E/zW
         IWGSW2xAGqjbMjksdTmpiDizbbIVFVpS/QQwzJqVq8WUkx/LMp+43zU132GCL6EK4qv3
         PfWEIna17DrUUJo4NddzmkUO/AOvwUP4zwlUlpt+9dcedNa7oPoxwtkUqLklTfwD3IGw
         0+0A==
X-Gm-Message-State: AB4q+uF5woGnzu+6XFJvvpI3xTdtA0AgEHrt/Au4enfHJf50xgGlmQ3K
	tvp4CKvyq8AYzpDILnjOQIe0Xj+1wy932463qpSxGfmH5d8sE34OVMzecSDOycYzqntn/L/Reeq
	zBb62VKM=
X-Gm-Gg: AZFdTZfzr8EXEbjwg9kmeE8IMIBJHHDJjMk0za1A1Mw2O6QChzkY0WdFwW9j4/xUb49
	nKrEEu4T8BwJIfVA9M0qbTRI8SrF5ykCTY/+Ww66B9RQADSAE7RXmMV0RSewfT78E4Jz2DED3Xn
	xbjuSzLwIjot1UE5M6O4Fk1/bbsrs3StwC9htBOIfuq7Mm/V3DIVpF/qxaBJDhc/wMGQJL3Q6WN
	uYzuETDqt9CwrkFAtWk2YGDPJB8JfbsCBKFtRE9a4EO/uyywEJwljdyHm1qThw3sf70iQ7Bss+h
	rB2meCEcwH/5s/baD8NuF28ULUZsEAIKfi5E9i+WgKHDGXGvMR8nnlvtEN1F96G7toqmtCjDBUP
	XvWm5BAdcXQJRRVochAXOYTPfOKrhe7JFtBEfN7mYzG6q+XUgEsxQNusR2/+BHtIz0yveNdJksM
	zkM6t49H7q+X4GCNWB5gK9aRXwXgQWr74vMRWSb+7md3LNPTuyG8swcKXhEXLjrb+8B+snzX9f8
	nlYKGPLjvlmE4nYyMAZg4u0YUaqXqITm8/50by88cWdW5unXSfByp0l9oC6N0ud6uSZyXiOcz1S
	rLOALtgnu+3aH/qPmDRPixUNVWLtUL73deykG36e0d8c4kdYDiey1+pCjcvQrMEKTeY5k0Wfm4X
	MaLnDlL5Xa1vDwgdQyVkpGv8xChrBzruUuVrxeKKyN2G9qMLuIg==
X-Received: by 2002:adf:f84f:0:b0:4d0:3569:6982 with SMTP id ffacd0b85a97d-4ea7d7a94a2mr551534f8f.21.1797378009624;
        Tue, 15 Dec 2026 15:40:09 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from FRSMI25-LASER.home (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5ccbf3b0sm1571071f8f.58.2026.12.15.15.40.09
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:40:09 -0800 (PST)
From: Yoann Congal <yoann.congal@smile.fr>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][wrynose 63/78] gnutls: patch CVE-2026-127039
Date: Wed, 16 Dec 2026 00:38:58 +0100
Message-ID: <099e3981192afcf9b6e99066e7108ae09f4cd43f.1797373627.git.yoann.congal@smile.fr>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1797373627.git.yoann.congal@smile.fr>
References: <cover.1797373627.git.yoann.congal@smile.fr>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 23:40:18 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253020
Content-Type: text/plain; charset="utf-8"

From: Peter Marko <peter.marko@siemens.com>

Pick patch referencing this CVE.

Signed-off-by: Peter Marko <peter.marko@siemens.com>
Signed-off-by: Yoann Congal <yoann.congal@smile.fr>
---
 .../gnutls/gnutls/CVE-2026-127039.patch       | 65 +++++++++++++++++++
 meta/recipes-support/gnutls/gnutls_3.8.12.bb  |  1 +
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
diff --git a/meta/recipes-support/gnutls/gnutls_3.8.12.bb b/meta/recipes-support/gnutls/gnutls_3.8.12.bb
index 069e3f447b6..4fd9106ca21 100644
--- a/meta/recipes-support/gnutls/gnutls_3.8.12.bb
+++ b/meta/recipes-support/gnutls/gnutls_3.8.12.bb
@@ -51,6 +51,7 @@ SRC_URI = "https://www.gnupg.org/ftp/gcrypt/gnutls/v${SHRT_VER}/gnutls-${PV}.tar
            file://CVE-2026-42015.patch \
            file://CVE-2026-5260_p1.patch \
            file://CVE-2026-5260_p2.patch \
+           file://CVE-2026-127039.patch \
            "
 
 SRC_URI[sha256sum] = "a7b341421bfd459acf7a374ca4af3b9e06608dcd7bd792b2bf470bea012b8e51"
