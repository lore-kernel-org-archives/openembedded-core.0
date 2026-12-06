Received: from mta-65-226.siemens.flowmailer.net (mta-65-226.siemens.flowmailer.net [185.136.65.226])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.1963.1796587202355476839
 for <openembedded-core@lists.openembedded.org>;
 Sun, 06 Dec 2026 12:00:02 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=peter.marko@siemens.com header.s=fm1 header.b=MPqbHKKM;
 spf=pass (domain: rts-flowmailer.siemens.com, ip: 185.136.65.226, mailfrom: fm-256628-202612062000008a3bd82c27000207ac-tt_v23@rts-flowmailer.siemens.com)
Received: by mta-65-226.siemens.flowmailer.net with ESMTPSA id 202612062000008a3bd82c27000207ac
        for <openembedded-core@lists.openembedded.org>;
        Sun, 06 Dec 2026 21:00:00 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm1;
 d=siemens.com; i=peter.marko@siemens.com;
 h=from:from:sender:to:to:cc:cc:subject:subject:content-type:content-type:content-transfer-encoding:content-transfer-encoding:References:In-Reply-To:Date:Message-ID:MIME-Version;
 bh=lGhhsTg9QGOmBO2YU/znY2s2owoleOEfmNNN7DepIQk=;
 b=MPqbHKKMqB5KMHBQrcWY6+VBnyVSHM/tJozxH3Km+jyWs0wewA9thpECOxXJ6QjtOI8j8S
 xnBTLuxbct+Nh0Edm5dKt+PSlRdGq8ZqBNYvtUGtiPvio4LpmDy2hwjzIqX5F3O+C6GnhdXZ
 Vk3H8nOIwePZeOPkwN/nRa7S2/kXzjaqjkNNLN21pPBWJdupHLwRQ8/vByoodKMWAlYxPA0I
 oK8w8FKn+pFG4qj82JzS0utL5y8GkY3INfamybE4xBe74eitU2ZPNfL5x+KdG7wXcdtQUYqs
 QpixvNX7Eb+z5ufjhNuSiAvQk+difHcynNcT6wXOuG6Ttc/K60i+pKsw==;
From: Peter Marko <peter.marko@siemens.com>
To: openembedded-core@lists.openembedded.org
Cc: Peter Marko <peter.marko@siemens.com>
Subject: [scarthgap][PATCH 4/4] gcc: patch CVE-2026-115455
Date: Sun,  6 Dec 2026 20:59:22 +0100
Message-ID: <20261206195927.2977573-4-peter.marko@siemens.com>
In-Reply-To: <20261206195927.2977573-1-peter.marko@siemens.com>
References: <20261206195927.2977573-1-peter.marko@siemens.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Flowmailer-Platform: Siemens
Feedback-ID: 519:519-256628:519-21489:flowmailer
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sun, 06 Dec 2026 20:00:09 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252136
Content-Type: text/plain; charset="utf-8"

From: Peter Marko <peter.marko@siemens.com>

Pick patch per [1].

This patch is modified by resolving conflicts with [2].
That patch should not ba backported as it would modify existin bahavior
and the diff between the original and modified patch should be
self-explanatory.

[1] https://security-tracker.debian.org/tracker/CVE-2026-115455
[2] https://gcc.gnu.org/git/?p=gcc.git;a=commit;h=77687bc0e132cfc23adbd5b1763eb26698499f60

AI-Generated: Github Copilot
Signed-off-by: Peter Marko <peter.marko@siemens.com>
---
 meta/recipes-devtools/gcc/gcc-13.5.inc        |   1 +
 .../gcc/gcc/0032-CVE-2026-115455.patch        | 143 ++++++++++++++++++
 2 files changed, 144 insertions(+)
 create mode 100644 meta/recipes-devtools/gcc/gcc/0032-CVE-2026-115455.patch

diff --git a/meta/recipes-devtools/gcc/gcc-13.5.inc b/meta/recipes-devtools/gcc/gcc-13.5.inc
index bd1fafd5a56..52379bf8689 100644
--- a/meta/recipes-devtools/gcc/gcc-13.5.inc
+++ b/meta/recipes-devtools/gcc/gcc-13.5.inc
@@ -70,6 +70,7 @@ SRC_URI = "${BASEURI} \
            file://0029-CVE-2026-125709.patch \
            file://0030-CVE-2026-115456.patch \
            file://0031-CVE-2026-114691.patch \
+           file://0032-CVE-2026-115455.patch \
 "
 SRC_URI[sha256sum] = "ec3df0015ed01411f91f9a9cd5b4da3070eb1222b02fadf4133c30c090399855"
 
diff --git a/meta/recipes-devtools/gcc/gcc/0032-CVE-2026-115455.patch b/meta/recipes-devtools/gcc/gcc/0032-CVE-2026-115455.patch
new file mode 100644
index 00000000000..267d2aaab58
--- /dev/null
+++ b/meta/recipes-devtools/gcc/gcc/0032-CVE-2026-115455.patch
@@ -0,0 +1,143 @@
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
+Reviewed-by: Tomasz Kamiński <tkaminsk@redhat.com>
+
+CVE: CVE-2026-125709
+Upstream-Status: Backport [https://gcc.gnu.org/cgit/gcc/patch/?id=5d419c69ce2e6b86d7da75f18736904885674219]
+
+Backport adaptation:
+Use _GLIBCXX17_CONSTEXPR for the new buffer conditionals to preserve
+this branch's C++11/14 behavior without importing the broader constexpr-if
+changes from 77687bc0e132cfc23adbd5b1763eb26698499f60.
+
+Signed-off-by: Peter Marko <peter.marko@siemens.com>
+---
+ libstdc++-v3/include/std/bitset               | 25 ++++++------
+ .../testsuite/20_util/bitset/io/input.cc      |  2 +
+ .../testsuite/20_util/bitset/io/wchar_t.cc    | 39 +++++++++++++++++++
+ 3 files changed, 54 insertions(+), 12 deletions(-)
+ create mode 100644 libstdc++-v3/testsuite/20_util/bitset/io/wchar_t.cc
+
+diff --git a/libstdc++-v3/include/std/bitset b/libstdc++-v3/include/std/bitset
+index d581606e7dd..469c8da9ece 100644
+--- a/libstdc++-v3/include/std/bitset
++++ b/libstdc++-v3/include/std/bitset
+@@ -1596,26 +1596,27 @@ _GLIBCXX_BEGIN_NAMESPACE_CONTAINER
+       typedef std::basic_istream<_CharT, _Traits>  __istream_type;
+       typedef typename __istream_type::ios_base    __ios_base;
+ 
++      static const bool __use_local = _Nb * sizeof(_CharT) <= 256;
++
+       struct _Buffer
+       {
+-	static _GLIBCXX_CONSTEXPR bool _S_use_alloca() { return _Nb <= 256; }
+-
+-	explicit _Buffer(_CharT* __p) : _M_ptr(__p) { }
++	_Buffer() : _M_ptr(_M_local)
++	{
++	  if _GLIBCXX17_CONSTEXPR (!__use_local)
++	    _M_ptr = new _CharT[_Nb];
++	}
+ 
+ 	~_Buffer()
+ 	{
+-	  if _GLIBCXX17_CONSTEXPR (!_S_use_alloca())
++	  if _GLIBCXX17_CONSTEXPR (!__use_local)
+ 	    delete[] _M_ptr;
+ 	}
+ 
+-	_CharT* const _M_ptr;
+-      };
+-      _CharT* __ptr;
+-      if _GLIBCXX17_CONSTEXPR (_Buffer::_S_use_alloca())
+-	__ptr = (_CharT*)__builtin_alloca(_Nb);
+-      else
+-	__ptr = new _CharT[_Nb];
+-      const _Buffer __buf(__ptr);
++	_CharT* _M_ptr;
++	_CharT _M_local[__use_local && _Nb != 0 ? _Nb : 1];
++      } __buf;
++
++      _CharT* __ptr = __buf._M_ptr;
+ 
+       // _GLIBCXX_RESOLVE_LIB_DEFECTS
+       // 303. Bitset input operator underspecified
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
