Received: from mta-65-226.siemens.flowmailer.net (mta-65-226.siemens.flowmailer.net [185.136.65.226])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.4049.1796772730203133567
 for <openembedded-core@lists.openembedded.org>;
 Tue, 08 Dec 2026 15:32:11 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=peter.marko@siemens.com header.s=fm1 header.b=pDadg18z;
 spf=pass (domain: rts-flowmailer.siemens.com, ip: 185.136.65.226, mailfrom: fm-256628-202612082332080a0229093d00020751-3zjzke@rts-flowmailer.siemens.com)
Received: by mta-65-226.siemens.flowmailer.net with ESMTPSA id 202612082332080a0229093d00020751
        for <openembedded-core@lists.openembedded.org>;
        Wed, 09 Dec 2026 00:32:08 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm1;
 d=siemens.com; i=peter.marko@siemens.com;
 h=from:from:sender:to:to:cc:cc:subject:subject:content-type:content-transfer-encoding:content-transfer-encoding:Date:Message-ID:MIME-Version;
 bh=Fkmhdzw/Et/llMOXYbrjV/hn0jkVO3QX3nVTFpcbAPY=;
 b=pDadg18z/RkCRJ4sEyOTUrEXyjBpQJuPl9cu3j6R/5L78G9nEok6nry0UaUvvhRVNiqTUl
 Qcll19GHmNfR0KavysF+mqyZpkBmd2h4lNhTJa4rCh8BWCESjhVpqClPrTM1dianSUtPi0KK
 hBjXgFjq6hOW196OHpIdddITEzSAk+C6GTHAYv7KDCICiPJVKyBkJghr/CO3C6eAeNlkA7/j
 3X+SRUQOVxzZyeTDaT61/6IBpYhSnv/bF5VASodqxTSRswinYfiJSB3UAzXqafORlRARNM+y
 1t0hwC9np0J7j3xzxoP+rSlpSDurigSu3Pq2y/QwV6VuEuQgu0I7LA6g==;
From: Peter Marko <peter.marko@siemens.com>
To: openembedded-core@lists.openembedded.org
Cc: Peter Marko <peter.marko@siemens.com>
Subject: [wrynose][PATCH] python3: upgrade 3.14.10 -> 3.14.11
Date: Wed,  9 Dec 2026 00:27:42 +0100
Message-ID: <20261208232742.1868408-1-peter.marko@siemens.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Flowmailer-Platform: Siemens
Feedback-ID: 519:519-256628:519-21489:flowmailer
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 08 Dec 2026 23:32:15 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252323
Content-Type: text/plain; charset="utf-8"

From: Peter Marko <peter.marko@siemens.com>

Remove patches included in this release and refresh remaining ones with
devtool.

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
 ...01-Avoid-shebang-overflow-on-python-config.py.patch |  2 +-
 ...e.pre-use-qemu-wrapper-when-gathering-profile.patch |  2 +-
 ...ailing-tests-due-to-load-variability-on-YP-AB.patch | 10 +++++-----
 .../0001-Skip-flaky-test_default_timeout-tests.patch   |  4 ++--
 ...no_stdout_fileno-test-due-to-load-variability.patch |  2 +-
 ...01-test_active_children-skip-problematic-test.patch |  2 +-
 ...-test_ctypes.test_find-skip-without-tools-sdk.patch |  2 +-
 ...test_only_active_thread-skip-problematic-test.patch |  2 +-
 ...repl-skip-test_unix_console.test_cursor_back_.patch |  2 +-
 .../0001-test_readline-skip-limited-history-test.patch |  2 +-
 .../0001-test_shutdown-skip-problematic-test.patch     |  4 ++--
 ...sconfig-skip-test_sysconfig.test_sysconfigdat.patch |  2 +-
 meta/recipes-devtools/python/python3/makerace.patch    |  2 +-
 .../python/{python3_3.14.10.bb => python3_3.14.11.bb}  |  2 +-
 14 files changed, 20 insertions(+), 20 deletions(-)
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
diff --git a/meta/recipes-devtools/python/python3/0001-Skip-failing-tests-due-to-load-variability-on-YP-AB.patch b/meta/recipes-devtools/python/python3/0001-Skip-failing-tests-due-to-load-variability-on-YP-AB.patch
index a236268efb2..94303217ccf 100644
--- a/meta/recipes-devtools/python/python3/0001-Skip-failing-tests-due-to-load-variability-on-YP-AB.patch
+++ b/meta/recipes-devtools/python/python3/0001-Skip-failing-tests-due-to-load-variability-on-YP-AB.patch
@@ -30,7 +30,7 @@ diff --git a/Lib/test/_test_multiprocessing.py b/Lib/test/_test_multiprocessing.
 index 9a72362c022..008e6a505a5 100644
 --- a/Lib/test/_test_multiprocessing.py
 +++ b/Lib/test/_test_multiprocessing.py
-@@ -774,6 +774,7 @@ class _TestProcess(BaseTestCase):
+@@ -775,6 +775,7 @@ class _TestProcess(BaseTestCase):
          close_queue(q)
  
      @support.requires_resource('walltime')
@@ -38,7 +38,7 @@ index 9a72362c022..008e6a505a5 100644
      def test_many_processes(self):
          if self.TYPE == 'threads':
              self.skipTest('test not appropriate for {}'.format(self.TYPE))
-@@ -2398,6 +2399,7 @@ class _TestBarrier(BaseTestCase):
+@@ -2402,6 +2403,7 @@ class _TestBarrier(BaseTestCase):
          except threading.BrokenBarrierError:
              results.append(True)
  
@@ -46,7 +46,7 @@ index 9a72362c022..008e6a505a5 100644
      def test_timeout(self):
          """
          Test wait(timeout)
-@@ -5550,6 +5552,7 @@ class TestWait(unittest.TestCase):
+@@ -5608,6 +5610,7 @@ class TestWait(unittest.TestCase):
          time.sleep(period)
  
      @support.requires_resource('walltime')
@@ -58,7 +58,7 @@ diff --git a/Lib/test/test_time.py b/Lib/test/test_time.py
 index 5312faa5077..36873d9a400 100644
 --- a/Lib/test/test_time.py
 +++ b/Lib/test/test_time.py
-@@ -548,6 +548,7 @@ class TimeTestCase(unittest.TestCase):
+@@ -509,6 +509,7 @@ class TimeTestCase(unittest.TestCase):
      def test_perf_counter(self):
          time.perf_counter()
  
@@ -66,7 +66,7 @@ index 5312faa5077..36873d9a400 100644
      @unittest.skipIf(
          support.is_wasi, "process_time not available on WASI"
      )
-@@ -567,6 +568,7 @@ class TimeTestCase(unittest.TestCase):
+@@ -528,6 +529,7 @@ class TimeTestCase(unittest.TestCase):
          self.assertTrue(info.monotonic)
          self.assertFalse(info.adjustable)
  
diff --git a/meta/recipes-devtools/python/python3/0001-Skip-flaky-test_default_timeout-tests.patch b/meta/recipes-devtools/python/python3/0001-Skip-flaky-test_default_timeout-tests.patch
index d41037f9ea9..521f153d222 100644
--- a/meta/recipes-devtools/python/python3/0001-Skip-flaky-test_default_timeout-tests.patch
+++ b/meta/recipes-devtools/python/python3/0001-Skip-flaky-test_default_timeout-tests.patch
@@ -27,7 +27,7 @@ diff --git a/Lib/test/_test_multiprocessing.py b/Lib/test/_test_multiprocessing.
 index e8064e7..9ab1f9e 100644
 --- a/Lib/test/_test_multiprocessing.py
 +++ b/Lib/test/_test_multiprocessing.py
-@@ -2424,6 +2424,7 @@ class _TestBarrier(BaseTestCase):
+@@ -2428,6 +2428,7 @@ class _TestBarrier(BaseTestCase):
          """
          Test the barrier's default timeout
          """
@@ -39,7 +39,7 @@ diff --git a/Lib/test/lock_tests.py b/Lib/test/lock_tests.py
 index 8c8f890..43e9b90 100644
 --- a/Lib/test/lock_tests.py
 +++ b/Lib/test/lock_tests.py
-@@ -1215,6 +1215,7 @@ class BarrierTests(BaseTestCase):
+@@ -1232,6 +1232,7 @@ class BarrierTests(BaseTestCase):
          """
          Test the barrier's default timeout
          """
diff --git a/meta/recipes-devtools/python/python3/0001-skip-no_stdout_fileno-test-due-to-load-variability.patch b/meta/recipes-devtools/python/python3/0001-skip-no_stdout_fileno-test-due-to-load-variability.patch
index b186bdcb880..b1718b6beeb 100644
--- a/meta/recipes-devtools/python/python3/0001-skip-no_stdout_fileno-test-due-to-load-variability.patch
+++ b/meta/recipes-devtools/python/python3/0001-skip-no_stdout_fileno-test-due-to-load-variability.patch
@@ -19,7 +19,7 @@ diff --git a/Lib/test/test_builtin.py b/Lib/test/test_builtin.py
 index c5394de..ed17fb6 100644
 --- a/Lib/test/test_builtin.py
 +++ b/Lib/test/test_builtin.py
-@@ -2738,6 +2738,7 @@ class PtyTests(unittest.TestCase):
+@@ -2786,6 +2786,7 @@ class PtyTests(unittest.TestCase):
                           "byte 0xe9 in position 4: ordinal not in "
                           "range(128)")
  
diff --git a/meta/recipes-devtools/python/python3/0001-test_active_children-skip-problematic-test.patch b/meta/recipes-devtools/python/python3/0001-test_active_children-skip-problematic-test.patch
index d7202aa5757..7392afce29c 100644
--- a/meta/recipes-devtools/python/python3/0001-test_active_children-skip-problematic-test.patch
+++ b/meta/recipes-devtools/python/python3/0001-test_active_children-skip-problematic-test.patch
@@ -21,7 +21,7 @@ diff --git a/Lib/test/_test_multiprocessing.py b/Lib/test/_test_multiprocessing.
 index 008e6a505a5..746de8945f0 100644
 --- a/Lib/test/_test_multiprocessing.py
 +++ b/Lib/test/_test_multiprocessing.py
-@@ -667,6 +667,7 @@ class _TestProcess(BaseTestCase):
+@@ -668,6 +668,7 @@ class _TestProcess(BaseTestCase):
          self.assertIsInstance(cpus, int)
          self.assertGreaterEqual(cpus, 1)
  
diff --git a/meta/recipes-devtools/python/python3/0001-test_ctypes.test_find-skip-without-tools-sdk.patch b/meta/recipes-devtools/python/python3/0001-test_ctypes.test_find-skip-without-tools-sdk.patch
index cdcd9302d61..e1258fd0924 100644
--- a/meta/recipes-devtools/python/python3/0001-test_ctypes.test_find-skip-without-tools-sdk.patch
+++ b/meta/recipes-devtools/python/python3/0001-test_ctypes.test_find-skip-without-tools-sdk.patch
@@ -18,7 +18,7 @@ diff --git a/Lib/test/test_ctypes/test_find.py b/Lib/test/test_ctypes/test_find.
 index 85b2861..b033203 100644
 --- a/Lib/test/test_ctypes/test_find.py
 +++ b/Lib/test/test_ctypes/test_find.py
-@@ -117,10 +117,12 @@ class FindLibraryLinux(unittest.TestCase):
+@@ -137,10 +137,12 @@ class FindLibraryLinux(unittest.TestCase):
                  # LD_LIBRARY_PATH)
                  self.assertEqual(find_library(libname), 'lib%s.so' % libname)
  
diff --git a/meta/recipes-devtools/python/python3/0001-test_only_active_thread-skip-problematic-test.patch b/meta/recipes-devtools/python/python3/0001-test_only_active_thread-skip-problematic-test.patch
index bc436e077a6..225c9da9398 100644
--- a/meta/recipes-devtools/python/python3/0001-test_only_active_thread-skip-problematic-test.patch
+++ b/meta/recipes-devtools/python/python3/0001-test_only_active_thread-skip-problematic-test.patch
@@ -17,7 +17,7 @@ diff --git a/Lib/test/test_external_inspection.py b/Lib/test/test_external_inspe
 index a709b837161..7a87092c10e 100644
 --- a/Lib/test/test_external_inspection.py
 +++ b/Lib/test/test_external_inspection.py
-@@ -1154,6 +1154,7 @@ class TestGetStackTrace(unittest.TestCase):
+@@ -1421,6 +1421,7 @@ class TestGetStackTrace(unittest.TestCase):
              ],
          )
  
diff --git a/meta/recipes-devtools/python/python3/0001-test_pyrepl-skip-test_unix_console.test_cursor_back_.patch b/meta/recipes-devtools/python/python3/0001-test_pyrepl-skip-test_unix_console.test_cursor_back_.patch
index 97f78712668..b0a827bcaf3 100644
--- a/meta/recipes-devtools/python/python3/0001-test_pyrepl-skip-test_unix_console.test_cursor_back_.patch
+++ b/meta/recipes-devtools/python/python3/0001-test_pyrepl-skip-test_unix_console.test_cursor_back_.patch
@@ -33,7 +33,7 @@ diff --git a/Lib/test/test_pyrepl/test_unix_console.py b/Lib/test/test_pyrepl/te
 index 3b0d2637dab..5a3c8952f61 100644
 --- a/Lib/test/test_pyrepl/test_unix_console.py
 +++ b/Lib/test/test_pyrepl/test_unix_console.py
-@@ -186,6 +186,7 @@ class TestConsole(TestCase):
+@@ -207,6 +207,7 @@ class TestConsole(TestCase):
          _os_write.assert_any_call(ANY, TERM_CAPABILITIES["cud"] + b":1")
          con.restore()
  
diff --git a/meta/recipes-devtools/python/python3/0001-test_readline-skip-limited-history-test.patch b/meta/recipes-devtools/python/python3/0001-test_readline-skip-limited-history-test.patch
index c59c6672e0c..cac77aa582e 100644
--- a/meta/recipes-devtools/python/python3/0001-test_readline-skip-limited-history-test.patch
+++ b/meta/recipes-devtools/python/python3/0001-test_readline-skip-limited-history-test.patch
@@ -36,7 +36,7 @@ index 537a9fb..ddf0323 100644
      def test_write_read_limited_history(self):
          previous_length = readline.get_history_length()
          self.addCleanup(readline.set_history_length, previous_length)
-@@ -393,6 +395,7 @@ readline.write_history_file(history_file)
+@@ -431,6 +433,7 @@ readline.write_history_file(history_file)
          self.assertIn(b"done", output)
  
  
diff --git a/meta/recipes-devtools/python/python3/0001-test_shutdown-skip-problematic-test.patch b/meta/recipes-devtools/python/python3/0001-test_shutdown-skip-problematic-test.patch
index 4e284de6137..4f05213c1ec 100644
--- a/meta/recipes-devtools/python/python3/0001-test_shutdown-skip-problematic-test.patch
+++ b/meta/recipes-devtools/python/python3/0001-test_shutdown-skip-problematic-test.patch
@@ -25,7 +25,7 @@ index 7a4065a..6b878a4 100644
  class ExecutorShutdownTest:
      def test_run_after_shutdown(self):
          self.executor.shutdown()
-@@ -156,6 +157,7 @@ class ExecutorShutdownTest:
+@@ -157,6 +158,7 @@ class ExecutorShutdownTest:
              signal.signal(signal.SIGALRM, old_handler)
  
  
@@ -33,7 +33,7 @@ index 7a4065a..6b878a4 100644
  class ThreadPoolShutdownTest(ThreadPoolMixin, ExecutorShutdownTest, BaseTestCase):
      def test_threads_terminate(self):
          def acquire_lock(lock):
-@@ -252,6 +254,7 @@ class ThreadPoolShutdownTest(ThreadPoolMixin, ExecutorShutdownTest, BaseTestCase
+@@ -251,6 +253,7 @@ class ThreadPoolShutdownTest(ThreadPoolMixin, ExecutorShutdownTest, BaseTestCase
          self.assertIn(out.strip(), [b"apple", b""])
  
  
diff --git a/meta/recipes-devtools/python/python3/0001-test_sysconfig-skip-test_sysconfig.test_sysconfigdat.patch b/meta/recipes-devtools/python/python3/0001-test_sysconfig-skip-test_sysconfig.test_sysconfigdat.patch
index 6dfba59a449..58cd1220080 100644
--- a/meta/recipes-devtools/python/python3/0001-test_sysconfig-skip-test_sysconfig.test_sysconfigdat.patch
+++ b/meta/recipes-devtools/python/python3/0001-test_sysconfig-skip-test_sysconfig.test_sysconfigdat.patch
@@ -19,7 +19,7 @@ diff --git a/Lib/test/test_sysconfig.py b/Lib/test/test_sysconfig.py
 index 09eff11179e..14fcdedccba 100644
 --- a/Lib/test/test_sysconfig.py
 +++ b/Lib/test/test_sysconfig.py
-@@ -689,6 +689,7 @@ class TestSysConfig(unittest.TestCase, VirtualEnvironmentMixin):
+@@ -690,6 +690,7 @@ class TestSysConfig(unittest.TestCase, VirtualEnvironmentMixin):
          self.assertNotEqual(data['prefix'], data['base_prefix'])
          self.assertNotEqual(data['exec_prefix'], data['base_exec_prefix'])
  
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
index a4cd0697d2a..1875304b9bb 100644
--- a/meta/recipes-devtools/python/python3_3.14.10.bb
+++ b/meta/recipes-devtools/python/python3_3.14.11.bb
@@ -40,7 +40,7 @@ SRC_URI:append:class-native = " \
            file://0001-Lib-sysconfig.py-use-prefix-value-from-build-configu.patch \
            "
 
-SRC_URI[sha256sum] = "de414a57119abef52784d8993e341d53aed635fc2b05c2607d9f98a2c5b72032"
+SRC_URI[sha256sum] = "700b6544c39dab58dcde2d9358e77a3408995aa1bf9fa6eb51105432fe4e6335"
 
 # exclude pre-releases for both python 2.x and 3.x
 UPSTREAM_CHECK_REGEX = "[Pp]ython-(?P<pver>\d+(\.\d+)+).tar"
