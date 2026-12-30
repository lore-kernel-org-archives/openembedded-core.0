Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.12269.1798621839917106235
 for <openembedded-core@lists.openembedded.org>;
 Wed, 30 Dec 2026 01:10:39 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=rfvHeX0Y;
 spf=pass (domain: gmail.com, ip: 209.85.216.42, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3bba3c1e0ccso2965406a91.3
        for <openembedded-core@lists.openembedded.org>; Wed, 30 Dec 2026 01:10:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798621839; x=1799226639; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JuQtJBf2rZarzVhBW2cOTI1UiYgOnKjh3adDkmG2CqE=;
        b=rfvHeX0YAo9UUFmM2vwmLkvn6qfdjhes4pd7m/xaHEs0azc+Lsk2o8TV+OLJv4IjIm
         dHxYzE8pS+VWdS+NL9++mJJrYReaEBvLe8cuSNQocjYI1yPYdNEsXGKfS4SGILkRKFuT
         8Qs665A14ytClrrBmPsDV/4KdF/PU0dA3e6ZIjUN4Hh0hToMCMPMyTXW+Rw7oT1VCDRN
         jqOKTLCpqer+X2Xss3VBVvueD6QiXrriVoAvnATIcENLuH/iH3XUR1melJnWCfRKkREq
         DllccIJH+tOGxUVHZ2r86lLbsre7+q+LvieBaLtytWefuBSx1MRWqyvpNRqJElzsOBvJ
         H5Gw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798621839; x=1799226639;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JuQtJBf2rZarzVhBW2cOTI1UiYgOnKjh3adDkmG2CqE=;
        b=qW8k81Lybg0afEkfcv4WZrXRTUzef95apVsR4VfkcrjoU529rdUK8KX7JHub96U8lX
         /jLikEE+K/0hjZWkjm8xmdu8JIuLzjANFULiX2XAEOLgDOzGjRypYvJebUsPFBhH2PD7
         FjPnoHSy/dt/GGqerHGR7HYDiU3iulBEHZJhuNa6fmiixksAI3jYNkKaN/1kNNhJX6fj
         dVj7cPe4Si0X+idaM8Y1AGi2erKCxDCXQi15VNEYmnGRPkMfVWoH1REF3wPzggMWgkde
         V5rOxyONJWzHEKLjUs6Y5TJwhNVid9YSh+ihwJPEnlsSsL/749JJgR69koEUUwIzVfA5
         FUfg==
X-Gm-Message-State: AB4q+uEhJmgxSGN5NsmBIvOmg208SA+fWhHD3913KDYoRnclq0jIT5Y1
	V5RUzbANwHQW5iV6T00QSgsG/Z9KQj6T90a+1GfO7WMI5Z/rTyrKKiMmVRLePkdD
X-Gm-Gg: AZFdTZeQjYIOo15ewwyuUP1B07fx8UhT1WwumGEQcUdB4niWNwAa+5KJ2eatpK4nH9P
	uCIEx1vW2erZNtWR9xvDAEuEULweqyv1I4GI+A8z+35KUYIBPp3JbN8/zVZujH9R6dGYDCyllNG
	bnTi7U2Yxy3kK9Z8pSz7DrpkYTcVUrnSVB1RtKznlaqNeqg1zXfPuetd6aoBymnLi1/5RBvtrKi
	MMBhwdkuE4WaWeANQiC/eCHlFeQeu1kWbNYfi4KjTLftKU8QVBfa1CBroCl/ofi+Cf+99BKJeDe
	BZPHMlQjS8RaKt+wwqyVXR7h1aHUxdlQiFC5FqlEWvttIQyy04HRVSuLawlLlwQI/r2ITmUvQ9/
	cB7PGme76IqAIUxFwrH/D1pautWap9rAZPlcOKjEmw5pye+L9ZT6QH28GS5XDcMgHKZ68sU+xiW
	egZ+5AE05c/EIlradsHZVD6M+qjTwdhCDDI8GRV2eO5NleH0A0J25uUrt7HoSmMUefy5TE+mToq
	+KIbHjgR3F/gHKnchHNLwz+cZGO+AVyUocAuYNd5qq1a6wYLe4nmI4fsdqNEymZHxEFu+ayL7HO
	LvTDh7AbM5HtvBiQJgJ3hkwq9fr4U27FRCNAfUinVxh647uhkpH04YkPi9e435pMqvNu1aYadFD
	QRUGcomuSj9dwlN1K5DZFIP1xb57KoPSwHlaZebaNvD4l
X-Received: by 2002:a17:90a:e70f:b0:3bb:6ba7:7c77 with SMTP id 98e67ed59e1d1-3bbbaed31d9mr20368826a91.6.1798621839073;
        Wed, 30 Dec 2026 01:10:39 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.217.9])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bae938e379sm29914113a91.4.2026.12.30.01.10.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 01:10:38 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-core@lists.openembedded.org
Cc: Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [OE-core][PATCH 03/14] libsoup: upgrade 3.8.1 -> 3.8.2
Date: Wed, 30 Dec 2026 22:10:02 +1300
Message-ID: <20261230091013.1040055-3-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261230091013.1040055-1-ankur.tyagi85@gmail.com>
References: <20261230091013.1040055-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 30 Dec 2026 09:10:47 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253833
Content-Type: text/plain; charset="utf-8"

From: Ankur Tyagi <ankur.tyagi85@gmail.com>

Dropped patch merged in the upstream version.

Changelog:
https://gitlab.gnome.org/GNOME/libsoup/-/blob/3.8.2/NEWS?ref_type=tags

PTEST PASS:
PASS: libsoup-3.0/multipart-test.test
SUMMARY: total=38; passed=35; skipped=3; failed=0; user=27.1s; system=12.8s; maxrss=33356

Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 ...ccept-partial-input-when-the-client-.patch | 112 ------------------
 .../{libsoup_3.8.1.bb => libsoup_3.8.2.bb}    |   3 +-
 2 files changed, 1 insertion(+), 114 deletions(-)
 delete mode 100644 meta/recipes-support/libsoup/libsoup/0001-tests-ssl-test-Accept-partial-input-when-the-client-.patch
 rename meta/recipes-support/libsoup/{libsoup_3.8.1.bb => libsoup_3.8.2.bb} (96%)

diff --git a/meta/recipes-support/libsoup/libsoup/0001-tests-ssl-test-Accept-partial-input-when-the-client-.patch b/meta/recipes-support/libsoup/libsoup/0001-tests-ssl-test-Accept-partial-input-when-the-client-.patch
deleted file mode 100644
index 00869ce8425..00000000000
--- a/meta/recipes-support/libsoup/libsoup/0001-tests-ssl-test-Accept-partial-input-when-the-client-.patch
+++ /dev/null
@@ -1,112 +0,0 @@
-From 2d43fb0049313bdb2025625196040a65d8583dc5 Mon Sep 17 00:00:00 2001
-From: Khem Raj <khem.raj@oss.qualcomm.com>
-Date: Mon, 9 Nov 2026 01:53:35 -0800
-Subject: [PATCH] tests: ssl-test: Accept partial input when the client
- certificate is rejected
-
-With TLS 1.3 the client finishes the handshake before the server checks
-the client certificate. When the server rejects it, it sends an alert
-and closes the connection, and depending on timing the client reports
-either the certificate error, a closed connection, or, if it was
-already reading the response, G_IO_ERROR_PARTIAL_INPUT:
-
-  ERROR:../tests/ssl-test.c:437:do_tls_interaction_msg_test: assertion
-  failed (error == (g-tls-error-quark, 5)): Connection terminated
-  unexpectedly (g-io-error-quark, 34)
-
-The tests already tolerate G_IO_ERROR_CONNECTION_CLOSED for this race;
-accept G_IO_ERROR_PARTIAL_INPUT as well. Seen with the openssl backend
-on a loaded qemux86-64 in 9 of 50 runs.
-
-Upstream-Status: Submitted [https://gitlab.gnome.org/GNOME/libsoup/-/merge_requests/586]
-
-Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
----
- tests/ssl-test.c | 25 ++++++++++++++++++-------
- 1 file changed, 18 insertions(+), 7 deletions(-)
-
-diff --git a/tests/ssl-test.c b/tests/ssl-test.c
-index f31bc72..e67d571 100644
---- a/tests/ssl-test.c
-+++ b/tests/ssl-test.c
-@@ -29,6 +29,17 @@ static const StrictnessTest strictness_tests[] = {
- 	  FALSE, FALSE, SOUP_STATUS_OK },
- };
-
-+/* When the server rejects the client certificate, it can close the
-+ * connection before the client has read the alert. The client then sees
-+ * a closed connection, or partial input if it was reading the response.
-+ */
-+static gboolean
-+connection_closed_by_peer (const GError *error)
-+{
-+        return g_error_matches (error, G_IO_ERROR, G_IO_ERROR_CONNECTION_CLOSED) ||
-+               g_error_matches (error, G_IO_ERROR, G_IO_ERROR_PARTIAL_INPUT);
-+}
-+
- static gboolean
- accept_certificate (SoupMessage *msg,
- 		    GTlsCertificate *certificate,
-@@ -185,7 +196,7 @@ do_tls_interaction_test (gconstpointer data)
- 	/* Sometimes glib-networking fails to report the error as certificate required
- 	 * and we end up with connection reset by peer because the server closes the connection
- 	 */
--	if (!g_error_matches (error, G_IO_ERROR, G_IO_ERROR_CONNECTION_CLOSED))
-+	if (!connection_closed_by_peer (error))
- 		g_assert_error (error, G_TLS_ERROR, G_TLS_ERROR_CERTIFICATE_REQUIRED);
- 	g_clear_error (&error);
- 	g_bytes_unref (body);
-@@ -331,7 +342,7 @@ do_tls_interaction_msg_test (gconstpointer data)
-         /* Not handling request-certificate signal */
-         msg = soup_message_new_from_uri ("GET", uri);
-         body = soup_test_session_async_send (session, msg, NULL, &error);
--        if (!g_error_matches (error, G_IO_ERROR, G_IO_ERROR_CONNECTION_CLOSED))
-+        if (!connection_closed_by_peer (error))
-                 g_assert_error (error, G_TLS_ERROR, G_TLS_ERROR_CERTIFICATE_REQUIRED);
-         g_clear_error (&error);
-         g_bytes_unref (body);
-@@ -364,7 +375,7 @@ do_tls_interaction_msg_test (gconstpointer data)
-         msg = soup_message_new_from_uri ("GET", uri);
-         soup_message_add_flags (msg, SOUP_MESSAGE_NEW_CONNECTION);
-         body = soup_test_session_async_send (session, msg, NULL, &error);
--        if (!g_error_matches (error, G_IO_ERROR, G_IO_ERROR_CONNECTION_CLOSED))
-+        if (!connection_closed_by_peer (error))
-                 g_assert_error (error, G_TLS_ERROR, G_TLS_ERROR_CERTIFICATE_REQUIRED);
-         g_clear_error (&error);
-         g_bytes_unref (body);
-@@ -383,7 +394,7 @@ do_tls_interaction_msg_test (gconstpointer data)
-                           G_CALLBACK (request_certificate_cb),
-                           wrong_certificate);
-         body = soup_test_session_async_send (session, msg, NULL, &error);
--        if (!g_error_matches (error, G_IO_ERROR, G_IO_ERROR_CONNECTION_CLOSED))
-+        if (!connection_closed_by_peer (error))
-                 g_assert_error (error, G_TLS_ERROR, G_TLS_ERROR_CERTIFICATE_REQUIRED);
-         g_assert_null (body);
-         g_clear_error (&error);
-@@ -396,7 +407,7 @@ do_tls_interaction_msg_test (gconstpointer data)
-                           G_CALLBACK (request_certificate_cb),
-                           NULL);
-         body = soup_test_session_async_send (session, msg, NULL, &error);
--        if (!g_error_matches (error, G_IO_ERROR, G_IO_ERROR_CONNECTION_CLOSED))
-+        if (!connection_closed_by_peer (error))
-                 g_assert_error (error, G_TLS_ERROR, G_TLS_ERROR_CERTIFICATE_REQUIRED);
-         g_clear_error (&error);
-         g_bytes_unref (body);
-@@ -433,7 +444,7 @@ do_tls_interaction_msg_test (gconstpointer data)
-                           G_CALLBACK (request_certificate_async_cb),
-                           wrong_certificate);
-         body = soup_test_session_async_send (session, msg, NULL, &error);
--        if (!g_error_matches (error, G_IO_ERROR, G_IO_ERROR_CONNECTION_CLOSED))
-+        if (!connection_closed_by_peer (error))
-                 g_assert_error (error, G_TLS_ERROR, G_TLS_ERROR_CERTIFICATE_REQUIRED);
-         g_assert_null (body);
-         g_clear_error (&error);
-@@ -446,7 +457,7 @@ do_tls_interaction_msg_test (gconstpointer data)
-                           G_CALLBACK (request_certificate_async_cb),
-                           NULL);
-         body = soup_test_session_async_send (session, msg, NULL, &error);
--        if (!g_error_matches (error, G_IO_ERROR, G_IO_ERROR_CONNECTION_CLOSED))
-+        if (!connection_closed_by_peer (error))
-                 g_assert_error (error, G_TLS_ERROR, G_TLS_ERROR_CERTIFICATE_REQUIRED);
-         g_assert_null (body);
-         g_clear_error (&error);
diff --git a/meta/recipes-support/libsoup/libsoup_3.8.1.bb b/meta/recipes-support/libsoup/libsoup_3.8.2.bb
similarity index 96%
rename from meta/recipes-support/libsoup/libsoup_3.8.1.bb
rename to meta/recipes-support/libsoup/libsoup_3.8.2.bb
index ebf67a356f5..4c37e4b4e1c 100644
--- a/meta/recipes-support/libsoup/libsoup_3.8.1.bb
+++ b/meta/recipes-support/libsoup/libsoup_3.8.2.bb
@@ -11,10 +11,9 @@ DEPENDS = "glib-2.0 glib-2.0-native libxml2 sqlite3 libpsl nghttp2"
 
 inherit gettext gnomebase upstream-version-is-even gobject-introspection gi-docgen vala ptest-gnome ptest-skip-executable
 
-SRC_URI[archive.sha256sum] = "5013dcef9136f6f861e6529fca578af50c1f52a39219027fb5aff652d1371a04"
+SRC_URI[archive.sha256sum] = "9e15633566bf262f052a7cd5b873538df83477b966ac5c7ca9705b2d0bad9570"
 
 SRC_URI += "file://run-ptest \
-            file://0001-tests-ssl-test-Accept-partial-input-when-the-client-.patch \
             file://0002-date-utils-Use-the-same-clock-to-set-and-check-expir.patch \
             "
 
