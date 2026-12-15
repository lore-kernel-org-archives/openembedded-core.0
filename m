Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.1503.1797377984300409904
 for <openembedded-core@lists.openembedded.org>;
 Tue, 15 Dec 2026 15:39:44 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=adr8rN4b;
 spf=pass (domain: smile.fr, ip: 209.85.221.51, mailfrom: yoann.congal@smile.fr)
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4a357b1c649so982172f8f.3
        for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 15:39:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1797377983; x=1797982783; darn=lists.openembedded.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7IybYNbnkU8YdL7VSSGoxDdFAb0hR7Kn/XMtp+cRh1U=;
        b=adr8rN4bFk6yYCduBuU/Q3CDV0L53JOt1AuhiLAlN/iKf5opm0nQXDIl5oG8N51Zlb
         P19h+8dUJDksR/qE/FHYjckuTqP3328s6G25ANL8n7IQb2fXrAVV2jOh/syQTyt5smTX
         vO0IJcn9SrGw+rsy8MTqTlz/sSfjO6CsqeNWMtXG001ur5VCCTBxzVyn/q+TvKpyhV22
         UMC+mohAr2gWyoafxaWgYt1ILqE4ocpfc5C698AfL1su2KdDOSu6dqSRH+bVXA4Ww+B8
         r5jAStp0UKtKn7tazDsXrV0v3sL/q/EEy39Wf6QSlkUDHvPGlaznAaPAeQy/b6g5GFW7
         yxeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797377983; x=1797982783;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7IybYNbnkU8YdL7VSSGoxDdFAb0hR7Kn/XMtp+cRh1U=;
        b=uWw3nq7Rn+e8nM3B1P8x4MWeuZ0m/t5NMwiLNX84yR/Sn/4MB+7tpB2TbI0GwoFwDk
         +7pTHAGAV38C11BM9CFkevHMwnrhe4yN1AO8fCyhuhSMs9m+BNvf2jU3o0YDHO45qZyZ
         ycQl5X5Fno6EDIdcMoE+u3DrM/t0suWKCZwXafO/68FD+sVXqXshIE/7t65sP/8i2OlF
         pJEQ+S1k5hMuZnXMwvIRVEuF1V/apLSoyDO1++gUaKSb4G6/a5+eeiGMTbv9QJCHBrAE
         uGY5f/XjJUk1VWs6tmK+wjXWVaVTNK5R0Pn+JkT0Xsb/StGq0KlWdPZNRbWGtMN0ln0O
         Rkpw==
X-Gm-Message-State: AB4q+uGCAAc64hZb0emWj33yC6Pc9i2cGls3OvJwRgyYle/eUssiZe6H
	UBr008gXglGhPNbT2ljn/XCscNahO2Yil4JhcecRpgJuyn4TPHzaFy/wvWNUZbJ1t0Ec5eXmUA7
	vv+PR4s0=
X-Gm-Gg: AZFdTZcyhYw4zuyotHPJBFKkH4BXzjf7pnjkOFYpBA3TrnzwR4eTSlsLvbJ7p/ndp5Q
	4mqLkg+TfKIJqyM75qXHO7iNF7Lix2/CYVzBHKp/Fbato42HozdhESMljOgGzTaCBf2XEjKH5od
	KuC+7flgRHdSCsNWvErtOS1f1KDlc1XKQQRP/H+e30GpE/gI7TwnwiB7soQn18mHQvtVd8NFAsG
	0SErhVajxht6Ln1sTtzJV/ZeDwMvzxvg889u2bttk9i2hLvydQi1MZJ/1+6l+RY74yku4BguqEs
	byOL+d3EDaD7i5Ajl4ZgKQ4UydHfbZ0t781bFvGC5twjgM5E+7a6r46ATtgmBJM3Zs7Z9PkaND0
	YYRlCuT/oElDVjCb+NX5o+3WfPPD2B7ufcgk73+TWFUaRYM/pHxTcVOtVcpWEWG5Yn5+mDRlA5s
	LAZGV8P/h3wZlk0bKHAeUlNiApZRiw9CVOJlXBFD0vpr9vm+GLrYYawXJOOMw918EGhip16XksR
	+mfjQEvxtW1ds63KTjMb81BZFV7aFhRBUTLukfyFD+NZJw7S3HMd3oNc2rFb/L7TPXLH/Tv8uq1
	Eya9Ith8pZJKNqxgPBr2BnD+m6Cg52Lwx/QxRxjiD1BaDD3gl/LLVcOcYOzVl5JKmKRrmB5Ol/e
	tIDsgzYwF+NWI3f4i55WS5ySZVcihxuijfXiLQazi5c6FInaSDw==
X-Received: by 2002:a05:6000:1788:b0:495:5c83:51b9 with SMTP id ffacd0b85a97d-4ea5e1df652mr1550860f8f.50.1797377982621;
        Tue, 15 Dec 2026 15:39:42 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from FRSMI25-LASER.home (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5ccbf3b0sm1571071f8f.58.2026.12.15.15.39.42
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:39:42 -0800 (PST)
From: Yoann Congal <yoann.congal@smile.fr>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][wrynose 13/78] gcc: Fix for CVE-2026-114691
Date: Wed, 16 Dec 2026 00:38:08 +0100
Message-ID: <7f8facc4b01df43ecd3128e939ab13761764bbf9.1797373627.git.yoann.congal@smile.fr>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1797373627.git.yoann.congal@smile.fr>
References: <cover.1797373627.git.yoann.congal@smile.fr>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 23:39:50 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252970
Content-Type: text/plain; charset="utf-8"

From: Harish Sadineni <Harish.Sadineni@windriver.com>

libstdc++: Fix overflow in std::vector<bool> constructors (CVE-2026-114691)

Some std::vector<bool> constructors pass a user-provided size (or a
distance derived from user-provided range) to the _S_nword function
which does addition to find the number of words (of type unsigned long)
that are needed for that number of bits. If the size is close to
SIZE_MAX the addition wraps to zero and the number of words needed is
incorrect.

This adds a new function for initializing from user-provided sizes which
checks against max_size() so that out-of-range values are rejected
before any call to _S_nword.

The new function rejects negative values as well as large ones. For an
invalid range the result of ranges::distance or std::distance could be a
very large negative value that would become smaller than max_size() when
converted to size_t. This detects some invalid inputs (last before
first) at minimal cost.

References:
https://nvd.nist.gov/vuln/detail/cve-2026-114691
https://gcc.gnu.org/cgit/gcc/patch/?id=2ab9ded76e8714b1654260ac68a815c20567cc09

Signed-off-by: Harish Sadineni <Harish.Sadineni@windriver.com>
Signed-off-by: Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
(cherry picked from commit 60210522ac5ed96edc3d62f206b94c9028819034)
Signed-off-by: Yoann Congal <yoann.congal@smile.fr>
[YC: backported patch 2ab9ded7 is from the releases/gcc-16 branch and is
equivalent to the Debian referenced patch from master: 2fd8866591b5]
---
 meta/recipes-devtools/gcc/gcc-15.3.inc        |   1 +
 .../gcc/gcc/0031-CVE-2026-114691.patch        | 295 ++++++++++++++++++
 2 files changed, 296 insertions(+)
 create mode 100644 meta/recipes-devtools/gcc/gcc/0031-CVE-2026-114691.patch

diff --git a/meta/recipes-devtools/gcc/gcc-15.3.inc b/meta/recipes-devtools/gcc/gcc-15.3.inc
index 0fed6b558b8..f32efb51fd2 100644
--- a/meta/recipes-devtools/gcc/gcc-15.3.inc
+++ b/meta/recipes-devtools/gcc/gcc-15.3.inc
@@ -78,6 +78,7 @@ SRC_URI = "${BASEURI} \
 	   file://0029-CVE-2026-102010.patch \
 	   file://0030-CVE-2026-125709.patch \
 	   file://0030-CVE-2026-115456.patch \
+	   file://0031-CVE-2026-114691.patch \
 "
 
 UNPACKDIR = "${TMPDIR}/work-shared/gcc-${PV}-${PR}/sources"
diff --git a/meta/recipes-devtools/gcc/gcc/0031-CVE-2026-114691.patch b/meta/recipes-devtools/gcc/gcc/0031-CVE-2026-114691.patch
new file mode 100644
index 00000000000..2065beb73b9
--- /dev/null
+++ b/meta/recipes-devtools/gcc/gcc/0031-CVE-2026-114691.patch
@@ -0,0 +1,295 @@
+From 2ab9ded76e8714b1654260ac68a815c20567cc09 Mon Sep 17 00:00:00 2001
+From: Jonathan Wakely <jwakely@redhat.com>
+Date: Mon, 26 Oct 2026 17:21:01 +0000
+Subject: [PATCH] libstdc++: Fix overflow in std::vector<bool> constructors
+ (CVE-2026-114691)
+MIME-Version: 1.0
+Content-Type: text/plain; charset=UTF-8
+Content-Transfer-Encoding: 8bit
+
+Some std::vector<bool> constructors pass a user-provided size (or a
+distance derived from user-provided range) to the _S_nword function
+which does addition to find the number of words (of type unsigned long)
+that are needed for that number of bits. If the size is close to
+SIZE_MAX the addition wraps to zero and the number of words needed is
+incorrect.
+
+This adds a new function for initializing from user-provided sizes which
+checks against max_size() so that out-of-range values are rejected
+before any call to _S_nword.
+
+The new function rejects negative values as well as large ones. For an
+invalid range the result of ranges::distance or std::distance could be a
+very large negative value that would become smaller than max_size() when
+converted to size_t. This detects some invalid inputs (last before
+first) at minimal cost.
+
+libstdc++-v3/ChangeLog:
+
+	* include/bits/stl_bvector.h (_M_check_and_initialize): New
+	function.
+	(vector(size_type, const bool&, const allocator_type&))
+	(vector(from_range_t, R&&, const Alloc&))
+	(_M_initialize_dispatch, _M_initialize_range): Use new function
+	instead of _M_initialize.
+	(_M_initialize): Add debug assertion.
+	* testsuite/23_containers/vector/bool/prX.cc: New test.
+
+CVE: CVE-2026-114691
+Upstream-Status: Backport [https://gcc.gnu.org/cgit/gcc/patch/?id=2ab9ded76e8714b1654260ac68a815c20567cc09]
+
+Reviewed-by: Tomasz Kamiński <tkaminsk@redhat.com>
+Signed-off-by: Harish Sadineni <Harish.Sadineni@windriver.com>
+(cherry picked from commit 2fd8866591b5aea7098835f80ab7e176382175ae)
+---
+ libstdc++-v3/include/bits/stl_bvector.h       |  24 ++-
+ .../23_containers/vector/bool/prX.cc          | 160 ++++++++++++++++++
+ 2 files changed, 179 insertions(+), 5 deletions(-)
+ create mode 100644 libstdc++-v3/testsuite/23_containers/vector/bool/prX.cc
+
+diff --git a/libstdc++-v3/include/bits/stl_bvector.h b/libstdc++-v3/include/bits/stl_bvector.h
+index f190d1be5ce..24e5e7bf042 100644
+--- a/libstdc++-v3/include/bits/stl_bvector.h
++++ b/libstdc++-v3/include/bits/stl_bvector.h
+@@ -715,6 +715,7 @@ _GLIBCXX_BEGIN_NAMESPACE_CONTAINER
+       { _M_impl._M_move_data(std::move(__x._M_impl)); }
+ #endif
+ 
++      // Caller must ensure the addition won't overflow.
+       _GLIBCXX_CONSTEXPR
+       static size_t
+       _S_nword(size_t __n)
+@@ -811,7 +812,7 @@ _GLIBCXX_BEGIN_NAMESPACE_CONTAINER
+ #endif
+       : _Base(__a)
+       {
+-	_M_initialize(__n);
++	_M_check_and_initialize(__n);
+ 	_M_initialize_value(__value);
+       }
+ 
+@@ -909,7 +910,7 @@ _GLIBCXX_BEGIN_NAMESPACE_CONTAINER
+ 	{
+ 	  if constexpr (ranges::forward_range<_Rg> || ranges::sized_range<_Rg>)
+ 	    {
+-	      _M_initialize(size_type(ranges::distance(__rg)));
++	      _M_check_and_initialize(ranges::distance(__rg));
+ 	      ranges::copy(__rg, begin());
+ 	    }
+ 	  else
+@@ -1553,6 +1554,9 @@ _GLIBCXX_BEGIN_NAMESPACE_CONTAINER
+       void
+       _M_initialize(size_type __n)
+       {
++	// Caller must ensure this, to avoid overflow in _S_nword.
++	_GLIBCXX_DEBUG_ASSERT(__n <= (size_t)-_S_word_bit);
++
+ 	if (__n)
+ 	  {
+ 	    _Bit_pointer __q = this->_M_allocate(__n);
+@@ -1563,6 +1567,17 @@ _GLIBCXX_BEGIN_NAMESPACE_CONTAINER
+ 	  }
+       }
+ 
++      template<typename _SizeT>
++	_GLIBCXX20_CONSTEXPR
++	void
++	_M_check_and_initialize(_SizeT __n)
++	{
++	  if (__n > max_size() || __n < 0)
++	    __throw_length_error(
++	      __N("Cannot create std::vector<bool> larger than max_size()"));
++	  _M_initialize(static_cast<size_type>(__n));
++	}
++
+       _GLIBCXX20_CONSTEXPR
+       void
+       _M_initialize_value(bool __x) _GLIBCXX_NOEXCEPT
+@@ -1588,7 +1603,7 @@ _GLIBCXX_BEGIN_NAMESPACE_CONTAINER
+ 	void
+ 	_M_initialize_dispatch(_Integer __n, _Integer __x, __true_type)
+ 	{
+-	  _M_initialize(static_cast<size_type>(__n));
++	  _M_check_and_initialize(static_cast<size_type>(__n));
+ 	  _M_initialize_value(__x);
+ 	}
+ 
+@@ -1616,8 +1631,7 @@ _GLIBCXX_BEGIN_NAMESPACE_CONTAINER
+ 	_M_initialize_range(_ForwardIterator __first, _ForwardIterator __last,
+ 			    std::forward_iterator_tag)
+ 	{
+-	  const size_type __n = std::distance(__first, __last);
+-	  _M_initialize(__n);
++	  _M_check_and_initialize(std::distance(__first, __last));
+ 	  std::copy(__first, __last, begin());
+ 	}
+ 
+diff --git a/libstdc++-v3/testsuite/23_containers/vector/bool/prX.cc b/libstdc++-v3/testsuite/23_containers/vector/bool/prX.cc
+new file mode 100644
+index 00000000000..bc97b9bfde5
+--- /dev/null
++++ b/libstdc++-v3/testsuite/23_containers/vector/bool/prX.cc
+@@ -0,0 +1,160 @@
++// { dg-do run }
++
++#include <vector>
++#include <ranges>
++#include <stdexcept>
++#include <testsuite_hooks.h>
++
++static void
++test_n_element_ctor()
++{
++  try {
++    std::vector<bool> v(-15, true);
++    VERIFY(false);
++  } catch (const std::length_error&) {
++  }
++}
++
++static void
++test_n_element_ctor_dispatch()
++{
++  try {
++    std::vector<bool> v(-15, 1); // in C++98 this calls vector(Iter, Iter) ctor
++    VERIFY(false);
++  } catch (const std::length_error&) {
++  }
++}
++
++// A Cpp17RandomAccessIterator for which std::distance always returns an
++// impossibly large distance. This implements the Cpp17RandomAccessIterator
++// API but doesn't meet the semantic requirements.
++// For the test below, all that matters is that the huge value from
++// std::distance(first, last) causes std::length_error to be thrown.
++struct FakeIterator
++{
++  typedef std::random_access_iterator_tag iterator_category;
++  typedef bool value_type;
++  typedef std::size_t difference_type; // should be a signed type
++  typedef const bool* pointer;
++  typedef const bool& reference;
++
++  FakeIterator() : val(true) { }
++
++  reference operator*() const { return val; }
++  pointer   operator->() const { return &val; }
++  reference operator[](difference_type) const { return val; }
++
++  FakeIterator& operator++() { return *this; }
++  FakeIterator  operator++(int) { return *this; }
++  FakeIterator& operator--() { return *this; }
++  FakeIterator  operator--(int) { return *this; }
++
++  FakeIterator& operator+=(difference_type) { return *this; }
++  FakeIterator& operator-=(difference_type) { return *this; }
++
++  FakeIterator operator+(difference_type) const { return *this; }
++  FakeIterator operator-(difference_type) const { return *this; }
++
++  friend FakeIterator operator+(difference_type, FakeIterator i) { return i; }
++
++  // Return an impossibly large distance
++  difference_type operator-(FakeIterator) const { return (std::size_t)-8; }
++
++  // These are meaningless results but not actually used by this test.
++  bool operator==(const FakeIterator&) const { return false; }
++  bool operator!=(const FakeIterator&) const { return true; }
++  bool operator<(const FakeIterator&) const { return true; }
++  bool operator>(const FakeIterator&) const { return false; }
++  bool operator<=(const FakeIterator&) const { return true; }
++  bool operator>=(const FakeIterator&) const { return false; }
++
++private:
++  bool val;
++};
++
++#ifdef __cpp_lib_ranges
++// Wraps a std::random_access_iterator as a Cpp17RandomAccessIterator
++// except for having an integer-like class type as difference_type.
++// This one is _almost_ a real Cpp17RandomAccessIterator, except for the
++// difference_type. Again, we only care that the huge distance is
++// detected and std::length_error is thrown.
++class Iterator
++{
++  using View = std::ranges::iota_view<std::size_t, std::size_t>;
++  using ViewIter = std::ranges::iterator_t<View>;
++
++public:
++  using iterator_category = std::random_access_iterator_tag;
++  using value_type = bool;
++  using difference_type = std::iter_difference_t<ViewIter>;
++
++  Iterator() = default;
++
++  explicit Iterator(ViewIter iter) : iter(iter) { }
++
++  const bool& operator*() const { return val; }
++  const bool* operator->() const { return &val; }
++  const bool& operator[](difference_type n) const { return *(*this + n); }
++
++  Iterator& operator++() { ++iter; return *this; }
++  Iterator  operator++(int) { return Iterator(iter++); }
++  Iterator& operator--() { --iter; return *this; }
++  Iterator  operator--(int) { return Iterator(iter--); }
++
++  Iterator& operator+=(difference_type n) { iter += n; return *this; }
++  Iterator& operator-=(difference_type n) { iter -= n; return *this; }
++
++  Iterator operator+(difference_type n) const { return Iterator(iter + n); }
++  Iterator operator-(difference_type n) const { return Iterator(iter - n); }
++
++  friend Iterator operator+(difference_type n, Iterator i) { return i + n; }
++  difference_type operator-(Iterator i) const { return iter - i.iter; }
++
++  bool operator==(const Iterator& i) const { return iter == i.iter; }
++  auto operator<=>(const Iterator& i) const { return iter <=> i.iter; }
++
++private:
++  ViewIter iter = ViewIter();
++  bool val = true;
++};
++
++static_assert( std::random_access_iterator<Iterator> );
++#endif
++
++static void
++test_range_ctors()
++{
++  try {
++    FakeIterator x;
++    std::vector<bool> v(x, x);
++    VERIFY(false);
++  } catch (const std::length_error&) {
++  }
++
++#ifdef __cpp_lib_ranges
++  const std::size_t min = 0, max = -8;
++  auto i = std::views::iota(min, max);
++  try {
++    Iterator first(std::ranges::begin(i));
++    Iterator last(std::ranges::end(i));
++    std::vector<bool> v(first, last);
++    VERIFY(false);
++  } catch (const std::length_error&) {
++  }
++
++#ifdef __cpp_lib_containers_ranges
++  try {
++    std::vector<bool> v(std::from_range, i);
++    VERIFY(false);
++  } catch (const std::length_error&) {
++  }
++#endif
++#endif
++}
++
++int main()
++{
++  test_n_element_ctor();
++  test_n_element_ctor_dispatch();
++  test_range_ctors();
++}
+-- 
+2.53.0
+
