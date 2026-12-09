Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.8312.1796855572918000164
 for <openembedded-core@lists.openembedded.org>;
 Wed, 09 Dec 2026 14:32:53 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=nGV34mfQ;
 spf=pass (domain: smile.fr, ip: 209.85.128.52, mailfrom: yoann.congal@smile.fr)
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bb5b8ef642so14004905e9.1
        for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 14:32:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1796855571; x=1797460371; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=aNX2oe5OzhjgWKo2AQZbZFuhjsmtLVOsTctQQr1oV3M=;
        b=nGV34mfQgb+KABE9x/lamtA3pzltmiX1bccJoxNhlgn5sa3rzZz9J575mT75WBZys9
         YFtked+VzCo4msqdT0hRTk1r9ydULeWYnNkrbnrET0brMe6bHvEu8Bbc9UkR9MyXoGZK
         qnhDsuUp33pnCuhLRMLBrSmG5VIZVGUwNwx5XHJ9auiNEUMIXv9bKOIQeAJc8C6JCusJ
         YbU8Gg85epY30DZEucaZHiyxCjce+spvb4Z58chUHexlXcDPXG/ItfZ1WTdy42Xwajip
         2BYgcflrHBx4I2dg1pzKF0LNTFxjhl+FvQc2IJjqebmU7aTN1RIBGLUHcVNza5TTaO/X
         tScA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796855571; x=1797460371;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=aNX2oe5OzhjgWKo2AQZbZFuhjsmtLVOsTctQQr1oV3M=;
        b=REZmxtA8GSO3uqT+CNHVZQg9YbJ01KCwLOFqnpF0u8ldhUyVqWYs3qOQARtGPBayoJ
         s6B8Zd+zzd6LQIuPvKw5WDzAVe3xHSbtViUviHJPs9KM8l8fbbdvEWBXeBzemzNhxYdN
         /4T4CkvH3MtaTztyphnBCADwA6K07K0C/ckQvGiDKsNjeVy389aEEt0Fqdihb+Puhcid
         sCH/UkGWFyXO5CE5Sf3gzyBuKuQqdytxcyi5oGm1JMpYQ1q9G9qENlAsQnJAaYHfpjy0
         JQl2my5j62bZyLAWZElS1/F99uKI2VlqQmUBAdln1PqoeyZb94q2/6tHXB336L37DJ/9
         qSzQ==
X-Gm-Message-State: APuU4Z+e+mhhDmDDIrCH7HbklNl7SKfdeLI7s1qFcYcwzopbZt8PkajC
	JxDMho0guke6ZwTs/iYQ9KcfQdYM+lULs9TOn4ghBT2nRo8fbudbtbQ3FoF4ZuEPQF1iWzikN8x
	sptzk6PE=
X-Gm-Gg: AZFdTZeziL6i/kDOfKQyT3YOELiJWPGV6Q+IML5lgae0jIAa3caNS3mWb7UHE0Re0hg
	Z4vlenWCSviuc45j/ZUnO63t501Jyk4km547JbZKDF93TQy1zJkdz5XdVpd3gzjgPpHuQQzvjBr
	MJRw6jJ0XG+p5jUkviFRyw2BtsRPk3NS22LyL3hlsF20K5i+kD+w8ILXcZ1Y/fZl47PctGSZ3rL
	m323ZsK3EI7mKipDan00swOVi1c22/+D5jlNJrhK7PIO1RUcu8iD916r/rOgjWVB60joKafoPAL
	2ZJc+YvdROMbmdy/4TxGi87WbG/IH9GgVBu1SrPbrl0VHEQ6EJbdls/Aa7+kJ2RiptzD9zKPrV3
	xV2zAeAZYLcdP6/ig8L3l3DnmLZwKBgZ62BWzkscomf9Z9IWgws7eLG8Q/gSAkOgY5n84L8+BZM
	gN8RoyUlsuj4Y/5HN0BaNuWytkuHuRp/TH2W7bV1WlUovgJumdAA5Xs4LlQz5ve0mfjgO/ck+XC
	dEW+0zAbxU5gcDlmhLg2MWHpQSOV1YVjA2MpWmb3kFOZW726oIyNVhyXeo36V/nbF2PxfUaFo83
	FzOCwgDsemR6RrAYSN8szkqn4t16ANStccfyOCHSK5V4FyQoEGsv/AwNHKwLaT0UGfPWzPtTaVB
	44kSAoBdj2UwEVvbNAY4O/plpgPbXZw==
X-Received: by 2002:a05:600c:4f47:b0:4bb:5c92:ce12 with SMTP id 5b1f17b1804b1-4bc0ed4147bmr75368825e9.17.1796855571368;
        Wed, 09 Dec 2026 14:32:51 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from FRSMI25-LASER.home (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1a981011sm6222315e9.1.2026.12.09.14.32.50
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 14:32:50 -0800 (PST)
From: Yoann Congal <yoann.congal@smile.fr>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][blacksail 26/76] libsoup: fix CVE-2026-0719
Date: Wed,  9 Dec 2026 23:31:27 +0100
Message-ID: <08f1d97098bef0f860cd0d8bf05fb3afbbf1a751.1796836614.git.yoann.congal@smile.fr>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1796836614.git.yoann.congal@smile.fr>
References: <cover.1796836614.git.yoann.congal@smile.fr>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 22:32:59 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252432
Content-Type: text/plain; charset="utf-8"

From: Sai Sireesha T <saisireesha.t@windriver.com>

Backport the upstream fix [1], which explicitly mentions CVE-2026-0719
and was merged into libsoup 3.8.1. The 3.6 stable series was not
patched upstream, so a backport is needed.

[1] https://github.com/GNOME/libsoup/commit/1972635264f1d9ab1823c8b6becf921b4125b513

Signed-off-by: Sai Sireesha T <saisireesha.t@windriver.com>
Signed-off-by: Fabien Thomas <fabien.thomas@smile.fr>
Signed-off-by: Yoann Congal <yoann.congal@smile.fr>
---
 .../libsoup/libsoup/CVE-2026-0719.patch       | 191 ++++++++++++++++++
 meta/recipes-support/libsoup/libsoup_3.6.6.bb |   1 +
 2 files changed, 192 insertions(+)
 create mode 100644 meta/recipes-support/libsoup/libsoup/CVE-2026-0719.patch

diff --git a/meta/recipes-support/libsoup/libsoup/CVE-2026-0719.patch b/meta/recipes-support/libsoup/libsoup/CVE-2026-0719.patch
new file mode 100644
index 00000000000..73e8121de27
--- /dev/null
+++ b/meta/recipes-support/libsoup/libsoup/CVE-2026-0719.patch
@@ -0,0 +1,191 @@
+From 835d887ec7b37c45bda55df2cf575de5bcdcb652 Mon Sep 17 00:00:00 2001
+From: Mike Gorse <mgorse@suse.com>
+Date: Thu, 8 Jan 2026 16:19:37 -0600
+Subject: [PATCH] soup-auth-ntlm: Reject excessively long passwords
+
+According to
+https://learn.microsoft.com/en-us/troubleshoot/windows-server/windows-security/ntlm-user-authentication,
+the practical limit for a NTLM password is 128 Unicode characters, so it
+should be safe to reject passwords longer than 256 bytes. Previously,
+md4sum could overflow and cause an out-of-bounds memory access if an
+extremely long password was provided. Also update md4sum to use unsigned
+variables for size-related calculations, as a precaution.
+
+This is CVE-2026-0719.
+
+Closes #477.
+CVE: CVE-2026-0719
+Upstream-Status: Backport [https://github.com/GNOME/libsoup/commit/1972635264f1d9ab1823c8b6becf921b4125b513]
+Signed-off-by: SaiSireesha T <saisireesha.t@windriver.com>
+---
+ libsoup/auth/soup-auth-ntlm.c | 28 ++++++++++++-----
+ tests/ntlm-test.c             | 59 +++++++++++++++++++++++++++++++++++
+ 2 files changed, 80 insertions(+), 7 deletions(-)
+
+diff --git a/libsoup/auth/soup-auth-ntlm.c b/libsoup/auth/soup-auth-ntlm.c
+index af416fd2..0b8accd9 100644
+--- a/libsoup/auth/soup-auth-ntlm.c
++++ b/libsoup/auth/soup-auth-ntlm.c
+@@ -309,6 +309,7 @@ soup_auth_ntlm_update_connection (SoupConnectionAuth *auth, SoupMessage *msg,
+ 	gboolean success = TRUE;
+ 	GUri *uri;
+ 	char *authority;
++	static const guchar zero_hash[21] = { 0 };
+ 
+ 	/* Note that we only return FALSE if some sort of parsing error
+ 	 * occurs. Otherwise, the SoupAuth is still reusable (though it may
+@@ -355,6 +356,14 @@ soup_auth_ntlm_update_connection (SoupConnectionAuth *auth, SoupMessage *msg,
+ 		return FALSE;
+ 	}
+ 
++	if (priv->password_state == SOUP_NTLM_PASSWORD_PROVIDED && !memcmp(priv->nt_hash, zero_hash, sizeof(zero_hash))) {
++		/* This can happen if an excessively long password was
++		 * provided, in which case we don't try to hash */
++		conn->state = SOUP_NTLM_FAILED;
++		priv->password_state = SOUP_NTLM_PASSWORD_REJECTED;
++		return TRUE;
++	}
++
+ 	if (!soup_ntlm_parse_challenge (auth_header + 5, &conn->nonce,
+ 					priv->domain ? NULL : &priv->domain,
+ 					&conn->ntlmv2_session, &conn->negotiate_target,
+@@ -449,8 +458,10 @@ soup_auth_ntlm_authenticate (SoupAuth *auth, const char *username,
+ 		priv->username = g_strdup (username);
+ 	}
+ 
+-	soup_ntlm_nt_hash (password, priv->nt_hash);
+-	soup_ntlm_lanmanager_hash (password, priv->lm_hash);
++	if (strlen (password) < 256) {
++		soup_ntlm_nt_hash (password, priv->nt_hash);
++		soup_ntlm_lanmanager_hash (password, priv->lm_hash);
++	}
+ 
+ 	priv->password_state = SOUP_NTLM_PASSWORD_PROVIDED;
+ }
+@@ -604,7 +615,7 @@ soup_auth_ntlm_class_init (SoupAuthNTLMClass *auth_ntlm_class)
+ }
+ 
+ static void md4sum                (const unsigned char *in, 
+-				   int                  nbytes, 
++				   size_t               nbytes, 
+ 				   unsigned char        digest[16]);
+ 
+ typedef guint32 DES_KS[16][2]; /* Single-key DES key schedule */
+@@ -650,7 +661,7 @@ soup_ntlm_nt_hash (const char *password, guchar hash[21])
+ {
+ 	unsigned char *buf, *p;
+ 
+-	p = buf = g_malloc (strlen (password) * 2);
++	p = buf = g_malloc_n (strlen (password), 2);
+ 
+ 	while (*password) {
+ 		*p++ = *password++;
+@@ -1092,15 +1103,16 @@ calc_response (const guchar *key, const guchar *plaintext, guchar *results)
+ #define ROT(val, n) ( ((val) << (n)) | ((val) >> (32 - (n))) )
+ 
+ static void
+-md4sum (const unsigned char *in, int nbytes, unsigned char digest[16])
++md4sum (const unsigned char *in, size_t nbytes, unsigned char digest[16])
+ {
+ 	unsigned char *M;
+ 	guint32 A, B, C, D, AA, BB, CC, DD, X[16];
+-	int pbytes, nbits = nbytes * 8, i, j;
++	size_t pbytes, nbits = nbytes * 8;
++	int i, j;
+ 
+ 	/* There is *always* padding of at least one bit. */
+ 	pbytes = ((119 - (nbytes % 64)) % 64) + 1;
+-	M = alloca (nbytes + pbytes + 8);
++	M = g_malloc (nbytes + pbytes + 8);
+ 	memcpy (M, in, nbytes);
+ 	memset (M + nbytes, 0, pbytes + 8);
+ 	M[nbytes] = 0x80;
+@@ -1200,6 +1212,8 @@ md4sum (const unsigned char *in, int nbytes, unsigned char digest[16])
+ 	digest[13] = (D >>  8) & 0xFF;
+ 	digest[14] = (D >> 16) & 0xFF;
+ 	digest[15] = (D >> 24) & 0xFF;
++
++	g_free (M);
+ }
+ 
+ 
+diff --git a/tests/ntlm-test.c b/tests/ntlm-test.c
+index a92a21c8..4670532a 100644
+--- a/tests/ntlm-test.c
++++ b/tests/ntlm-test.c
+@@ -714,6 +714,62 @@ do_retrying_test (TestServer *ts,
+ 	soup_test_session_abort_unref (session);
+ }
+ 
++static gboolean
++long_password_test_authenticate (SoupMessage *msg,
++			         SoupAuth    *auth,
++			         gboolean     retrying,
++			         gpointer user)
++{
++	size_t l = 65536;
++	char *password;
++	char tmp[10000];
++	size_t i;
++
++	password = (char *)g_malloc (l);
++
++	for (i = 0; i < 10000; i++) {
++		tmp[i] = 'A';
++	}
++	for (i = 0; i < l/10000; i++) {
++		memcpy (password + i * 10000, tmp, 10000);
++	}
++	memcpy (password + l - 1 - 10000, tmp, 10000);
++        
++	soup_auth_authenticate (auth, "alice", password);
++
++	g_free (password);
++	return TRUE;
++}
++
++static void
++do_long_password_test (TestServer *ts,
++		  gconstpointer data)
++{
++	SoupSession *session;
++	SoupMessage *msg;
++	GUri *uri;
++	GBytes *body;
++
++	session = soup_test_session_new (NULL);
++        soup_session_add_feature_by_type (session, SOUP_TYPE_AUTH_NTLM);
++        soup_session_set_proxy_resolver(session, NULL);
++
++	uri = g_uri_parse_relative (ts->uri, "/alice", SOUP_HTTP_URI_FLAGS, NULL);
++	msg = soup_message_new_from_uri ("GET", uri);
++	g_signal_connect (msg, "authenticate",
++			  G_CALLBACK (long_password_test_authenticate), NULL);
++	g_uri_unref (uri);
++
++	body = soup_session_send_and_read (session, msg, NULL, NULL);
++
++	soup_test_assert_message_status (msg, SOUP_STATUS_UNAUTHORIZED);
++
++	g_bytes_unref (body);
++	g_object_unref (msg);
++
++	soup_test_session_abort_unref (session);
++}
++
+ int
+ main (int argc, char **argv)
+ {
+@@ -737,6 +793,9 @@ main (int argc, char **argv)
+ 	g_test_add ("/ntlm/retry", TestServer, NULL,
+ 		    setup_server, do_retrying_test, teardown_server);
+ 
++	g_test_add ("/ntlm/long-password", TestServer, NULL,
++		    setup_server, do_long_password_test, teardown_server);
++
+ 	ret = g_test_run ();
+ 
+ 	test_cleanup ();
+-- 
+2.54.0
+
diff --git a/meta/recipes-support/libsoup/libsoup_3.6.6.bb b/meta/recipes-support/libsoup/libsoup_3.6.6.bb
index e5c2d18ded7..c5805dd22f0 100644
--- a/meta/recipes-support/libsoup/libsoup_3.6.6.bb
+++ b/meta/recipes-support/libsoup/libsoup_3.6.6.bb
@@ -17,6 +17,7 @@ SRC_URI += "file://CVE-2025-32049-1.patch \
             file://CVE-2025-32049-2.patch \
             file://CVE-2025-32049-3.patch \
             file://CVE-2025-32049-4.patch \
+            file://CVE-2026-0719.patch \
             file://CVE-2026-1539.patch \
             file://CVE-2026-5119.patch \
             file://CVE-2026-2708.patch \
