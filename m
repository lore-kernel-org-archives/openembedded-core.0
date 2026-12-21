Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.55487.1797876516579993822
 for <openembedded-core@lists.openembedded.org>;
 Mon, 21 Dec 2026 10:08:37 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=Wos4eofA;
 spf=pass (domain: smile.fr, ip: 209.85.221.44, mailfrom: yoann.congal@smile.fr)
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4eb2bb4c578so3439434f8f.0
        for <openembedded-core@lists.openembedded.org>; Mon, 21 Dec 2026 10:08:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1797876515; x=1798481315; darn=lists.openembedded.org;
        h=in-reply-to:references:from:subject:to:message-id:date:content-type
         :content-transfer-encoding:mime-version:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dtquXa9fN+qkB4gsj4IpqCPbx5V5riYxTvFEC2tFz74=;
        b=Wos4eofAHg3os0wDWkqZwrAXdo8R3B9jBG6fjTs40BTfdnPHVZwdRJ99d6cXQPwXlq
         jXs/EQtGCWYFr838ffOnMXqgrv2GyKEVysFdBA5xxM5+GIzIDxUerUgW8Q5HGPHgkCv7
         Keln93vCquSrSP/0P3Ygo49ikMn2cT2hp2hl2aOj1uxAJVTs9/D4G++Y3Upo1UzVLmdd
         DH6f4gXq60AXRoix3N/rGG7IRa8awc2gdQCoSewWI9pLYeFRGIsm1868e2A3rcmTrCBL
         fm4knO91ZScmofNxf5btih0c2uRnqEZEcq/9URwwL4NASV10arzvvqovQcUg1o7uiHjL
         mPdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797876515; x=1798481315;
        h=in-reply-to:references:from:subject:to:message-id:date:content-type
         :content-transfer-encoding:mime-version:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=dtquXa9fN+qkB4gsj4IpqCPbx5V5riYxTvFEC2tFz74=;
        b=UXEYWn/fNsE0nDZ8J+2aCce/LqUegYf7QLbITLXD95EQCxiXbSK4AeHlCJMOQ8Lcne
         GWUagAwKT+32ITHqzlSfBOywxz19Q9r371N5Cp6goWn85s1LRhO/fKl6R1YR/8Y1SWnx
         E3iNiLLhY1wSQoQK3+yymY1LGw7c3owvwTN8E1KMKvj8sxah3BuexmNowUn29Z5416Pj
         uLY02vxtq8xg5fj6vHQSJ+yoHbikEuXMn8fsYfjyexPjM/X9SQEuR+GRpxCeDmIaoAoF
         bVju6G6E/VNt+jaR46Kg08F8+hcYtdBdN+JACMrNzQsleyuVAUnaZtqzAIMr873HQvyH
         +53g==
X-Forwarded-Encrypted: i=1; AL+hErEp9qX2BHlMTY72yhAQthcIQUwiMaD8+7airSQv11l+fqYPOZi+KsF1Q+I5+e32BUjHoNhug70wnxJRG+jmU6Ie8w==@lists.openembedded.org
X-Gm-Message-State: AB4q+uF6/K8NNpIzGhQK3yWTQK6prdSMvxbHf60A4rN0ytq1D9N75dd1
	ph9ZX7gbTQIkeNcfjMU4+3kzNZN7y1A83j3iGikHjfBWyRX1pFEzpBaSBcvU09uYrY4=
X-Gm-Gg: AZFdTZdfHeQEYOCoMYY+GkJwRwt05Hv4K7Pe+wxaHJwOz2s/nyFHez9oOJRaAV+fU1Q
	5CpGU7ZIfJey5V7U7DCbeepGWV74gsgr1LWkQB23Xh1Y1OjjkDblT0wVXOj9NFMNEw5sEBk7HZK
	CkHqwpY5B+C2dKmuhdQYf8s2UM5ZhWO4O6Cja1wpVeQjtJiLFTq6xC/BtjBa5/tc0nNb4mMuVFc
	PNaqihTAydxvYejc74sHpPGYm6KnjPSPQXJctKgwNMjqhIWGg2pnr2EgxVvaRZPhGBSbB0Fzyj1
	w/eEvhFUeZr+DmUZE415zU6OPCG3cI7D2aUo1ZncTotWsT5RwdoLPJaZAyWOJaptHFTI4edtJTQ
	b7RbXmOeGVVXg1BPM87HosebmbuoQlFhj/hh78shx829D+EHv2mWQidwsnkV3aFRpbv5GjdOSjM
	xOc77sFuxoj1fOQ7+Nbd3dIaZJNaM+Esyj67HC8VYcP68rioV5Byup8fqjvIKpQsyJLsSnI5W5Q
	ugqFGSBwWX+mdwBJ3lRBxBlu4LKD+T2vZ86sWLPdUcnvSWDA16aEMaf6t44Y5WGQkgriOKiHk28
	GjqrQnp9vrucdlQpVAVGVY/1kz43Q5bKU7QxweT7jOk7k8+BYpVbKGnorwxH9eiBbbh15aOeS4I
	GFQ0eQvt9i105D+WiNnVR/ZuITkkyvOIorslyzw==
X-Received: by 2002:a05:6000:1883:b0:4e1:d343:2127 with SMTP id ffacd0b85a97d-4eef349d16cmr12465214f8f.4.1797876514906;
        Mon, 21 Dec 2026 10:08:34 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from localhost (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee0f46147sm18922027f8f.11.2026.12.21.10.08.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 10:08:34 -0800 (PST)
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 21 Dec 2026 19:08:34 +0100
Message-Id: <DNQM18GIU73P.1LLM48ZG2QB45@smile.fr>
To: <dkelaiya@cisco.com>, <openembedded-core@lists.openembedded.org>
Subject: Re: [OE-core][blacksail][PATCH v2 1/2] perl: fix CVE-2026-15534
From: "Yoann Congal" <yoann.congal@smile.fr>
X-Mailer: aerc 0.20.0
References: <20261210100102.2269820-1-dkelaiya@cisco.com>
In-Reply-To: <20261210100102.2269820-1-dkelaiya@cisco.com>
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 21 Dec 2026 18:08:37 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253495

On Thu Dec 10, 2026 at 11:01 AM CET, Darsh Kelaiya -X (dkelaiya - E INFOCHI=
PS PRIVATE LIMITED at Cisco) via openembedded-core wrote:
> From: Darsh Kelaiya <dkelaiya@cisco.com>
>
> Backport the two upstream regex cache changes [1,2] identified in the
> CVE announcement [3]. The first adjusts the countdown states so the
> second can use STRLEN counters and guard cache allocation arithmetic.
> The follow-up discussion clarifies the affected version range [4].
>
> The same source changes are merged on OE-Core master [5].
>
> [1] https://github.com/Perl/perl5/commit/568e6fd238867bb9e99fa3f47cba3169=
009239e0
> [2] https://github.com/Perl/perl5/commit/54cf3d44cbbedd17d774e9a37921963e=
8fd5d0cb
> [3] https://www.openwall.com/lists/oss-security/2026/08/09/12
> [4] https://www.openwall.com/lists/oss-security/2026/08/09/13
> [5] https://git.openembedded.org/openembedded-core/commit/?id=3D490e4b309=
d15a5653d61371608972ac2000ecfc9
>
> Signed-off-by: Darsh Kelaiya <dkelaiya@cisco.com>
> ---
> Changes in v2:
> - Justify the local changes in p2's Backport Changes section.
> - Keep the source hunks unchanged and cite the OE-Core master fix.
> ---
>  .../perl/files/CVE-2026-15534_p1.patch        |  79 ++++++++++
>  .../perl/files/CVE-2026-15534_p2.patch        | 136 ++++++++++++++++++
>  meta/recipes-devtools/perl/perl_5.44.0.bb     |   2 +
>  3 files changed, 217 insertions(+)
>  create mode 100644 meta/recipes-devtools/perl/files/CVE-2026-15534_p1.pa=
tch
>  create mode 100644 meta/recipes-devtools/perl/files/CVE-2026-15534_p2.pa=
tch
>
> diff --git a/meta/recipes-devtools/perl/files/CVE-2026-15534_p2.patch b/m=
eta/recipes-devtools/perl/files/CVE-2026-15534_p2.patch
> new file mode 100644
> index 00000000000..5ef6a80804e
> --- /dev/null
> +++ b/meta/recipes-devtools/perl/files/CVE-2026-15534_p2.patch
> @@ -0,0 +1,136 @@
> +From 54cf3d44cbbedd17d774e9a37921963e8fd5d0cb Mon Sep 17 00:00:00 2001
> +From: David Mitchell <davem@iabyn.com>
> +Date: Tue, 30 Jun 2026 12:14:52 +0100
> +Subject: [PATCH] regex: make superlinear cache 64-bit clean
> +
> +(See the previous commit for an explanation of what the SLC is).
> +
> +The iter and maxiter variables associated with the SLC are currently
> +declared as I32. This causes various possible issues, including
> +potential out of bounds reads and writes of the cache in the presence of
> +very large strings and many WHILEM nodes: for example when the string is
> +over 128Mb and there are 16 nodes (the max).
> +
> +Following on from the previous commit which made iter never be negative,
> +this commit changes the variables' type to STRLEN (typically equal to
> +U64 on 64-bit systems) and does calculations in a way to avoid potential
> +overflows. If an overflow *could* occur, the cache isn't enabled.
> +
> +Previously, a -ve overflow was "fixed" by setting maxiter to I32_MAX, an=
d
> ++ve overflows weren't detected.
> +
> +No tests are added, since this code only affects very large strings
> +using lots of memory and iterations, and such tests would crash on small
> +memory machines.
> +
> +CVE: CVE-2026-15534
> +Upstream-Status: Backport [https://github.com/Perl/perl5/commit/54cf3d44=
cbbedd17d774e9a37921963e8fd5d0cb]
> +
> +Backport Changes:
> +- Use STRLEN for computed and saved cache offsets, and cast the
> +  pointer difference before multiplication. The cache bit count is
> +  bounded as STRLEN, but a signed computed offset can overflow on
> +  32-bit systems and an I32 saved offset can truncate a valid index.
> +  The cast keeps multiplication in the guard's unsigned width.

Hello,

> +- Skip cache processing when the allocation guard rejects the size.
> +  Otherwise a zero countdown can be treated as an active cache and
> +  access storage not allocated for this match. Ordinary WHILEM
> +  matching continues without the cache.

Sorry, I still(see v1[0]) don't understand why we would need to carry
this change that is not upstream.
If the change is needed upstream, then you need to submit it then add it
in OE-Core as a Backport.
If it's not needed upstream but here, it should be explained.

You need to understand that the bar for code that is not upstream is
really high and this explanation is not enough.

Finally, a clearer way to get this merged would be to backport
54cf3d4 as close to upstream as possible, and after this one add another
patch for "goto whilem_no_cache" with its proper 'Upstream-Status: '.
Here, it looks like you are trying to smuggle new code inside a Backport
and I don't like it.
Since we accepted this on master, you might also need to send a
commit to split the patches.

[0]: https://lore.kernel.org/all/DNFH350L5KC3.2UM5688XDIGKK@smile.fr/

Regards,
--=20
Yoann Congal
Smile ECS

