Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.1540.1797378011429309853
 for <openembedded-core@lists.openembedded.org>;
 Tue, 15 Dec 2026 15:40:11 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=VS3rjV/D;
 spf=pass (domain: smile.fr, ip: 209.85.221.52, mailfrom: yoann.congal@smile.fr)
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4ea2128ddc9so341440f8f.1
        for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 15:40:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1797378010; x=1797982810; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=5rjk6qGTM7uhnLsAF5wFv7R1qQudPZFxuc9OGON9gxA=;
        b=VS3rjV/DAm/3F8Po8zFWIgEwZf/GUWWquOdn1kMhVBnOA9uAhYWFRpmr5CV6TYzkHG
         LeLQKQDsUWV5nShbg/QFNjb44lxYAylAS1RdadvKGwW369PS/YWBxj8XO67Sp3D/6g4K
         CTO/vUBQPWhNWl05x88/DUS8Jaw5uXjdq7cyYcmke73Lm+X0nV2UKETRUOjmgIpIw5cW
         b5YN9ejH/3PS1zlMqoztQ5SFC/CzSQfYA519vR3Bfj9M6Cc8+QAYXCKx7sGhi+SEYbL5
         wK4dUxtNDQ5iCC9Mll852wZLM8DgQ+FXKlxHRNrBLAVA7kR5jymQERrtgZ0LHZkUO7x/
         8c/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797378010; x=1797982810;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=5rjk6qGTM7uhnLsAF5wFv7R1qQudPZFxuc9OGON9gxA=;
        b=h3RTrvdJnCp/ayrTNI4fc7/2nz32BTSTL/bnIw0a72NypWSHim9geZNc3rHTgEfHUO
         HqqKXhhNdVPTwNCFSpr6jsiFkW/NlQZjBgMn0rF+UFLVAj0zNWYpku3jhaxajfAsUuni
         Gti1JBTC+KaXDherwQdSO6DE5yVHwYWT5ebF12QaRCWOibFUrm51+QbZ4AGGvx5lBFmO
         iMobcgmkOqSz4F2AKe0CVyBtfjkoL4z2JTI4dc9AEZWmYOcJ11vgoeoGM9aaRYoMF19x
         zDj2BSRGyMndbGlnjm8VVWBpbAZ7iJdZEBk5K/fa498hDToCGNE8BAsrqA8wWObdHJ69
         fa6w==
X-Gm-Message-State: AB4q+uEEA3O5+Bmbdt9G5IE28FTLUbikFntJoVAAd/GWzwc2gDYHQ02C
	beqf4JJQYOhczh8h2rPDZL0gmNoL/GZACDontunGSmLYLglkjKSCObKzN2boELIu7boMorxvubC
	QP+38eVE=
X-Gm-Gg: AZFdTZf8YMAAGZ+JQBhCC4vuPMvAPWUcgp41a11ni4XGrENsIbNlWln6EqorW6Npob0
	8ExAObN2eyPOdFWThbOcKtg06Tq9tCmgcsjoXTYgwGOzTpVa8oyWJw8aA74qZPkGLySPzg1b+AH
	F9QYM6VZ6mBo/HeD+5ne+/IS1c4GqFkbm1kiD7xNiZyvN0GouClUYOX3OyFH3C1uIRZke8WlTmF
	rDN0mvhNiuCoOnJ0vAbp5XSNWDaA8Whv7pATDhAfS7zt6OmZdWEnCqkqebYNFQATGa4Vum0rlAo
	vZNUtqgjp8sM/KGMCJt0dnrojQMyLHIQ3aM3qXvRjQw8Zu0IyUmw8jG+A4cUYu78rwzc9HnmoEB
	bZ5oHTTpS7aMXxWZMih5Ge1fwV3fs6PanMX+gLmAraWgCjUpFIcnlmX19sMsEbEYe8glQZDwK7J
	wtXS8LY/dMt+1GwBFGSNkzfIOaDYFu9ZBsuWJKoouZwiDzmSD4JEjkt4JzPINp6L6Vp8EK9hM4l
	LFXhLx1shVuM7Dnwx9JQdedRYbm84VRBuYmDjjE/1S5mFNac9EZG1X6yMKp8x9C+FND8NfbRa/J
	vVl7cDp7b1OLrYAEiliMUsJVtx7OdeWCr74yrTbcQ6Gly8OLD4a3Ueq7vxVouyyj4bC748ff72Q
	aqK0Fw9QDNVfE7ptkxECJS8ea1q78S5D2QQt7bwNcEJ6+sSLCfw==
X-Received: by 2002:a05:6000:388:b0:4d1:41c0:23ad with SMTP id ffacd0b85a97d-4ea7f0a83d9mr749199f8f.24.1797378010030;
        Tue, 15 Dec 2026 15:40:10 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from FRSMI25-LASER.home (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5ccbf3b0sm1571071f8f.58.2026.12.15.15.40.09
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:40:09 -0800 (PST)
From: Yoann Congal <yoann.congal@smile.fr>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][wrynose 64/78] gnutls: patch CVE-2026-127040
Date: Wed, 16 Dec 2026 00:38:59 +0100
Message-ID: <087e6f006d58d30223ae58a27a6cf3ea4fe2af93.1797373627.git.yoann.congal@smile.fr>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1797373627.git.yoann.congal@smile.fr>
References: <cover.1797373627.git.yoann.congal@smile.fr>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 23:40:18 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253021
Content-Type: text/plain; charset="utf-8"

From: Peter Marko <peter.marko@siemens.com>

Pick patch referencing this CVE.

Signed-off-by: Peter Marko <peter.marko@siemens.com>
Signed-off-by: Yoann Congal <yoann.congal@smile.fr>
---
 .../gnutls/gnutls/CVE-2026-127040.patch       | 33 +++++++++++++++++++
 meta/recipes-support/gnutls/gnutls_3.8.12.bb  |  1 +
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
diff --git a/meta/recipes-support/gnutls/gnutls_3.8.12.bb b/meta/recipes-support/gnutls/gnutls_3.8.12.bb
index 4fd9106ca21..6cb085be036 100644
--- a/meta/recipes-support/gnutls/gnutls_3.8.12.bb
+++ b/meta/recipes-support/gnutls/gnutls_3.8.12.bb
@@ -52,6 +52,7 @@ SRC_URI = "https://www.gnupg.org/ftp/gcrypt/gnutls/v${SHRT_VER}/gnutls-${PV}.tar
            file://CVE-2026-5260_p1.patch \
            file://CVE-2026-5260_p2.patch \
            file://CVE-2026-127039.patch \
+           file://CVE-2026-127040.patch \
            "
 
 SRC_URI[sha256sum] = "a7b341421bfd459acf7a374ca4af3b9e06608dcd7bd792b2bf470bea012b8e51"
