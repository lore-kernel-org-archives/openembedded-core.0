Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.72899.1797247001813581683
 for <openembedded-core@lists.openembedded.org>;
 Mon, 14 Dec 2026 03:16:42 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=h62p8EMe;
 spf=pass (domain: smile.fr, ip: 209.85.128.50, mailfrom: yoann.congal@smile.fr)
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bc2a925194so26088055e9.3
        for <openembedded-core@lists.openembedded.org>; Mon, 14 Dec 2026 03:16:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1797247000; x=1797851800; darn=lists.openembedded.org;
        h=in-reply-to:references:to:cc:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=SyAOtnwR5VHkIBAF+X2csB4oG/ggZ29ibP0UXcUKkZ4=;
        b=h62p8EMeOEYFI+S5taTcSyST8rXzarhSVa6EooIyaSPAaZMIqZloCsmvz4+YCP1lMv
         r/shQwa+P0FQbPidoTh/OzPZ3adWtsleDX3DAzPf6BiCBcuoVJnRrzYKOYIngCGZ6izw
         otWEsZRp8V39Rc0w+/wsPTY2YPiBWP1LIfeQdqfGGNFHzWjZHBtyIe1nH3ZVBEQEbVxo
         rVfhspDRraUf40QaikIcGAHCXDHzcyitKiDNFDoyaVCHItnSmNgZpMbr4a1MRujgzEY6
         UAtU4gQvBdNOabYL1a7MeyhHOcVo36ZFs4ymJarQ+4odKXrDISO+r+/FZsarqiGjLdUQ
         HOig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797247000; x=1797851800;
        h=in-reply-to:references:to:cc:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SyAOtnwR5VHkIBAF+X2csB4oG/ggZ29ibP0UXcUKkZ4=;
        b=jCNWBmiqGHie5KkpDyS9H7JHOawTi3uY1AFTTFFRloq7s4uWnrJO3AKxhhiVsZILUg
         NwRTk6uLStP6jtzSgH3ImdtwkaO3bdRj4Dxc2WNsvYxRXVasGuwEoMnAneJ82MY1U58F
         XPv9YCCLPLc76lhKNg5JrVjXkDb4o+NHKuO7brFbh3omZS57ccFUqHB0NR637S8DMD5X
         4MF1VDXr2k2ws88WuE78ysDNHZfAQ8N7DhPLvQW5p3Ip2hGEoRNZ0BE+i1D0GPqyomWu
         7ePUdYWPhj65WCKj2uCVSEeVUIVHIRzatrghTJ93cwxlyh97eCNbxAAIzh9vHJSwfsiP
         RipA==
X-Forwarded-Encrypted: i=1; AL+hErFsWgsPcr73oxHjdAeT+ReUrK3CqifdfiHze8Jp81xBC2QNDk719gqYbrRlwjC8VUUQ2NyyYfTEiKsflfC0FcwpTQ==@lists.openembedded.org
X-Gm-Message-State: APuU4Z8Mqz6TnCy60+YkaZjmXw0Oala4e48U0jdiWSrE5mE7EK1LWxqn
	dHdJae6RlKQxnBy944Y67BAcNcS/sQj6Yu4Vou+25CW9BuBYLSnRM+mX+TnkLJ9Wlgw=
X-Gm-Gg: AZFdTZcIsIz/1o05f1tclEiPdNA5ln5JkUDpYZJshULgbmqmak6vUGfLRSsYk3JO93/
	t+wh1Qm+/RZ9fYjWJjoN21RPM8Y50FCaIxEaYkxo01tUTsWrGzUzbKgtr7tMcoa4hjaBLynchY6
	B0eeoVWandSDt+D+a57ib2HB9nZ/C5WA1dWth8wcpzY5CGt+Gkz/oWXzSaWJbOEpp6IPozVTePn
	ekxpJMdUoQibB9kmlguHJvFUwOqfFX9otiyUkWbwDOF+NsSJJxmPuYSipZ0RUaYLvueyLl7sqPX
	snHd5ksD54usQrxdi/xcpQ+kiL6I4kKgThUEszBE2PLY0x77FshHnlVP4++oD53tLEQnF95bpNx
	0aBmzqSAPkjl1fRefLVzOXklNg5/GvR8WLdAwB38E+htUDkzY2dZQOAKvfDh8Ywo2aIHXN1I7dD
	Yj1qwlLoiwLHhG0HNkSIYVfiYNgvhtEm3DFKVMpkHRl2eXmhSxQ4whjUBUJYtZeOyMNDCtjImuu
	xX8giEDagSyF86CeKOUtqucHkiciKb/akwiQ+4qo9irL9y7poVJa7i+aNSL8WAI7cJ+GIWWCsmi
	5Cm7oefSalNdakQ1E0B40VYCybFntu5wS++5RfrU4uX4lFr8x4yjtdBr6wnvbTTYy8vSyRUMgek
	B9DdQvAwM0R3lOiJ4sPl6wQVf33ozuMmyqs2ITg==
X-Received: by 2002:a05:600c:c167:b0:4bd:88e5:58aa with SMTP id 5b1f17b1804b1-4bd88e558cdmr4381885e9.15.1797247000184;
        Mon, 14 Dec 2026 03:16:40 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from localhost (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd88446966sm10668625e9.0.2026.12.14.03.16.39
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 03:16:39 -0800 (PST)
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 14 Dec 2026 12:16:39 +0100
Message-Id: <DNKEW1CPTEIB.34VV0ZZ7HIXHM@smile.fr>
Subject: Re: [OE-core] [wrynose][PATCH v2 3/3] gcc: Fix for CVE-2026-115455
From: "Yoann Congal" <yoann.congal@smile.fr>
Cc: <SunilKumar.Dora@windriver.com>, <Sundeep.Kokkonda@windriver.com>
To: <Harish.Sadineni@windriver.com>,
 <openembedded-core@lists.openembedded.org>
X-Mailer: aerc 0.20.0
References: <20261209110634.1403047-1-Harish.Sadineni@windriver.com>
 <20261209110634.1403047-3-Harish.Sadineni@windriver.com>
In-Reply-To: <20261209110634.1403047-3-Harish.Sadineni@windriver.com>
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 14 Dec 2026 11:16:52 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252759

On Wed Dec 9, 2026 at 12:06 PM CET, Harish via openembedded-core Sadineni w=
rote:
> From: Harish Sadineni <Harish.Sadineni@windriver.com>
>
> libstdc++: Fix stack corruption in std::bitset stream extraction [PR12437=
0]
>
> The __builtin_alloca argument didn't account for the size or alignment
> of wide characters.
> Replace __builtin_alloca with an array _CharT[small ? N : 1] which is
> used for small, or a heap allocation otherwise.
>
> Refrences:
> https://nvd.nist.gov/vuln/detail/cve-2026-115455
> https://gcc.gnu.org/cgit/gcc/patch/?id=3D5d419c69ce2e6b86d7da75f187369048=
85674219
>
> Signed-off-by: Harish Sadineni <Harish.Sadineni@windriver.com>
> ---
>  meta/recipes-devtools/gcc/gcc-15.3.inc        |   1 +
>  .../gcc/gcc/0032-CVE-2026-115455.patch        | 147 ++++++++++++++++++
>  2 files changed, 148 insertions(+)
>  create mode 100644 meta/recipes-devtools/gcc/gcc/0032-CVE-2026-115455.pa=
tch
>
> diff --git a/meta/recipes-devtools/gcc/gcc-15.3.inc b/meta/recipes-devtoo=
ls/gcc/gcc-15.3.inc
> index 65988d050f..14a2771e71 100644
> --- a/meta/recipes-devtools/gcc/gcc-15.3.inc
> +++ b/meta/recipes-devtools/gcc/gcc-15.3.inc
> @@ -78,6 +78,7 @@ SRC_URI =3D "${BASEURI} \
>  	   file://0029-CVE-2026-102010.patch \
>  	   file://0030-CVE-2026-115456.patch \
>  	   file://0031-CVE-2026-114691.patch \
> +	   file://0032-CVE-2026-115455.patch \
>  "
> =20
>  UNPACKDIR =3D "${TMPDIR}/work-shared/gcc-${PV}-${PR}/sources"
> diff --git a/meta/recipes-devtools/gcc/gcc/0032-CVE-2026-115455.patch b/m=
eta/recipes-devtools/gcc/gcc/0032-CVE-2026-115455.patch
> new file mode 100644
> index 0000000000..b36f9acc39
> --- /dev/null
> +++ b/meta/recipes-devtools/gcc/gcc/0032-CVE-2026-115455.patch
> @@ -0,0 +1,147 @@
> +From 5d419c69ce2e6b86d7da75f18736904885674219 Mon Sep 17 00:00:00 2001
> +From: Jonathan Wakely <jwakely@redhat.com>
> +Date: Thu, 1 Oct 2026 22:50:13 +0100
> +Subject: [PATCH] libstdc++: Fix stack corruption in std::bitset stream
> + extraction [PR124370]
> +MIME-Version: 1.0
> +Content-Type: text/plain; charset=3DUTF-8
> +Content-Transfer-Encoding: 8bit
> +
> +The __builtin_alloca argument didn't account for the size or alignment
> +of wide characters.
> +Replace __builtin_alloca with an array _CharT[small ? N : 1] which is
> +used for small, or a heap allocation otherwise.
> +
> +libstdc++-v3/ChangeLog:
> +
> +	PR libstdc++/124370
> +	* include/std/bitset (operator>>): Use array inside _Buffer
> +	instead of __builtin_alloca.
> +	* testsuite/20_util/bitset/io/input.cc: Suppress pedwarn about
> +	C++14 binary literal.
> +	* testsuite/20_util/bitset/io/wchar_t.cc: New test.
> +
> +CVE: CVE-2026-115455
> +Upstream-Status: Backport [https://gcc.gnu.org/cgit/gcc/patch/?id=3D2ffb=
cde8634f69ae6086e2677bd90ecbad687f9f]
> +
> +Reviewed-by: Tomasz Kami=C5=84ski <tkaminsk@redhat.com>
> +Signed-off-by: Harish Sadineni <Harish.Sadineni@windriver.com>

Hello,

This patch is slightly different from the referenced upstream commit:
interdiff output:
 --- a/libstdc++-v3/include/std/bitset
 +++ b/libstdc++-v3/include/std/bitset
 @@ -0,0 +0,0 @@
+-#pragma GCC diagnostic push
+-#pragma GCC diagnostic ignored "-Wc++17-extensions" // if constexpr
 +      static const bool __use_local =3D _Nb * sizeof(_CharT) <=3D 256;
 +
 -      static _GLIBCXX_CONSTEXPR bool _S_use_alloca() { return _Nb <=3D 25=
6; }
 -
 -      explicit _Buffer(_CharT* __p) : _M_ptr(__p) { }
++#pragma GCC diagnostic push
++#pragma GCC diagnostic ignored "-Wc++17-extensions" // if constexpr
 +      _Buffer() : _M_ptr(_M_local)
 +      {
-+        if _GLIBCXX17_CONSTEXPR (!__use_local)
++        if _GLIBCXX_CONSTEXPR (!__use_local)
 +          _M_ptr =3D new _CharT[_Nb];
 +      }
--        if _GLIBCXX17_CONSTEXPR (!_S_use_alloca())
-+        if _GLIBCXX17_CONSTEXPR (!__use_local)
+-        if _GLIBCXX_CONSTEXPR (!_S_use_alloca())
++        if _GLIBCXX_CONSTEXPR (!__use_local)
+-
 -      _CharT* const _M_ptr;
 -      };
 -      _CharT* __ptr;
--      if _GLIBCXX17_CONSTEXPR (_Buffer::_S_use_alloca())
+-      if _GLIBCXX_CONSTEXPR (_Buffer::_S_use_alloca())
 -      __ptr =3D (_CharT*)__builtin_alloca(_Nb);
 -      else
 -      __ptr =3D new _CharT[_Nb];
@@ -27,6 +32,7 @@
 +      } __buf;
 +
 +      _CharT* __ptr =3D __buf._M_ptr;
++

Those differences should be documented in the patch itself.
I'll take 1-2/3 and hold this one.

Thanks!
--=20
Yoann Congal
Smile ECS

