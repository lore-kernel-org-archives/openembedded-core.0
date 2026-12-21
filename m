Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.54453.1797872740331046764
 for <openembedded-core@lists.openembedded.org>;
 Mon, 21 Dec 2026 09:05:40 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=a+A+zTyO;
 spf=pass (domain: smile.fr, ip: 209.85.128.43, mailfrom: yoann.congal@smile.fr)
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bdb7bf1054so11486005e9.1
        for <openembedded-core@lists.openembedded.org>; Mon, 21 Dec 2026 09:05:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1797872739; x=1798477539; darn=lists.openembedded.org;
        h=in-reply-to:references:to:from:subject:message-id:date:content-type
         :content-transfer-encoding:mime-version:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GPNZ5mz58GZBF5ntD5zgL6i/OuekBY1sIHGMmWB/cRs=;
        b=a+A+zTyOAaBWHfl8Us8Cog2O/v1yDxbbYazbullCtqcXiS3qzMGiUmEF9rVeVna6QL
         MSFUpL61HTipxu7lLHIL4sWX+VU8nR7eZ0Q4sYVFTyqYD0F2Rx3p/nT+5N2Jx7T8H+oV
         VXOvs0uXXleERFNmvJRBoFfAb9sDBz0tU0RixnHOt8u0u5xU9dyDZ0hhv/VjBqntMFbi
         xCbe0dFXaMNpucgPceCGRTHIg9oZOan5XbvuPLDbz2Hzadx52GkZNYyl6XOG19ilweEg
         XGYX4samN2Hc/ctH6J6klORGFrqfAzyic4tVe4sQQjsBygqCgY4Bbfg+MRQ1dVyV2X4f
         Oj5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797872739; x=1798477539;
        h=in-reply-to:references:to:from:subject:message-id:date:content-type
         :content-transfer-encoding:mime-version:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=GPNZ5mz58GZBF5ntD5zgL6i/OuekBY1sIHGMmWB/cRs=;
        b=vIkEVd1qV/oeZBGBPb7bVqW4QTwt0hGI1/m5W0C/yJ2HDl/HtCZaMziEstdCNy4h6a
         PKjO+f0+JQaJydzGgNO6HXdbhLyKPhFGCuc88bGCgaSOoIXjDlecinDlV0bqVs9mPioO
         04hGdnws6X+E7zyw2e4KQBQ9V+hlHiqea5jMeHF7mkhTXqpKcVgPlzCgoZWz/vnqf4p2
         u0AktzaBoFW/oCKWth5EHAZPh/EUbo4Ca1WZgiN54cgPfzvKb7NgTllJnJ3K9eSbXbUz
         Kx1NE/qPOpwSQvES7PQOMH3HvLiWCbNKtFsIyvaCh/q/1579KmZfBL0pWlaDkYLz82wp
         fn6g==
X-Forwarded-Encrypted: i=1; AL+hErG6/HRJqEZGLsRpe3ioYbtHOgGI+Q8zGs1MCtLwUXh7Z0jlwjQbXLhHmZaIy0YofbMf4rAG4nY6Cn/ccHrQoOfHsg==@lists.openembedded.org
X-Gm-Message-State: AB4q+uH2GVHryxxpZ1d1zSxug4EbcUh2+NWgk3DyFt+dIux+06zZuPWq
	i9wxQ0lK48ycEPtHYrxGh57fYcyxoijzhNIr3IpMfawpreCQ2dDDsDT/jOGe/8OZA0g=
X-Gm-Gg: AZFdTZcRXoeXCC5jgoHiMvlLi5idyC84BZ351p08R195GHQEPNsC4t/OsYQD7Ct0qBF
	tVpQVvH4uyC9BLpokIIFzuEOIo4nz1LZQk7wqqUcR31ibfjojlwU0lf+lCpZwvk2t+VaueJEtoc
	WJ0ZwaT8m4RAaAKM8FrcymOrWBCcFeRPLjMqaiYr82yYHT84k5pLMYvmL4pfgdTPp2vr+DEHoPA
	59V05QkQ5X1R6ZSckoBXEGcAaVxfBwpHNtyT3nYmUI1FqXaDc7fyAoMtfQYjIcyAEweChy2NMos
	ysc7fm+5vDUrbHbwsyGLLfX/aBoMu7ZsJpoQwK+njmxyXMn71yNeBh1hDmejEhtIr3rmjl/Y6i5
	ywmxayhIBUs1BRc6wOax1xUYb69k1zcQnMmnBNlOUt4pMF78McFzfAeSC86vGbt55U1Fl3X7aQ5
	2DPGse9ChkvVngZhEiUxC62ZMIKuzBv0AEeggXFjx68akj+u51i8XvmWnGA46zxTskuXmscsmKR
	owKu6XqnsU6cdCVxkcOep3VE17uaV8HHUABNL6qlnhvN9urMevWCduVt8ulv5Wh0+3Ssx7NhJ5g
	vKN2E9T6ep4MazTF/1I9qSilv9W5OOZ13vv2rUh/n507Epru/dR1q8BFrMpdDRsTMG7Vsj8dHjF
	pLziTZRjU26l3NrtZVVVp1LsPanbFqT2yj0XQzw==
X-Received: by 2002:a05:600c:524c:b0:4bb:b6a5:3747 with SMTP id 5b1f17b1804b1-4bdb255606amr135431045e9.18.1797872738609;
        Mon, 21 Dec 2026 09:05:38 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from localhost (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2e934bsm228154775e9.3.2026.12.21.09.05.38
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 09:05:38 -0800 (PST)
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 21 Dec 2026 18:05:37 +0100
Message-Id: <DNQKP1BWOJKG.3LNXVHPRR50MJ@smile.fr>
Subject: Re: [OE-core][blacksail][PATCH] epiphany: Fix for CVE-2026-115683
From: "Yoann Congal" <yoann.congal@smile.fr>
To: <parth.kansara@einfochips.com>,
 <openembedded-core@lists.openembedded.org>
X-Mailer: aerc 0.20.0
References: <20261221104002.1353905-1-parth.kansara@einfochips.com>
In-Reply-To: <20261221104002.1353905-1-parth.kansara@einfochips.com>
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 21 Dec 2026 17:05:44 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253492

On Mon Dec 21, 2026 at 11:40 AM CET, Parth Kansara via openembedded-core wr=
ote:
> Pick the patch from [1], also referenced in the NVD report [2].
>
> [1] https://gitlab.gnome.org/GNOME/epiphany/-/merge_requests/2245
> [2] https://nvd.nist.gov/vuln/detail/CVE-2026-115683
>
> Signed-off-by: Parth Kansara <parth.kansara@einfochips.com>
> ---
>  meta/recipes-gnome/epiphany/epiphany_50.6.bb  |   2 +
>  .../epiphany/files/CVE-2026-115683_p1.patch   | 260 ++++++++++++++++++
>  .../epiphany/files/CVE-2026-115683_p2.patch   | 113 ++++++++
>  3 files changed, 375 insertions(+)
>  create mode 100644 meta/recipes-gnome/epiphany/files/CVE-2026-115683_p1.=
patch
>  create mode 100644 meta/recipes-gnome/epiphany/files/CVE-2026-115683_p2.=
patch
>
>  SRC_URI[archive.sha256sum] =3D "458222a8694cfc914e7a2d6de9879067001a8d65=
e00a907d96112059c67ad446"
> diff --git a/meta/recipes-gnome/epiphany/files/CVE-2026-115683_p2.patch b=
/meta/recipes-gnome/epiphany/files/CVE-2026-115683_p2.patch
> new file mode 100644
> index 0000000000..7945fb60d0
> --- /dev/null
> +++ b/meta/recipes-gnome/epiphany/files/CVE-2026-115683_p2.patch
> @@ -0,0 +1,113 @@
> +From c10edb63c124e242798751fc8f15555ab34b0797 Mon Sep 17 00:00:00 2001
> +From: Michael Catanzaro <mcatanzaro@gnome.org>
> +Date: Thu, 22 Oct 2026 15:07:35 -0500
> +Subject: [PATCH 2/2] web-view: remove unnecessary user_data parameter
> +
> +ephy_web_view_load_error_page() is not an async function. It does
> +nothing with its user data parameter. There is nothing *to* be done with
> +it. Accordingly, none of the callers pass anything. It's just a
> +completely unused NULL pointer parameter, for no reason.
> +
> +CVE: CVE-2026-115683
> +Upstream-Status: Backport [https://github.com/GNOME/epiphany/commit/3a6b=
9216b75d913c496f5a81809382744cf46633]
> +
> +Part-of: <https://gitlab.gnome.org/GNOME/epiphany/-/merge_requests/2245>
> +(cherry picked from commit 3a6b9216b75d913c496f5a81809382744cf46633)
> +Signed-off-by: Parth Kansara <parth.kansara@einfochips.com>
> +---
> + embed/ephy-web-view.c | 14 ++++++--------
> + embed/ephy-web-view.h |  3 +--
> + src/ephy-session.c    |  2 +-
> + 3 files changed, 8 insertions(+), 11 deletions(-)

Hello,

_p2 is a cleanup, are you sure we need it to fix the CVE?
FYI, as a rule, we don't do cleanups on stable.

If we don't need _p2, can you send a v2 with this removed?

Also, you sent multiple patches for epiphany in a row. Next time, please
send these as a series (1/4, 2/4, ...) instead of individual patches,
this is easier to manage.

I'll hold this one for now and review the others.

Thanks!


--=20
Yoann Congal
Smile ECS

