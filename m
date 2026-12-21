Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.50949.1797863964066487669
 for <openembedded-core@lists.openembedded.org>;
 Mon, 21 Dec 2026 06:39:24 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=nIoINz00;
 spf=pass (domain: smile.fr, ip: 209.85.128.47, mailfrom: yoann.congal@smile.fr)
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bcb9d0f8c0so1796445e9.0
        for <openembedded-core@lists.openembedded.org>; Mon, 21 Dec 2026 06:39:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1797863962; x=1798468762; darn=lists.openembedded.org;
        h=in-reply-to:references:to:from:subject:message-id:date:content-type
         :content-transfer-encoding:mime-version:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=73jNzgPTV50G5FoTSAtOsftEhfBNjBkGkUdyJTDqbzs=;
        b=nIoINz00GqoOhE3ly6Wj5zArFKO0zFa27FmFDCQKXNbMHlfJdshH+QDEKy2fmcvZaZ
         W6AeKkeUs6zeBG+WnsTZj2y3e+yZnxsR8Kffv5me88S1I+c7/8DGbvvTpEKsltTzH1DD
         5+pjalcmnx2JM3HD1QheNtFIunZv/XUp8g79cqPd4YC1rLSYMVU0NxQCqC6xE9qczGO4
         A7Gs/W74183Kz1lyyKpO0WsoCooIiOi5bT23L8/ovmSxtgsKJPMjWdW3HfhNH1GTcE1E
         ZY+oYc7aaj1Rdey7IXvTTeYyGB89zSdBZ52qmYyyEGHUrQVoBG7oBVsoTdN2CnhgXWXc
         BRQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797863962; x=1798468762;
        h=in-reply-to:references:to:from:subject:message-id:date:content-type
         :content-transfer-encoding:mime-version:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=73jNzgPTV50G5FoTSAtOsftEhfBNjBkGkUdyJTDqbzs=;
        b=kb94ZT6MtXsYgBUjT/PWCeWcDl9L+cEr+BwLM7c4siqd4bo2DdbwFOqWh+yx3yjFNZ
         jMMCsdZpPfNfKG4xXOs2DeM2u8Nbh1z2AFhQpK8uT9QCO1RbyaOak/MugKvJ86jR7sKn
         BMcM9krNRu49vtu07eM187s534QOot89t8nieCPSqAlq+dTRr2hX7t92mbi+oQUeG/PN
         uxLu6vTEgBlogkDcA3Le53GeiTt7tKDivyfIAoOOlirXrN0s+6ZYa+KHN7l+8xT7k2s1
         QUIAJyig7iFQpIoISYdDZL0JXI/Hbu/R7D35lT6V5XR/n1Phdb2bXIF6SJku1AvpD8Eb
         w3FQ==
X-Forwarded-Encrypted: i=1; AL+hErFPijWx6XVJRBtuQHYUeeHp9bkqOamKqP1Y5Iz6E/mPFFG0quNApX6lauP0ruWUQdOuf67t3hvhvxuZcL6NA9jczw==@lists.openembedded.org
X-Gm-Message-State: AB4q+uEHMUmVB9ClGS8NbreL3UJkQqHxq2ew+rMRXNKKGnZmIusLdRPs
	DPda2C0u3Tob6FN5vMls/t+PAQZs8gxsQQYsnnEos0jCZOp4GV6GyO6SNN5FJfXa8jU=
X-Gm-Gg: AZFdTZdCKJJT5LIXPox6BJr3yavIeI683JroFKbE2o61d4YXESHEhkWt8lMUcGIivkb
	hcEo5F/KmAT3IrNuWvxx9AQp+lcSwergZ3sMiMChtTIVf0IH4amBtipGLCFEHIHYwRaqWhGt6MR
	LIHSRYV3J9uzilEnd8hVXG9GHPQEfJZjgqMKG/egeJgdP6pwIVsb18T61a2aoKi/fE8GRi/8RSC
	/JiDT0Z289nAOqu3rWTfeaZGJO4GuYiBVUQpTr1jwqLIVip4x9SBRugGivk8t7w36mWetdNmtsV
	yPUKBAv7pR7yOPmcpzZCuOtnb87dnp+clCaPqOCdMwlLYIvi1h/oqSRH8UQeLFev7dkPMH1BRj4
	XEct9PiMoawlUamTjESQuOAiI+5U1dnkViF0uA8nFHrHXxAJ7NuvLaIDe77eJR+zWM+3qUUEdDl
	7Ae1rvByVDfbZI/EvIdWUBR82M9Y9EotDBNXoKqBlj3gdSa/VaTTqFisHPVxlkGHa97eSrtcvFZ
	brRJNetTBQBGq/1KRgS4Tc8/ejNNB6IQqe+x+Bbt9zDrkhFzd2Hvmx/PoNYe/qKtLmDiU06hwPx
	g2zUZAqZ/OBCsGFc36Wi+mqfQcmdRpzAm0NMXJkCeMqWQTS6zvhNVATODTU7UTq2nmeRHkI8Iwy
	LO7tF7lGntu0+AkevEBHQ9NwabNwJoc1Rn5qpdw==
X-Received: by 2002:a05:600c:310f:b0:4bd:8d60:42e7 with SMTP id 5b1f17b1804b1-4bdcce2e847mr4126745e9.10.1797863962466;
        Mon, 21 Dec 2026 06:39:22 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from localhost (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee238c2f9sm18148028f8f.57.2026.12.21.06.39.21
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 06:39:21 -0800 (PST)
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 21 Dec 2026 15:39:21 +0100
Message-Id: <DNQHL1Z39XHA.1FBZJUW0ELYEB@smile.fr>
Subject: Re: [blacksail][PATCH 2/2] sqlite3: fix CVE-2026-50813
From: "Yoann Congal" <yoann.congal@smile.fr>
To: "Jakub Szczudlo (Nokia)" <jakub.szczudlo@nokia.com>,
 "openembedded-core@lists.openembedded.org"
 <openembedded-core@lists.openembedded.org>
X-Mailer: aerc 0.20.0
References: <20261215144105.4632-1-jakub.szczudlo@nokia.com>
 <20261215144105.4632-2-jakub.szczudlo@nokia.com>
In-Reply-To: <20261215144105.4632-2-jakub.szczudlo@nokia.com>
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 21 Dec 2026 14:39:25 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253474

On Tue Dec 15, 2026 at 3:41 PM CET, Jakub Szczudlo (Nokia) wrote:
> Backport patch to fix CVE-2026-50813.
>
> References:
>   https://nvd.nist.gov/vuln/detail/CVE-2026-50813
>
> Upstream fix:
>   https://github.com/sqlite/sqlite/commit/c597ed79d1bd03f57198d10d1f431ad=
da293cf2e
>
> Signed-off-by: Jakub Szczudlo <jakub.szczudlo@nokia.com>
> ---
>  .../sqlite/sqlite3/CVE-2026-50813.patch       | 48 +++++++++++++++++++
>  meta/recipes-support/sqlite/sqlite3_3.53.4.bb |  1 +
>  2 files changed, 49 insertions(+)
>  create mode 100644 meta/recipes-support/sqlite/sqlite3/CVE-2026-50813.pa=
tch
>
> diff --git a/meta/recipes-support/sqlite/sqlite3/CVE-2026-50813.patch b/m=
eta/recipes-support/sqlite/sqlite3/CVE-2026-50813.patch
> new file mode 100644
> index 0000000000..ec99bc7dd6
> --- /dev/null
> +++ b/meta/recipes-support/sqlite/sqlite3/CVE-2026-50813.patch
> @@ -0,0 +1,48 @@
> +From c597ed79d1bd03f57198d10d1f431adda293cf2e Mon Sep 17 00:00:00 2001
> +From: dan <Dan Kennedy>
> +Date: Thu, 21 May 2026 14:58:36 +0000
> +Subject: [PATCH] Fix a buffer overread in the session module that could =
occur when
> + processing a corrupt changeset.
> +
> +FossilOrigin-Name: 869a51ae84dfaaf824c872e4b3024f35eea7fa67bb584759a2d42=
ebf8404ef6e
> +
> +CVE: CVE-2026-50813
> +Upstream-Status: Backport [https://github.com/sqlite/sqlite/commit/c597e=
d79d1bd03f57198d10d1f431adda293cf2e]
> +

Hello,

> +Backport Changes:
> +- Regenerated the hunks against the sqlite3.c of the 3.53.4 autoconf
> +  tarball; unlike 3.45.3/3.51.3, 3.53.4 already contains
> +  sessionVarintGetSafe() (added in 3.52.0), so both hunks of the
> +  upstream commit apply.
No need to explain what did not change (the section is called "Backport
*Changes*:"
* path change is fine
* the sessionVarintGetSafe() part sounds LLMy. Please remember that you
* have to disclose LLM usage[0] if applicable.

That said, patch is fine like this, I'll take it in my review/test
branch.

Thanks!

[0]: https://docs.yoctoproject.org/contributor-guide/ai-assisted-contributi=
on-policy.html#in-patches-and-commits

> +- Omitted ext/session/sessionC.test, manifest and manifest.uuid because
> +  the autoconf tarball does not carry them
> +
> +Signed-off-by: Jakub Szczudlo <jakub.szczudlo@nokia.com>
> +---
> + sqlite3.c | 6 ++++--
> + 1 file changed, 4 insertions(+), 2 deletions(-)
--=20
Yoann Congal
Smile ECS

