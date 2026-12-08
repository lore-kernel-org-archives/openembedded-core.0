Received: from mta-64-228.siemens.flowmailer.net (mta-64-228.siemens.flowmailer.net [185.136.64.228])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.3890.1796772713057128616
 for <openembedded-core@lists.openembedded.org>;
 Tue, 08 Dec 2026 15:31:53 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=peter.marko@siemens.com header.s=fm1 header.b=MLOSkaiU;
 spf=pass (domain: rts-flowmailer.siemens.com, ip: 185.136.64.228, mailfrom: fm-256628-202612082331503d84b409d80002076d-c0lniq@rts-flowmailer.siemens.com)
Received: by mta-64-228.siemens.flowmailer.net with ESMTPSA id 202612082331503d84b409d80002076d
        for <openembedded-core@lists.openembedded.org>;
        Wed, 09 Dec 2026 00:31:50 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm1;
 d=siemens.com; i=peter.marko@siemens.com;
 h=from:from:sender:to:to:cc:cc:subject:subject:content-type:content-type:content-transfer-encoding:content-transfer-encoding:Date:Message-ID:MIME-Version;
 bh=+ua2VsNefrfyzrTt1OpRtgm9l5R8uYswCDaNLjnhAjc=;
 b=MLOSkaiUpdo+lG3UKtg4G3n/X6w4exp4ZO2FR3F9d7cVzFpuoyZOhWhQk7y/wJ+e44ZCFZ
 Ca2tZ++iTXU1ZQMIG7KVg5n7IpmJAwsvi0kns+fwSVaZLYIpjuEtKNYSHW/bCuWQn+NYFm2x
 +XYaKZPSBBqmdTfitoCTk8+87erNL1asuw8PSgCcIhlet6tcSgu1j+K8bDVU820lCiwQSTs5
 1JUuT5nVXlJG6Kf1kSaTLMYhFLy77aY2xe1NwHoQgywtVDk7AJX3VP4xvqlE8bDT/VFfz2oW
 VGziVlE+84oiKyysyp1Ww9tYD1eGg7vhTNDV94yl73ofo/55OAr0DcQA==;
From: Peter Marko <peter.marko@siemens.com>
To: openembedded-core@lists.openembedded.org
Cc: Peter Marko <peter.marko@siemens.com>
Subject: [PATCH] python3: upgrade 3.15.2 -> 3.15.3
Date: Wed,  9 Dec 2026 00:27:59 +0100
Message-ID: <20261208232800.1869917-1-peter.marko@siemens.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Flowmailer-Platform: Siemens
Feedback-ID: 519:519-256628:519-21489:flowmailer
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 08 Dec 2026 23:31:55 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252321
Content-Type: text/plain; charset="utf-8"

From: Peter Marko <peter.marko@siemens.com>

Remove patches included in this release and refresh remaining ones with
devtool.

Release notes [1]:
Python 3.15.3 is the third maintenance release of 3.15, containing
around 423 bugfixes, build improvements and documentation changes from
169 contributors since 3.15.2.

Detailed changelog [2] (list of security topics):
* gh-162577: Update zstd to v1.6.0 in Android, iOS, and Windows builds
  to address CVE 2026-124851.
* gh-162493: Update bundled libexpat to version 2.11.0 for the fixes to
  CVE 2026-124317, CVE 2026-128241, and CVE 2026-134703.
* CVE 2026-16052, gh-161707: http.cookies now raises CookieError on any
  attempt to set a value string that contains the reserved separator
  character ; to any attribute except comment.
* CVE 2026-115791, gh-161705: Remove sys.path[0] in gzip, tarfile and
  ipfile command line interface to prevent shadowing standard library
  modules from extracted files. Issue reported by Jelle Zijlstra, patch
  by Gregory P. Smith and Victor Stinner.
* CVE 2026-124249, gh-161569: Fix http.cookiejar.CookieJar deleting a
  stored cookie when a response from an unrelated host sets an already
  expired cookie with a Domain or Path attribute pointing at that
  cookie. The cookie policy is now consulted before an expired cookie is
  allowed to delete an existing one.
* gh-161192: Update bundled libexpat to version 2.10.0 for the fixes to
  CVE 2026-113351, CVE 2026-115506, CVE 2026-117610 and CVE 2026-118370.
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
* gh-158928: Fix a buffer overflow when initializing a bytearray from an iterator.

[1] https://www.python.org/downloads/release/python-3153/
[2] https://docs.python.org/release/3.15.3/whatsnew/changelog.html

Signed-off-by: Peter Marko <peter.marko@siemens.com>
---
 ...ly-use-_Py_STDC_VERSION-when-defined.patch |  81 -------
 ...ake-test_staggered_race_with_eager_t.patch |  63 ------
 ...store-C11-C17-static_assert-fallback.patch |  50 -----
 ...on-t-run-the-build-Python-with-RUNSH.patch | 205 ------------------
 ...st_is_python_process_non_python_subp.patch |  50 -----
 .../{python3_3.15.2.bb => python3_3.15.3.bb}  |   7 +-
 6 files changed, 1 insertion(+), 455 deletions(-)
 delete mode 100644 meta/recipes-devtools/python/python3/0001-3.15-gh-154643-Only-use-_Py_STDC_VERSION-when-defined.patch
 delete mode 100644 meta/recipes-devtools/python/python3/0001-3.15-gh-158097-Make-test_staggered_race_with_eager_t.patch
 delete mode 100644 meta/recipes-devtools/python/python3/0001-3.15-gh-160704-Restore-C11-C17-static_assert-fallback.patch
 delete mode 100644 meta/recipes-devtools/python/python3/0001-3.15-gh-160924-Don-t-run-the-build-Python-with-RUNSH.patch
 delete mode 100644 meta/recipes-devtools/python/python3/0001-gh-160881-Fix-test_is_python_process_non_python_subp.patch
 rename meta/recipes-devtools/python/{python3_3.15.2.bb => python3_3.15.3.bb} (97%)

diff --git a/meta/recipes-devtools/python/python3/0001-3.15-gh-154643-Only-use-_Py_STDC_VERSION-when-defined.patch b/meta/recipes-devtools/python/python3/0001-3.15-gh-154643-Only-use-_Py_STDC_VERSION-when-defined.patch
deleted file mode 100644
index 038300b081..0000000000
--- a/meta/recipes-devtools/python/python3/0001-3.15-gh-154643-Only-use-_Py_STDC_VERSION-when-defined.patch
+++ /dev/null
@@ -1,81 +0,0 @@
-From beff3c022fe787f6879c7e38a6b8a64243184ab3 Mon Sep 17 00:00:00 2001
-From: "Miss Islington (bot)"
- <31488909+miss-islington@users.noreply.github.com>
-Date: Thu, 12 Nov 2026 07:39:16 -0800
-Subject: [PATCH] [3.15] gh-154643: Only use _Py_STDC_VERSION when defined
- (GH-154650) (GH-161874)
-MIME-Version: 1.0
-Content-Type: text/plain; charset=UTF-8
-Content-Transfer-Encoding: 8bit
-
-Co-authored-by: Miro Hrončok <miro@hroncok.cz>
-
-Upstream-Status: Backport [https://github.com/python/cpython/commit/beff3c022fe787f6879c7e38a6b8a64243184ab3]
-
-Signed-off-by: Khem Raj <raj.khem@gmail.com>
----
- Include/cpython/pyatomic.h                                  | 2 +-
- Include/pyport.h                                            | 2 +-
- Lib/test/test_cext/setup.py                                 | 6 ++++++
- .../C_API/2026-07-24-22-30-40.gh-issue-154643.z-ZutK.rst    | 2 ++
- 4 files changed, 10 insertions(+), 2 deletions(-)
- create mode 100644 Misc/NEWS.d/next/C_API/2026-07-24-22-30-40.gh-issue-154643.z-ZutK.rst
-
-diff --git a/Include/cpython/pyatomic.h b/Include/cpython/pyatomic.h
-index 71a76bdc82ce475..0a11f7781f07e00 100644
---- a/Include/cpython/pyatomic.h
-+++ b/Include/cpython/pyatomic.h
-@@ -585,7 +585,7 @@ static inline void _Py_atomic_fence_release(void);
- #  define Py_ATOMIC_GCC_H
- #  include "pyatomic_gcc.h"
- #  undef Py_ATOMIC_GCC_H
--#elif _Py_STDC_VERSION >= 201112L && !defined(__STDC_NO_ATOMICS__)
-+#elif defined(_Py_STDC_VERSION) && _Py_STDC_VERSION >= 201112L && !defined(__STDC_NO_ATOMICS__)
- #  define Py_ATOMIC_STD_H
- #  include "pyatomic_std.h"
- #  undef Py_ATOMIC_STD_H
-diff --git a/Include/pyport.h b/Include/pyport.h
-index 6bf011e87709cc0..44d76511fbffbe2 100644
---- a/Include/pyport.h
-+++ b/Include/pyport.h
-@@ -491,7 +491,7 @@ extern "C" {
- #ifdef WITH_THREAD
- #  ifdef thread_local
- #    define _Py_thread_local thread_local
--#  elif _Py_STDC_VERSION >= 201112L && !defined(__STDC_NO_THREADS__)
-+#  elif defined(_Py_STDC_VERSION) && _Py_STDC_VERSION >= 201112L && !defined(__STDC_NO_THREADS__)
- #    define _Py_thread_local _Thread_local
- #  elif defined(_MSC_VER)  /* AKA NT_THREADS */
- #    define _Py_thread_local __declspec(thread)
-diff --git a/Lib/test/test_cext/setup.py b/Lib/test/test_cext/setup.py
-index 10a3887931932ac..3b613ee729f52c4 100644
---- a/Lib/test/test_cext/setup.py
-+++ b/Lib/test/test_cext/setup.py
-@@ -42,6 +42,9 @@
- 
-         # Ask for strict(er) compliance with the standard
-         '-pedantic-errors',
-+
-+        # gh-154643: Headers should not use undefined macros in #if
-+        '-Werror=undef',
-     ]
-     if not support.Py_GIL_DISABLED:
-         PUBLIC_CFLAGS.append(
-@@ -94,6 +97,9 @@
- 
-         # We also use `long long`, a C++11 feature we can enable individually.
-         '-Wno-long-long',
-+
-+        # gh-154643: Headers should not use undefined macros in #if
-+        '-Werror=undef',
-     ]
-     INTERNAL_CXXFLAGS = [
-         # Do not complain about unused parameteres in the internal C API
-diff --git a/Misc/NEWS.d/next/C_API/2026-07-24-22-30-40.gh-issue-154643.z-ZutK.rst b/Misc/NEWS.d/next/C_API/2026-07-24-22-30-40.gh-issue-154643.z-ZutK.rst
-new file mode 100644
-index 000000000000000..17c2a58555e7ae9
---- /dev/null
-+++ b/Misc/NEWS.d/next/C_API/2026-07-24-22-30-40.gh-issue-154643.z-ZutK.rst
-@@ -0,0 +1,2 @@
-+In ``pyport.h`` and ``pyatomic.h`` don't use ``_Py_STDC_VERSION`` when it is
-+not defined, fixing build errors for C or C++ code built with ``-Werror=undef``.
diff --git a/meta/recipes-devtools/python/python3/0001-3.15-gh-158097-Make-test_staggered_race_with_eager_t.patch b/meta/recipes-devtools/python/python3/0001-3.15-gh-158097-Make-test_staggered_race_with_eager_t.patch
deleted file mode 100644
index ae2b34fbed..0000000000
--- a/meta/recipes-devtools/python/python3/0001-3.15-gh-158097-Make-test_staggered_race_with_eager_t.patch
+++ /dev/null
@@ -1,63 +0,0 @@
-From 39aa513a688c08af3565d2b25889fcb9bc4c5035 Mon Sep 17 00:00:00 2001
-From: "Miss Islington (bot)"
- <31488909+miss-islington@users.noreply.github.com>
-Date: Mon, 2 Nov 2026 15:44:05 -0800
-Subject: [PATCH] [3.15] gh-158097: Make test_staggered_race_with_eager_tasks
- deterministic (GH-158469) (#161223)
-
-gh-158097: Make test_staggered_race_with_eager_tasks deterministic (GH-158469)
-
-* gh-158097: Make test_staggered_race_with_eager_tasks deterministic
-
-staggered_race() awaits the coroutines it is given inline, so the
-"await asyncio.sleep(0)" in the test's fail() helper suspended the
-run_one_coro() task running it and left a scheduled resumption behind.
-If the asyncio.sleep(1) winner (started 0.25s late by the stagger delay)
-completes before that resumption runs, the winner's cancel() sets
-_must_cancel and the resumption throws CancelledError into fail(), so
-excs[2] reports a CancelledError instead of a ValueError.
-
-Pending timers are only moved onto the ready queue at the top of
-BaseEventLoop._run_once() and are appended after the handles already
-queued, so the t=0.50s stagger timer and the t=1.25s sleep(1) timer run
-in due-time order.  When both are due in the same _run_once() - which is
-what a busy CI machine causes - the stagger timer starts fail(), which
-immediately suspends again, and the very next handle is the winner.
-
-Raise straight away instead, so the ValueError is stored in excs[2] in
-the same step that starts the coroutine and there is no longer a
-scheduled resumption for a cancellation to overtake.  The outcome no
-longer depends on the event loop getting another iteration.
-
-* Update Lib/test/test_asyncio/test_eager_task_factory.py
-
-* Delete Misc/NEWS.d/next/Tests/2026-09-30-00-00-00.gh-issue-158097.pcB3mO.rst
-
----------
-(cherry picked from commit 3945eaf2fcd9cbc3f3061275bd29751c8b2e7d3b)
-
-Co-authored-by: Abhinav <alpha9coder@gmail.com>
-Co-authored-by: abhinav-phi <abhinav-phi@users.noreply.github.com>
-Co-authored-by: Andrew Svetlov <andrew.svetlov@gmail.com>
-
-Upstream-Status: Backport [https://github.com/python/cpython/commit/39aa513a688c08af3565d2b25889fcb9bc4c5035]
-Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
----
- Lib/test/test_asyncio/test_eager_task_factory.py | 4 +++-
- 1 file changed, 3 insertions(+), 1 deletion(-)
-
-diff --git a/Lib/test/test_asyncio/test_eager_task_factory.py b/Lib/test/test_asyncio/test_eager_task_factory.py
-index 0561b54a3f19c66..72bceb8c31441ba 100644
---- a/Lib/test/test_asyncio/test_eager_task_factory.py
-+++ b/Lib/test/test_asyncio/test_eager_task_factory.py
-@@ -217,7 +217,9 @@ def test_staggered_race_with_eager_tasks(self):
-         # See https://github.com/python/cpython/issues/124309
- 
-         async def fail():
--            await asyncio.sleep(0)
-+            # Raise without suspending: staggered_race() cancels unfinished
-+            # coroutines once another one wins, so yielding first could turn
-+            # this into a CancelledError when the event loop is busy.
-             raise ValueError("no good")
- 
-         async def blocked():
diff --git a/meta/recipes-devtools/python/python3/0001-3.15-gh-160704-Restore-C11-C17-static_assert-fallback.patch b/meta/recipes-devtools/python/python3/0001-3.15-gh-160704-Restore-C11-C17-static_assert-fallback.patch
deleted file mode 100644
index ac8a5bcd75..0000000000
--- a/meta/recipes-devtools/python/python3/0001-3.15-gh-160704-Restore-C11-C17-static_assert-fallback.patch
+++ /dev/null
@@ -1,50 +0,0 @@
-From 9b6a1a1abf3febbe7ce24dd6fc46c846e544a480 Mon Sep 17 00:00:00 2001
-From: "Miss Islington (bot)"
- <31488909+miss-islington@users.noreply.github.com>
-Date: Wed, 28 Oct 2026 07:56:04 -0700
-Subject: [PATCH] [3.15] gh-160704: Restore C11-C17 `static_assert` fallback
- (GH-160705) (GH-160825)
-
-gh-160704: Restore C11-C17 `static_assert` fallback (GH-160705)
-
-`_Py_STDC_VERSION` needs to be defined before its value can be checked.
-In 8335bcbf26b (gh-160208: Add a private wrapper around __STDC_VERSION__
-(GH-160376), 2026-10-23), the condition `defined(_Py_STDC_VERSION)` is
-incorrectly negated, which prevents the fallback definition of
-`static_assert` in C11-C17 builds and causes a build error when building
-with an old C library that does not define `static_assert`.
-(cherry picked from commit a7ac7a8175ff64c2848f54644f5449ad44466a62)
-
-Signed-off-by: Ruoyu Zhong <zhongruoyu@outlook.com>
-Co-authored-by: Ruoyu Zhong <zhongruoyu@outlook.com>
-
-Upstream-Status: Backport [https://github.com/python/cpython/commit/9b6a1a1abf3febbe7ce24dd6fc46c846e544a480]
-
-Signed-off-by: Khem Raj <raj.khem@gmail.com>
----
- Include/pymacro.h                                               | 2 +-
- .../next/Build/2026-10-26-21-00-00.gh-issue-160704.ZRYLKF.rst   | 2 ++
- 2 files changed, 3 insertions(+), 1 deletion(-)
- create mode 100644 Misc/NEWS.d/next/Build/2026-10-26-21-00-00.gh-issue-160704.ZRYLKF.rst
-
-diff --git a/Include/pymacro.h b/Include/pymacro.h
-index 29d20953235651b..5f1ee98dd3ff46c 100644
---- a/Include/pymacro.h
-+++ b/Include/pymacro.h
-@@ -25,7 +25,7 @@
- // behaviour. So only define if building as C, not C++ (if __cplusplus is
- // not defined), and only for C11-17.
- #if !defined(static_assert) && (defined(__GNUC__) || defined(__clang__)) \
--     && !defined(_Py_STDC_VERSION) \
-+     && defined(_Py_STDC_VERSION) \
-      && _Py_STDC_VERSION >= 201112L && _Py_STDC_VERSION <= 201710L
- #  define static_assert _Static_assert
- #endif
-diff --git a/Misc/NEWS.d/next/Build/2026-10-26-21-00-00.gh-issue-160704.ZRYLKF.rst b/Misc/NEWS.d/next/Build/2026-10-26-21-00-00.gh-issue-160704.ZRYLKF.rst
-new file mode 100644
-index 000000000000000..330415c155cd89a
---- /dev/null
-+++ b/Misc/NEWS.d/next/Build/2026-10-26-21-00-00.gh-issue-160704.ZRYLKF.rst
-@@ -0,0 +1,2 @@
-+Fix C11-C17 builds with old C library headers that do not define
-+``static_assert``, including glibc versions older than 2.16.
diff --git a/meta/recipes-devtools/python/python3/0001-3.15-gh-160924-Don-t-run-the-build-Python-with-RUNSH.patch b/meta/recipes-devtools/python/python3/0001-3.15-gh-160924-Don-t-run-the-build-Python-with-RUNSH.patch
deleted file mode 100644
index 727073ab30..0000000000
--- a/meta/recipes-devtools/python/python3/0001-3.15-gh-160924-Don-t-run-the-build-Python-with-RUNSH.patch
+++ /dev/null
@@ -1,205 +0,0 @@
-From 23c52794850d45001fb56351d0f4309c7b5d7bcb Mon Sep 17 00:00:00 2001
-From: =?UTF-8?q?Ahmed=20Semih=20=C3=96zmekik?= <ahmed-semih@outlook.com>
-Date: Mon, 9 Nov 2026 18:13:53 +0300
-Subject: [PATCH] [3.15] gh-160924: Don't run the build Python with RUNSHARED
- when cross-compiling (GH-161321) (#161659)
-
-When cross-compiling, `PYTHON_FOR_BUILD` uses the interpreter specified
-by `--with-build-python`. With `--enable-shared`, running it with
-`RUNSHARED` adds the target build directory to `LD_LIBRARY_PATH`. A
-shared build Python can then load the target's `libpython` instead of
-its own, failing if the target uses an incompatible libc or architecture.
-
-Introduce `RUNSHARED_FOR_BUILD`, set to `$(RUNSHARED)` for native builds
-and empty for cross builds, and use it for `PYTHON_FOR_BUILD` invocations
-during building and installation.
-
-Leave `RUNSHARED` unchanged for PGO profiling (gh-141926) and
-`TESTPYTHON`, which uses `HOSTRUNNER` to launch the target interpreter.
-
-(cherry picked from commit 72718034979bf81a39817b76bfed53838982bddf)
-
-Upstream-Status: Backport [https://github.com/python/cpython/commit/23c52794850d45001fb56351d0f4309c7b5d7bcb]
-
-Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
----
- Makefile.pre.in                               | 23 ++++++++++---------
- ...-11-04-15-00-00.gh-issue-160924.WQgVVh.rst |  3 +++
- configure                                     |  6 +++++
- configure.ac                                  |  5 ++++
- 4 files changed, 26 insertions(+), 11 deletions(-)
- create mode 100644 Misc/NEWS.d/next/Build/2026-11-04-15-00-00.gh-issue-160924.WQgVVh.rst
-
-diff --git a/Makefile.pre.in b/Makefile.pre.in
-index b5d31640ec0..5ab9a055a20 100644
---- a/Makefile.pre.in
-+++ b/Makefile.pre.in
-@@ -226,6 +226,7 @@ LIPO_INTEL64_FLAGS=@LIPO_INTEL64_FLAGS@
- 
- # Environment to run shared python without installed libraries
- RUNSHARED=       @RUNSHARED@
-+RUNSHARED_FOR_BUILD= @RUNSHARED_FOR_BUILD@
- 
- # ensurepip options
- ENSUREPIP=      @ENSUREPIP@
-@@ -1010,7 +1011,7 @@ $(BUILDPYTHON):	Programs/python.o $(LINK_PYTHON_DEPS)
- 	$(LINKCC) $(PY_CORE_EXE_LDFLAGS) $(LINKFORSHARED) -o $@ Programs/python.o $(LINK_PYTHON_OBJS) $(LIBS) $(MODLIBS) $(SYSLIBS)
- 
- platform: $(PYTHON_FOR_BUILD_DEPS) pybuilddir.txt
--	$(RUNSHARED) $(PYTHON_FOR_BUILD) -c 'import sys ; from sysconfig import get_platform ; print("%s-%d.%d" % (get_platform(), *sys.version_info[:2]))' >platform
-+	$(RUNSHARED_FOR_BUILD) $(PYTHON_FOR_BUILD) -c 'import sys ; from sysconfig import get_platform ; print("%s-%d.%d" % (get_platform(), *sys.version_info[:2]))' >platform
- 
- # Create build directory and generate the sysconfig build-time data there.
- # pybuilddir.txt contains the name of the build dir and is used for
-@@ -1021,7 +1022,7 @@ platform: $(PYTHON_FOR_BUILD_DEPS) pybuilddir.txt
- # or removed in case of failure.
- pybuilddir.txt: $(PYTHON_FOR_BUILD_DEPS)
- 	@echo "none" > ./pybuilddir.txt
--	$(RUNSHARED) $(PYTHON_FOR_BUILD) -S -X pathconfig_warnings=0 -m sysconfig --generate-posix-vars ;\
-+	$(RUNSHARED_FOR_BUILD) $(PYTHON_FOR_BUILD) -S -X pathconfig_warnings=0 -m sysconfig --generate-posix-vars ;\
- 	if test $$? -ne 0 ; then \
- 		echo "generate-posix-vars failed" ; \
- 		rm -f ./pybuilddir.txt ; \
-@@ -1029,7 +1030,7 @@ pybuilddir.txt: $(PYTHON_FOR_BUILD_DEPS)
- 	fi
- 
- build-details.json: pybuilddir.txt
--	$(RUNSHARED) $(PYTHON_FOR_BUILD) $(srcdir)/Tools/build/generate-build-details.py `cat pybuilddir.txt`/build-details.json
-+	$(RUNSHARED_FOR_BUILD) $(PYTHON_FOR_BUILD) $(srcdir)/Tools/build/generate-build-details.py `cat pybuilddir.txt`/build-details.json
- 
- # Build static library
- $(LIBRARY): $(LIBRARY_OBJS)
-@@ -1637,11 +1638,11 @@ sharedmods: $(SHAREDMODS) pybuilddir.txt
- .PHONY: checksharedmods
- checksharedmods: sharedmods $(PYTHON_FOR_BUILD_DEPS) $(BUILDPYTHON)
- 	@if [ -n "@MISSING_STDLIB_CONFIG@" ]; then \
--		$(RUNSHARED) $(PYTHON_FOR_BUILD) $(srcdir)/Tools/build/check_extension_modules.py --generate-missing-stdlib-info --with-missing-stdlib-config="@MISSING_STDLIB_CONFIG@"; \
-+		$(RUNSHARED_FOR_BUILD) $(PYTHON_FOR_BUILD) $(srcdir)/Tools/build/check_extension_modules.py --generate-missing-stdlib-info --with-missing-stdlib-config="@MISSING_STDLIB_CONFIG@"; \
- 	else \
--		$(RUNSHARED) $(PYTHON_FOR_BUILD) $(srcdir)/Tools/build/check_extension_modules.py --generate-missing-stdlib-info; \
-+		$(RUNSHARED_FOR_BUILD) $(PYTHON_FOR_BUILD) $(srcdir)/Tools/build/check_extension_modules.py --generate-missing-stdlib-info; \
- 	fi
--	@$(RUNSHARED) $(PYTHON_FOR_BUILD) $(srcdir)/Tools/build/check_extension_modules.py
-+	@$(RUNSHARED_FOR_BUILD) $(PYTHON_FOR_BUILD) $(srcdir)/Tools/build/check_extension_modules.py
- 
- .PHONY: rundsymutil
- rundsymutil: sharedmods $(PYTHON_FOR_BUILD_DEPS) $(BUILDPYTHON)
-@@ -2448,7 +2449,7 @@ install: @FRAMEWORKINSTALLFIRST@ @INSTALLTARGETS@ @FRAMEWORKINSTALLLAST@
- 			upgrade) ensurepip="--upgrade" ;; \
- 			install|*) ensurepip="" ;; \
- 		esac; \
--		$(RUNSHARED) $(PYTHON_FOR_BUILD) -m ensurepip \
-+		$(RUNSHARED_FOR_BUILD) $(PYTHON_FOR_BUILD) -m ensurepip \
- 			$$ensurepip --root=$(DESTDIR)/ ; \
- 	fi
- 
-@@ -2459,7 +2460,7 @@ altinstall: commoninstall
- 			upgrade) ensurepip="--altinstall --upgrade" ;; \
- 			install|*) ensurepip="--altinstall" ;; \
- 		esac; \
--		$(RUNSHARED) $(PYTHON_FOR_BUILD) -m ensurepip \
-+		$(RUNSHARED_FOR_BUILD) $(PYTHON_FOR_BUILD) -m ensurepip \
- 			$$ensurepip --root=$(DESTDIR)/ ; \
- 	fi
- 
-@@ -2925,12 +2926,12 @@ libinstall:	all $(srcdir)/Modules/xxmodule.c
- 		patch --force --reject-file "$(abs_builddir)/app-store-compliance.rej" --strip 2 --directory "$(DESTDIR)$(LIBDEST)" --input "$(abs_srcdir)/$(APP_STORE_COMPLIANCE_PATCH)" || true ; \
- 	fi
- 	@ # Build PYC files for the 3 optimization levels (0, 1, 2)
--	-PYTHONPATH=$(DESTDIR)$(LIBDEST) $(RUNSHARED) \
-+	-PYTHONPATH=$(DESTDIR)$(LIBDEST) $(RUNSHARED_FOR_BUILD) \
- 		$(PYTHON_FOR_BUILD) -Wi $(DESTDIR)$(LIBDEST)/compileall.py \
- 		-o 0 -o 1 -o 2 $(COMPILEALL_OPTS) -d $(LIBDEST) -f \
- 		-x 'bad_coding|badsyntax|site-packages' \
- 		$(DESTDIR)$(LIBDEST)
--	-PYTHONPATH=$(DESTDIR)$(LIBDEST) $(RUNSHARED) \
-+	-PYTHONPATH=$(DESTDIR)$(LIBDEST) $(RUNSHARED_FOR_BUILD) \
- 		$(PYTHON_FOR_BUILD) -Wi $(DESTDIR)$(LIBDEST)/compileall.py \
- 		-o 0 -o 1 -o 2 $(COMPILEALL_OPTS) -d $(LIBDEST)/site-packages -f \
- 		-x badsyntax $(DESTDIR)$(LIBDEST)/site-packages
-@@ -3147,7 +3148,7 @@ frameworkinstallunversionedstructure:	$(LDLIBRARY)
- 		rm -rf $(DESTDIR)$(PYTHONFRAMEWORKPREFIX)/include; \
- 	fi
- 	$(INSTALL) -d -m $(DIRMODE) $(DESTDIR)$(PYTHONFRAMEWORKINSTALLDIR)
--	sed 's/%VERSION%/'"`$(RUNSHARED) $(PYTHON_FOR_BUILD) -c 'import platform; print(platform.python_version())'`"'/g' < $(RESSRCDIR)/Info.plist > $(DESTDIR)$(PYTHONFRAMEWORKINSTALLDIR)/Info.plist
-+	sed 's/%VERSION%/'"`$(RUNSHARED_FOR_BUILD) $(PYTHON_FOR_BUILD) -c 'import platform; print(platform.python_version())'`"'/g' < $(RESSRCDIR)/Info.plist > $(DESTDIR)$(PYTHONFRAMEWORKINSTALLDIR)/Info.plist
- 	$(INSTALL_SHARED) $(LDLIBRARY) $(DESTDIR)$(PYTHONFRAMEWORKPREFIX)/$(LDLIBRARY)
- 	$(INSTALL) -d -m $(DIRMODE) $(DESTDIR)$(LIBDIR)
- 	$(LN) -fs "../$(LDLIBRARY)" "$(DESTDIR)$(prefix)/lib/libpython$(LDVERSION).dylib"
-diff --git a/Misc/NEWS.d/next/Build/2026-11-04-15-00-00.gh-issue-160924.WQgVVh.rst b/Misc/NEWS.d/next/Build/2026-11-04-15-00-00.gh-issue-160924.WQgVVh.rst
-new file mode 100644
-index 00000000000..2817321dc7e
---- /dev/null
-+++ b/Misc/NEWS.d/next/Build/2026-11-04-15-00-00.gh-issue-160924.WQgVVh.rst
-@@ -0,0 +1,3 @@
-+Fix cross-compilation failures with ``--enable-shared`` caused by the
-+build Python loading the target's ``libpython`` through the shared-library
-+search path (such as musl from glibc).
-diff --git a/configure b/configure
-index dfafbf56835..c7fb08214e1 100755
---- a/configure
-+++ b/configure
-@@ -1029,6 +1029,7 @@ CONFIG_ARGS
- SOVERSION
- VERSION
- PYTHON_FOR_REGEN
-+RUNSHARED_FOR_BUILD
- PYTHON_FOR_BUILD_DEPS
- FREEZE_MODULE_DEPS
- FREEZE_MODULE
-@@ -3832,6 +3833,9 @@ then :
-     FREEZE_MODULE='$(FREEZE_MODULE_BOOTSTRAP)'
-     FREEZE_MODULE_DEPS='$(FREEZE_MODULE_BOOTSTRAP_DEPS)'
-     PYTHON_FOR_BUILD_DEPS=''
-+    # The build Python is a separate interpreter. RUNSHARED would make it
-+    # load the in-tree libpython, which may need a different libc.
-+    RUNSHARED_FOR_BUILD=''
- 
- else case e in #(
-   e)
-@@ -3840,6 +3844,7 @@ else case e in #(
-     FREEZE_MODULE='$(PYTHON_FOR_FREEZE) $(srcdir)/Programs/_freeze_module.py'
-     FREEZE_MODULE_DEPS="_bootstrap_python \$(srcdir)/Programs/_freeze_module.py"
-     PYTHON_FOR_BUILD_DEPS='$(BUILDPYTHON)'
-+    RUNSHARED_FOR_BUILD='$(RUNSHARED)'
- 
-  ;;
- esac
-@@ -3850,6 +3855,7 @@ fi
- 
- 
- 
-+
- for ac_prog in python$PACKAGE_VERSION python3.15 python3.14 python3.13 python3.12 python3.11 python3.10 python3 python
- do
-   # Extract the first word of "$ac_prog", so it can be a program name with args.
-diff --git a/configure.ac b/configure.ac
-index 8a74fd8a9bf..625ccd166e3 100644
---- a/configure.ac
-+++ b/configure.ac
-@@ -194,6 +194,9 @@ AS_VAR_IF([cross_compiling], [yes],
-     FREEZE_MODULE='$(FREEZE_MODULE_BOOTSTRAP)'
-     FREEZE_MODULE_DEPS='$(FREEZE_MODULE_BOOTSTRAP_DEPS)'
-     PYTHON_FOR_BUILD_DEPS=''
-+    # The build Python is a separate interpreter. RUNSHARED would make it
-+    # load the in-tree libpython, which may need a different libc.
-+    RUNSHARED_FOR_BUILD=''
-   ],
-   [
-     dnl internal build tools also depend on Programs/_freeze_module and _bootstrap_python.
-@@ -202,6 +205,7 @@ AS_VAR_IF([cross_compiling], [yes],
-     FREEZE_MODULE='$(PYTHON_FOR_FREEZE) $(srcdir)/Programs/_freeze_module.py'
-     FREEZE_MODULE_DEPS="_bootstrap_python \$(srcdir)/Programs/_freeze_module.py"
-     PYTHON_FOR_BUILD_DEPS='$(BUILDPYTHON)'
-+    RUNSHARED_FOR_BUILD='$(RUNSHARED)'
-   ]
- )
- AC_SUBST([FREEZE_MODULE_BOOTSTRAP])
-@@ -209,6 +213,7 @@ AC_SUBST([FREEZE_MODULE_BOOTSTRAP_DEPS])
- AC_SUBST([FREEZE_MODULE])
- AC_SUBST([FREEZE_MODULE_DEPS])
- AC_SUBST([PYTHON_FOR_BUILD_DEPS])
-+AC_SUBST([RUNSHARED_FOR_BUILD])
- 
- AC_CHECK_PROGS([PYTHON_FOR_REGEN],
-   [python$PACKAGE_VERSION python3.15 python3.14 python3.13 python3.12 python3.11 python3.10 python3 python],
diff --git a/meta/recipes-devtools/python/python3/0001-gh-160881-Fix-test_is_python_process_non_python_subp.patch b/meta/recipes-devtools/python/python3/0001-gh-160881-Fix-test_is_python_process_non_python_subp.patch
deleted file mode 100644
index 581dad9b2e..0000000000
--- a/meta/recipes-devtools/python/python3/0001-gh-160881-Fix-test_is_python_process_non_python_subp.patch
+++ /dev/null
@@ -1,50 +0,0 @@
-From 1db73a72041cdbbeb4ddef01595f25129a8138f7 Mon Sep 17 00:00:00 2001
-From: Tom Greenslade <thomgree@cisco.com>
-Date: Thu, 29 Oct 2026 14:17:40 +0000
-Subject: [PATCH] gh-160881: Fix test_is_python_process_non_python_subprocess
- with multicall sleep
-
-_wait_for_process_exec() waited for /proc/{pid}/exe to be named "sleep",
-which never happens when sleep is a multicall binary (BusyBox on Alpine,
-coreutils-single on RHEL UBI9). Wait instead until the child's executable
-differs from the parent's, which means the child has called exec().
-
-Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
-
-Upstream-Status: Submitted [https://github.com/python/cpython/pull/160901]
-Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
----
- .../test_sampling_profiler/test_children.py            | 10 ++++++----
- 1 file changed, 6 insertions(+), 4 deletions(-)
-
-diff --git a/Lib/test/test_profiling/test_sampling_profiler/test_children.py b/Lib/test/test_profiling/test_sampling_profiler/test_children.py
-index 4b27c6dbb1896c1..9a8d529c4b82444 100644
---- a/Lib/test/test_profiling/test_sampling_profiler/test_children.py
-+++ b/Lib/test/test_profiling/test_sampling_profiler/test_children.py
-@@ -85,12 +85,14 @@ def reader():
-     return result[0]
- 
- 
--def _wait_for_process_exec(proc, name, timeout):
-+def _wait_for_process_exec(proc, timeout):
-     # Wait until a child process calls exec() to replace the forked process
--    # executable. Raise AssertionError on timeout.
-+    # executable. Don't check the executable name: it can be a multicall
-+    # binary such as /bin/busybox. Raise AssertionError on timeout.
-+    parent_exe = os.readlink("/proc/self/exe")
-     for _ in sleeping_retry(timeout, max_delay=0.1):
-         exe = os.readlink(f"/proc/{proc.pid}/exe")
--        if os.path.basename(exe) == name:
-+        if exe != parent_exe:
-             break
- 
- 
-@@ -625,7 +627,7 @@ def test_is_python_process_non_python_subprocess(self):
-         )
- 
-         try:
--            _wait_for_process_exec(proc, "sleep", SHORT_TIMEOUT)
-+            _wait_for_process_exec(proc, SHORT_TIMEOUT)
- 
-             self.assertFalse(
-                 is_python_process(proc.pid),
diff --git a/meta/recipes-devtools/python/python3_3.15.2.bb b/meta/recipes-devtools/python/python3_3.15.3.bb
similarity index 97%
rename from meta/recipes-devtools/python/python3_3.15.2.bb
rename to meta/recipes-devtools/python/python3_3.15.3.bb
index 6eb7416375..410756f545 100644
--- a/meta/recipes-devtools/python/python3_3.15.2.bb
+++ b/meta/recipes-devtools/python/python3_3.15.3.bb
@@ -20,18 +20,13 @@ SRC_URI = "http://www.python.org/ftp/python/${PV}/Python-${PV}.tar.xz \
            file://0001-Avoid-shebang-overflow-on-python-config.py.patch \
            file://0001-Update-test_sysconfig-for-posix_user-purelib.patch \
            file://0001-prefer-valid-entrypoints.patch \
-           file://0001-3.15-gh-158097-Make-test_staggered_race_with_eager_t.patch \
-           file://0001-3.15-gh-160924-Don-t-run-the-build-Python-with-RUNSH.patch \
-           file://0001-gh-160881-Fix-test_is_python_process_non_python_subp.patch \
-           file://0001-3.15-gh-160704-Restore-C11-C17-static_assert-fallback.patch \
-           file://0001-3.15-gh-154643-Only-use-_Py_STDC_VERSION-when-defined.patch \
            file://no-compile-pyc.patch \
            "
 SRC_URI:append:class-native = " \
            file://0001-Lib-sysconfig.py-use-prefix-value-from-build-configu.patch \
            "
 
-SRC_URI[sha256sum] = "8b5536d280142ecf6cdfe15d12a21ba1c65e300bbf7b28a8d0cdb849575797de"
+SRC_URI[sha256sum] = "56662f9aa410e0477977b21dcda5f81884e5e0083c915e7259d2f4ccde4fb1a8"
 
 # exclude pre-releases for both python 2.x and 3.x
 UPSTREAM_CHECK_REGEX = "[Pp]ython-(?P<pver>\d+(\.\d+)+).tar"
