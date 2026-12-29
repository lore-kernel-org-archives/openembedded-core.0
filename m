Received: from mail-pg1-f169.google.com (mail-pg1-f169.google.com [209.85.215.169])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.859.1798506528554927626
 for <openembedded-core@lists.openembedded.org>;
 Mon, 28 Dec 2026 17:08:48 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=PwaK/K54;
 spf=pass (domain: konsulko.com, ip: 209.85.215.169, mailfrom: tim.orling@konsulko.com)
Received: by mail-pg1-f169.google.com with SMTP id 41be03b00d2f7-cc751eddf25so4133898a12.3
        for <openembedded-core@lists.openembedded.org>; Mon, 28 Dec 2026 17:08:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1798506528; x=1799111328; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=03sq9dN3R25agQFNNsQOMPYBbZfvBikG6tj6JVCnDX4=;
        b=PwaK/K54J0j4ewEEP6vLHt+3Hqv/iMivFl46vrW3mvHnNuVMo5fJxmbLVgh67UIlsv
         By6hWqTIh4PLT5o5Prwmp74fyu77Z06FZNgIUHTSwNIOf4i1SgYzaa1P79QqVCJ3KLLe
         QWn3RLw2JOf3E0gBWZHE5uaPLMMvLY5rKO6SQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798506528; x=1799111328;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=03sq9dN3R25agQFNNsQOMPYBbZfvBikG6tj6JVCnDX4=;
        b=zG/yt2DACnnVUaWz4e9Yo+6Qyt4l73ALSLOjs+TMRjrvcODF31bmFYLcNIvMNCCQNl
         brnxH3u2/bfshez6WNvuCZFZQWnED0Nr7irDbRhAPKdD48kNjsTyR7OsZg6GSmajUwX1
         fDHeFqTQSDhUqdIT0KTYjyPzo/JRM9LaBvjE3MdISCPffwpv/3MgTYY5bpm7Eu3h84XW
         y8DvlTyL8iQLC4yiNRGJmBZ/h1hteIP9fNas5HdZWxEo6j/o10vAzGsHGtKHqO+CBemt
         Jdmnv8m47faQLjPIYNblJ1G1aD0Zukj9jwesAHS506wawXmZDu+ZddGzV5uFqJWg/znA
         RAvw==
X-Gm-Message-State: AB4q+uF1pn0Mml2DQ9etWmT0dPxkRjNrQnHKwbkm0fm8Q0VI2vcWDmcj
	Re9JbpghYMHuXGXO6N9WccRMEiB9ba66NrAA6iCUBLXHbG1w3F+Tk7vO7FI/0NGrQVQFOxOuXZ6
	Ngof+
X-Gm-Gg: AZFdTZe9NcCdTvhveb7M6mltCJYK0PvqMuj6NTDyZpyAayde9P68npKuNYHRAq6v2d+
	1erUB6HLBd11hhPRG3Yn5zxKXuLGNgbxJvghP8xj4OXJft9nDXQnBxf7ApvKL8wETzqFVGrP9/D
	SAcB6eUyUlY4HnumravcOcKwZ6A0dTETKZrd/4M8xFP3T7YAvtFv51x2+gk2QDb1pRX3t1OO+fH
	jy4pdNV07wXr6MxnX5b9+ogATbEBZWIdCZWeNEgrFJcoOQflySx7qDvW3nvdIuzGwDWZwU7+Ta0
	eWMSv/mt3TMhmjN6wOXtpay6XwcCR5UQUDo1jbZGCPaId55Ud5wZw/taXDawSrOWiprRKai08bW
	4LgRdEDhSMW3/0yoQJAhxpThDAj+n5cgTAhOsGLt/HgWix8993jHWMrFNoNzbFgR6ujpuPvtd0O
	MEi8h/Y/1r4nXkoiswbeaZ8oG4bGpw1paKsMDgCiAJrD4t1Fo7Xz8kTJE9uFy5y9fJnN6d8N6Ao
	FG69OlJiG7Ua+R9gWiyG3qMeDbaP7gEstezxVNtytNwEeJaFbNTMEtRSfMym3Z9YAJMtTQjsnDD
	9gOF/KyaT562BpSne2tx4JfAyD8rTACZ5pFzh5dVUs79bNEGCIgcudeP9A4xeBYdnxeG7n9MieO
	i2W5nmy9aFz6BHxr9esfz88ZPx+wJqJPzKlrO
X-Received: by 2002:a17:90b:56cc:b0:3bc:1b14:2abc with SMTP id 98e67ed59e1d1-3bc1b142d0bmr11264351a91.25.1798506527873;
        Mon, 28 Dec 2026 17:08:47 -0800 (PST)
Return-Path: <tim.orling@konsulko.com>
Received: from localhost ([2606:c800:6024:2000:8aa:ec1c:f08:6f97])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6df083f4sm25224408a91.0.2026.12.28.17.08.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 17:08:47 -0800 (PST)
From: Tim Orling <tim.orling@konsulko.com>
To: openembedded-core@lists.openembedded.org
Cc: Tim Orling <tim.orling@konsulko.com>
Subject: [PATCH 7/7] python3: fix CVE-2026-19552
Date: Mon, 28 Dec 2026 17:08:15 -0800
Message-ID: <20261229010820.1002351-7-tim.orling@konsulko.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261229010820.1002351-1-tim.orling@konsulko.com>
References: <20261229010820.1002351-1-tim.orling@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 29 Dec 2026 01:08:49 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253773
Content-Type: text/plain; charset="utf-8"

ssl.get_server_certificate() did not check the certificate hostname when
ca_certs was given. Backport the fix from the 3.15 branch, it will be in
3.15.4.

Tested on qemuarm64 with the get_server_certificate tests in test_ssl,
including the new hostname test. Build tested on qemux86-64.

AI-Generated: Uses Claude Code (Claude Opus 5.6)
Signed-off-by: Tim Orling <tim.orling@konsulko.com>
---
 .../python/python3/CVE-2026-19552.patch       | 109 ++++++++++++++++++
 .../recipes-devtools/python/python3_3.15.3.bb |   1 +
 2 files changed, 110 insertions(+)
 create mode 100644 meta/recipes-devtools/python/python3/CVE-2026-19552.patch

diff --git a/meta/recipes-devtools/python/python3/CVE-2026-19552.patch b/meta/recipes-devtools/python/python3/CVE-2026-19552.patch
new file mode 100644
index 0000000000..a1925495f9
--- /dev/null
+++ b/meta/recipes-devtools/python/python3/CVE-2026-19552.patch
@@ -0,0 +1,109 @@
+From 5ae6ca4a8d4e44c6b82c95d559e80c3b52f939b6 Mon Sep 17 00:00:00 2001
+From: "Miss Islington (bot)"
+ <31488909+miss-islington@users.noreply.github.com>
+Date: Thu, 17 Dec 2026 02:19:20 -0800
+Subject: [PATCH] [3.15] gh-161503: Check hostname in
+ `ssl.get_server_certificate` with custom `ca_certs` (GH-161507) (#161574)
+
+gh-161503: Check hostname in `ssl.get_server_certificate` with custom `ca_certs` (GH-161507)
+(cherry picked from commit 8dde46eaa6baf5f027a7234845b20d50b509624e)
+
+Co-authored-by: Brett Smith <brett.smith@python.org>
+
+CVE: CVE-2026-19552
+Upstream-Status: Backport [https://github.com/python/cpython/commit/5ae6ca4a8d4e44c6b82c95d559e80c3b52f939b6]
+Signed-off-by: Tim Orling <tim.orling@konsulko.com>
+---
+ Doc/library/ssl.rst                                       | 8 +++++++-
+ Lib/ssl.py                                                | 4 +++-
+ Lib/test/test_ssl.py                                      | 8 ++++++--
+ .../2026-11-06-16-22-47.gh-issue-161503.FkIl87.rst        | 4 ++++
+ 4 files changed, 20 insertions(+), 4 deletions(-)
+ create mode 100644 Misc/NEWS.d/next/Security/2026-11-06-16-22-47.gh-issue-161503.FkIl87.rst
+
+diff --git a/Doc/library/ssl.rst b/Doc/library/ssl.rst
+index c4197a85baf8ab2..91f8240401349ea 100644
+--- a/Doc/library/ssl.rst
++++ b/Doc/library/ssl.rst
+@@ -411,7 +411,8 @@ Certificate handling
+    same format as used for the *cafile* parameter in
+    :meth:`SSLContext.load_verify_locations`.  The call will attempt to validate the
+    server certificate against that set of root certificates, and will fail
+-   if the validation attempt fails.  A timeout can be specified with the
++   if the validation attempt fails or the certificate hostname does not match
++   the server hostname.  A timeout can be specified with the
+    ``timeout`` parameter.
+ 
+    .. versionchanged:: 3.3
+@@ -424,6 +425,11 @@ Certificate handling
+    .. versionchanged:: 3.10
+       The *timeout* parameter was added.
+ 
++   .. versionchanged:: next
++      The function now raises :exc:`SSLCertVerificationError` if *ca_certs* is
++      specified but the certificate hostname does not match the server
++      hostname.
++
+ .. function:: DER_cert_to_PEM_cert(der_cert_bytes)
+ 
+    Given a certificate as a DER-encoded blob of bytes, returns a PEM-encoded
+diff --git a/Lib/ssl.py b/Lib/ssl.py
+index b07281f97582147..9869163e209537f 100644
+--- a/Lib/ssl.py
++++ b/Lib/ssl.py
+@@ -1566,7 +1566,8 @@ def get_server_certificate(addr, ssl_version=PROTOCOL_TLS_CLIENT,
+                            ca_certs=None, timeout=_GLOBAL_DEFAULT_TIMEOUT):
+     """Retrieve the certificate from the server at the specified address,
+     and return it as a PEM-encoded string.
+-    If 'ca_certs' is specified, validate the server cert against it.
++    If 'ca_certs' is specified, validate the server cert against it and
++    check that it matches the hostname.
+     If 'ssl_version' is specified, use it in the connection attempt.
+     If 'timeout' is specified, use it in the connection attempt.
+     """
+@@ -1578,6 +1579,7 @@ def get_server_certificate(addr, ssl_version=PROTOCOL_TLS_CLIENT,
+         cert_reqs = CERT_NONE
+     context = _create_stdlib_context(ssl_version,
+                                      cert_reqs=cert_reqs,
++                                     check_hostname=ca_certs is not None,
+                                      cafile=ca_certs)
+     with create_connection(addr, timeout=timeout) as sock:
+         with context.wrap_socket(sock, server_hostname=host) as sslsock:
+diff --git a/Lib/test/test_ssl.py b/Lib/test/test_ssl.py
+index 6bfc678576f1340..24e968447faae0b 100644
+--- a/Lib/test/test_ssl.py
++++ b/Lib/test/test_ssl.py
+@@ -2617,6 +2617,10 @@ def test_get_server_certificate_fail(self):
+         # independent test method
+         _test_get_server_certificate_fail(self, *self.server_addr)
+ 
++    def test_get_server_certificate_fail_by_hostname(self):
++        _, port = self.server_addr
++        _test_get_server_certificate_fail(self, socket_helper.HOSTv4, port, SIGNING_CA)
++
+     def test_get_server_certificate_timeout(self):
+         def servername_cb(ssl_sock, server_name, initial_context):
+             time.sleep(0.2)
+@@ -2869,10 +2873,10 @@ def _test_get_server_certificate(test, host, port, cert=None):
+     if support.verbose:
+         sys.stdout.write("\nVerified certificate for %s:%s is\n%s\n" % (host, port ,pem))
+ 
+-def _test_get_server_certificate_fail(test, host, port):
++def _test_get_server_certificate_fail(test, host, port, ca_certs=CERTFILE):
+     with warnings_helper.check_no_resource_warning(test):
+         try:
+-            pem = ssl.get_server_certificate((host, port), ca_certs=CERTFILE)
++            pem = ssl.get_server_certificate((host, port), ca_certs=ca_certs)
+         except ssl.SSLError as x:
+             #should fail
+             if support.verbose:
+diff --git a/Misc/NEWS.d/next/Security/2026-11-06-16-22-47.gh-issue-161503.FkIl87.rst b/Misc/NEWS.d/next/Security/2026-11-06-16-22-47.gh-issue-161503.FkIl87.rst
+new file mode 100644
+index 000000000000000..308ba0c83f3efe4
+--- /dev/null
++++ b/Misc/NEWS.d/next/Security/2026-11-06-16-22-47.gh-issue-161503.FkIl87.rst
+@@ -0,0 +1,4 @@
++.. cve: CVE-2026-19552
++
++:func:`ssl.get_server_certificate` now verifies that the server hostname matches
++its certificate when the caller specifies *ca_certs*.
diff --git a/meta/recipes-devtools/python/python3_3.15.3.bb b/meta/recipes-devtools/python/python3_3.15.3.bb
index e1bd8ea30c..b6499867c0 100644
--- a/meta/recipes-devtools/python/python3_3.15.3.bb
+++ b/meta/recipes-devtools/python/python3_3.15.3.bb
@@ -21,6 +21,7 @@ SRC_URI = "https://www.python.org/ftp/python/${PV}/Python-${PV}.tar.xz \
            file://0001-Update-test_sysconfig-for-posix_user-purelib.patch \
            file://0001-prefer-valid-entrypoints.patch \
            file://no-compile-pyc.patch \
+           file://CVE-2026-19552.patch \
            "
 SRC_URI:append:class-native = " \
            file://0001-Lib-sysconfig.py-use-prefix-value-from-build-configu.patch \
-- 
2.47.3

