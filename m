Received: from mta-64-225.siemens.flowmailer.net (mta-64-225.siemens.flowmailer.net [185.136.64.225])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.5459.1796803912900603279
 for <openembedded-core@lists.openembedded.org>;
 Wed, 09 Dec 2026 00:11:54 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=peter.marko@siemens.com header.s=fm1 header.b=T3HR36jq;
 spf=pass (domain: rts-flowmailer.siemens.com, ip: 185.136.64.225, mailfrom: fm-256628-202612090811495984fb48240002078d-nfb7fc@rts-flowmailer.siemens.com)
Received: by mta-64-225.siemens.flowmailer.net with ESMTPSA id 202612090811495984fb48240002078d
        for <openembedded-core@lists.openembedded.org>;
        Wed, 09 Dec 2026 09:11:50 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm1;
 d=siemens.com; i=peter.marko@siemens.com;
 h=from:from:sender:to:to:cc:cc:subject:subject:content-type:content-transfer-encoding:content-transfer-encoding:Date:Message-ID:MIME-Version;
 bh=x51Mr7EJhnhTRz/+Ss+rTnQYNpHLMeZ8G9qA3MyJqrI=;
 b=T3HR36jqkfA8ynkfY8I2jaahrWW9gHU85YVXAXaFPreCozKGsCy0vGgV+ig2B0G/JBgjUh
 o50D+4dzk6MBGT1RCQEKenJaf88b/8fKy8LYafPWkqUqz6nxs5BkdOXP/8moo7bevDkHiBvg
 XSYMIuDuRTC1WlZRGby42qtsW85uobHFOMSptY/MPT3zh7NpEu/G0yulbc6Rm8SSHwYboR+c
 /fjFGFBWLS8slvjVK1EY6tiGmpb9a9odJ+AB6o/1ZU0bZzJY31bGzMk2hMmgqplhCAkqdQgx
 7DJP8nP8Vd+PDe/rXG9Yq1WFLy990CyW872HpRqkAoHH0/DOgv8qh+Fw==;
From: Peter Marko <peter.marko@siemens.com>
To: openembedded-core@lists.openembedded.org
Cc: Peter Marko <peter.marko@siemens.com>
Subject: [blacksail][PATCH v2] python3: upgrade 3.14.10 -> 3.14.11
Date: Wed,  9 Dec 2026 09:11:19 +0100
Message-ID: <20261209081119.2560379-1-peter.marko@siemens.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Flowmailer-Platform: Siemens
Feedback-ID: 519:519-256628:519-21489:flowmailer
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 08:12:01 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252344
Content-Type: text/plain; charset="utf-8"

From: Peter Marko <peter.marko@siemens.com>

Refresh patches.

Release notes [1]:
* gh-162577: Update zstd to v1.6.0 in Android, iOS, and Windows builds
  to address CVE 2026-124851.
* gh-162493: Update bundled libexpat to version 2.11.0 for the fixes to
  CVE 2026-124317, CVE 2026-128241, and CVE 2026-134703.
* CVE 2026-16052, gh-161707: http.cookies now raises CookieError on any
  attempt to set a value string that contains the reserved separator
  character ; to any attribute except comment.
* CVE 2026-115791, gh-161705: Remove sys.path[0] in gzip, tarfile and
  zipfile command line interface to prevent shadowing standard library
  modules from extracted files. Issue reported by Jelle Zijlstra, patch
  by Gregory P. Smith and Victor Stinner.
* CVE 2026-124249, gh-161569: Fix http.cookiejar.CookieJar deleting a
  stored cookie when a response from an unrelated host sets an already
  expired cookie with a Domain or Path attribute pointing at that
  cookie. The cookie policy is now consulted before an expired cookie is
  allowed to delete an existing one.
* gh-161192: Update bundled libexpat to version 2.10.0 for the fixes to
  CVE 2026-113351, CVE 2026-115506, CVE 2026-117610 and CVE 2026-118370.
* CVE 2026-119170, gh-160923: Fix fetching with -fips property for
  usedforsecurity=True in hashlib. This issue only affects Python
  3.14.10, and all other Python versions are unaffected.
* CVE 2026-116566, gh-160898: socket.getaddrinfo() now rejects null
  bytes within host and port parameters as this previously caused the
  values to be silently truncated.
* CVE 2026-115559, gh-160369: imaplib.IMAP4.starttls() now rejects
  unexpected plaintext buffered after the STARTTLS response, preventing
  it from being processed as TLS-protected data.
* gh-160499: Fix unbounded memory growth in asyncio TLS connections when
  a peer stops reading but keeps sending records that make OpenSSL
  generate its own replies (such as TLS 1.2 renegotiation alerts).
  Reading from the peer is now paused when this output accumulates,
  instead of only when application data does.
* gh-160506: Fix os.path.realpath() on Windows returning the wrong path
  for a broken relative symbolic link reached through a symbolic link to
  a directory. This allowed tarfile extraction with the 'data' or 'tar'
  filter to create a file outside the destination directory.
* gh-161323: On Windows, the 'tar' and 'data' tarfile extraction filters
  now refuse member names and link targets that have a drive but are not
  absolute, such as C:foo, with AbsolutePathError or AbsoluteLinkError.
  Such members could be extracted outside the destination directory.
  Fixes CVE 2026-107784.
* gh-160420: Fix zoneinfo.ZoneInfo on Windows accepting keys in which a
  component after a / starts with a drive letter, such as
  America/C:\file. Such a key could open a file outside the tzdata
  package; it now raises ValueError.
* gh-158907: ProxyBasicAuthHandler and ProxyDigestAuthHandler no longer
  send credentials in response to 407 from a direct origin. A
  scheme-less lookup against the origin host could match passwords
  stored for an HTTPS URL and retry the cleartext request with
  Proxy-Authorization.
* gh-158928: Fix a buffer overflow when initializing a bytearray from an
  iterator.

[1] https://www.python.org/downloads/release/python-31411/
[2] https://docs.python.org/release/3.14.11/whatsnew/changelog.html

Signed-off-by: Peter Marko <peter.marko@siemens.com>
---
 ...void-shebang-overflow-on-python-config.py.patch |  2 +-
 ...e-use-qemu-wrapper-when-gathering-profile.patch |  2 +-
 ...1-gh-146207-Add-support-for-OpenSSL-4.0.0.patch | 12 ++++++------
 ...8292-Update-_ssl._SSLSocket-for-OpenSSL-4.patch | 14 +++++++-------
 ...ve-shutdown-test-in-test_ssl.test_got_eof.patch |  2 +-
 .../recipes-devtools/python/python3/makerace.patch |  2 +-
 .../{python3_3.14.10.bb => python3_3.14.11.bb}     |  2 +-
 7 files changed, 18 insertions(+), 18 deletions(-)
 rename meta/recipes-devtools/python/{python3_3.14.10.bb => python3_3.14.11.bb} (99%)

diff --git a/meta/recipes-devtools/python/python3/0001-Avoid-shebang-overflow-on-python-config.py.patch b/meta/recipes-devtools/python/python3/0001-Avoid-shebang-overflow-on-python-config.py.patch
index 79fee9803fe..85957d5ea25 100644
--- a/meta/recipes-devtools/python/python3/0001-Avoid-shebang-overflow-on-python-config.py.patch
+++ b/meta/recipes-devtools/python/python3/0001-Avoid-shebang-overflow-on-python-config.py.patch
@@ -19,7 +19,7 @@ diff --git a/Makefile.pre.in b/Makefile.pre.in
 index e946018..345ed29 100644
 --- a/Makefile.pre.in
 +++ b/Makefile.pre.in
-@@ -2844,6 +2844,8 @@ python-config: $(srcdir)/Misc/python-config.in Misc/python-config.sh
+@@ -2847,6 +2847,8 @@ python-config: $(srcdir)/Misc/python-config.in Misc/python-config.sh
  	@ # Substitution happens here, as the completely-expanded BINDIR
  	@ # is not available in configure
  	sed -e "s,@EXENAME@,$(EXENAME)," < $(srcdir)/Misc/python-config.in >python-config.py
diff --git a/meta/recipes-devtools/python/python3/0001-Makefile.pre-use-qemu-wrapper-when-gathering-profile.patch b/meta/recipes-devtools/python/python3/0001-Makefile.pre-use-qemu-wrapper-when-gathering-profile.patch
index d3f46c372a6..4547dcac6c1 100644
--- a/meta/recipes-devtools/python/python3/0001-Makefile.pre-use-qemu-wrapper-when-gathering-profile.patch
+++ b/meta/recipes-devtools/python/python3/0001-Makefile.pre-use-qemu-wrapper-when-gathering-profile.patch
@@ -18,7 +18,7 @@ diff --git a/Makefile.pre.in b/Makefile.pre.in
 index 526d500..a7e536d 100644
 --- a/Makefile.pre.in
 +++ b/Makefile.pre.in
-@@ -864,8 +864,7 @@ profile-run-stamp:
+@@ -866,8 +866,7 @@ profile-run-stamp:
  	# enabled.
  	$(MAKE) profile-gen-stamp
  	# Next, run the profile task to generate the profile information.
diff --git a/meta/recipes-devtools/python/python3/0001-gh-146207-Add-support-for-OpenSSL-4.0.0.patch b/meta/recipes-devtools/python/python3/0001-gh-146207-Add-support-for-OpenSSL-4.0.0.patch
index 37f55de65c2..f2b76022a07 100644
--- a/meta/recipes-devtools/python/python3/0001-gh-146207-Add-support-for-OpenSSL-4.0.0.patch
+++ b/meta/recipes-devtools/python/python3/0001-gh-146207-Add-support-for-OpenSSL-4.0.0.patch
@@ -130,7 +130,7 @@ index dc795c6bd8a..61355927296 100644
  
          ctx = ssl._create_stdlib_context(purpose=ssl.Purpose.CLIENT_AUTH)
          self.assertEqual(ctx.protocol, ssl.PROTOCOL_TLS_SERVER)
-@@ -3908,10 +3912,10 @@ class ThreadedTests(unittest.TestCase):
+@@ -3906,10 +3910,10 @@ class ThreadedTests(unittest.TestCase):
                             client_options=ssl.OP_NO_TLSv1_2)
  
          try_protocol_combo(ssl.PROTOCOL_TLS, ssl.PROTOCOL_TLSv1_2, 'TLSv1.2')
@@ -165,7 +165,7 @@ index b45295b4c0c..6f75af86113 100644
  /* OpenSSL API 1.1.0+ does not include version methods */
  #ifndef OPENSSL_NO_SSL3_METHOD
  extern const SSL_METHOD *SSLv3_method(void);
-@@ -1137,7 +1148,7 @@ _asn1obj2py(_sslmodulestate *state, const ASN1_OBJECT *name, int no_name)
+@@ -1139,7 +1150,7 @@ _asn1obj2py(_sslmodulestate *state, const ASN1_OBJECT *name, int no_name)
  
  static PyObject *
  _create_tuple_for_attribute(_sslmodulestate *state,
@@ -174,7 +174,7 @@ index b45295b4c0c..6f75af86113 100644
  {
      Py_ssize_t buflen;
      PyObject *pyattr;
-@@ -1166,16 +1177,16 @@ _create_tuple_for_attribute(_sslmodulestate *state,
+@@ -1168,16 +1179,16 @@ _create_tuple_for_attribute(_sslmodulestate *state,
  }
  
  static PyObject *
@@ -195,7 +195,7 @@ index b45295b4c0c..6f75af86113 100644
      int index_counter;
      int rdn_level = -1;
      int retcode;
-@@ -6599,9 +6610,15 @@ sslmodule_init_constants(PyObject *m)
+@@ -6601,9 +6612,15 @@ sslmodule_init_constants(PyObject *m)
      ADD_INT_CONST("PROTOCOL_TLS", PY_SSL_VERSION_TLS);
      ADD_INT_CONST("PROTOCOL_TLS_CLIENT", PY_SSL_VERSION_TLS_CLIENT);
      ADD_INT_CONST("PROTOCOL_TLS_SERVER", PY_SSL_VERSION_TLS_SERVER);
@@ -229,7 +229,7 @@ diff --git a/Tools/ssl/multissltests.py b/Tools/ssl/multissltests.py
 index 3b4507c6771..48207e5330f 100755
 --- a/Tools/ssl/multissltests.py
 +++ b/Tools/ssl/multissltests.py
-@@ -422,9 +422,11 @@ class BuildOpenSSL(AbstractBuilder):
+@@ -412,9 +412,11 @@ class BuildOpenSSL(AbstractBuilder):
      def _post_install(self):
          if self.version.startswith("3."):
              self._post_install_3xx()
@@ -242,7 +242,7 @@ index 3b4507c6771..48207e5330f 100755
              config_args += ("enable-fips",)
          super()._build_src(config_args)
  
-@@ -440,6 +442,9 @@ class BuildOpenSSL(AbstractBuilder):
+@@ -430,6 +432,9 @@ class BuildOpenSSL(AbstractBuilder):
              lib64 = self.lib_dir + "64"
              os.symlink(lib64, self.lib_dir)
  
diff --git a/meta/recipes-devtools/python/python3/0002-gh-148292-Update-_ssl._SSLSocket-for-OpenSSL-4.patch b/meta/recipes-devtools/python/python3/0002-gh-148292-Update-_ssl._SSLSocket-for-OpenSSL-4.patch
index 1b9a7fc9422..f2b0435b6c0 100644
--- a/meta/recipes-devtools/python/python3/0002-gh-148292-Update-_ssl._SSLSocket-for-OpenSSL-4.patch
+++ b/meta/recipes-devtools/python/python3/0002-gh-148292-Update-_ssl._SSLSocket-for-OpenSSL-4.patch
@@ -65,9 +65,9 @@ index 965dbc36f096499..03d9e3f9e5e96b5 100644
  class AsyncoreEchoServer(threading.Thread):
  
      # this one's based on asyncore.dispatcher
-@@ -5079,6 +5109,58 @@ class ThreadedTests(unittest.TestCase):
-                     if cm.exc_value is not None:
-                         raise cm.exc_value
+@@ -5152,6 +5182,58 @@ class ThreadedTests(unittest.TestCase):
+             client2.setblocking(False)
+             self.assertRaises(ssl.SSLWantReadError, client2.recv, 1)
  
 +    def test_got_eof(self):
 +        # gh-148292: Test that _ssl._SSLSocket behaves the same on all OpenSSL
@@ -188,7 +188,7 @@ index 1603d0ffd559559..376df32b7cb4bd6 100644
  static PyObject *
  PySSL_SetError(PySSLSocket *sslsock, const char *filename, int lineno)
  {
-@@ -901,6 +927,7 @@ newPySSLSocket(PySSLContext *sslctx, PySocketSockObject *sock,
+@@ -903,6 +929,7 @@ newPySSLSocket(PySSLContext *sslctx, PyS
      self->server_hostname = NULL;
      self->err = err;
      self->exc = NULL;
@@ -196,7 +196,7 @@ index 1603d0ffd559559..376df32b7cb4bd6 100644
  
      /* Make sure the SSL error state is initialized */
      ERR_clear_error();
-@@ -1043,6 +1070,11 @@ _ssl__SSLSocket_do_handshake_impl(PySSLSocket *self)
+@@ -1045,6 +1072,11 @@ _ssl__SSLSocket_do_handshake_impl(PySSLS
          BIO_set_nbio(SSL_get_wbio(self->ssl), nonblocking);
      }
  
@@ -208,7 +208,7 @@ index 1603d0ffd559559..376df32b7cb4bd6 100644
      timeout = GET_SOCKET_TIMEOUT(sock);
      has_timeout = (timeout > 0);
      if (has_timeout) {
-@@ -2514,6 +2546,11 @@ _ssl__SSLSocket_write_impl(PySSLSocket *self, Py_buffer *b)
+@@ -2516,6 +2548,11 @@ _ssl__SSLSocket_write_impl(PySSLSocket *
          BIO_set_nbio(SSL_get_wbio(self->ssl), nonblocking);
      }
  
@@ -220,7 +220,7 @@ index 1603d0ffd559559..376df32b7cb4bd6 100644
      timeout = GET_SOCKET_TIMEOUT(sock);
      has_timeout = (timeout > 0);
      if (has_timeout) {
-@@ -2654,6 +2691,11 @@ _ssl__SSLSocket_read_impl(PySSLSocket *self, Py_ssize_t len,
+@@ -2656,6 +2693,11 @@ _ssl__SSLSocket_read_impl(PySSLSocket *s
          Py_INCREF(sock);
      }
  
diff --git a/meta/recipes-devtools/python/python3/0003-gh-148292-Remove-shutdown-test-in-test_ssl.test_got_eof.patch b/meta/recipes-devtools/python/python3/0003-gh-148292-Remove-shutdown-test-in-test_ssl.test_got_eof.patch
index 59742290e8b..f5a2aad5f48 100644
--- a/meta/recipes-devtools/python/python3/0003-gh-148292-Remove-shutdown-test-in-test_ssl.test_got_eof.patch
+++ b/meta/recipes-devtools/python/python3/0003-gh-148292-Remove-shutdown-test-in-test_ssl.test_got_eof.patch
@@ -24,7 +24,7 @@ diff --git a/Lib/test/test_ssl.py b/Lib/test/test_ssl.py
 index 03d9e3f9e5e96b5..6445f122b4272be 100644
 --- a/Lib/test/test_ssl.py
 +++ b/Lib/test/test_ssl.py
-@@ -5152,14 +5152,6 @@ class ThreadedTests(unittest.TestCase):
+@@ -5225,14 +5225,6 @@ class ThreadedTests(unittest.TestCase):
                  sslsock.do_handshake()
  
              self.assertEqual(sslsock.pending(), 0)
diff --git a/meta/recipes-devtools/python/python3/makerace.patch b/meta/recipes-devtools/python/python3/makerace.patch
index 7167d5b4e82..dbbc6890e4c 100644
--- a/meta/recipes-devtools/python/python3/makerace.patch
+++ b/meta/recipes-devtools/python/python3/makerace.patch
@@ -20,7 +20,7 @@ diff --git a/Makefile.pre.in b/Makefile.pre.in
 index a7e536d..e946018 100644
 --- a/Makefile.pre.in
 +++ b/Makefile.pre.in
-@@ -2750,7 +2750,7 @@ COMPILEALL_OPTS=-j0
+@@ -2753,7 +2753,7 @@ COMPILEALL_OPTS=-j0
  TEST_MODULES=@TEST_MODULES@
  
  .PHONY: libinstall
diff --git a/meta/recipes-devtools/python/python3_3.14.10.bb b/meta/recipes-devtools/python/python3_3.14.11.bb
similarity index 99%
rename from meta/recipes-devtools/python/python3_3.14.10.bb
rename to meta/recipes-devtools/python/python3_3.14.11.bb
index 35d3491098d..103ee391fd8 100644
--- a/meta/recipes-devtools/python/python3_3.14.10.bb
+++ b/meta/recipes-devtools/python/python3_3.14.11.bb
@@ -30,7 +30,7 @@ SRC_URI:append:class-native = " \
            file://0001-Lib-sysconfig.py-use-prefix-value-from-build-configu.patch \
            "
 
-SRC_URI[sha256sum] = "de414a57119abef52784d8993e341d53aed635fc2b05c2607d9f98a2c5b72032"
+SRC_URI[sha256sum] = "700b6544c39dab58dcde2d9358e77a3408995aa1bf9fa6eb51105432fe4e6335"
 
 # exclude pre-releases for both python 2.x and 3.x
 UPSTREAM_CHECK_REGEX = "[Pp]ython-(?P<pver>\d+(\.\d+)+).tar"
