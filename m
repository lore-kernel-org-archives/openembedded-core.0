Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.14854.1797614021701968574
 for <openembedded-core@lists.openembedded.org>;
 Fri, 18 Dec 2026 09:13:42 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=LgI04bOh;
 spf=pass (domain: smile.fr, ip: 209.85.128.53, mailfrom: fabien.thomas@smile.fr)
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-49d05d51553so14834375e9.2
        for <openembedded-core@lists.openembedded.org>; Fri, 18 Dec 2026 09:13:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1797614020; x=1798218820; darn=lists.openembedded.org;
        h=in-reply-to:references:to:from:subject:message-id:date:content-type
         :content-transfer-encoding:mime-version:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2eUqcZgONb8Xm7GkYE/DH1qffUZ0Qxu+t0MRFRFfulY=;
        b=LgI04bOht8HzC/eJKVf6+6G0tL9c+xl4//KqtxY9MTPhR87f8KXVr0gucB66sInjDL
         WhDUXFRndp9NfIbXA0Rrl+fGJK+LkDqGiKgXxEnTgtGNBCGm97xjBlDzv0C+2uPOM9Wx
         hIX3AfdoctzGt3J184FsX+gBY+mgFV7CiYBBSCIDXnfOKCqK4kqvSS8Liz4SlhvcgNeA
         xkuMARVeEpyZIGyW93vVxQ/IhT+A3gJSaLN4OAA7m0JAXApombxyzY/ROmolCjQR2djE
         61R4KsXSgI6wfUwfiGNqbjyepOM3+WIMC8VL3jcImZbZ+BjarIINgq2KPGOGYeXn2wyD
         bn6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797614020; x=1798218820;
        h=in-reply-to:references:to:from:subject:message-id:date:content-type
         :content-transfer-encoding:mime-version:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2eUqcZgONb8Xm7GkYE/DH1qffUZ0Qxu+t0MRFRFfulY=;
        b=QHcS65NQW/PpWEZXcbkpvikTqvJGlaNjf5kkgtRE8BhTqmaMNSVIJ7yJ6I3V1xDE8o
         Xurv4UZRA8CZDe432SkVl1LNsq2TxnEsufv8MyKmZvXdvRDu4C6mN1fJj3jYSNiyE+Jc
         yZA8vPNdIEdy3sTAOSKizZFx0Bgeba//zEwX3jaDhZd5Z7lviAwsQulbPUF7qbMZq5t4
         tH8ce9ZuFrT/UMryFpqJ+jSu18LOz0oi7ck75bPpSx36ZyihoVmZTDAsQT+Ea2dx1k/K
         h5CnnhrNl+msu1H06VMoLCEjRnsCGUvoK7QmWniIzCKL6vcrBpQhARZBajDCQHgdHGOn
         Lr4w==
X-Forwarded-Encrypted: i=1; AL+hErEyuYQLDyhN2MjzTR0vJZUD7q5YLeONtiVmF+IVmGAs1bphZ+hnUwymuYn+eN+2b/OpbWEiA57ZqAtx8QeVIQslXQ==@lists.openembedded.org
X-Gm-Message-State: AB4q+uHtvWV/QsAASkeL5EOyL6hL7e75bY7KArwanjzR5Xa6e/rmnIcm
	4KOFo/Z/WBv42DqBpPQbC2PUF24GDkdI486cdwyPJDA9UbcZbcV1VoG2kizaBJLaGOk=
X-Gm-Gg: AZFdTZdVp8YL1g/dvXW17L80kR+IpEBF0VOYNhWTuC8Z19XgBXyfuZh2ws7zUn+/fca
	HRO+dnTgMaSPOCue45X5pVp0shRXRrFhTjpJnvxdafxSXtlB8L10BOXguUtHNHVJStUrQ2NpDVE
	YsPlFf4stuC6FPeSZJTAgIFSAFGBYUxxz64KyqGtr3Ms2HgGQVbnkSISMZhuBGkoSiXvqh+5tYB
	R6N6Pm9m7ttzOws8YaTEWm+Fa9fhmO9BCSG9v/BxgptLoWrjbO0s83FTY0GRSH3YfU38UbhPpCM
	0LEZmJEFkHx/qThnYV+a0Mk9+1/i57pquFtgHq4bPwRniVtyiLdto3zCwB+CWTKjA7ggMijqTPW
	BjbYbfPSzAG1mTtyg/uULGOERvGhqjjuiVswC8hCUjEdn4wm2VOtniy+cz8gruWU3b+mKKoYDjR
	yOcTc1O/VukS6jJ3J59Y3rNdi9b3+P4U3YfG5HmV+zGpCzEcaglfWlolCHHgsKT21qR0jpDa8lQ
	oKLDYvgOOT0zm2eh36NgZElPsoKMtTxKTCbiYh9ZCHvoHJzNR4rc4sFrsWGdA4+01QEnAzMws5t
	cA74aGtluav0cHnjL54TblfTUuET3Qa7UCns6qgTQfMmbVST6U49XYcDBAyiv1JkQmCyrtE41OB
	aIRRAPgYKSiZ4fRm9clBS8IfLiKrmJleHuVZbtpt+E+6HO8XnsRwQEigIcKDGlx7wwUQ4DB3t
X-Received: by 2002:a05:600c:c174:b0:4bc:67b9:d1ed with SMTP id 5b1f17b1804b1-4bd9e0ec5b9mr99283785e9.35.1797614020099;
        Fri, 18 Dec 2026 09:13:40 -0800 (PST)
Return-Path: <fabien.thomas@smile.fr>
Received: from localhost ([2a01:e0a:8cc:5b00:2270:efa7:7aaf:bcdc])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4ed232sm7716205e9.10.2026.12.18.09.13.39
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 09:13:39 -0800 (PST)
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Fri, 18 Dec 2026 18:13:38 +0100
Message-Id: <DNO0ZJSVF1HQ.3IVBXE1BLJQC4@smile.fr>
Subject: Re: [OE-Core][scarthgap][PATCH] curl: mark CVE-2026-80231 as not
 applicable
From: "Fabien Thomas" <fabien.thomas@smile.fr>
To: <UpStream_IP-SH@bmwtechworks.in>,
 <openembedded-core@lists.openembedded.org>
X-Mailer: aerc 0.22.0
References: <20261204084914.500120-1-UpStream_IP-SH@bmwtechworks.in>
In-Reply-To: <20261204084914.500120-1-UpStream_IP-SH@bmwtechworks.in>
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 18 Dec 2026 17:13:46 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253329

On Fri Dec 4, 2026 at 9:49 AM CET, Suresh H A via openembedded-core wrote:
> CVE-2026-80231 describes an issue in libcurl where HTTPS
> connections may be incorrectly reused when different Native CA
> Store settings (CURLSSLOPT_NATIVE_CA) are used.
>
> The vulnerability is specific to Windows and macOS platforms that
> utilize the native certificate store. Linux-based Yocto targets use
> OpenSSL/GnuTLS certificate stores and do not exercise the affected
> code path.
>
> Signed-off-by: Suresh H A <UpStream_IP-SH@bmwtechworks.in>
> ---
>  meta/recipes-support/curl/curl_8.7.1.bb | 1 +
>  1 file changed, 1 insertion(+)
>
> diff --git a/meta/recipes-support/curl/curl_8.7.1.bb b/meta/recipes-suppo=
rt/curl/curl_8.7.1.bb
> index 4f6ffbbed5..945588c25f 100644
> --- a/meta/recipes-support/curl/curl_8.7.1.bb
> +++ b/meta/recipes-support/curl/curl_8.7.1.bb
> @@ -72,6 +72,7 @@ CVE_STATUS[CVE-2026-9547] =3D "not-applicable-config: v=
ulnerable libssh backend is
>  CVE_STATUS[CVE-2026-82209] =3D "not-applicable-config: public suffix lis=
t support is disabled by the recipe with --without-libpsl"
>  CVE_STATUS[CVE-2026-12064] =3D "${@bb.utils.contains('PACKAGECONFIG', 'l=
ibssh2', 'unpatched', 'not-applicable-config: SCP/SFTP support is not enabl=
ed in PACKAGECONFIG', d)}"
>  CVE_STATUS[CVE-2026-19931] =3D "${@bb.utils.contains('PACKAGECONFIG', 'k=
rb5 negotiate-auth', 'unpatched', 'not-applicable-config: GSS-API Negotiate=
 is disabled', d)}"
> +CVE_STATUS[CVE-2026-80231] =3D "not-applicable-platform: Affects only Wi=
ndows and macOS systems using libcurl Native CA Store (CURLSSLOPT_NATIVE_CA=
). Linux/Yocto targets use OpenSSL/GnuTLS certificate stores and do not exe=
rcise the vulnerable code path"
> =20
>  inherit autotools pkgconfig binconfig multilib_header ptest
> =20

Hello Suresh,

A similar contribution was sent a month ago [1] and is on hold,
waiting for the upstream fix.

I will drop this patch, sorry.

Regards,

[1]https://lore.kernel.org/all/20261104105645.2523473-4-dkelaiya@cisco.com/
--=20
Fabien Thomas
Smile ECS

