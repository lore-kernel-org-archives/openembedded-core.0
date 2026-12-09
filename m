Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.8327.1796855583324531608
 for <openembedded-core@lists.openembedded.org>;
 Wed, 09 Dec 2026 14:33:03 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=RmPUTidm;
 spf=pass (domain: smile.fr, ip: 209.85.128.41, mailfrom: yoann.congal@smile.fr)
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4b79502c27aso14513795e9.1
        for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 14:33:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1796855582; x=1797460382; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ZzSn5Zq3DxCm4SAlaijX6V4d6O6O7lIDNCb0JP6Zqlw=;
        b=RmPUTidmLsiRgUgB77G8gA2ZjKIwB9MLrmU8RCCYpaLtcLgRFGLt1LGKHjw0kB2eN9
         UFEGRi7LmehXZLWLzHEHmN+FhQgU5ABw0sBxN7g4XnyZ4xJw5yZ8d8jC1W/1537UyaPf
         mBlIq1Z6VwxXO/4SgWKHvbUxXvVjLCDHGDOZOoj5IWTBgJrEx2FqeUqSNgWLVyjJvumt
         VUHossuFxdjUAcFMTGu/5lT1SNsMwBmRwdLBXpeViwmU5rqtDkzk3v9ZVvCMmMc+7+jJ
         s0qmPNMujyS4LKmmCJkHUPmKGFjjPSO2V0kYkY5llYuL91T2E+/Eymt7uMW5aM8OoY46
         R+xw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796855582; x=1797460382;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=ZzSn5Zq3DxCm4SAlaijX6V4d6O6O7lIDNCb0JP6Zqlw=;
        b=bpFopH5PzSv3IR3E4fIbIEV8XUI2gHf7lkveHKIcqqo56CeYm8G70CB/YlXWm2Aq13
         HpWjtuWC5kWqL4gnGXH7lEg3WRyINdMgWPHwGhv3MAKWTDWkpfab7QiPxO9u0RqTK8Un
         8Ib7j7ydSKRSXzu5iP/vCkjEzyX85K+hXADynwqJovy7BVVSiyUBnHTKKFUkkHiWWGQN
         uwRue+OH8MBp/FT/YCsJOR3K5gGIvB8OmaFddkWznK4xZuLJN2IFDRC0RfvPA7DqSxCT
         Xmek7KBn8SNCCzCLSz/Gyye1ue7MOSKFDH+VMSa9ebUYqKlWlL59034ktrjBSDom2oEA
         dnUQ==
X-Gm-Message-State: APuU4Z8fCWs+j9uY411RGv6Ir7JeGTWKoDKsDZGRgKr7y+J6vEqobcfZ
	1OzZA++TmC8eCApD8vWDG9lnzbTpcyFAKdf2Glmg6RNhcC3J8PuDWtz+LvZYsqnGjviEP+RDpS+
	dCoHUxws=
X-Gm-Gg: AZFdTZcbD7EiNqBdnYlBNIejOWhnG773jvDzfYHbOZe7xB/1cmqOE/1Njp5+tA89y+/
	hbGIHeavsMO94T4SIKnvEVWXs2GCuDi1Tvu3PSmtAbuD/vdcEuUqF8GTfwlf9DcJYbPsE2ISEq0
	rNqsrYeljHANQHNvrsB9zNxox8IWhwHvi0qCyq2unDAslm3vtzqY4BxjkiFHKj7kNqAklw0ER8d
	mf/FhUqkZJoZRnP0Sx73eekSRIpoRfsFlnci2FfB/iOf5fBSneraTNfBIn0H4YO2DEdKRLFa/CT
	XoxXNe14/6TnW9YDcSfrm0Cj8woJi1ltUwBk93L91M4gFtSv4ZggdHhm9G+eUuEEbL7HH25Cn50
	0oVijsI8lY+Q9YVP3vxA8iMpTKhcsJEyDZScjX0mu6M7DRyppAyoRcjv2BLRSRr9N/tiYKRXvZf
	agJLn+rWF9KtPYbxlTo8fI4Faa48KNuC1ji19nIMwyQ941Xv1zW9CVlBbXYjqdQBnV2BaNndpHW
	QjSRFy1lDplcmFhIBiMvPMFq2+sqUugXOr0BSSEHgwBL2+3+OcdRRNuDi+4g2SAJlwp8Oo/rHgD
	qzcaAjeqgMkoEeefWe6gBjN//GHDgM8ZLPS+cppTlacgzWMPIVvMzltkXxAzeavsoi+QZ36MfNc
	vBpd6Rvh6+IURi4B35lEmM5KHAGQQ
X-Received: by 2002:a05:600c:848c:b0:4bc:1347:f92d with SMTP id 5b1f17b1804b1-4bc1347fafemr40251075e9.8.1796855581854;
        Wed, 09 Dec 2026 14:33:01 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from FRSMI25-LASER.home (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1a981011sm6222315e9.1.2026.12.09.14.33.01
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 14:33:01 -0800 (PST)
From: Yoann Congal <yoann.congal@smile.fr>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][blacksail 45/76] gnutls: patch CVE-2026-127040
Date: Wed,  9 Dec 2026 23:31:46 +0100
Message-ID: <9e25a27cc008698e22cd2d029d7692483f240e74.1796836614.git.yoann.congal@smile.fr>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1796836614.git.yoann.congal@smile.fr>
References: <cover.1796836614.git.yoann.congal@smile.fr>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 22:33:12 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252451
Content-Type: text/plain; charset="utf-8"

From: Peter Marko <peter.marko@siemens.com>

Pick patch referencing this CVE.

Signed-off-by: Peter Marko <peter.marko@siemens.com>
Signed-off-by: Yoann Congal <yoann.congal@smile.fr>
---
 .../gnutls/gnutls/CVE-2026-127040.patch       | 33 +++++++++++++++++++
 meta/recipes-support/gnutls/gnutls_3.8.13.bb  |  1 +
 2 files changed, 34 insertions(+)
 create mode 100644 meta/recipes-support/gnutls/gnutls/CVE-2026-127040.patch

diff --git a/meta/recipes-support/gnutls/gnutls/CVE-2026-127040.patch b/meta/recipes-support/gnutls/gnutls/CVE-2026-127040.patch
new file mode 100644
index 00000000000..8733ce30f77
--- /dev/null
+++ b/meta/recipes-support/gnutls/gnutls/CVE-2026-127040.patch
@@ -0,0 +1,33 @@
+From 8767518753a633e5ef59f112310db8dc9ff6771a Mon Sep 17 00:00:00 2001
+From: Zoltan Fridrich <zfridric@redhat.com>
+Date: Tue, 5 May 2026 14:51:00 +0200
+Subject: [PATCH] rsa_psk.c: add missing return
+
+Fixes: #1868
+Fixes: CVE-2026-127040
+Fixes: GNUTLS-SA-2026-11-18-2
+Severity: Low
+Introduced-in: f032324af70b8420f7b550f3277efd4a9cd2b2dd 3.7.7
+Reported-by: Joshua Rogers of AISLE Research Team <joshua@joshua.hu>
+Signed-off-by: Zoltan Fridrich <zfridric@redhat.com>
+
+CVE: CVE-2026-127040
+Upstream-Status: Backport [https://gitlab.com/gnutls/gnutls/-/commit/8767518753a633e5ef59f112310db8dc9ff6771a]
+Signed-off-by: Peter Marko <peter.marko@siemens.com>
+---
+ lib/auth/rsa_psk.c | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/lib/auth/rsa_psk.c b/lib/auth/rsa_psk.c
+index bf88cad0b..240558f55 100644
+--- a/lib/auth/rsa_psk.c
++++ b/lib/auth/rsa_psk.c
+@@ -298,7 +298,7 @@ static int _gnutls_proc_rsa_psk_client_kx(gnutls_session_t session,
+ 
+ 	ret = _gnutls_copy_psk_username(info, username);
+ 	if (ret < 0)
+-		gnutls_assert_val(ret);
++		return gnutls_assert_val(ret);
+ 
+ 	/* Adjust data so it points to EncryptedPreMasterSecret */
+ 	data += username.size + 2;
diff --git a/meta/recipes-support/gnutls/gnutls_3.8.13.bb b/meta/recipes-support/gnutls/gnutls_3.8.13.bb
index 1605dce0b9c..7bb32505451 100644
--- a/meta/recipes-support/gnutls/gnutls_3.8.13.bb
+++ b/meta/recipes-support/gnutls/gnutls_3.8.13.bb
@@ -26,6 +26,7 @@ SRC_URI = "https://www.gnupg.org/ftp/gcrypt/gnutls/v${SHRT_VER}/gnutls-${PV}.tar
            file://0001-tests-pkcs11-trust-list-fault-fix-issues-in-linking.patch \
            file://0001-tests-mini-dtls-framents-link-to-gnulib.patch \
            file://CVE-2026-127039.patch \
+           file://CVE-2026-127040.patch \
            "
 
 SRC_URI[sha256sum] = "ffed8ec1bf09c2426d4f14aae377de4753b53e537d685e604e99a8b16ca9c97e"
