Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.3652.1796771515559873781
 for <openembedded-core@lists.openembedded.org>;
 Tue, 08 Dec 2026 15:11:55 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=i5W3z5m4;
 spf=pass (domain: smile.fr, ip: 209.85.128.50, mailfrom: yoann.congal@smile.fr)
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4a2153c8525so1712945e9.3
        for <openembedded-core@lists.openembedded.org>; Tue, 08 Dec 2026 15:11:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1796771514; x=1797376314; darn=lists.openembedded.org;
        h=in-reply-to:references:to:cc:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=8nxgI3rEw0l0qu0Mm5HWwDTM5oCzpsYF9OUkBWvWPiM=;
        b=i5W3z5m4NOCgEJ4HBG28TC6jEk8YwVlps+64npEGrImyyc8Iw8VlePWPsb6wQYF1L1
         o4I2WWCt6DCqcomykRKOiJ3EsBsQeyuqPcmvWvDrPemxKGSiIrXQx/r1/wkguzWK16qt
         xZ6HE9UbSGaWds8u1Yf+S0Ya1DWvvTU3akp5Q6TvtiD+voYZtb3Rj9w3z2GDj7/WQfFV
         Ibgi8ncb0hLvHqvISxvGeqqPuosdcC/xd357ceDSrl9n7sIN4sWAMBSuiXd3D2/b2KY6
         Yj0f0nuKauR7ezGttCUvPNIedFqUsHcaUlR+yQ3N1gIAUKoz6q3pF07PUUhmtLwC3DoD
         B79g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796771514; x=1797376314;
        h=in-reply-to:references:to:cc:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8nxgI3rEw0l0qu0Mm5HWwDTM5oCzpsYF9OUkBWvWPiM=;
        b=sTS5PyTNIRr7vjxbkt9yg8adnriceQBUubopzHAusWg1O8L3RM7pXWPRxQnyVPafpl
         54o704hyLL0v9jlD0nAUWDE94e8iRKAxlQo9UoR9W0NPgrwvy1P1u/R3YPlrcOOnN+pD
         Eg+4/GXmtMOewak/UC5ZHD+ay+++LTIqH0es9Lkn00+NfVa/uxREwA3vI0OtY2tXSOAV
         YYEIXjQZGIiK6VGXU4hrYDMd91KAEQ/MEx0ZL3HnJPaUE4RVDLsRDqBaonDlgoKoxIlJ
         gJyU8jVhrHuJaBEZojy92nIJBw2TY3FliISuYk/BtcnJgNOeszxjxKuLlIjpTqvCoG5s
         tB/w==
X-Forwarded-Encrypted: i=1; AL+hErGtelArj1UlK48HEj5CItAlO3hWIczs/gvI1MIRa+8ZgSbcaoKGHQm53StbX8Gvf0HYY8rweD+SBtpN4aDGYJeUVQ==@lists.openembedded.org
X-Gm-Message-State: APuU4Z+vH0pk+KZfh1FhRC0bpHvv2IxkJpno8dZ11RqQ0OWgtZGjyH3h
	qAZ/qVn2DuuA66+I+AshHAROD1hlo68jHp2pzrSkODwaIUJYtVKB1t5hmzxDPg4bpqvx16lMheW
	2V9yIQg0=
X-Gm-Gg: AZFdTZe3yJ8+lnR8CI4JnEGgDcDgcBE33CMr0qPCQ4sdaCsG/VJjggvssPQysVZSudj
	jwcvqicOIYyzc8h4QK5LAdRnZtSFWTgU2YBnQZlgraO8+ACu8QS0s2msO22JRcJvh0QF213SZkV
	TIYaVqb9MiIGD7+Q0LIXnP2Fs+Tj7wwbfgH21TxZC767DYT38ZSyXfzPvFNVLfb2pV4Tgi3SnyC
	ColqnNftzOM4qa+tNYXXPXZS6e7bo5pTnCpIRoCJ51+qJQ8HuuZF8lTPovd8SYVno9NlqF1sr32
	FRse3nLhYh7MnC5mX5Y/hWaYhzUdP5cVrB3nuSXOJyTcZMhn57KSmzoJ6lFLrq6H3QhjqO9SoGP
	9IHMb1qUNSpIjMSaF96JCr8yzKoED9SwyBxKNs4r/emWBllabHDWtcvR8SRqY7eoLVvcqedGqQj
	/N1FOPzpAk10BvcpYnnLC7ASop+ODjWIU0BgO3u4ME74ivFGXAeIF4X12Ogz+UkoCn2Btr9mRQ6
	McQlIjG3/UtVPvWX/OAXDs+opXfgxc7IuuIwMDXiMGOy5hOq2NzRo65YLiMJgpyk+/QRrQ0NqH4
	wt6N+dYK/Sx9eOr6qaKAwaUx/m5lc8qSlmhWjQ/GIn/X6q96QBZxlI0BZ+WAr9i1M7eLBLFnT/c
	cds4OZ8Kp4WQFichF
X-Received: by 2002:a05:600c:46d0:b0:4bc:8dd:dafc with SMTP id 5b1f17b1804b1-4bc0ed1fb4fmr18419655e9.25.1796771514004;
        Tue, 08 Dec 2026 15:11:54 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from localhost (2a01cb001331aa0093cd17dbd152016f.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:93cd:17db:d152:16f])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc0eca1424sm16129135e9.5.2026.12.08.15.11.53
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 15:11:53 -0800 (PST)
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Wed, 09 Dec 2026 00:11:53 +0100
Message-Id: <DNFQCE5U5TQF.14E2261GORJ2R@smile.fr>
Subject: Re: [OE-core] [wrynose][PATCH 1/2] gcc: Fix for CVE-2026-114691
From: "Yoann Congal" <yoann.congal@smile.fr>
Cc: <Sundeep.kokkonda@Windriver.com>
To: <Harish.Sadineni@windriver.com>,
 <openembedded-core@lists.openembedded.org>
X-Mailer: aerc 0.20.0
References: <20261204095524.1907176-1-Harish.Sadineni@windriver.com>
In-Reply-To: <20261204095524.1907176-1-Harish.Sadineni@windriver.com>
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 08 Dec 2026 23:12:05 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252320

On Fri Dec 4, 2026 at 10:55 AM CET, Harish via openembedded-core Sadineni w=
rote:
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
>  meta/recipes-devtools/gcc/gcc-15.3.inc        |   1 +
>  .../gcc/gcc/0030-CVE-2026-114691.patch        | 292 ++++++++++++++++++
>  2 files changed, 293 insertions(+)
>  create mode 100644 meta/recipes-devtools/gcc/gcc/0030-CVE-2026-114691.pa=
tch
>
> diff --git a/meta/recipes-devtools/gcc/gcc-15.3.inc b/meta/recipes-devtoo=
ls/gcc/gcc-15.3.inc
> index ed719197bc..b87b4ce9f4 100644
> --- a/meta/recipes-devtools/gcc/gcc-15.3.inc
> +++ b/meta/recipes-devtools/gcc/gcc-15.3.inc
> @@ -76,6 +76,7 @@ SRC_URI =3D "${BASEURI} \
>  	    file://0025-gcc-testsuite-tweaks-for-mips-OE.patch \
>             file://0001-mapper-localhost-might-not-be-known.patch \
>  	   file://0029-CVE-2026-102010.patch \
> +	   file://0030-CVE-2026-114691.patch \
>  "
> =20
>  UNPACKDIR =3D "${TMPDIR}/work-shared/gcc-${PV}-${PR}/sources"
> diff --git a/meta/recipes-devtools/gcc/gcc/0030-CVE-2026-114691.patch b/m=
eta/recipes-devtools/gcc/gcc/0030-CVE-2026-114691.patch
> new file mode 100644
> index 0000000000..86538eb362
> --- /dev/null
> +++ b/meta/recipes-devtools/gcc/gcc/0030-CVE-2026-114691.patch
> @@ -0,0 +1,292 @@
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

