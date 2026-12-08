Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.3625.1796771383117002120
 for <openembedded-core@lists.openembedded.org>;
 Tue, 08 Dec 2026 15:09:43 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=LB+4h8dF;
 spf=pass (domain: smile.fr, ip: 209.85.128.44, mailfrom: yoann.congal@smile.fr)
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4b79502c27aso2403365e9.1
        for <openembedded-core@lists.openembedded.org>; Tue, 08 Dec 2026 15:09:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1796771381; x=1797376181; darn=lists.openembedded.org;
        h=in-reply-to:references:to:cc:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=VIiK2i5vPq1nTi71e0faP0Vo3l7JgLl4bx53FB6/TY8=;
        b=LB+4h8dF5hdJgyNMkHb8Y60YC6371cRZ0sjc22C30ANkxxswCQGZo7TOtne63MRJhF
         uEls+22W6m8fp+PeDV+lyCRqkjSNpHVzcT7DmyTs8RrzNSDiLYrD3Fy5u3GR/pEFkSPU
         px7XFIa3S1+GEFM3mVhPbdmFG5ULHkOCwyoau7kBx43uzB3xwj7XhqJcywFZ9A13fWWT
         b94VixxtrHq8AdukdvPAI+NaWE/QeTGUi5U3SldSXl7RwHSAuy5PsLKR08lnBmjNtSnj
         2DgXpwEYL4CH5yG49CxicXRQI3zQf/e4MMT/rCRUH5kZj5M49JfS8aWeNxPziAQ14aWs
         0Nwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796771381; x=1797376181;
        h=in-reply-to:references:to:cc:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VIiK2i5vPq1nTi71e0faP0Vo3l7JgLl4bx53FB6/TY8=;
        b=Hz9BlFMS99kXyMCkjgLaUAgDvDBxt31LE0n0qYoH3++QIk+PRAbYM/YBAkhbMFI5PD
         9kzeD2bsWFlHgunmJ5Dxx4mYrPVgXgEVmI9epyYgHZHD3PbyVJ+s1mdJwWBMMMFxh9Mw
         qdrNCMB3nLoiq2Q7JFaQcB+CGUJMjUG6eL1xi1hclYrOa1HClcpBj/bz0I/mv/PGgfoQ
         VfpLOoS7VSIaZuPPBRwsE6n2dO90KVQAxBLfB7Sou6QGWEeYq56RfhBcSBlMFCu/nP73
         EyzQbRFwFvdS4t85vzGaW1M+tjYJyg5VqqgkZtXwbwbZ88aiGbU8X1g8tocuPL0iS7T9
         N1Ug==
X-Forwarded-Encrypted: i=1; AL+hErHWUMI8tAsMqSaFdTH3N28wyysZ/L/LZoyQPyqxSHTUMb9gU/O0xgUcwFQU2jCIKbJfIc41XhFyFhxBvezj/047yQ==@lists.openembedded.org
X-Gm-Message-State: APuU4Z++Ie4fcsI0WumCdvpPQHLZTPVIXQcUdXalQOoyujm528qqwbzW
	2xPGBQPHpLuGdG6aPsBCnjokzfbUsTGy9SroiiDBEGSsepouxI9NMYAjAQ2LRWkD4jcLc1kfWlL
	E1fhO2j8=
X-Gm-Gg: AZFdTZd0h7I18AISC2NuNPH7kDFpzPAMFLmADl6m5qXEe36rIPYfXP96Gl1jFp+Ewa+
	Gg7IrwYvu0lsdixCTKH/cKoX3lGESwy1eDYwUjw0N8i0sBqBnTXi7T451wwOdS2axafJoTocHK9
	rHTzAt9I9PBzvkQkWvtfrDlWgW7bmnOjqhwA0B0IQZEcY56DrlRsd8PIppWLa1v23c4QXKyeNkZ
	NGMbsXs7EtaUpwfqM+E/8jJUqASXXgGfSGt4XkwRXU5O+zco3mD5KS9fcJB7sTCjMtcWfwps0h2
	OaYkxZDy2R7eygtx7rBD/CE0L83Q4XEJ9yYKW4UN9SgQpQV/03wm7PfpyDCFPLWUhcOQUyyiB8t
	TRO9qc1kGx4UGbXBnJkcRFIzk2b4PaIbodUjL27dgS/CTzyuyQFj5SMBue/w3Vtz+aFa6NDFpV0
	dWf3jHU7Kt94kT2uWRV6VZBcfW0mgJYLZ7uRl/G9/rHYNFMmH2C6azpziicRrydxWonIvrWmKHk
	ZudV85A4i+rP0jBDhmEz7aK9BRLCc1F/xcPbDNqUh/0xPOhFfOyBvv9ib0vzik+eC+87PDM8H30
	f/Ev46G6t3miVtfi70fGgPEd3DvYdO2LOqJ+Q2/qiDmRG5QTFweMMc4YrTwWewtS6bZkirvQtNj
	5I+aUtrgJ8id2dEZB4A==
X-Received: by 2002:a05:600c:3b1a:b0:4a1:f377:5c6c with SMTP id 5b1f17b1804b1-4bc0ed053f6mr16631645e9.10.1796771381382;
        Tue, 08 Dec 2026 15:09:41 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from localhost (2a01cb001331aa0093cd17dbd152016f.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:93cd:17db:d152:16f])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc0ecb2546sm26880355e9.11.2026.12.08.15.09.39
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 15:09:39 -0800 (PST)
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Wed, 09 Dec 2026 00:09:39 +0100
Message-Id: <DNFQAONSEQY4.36MJX3BTSS43@smile.fr>
Subject: Re: [OE-core] [blacksail][PATCH 1/2] gcc: Fix for CVE-2026-114691
From: "Yoann Congal" <yoann.congal@smile.fr>
Cc: <Sundeep.kokkonda@windriver.com>
To: <Harish.Sadineni@windriver.com>,
 <openembedded-core@lists.openembedded.org>
X-Mailer: aerc 0.20.0
References: <20261204081014.2995513-1-Harish.Sadineni@windriver.com>
In-Reply-To: <20261204081014.2995513-1-Harish.Sadineni@windriver.com>
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 08 Dec 2026 23:09:45 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252319

On Fri Dec 4, 2026 at 9:10 AM CET, Harish via openembedded-core Sadineni wr=
ote:
> From: Harish Sadineni <Harish.Sadineni@windriver.com>
>
> libstdc++: Fix overflow in std::vector<bool> constructors (CVE-2026-11469=
1)
>
> Some std::vector<bool> constructors pass a user-provided size (or a
> distance derived from user-provided range) to the _S_nword function
> which does addition to find the number of words (of type unsigned long)
> that are needed for that number of bits. If the size is close to
> SIZE_MAX the addition wraps to zero and the number of words needed is
> incorrect.
>
> This adds a new function for initializing from user-provided sizes which
> checks against max_size() so that out-of-range values are rejected
> before any call to _S_nword.
>
> The new function rejects negative values as well as large ones. For an
> invalid range the result of ranges::distance or std::distance could be a
> very large negative value that would become smaller than max_size() when
> converted to size_t. This detects some invalid inputs (last before
> first) at minimal cost.
>
> References:
> https://nvd.nist.gov/vuln/detail/cve-2026-114691
> https://gcc.gnu.org/cgit/gcc/patch/?id=3D2ab9ded76e8714b1654260ac68a815c2=
0567cc09
>
> Signed-off-by: Harish Sadineni <Harish.Sadineni@windriver.com>
> ---
>  meta/recipes-devtools/gcc/gcc-16.2.inc        |   1 +
>  .../gcc/gcc/0027-CVE-2026-114691.patch        | 294 ++++++++++++++++++
>  2 files changed, 295 insertions(+)
>  create mode 100644 meta/recipes-devtools/gcc/gcc/0027-CVE-2026-114691.pa=
tch
>
> diff --git a/meta/recipes-devtools/gcc/gcc-16.2.inc b/meta/recipes-devtoo=
ls/gcc/gcc-16.2.inc
> index 3497493619..b5a7079a10 100644
> --- a/meta/recipes-devtools/gcc/gcc-16.2.inc
> +++ b/meta/recipes-devtools/gcc/gcc-16.2.inc
> @@ -75,6 +75,7 @@ SRC_URI =3D "${BASEURI} \
>             file://0001-mapper-localhost-might-not-be-known.patch \
>             file://0001-Fix-check-for-working-assembler-gdwarf-4-option.p=
atch \
>  	   file://0026-CVE-2026-102010.patch \
> +	   file://0027-CVE-2026-114691.patch \
>  "
> =20
>  UNPACKDIR =3D "${TMPDIR}/work-shared/gcc-${PV}-${PR}/sources"
> diff --git a/meta/recipes-devtools/gcc/gcc/0027-CVE-2026-114691.patch b/m=
eta/recipes-devtools/gcc/gcc/0027-CVE-2026-114691.patch
> new file mode 100644
> index 0000000000..636e981575
> --- /dev/null
> +++ b/meta/recipes-devtools/gcc/gcc/0027-CVE-2026-114691.patch
> @@ -0,0 +1,294 @@
> +From 2ab9ded76e8714b1654260ac68a815c20567cc09 Mon Sep 17 00:00:00 2001
> +From: Jonathan Wakely <jwakely@redhat.com>
> +Date: Mon, 26 Oct 2026 17:21:01 +0000
> +Subject: libstdc++: Fix overflow in std::vector<bool> constructors
> + (CVE-2026-114691)
> +MIME-Version: 1.0
> +Content-Type: text/plain; charset=3DUTF-8
> +Content-Transfer-Encoding: 8bit
> +
> +Some std::vector<bool> constructors pass a user-provided size (or a
> +distance derived from user-provided range) to the _S_nword function
> +which does addition to find the number of words (of type unsigned long)
> +that are needed for that number of bits. If the size is close to
> +SIZE_MAX the addition wraps to zero and the number of words needed is
> +incorrect.
> +
> +This adds a new function for initializing from user-provided sizes which
> +checks against max_size() so that out-of-range values are rejected
> +before any call to _S_nword.
> +
> +The new function rejects negative values as well as large ones. For an
> +invalid range the result of ranges::distance or std::distance could be a
> +very large negative value that would become smaller than max_size() when
> +converted to size_t. This detects some invalid inputs (last before
> +first) at minimal cost.
> +
> +libstdc++-v3/ChangeLog:
> +
> +	* include/bits/stl_bvector.h (_M_check_and_initialize): New
> +	function.
> +	(vector(size_type, const bool&, const allocator_type&))
> +	(vector(from_range_t, R&&, const Alloc&))
> +	(_M_initialize_dispatch, _M_initialize_range): Use new function
> +	instead of _M_initialize.
> +	(_M_initialize): Add debug assertion.
> +	* testsuite/23_containers/vector/bool/prX.cc: New test.
> +
> +CVE: CVE-2026-114691
> +Upstream-Status: Backport [https://gcc.gnu.org/cgit/gcc/patch/?id=3D2ab9=
ded76e8714b1654260ac68a815c20567cc09]
> +
> +Signed-off-by: Harish Sadineni <Harish.Sadineni@windriver.com>
> +(cherry picked from commit 2fd8866591b5aea7098835f80ab7e176382175ae)

Hello,

Same issue as [0] : please preserve trailers. Also in 2/2.

[0]: https://patchwork.yoctoproject.org/project/oe-core/patch/2026112406083=
5.2127766-1-Harish.Sadineni@windriver.com/#44097

Regards,
--=20
Yoann Congal
Smile ECS

