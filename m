Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.8311.1796855572395720663
 for <openembedded-core@lists.openembedded.org>;
 Wed, 09 Dec 2026 14:32:52 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=ZFg4bslg;
 spf=pass (domain: smile.fr, ip: 209.85.128.43, mailfrom: yoann.congal@smile.fr)
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bba5e17728so10507415e9.2
        for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 14:32:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1796855571; x=1797460371; darn=lists.openembedded.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=51uvB+NTB9vXahLUpJCzbSUkyfnFkN6gfTvdhG+ZBlY=;
        b=ZFg4bslg76WkwbVBR+frRr5lQj+UaZpjwhYvZBJh+l6OCfmlgFUJKmGvk0pYvdoPvR
         0p3+SdfOAjY5aQm2BEZDDvN14xYu8E2PQIpD2dOgZY8cXiHS7k+HFSCOD8zZdLW6BIT+
         9RaR/E1K41Q5T0sgMZ2rm1IgG+miYIglAPSdoV0hiT9T3PSxCXiDFz/Ui9aGZGVNwBrP
         BSUYqbOTrzuP4fbaA6gYy4tmy4fBcwM327rO2LKfu3DkFxs5jSMgHBOFt14Y6U/dkBHi
         zqoHLItJIjvt68NtxSq9/9Ou63PP6EqhTHQUeH3RnlKnNuDZ/ajBC0Pbo3WSu2Kc5YIw
         cP1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796855571; x=1797460371;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=51uvB+NTB9vXahLUpJCzbSUkyfnFkN6gfTvdhG+ZBlY=;
        b=jf4JEnj5+T/nGgzctkdwgb3YN1isWS1tzhh0PEYa3yBMJT57Q+/pVBM2Ov1IScjZtb
         o0efM0ULQ0oXACv2unCrVtMAOsKZvtdeC+rbcW+RVuhbXxelxYo5AZ51oC6Sjv9koLdZ
         uSY4XFB8b7jV1R8tKLkkJ/KB3DbmptJbt98HRWAivvjDO1lYSXD3r/nZcBk7E/aiL67p
         PBbiS1eMYMzVEMjHd39+IfbuFHBUx2zLZ4Ove2Pi65T8WYDCwfXt0+0VerzVNLRgMJAD
         hVb4iPI6HKJPwl8hzwEPyxtBuvVIme3zUdxIyvsccH7nqt2W7CkNjnILkMKXB4SwVBtR
         +Xnw==
X-Gm-Message-State: APuU4Z9cTNwhRaary1koKitc4/S4EePlMYQ2WL7Ez79sZQZtADvnw66e
	AqgA+pRdOnWz8lmtho6+sqO7eQetjrQYY5ckdl03dYbBNp2gC98NUowW3K/tlH9hFBgbajxeASB
	E2goyo5M=
X-Gm-Gg: AZFdTZeH4eK9dqa+KyrQq6FYqvrzW7IH1RcgjfMrGhDrt2eXiDpQb6A7OoKXXDw2xEJ
	NAQqKX7bLtVrRMggnIHr6dzE4ehAZSldxwT6QMfFLt8JzHSdGN0HFg51Vf24au+k3/SzErXKlqZ
	7o882SwEEIwEKh2FEpswGyLurg4LpPfSrA1iFyVyxMv6QWWCD5UD8fQiIaLCtuf6gOFvleFGG/v
	Tsv0/kekOpSUARCxxIS/IVS1qXEqgTWxAQXBzTmcmRq7jqdWuRwYk5Dk3gkUp1XuZDwyMK19tNd
	68YtPs5wDQwtqytkNxeKeOQwmFCQmans2LdZBb2cQmNpDaSMFOatqj8qdq6ZzwD1FKHMWWedZz5
	A8C0uKUAqrhrdsji1kNdJ88bKmzpIpHDLdZHvIg1B1ay2LCVmlc/0A3hDpjWIxF5Ky8s6GU9e63
	yfVjRHC688wt1EnWaQPFrSOcvlb6wJh36254WfNVA1IsrW+p74P2ajnfIm7PoXWV2/eYPTe/394
	szrAtiASy9vQ1P/6qYHpWUG0daIeUByxkB26VUKHoaSt2jMCdg2qQ4fSRCJ7ODSBrZwcyrpSKem
	ngJ8srK/KqAEe4wgXP3i7QvTDZArlWC9AzsyXBzju27O0hSPpmP/rKwmFFoXuTDSx6X6x/1Rxql
	Ktxs5c6wjAC1gQVN9opt24fK2Fit2vLNdF90Z4vfJBSL+EQz2CQ==
X-Received: by 2002:a05:600c:290b:b0:4bb:c507:3d74 with SMTP id 5b1f17b1804b1-4bc0ed37829mr55701505e9.30.1796855570811;
        Wed, 09 Dec 2026 14:32:50 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from FRSMI25-LASER.home (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1a981011sm6222315e9.1.2026.12.09.14.32.50
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 14:32:50 -0800 (PST)
From: Yoann Congal <yoann.congal@smile.fr>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][blacksail 25/76] gcc: Fix for CVE-2026-125709
Date: Wed,  9 Dec 2026 23:31:26 +0100
Message-ID: <cbae206c671e3a34c0964d55d6cfa5de7f051d1b.1796836614.git.yoann.congal@smile.fr>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1796836614.git.yoann.congal@smile.fr>
References: <cover.1796836614.git.yoann.congal@smile.fr>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 22:32:59 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252431
Content-Type: text/plain; charset="utf-8"

From: Harish Sadineni <Harish.Sadineni@windriver.com>

libstdc++: Fix buffer overflows in basic_filebuf::overflow [PR118099]

If we fail to write the content of the buffer after inserting the
overflow character into the end of it, then remove that overflow
character before propagating the error back to the caller. Without this,
the caller is left with pptr set past epptr, and successive calls to
overflow will write further past the end of the managed buffer with each
failure.

References:
https://nvd.nist.gov/vuln/detail/cve-2026-125709
https://gcc.gnu.org/bugzilla/show_bug.cgi?id=118099
https://bugzilla.redhat.com/show_bug.cgi?id=2569390

Signed-off-by: Harish Sadineni <Harish.Sadineni@windriver.com>
Signed-off-by: Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
(cherry picked from commit 40bb14c8363234f7b4e92f104a552633fd7d9335)
Signed-off-by: Fabien Thomas <fabien.thomas@smile.fr>
Signed-off-by: Yoann Congal <yoann.congal@smile.fr>
---
 meta/recipes-devtools/gcc/gcc-16.2.inc        |   1 +
 .../gcc/gcc/0027-CVE-2026-125709.patch        | 378 ++++++++++++++++++
 2 files changed, 379 insertions(+)
 create mode 100644 meta/recipes-devtools/gcc/gcc/0027-CVE-2026-125709.patch

diff --git a/meta/recipes-devtools/gcc/gcc-16.2.inc b/meta/recipes-devtools/gcc/gcc-16.2.inc
index 3497493619e..a629b48d958 100644
--- a/meta/recipes-devtools/gcc/gcc-16.2.inc
+++ b/meta/recipes-devtools/gcc/gcc-16.2.inc
@@ -75,6 +75,7 @@ SRC_URI = "${BASEURI} \
            file://0001-mapper-localhost-might-not-be-known.patch \
            file://0001-Fix-check-for-working-assembler-gdwarf-4-option.patch \
 	   file://0026-CVE-2026-102010.patch \
+	   file://0027-CVE-2026-125709.patch \
 "
 
 UNPACKDIR = "${TMPDIR}/work-shared/gcc-${PV}-${PR}/sources"
diff --git a/meta/recipes-devtools/gcc/gcc/0027-CVE-2026-125709.patch b/meta/recipes-devtools/gcc/gcc/0027-CVE-2026-125709.patch
new file mode 100644
index 00000000000..cb3a4374752
--- /dev/null
+++ b/meta/recipes-devtools/gcc/gcc/0027-CVE-2026-125709.patch
@@ -0,0 +1,378 @@
+From 68b1b9056c70acb31f2964963b51c480ff820602 Mon Sep 17 00:00:00 2001
+From: Jonathan Wakely <jwakely@redhat.com>
+Date: Wed, 28 Oct 2026 10:34:17 +0000
+Subject: libstdc++: Fix buffer overflows in basic_filebuf::overflow [PR118099]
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
+CVE: CVE-2026-125709
+
+Upstream-Status: Backport [https://gcc.gnu.org/cgit/gcc/commit/?id=68b1b9056c70acb31f2964963b51c480ff820602]
+
+Signed-off-by: Harish Sadineni <Harish.Sadineni@windriver.com>
+
+Reviewed-by: Tomasz Kamiński <tkaminsk@redhat.com>
+(cherry picked from commit 2d296e9f024edbb49cad1f3ebb5ae34c71ea5f7a)
+---
+ libstdc++-v3/include/bits/fstream.tcc              |  8 +++
+ .../basic_filebuf/overflow/char/118099-codecvt.cc  | 76 ++++++++++++++++++++++
+ .../27_io/basic_filebuf/overflow/char/118099.cc    | 57 ++++++++++++++++
+ .../overflow/wchar_t/118099-codecvt.cc             | 76 ++++++++++++++++++++++
+ .../27_io/basic_filebuf/overflow/wchar_t/118099.cc | 57 ++++++++++++++++
+ 5 files changed, 274 insertions(+)
+ create mode 100644 libstdc++-v3/testsuite/27_io/basic_filebuf/overflow/char/118099-codecvt.cc
+ create mode 100644 libstdc++-v3/testsuite/27_io/basic_filebuf/overflow/char/118099.cc
+ create mode 100644 libstdc++-v3/testsuite/27_io/basic_filebuf/overflow/wchar_t/118099-codecvt.cc
+ create mode 100644 libstdc++-v3/testsuite/27_io/basic_filebuf/overflow/wchar_t/118099.cc
+
+diff --git a/libstdc++-v3/include/bits/fstream.tcc b/libstdc++-v3/include/bits/fstream.tcc
+index 99aa296b83c4..0d1d9491cb6a 100644
+--- a/libstdc++-v3/include/bits/fstream.tcc
++++ b/libstdc++-v3/include/bits/fstream.tcc
+@@ -561,11 +561,18 @@ _GLIBCXX_BEGIN_NAMESPACE_VERSION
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
+@@ -573,6 +580,7 @@ _GLIBCXX_BEGIN_NAMESPACE_VERSION
+ 	      if (_M_convert_to_external(this->pbase(),
+ 					 this->pptr() - this->pbase()))
+ 		{
++		  __g._M_p = 0;
+ 		  _M_set_buffer(0);
+ 		  __ret = traits_type::not_eof(__c);
+ 		}
+diff --git a/libstdc++-v3/testsuite/27_io/basic_filebuf/overflow/char/118099-codecvt.cc b/libstdc++-v3/testsuite/27_io/basic_filebuf/overflow/char/118099-codecvt.cc
+new file mode 100644
+index 000000000000..e4b1106b9b8d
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
+index 000000000000..2407119dcb1b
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
+index 000000000000..add23cc99500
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
+index 000000000000..bcbbd58ee9c1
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
+-- 
+cgit 
+
