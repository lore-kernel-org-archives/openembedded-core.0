Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.8415.1796855598714089008
 for <openembedded-core@lists.openembedded.org>;
 Wed, 09 Dec 2026 14:33:19 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=V/u1xfrS;
 spf=pass (domain: smile.fr, ip: 209.85.128.49, mailfrom: yoann.congal@smile.fr)
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bb5b8ef642so14011285e9.1
        for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 14:33:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1796855597; x=1797460397; darn=lists.openembedded.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fh90w8mNTmJAMvXiSUfFQqSllcsAsD2IsRt+ZFUQBQs=;
        b=V/u1xfrSWbV7HzYlprvwlDqEIb9sNtbTcqXPX7ckQkRb0wgTnuUEdKodns3SYz6iT2
         x0OI3T9ZYWBPKq0j4gu1pMR6VkH264U+p2FubRqe4kQiZqtkb+AEWZCI4xKLRiexuzL5
         OG05G17j0nPYvn4dR9H6YLCZLRq5cEZNcgRGJPSVSuTPWrqlZTSIhaD+imF1wzJ4pDdW
         TZyWe/wbW+ihyx56ubhoUNjNypad2voZ38zmpVnZB246qlwL20F/CGIvQaaiDFSXKZlE
         zWldxoiAnmb/dDHdVaZzSIRlpHjnqQ8sbpKymnjFNTgmnmnEWkP/i2GnqYRDfX3ZuqDc
         OrWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796855597; x=1797460397;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fh90w8mNTmJAMvXiSUfFQqSllcsAsD2IsRt+ZFUQBQs=;
        b=jYOVL1qjlhy7GfwVKI8XT6SfrHSRt4M++rKxnqn8ewK2697el+oPRuqQhPJ+MGkSiM
         uX0sFkKJ7xVnOYqziCrdl/KDoMt/ux7NRd3zWxtaAg8gstxIjb4o0Xkj5MO7akQNjmTJ
         cxxAd50SqzEjqfI5Ff9QS3GmgvWgzKsu7BomMXNdf7jt2u8NCrFVUw+Xf1idvz8yeFW5
         iyL0soUI+kjTyv1Xitza/rvvP7Wp8K9Ib+WXpcA3+b9JST7aVPinyaH98+JdYaoUS0HB
         YpV1V4lIv73BPbrM0X1sVXqiwUWzGVWC2DziyLqkarPDBq1kfJfB6Gbs0H8UqWN6RCaf
         W1Ng==
X-Gm-Message-State: APuU4Z+FIaprb6+PhU2MZm/544y8nxlTpbrhTBWK52pcudGKsh0GdL6L
	zOg1uSvAWPFn801H76vQnoWETliKj7wKkhWDb99qM8TfVWbR44UNHJJ4x31EIRJpxLpoyYlOw/s
	jmuylL0c=
X-Gm-Gg: AZFdTZdQEmLJs1GAIS5pJXw3SII2fTFHo8fWx+iZt0SqWvgBksQoG00sqSL/53y/Aml
	pw+LLn04ZCCSw20YS6rh7D4bIl17KPlMMcAYshbMYuIuqgmlV9RpvVCP/yTYrDCEUA8ga6sBwRj
	nRMcinbamCBEAfbCh06sfZ2bt30S+MHrA3E0QTTHEkeWVbO4cvhgZ18UHx5gS4SnTI/YefqPY2X
	S3nCY8VjtTBqmA6GLHrjpNYgHT0B2xxIYHrLGqDA1kwmnt0QJ6e1TmdKADqWrqB3y0un7pY33Wh
	pcoqCZusn4TdiYr4nBEaFQeHKR7zoXUkmoIiQxWLNqLb4GUkQBTy1RM4k8D5cwGL8MZF0xseYa1
	yrx5ncq7mfBge3JXWgk4HTXivl5POZ5QtVDvRriPI9F0f+MPbXxhFZeEQcJcwq5RYx0i28mLWVq
	WwNl+bB1DGWM/A9pz75caFRZOHaKddu4zu96Y7Vo2d+Nodkbmiicpmrin6TpHRxb343K/VWRoRj
	dzPVl/Lm38ZTedRbgJLDMtZcwPMWJFYBtRuplL/R5+uO4FhLGCPkNJBuQcJWRlPu2rIvFW4r5O5
	3scyY5jv9vVCtQOQXGcEab3vcRUzPsstcVCPd4U4B7tq87j1wGazNfuSVItZHQwNgsVhKf4eZhH
	D9MXdqABKQ8TnvJawKejezz/QhuEU
X-Received: by 2002:a05:600c:3e85:b0:4bb:872a:f500 with SMTP id 5b1f17b1804b1-4bc0ecd635cmr71660515e9.3.1796855597135;
        Wed, 09 Dec 2026 14:33:17 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from FRSMI25-LASER.home (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1a981011sm6222315e9.1.2026.12.09.14.33.16
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 14:33:16 -0800 (PST)
From: Yoann Congal <yoann.congal@smile.fr>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][blacksail 73/76] gcc: Fix for CVE-2026-115455
Date: Wed,  9 Dec 2026 23:32:14 +0100
Message-ID: <c52f70b62b445c5b2c7c83479b486c03c2bff623.1796836614.git.yoann.congal@smile.fr>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1796836614.git.yoann.congal@smile.fr>
References: <cover.1796836614.git.yoann.congal@smile.fr>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 22:33:26 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252479
Content-Type: text/plain; charset="utf-8"

From: Harish Sadineni <Harish.Sadineni@windriver.com>

libstdc++: Fix stack corruption in std::bitset stream extraction [PR124370]

The __builtin_alloca argument didn't account for the size or alignment
of wide characters.
Replace __builtin_alloca with an array _CharT[small ? N : 1] which is
used for small, or a heap allocation otherwise.

Refrences:
https://nvd.nist.gov/vuln/detail/cve-2026-115455
https://gcc.gnu.org/cgit/gcc/patch/?id=5d419c69ce2e6b86d7da75f18736904885674219

Signed-off-by: Harish Sadineni <Harish.Sadineni@windriver.com>
Signed-off-by: Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
(cherry picked from commit e676909ba52071783279a49afa407ccf35ce14e5)
Signed-off-by: Yoann Congal <yoann.congal@smile.fr>
---
 meta/recipes-devtools/gcc/gcc-16.2.inc        |   1 +
 .../gcc/gcc/0029-CVE-2026-115455.patch        | 147 ++++++++++++++++++
 2 files changed, 148 insertions(+)
 create mode 100644 meta/recipes-devtools/gcc/gcc/0029-CVE-2026-115455.patch

diff --git a/meta/recipes-devtools/gcc/gcc-16.2.inc b/meta/recipes-devtools/gcc/gcc-16.2.inc
index 2575f06a36f..a1d25925420 100644
--- a/meta/recipes-devtools/gcc/gcc-16.2.inc
+++ b/meta/recipes-devtools/gcc/gcc-16.2.inc
@@ -78,6 +78,7 @@ SRC_URI = "${BASEURI} \
 	   file://0027-CVE-2026-125709.patch \
 	   file://0027-CVE-2026-115456.patch \
 	   file://0028-CVE-2026-114691.patch \
+	   file://0029-CVE-2026-115455.patch \
 "
 
 UNPACKDIR = "${TMPDIR}/work-shared/gcc-${PV}-${PR}/sources"
diff --git a/meta/recipes-devtools/gcc/gcc/0029-CVE-2026-115455.patch b/meta/recipes-devtools/gcc/gcc/0029-CVE-2026-115455.patch
new file mode 100644
index 00000000000..f2e56208bc2
--- /dev/null
+++ b/meta/recipes-devtools/gcc/gcc/0029-CVE-2026-115455.patch
@@ -0,0 +1,147 @@
+From 5d419c69ce2e6b86d7da75f18736904885674219 Mon Sep 17 00:00:00 2001
+From: Jonathan Wakely <jwakely@redhat.com>
+Date: Thu, 1 Oct 2026 22:50:13 +0100
+Subject: [PATCH] libstdc++: Fix stack corruption in std::bitset stream
+ extraction [PR124370]
+MIME-Version: 1.0
+Content-Type: text/plain; charset=UTF-8
+Content-Transfer-Encoding: 8bit
+
+The __builtin_alloca argument didn't account for the size or alignment
+of wide characters.
+Replace __builtin_alloca with an array _CharT[small ? N : 1] which is
+used for small, or a heap allocation otherwise.
+
+libstdc++-v3/ChangeLog:
+
+	PR libstdc++/124370
+	* include/std/bitset (operator>>): Use array inside _Buffer
+	instead of __builtin_alloca.
+	* testsuite/20_util/bitset/io/input.cc: Suppress pedwarn about
+	C++14 binary literal.
+	* testsuite/20_util/bitset/io/wchar_t.cc: New test.
+
+CVE: CVE-2026-115455
+Upstream-Status: Backport [https://gcc.gnu.org/cgit/gcc/patch/?id=5d419c69ce2e6b86d7da75f18736904885674219]
+
+Reviewed-by: Tomasz Kamiński <tkaminsk@redhat.com>
+Signed-off-by: Harish Sadineni <Harish.Sadineni@windriver.com>
+---
+ libstdc++-v3/include/std/bitset               | 31 ++++++++-------
+ .../testsuite/20_util/bitset/io/input.cc      |  2 +
+ .../testsuite/20_util/bitset/io/wchar_t.cc    | 39 +++++++++++++++++++
+ 3 files changed, 57 insertions(+), 15 deletions(-)
+ create mode 100644 libstdc++-v3/testsuite/20_util/bitset/io/wchar_t.cc
+
+diff --git a/libstdc++-v3/include/std/bitset b/libstdc++-v3/include/std/bitset
+index d581606e7dd..469c8da9ece 100644
+--- a/libstdc++-v3/include/std/bitset
++++ b/libstdc++-v3/include/std/bitset
+@@ -1705,30 +1705,31 @@ _GLIBCXX_BEGIN_NAMESPACE_CONTAINER
+       typedef std::basic_istream<_CharT, _Traits>  __istream_type;
+       typedef typename __istream_type::ios_base    __ios_base;
+ 
+-#pragma GCC diagnostic push
+-#pragma GCC diagnostic ignored "-Wc++17-extensions" // if constexpr
++      static const bool __use_local = _Nb * sizeof(_CharT) <= 256;
++
+       struct _Buffer
+       {
+-	static _GLIBCXX_CONSTEXPR bool _S_use_alloca() { return _Nb <= 256; }
+-
+-	explicit _Buffer(_CharT* __p) : _M_ptr(__p) { }
++#pragma GCC diagnostic push
++#pragma GCC diagnostic ignored "-Wc++17-extensions" // if constexpr
++	_Buffer() : _M_ptr(_M_local)
++	{
++	  if _GLIBCXX_CONSTEXPR (!__use_local)
++	    _M_ptr = new _CharT[_Nb];
++	}
+ 
+ 	~_Buffer()
+ 	{
+-	  if _GLIBCXX_CONSTEXPR (!_S_use_alloca())
++	  if _GLIBCXX_CONSTEXPR (!__use_local)
+ 	    delete[] _M_ptr;
+ 	}
+-
+-	_CharT* const _M_ptr;
+-      };
+-      _CharT* __ptr;
+-      if _GLIBCXX_CONSTEXPR (_Buffer::_S_use_alloca())
+-	__ptr = (_CharT*)__builtin_alloca(_Nb);
+-      else
+-	__ptr = new _CharT[_Nb];
+-      const _Buffer __buf(__ptr);
+ #pragma GCC diagnostic pop
+ 
++	_CharT* _M_ptr;
++	_CharT _M_local[__use_local && _Nb != 0 ? _Nb : 1];
++      } __buf;
++
++      _CharT* __ptr = __buf._M_ptr;
++
+       // _GLIBCXX_RESOLVE_LIB_DEFECTS
+       // 303. Bitset input operator underspecified
+       const char_type __zero = __is.widen('0');
+diff --git a/libstdc++-v3/testsuite/20_util/bitset/io/input.cc b/libstdc++-v3/testsuite/20_util/bitset/io/input.cc
+index b0e301a42b1..a01e48cf284 100644
+--- a/libstdc++-v3/testsuite/20_util/bitset/io/input.cc
++++ b/libstdc++-v3/testsuite/20_util/bitset/io/input.cc
+@@ -42,6 +42,8 @@ void test01()
+   VERIFY( ss.rdstate() == ios_base::goodbit ); // LWG 3199
+ }
+ 
++#pragma GCC diagnostic ignored "-Wc++14-extensions" // 0b literals
++
+ void
+ test02()
+ {
+diff --git a/libstdc++-v3/testsuite/20_util/bitset/io/wchar_t.cc b/libstdc++-v3/testsuite/20_util/bitset/io/wchar_t.cc
+new file mode 100644
+index 00000000000..6c7c496daa1
+--- /dev/null
++++ b/libstdc++-v3/testsuite/20_util/bitset/io/wchar_t.cc
+@@ -0,0 +1,39 @@
++// { dg-do run }
++
++// C++98 23.3.5.3 bitset operators
++
++#include <bitset>
++#include <sstream>
++#include <testsuite_hooks.h>
++
++#pragma GCC diagnostic ignored "-Wc++14-extensions" // 0b literals
++
++// Bug 124370 - Out-of-bounds write for wistream >> bitset
++void
++test_pr124370()
++{
++  std::wistringstream input(L"10011011001101");
++  std::bitset<10> b;
++  input >> b;
++  VERIFY( b == std::bitset<10>(0b1001101100) );
++}
++
++// Round-trip through a wide stream.
++template<int N>
++void
++test_round_trip()
++{
++  std::bitset<N> a(0b100110110011010101101010), b;
++  std::wstringstream ss;
++  ss << a;
++  ss >> b;
++  VERIFY( b == a );
++}
++
++int main()
++{
++  test_pr124370();
++  test_round_trip<0>();
++  test_round_trip<24>();
++  test_round_trip<1024>();
++}
+-- 
+2.49.0
+
