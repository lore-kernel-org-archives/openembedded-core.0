Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.15625.1797005680493700708
 for <openembedded-core@lists.openembedded.org>;
 Fri, 11 Dec 2026 08:14:40 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=jHAZJvU2;
 spf=pass (domain: smile.fr, ip: 209.85.221.45, mailfrom: yoann.congal@smile.fr)
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-490d59c3f0aso543594f8f.1
        for <openembedded-core@lists.openembedded.org>; Fri, 11 Dec 2026 08:14:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1797005679; x=1797610479; darn=lists.openembedded.org;
        h=in-reply-to:references:subject:to:cc:from:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=naN5gCznQhw5PuzXB5AdYEUNA2ooQKIG3oq8+Fx7f8U=;
        b=jHAZJvU2GtE9kiHFtwXpYn3liqq1eUAA0e/q5CQ2cNjm+iGF0wdoATH1+Qt/G1f6lI
         X/hr3bp0cioTivolnrhswiDX64rq59OgHEOdVBIhVnH600PvbDaoiuFpzGG9qE8EUG6V
         cEsY7VNTA7Y7iU6WWaG+a96G2QfTuBqVZfe/vHKhTnUmUqeP+oYr6n6pMZpgQbrS5oNT
         95y2rO18YJO6/l9DcHFx1amrKVrpXexoP9BGBRX+yqmSi+1T5Rh6TZqbUH+EtnsxBVjW
         7w/DJcJuq7IjFHyaeUnCxkT5G9+jB1ytKEfHbNra9uN62rSTgLbkVSTh2jq7okf4bHz+
         1qfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797005679; x=1797610479;
        h=in-reply-to:references:subject:to:cc:from:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=naN5gCznQhw5PuzXB5AdYEUNA2ooQKIG3oq8+Fx7f8U=;
        b=hzfht6/YyEZf04C9R7POTp3yfsb+7j52/v0clHehWP0qjn1YyDxrghoxH1zWbc1YVh
         TwR5T4iW48zl/dIgiUuocTfk89S67Xc8d5cO0dDOHFxM88g4fOjrwcUvLRGfowFou5CA
         AfQFab665v5SXgMIt4Pzo8Zr4uycoZGNIHcfiiEtnYYA4pnJlNuLP3DBw25lV6zNVG5n
         n0YD2sMn1i99OTaWUshT0nSxEwWUBb8KViNwTKedu3ANwrSwxcNX5je0GJCpiLoPhXYl
         AzT8OpAgrOmiKGEE+Xgym8B5RNVQC+aB5UvefiGkEzhU+sEpSvnaUJ4UAKc+VgVrv1Xl
         +eiA==
X-Forwarded-Encrypted: i=1; AL+hErE2xkkwXRF/ihWjyaMZJP+20ePmcIvr37pkTd0FPMXsLsDkgGQ5NQ1a8Z6XNaWqtfbDpYFpRTME86dH5Ic/7Tv29Q==@lists.openembedded.org
X-Gm-Message-State: AB4q+uGBR/JNwMboHP2NvJPJh3mTOQRY/0dkAn0nL7TsEodFyBRYw1Oz
	ZmnEZDFz8USc+7ceWgTtpBzI+rRJzMewG32odJeJyGGy6i10elcU5Byn7t0yGfQ2ZtbwB0rvvmQ
	SKasYrLM=
X-Gm-Gg: AZFdTZcfejp8Y6vcrENWE5zawRFLON/lm9D2qkE9BT1rh+q2dAeyHaOzOUMLIjJRAFs
	18jiD93TZ2+slvKJUdNBLuNwWl/YOfaP14QeElpmjPKgJs5bdrQ2EoA6Ii3E/P2XfjYATxXLz0d
	8y6zV7D/d51swx3u/yZXT1onDRi9V5YaA0Lhydo2XZSUGmKU8m/nsNTL56VnNdLMlKLv+MqCZYp
	DVQdcmo6GYCTbfd0Ro2fcKY8D3StTLLJt8vxfZY7j7N6ufRymgtiXa2l3KnnEW4Vavt10GYeSCZ
	9tQ8sDmwFLUe551fGmU+BFKfQH7HZFg4UmMU97DaW1yPSVA1cOJlacflgXS2Uqc4TM7ju4GSW3t
	x4RyvEsepQHR4bMiPBqfqiv6hAOpFgTcS61Gm2fZ8BtBiDsrx7IFjq77kqcyntYiu4+xpfnzDjh
	1HVqhRvGVagnf+XcFYsIYJzgsbJLIU7KU28h9hCXoMtKX+b3GObamOQN1mHhNUzSLXChZguNHbY
	Hicv6HGkbsyWofrFPGXf1Tq4BPxrsctxLkwW638/Riqp3QQhgI1VHcaTY6kjW/PDgsUx0NitdEX
	ht5gfaFFvgWN8LVEGUHTmNP17sOsEjlxSqAUBbB08w9Pfm39bBvBN6/LnRhTM4bylDxA0xI8c6v
	oD2I5FgE8cN5ctjUG5d6Sv+G+kh/uotUSix+luA==
X-Received: by 2002:adf:f681:0:b0:4de:5621:7b9a with SMTP id ffacd0b85a97d-4e340474f20mr4502362f8f.50.1797005678882;
        Fri, 11 Dec 2026 08:14:38 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from localhost (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3430b75afsm6094208f8f.53.2026.12.11.08.14.38
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 08:14:38 -0800 (PST)
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Fri, 11 Dec 2026 17:14:38 +0100
Message-Id: <DNI1CJZMWKLM.2UTIUE2IGAF2X@smile.fr>
From: "Yoann Congal" <yoann.congal@smile.fr>
Cc: <paul@pbarker.dev>
To: "Darsh Kelaiya -X (dkelaiya - E INFOCHIPS PRIVATE LIMITED at Cisco)"
 <dkelaiya@cisco.com>, <openembedded-core@lists.openembedded.org>
Subject: Re: [OE-core][wrynose][PATCH v3 2/3] curl: fix CVE-2026-11564
X-Mailer: aerc 0.20.0
References: <20261208093247.906636-1-dkelaiya@cisco.com>
 <20261208093247.906636-2-dkelaiya@cisco.com>
In-Reply-To: <20261208093247.906636-2-dkelaiya@cisco.com>
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 11 Dec 2026 16:14:49 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252667

On Tue Dec 8, 2026 at 10:32 AM CET, Darsh Kelaiya -X (dkelaiya - E INFOCHIP=
S PRIVATE LIMITED at Cisco) wrote:
> From: Darsh Kelaiya <dkelaiya@cisco.com>
>
> Reinitialize native CA selection from the saved SSL options for each
> transfer, so switching an easy handle to custom CA material stops
> retaining the native platform store [1][2].
>
> Include the origin-aware TLS prerequisite [3]. Adapt its initial-origin
> tracking to curl 8.19.0 while preserving the client certificate, key,
> SRP and pinned-key restrictions. This keeps the upstream automatic
> client-certificate origin check without importing the peer refactor.
>
> Include custom proxy CA blob tracking [4] and the corrected successful
> CA-option tracking [5]. Keep NULL as an explicit custom choice so it
> does not restore a disabled default CA bundle, path or native store.
> Omit the earlier prerequisite reverted by [5].
>
> Include case-sensitive IPv6 zone comparison [6] and initial-origin
> inheritance for pushed HTTP/2 handles [7]. Deep-copy the owned snapshot
> before push setup and discard the new handle if allocation fails.
>
> Extend unit3303 for origin/proxy CA resets, explicit NULL choices,
> case-only zone changes, push-origin ownership and fresh-transfer state.
>
> [1] https://github.com/curl/curl/commit/d69bfad3fa3daf5e72331f68706676078=
28d5891
> [2] https://curl.se/docs/CVE-2026-11564.html
> [3] https://github.com/curl/curl/commit/d3391229b0a0eb04f1ffe85f1483a890c=
5e00009
> [4] https://github.com/curl/curl/commit/c46a7913e537381313a9a31e609530280=
379cb0b
> [5] https://github.com/curl/curl/commit/9a6d4ffc1b6c184fb2ec7c6e4879c835c=
b367689
> [6] https://github.com/curl/curl/commit/2bdaf35e72e1c0ddd4bf572c7b80123c5=
7074cdd
> [7] https://github.com/curl/curl/commit/0f3682e1e30e1b5e04e4b1cfb195eab0e=
2d85ced
>
> Signed-off-by: Darsh Kelaiya <dkelaiya@cisco.com>
> ---
> Changes in v3:
> - Apply the initial-origin checks omitted from v2 using the older
>   connection template, without importing the Curl_peer refactor.
> - Restrict client certificates, keys, SRP and pinned keys to the initial
>   origin, including opt-in automatic client certificate selection.
> - Track custom proxy CA blobs and retain explicit NULL CA choices,
>   following upstream's correction instead of its reverted prerequisite.
> - Compare unresolved IPv6 zone names case-sensitively.
> - Copy the parent's initial origin for pushed HTTP/2 handles, with
>   independent ownership and allocation-failure cleanup.
> - Extend unit3303 for CA reset, NULL choices, origin changes, proxy,
>   push-origin ownership and handle reuse.
> - Refresh HTTP/2 patch context after the share-reference fix.
> ---
>  .../curl/CVE-2026-11564-dependent_p1.patch    |  42 ++
>  .../curl/CVE-2026-11564-dependent_p2.patch    | 150 ++++++
>  .../curl/CVE-2026-11564-dependent_p3.patch    | 284 +++++++++++
>  .../curl/CVE-2026-11564-dependent_p4.patch    |  45 ++
>  .../curl/CVE-2026-11564-dependent_p5.patch    | 122 +++++
>  .../curl/curl/CVE-2026-11564.patch            | 478 ++++++++++++++++++
>  meta/recipes-support/curl/curl_8.19.0.bb      |   6 +
>  7 files changed, 1127 insertions(+)
>  create mode 100644 meta/recipes-support/curl/curl/CVE-2026-11564-depende=
nt_p1.patch
>  create mode 100644 meta/recipes-support/curl/curl/CVE-2026-11564-depende=
nt_p2.patch
>  create mode 100644 meta/recipes-support/curl/curl/CVE-2026-11564-depende=
nt_p3.patch
>  create mode 100644 meta/recipes-support/curl/curl/CVE-2026-11564-depende=
nt_p4.patch
>  create mode 100644 meta/recipes-support/curl/curl/CVE-2026-11564-depende=
nt_p5.patch
>  create mode 100644 meta/recipes-support/curl/curl/CVE-2026-11564.patch

Hello,

I've drop this one for now because it conflicts with another patch:
https://lore.kernel.org/all/DNI1AT9I0T66.2N08EAXPFM07J@smile.fr/
If needed, I suggest to discuss in the above thread to avoid mixing
discussions...=20

Regards,
--=20
Yoann Congal
Smile ECS

