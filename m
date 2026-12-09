Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.8394.1796855583834273256
 for <openembedded-core@lists.openembedded.org>;
 Wed, 09 Dec 2026 14:33:04 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=f3y5W2hb;
 spf=pass (domain: smile.fr, ip: 209.85.128.44, mailfrom: yoann.congal@smile.fr)
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bc0b273d2dso10867945e9.3
        for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 14:33:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1796855582; x=1797460382; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=7q/18g9S2cMNuxf28WJUNKRUtxlY4oYyTwx4+b/nfag=;
        b=f3y5W2hb7slDARlMO0O847TElvbSqg6TECny855NYZIOq4uaaoAgv9sw4yM9spLY9t
         tlmET1Ap5bWdI9vCJ22i8oZUGT+KU4Gj+cA7yrTdbDlqt8gPHZbSalouW8eRVBcil61J
         FjJIOmqzyiE9uU7jSkDhSQQLxwa8FoyKB+7TqtWth2yUHbrG1Tdh0FVMVVz7j3WF2eTa
         mBk+112Y4JOUOrBD/DK0xauIU+kIG+J2ZjcVKNibchSv1fI0Wlt290Mz4efbp51f9sxO
         lhjfMuI2jI6929eSAWwIZzVM6zD3eIFCjOlAbypSuK0tMzZ1bSa6cTFZ56eHnTQPtN/q
         cM5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796855582; x=1797460382;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=7q/18g9S2cMNuxf28WJUNKRUtxlY4oYyTwx4+b/nfag=;
        b=t4yBzOUPE2c5qbBMwRpL3CR1yvWSaU92LodvlfE8fYtRRvLdFhswUBdwz2Gn9Q/oM8
         UIVPAuoNXGfAOyJ7wvUWWkzMlU2I7NC94XuL785wmlvtirpOBA0GBDhBsVS7P/w1d38T
         3/KWaZXfjFn956SX4a2xrWaQjVSrBqQRm4cufwUjwQcAp1+OzAVj72wEg7JHoAiPnwsM
         9C4WeQyMfVvvNHMa4z3kSI2niMf4Q1VQn/uO9M6rC0oeKRLt7Hx37+IXZkb23mRCVxib
         a5STeH4XfuVwE6K/wIRaWM9XZj9QCjV247HA4y56VuJc0a2muCcWr2njaeiWO2ge/WlR
         wiHg==
X-Gm-Message-State: APuU4Z85pMMhVpmIDd0XOzW+GCHq/bmit/O2W70wRmNjkjEkWLcdOe6y
	Xhq90QRS/1ldbsAOlZmDcB18VgcuxjsRwqOAV3mO90RrIXnPe8GndvTJMxLzFnBqZVbi6Tu+nx3
	dPyaNM2o=
X-Gm-Gg: AZFdTZcVtxwL/vNMJVsfAAzjw+QdiYKGOfKpVnapDAtNpZPzxbOzoXRXOX+bZWY1eoH
	NB+9Mx14y1Teq8aMxQ4w5LLPx9akvI0kNylH1gsVVVpFbwC79kqRhsQMG7+JGbaESCcBmqgp7SX
	VCWo6hHE6P6iICRfG6ZtcvNp9VENU4HPn5GDn2SXhwuW1O0QtWJvl//YaKGu6jA2nw5cXqqeNUY
	uTYIYF1SmTLGk6Dg3skeNkw7UPwjM0uH0kgCAvQeAC7qlWpROXTYiL3q+YU2X3oEUKR5u3Xn93N
	GEeqArxNU32UmRafxo0PQxIOPFLan3Dc/FS18pWrg5aqDZ/txAajBiqiCoPkFLNQnN5KtW/HUIS
	2FoVfJ17+6CNXw+p6mMQ03Hy5ClQNPNhp0qGIiN741nWSpqA6LqvY4GwtWG3gmco4s2BMz0gXDx
	fVvMpgUqk7ZDR7rr81mg6HXNP9lDbIQRGauQlxTz0WtnJ65Xj7LRqA+jwTn8PCrAZgli/ilctEw
	HkLZjoYLSw173GCBAYOqz8lsO/GKDVdhYxOzQJ2fO+MzzBOdpuUx+pwxKDUqWfjh/e+9NxyKgj0
	k3YUMUmwHx+YBVJ36/zL7FFlw0MYTXUAhGGPBxoEXKGwuiGCyjKIWa4ys4x8Q4JO77Q7Zu56XNt
	QgxjhJhh1GhZSas/I2lBrIx9Zf6Zm
X-Received: by 2002:a05:600d:82e2:b0:4bc:1b81:ef5d with SMTP id 5b1f17b1804b1-4bc1b81f05amr4991315e9.31.1796855582404;
        Wed, 09 Dec 2026 14:33:02 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from FRSMI25-LASER.home (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1a981011sm6222315e9.1.2026.12.09.14.33.01
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 14:33:02 -0800 (PST)
From: Yoann Congal <yoann.congal@smile.fr>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][blacksail 46/76] gnutls: patch CVE-2026-127231
Date: Wed,  9 Dec 2026 23:31:47 +0100
Message-ID: <674d143469270e7d4b5e172a62dd64c02053944a.1796836614.git.yoann.congal@smile.fr>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1796836614.git.yoann.congal@smile.fr>
References: <cover.1796836614.git.yoann.congal@smile.fr>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 22:33:13 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252452
Content-Type: text/plain; charset="utf-8"

From: Peter Marko <peter.marko@siemens.com>

Pick patch referencing this CVE.

Signed-off-by: Peter Marko <peter.marko@siemens.com>
Signed-off-by: Yoann Congal <yoann.congal@smile.fr>
---
 .../gnutls/gnutls/CVE-2026-127231.patch       | 57 +++++++++++++++++++
 meta/recipes-support/gnutls/gnutls_3.8.13.bb  |  1 +
 2 files changed, 58 insertions(+)
 create mode 100644 meta/recipes-support/gnutls/gnutls/CVE-2026-127231.patch

diff --git a/meta/recipes-support/gnutls/gnutls/CVE-2026-127231.patch b/meta/recipes-support/gnutls/gnutls/CVE-2026-127231.patch
new file mode 100644
index 00000000000..212b206571e
--- /dev/null
+++ b/meta/recipes-support/gnutls/gnutls/CVE-2026-127231.patch
@@ -0,0 +1,57 @@
+From 95256a91bbf1e5f15f75bbd0454c7b05f7b4858a Mon Sep 17 00:00:00 2001
+From: Xuqing Yang <rigelyoung@icloud.com>
+Date: Fri, 21 Aug 2026 22:43:29 +0800
+Subject: [PATCH] x509: make name constraints deinitialization idempotent
+
+Clear list pointers after freeing them
+so that an allocation failure while reinitializing name constraints
+cannot leave dangling pointers for a later cleanup.
+
+Fixes: #1906
+Fixes: CVE-2026-127231
+Fixes: GNUTLS-SA-2026-11-18-3
+Severity: Low
+Introduced-in: 22cba2f35742cef9137de8f1bcbde6ef15e2e979 3.8.13
+Reported-by: Xuqing Yang <rigelyoung@icloud.com>
+Signed-off-by: Xuqing Yang <rigelyoung@icloud.com>
+
+CVE: CVE-2026-127231
+Upstream-Status: Backport [https://gitlab.com/gnutls/gnutls/-/commit/95256a91bbf1e5f15f75bbd0454c7b05f7b4858a]
+Signed-off-by: Peter Marko <peter.marko@siemens.com>
+---
+ lib/x509/name_constraints.c | 12 +++++++++---
+ 1 file changed, 9 insertions(+), 3 deletions(-)
+
+diff --git a/lib/x509/name_constraints.c b/lib/x509/name_constraints.c
+index dc6c33d9d..6769c4502 100644
+--- a/lib/x509/name_constraints.c
++++ b/lib/x509/name_constraints.c
+@@ -432,10 +432,14 @@ cleanup:
+ static void
+ name_constraints_node_list_deinit(struct name_constraints_node_list_st *list)
+ {
+-	if (list->items)
++	if (list->items) {
+ 		gl_list_free(list->items);
+-	if (list->sorted_items)
++		list->items = NULL;
++	}
++	if (list->sorted_items) {
+ 		gl_list_free(list->sorted_items);
++		list->sorted_items = NULL;
++	}
+ }
+ 
+ static struct name_constraints_node_list_st
+@@ -1161,8 +1165,10 @@ cleanup:
+ 
+ static void name_constraints_deinit(struct gnutls_name_constraints_st *nc)
+ {
+-	if (nc->nodes)
++	if (nc->nodes) {
+ 		gl_list_free(nc->nodes);
++		nc->nodes = NULL;
++	}
+ 	name_constraints_node_list_deinit(&nc->permitted);
+ 	name_constraints_node_list_deinit(&nc->excluded);
+ }
diff --git a/meta/recipes-support/gnutls/gnutls_3.8.13.bb b/meta/recipes-support/gnutls/gnutls_3.8.13.bb
index 7bb32505451..eb852035e13 100644
--- a/meta/recipes-support/gnutls/gnutls_3.8.13.bb
+++ b/meta/recipes-support/gnutls/gnutls_3.8.13.bb
@@ -27,6 +27,7 @@ SRC_URI = "https://www.gnupg.org/ftp/gcrypt/gnutls/v${SHRT_VER}/gnutls-${PV}.tar
            file://0001-tests-mini-dtls-framents-link-to-gnulib.patch \
            file://CVE-2026-127039.patch \
            file://CVE-2026-127040.patch \
+           file://CVE-2026-127231.patch \
            "
 
 SRC_URI[sha256sum] = "ffed8ec1bf09c2426d4f14aae377de4753b53e537d685e604e99a8b16ca9c97e"
