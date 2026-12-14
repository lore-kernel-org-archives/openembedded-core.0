Received: from a27-193.smtp-out.us-west-2.amazonses.com (a27-193.smtp-out.us-west-2.amazonses.com [54.240.27.193])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.68896.1797225623427080092
 for <openembedded-core@lists.openembedded.org>;
 Sun, 13 Dec 2026 21:20:23 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@yoctoproject.org header.s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky header.b=VPsZyopU;
 dkim=pass header.i=@amazonses.com header.s=hsbnp7p3ensaochzwyq5wwmceodymuwv header.b=H2cUvhxg;
 spf=pass (domain: us-west-2.amazonses.com, ip: 54.240.27.193, mailfrom: 010101a272feac25-4bff9ab6-b386-49ac-9576-36333800920c-000000@us-west-2.amazonses.com)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=lvjh2tk576v2ro5mi6k4dt3mc6wpqbky; d=yoctoproject.org;
	t=1797225622;
	h=Content-Type:MIME-Version:From:To:Subject:Message-Id:Date;
	bh=IzW09WfnVHp4lBkB1oSGEKCCz31cmsAvBUPMvIwTIjI=;
	b=VPsZyopUSQmGpABuV0eX4TH3YOOqNkQP6kpW4SsHrp2zNKteMACbSLU54wS/yKLR
	63fLQ4qnO9kVblUhkEX42RaD0mUWgiqzGby+NufAZlbjRIETPDgqRqvXZ4bX41MfgyP
	XHfw3K+c2Q6wPEd64gRDf4sPY/AjT16jhAS0diGI=
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=hsbnp7p3ensaochzwyq5wwmceodymuwv; d=amazonses.com; t=1797225622;
	h=Content-Type:MIME-Version:From:To:Subject:Message-Id:Date:Feedback-ID;
	bh=IzW09WfnVHp4lBkB1oSGEKCCz31cmsAvBUPMvIwTIjI=;
	b=H2cUvhxgpay88a3i997vuT3KZVUmU/btXX8DC3nmqGsIkTyaz7SZfK6ksI46h8pW
	+z13+jfhH35qDrR4mHBasU51zBtJ4z4+nHWLYoEyrtoBfgeSAijycHSF1jzfHD6qKu5
	1z9hwD/7QHF5fDxnL7k3cHwZ/BUayIa7PN/jNsoE=
Content-Type: multipart/mixed; boundary="===============1555452883009332226=="
MIME-Version: 1.0
From: auh@yoctoproject.org
To: openembedded-core@lists.openembedded.org
Subject: [AUH] libsoup: upgrading to 3.8.2 SUCCEEDED
Message-ID: <010101a272feac25-4bff9ab6-b386-49ac-9576-36333800920c-000000@us-west-2.amazonses.com>
Date: Mon, 14 Dec 2026 05:20:22 +0000
Feedback-ID: ::1.us-west-2.9np3MYPs3fEaOBysGKSlUD4KtcmPijcmS9Az2Hwf7iQ=:AmazonSES
X-SES-Outgoing: 2026.12.14-54.240.27.193
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 14 Dec 2026 05:20:24 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252741

--===============1555452883009332226==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

Hello,

this email is a notification from the Auto Upgrade Helper
that the automatic attempt to upgrade the recipe(s) *libsoup* to *3.8.2* has Succeeded.

Next steps:
    - apply the patch: git am 0001-libsoup-upgrade-3.8.1-3.8.2.patch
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
From 045afefc639e777fb94a0d24af2e95ead1bae5e4 Mon Sep 17 00:00:00 2001
From: Upgrade Helper <auh@yoctoproject.org>
Date: Mon, 14 Dec 2026 05:20:16 +0000
Subject: [PATCH] libsoup: upgrade 3.8.1 -> 3.8.2

Changes in libsoup from 3.8.1 to 3.8.2:
---
 ...ccept-partial-input-when-the-client-.patch | 112 ------------------
 .../{libsoup_3.8.1.bb => libsoup_3.8.2.bb}    |   6 +-
 2 files changed, 2 insertions(+), 116 deletions(-)
 delete mode 100644 meta/recipes-support/libsoup/libsoup/0001-tests-ssl-test-Accept-partial-input-when-the-client-.patch
 rename meta/recipes-support/libsoup/{libsoup_3.8.1.bb => libsoup_3.8.2.bb} (94%)

diff --git a/meta/recipes-support/libsoup/libsoup/0001-tests-ssl-test-Accept-partial-input-when-the-client-.patch b/meta/recipes-support/libsoup/libsoup/0001-tests-ssl-test-Accept-partial-input-when-the-client-.patch
deleted file mode 100644
index 00869ce842..0000000000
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
similarity index 94%
rename from meta/recipes-support/libsoup/libsoup_3.8.1.bb
rename to meta/recipes-support/libsoup/libsoup_3.8.2.bb
index 073a76bd7c..c79d9e543d 100644
--- a/meta/recipes-support/libsoup/libsoup_3.8.1.bb
+++ b/meta/recipes-support/libsoup/libsoup_3.8.2.bb
@@ -11,11 +11,9 @@ DEPENDS = "glib-2.0 glib-2.0-native libxml2 sqlite3 libpsl nghttp2"
 
 inherit gettext gnomebase upstream-version-is-even gobject-introspection gi-docgen vala ptest-gnome
 
-SRC_URI[archive.sha256sum] = "5013dcef9136f6f861e6529fca578af50c1f52a39219027fb5aff652d1371a04"
+SRC_URI[archive.sha256sum] = "9e15633566bf262f052a7cd5b873538df83477b966ac5c7ca9705b2d0bad9570"
 
-SRC_URI += "file://run-ptest \
-            file://0001-tests-ssl-test-Accept-partial-input-when-the-client-.patch \
-            "
+SRC_URI += " file://run-ptest"
 
 PROVIDES = "libsoup-3.0"
 
-- 
2.47.1


--===============1555452883009332226==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff.txt"

packages/x86-64-v3-poky-linux/libsoup/libsoup-ptest: FILELIST: added "/usr/libexec/installed-tests/libsoup-3.0/digest-algorithms-test /usr/share/installed-tests/libsoup-3.0/digest-algorithms-test.test"
packages/x86-64-v3-poky-linux/libsoup/libsoup: FILELIST: removed "/usr/lib/libsoup-3.0.so.0.8.1", added "/usr/lib/libsoup-3.0.so.0.8.2"
Changes to packages/x86-64-v3-poky-linux/libsoup (sysroot):
  /usr/lib/libsoup-3.0.so.0 changed symlink target from libsoup-3.0.so.0.8.1 to libsoup-3.0.so.0.8.2
  /usr/lib/libsoup-3.0.so.0.8.1 moved to /usr/lib/libsoup-3.0.so.0.8.2

--===============1555452883009332226==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="buildhistory-diff-full.txt"

packages/x86-64-v3-poky-linux/libsoup: PV changed from "3.8.1" to "3.8.2"
packages/x86-64-v3-poky-linux/libsoup: SRC_URI changed from "https://download.gnome.org/sources//libsoup/3.8/libsoup-3.8.1.tar.xz;name=archive file://run-ptest file://0001-tests-ssl-test-Accept-partial-input-when-the-client-.patch" to "https://download.gnome.org/sources//libsoup/3.8/libsoup-3.8.2.tar.xz;name=archive file://run-ptest"
packages/x86-64-v3-poky-linux/libsoup: PKGV changed from 3.8.1 [default] to 3.8.2 [default]
packages/x86-64-v3-poky-linux/libsoup/libsoup-dbg: PKGSIZE changed from 8113176 to 8184960 (+1%)
packages/x86-64-v3-poky-linux/libsoup/libsoup-dbg: PV changed from "3.8.1" to "3.8.2"
packages/x86-64-v3-poky-linux/libsoup/libsoup-dbg: FILELIST: removed "/usr/lib/.debug/libsoup-3.0.so.0.8.1", added "/usr/lib/.debug/libsoup-3.0.so.0.8.2 /usr/libexec/installed-tests/libsoup-3.0/.debug/digest-algorithms-test"
packages/x86-64-v3-poky-linux/libsoup/libsoup-dbg: PKGV changed from 3.8.1 [default] to 3.8.2 [default]
packages/x86-64-v3-poky-linux/libsoup/libsoup-dev: PKGSIZE changed from 1113166 to 1113392 (+0%)
packages/x86-64-v3-poky-linux/libsoup/libsoup-dev: PV changed from "3.8.1" to "3.8.2"
packages/x86-64-v3-poky-linux/libsoup/libsoup-dev: PKGV changed from 3.8.1 [default] to 3.8.2 [default]
packages/x86-64-v3-poky-linux/libsoup/libsoup-doc: PV changed from "3.8.1" to "3.8.2"
packages/x86-64-v3-poky-linux/libsoup/libsoup-doc: PKGV changed from 3.8.1 [default] to 3.8.2 [default]
packages/x86-64-v3-poky-linux/libsoup/libsoup-locale-ab: PV changed from "3.8.1" to "3.8.2"
packages/x86-64-v3-poky-linux/libsoup/libsoup-locale-ab: PKGV changed from 3.8.1 [default] to 3.8.2 [default]
packages/x86-64-v3-poky-linux/libsoup/libsoup-locale-an: PV changed from "3.8.1" to "3.8.2"
packages/x86-64-v3-poky-linux/libsoup/libsoup-locale-an: PKGV changed from 3.8.1 [default] to 3.8.2 [default]
packages/x86-64-v3-poky-linux/libsoup/libsoup-locale-as: PV changed from "3.8.1" to "3.8.2"
packages/x86-64-v3-poky-linux/libsoup/libsoup-locale-as: PKGV changed from 3.8.1 [default] to 3.8.2 [default]
packages/x86-64-v3-poky-linux/libsoup/libsoup-locale-be: PV changed from "3.8.1" to "3.8.2"
packages/x86-64-v3-poky-linux/libsoup/libsoup-locale-be: PKGV changed from 3.8.1 [default] to 3.8.2 [default]
packages/x86-64-v3-poky-linux/libsoup/libsoup-locale-bg: PV changed from "3.8.1" to "3.8.2"
packages/x86-64-v3-poky-linux/libsoup/libsoup-locale-bg: PKGV changed from 3.8.1 [default] to 3.8.2 [default]
packages/x86-64-v3-poky-linux/libsoup/libsoup-locale-bn-in: PV changed from "3.8.1" to "3.8.2"
packages/x86-64-v3-poky-linux/libsoup/libsoup-locale-bn-in: PKGV changed from 3.8.1 [default] to 3.8.2 [default]
packages/x86-64-v3-poky-linux/libsoup/libsoup-locale-bs: PV changed from "3.8.1" to "3.8.2"
packages/x86-64-v3-poky-linux/libsoup/libsoup-locale-bs: PKGV changed from 3.8.1 [default] to 3.8.2 [default]
packages/x86-64-v3-poky-linux/libsoup/libsoup-locale-ca+valencia: PV changed from "3.8.1" to "3.8.2"
packages/x86-64-v3-poky-linux/libsoup/libsoup-locale-ca+valencia: PKGV changed from 3.8.1 [default] to 3.8.2 [default]
packages/x86-64-v3-poky-linux/libsoup/libsoup-locale-ca: PV changed from "3.8.1" to "3.8.2"
packages/x86-64-v3-poky-linux/libsoup/libsoup-locale-ca: PKGV changed from 3.8.1 [default] to 3.8.2 [default]
packages/x86-64-v3-poky-linux/libsoup/libsoup-locale-cs: PV changed from "3.8.1" to "3.8.2"
packages/x86-64-v3-poky-linux/libsoup/libsoup-locale-cs: PKGV changed from 3.8.1 [default] to 3.8.2 [default]
packages/x86-64-v3-poky-linux/libsoup/libsoup-locale-da: PV changed from "3.8.1" to "3.8.2"
packages/x86-64-v3-poky-linux/libsoup/libsoup-locale-da: PKGV changed from 3.8.1 [default] to 3.8.2 [default]
packages/x86-64-v3-poky-linux/libsoup/libsoup-locale-de: PV changed from "3.8.1" to "3.8.2"
packages/x86-64-v3-poky-linux/libsoup/libsoup-locale-de: PKGV changed from 3.8.1 [default] to 3.8.2 [default]
packages/x86-64-v3-poky-linux/libsoup/libsoup-locale-el: PV changed from "3.8.1" to "3.8.2"
packages/x86-64-v3-poky-linux/libsoup/libsoup-locale-el: PKGV changed from 3.8.1 [default] to 3.8.2 [default]
packages/x86-64-v3-poky-linux/libsoup/libsoup-locale-en-gb: PV changed from "3.8.1" to "3.8.2"
packages/x86-64-v3-poky-linux/libsoup/libsoup-locale-en-gb: PKGV changed from 3.8.1 [default] to 3.8.2 [default]
packages/x86-64-v3-poky-linux/libsoup/libsoup-locale-eo: PV changed from "3.8.1" to "3.8.2"
packages/x86-64-v3-poky-linux/libsoup/libsoup-locale-eo: PKGV changed from 3.8.1 [default] to 3.8.2 [default]
packages/x86-64-v3-poky-linux/libsoup/libsoup-locale-es: PV changed from "3.8.1" to "3.8.2"
packages/x86-64-v3-poky-linux/libsoup/libsoup-locale-es: PKGV changed from 3.8.1 [default] to 3.8.2 [default]
packages/x86-64-v3-poky-linux/libsoup/libsoup-locale-et: PV changed from "3.8.1" to "3.8.2"
packages/x86-64-v3-poky-linux/libsoup/libsoup-locale-et: PKGV changed from 3.8.1 [default] to 3.8.2 [default]
packages/x86-64-v3-poky-linux/libsoup/libsoup-locale-eu: PV changed from "3.8.1" to "3.8.2"
packages/x86-64-v3-poky-linux/libsoup/libsoup-locale-eu: PKGV changed from 3.8.1 [default] to 3.8.2 [default]
packages/x86-64-v3-poky-linux/libsoup/libsoup-locale-fa: PV changed from "3.8.1" to "3.8.2"
packages/x86-64-v3-poky-linux/libsoup/libsoup-locale-fa: PKGV changed from 3.8.1 [default] to 3.8.2 [default]
packages/x86-64-v3-poky-linux/libsoup/libsoup-locale-fi: PV changed from "3.8.1" to "3.8.2"
packages/x86-64-v3-poky-linux/libsoup/libsoup-locale-fi: PKGV changed from 3.8.1 [default] to 3.8.2 [default]
packages/x86-64-v3-poky-linux/libsoup/libsoup-locale-fr: PV changed from "3.8.1" to "3.8.2"
packages/x86-64-v3-poky-linux/libsoup/libsoup-locale-fr: PKGV changed from 3.8.1 [default] to 3.8.2 [default]
packages/x86-64-v3-poky-linux/libsoup/libsoup-locale-fur: PV changed from "3.8.1" to "3.8.2"
packages/x86-64-v3-poky-linux/libsoup/libsoup-locale-fur: PKGV changed from 3.8.1 [default] to 3.8.2 [default]
packages/x86-64-v3-poky-linux/libsoup/libsoup-locale-gd: PV changed from "3.8.1" to "3.8.2"
packages/x86-64-v3-poky-linux/libsoup/libsoup-locale-gd: PKGV changed from 3.8.1 [default] to 3.8.2 [default]
packages/x86-64-v3-poky-linux/libsoup/libsoup-locale-gl: PV changed from "3.8.1" to "3.8.2"
packages/x86-64-v3-poky-linux/libsoup/libsoup-locale-gl: PKGV changed from 3.8.1 [default] to 3.8.2 [default]
packages/x86-64-v3-poky-linux/libsoup/libsoup-locale-gu: PV changed from "3.8.1" to "3.8.2"
packages/x86-64-v3-poky-linux/libsoup/libsoup-locale-gu: PKGV changed from 3.8.1 [default] to 3.8.2 [default]
packages/x86-64-v3-poky-linux/libsoup/libsoup-locale-he: PV changed from "3.8.1" to "3.8.2"
packages/x86-64-v3-poky-linux/libsoup/libsoup-locale-he: PKGV changed from 3.8.1 [default] to 3.8.2 [default]
packages/x86-64-v3-poky-linux/libsoup/libsoup-locale-hi: PV changed from "3.8.1" to "3.8.2"
packages/x86-64-v3-poky-linux/libsoup/libsoup-locale-hi: PKGV changed from 3.8.1 [default] to 3.8.2 [default]
packages/x86-64-v3-poky-linux/libsoup/libsoup-locale-hr: PV changed from "3.8.1" to "3.8.2"
packages/x86-64-v3-poky-linux/libsoup/libsoup-locale-hr: PKGV changed from 3.8.1 [default] to 3.8.2 [default]
packages/x86-64-v3-poky-linux/libsoup/libsoup-locale-hu: PV changed from "3.8.1" to "3.8.2"
packages/x86-64-v3-poky-linux/libsoup/libsoup-locale-hu: PKGV changed from 3.8.1 [default] to 3.8.2 [default]
packages/x86-64-v3-poky-linux/libsoup/libsoup-locale-id: PV changed from "3.8.1" to "3.8.2"
packages/x86-64-v3-poky-linux/libsoup/libsoup-locale-id: PKGV changed from 3.8.1 [default] to 3.8.2 [default]
packages/x86-64-v3-poky-linux/libsoup/libsoup-locale-it: PV changed from "3.8.1" to "3.8.2"
packages/x86-64-v3-poky-linux/libsoup/libsoup-locale-it: PKGV changed from 3.8.1 [default] to 3.8.2 [default]
packages/x86-64-v3-poky-linux/libsoup/libsoup-locale-ja: PV changed from "3.8.1" to "3.8.2"
packages/x86-64-v3-poky-linux/libsoup/libsoup-locale-ja: PKGV changed from 3.8.1 [default] to 3.8.2 [default]
packages/x86-64-v3-poky-linux/libsoup/libsoup-locale-ka: PV changed from "3.8.1" to "3.8.2"
packages/x86-64-v3-poky-linux/libsoup/libsoup-locale-ka: PKGV changed from 3.8.1 [default] to 3.8.2 [default]
packages/x86-64-v3-poky-linux/libsoup/libsoup-locale-kab: PV changed from "3.8.1" to "3.8.2"
packages/x86-64-v3-poky-linux/libsoup/libsoup-locale-kab: PKGV changed from 3.8.1 [default] to 3.8.2 [default]
packages/x86-64-v3-poky-linux/libsoup/libsoup-locale-kk: PV changed from "3.8.1" to "3.8.2"
packages/x86-64-v3-poky-linux/libsoup/libsoup-locale-kk: PKGV changed from 3.8.1 [default] to 3.8.2 [default]
packages/x86-64-v3-poky-linux/libsoup/libsoup-locale-kn: PV changed from "3.8.1" to "3.8.2"
packages/x86-64-v3-poky-linux/libsoup/libsoup-locale-kn: PKGV changed from 3.8.1 [default] to 3.8.2 [default]
packages/x86-64-v3-poky-linux/libsoup/libsoup-locale-ko: PV changed from "3.8.1" to "3.8.2"
packages/x86-64-v3-poky-linux/libsoup/libsoup-locale-ko: PKGV changed from 3.8.1 [default] to 3.8.2 [default]
packages/x86-64-v3-poky-linux/libsoup/libsoup-locale-kw: PV changed from "3.8.1" to "3.8.2"
packages/x86-64-v3-poky-linux/libsoup/libsoup-locale-kw: PKGV changed from 3.8.1 [default] to 3.8.2 [default]
packages/x86-64-v3-poky-linux/libsoup/libsoup-locale-lt: PV changed from "3.8.1" to "3.8.2"
packages/x86-64-v3-poky-linux/libsoup/libsoup-locale-lt: PKGV changed from 3.8.1 [default] to 3.8.2 [default]
packages/x86-64-v3-poky-linux/libsoup/libsoup-locale-lv: PV changed from "3.8.1" to "3.8.2"
packages/x86-64-v3-poky-linux/libsoup/libsoup-locale-lv: PKGV changed from 3.8.1 [default] to 3.8.2 [default]
packages/x86-64-v3-poky-linux/libsoup/libsoup-locale-ml: PV changed from "3.8.1" to "3.8.2"
packages/x86-64-v3-poky-linux/libsoup/libsoup-locale-ml: PKGV changed from 3.8.1 [default] to 3.8.2 [default]
packages/x86-64-v3-poky-linux/libsoup/libsoup-locale-mr: PV changed from "3.8.1" to "3.8.2"
packages/x86-64-v3-poky-linux/libsoup/libsoup-locale-mr: PKGV changed from 3.8.1 [default] to 3.8.2 [default]
packages/x86-64-v3-poky-linux/libsoup/libsoup-locale-ms: PV changed from "3.8.1" to "3.8.2"
packages/x86-64-v3-poky-linux/libsoup/libsoup-locale-ms: PKGV changed from 3.8.1 [default] to 3.8.2 [default]
packages/x86-64-v3-poky-linux/libsoup/libsoup-locale-nb: PV changed from "3.8.1" to "3.8.2"
packages/x86-64-v3-poky-linux/libsoup/libsoup-locale-nb: PKGV changed from 3.8.1 [default] to 3.8.2 [default]
packages/x86-64-v3-poky-linux/libsoup/libsoup-locale-ne: PV changed from "3.8.1" to "3.8.2"
packages/x86-64-v3-poky-linux/libsoup/libsoup-locale-ne: PKGV changed from 3.8.1 [default] to 3.8.2 [default]
packages/x86-64-v3-poky-linux/libsoup/libsoup-locale-nl: PV changed from "3.8.1" to "3.8.2"
packages/x86-64-v3-poky-linux/libsoup/libsoup-locale-nl: PKGV changed from 3.8.1 [default] to 3.8.2 [default]
packages/x86-64-v3-poky-linux/libsoup/libsoup-locale-oc: PV changed from "3.8.1" to "3.8.2"
packages/x86-64-v3-poky-linux/libsoup/libsoup-locale-oc: PKGV changed from 3.8.1 [default] to 3.8.2 [default]
packages/x86-64-v3-poky-linux/libsoup/libsoup-locale-or: PV changed from "3.8.1" to "3.8.2"
packages/x86-64-v3-poky-linux/libsoup/libsoup-locale-or: PKGV changed from 3.8.1 [default] to 3.8.2 [default]
packages/x86-64-v3-poky-linux/libsoup/libsoup-locale-pa: PV changed from "3.8.1" to "3.8.2"
packages/x86-64-v3-poky-linux/libsoup/libsoup-locale-pa: PKGV changed from 3.8.1 [default] to 3.8.2 [default]
packages/x86-64-v3-poky-linux/libsoup/libsoup-locale-pl: PV changed from "3.8.1" to "3.8.2"
packages/x86-64-v3-poky-linux/libsoup/libsoup-locale-pl: PKGV changed from 3.8.1 [default] to 3.8.2 [default]
packages/x86-64-v3-poky-linux/libsoup/libsoup-locale-pt-br: PV changed from "3.8.1" to "3.8.2"
packages/x86-64-v3-poky-linux/libsoup/libsoup-locale-pt-br: PKGV changed from 3.8.1 [default] to 3.8.2 [default]
packages/x86-64-v3-poky-linux/libsoup/libsoup-locale-pt: PV changed from "3.8.1" to "3.8.2"
packages/x86-64-v3-poky-linux/libsoup/libsoup-locale-pt: PKGV changed from 3.8.1 [default] to 3.8.2 [default]
packages/x86-64-v3-poky-linux/libsoup/libsoup-locale-ro: PV changed from "3.8.1" to "3.8.2"
packages/x86-64-v3-poky-linux/libsoup/libsoup-locale-ro: PKGV changed from 3.8.1 [default] to 3.8.2 [default]
packages/x86-64-v3-poky-linux/libsoup/libsoup-locale-ru: PV changed from "3.8.1" to "3.8.2"
packages/x86-64-v3-poky-linux/libsoup/libsoup-locale-ru: PKGV changed from 3.8.1 [default] to 3.8.2 [default]
packages/x86-64-v3-poky-linux/libsoup/libsoup-locale-sk: PV changed from "3.8.1" to "3.8.2"
packages/x86-64-v3-poky-linux/libsoup/libsoup-locale-sk: PKGV changed from 3.8.1 [default] to 3.8.2 [default]
packages/x86-64-v3-poky-linux/libsoup/libsoup-locale-sl: PV changed from "3.8.1" to "3.8.2"
packages/x86-64-v3-poky-linux/libsoup/libsoup-locale-sl: PKGV changed from 3.8.1 [default] to 3.8.2 [default]
packages/x86-64-v3-poky-linux/libsoup/libsoup-locale-sr+latin: PV changed from "3.8.1" to "3.8.2"
packages/x86-64-v3-poky-linux/libsoup/libsoup-locale-sr+latin: PKGV changed from 3.8.1 [default] to 3.8.2 [default]
packages/x86-64-v3-poky-linux/libsoup/libsoup-locale-sr: PV changed from "3.8.1" to "3.8.2"
packages/x86-64-v3-poky-linux/libsoup/libsoup-locale-sr: PKGV changed from 3.8.1 [default] to 3.8.2 [default]
packages/x86-64-v3-poky-linux/libsoup/libsoup-locale-sv: PV changed from "3.8.1" to "3.8.2"
packages/x86-64-v3-poky-linux/libsoup/libsoup-locale-sv: PKGV changed from 3.8.1 [default] to 3.8.2 [default]
packages/x86-64-v3-poky-linux/libsoup/libsoup-locale-ta: PV changed from "3.8.1" to "3.8.2"
packages/x86-64-v3-poky-linux/libsoup/libsoup-locale-ta: PKGV changed from 3.8.1 [default] to 3.8.2 [default]
packages/x86-64-v3-poky-linux/libsoup/libsoup-locale-te: PV changed from "3.8.1" to "3.8.2"
packages/x86-64-v3-poky-linux/libsoup/libsoup-locale-te: PKGV changed from 3.8.1 [default] to 3.8.2 [default]
packages/x86-64-v3-poky-linux/libsoup/libsoup-locale-tg: PV changed from "3.8.1" to "3.8.2"
packages/x86-64-v3-poky-linux/libsoup/libsoup-locale-tg: PKGV changed from 3.8.1 [default] to 3.8.2 [default]
packages/x86-64-v3-poky-linux/libsoup/libsoup-locale-th: PV changed from "3.8.1" to "3.8.2"
packages/x86-64-v3-poky-linux/libsoup/libsoup-locale-th: PKGV changed from 3.8.1 [default] to 3.8.2 [default]
packages/x86-64-v3-poky-linux/libsoup/libsoup-locale-tr: PV changed from "3.8.1" to "3.8.2"
packages/x86-64-v3-poky-linux/libsoup/libsoup-locale-tr: PKGV changed from 3.8.1 [default] to 3.8.2 [default]
packages/x86-64-v3-poky-linux/libsoup/libsoup-locale-ug: PV changed from "3.8.1" to "3.8.2"
packages/x86-64-v3-poky-linux/libsoup/libsoup-locale-ug: PKGV changed from 3.8.1 [default] to 3.8.2 [default]
packages/x86-64-v3-poky-linux/libsoup/libsoup-locale-uk: PV changed from "3.8.1" to "3.8.2"
packages/x86-64-v3-poky-linux/libsoup/libsoup-locale-uk: PKGV changed from 3.8.1 [default] to 3.8.2 [default]
packages/x86-64-v3-poky-linux/libsoup/libsoup-locale-uz+cyrillic: PV changed from "3.8.1" to "3.8.2"
packages/x86-64-v3-poky-linux/libsoup/libsoup-locale-uz+cyrillic: PKGV changed from 3.8.1 [default] to 3.8.2 [default]
packages/x86-64-v3-poky-linux/libsoup/libsoup-locale-uz: PV changed from "3.8.1" to "3.8.2"
packages/x86-64-v3-poky-linux/libsoup/libsoup-locale-uz: PKGV changed from 3.8.1 [default] to 3.8.2 [default]
packages/x86-64-v3-poky-linux/libsoup/libsoup-locale-vi: PV changed from "3.8.1" to "3.8.2"
packages/x86-64-v3-poky-linux/libsoup/libsoup-locale-vi: PKGV changed from 3.8.1 [default] to 3.8.2 [default]
packages/x86-64-v3-poky-linux/libsoup/libsoup-locale-zh-cn: PV changed from "3.8.1" to "3.8.2"
packages/x86-64-v3-poky-linux/libsoup/libsoup-locale-zh-cn: PKGV changed from 3.8.1 [default] to 3.8.2 [default]
packages/x86-64-v3-poky-linux/libsoup/libsoup-locale-zh-hk: PV changed from "3.8.1" to "3.8.2"
packages/x86-64-v3-poky-linux/libsoup/libsoup-locale-zh-hk: PKGV changed from 3.8.1 [default] to 3.8.2 [default]
packages/x86-64-v3-poky-linux/libsoup/libsoup-locale-zh-tw: PV changed from "3.8.1" to "3.8.2"
packages/x86-64-v3-poky-linux/libsoup/libsoup-locale-zh-tw: PKGV changed from 3.8.1 [default] to 3.8.2 [default]
packages/x86-64-v3-poky-linux/libsoup/libsoup-ptest: PKGSIZE changed from 3347169 to 3378123 (+1%)
packages/x86-64-v3-poky-linux/libsoup/libsoup-ptest: PV changed from "3.8.1" to "3.8.2"
packages/x86-64-v3-poky-linux/libsoup/libsoup-ptest: FILELIST: added "/usr/libexec/installed-tests/libsoup-3.0/digest-algorithms-test /usr/share/installed-tests/libsoup-3.0/digest-algorithms-test.test"
packages/x86-64-v3-poky-linux/libsoup/libsoup-ptest: PKGV changed from 3.8.1 [default] to 3.8.2 [default]
packages/x86-64-v3-poky-linux/libsoup/libsoup-src: PKGSIZE changed from 2869894 to 2899343 (+1%)
packages/x86-64-v3-poky-linux/libsoup/libsoup-src: PV changed from "3.8.1" to "3.8.2"
packages/x86-64-v3-poky-linux/libsoup/libsoup-src: FILELIST: directory renamed /usr/src/debug/libsoup/3.8.1/libsoup/auth -> /usr/src/debug/libsoup/3.8.2/libsoup/auth, directory renamed /usr/src/debug/libsoup/3.8.1/libsoup/content-sniffer -> /usr/src/debug/libsoup/3.8.2/libsoup/content-sniffer, directory renamed /usr/src/debug/libsoup/3.8.1/libsoup/server/http1 -> /usr/src/debug/libsoup/3.8.2/libsoup/server/http1, directory renamed /usr/src/debug/libsoup/3.8.1/libsoup/server/http2 -> /usr/src/debug/libsoup/3.8.2/libsoup/server/http2, directory renamed /usr/src/debug/libsoup/3.8.1/libsoup/http1 -> /usr/src/debug/libsoup/3.8.2/libsoup/http1, directory renamed /usr/src/debug/libsoup/3.8.1/libsoup -> /usr/src/debug/libsoup/3.8.2/libsoup, directory renamed /usr/src/debug/libsoup/3.8.1/libsoup/http2 -> /usr/src/debug/libsoup/3.8.2/libsoup/http2, directory renamed /usr/src/debug/libsoup/3.8.1/libsoup/content-decoder -> /usr/src/debug/libsoup/3.8.2/libsoup/content-decoder, directory renamed /
 usr/src/debug/libsoup/3.8.1/libsoup/websocket -> /usr/src/debug/libsoup/3.8.2/libsoup/websocket, directory renamed /usr/src/debug/libsoup/3.8.1/libsoup/cache -> /usr/src/debug/libsoup/3.8.2/libsoup/cache, directory renamed /usr/src/debug/libsoup/3.8.1/libsoup/server -> /usr/src/debug/libsoup/3.8.2/libsoup/server, directory renamed /usr/src/debug/libsoup/3.8.1/libsoup/hsts -> /usr/src/debug/libsoup/3.8.2/libsoup/hsts, directory renamed /usr/src/debug/libsoup/3.8.1/libsoup/cookies -> /usr/src/debug/libsoup/3.8.2/libsoup/cookies, removed "/usr/src/debug/libsoup/3.8.1/tests/server-auth-test.c /usr/src/debug/libsoup/3.8.1/tests/sniffing-test.c /usr/src/debug/libsoup/3.8.1/tests/samesite-test.c /usr/src/debug/libsoup/3.8.1/tests/multithread-test.c /usr/src/debug/libsoup/3.8.1/tests/unix-socket-test.c /usr/src/debug/libsoup/3.8.1/tests/chunk-io-test.c /usr/src/debug/libsoup/3.8.1/tests/server-mem-limit-test.c /usr/src/debug/libsoup/3.8.1/tests/cookies-test.c /usr/src/debug/libsoup/3.8.1/te
 sts/uri-parsing-test.c /usr/src/debug/libsoup/3.8.1/tests/websocket-test.c /usr/src/debug/libsoup/3.8.1/tests/date-test.c /usr/src/debug/libsoup/3.8.1/tests/misc-test.c /usr/src/debug/libsoup/3.8.1/tests/ntlm-test.c /usr/src/debug/libsoup/3.8.1/tests/hsts-test.c /usr/src/debug/libsoup/3.8.1/tests/streaming-test.c /usr/src/debug/libsoup/3.8.1/tests/ntlm-test-helper.c /usr/src/debug/libsoup/3.8.1/tests/http2-test.c /usr/src/debug/libsoup/3.8.1/tests/cache-test.c /usr/src/debug/libsoup/3.8.1/tests/forms-test.c /usr/src/debug/libsoup/3.8.1/tests/range-test.c /usr/src/debug/libsoup/3.8.1/tests/request-body-test.c /usr/src/debug/libsoup/3.8.1/tests/proxy-auth-cache-test.c /usr/src/debug/libsoup/3.8.1/tests/no-ssl-test.c /usr/src/debug/libsoup/3.8.1/tests/coding-test.c /usr/src/debug/libsoup/3.8.1/tests/test-utils.c /usr/src/debug/libsoup/3.8.1/tests/session-test.c /usr/src/debug/libsoup/3.8.1/tests/ws-test-helper.c /usr/src/debug/libsoup/3.8.1/tests/test-utils.h /usr/src/debug/libsoup/3.8
 .1/tests/digest-nonce-replay-test.c /usr/src/debug/libsoup/3.8.1/tests/continue-test.c /usr/src/debug/libsoup/3.8.1/tests/context-test.c /usr/src/debug/libsoup/3.8.1/tests/logger-test.c /usr/src/debug/libsoup/3.8.1/tests/header-parsing-test.c /usr/src/debug/libsoup/3.8.1/tests/server-test.c /usr/src/debug/libsoup/3.8.1/tests/hsts-db-test.c /usr/src/debug/libsoup/3.8.1/tests/timeout-test.c /usr/src/debug/libsoup/3.8.1/tests/ssl-test.c /usr/src/debug/libsoup/3.8.1/tests/tld-test.c /usr/src/debug/libsoup/3.8.1/tests/http2-body-stream-test.c /usr/src/debug/libsoup/3.8.1/tests/multipart-test.c /usr/src/debug/libsoup/3.8.1/tests/redirect-test.c", added "/usr/src/debug/libsoup/3.8.2/tests/server-auth-test.c /usr/src/debug/libsoup/3.8.2/tests/sniffing-test.c /usr/src/debug/libsoup/3.8.2/tests/samesite-test.c /usr/src/debug/libsoup/3.8.2/tests/multithread-test.c /usr/src/debug/libsoup/3.8.2/tests/unix-socket-test.c /usr/src/debug/libsoup/3.8.2/tests/chunk-io-test.c /usr/src/debug/libsoup/3.8
 .2/tests/server-mem-limit-test.c /usr/src/debug/libsoup/3.8.2/tests/cookies-test.c /usr/src/debug/libsoup/3.8.2/tests/uri-parsing-test.c /usr/src/debug/libsoup/3.8.2/tests/websocket-test.c /usr/src/debug/libsoup/3.8.2/tests/date-test.c /usr/src/debug/libsoup/3.8.2/tests/misc-test.c /usr/src/debug/libsoup/3.8.2/tests/ntlm-test.c /usr/src/debug/libsoup/3.8.2/tests/hsts-test.c /usr/src/debug/libsoup/3.8.2/tests/streaming-test.c /usr/src/debug/libsoup/3.8.2/tests/ntlm-test-helper.c /usr/src/debug/libsoup/3.8.2/tests/http2-test.c /usr/src/debug/libsoup/3.8.2/tests/cache-test.c /usr/src/debug/libsoup/3.8.2/tests/forms-test.c /usr/src/debug/libsoup/3.8.2/tests/range-test.c /usr/src/debug/libsoup/3.8.2/tests/request-body-test.c /usr/src/debug/libsoup/3.8.2/tests/digest-algorithms-test.c /usr/src/debug/libsoup/3.8.2/tests/proxy-auth-cache-test.c /usr/src/debug/libsoup/3.8.2/tests/no-ssl-test.c /usr/src/debug/libsoup/3.8.2/tests/coding-test.c /usr/src/debug/libsoup/3.8.2/tests/test-utils.c /u
 sr/src/debug/libsoup/3.8.2/tests/session-test.c /usr/src/debug/libsoup/3.8.2/tests/ws-test-helper.c /usr/src/debug/libsoup/3.8.2/tests/test-utils.h /usr/src/debug/libsoup/3.8.2/tests/digest-nonce-replay-test.c /usr/src/debug/libsoup/3.8.2/tests/continue-test.c /usr/src/debug/libsoup/3.8.2/tests/context-test.c /usr/src/debug/libsoup/3.8.2/tests/logger-test.c /usr/src/debug/libsoup/3.8.2/tests/header-parsing-test.c /usr/src/debug/libsoup/3.8.2/tests/server-test.c /usr/src/debug/libsoup/3.8.2/tests/hsts-db-test.c /usr/src/debug/libsoup/3.8.2/tests/timeout-test.c /usr/src/debug/libsoup/3.8.2/tests/ssl-test.c /usr/src/debug/libsoup/3.8.2/tests/tld-test.c /usr/src/debug/libsoup/3.8.2/tests/http2-body-stream-test.c /usr/src/debug/libsoup/3.8.2/tests/multipart-test.c /usr/src/debug/libsoup/3.8.2/tests/redirect-test.c"
packages/x86-64-v3-poky-linux/libsoup/libsoup-src: PKGV changed from 3.8.1 [default] to 3.8.2 [default]
packages/x86-64-v3-poky-linux/libsoup/libsoup-staticdev: PV changed from "3.8.1" to "3.8.2"
packages/x86-64-v3-poky-linux/libsoup/libsoup-staticdev: PKGV changed from 3.8.1 [default] to 3.8.2 [default]
packages/x86-64-v3-poky-linux/libsoup/libsoup: PV changed from "3.8.1" to "3.8.2"
packages/x86-64-v3-poky-linux/libsoup/libsoup: FILELIST: removed "/usr/lib/libsoup-3.0.so.0.8.1", added "/usr/lib/libsoup-3.0.so.0.8.2"
packages/x86-64-v3-poky-linux/libsoup/libsoup: PKGV changed from 3.8.1 [default] to 3.8.2 [default]
Changes to packages/x86-64-v3-poky-linux/libsoup (sysroot):
  /usr/lib/libsoup-3.0.so.0 changed symlink target from libsoup-3.0.so.0.8.1 to libsoup-3.0.so.0.8.2
  /usr/lib/libsoup-3.0.so.0.8.1 moved to /usr/lib/libsoup-3.0.so.0.8.2

--===============1555452883009332226==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment; filename="libsoup-changelog.txt"

Changes in libsoup from 3.8.1 to 3.8.2:

--===============1555452883009332226==
Content-Type: application/octet-stream
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: attachment;
 filename="0001-libsoup-upgrade-3.8.1-3.8.2.patch"

RnJvbSAwNDVhZmVmYzYzOWU3NzdmYjk0YTBkMjRhZjJlOTVlYWQxYmFlNWU0IE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBVcGdyYWRlIEhlbHBlciA8YXVoQHlvY3RvcHJvamVjdC5vcmc+
CkRhdGU6IE1vbiwgMTQgRGVjIDIwMjYgMDU6MjA6MTYgKzAwMDAKU3ViamVjdDogW1BBVENIXSBs
aWJzb3VwOiB1cGdyYWRlIDMuOC4xIC0+IDMuOC4yCgpDaGFuZ2VzIGluIGxpYnNvdXAgZnJvbSAz
LjguMSB0byAzLjguMjoKLS0tCiAuLi5jY2VwdC1wYXJ0aWFsLWlucHV0LXdoZW4tdGhlLWNsaWVu
dC0ucGF0Y2ggfCAxMTIgLS0tLS0tLS0tLS0tLS0tLS0tCiAuLi4ve2xpYnNvdXBfMy44LjEuYmIg
PT4gbGlic291cF8zLjguMi5iYn0gICAgfCAgIDYgKy0KIDIgZmlsZXMgY2hhbmdlZCwgMiBpbnNl
cnRpb25zKCspLCAxMTYgZGVsZXRpb25zKC0pCiBkZWxldGUgbW9kZSAxMDA2NDQgbWV0YS9yZWNp
cGVzLXN1cHBvcnQvbGlic291cC9saWJzb3VwLzAwMDEtdGVzdHMtc3NsLXRlc3QtQWNjZXB0LXBh
cnRpYWwtaW5wdXQtd2hlbi10aGUtY2xpZW50LS5wYXRjaAogcmVuYW1lIG1ldGEvcmVjaXBlcy1z
dXBwb3J0L2xpYnNvdXAve2xpYnNvdXBfMy44LjEuYmIgPT4gbGlic291cF8zLjguMi5iYn0gKDk0
JSkKCmRpZmYgLS1naXQgYS9tZXRhL3JlY2lwZXMtc3VwcG9ydC9saWJzb3VwL2xpYnNvdXAvMDAw
MS10ZXN0cy1zc2wtdGVzdC1BY2NlcHQtcGFydGlhbC1pbnB1dC13aGVuLXRoZS1jbGllbnQtLnBh
dGNoIGIvbWV0YS9yZWNpcGVzLXN1cHBvcnQvbGlic291cC9saWJzb3VwLzAwMDEtdGVzdHMtc3Ns
LXRlc3QtQWNjZXB0LXBhcnRpYWwtaW5wdXQtd2hlbi10aGUtY2xpZW50LS5wYXRjaApkZWxldGVk
IGZpbGUgbW9kZSAxMDA2NDQKaW5kZXggMDA4NjljZTg0Mi4uMDAwMDAwMDAwMAotLS0gYS9tZXRh
L3JlY2lwZXMtc3VwcG9ydC9saWJzb3VwL2xpYnNvdXAvMDAwMS10ZXN0cy1zc2wtdGVzdC1BY2Nl
cHQtcGFydGlhbC1pbnB1dC13aGVuLXRoZS1jbGllbnQtLnBhdGNoCisrKyAvZGV2L251bGwKQEAg
LTEsMTEyICswLDAgQEAKLUZyb20gMmQ0M2ZiMDA0OTMxM2JkYjIwMjU2MjUxOTYwNDBhNjVkODU4
M2RjNSBNb24gU2VwIDE3IDAwOjAwOjAwIDIwMDEKLUZyb206IEtoZW0gUmFqIDxraGVtLnJhakBv
c3MucXVhbGNvbW0uY29tPgotRGF0ZTogTW9uLCA5IE5vdiAyMDI2IDAxOjUzOjM1IC0wODAwCi1T
dWJqZWN0OiBbUEFUQ0hdIHRlc3RzOiBzc2wtdGVzdDogQWNjZXB0IHBhcnRpYWwgaW5wdXQgd2hl
biB0aGUgY2xpZW50Ci0gY2VydGlmaWNhdGUgaXMgcmVqZWN0ZWQKLQotV2l0aCBUTFMgMS4zIHRo
ZSBjbGllbnQgZmluaXNoZXMgdGhlIGhhbmRzaGFrZSBiZWZvcmUgdGhlIHNlcnZlciBjaGVja3MK
LXRoZSBjbGllbnQgY2VydGlmaWNhdGUuIFdoZW4gdGhlIHNlcnZlciByZWplY3RzIGl0LCBpdCBz
ZW5kcyBhbiBhbGVydAotYW5kIGNsb3NlcyB0aGUgY29ubmVjdGlvbiwgYW5kIGRlcGVuZGluZyBv
biB0aW1pbmcgdGhlIGNsaWVudCByZXBvcnRzCi1laXRoZXIgdGhlIGNlcnRpZmljYXRlIGVycm9y
LCBhIGNsb3NlZCBjb25uZWN0aW9uLCBvciwgaWYgaXQgd2FzCi1hbHJlYWR5IHJlYWRpbmcgdGhl
IHJlc3BvbnNlLCBHX0lPX0VSUk9SX1BBUlRJQUxfSU5QVVQ6Ci0KLSAgRVJST1I6Li4vdGVzdHMv
c3NsLXRlc3QuYzo0Mzc6ZG9fdGxzX2ludGVyYWN0aW9uX21zZ190ZXN0OiBhc3NlcnRpb24KLSAg
ZmFpbGVkIChlcnJvciA9PSAoZy10bHMtZXJyb3ItcXVhcmssIDUpKTogQ29ubmVjdGlvbiB0ZXJt
aW5hdGVkCi0gIHVuZXhwZWN0ZWRseSAoZy1pby1lcnJvci1xdWFyaywgMzQpCi0KLVRoZSB0ZXN0
cyBhbHJlYWR5IHRvbGVyYXRlIEdfSU9fRVJST1JfQ09OTkVDVElPTl9DTE9TRUQgZm9yIHRoaXMg
cmFjZTsKLWFjY2VwdCBHX0lPX0VSUk9SX1BBUlRJQUxfSU5QVVQgYXMgd2VsbC4gU2VlbiB3aXRo
IHRoZSBvcGVuc3NsIGJhY2tlbmQKLW9uIGEgbG9hZGVkIHFlbXV4ODYtNjQgaW4gOSBvZiA1MCBy
dW5zLgotCi1VcHN0cmVhbS1TdGF0dXM6IFN1Ym1pdHRlZCBbaHR0cHM6Ly9naXRsYWIuZ25vbWUu
b3JnL0dOT01FL2xpYnNvdXAvLS9tZXJnZV9yZXF1ZXN0cy81ODZdCi0KLVNpZ25lZC1vZmYtYnk6
IEtoZW0gUmFqIDxraGVtLnJhakBvc3MucXVhbGNvbW0uY29tPgotLS0tCi0gdGVzdHMvc3NsLXRl
c3QuYyB8IDI1ICsrKysrKysrKysrKysrKysrKy0tLS0tLS0KLSAxIGZpbGUgY2hhbmdlZCwgMTgg
aW5zZXJ0aW9ucygrKSwgNyBkZWxldGlvbnMoLSkKLQotZGlmZiAtLWdpdCBhL3Rlc3RzL3NzbC10
ZXN0LmMgYi90ZXN0cy9zc2wtdGVzdC5jCi1pbmRleCBmMzFiYzcyLi5lNjdkNTcxIDEwMDY0NAot
LS0tIGEvdGVzdHMvc3NsLXRlc3QuYwotKysrIGIvdGVzdHMvc3NsLXRlc3QuYwotQEAgLTI5LDYg
KzI5LDE3IEBAIHN0YXRpYyBjb25zdCBTdHJpY3RuZXNzVGVzdCBzdHJpY3RuZXNzX3Rlc3RzW10g
PSB7Ci0gCSAgRkFMU0UsIEZBTFNFLCBTT1VQX1NUQVRVU19PSyB9LAotIH07Ci0KLSsvKiBXaGVu
IHRoZSBzZXJ2ZXIgcmVqZWN0cyB0aGUgY2xpZW50IGNlcnRpZmljYXRlLCBpdCBjYW4gY2xvc2Ug
dGhlCi0rICogY29ubmVjdGlvbiBiZWZvcmUgdGhlIGNsaWVudCBoYXMgcmVhZCB0aGUgYWxlcnQu
IFRoZSBjbGllbnQgdGhlbiBzZWVzCi0rICogYSBjbG9zZWQgY29ubmVjdGlvbiwgb3IgcGFydGlh
bCBpbnB1dCBpZiBpdCB3YXMgcmVhZGluZyB0aGUgcmVzcG9uc2UuCi0rICovCi0rc3RhdGljIGdi
b29sZWFuCi0rY29ubmVjdGlvbl9jbG9zZWRfYnlfcGVlciAoY29uc3QgR0Vycm9yICplcnJvcikK
LSt7Ci0rICAgICAgICByZXR1cm4gZ19lcnJvcl9tYXRjaGVzIChlcnJvciwgR19JT19FUlJPUiwg
R19JT19FUlJPUl9DT05ORUNUSU9OX0NMT1NFRCkgfHwKLSsgICAgICAgICAgICAgICBnX2Vycm9y
X21hdGNoZXMgKGVycm9yLCBHX0lPX0VSUk9SLCBHX0lPX0VSUk9SX1BBUlRJQUxfSU5QVVQpOwot
K30KLSsKLSBzdGF0aWMgZ2Jvb2xlYW4KLSBhY2NlcHRfY2VydGlmaWNhdGUgKFNvdXBNZXNzYWdl
ICptc2csCi0gCQkgICAgR1Rsc0NlcnRpZmljYXRlICpjZXJ0aWZpY2F0ZSwKLUBAIC0xODUsNyAr
MTk2LDcgQEAgZG9fdGxzX2ludGVyYWN0aW9uX3Rlc3QgKGdjb25zdHBvaW50ZXIgZGF0YSkKLSAJ
LyogU29tZXRpbWVzIGdsaWItbmV0d29ya2luZyBmYWlscyB0byByZXBvcnQgdGhlIGVycm9yIGFz
IGNlcnRpZmljYXRlIHJlcXVpcmVkCi0gCSAqIGFuZCB3ZSBlbmQgdXAgd2l0aCBjb25uZWN0aW9u
IHJlc2V0IGJ5IHBlZXIgYmVjYXVzZSB0aGUgc2VydmVyIGNsb3NlcyB0aGUgY29ubmVjdGlvbgot
IAkgKi8KLS0JaWYgKCFnX2Vycm9yX21hdGNoZXMgKGVycm9yLCBHX0lPX0VSUk9SLCBHX0lPX0VS
Uk9SX0NPTk5FQ1RJT05fQ0xPU0VEKSkKLSsJaWYgKCFjb25uZWN0aW9uX2Nsb3NlZF9ieV9wZWVy
IChlcnJvcikpCi0gCQlnX2Fzc2VydF9lcnJvciAoZXJyb3IsIEdfVExTX0VSUk9SLCBHX1RMU19F
UlJPUl9DRVJUSUZJQ0FURV9SRVFVSVJFRCk7Ci0gCWdfY2xlYXJfZXJyb3IgKCZlcnJvcik7Ci0g
CWdfYnl0ZXNfdW5yZWYgKGJvZHkpOwotQEAgLTMzMSw3ICszNDIsNyBAQCBkb190bHNfaW50ZXJh
Y3Rpb25fbXNnX3Rlc3QgKGdjb25zdHBvaW50ZXIgZGF0YSkKLSAgICAgICAgIC8qIE5vdCBoYW5k
bGluZyByZXF1ZXN0LWNlcnRpZmljYXRlIHNpZ25hbCAqLwotICAgICAgICAgbXNnID0gc291cF9t
ZXNzYWdlX25ld19mcm9tX3VyaSAoIkdFVCIsIHVyaSk7Ci0gICAgICAgICBib2R5ID0gc291cF90
ZXN0X3Nlc3Npb25fYXN5bmNfc2VuZCAoc2Vzc2lvbiwgbXNnLCBOVUxMLCAmZXJyb3IpOwotLSAg
ICAgICAgaWYgKCFnX2Vycm9yX21hdGNoZXMgKGVycm9yLCBHX0lPX0VSUk9SLCBHX0lPX0VSUk9S
X0NPTk5FQ1RJT05fQ0xPU0VEKSkKLSsgICAgICAgIGlmICghY29ubmVjdGlvbl9jbG9zZWRfYnlf
cGVlciAoZXJyb3IpKQotICAgICAgICAgICAgICAgICBnX2Fzc2VydF9lcnJvciAoZXJyb3IsIEdf
VExTX0VSUk9SLCBHX1RMU19FUlJPUl9DRVJUSUZJQ0FURV9SRVFVSVJFRCk7Ci0gICAgICAgICBn
X2NsZWFyX2Vycm9yICgmZXJyb3IpOwotICAgICAgICAgZ19ieXRlc191bnJlZiAoYm9keSk7Ci1A
QCAtMzY0LDcgKzM3NSw3IEBAIGRvX3Rsc19pbnRlcmFjdGlvbl9tc2dfdGVzdCAoZ2NvbnN0cG9p
bnRlciBkYXRhKQotICAgICAgICAgbXNnID0gc291cF9tZXNzYWdlX25ld19mcm9tX3VyaSAoIkdF
VCIsIHVyaSk7Ci0gICAgICAgICBzb3VwX21lc3NhZ2VfYWRkX2ZsYWdzIChtc2csIFNPVVBfTUVT
U0FHRV9ORVdfQ09OTkVDVElPTik7Ci0gICAgICAgICBib2R5ID0gc291cF90ZXN0X3Nlc3Npb25f
YXN5bmNfc2VuZCAoc2Vzc2lvbiwgbXNnLCBOVUxMLCAmZXJyb3IpOwotLSAgICAgICAgaWYgKCFn
X2Vycm9yX21hdGNoZXMgKGVycm9yLCBHX0lPX0VSUk9SLCBHX0lPX0VSUk9SX0NPTk5FQ1RJT05f
Q0xPU0VEKSkKLSsgICAgICAgIGlmICghY29ubmVjdGlvbl9jbG9zZWRfYnlfcGVlciAoZXJyb3Ip
KQotICAgICAgICAgICAgICAgICBnX2Fzc2VydF9lcnJvciAoZXJyb3IsIEdfVExTX0VSUk9SLCBH
X1RMU19FUlJPUl9DRVJUSUZJQ0FURV9SRVFVSVJFRCk7Ci0gICAgICAgICBnX2NsZWFyX2Vycm9y
ICgmZXJyb3IpOwotICAgICAgICAgZ19ieXRlc191bnJlZiAoYm9keSk7Ci1AQCAtMzgzLDcgKzM5
NCw3IEBAIGRvX3Rsc19pbnRlcmFjdGlvbl9tc2dfdGVzdCAoZ2NvbnN0cG9pbnRlciBkYXRhKQot
ICAgICAgICAgICAgICAgICAgICAgICAgICAgR19DQUxMQkFDSyAocmVxdWVzdF9jZXJ0aWZpY2F0
ZV9jYiksCi0gICAgICAgICAgICAgICAgICAgICAgICAgICB3cm9uZ19jZXJ0aWZpY2F0ZSk7Ci0g
ICAgICAgICBib2R5ID0gc291cF90ZXN0X3Nlc3Npb25fYXN5bmNfc2VuZCAoc2Vzc2lvbiwgbXNn
LCBOVUxMLCAmZXJyb3IpOwotLSAgICAgICAgaWYgKCFnX2Vycm9yX21hdGNoZXMgKGVycm9yLCBH
X0lPX0VSUk9SLCBHX0lPX0VSUk9SX0NPTk5FQ1RJT05fQ0xPU0VEKSkKLSsgICAgICAgIGlmICgh
Y29ubmVjdGlvbl9jbG9zZWRfYnlfcGVlciAoZXJyb3IpKQotICAgICAgICAgICAgICAgICBnX2Fz
c2VydF9lcnJvciAoZXJyb3IsIEdfVExTX0VSUk9SLCBHX1RMU19FUlJPUl9DRVJUSUZJQ0FURV9S
RVFVSVJFRCk7Ci0gICAgICAgICBnX2Fzc2VydF9udWxsIChib2R5KTsKLSAgICAgICAgIGdfY2xl
YXJfZXJyb3IgKCZlcnJvcik7Ci1AQCAtMzk2LDcgKzQwNyw3IEBAIGRvX3Rsc19pbnRlcmFjdGlv
bl9tc2dfdGVzdCAoZ2NvbnN0cG9pbnRlciBkYXRhKQotICAgICAgICAgICAgICAgICAgICAgICAg
ICAgR19DQUxMQkFDSyAocmVxdWVzdF9jZXJ0aWZpY2F0ZV9jYiksCi0gICAgICAgICAgICAgICAg
ICAgICAgICAgICBOVUxMKTsKLSAgICAgICAgIGJvZHkgPSBzb3VwX3Rlc3Rfc2Vzc2lvbl9hc3lu
Y19zZW5kIChzZXNzaW9uLCBtc2csIE5VTEwsICZlcnJvcik7Ci0tICAgICAgICBpZiAoIWdfZXJy
b3JfbWF0Y2hlcyAoZXJyb3IsIEdfSU9fRVJST1IsIEdfSU9fRVJST1JfQ09OTkVDVElPTl9DTE9T
RUQpKQotKyAgICAgICAgaWYgKCFjb25uZWN0aW9uX2Nsb3NlZF9ieV9wZWVyIChlcnJvcikpCi0g
ICAgICAgICAgICAgICAgIGdfYXNzZXJ0X2Vycm9yIChlcnJvciwgR19UTFNfRVJST1IsIEdfVExT
X0VSUk9SX0NFUlRJRklDQVRFX1JFUVVJUkVEKTsKLSAgICAgICAgIGdfY2xlYXJfZXJyb3IgKCZl
cnJvcik7Ci0gICAgICAgICBnX2J5dGVzX3VucmVmIChib2R5KTsKLUBAIC00MzMsNyArNDQ0LDcg
QEAgZG9fdGxzX2ludGVyYWN0aW9uX21zZ190ZXN0IChnY29uc3Rwb2ludGVyIGRhdGEpCi0gICAg
ICAgICAgICAgICAgICAgICAgICAgICBHX0NBTExCQUNLIChyZXF1ZXN0X2NlcnRpZmljYXRlX2Fz
eW5jX2NiKSwKLSAgICAgICAgICAgICAgICAgICAgICAgICAgIHdyb25nX2NlcnRpZmljYXRlKTsK
LSAgICAgICAgIGJvZHkgPSBzb3VwX3Rlc3Rfc2Vzc2lvbl9hc3luY19zZW5kIChzZXNzaW9uLCBt
c2csIE5VTEwsICZlcnJvcik7Ci0tICAgICAgICBpZiAoIWdfZXJyb3JfbWF0Y2hlcyAoZXJyb3Is
IEdfSU9fRVJST1IsIEdfSU9fRVJST1JfQ09OTkVDVElPTl9DTE9TRUQpKQotKyAgICAgICAgaWYg
KCFjb25uZWN0aW9uX2Nsb3NlZF9ieV9wZWVyIChlcnJvcikpCi0gICAgICAgICAgICAgICAgIGdf
YXNzZXJ0X2Vycm9yIChlcnJvciwgR19UTFNfRVJST1IsIEdfVExTX0VSUk9SX0NFUlRJRklDQVRF
X1JFUVVJUkVEKTsKLSAgICAgICAgIGdfYXNzZXJ0X251bGwgKGJvZHkpOwotICAgICAgICAgZ19j
bGVhcl9lcnJvciAoJmVycm9yKTsKLUBAIC00NDYsNyArNDU3LDcgQEAgZG9fdGxzX2ludGVyYWN0
aW9uX21zZ190ZXN0IChnY29uc3Rwb2ludGVyIGRhdGEpCi0gICAgICAgICAgICAgICAgICAgICAg
ICAgICBHX0NBTExCQUNLIChyZXF1ZXN0X2NlcnRpZmljYXRlX2FzeW5jX2NiKSwKLSAgICAgICAg
ICAgICAgICAgICAgICAgICAgIE5VTEwpOwotICAgICAgICAgYm9keSA9IHNvdXBfdGVzdF9zZXNz
aW9uX2FzeW5jX3NlbmQgKHNlc3Npb24sIG1zZywgTlVMTCwgJmVycm9yKTsKLS0gICAgICAgIGlm
ICghZ19lcnJvcl9tYXRjaGVzIChlcnJvciwgR19JT19FUlJPUiwgR19JT19FUlJPUl9DT05ORUNU
SU9OX0NMT1NFRCkpCi0rICAgICAgICBpZiAoIWNvbm5lY3Rpb25fY2xvc2VkX2J5X3BlZXIgKGVy
cm9yKSkKLSAgICAgICAgICAgICAgICAgZ19hc3NlcnRfZXJyb3IgKGVycm9yLCBHX1RMU19FUlJP
UiwgR19UTFNfRVJST1JfQ0VSVElGSUNBVEVfUkVRVUlSRUQpOwotICAgICAgICAgZ19hc3NlcnRf
bnVsbCAoYm9keSk7Ci0gICAgICAgICBnX2NsZWFyX2Vycm9yICgmZXJyb3IpOwpkaWZmIC0tZ2l0
IGEvbWV0YS9yZWNpcGVzLXN1cHBvcnQvbGlic291cC9saWJzb3VwXzMuOC4xLmJiIGIvbWV0YS9y
ZWNpcGVzLXN1cHBvcnQvbGlic291cC9saWJzb3VwXzMuOC4yLmJiCnNpbWlsYXJpdHkgaW5kZXgg
OTQlCnJlbmFtZSBmcm9tIG1ldGEvcmVjaXBlcy1zdXBwb3J0L2xpYnNvdXAvbGlic291cF8zLjgu
MS5iYgpyZW5hbWUgdG8gbWV0YS9yZWNpcGVzLXN1cHBvcnQvbGlic291cC9saWJzb3VwXzMuOC4y
LmJiCmluZGV4IDA3M2E3NmJkN2MuLmM3OWQ5ZTU0M2QgMTAwNjQ0Ci0tLSBhL21ldGEvcmVjaXBl
cy1zdXBwb3J0L2xpYnNvdXAvbGlic291cF8zLjguMS5iYgorKysgYi9tZXRhL3JlY2lwZXMtc3Vw
cG9ydC9saWJzb3VwL2xpYnNvdXBfMy44LjIuYmIKQEAgLTExLDExICsxMSw5IEBAIERFUEVORFMg
PSAiZ2xpYi0yLjAgZ2xpYi0yLjAtbmF0aXZlIGxpYnhtbDIgc3FsaXRlMyBsaWJwc2wgbmdodHRw
MiIKIAogaW5oZXJpdCBnZXR0ZXh0IGdub21lYmFzZSB1cHN0cmVhbS12ZXJzaW9uLWlzLWV2ZW4g
Z29iamVjdC1pbnRyb3NwZWN0aW9uIGdpLWRvY2dlbiB2YWxhIHB0ZXN0LWdub21lCiAKLVNSQ19V
UklbYXJjaGl2ZS5zaGEyNTZzdW1dID0gIjUwMTNkY2VmOTEzNmY2Zjg2MWU2NTI5ZmNhNTc4YWY1
MGMxZjUyYTM5MjE5MDI3ZmI1YWZmNjUyZDEzNzFhMDQiCitTUkNfVVJJW2FyY2hpdmUuc2hhMjU2
c3VtXSA9ICI5ZTE1NjMzNTY2YmYyNjJmMDUyYTdjZDViODczNTM4ZGY4MzQ3N2I5NjZhYzVjN2Nh
OTcwNWIyZDBiYWQ5NTcwIgogCi1TUkNfVVJJICs9ICJmaWxlOi8vcnVuLXB0ZXN0IFwKLSAgICAg
ICAgICAgIGZpbGU6Ly8wMDAxLXRlc3RzLXNzbC10ZXN0LUFjY2VwdC1wYXJ0aWFsLWlucHV0LXdo
ZW4tdGhlLWNsaWVudC0ucGF0Y2ggXAotICAgICAgICAgICAgIgorU1JDX1VSSSArPSAiIGZpbGU6
Ly9ydW4tcHRlc3QiCiAKIFBST1ZJREVTID0gImxpYnNvdXAtMy4wIgogCi0tIAoyLjQ3LjEKCg==

--===============1555452883009332226==--
