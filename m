Received: from mta-65-225.siemens.flowmailer.net (mta-65-225.siemens.flowmailer.net [185.136.65.225])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.1953.1796587182271279786
 for <openembedded-core@lists.openembedded.org>;
 Sun, 06 Dec 2026 11:59:43 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=peter.marko@siemens.com header.s=fm1 header.b=XqMIBHEA;
 spf=pass (domain: rts-flowmailer.siemens.com, ip: 185.136.65.225, mailfrom: fm-256628-20261206195939dae4fba5fe000207d1-ozo6fv@rts-flowmailer.siemens.com)
Received: by mta-65-225.siemens.flowmailer.net with ESMTPSA id 20261206195939dae4fba5fe000207d1
        for <openembedded-core@lists.openembedded.org>;
        Sun, 06 Dec 2026 20:59:39 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm1;
 d=siemens.com; i=peter.marko@siemens.com;
 h=from:from:sender:to:to:cc:cc:subject:subject:content-type:content-type:content-transfer-encoding:content-transfer-encoding:Date:Message-ID:MIME-Version;
 bh=XfeQOB6gC3KZLlWlbgM7j8jojlOD+RgykCdlgoBPZSg=;
 b=XqMIBHEAprI7Gu/zhEMzrrZto/O0j/bRBpnmnxxZDQjv3KlGycSmBzEGUSA67IZoTmuMra
 V9NQxcuQU1GnluiEL8L1RpyczdN3ib4XmftZriewC1sHgSTMBYq1gYY9CyrxDN5Elsbz8GDS
 hjYgK3jfHOMts35ZdT3P+oIdTrezXL2SPKODw2AeX4WynuY7TmkmTfDkIBB1gf/O9/zzLAK2
 yMGG0COcj6zZEJ/mlyJDRkgjXO8CaoNA/LcbNE6m1/BK3RV1ru2GrdO1IiuN8LKnW4y+r5wp
 BmkfY+0eAnJUIImaBIP0eWf06xVDUlRJV7RA2hvIsNdJxmWGkYi2mU8Q==;
From: Peter Marko <peter.marko@siemens.com>
To: openembedded-core@lists.openembedded.org
Cc: Peter Marko <peter.marko@siemens.com>
Subject: [scarthgap][PATCH 1/4] gcc: patch CVE-2026-125709
Date: Sun,  6 Dec 2026 20:59:19 +0100
Message-ID: <20261206195927.2977573-1-peter.marko@siemens.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Flowmailer-Platform: Siemens
Feedback-ID: 519:519-256628:519-21489:flowmailer
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sun, 06 Dec 2026 19:59:49 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252133
Content-Type: text/plain; charset="utf-8"

From: Peter Marko <peter.marko@siemens.com>

Pick patch per [1] and [2].

Note that we have taken only ithe first patch, not the two follow-ups.
Also gcc project picked only the first to gcc-16 branch and the third
patch also modifies ABI.

[1] https://gcc.gnu.org/bugzilla/show_bug.cgi?id=118099#c3
[2] https://security-tracker.debian.org/tracker/CVE-2026-125709

Signed-off-by: Peter Marko <peter.marko@siemens.com>
---
 meta/recipes-devtools/gcc/gcc-13.5.inc        |   1 +
 .../gcc/gcc/0029-CVE-2026-125709.patch        | 374 ++++++++++++++++++
 2 files changed, 375 insertions(+)
 create mode 100644 meta/recipes-devtools/gcc/gcc/0029-CVE-2026-125709.patch

diff --git a/meta/recipes-devtools/gcc/gcc-13.5.inc b/meta/recipes-devtools/gcc/gcc-13.5.inc
index 2de17a41770..3a61f42d672 100644
--- a/meta/recipes-devtools/gcc/gcc-13.5.inc
+++ b/meta/recipes-devtools/gcc/gcc-13.5.inc
@@ -67,6 +67,7 @@ SRC_URI = "${BASEURI} \
            file://0025-gcc-testsuite-tweaks-for-mips-OE.patch \
            file://0027-Fix-gcc-vect-module-testcases.patch \
            file://0028-CVE-2026-102010.patch \
+           file://0029-CVE-2026-125709.patch \
 "
 SRC_URI[sha256sum] = "ec3df0015ed01411f91f9a9cd5b4da3070eb1222b02fadf4133c30c090399855"
 
diff --git a/meta/recipes-devtools/gcc/gcc/0029-CVE-2026-125709.patch b/meta/recipes-devtools/gcc/gcc/0029-CVE-2026-125709.patch
new file mode 100644
index 00000000000..39ecffcfdb1
--- /dev/null
+++ b/meta/recipes-devtools/gcc/gcc/0029-CVE-2026-125709.patch
@@ -0,0 +1,374 @@
+From 68b1b9056c70acb31f2964963b51c480ff820602 Mon Sep 17 00:00:00 2001
+From: Jonathan Wakely <jwakely@redhat.com>
+Date: Wed, 28 Oct 2026 10:34:17 +0000
+Subject: [PATCH] libstdc++: Fix buffer overflows in basic_filebuf::overflow
+ [PR118099]
+MIME-Version: 1.0
+Content-Type: text/plain; charset=UTF-8
+Content-Transfer-Encoding: 8bit
+
+If we fail to write the content of the buffer after inserting the
+overflow character into the end of it, then remove that overflow
+character before propagating the error back to the caller. Without this,
+the caller is left with pptr set past epptr, and successive calls to
+overflow will write further past the end of the managed buffer with each
+failure.
+
+The new 118099-codecvt.cc tests were assisted by an LLM because I was
+too lazy to remember how to write codecvt facets.
+
+Assisted-by: LLM
+
+libstdc++-v3/ChangeLog:
+
+	PR libstdc++/118099
+	* include/bits/fstream.tcc (basic_filebuf::overflow): Rewind the
+	put position if outputting the put area fails.
+	* testsuite/27_io/basic_filebuf/overflow/char/118099-codecvt.cc:
+	New test.
+	* testsuite/27_io/basic_filebuf/overflow/char/118099.cc: New
+	test.
+	* testsuite/27_io/basic_filebuf/overflow/wchar_t/118099-codecvt.cc:
+	New test.
+	* testsuite/27_io/basic_filebuf/overflow/wchar_t/118099.cc:
+	New test.
+
+Reviewed-by: Tomasz Kamiński <tkaminsk@redhat.com>
+(cherry picked from commit 2d296e9f024edbb49cad1f3ebb5ae34c71ea5f7a)
+
+CVE: CVE-2026-125709
+Upstream-Status: Backport [https://gcc.gnu.org/cgit/gcc/patch/?id=68b1b9056c70acb31f2964963b51c480ff820602]
+Signed-off-by: Peter Marko <peter.marko@siemens.com>
+---
+ libstdc++-v3/include/bits/fstream.tcc         |  8 ++
+ .../overflow/char/118099-codecvt.cc           | 76 +++++++++++++++++++
+ .../basic_filebuf/overflow/char/118099.cc     | 57 ++++++++++++++
+ .../overflow/wchar_t/118099-codecvt.cc        | 76 +++++++++++++++++++
+ .../basic_filebuf/overflow/wchar_t/118099.cc  | 57 ++++++++++++++
+ 5 files changed, 274 insertions(+)
+ create mode 100644 libstdc++-v3/testsuite/27_io/basic_filebuf/overflow/char/118099-codecvt.cc
+ create mode 100644 libstdc++-v3/testsuite/27_io/basic_filebuf/overflow/char/118099.cc
+ create mode 100644 libstdc++-v3/testsuite/27_io/basic_filebuf/overflow/wchar_t/118099-codecvt.cc
+ create mode 100644 libstdc++-v3/testsuite/27_io/basic_filebuf/overflow/wchar_t/118099.cc
+
+diff --git a/libstdc++-v3/include/bits/fstream.tcc b/libstdc++-v3/include/bits/fstream.tcc
+index 99aa296b83c..0d1d9491cb6 100644
+--- a/libstdc++-v3/include/bits/fstream.tcc
++++ b/libstdc++-v3/include/bits/fstream.tcc
+@@ -556,11 +556,18 @@ _GLIBCXX_BEGIN_NAMESPACE_VERSION
+             }
+ 	  if (this->pbase() < this->pptr())
+ 	    {
++	      struct _Guard {
++		~_Guard() { if (_M_p) _M_p->pbump(-1); }
++		basic_filebuf* _M_p;
++	      };
++	      _Guard __g = { };
++
+ 	      // If appropriate, append the overflow char.
+ 	      if (!__testeof)
+ 		{
+ 		  *this->pptr() = traits_type::to_char_type(__c);
+ 		  this->pbump(1);
++		  __g._M_p = this;
+ 		}
+ 
+ 	      // Convert pending sequence to external representation,
+@@ -568,6 +575,7 @@ _GLIBCXX_BEGIN_NAMESPACE_VERSION
+ 	      if (_M_convert_to_external(this->pbase(),
+ 					 this->pptr() - this->pbase()))
+ 		{
++		  __g._M_p = 0;
+ 		  _M_set_buffer(0);
+ 		  __ret = traits_type::not_eof(__c);
+ 		}
+diff --git a/libstdc++-v3/testsuite/27_io/basic_filebuf/overflow/char/118099-codecvt.cc b/libstdc++-v3/testsuite/27_io/basic_filebuf/overflow/char/118099-codecvt.cc
+new file mode 100644
+index 00000000000..e4b1106b9b8
+--- /dev/null
++++ b/libstdc++-v3/testsuite/27_io/basic_filebuf/overflow/char/118099-codecvt.cc
+@@ -0,0 +1,76 @@
++// { dg-do run }
++// { dg-require-fileio "" }
++
++// PR libstdc++/118099
++// basic_filebuf::overflow leaves streambuf in inconsistent state on I/O error
++//
++// Companion test of 118099.cc testing the throwing failure path in overflow:
++// a codecvt whose do_out always returns error makes _M_convert_to_external
++// throw after the overflow character has been written to the end of put area.
++// If the put pointer is advanced before the throw (and only rewound on the
++// non-throwing error path), a caller that catches the exception and keeps
++// writing will cause overflow(c) to write past the end of the managed buffer,
++// just like the original PR libstdc++/118099 testcase.
++
++#include <fstream>
++#include <locale>
++#include <testsuite_hooks.h>
++
++typedef char C;
++
++struct failing_codecvt : std::codecvt<C, char, std::mbstate_t>
++{
++protected:
++  result
++  do_out(state_type&, const intern_type* from, const intern_type*,
++	 const intern_type*& from_next,
++	 extern_type* to, extern_type*, extern_type*& to_next) const
++  {
++    from_next = from;
++    to_next = to;
++    return error;
++  }
++
++  bool do_always_noconv() const throw() { return false; }
++};
++
++static void
++test_pr118099_codecvt()
++{
++  const C val = C('x');
++  const C canary = ~val;
++  const int N = 8;
++  C buf[N * 2];
++  for (int i = 0; i < N * 2; ++i)
++    buf[i] = canary;
++
++  std::basic_filebuf<C> fb;
++  fb.pubimbue(std::locale(std::locale::classic(), new failing_codecvt));
++  fb.pubsetbuf(buf, N); // filebuf can use buf[0..N]
++  fb.open("tmp_118099_codecvt", std::ios_base::out | std::ios_base::trunc);
++  VERIFY( fb.is_open() );
++
++  // Libstdc++ filebuf throws ios::failure for the codecvt error,
++  // but the standard allows overflow to return eof instead.
++  // To make this test portable, we check for either kind of error.
++  bool got_error = false;
++  for (int i = 0; i < N * 2; ++i)
++    try {
++      std::char_traits<C>::int_type r = fb.sputc(val);
++      if (std::char_traits<C>::eq_int_type(r, std::char_traits<C>::eof()))
++	got_error = true;
++    } catch (const std::exception&) {
++      got_error = true;
++    }
++  VERIFY( got_error ); // a codecvt error actually happened
++
++  for (int i = 0; i < N; ++i)
++    VERIFY( buf[i] == val );
++  for (int i = N; i < N * 2; ++i)
++    VERIFY( buf[i] == canary ); // nothing was written past buf[0..N]
++}
++
++int main()
++{
++  test_pr118099_codecvt();
++}
+diff --git a/libstdc++-v3/testsuite/27_io/basic_filebuf/overflow/char/118099.cc b/libstdc++-v3/testsuite/27_io/basic_filebuf/overflow/char/118099.cc
+new file mode 100644
+index 00000000000..2407119dcb1
+--- /dev/null
++++ b/libstdc++-v3/testsuite/27_io/basic_filebuf/overflow/char/118099.cc
+@@ -0,0 +1,57 @@
++// { dg-do run }
++// { dg-require-fileio "" }
++
++// PR libstdc++/118099
++// basic_filebuf::overflow leaves streambuf in inconsistent state on I/O error
++
++#include <fstream>
++#include <testsuite_hooks.h>
++
++static void
++test_pr118099()
++{
++  typedef char C;
++
++  // Only run if /dev/full already exists as a device: probe it with a
++  // read-only open first, so we never accidentally create a regular file
++  // named /dev/full on a hypothetical system with a writable /dev.
++  {
++    std::filebuf probe;
++    if (!probe.open("/dev/full", std::ios_base::in))
++      return; // no /dev/full here: nothing to test.
++  }
++
++  const C val = C('x');
++  const C canary = ~val;
++  const int N = 8;
++  C buf[N * 2] = { };
++  for (int i = 0; i < N * 2; ++i)
++    buf[i] = canary;
++
++  std::basic_filebuf<C> fb;
++  fb.pubsetbuf(buf, N); // filebuf can use buf[0..N]
++  fb.open("/dev/full", std::ios_base::out);
++  VERIFY( fb.is_open() );
++
++  int i = 0;
++  // Keep writing until overflow happens (and fails):
++  while (fb.sputc(val) != std::char_traits<C>::eof())
++    ++i;
++  // There should have been N-1 successful calls before overflow failed:
++  VERIFY( i == (N - 1) );
++  // Overflow some more:
++  VERIFY( fb.sputc(val) == std::char_traits<C>::eof() );
++  VERIFY( fb.sputc(val) == std::char_traits<C>::eof() );
++  VERIFY( fb.sputc(val) == std::char_traits<C>::eof() );
++
++  // Verify that only the first N positions in the buffer were changed:
++  for (i = 0; i < N; ++i)
++    VERIFY( buf[i] == val );
++  for (; i < N * 2; ++i)
++    VERIFY( buf[i] == canary );
++}
++
++int main()
++{
++  test_pr118099();
++}
+diff --git a/libstdc++-v3/testsuite/27_io/basic_filebuf/overflow/wchar_t/118099-codecvt.cc b/libstdc++-v3/testsuite/27_io/basic_filebuf/overflow/wchar_t/118099-codecvt.cc
+new file mode 100644
+index 00000000000..add23cc9950
+--- /dev/null
++++ b/libstdc++-v3/testsuite/27_io/basic_filebuf/overflow/wchar_t/118099-codecvt.cc
+@@ -0,0 +1,76 @@
++// { dg-do run }
++// { dg-require-fileio "" }
++
++// PR libstdc++/118099
++// basic_filebuf::overflow leaves streambuf in inconsistent state on I/O error
++//
++// Companion test of 118099.cc testing the throwing failure path in overflow:
++// a codecvt whose do_out always returns error makes _M_convert_to_external
++// throw after the overflow character has been written to the end of put area.
++// If the put pointer is advanced before the throw (and only rewound on the
++// non-throwing error path), a caller that catches the exception and keeps
++// writing will cause overflow(c) to write past the end of the managed buffer,
++// just like the original PR libstdc++/118099 testcase.
++
++#include <fstream>
++#include <locale>
++#include <testsuite_hooks.h>
++
++typedef wchar_t C;
++
++struct failing_codecvt : std::codecvt<C, char, std::mbstate_t>
++{
++protected:
++  result
++  do_out(state_type&, const intern_type* from, const intern_type*,
++	 const intern_type*& from_next,
++	 extern_type* to, extern_type*, extern_type*& to_next) const
++  {
++    from_next = from;
++    to_next = to;
++    return error;
++  }
++
++  bool do_always_noconv() const throw() { return false; }
++};
++
++static void
++test_pr118099_codecvt()
++{
++  const C val = C('x');
++  const C canary = ~val;
++  const int N = 8;
++  C buf[N * 2];
++  for (int i = 0; i < N * 2; ++i)
++    buf[i] = canary;
++
++  std::basic_filebuf<C> fb;
++  fb.pubimbue(std::locale(std::locale::classic(), new failing_codecvt));
++  fb.pubsetbuf(buf, N); // filebuf can use buf[0..N]
++  fb.open("tmp_118099_codecvt", std::ios_base::out | std::ios_base::trunc);
++  VERIFY( fb.is_open() );
++
++  // Libstdc++ filebuf throws ios::failure for the codecvt error,
++  // but the standard allows overflow to return eof instead.
++  // To make this test portable, we check for either kind of error.
++  bool got_error = false;
++  for (int i = 0; i < N * 2; ++i)
++    try {
++      std::char_traits<C>::int_type r = fb.sputc(val);
++      if (std::char_traits<C>::eq_int_type(r, std::char_traits<C>::eof()))
++	got_error = true;
++    } catch (const std::exception&) {
++      got_error = true;
++    }
++  VERIFY( got_error ); // a codecvt error actually happened
++
++  for (int i = 0; i < N; ++i)
++    VERIFY( buf[i] == val );
++  for (int i = N; i < N * 2; ++i)
++    VERIFY( buf[i] == canary ); // nothing was written past buf[0..N]
++}
++
++int main()
++{
++  test_pr118099_codecvt();
++}
+diff --git a/libstdc++-v3/testsuite/27_io/basic_filebuf/overflow/wchar_t/118099.cc b/libstdc++-v3/testsuite/27_io/basic_filebuf/overflow/wchar_t/118099.cc
+new file mode 100644
+index 00000000000..bcbbd58ee9c
+--- /dev/null
++++ b/libstdc++-v3/testsuite/27_io/basic_filebuf/overflow/wchar_t/118099.cc
+@@ -0,0 +1,57 @@
++// { dg-do run }
++// { dg-require-fileio "" }
++
++// PR libstdc++/118099
++// basic_filebuf::overflow leaves streambuf in inconsistent state on I/O error
++
++#include <fstream>
++#include <testsuite_hooks.h>
++
++static void
++test_pr118099()
++{
++  typedef wchar_t C;
++
++  // Only run if /dev/full already exists as a device: probe it with a
++  // read-only open first, so we never accidentally create a regular file
++  // named /dev/full on a hypothetical system with a writable /dev.
++  {
++    std::filebuf probe;
++    if (!probe.open("/dev/full", std::ios_base::in))
++      return; // no /dev/full here: nothing to test.
++  }
++
++  const C val = C('x');
++  const C canary = ~val;
++  const int N = 8;
++  C buf[N * 2] = { };
++  for (int i = 0; i < N * 2; ++i)
++    buf[i] = canary;
++
++  std::basic_filebuf<C> fb;
++  fb.pubsetbuf(buf, N); // filebuf can use buf[0..N]
++  fb.open("/dev/full", std::ios_base::out);
++  VERIFY( fb.is_open() );
++
++  int i = 0;
++  // Keep writing until overflow happens (and fails):
++  while (fb.sputc(val) != std::char_traits<C>::eof())
++    ++i;
++  // There should have been N-1 successful calls before overflow failed:
++  VERIFY( i == (N - 1) );
++  // Cause some more calls to overflow, which should also fail:
++  VERIFY( fb.sputc(val) == std::char_traits<C>::eof() );
++  VERIFY( fb.sputc(val) == std::char_traits<C>::eof() );
++  VERIFY( fb.sputc(val) == std::char_traits<C>::eof() );
++
++  // Verify that only the first N positions in the buffer were changed:
++  for (i = 0; i < N; ++i)
++    VERIFY( buf[i] == val );
++  for (; i < N * 2; ++i)
++    VERIFY( buf[i] == canary );
++}
++
++int main()
++{
++  test_pr118099();
++}
