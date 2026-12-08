Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.3371.1796771000957871100
 for <openembedded-core@lists.openembedded.org>;
 Tue, 08 Dec 2026 15:03:21 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=mV55k1l8;
 spf=pass (domain: smile.fr, ip: 209.85.128.44, mailfrom: yoann.congal@smile.fr)
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so1834615e9.2
        for <openembedded-core@lists.openembedded.org>; Tue, 08 Dec 2026 15:03:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1796770999; x=1797375799; darn=lists.openembedded.org;
        h=in-reply-to:references:to:cc:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=eBJCmKY3DwkcwvZKlVJXZNfWj05fCd98tbIeI1dS/L4=;
        b=mV55k1l80sbDAaciqNKJXVmiIYPBvvHR74leBR4wNRJz1n4q6UUrwL+ZMBb5ncosLM
         uZHivebYzKQTfXvgTb2EIwbXcNQYdgTFfbQM8huNqcQZyFxOoQEG0yBGCY3PiV9ylY91
         cHopFlBMryyLb4Gc/AF/VaMt1q+uti+pJdB52lThVrSr72s04sy7WTjG73bVWK9Xv7J1
         nGXClGfZcAM/Gyn6rKrZz+O+2tQEu7GusQts1dFJFwJl8k1+srb5gxwxq5xqysjT6OSD
         lp4H8UWpkP/tsmUJyl2jXrBWYBYIPb1EwJF9nQY1fXI/tFApAujkZ9K9FP+olbVaAH/j
         t8Pw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796770999; x=1797375799;
        h=in-reply-to:references:to:cc:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eBJCmKY3DwkcwvZKlVJXZNfWj05fCd98tbIeI1dS/L4=;
        b=BZECxOHU7glFAR1R6ZeQZUnafc+wdSSj+f5PfSGt50J/r9RvfT0344Yh9AVS9ungUm
         8oVmYotVdhgFNKFbjnZ8Y/TegoMAB6t7r1bMs4MiL7Zik4s3dqdDhTcIrCSin7ipj06W
         WxEBIQSAOWIzG5XOCEZMcMNQ2lBnzD3Pg/qGFi9YP7irs+dhEOpuMEIJLuWUQFm2JkW8
         no49zM5ZyN/D3GGgNxVWwqMuxdUCbBobFeUJXfqY6Zp+jZqC+RhVs/O37xpBeqWQs+K6
         PjArCZoU4P2/G/1pRf8o2+01jeaorFrtmhMyDN5jfP9ckpqA3pXUv6DT4UYl4/605Jcu
         moEg==
X-Forwarded-Encrypted: i=1; AL+hErHMIHWldeas6KNZB47x//OwUh/xekRrZsRb1iKMYlbsdeoRTGki5P79lubWmMgySUHGLVk3uWRjQSBBURIQSu9qZA==@lists.openembedded.org
X-Gm-Message-State: APuU4Z8alJO2Vl34YaCjSdi5Q5S8meLwEgPZH4O2OotKq3k4UcYMsYUk
	m/ouKmUZdLoxKTIul+OGlXqhZ9qzc4zGsFqPnivvPoVxq6IO6IF3nCOqRiOLnQTDIK0=
X-Gm-Gg: AZFdTZcP+OP1PS023oUp6Ybw8646+90k55073dlsvBWxmhabgxQM641VMGFUnybMnzo
	OIKAhcD3/0JkzdKimtO86JqC/cLu2+ZsEd1e6xOTbVlgTKNzAXNpQGN4g71abnodAlri0pKTh5e
	1tHF6m3ADH+mIgxK/X1KN3KNPXWPKpuCXqNXdXrnmu61pluF0qa3t+qRLfApe6bgbflB2Oaj1lx
	3BEBQY+iGJSt/gtEvj7E5lBvnYbsSDyccCZYCBn69qHKeE8bqXZk0gF2P0QMNEz7M8juXaoXwY1
	IcyeHSZFPAfpR2+pl5ol8rZWZtErFTYwZKcn9zPdgReVRM2YIArEa9KvzGTxSFTxndX3CcXqbA4
	twWXVFfEJnl693mI+RJoVXWGyS+UZmk4OKwJH4ESjvpfxqmg3oXUcQQXT+lKSZvWzLf3EoURVZp
	1SLgBpXlIqMGws6RfXh7SU8YgVGTjuEOBOGt2y2gA/mOZZVx0iqqt+cnuQu9yG63z/0HS+ZmRaG
	ZAuOcwsdgOJ0aA9/WRSSwUEIirBsoH1jouipUhErA+XMI5GCnxs2ZrxXL7o398iywiihsanbgXS
	bsBMk7/N+Md8p56V2fyA4YIRFHAh8De8BqMP9Rsk25sI4VcHnEsGqpT85Llwn93kVKD7ZeKdsxZ
	VZ0k3FsKrN4LcQfL2
X-Received: by 2002:a05:600d:12:b0:4a7:9006:b176 with SMTP id 5b1f17b1804b1-4bc0ed2ffaemr12017005e9.7.1796770999167;
        Tue, 08 Dec 2026 15:03:19 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from localhost (2a01cb001331aa0093cd17dbd152016f.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:93cd:17db:d152:16f])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e0295c5036sm1925106f8f.43.2026.12.08.15.03.18
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 15:03:18 -0800 (PST)
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Wed, 09 Dec 2026 00:03:18 +0100
Message-Id: <DNFQ5TJAM0UI.MT8V7BBESM5T@smile.fr>
Subject: Re: [OE-core] [blacksail][PATCH] gcc: Fix for CVE-2026-115456
From: "Yoann Congal" <yoann.congal@smile.fr>
Cc: <Sundeep.Kokkonda@windriver.com>
To: <Harish.Sadineni@windriver.com>,
 <openembedded-core@lists.openembedded.org>
X-Mailer: aerc 0.20.0
References: <20261124060835.2127766-1-Harish.Sadineni@windriver.com>
In-Reply-To: <20261124060835.2127766-1-Harish.Sadineni@windriver.com>
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 08 Dec 2026 23:03:25 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252314

On Tue Nov 24, 2026 at 7:08 AM CET, Harish via openembedded-core Sadineni w=
rote:
> From: Harish Sadineni <Harish.Sadineni@windriver.com>
>
> libstdc++: Fix std::from_chars to not read past end of input [PR127666]
>
> The bug report points out one out-of-bounds read and the second was
> found by an LLM. The testcase was generated by an LLM. The code fixes
> are artisanal handwritten code.
>
> References:
> https://nvd.nist.gov/vuln/detail/cve-2026-115456
> https://bugzilla.redhat.com/show_bug.cgi?id=3D2563044
> https://gcc.gnu.org/cgit/gcc/commit/?h=3Dreleases/gcc-16&id=3Df69969225a0=
91c2dc6c70f0cf2a43cca1ec25318
>
> Signed-off-by: Harish Sadineni <Harish.Sadineni@windriver.com>
> ---
>  meta/recipes-devtools/gcc/gcc-16.2.inc        |   1 +
>  .../gcc/gcc/0027-CVE-2026-115456.patch        | 141 ++++++++++++++++++
>  2 files changed, 142 insertions(+)
>  create mode 100644 meta/recipes-devtools/gcc/gcc/0027-CVE-2026-115456.pa=
tch
>
> diff --git a/meta/recipes-devtools/gcc/gcc-16.2.inc b/meta/recipes-devtoo=
ls/gcc/gcc-16.2.inc
> index 3497493619..ea7b25b6f5 100644
> --- a/meta/recipes-devtools/gcc/gcc-16.2.inc
> +++ b/meta/recipes-devtools/gcc/gcc-16.2.inc
> @@ -75,6 +75,7 @@ SRC_URI =3D "${BASEURI} \
>             file://0001-mapper-localhost-might-not-be-known.patch \
>             file://0001-Fix-check-for-working-assembler-gdwarf-4-option.p=
atch \
>  	   file://0026-CVE-2026-102010.patch \
> +	   file://0027-CVE-2026-115456.patch \
>  "
> =20
>  UNPACKDIR =3D "${TMPDIR}/work-shared/gcc-${PV}-${PR}/sources"
> diff --git a/meta/recipes-devtools/gcc/gcc/0027-CVE-2026-115456.patch b/m=
eta/recipes-devtools/gcc/gcc/0027-CVE-2026-115456.patch
> new file mode 100644
> index 0000000000..bbbbc34a17
> --- /dev/null
> +++ b/meta/recipes-devtools/gcc/gcc/0027-CVE-2026-115456.patch
> @@ -0,0 +1,141 @@
> +From f69969225a091c2dc6c70f0cf2a43cca1ec25318 Mon Sep 17 00:00:00 2001
> +From: Jonathan Wakely <jwakely@redhat.com>
> +Date: Thu, 1 Oct 2026 17:39:33 +0100
> +Subject: [PATCH] libstdc++: Fix std::from_chars to not read past end of =
input
> + [PR127666]
> +
> +The bug report points out one out-of-bounds read and the second was
> +found by an LLM. The testcase was generated by an LLM. The code fixes
> +are artisanal handwritten code.
> +
> +Assisted-by: LLM
> +
> +libstdc++-v3/ChangeLog:
> +
> +	PR libstdc++/127666
> +	* src/c++17/floating_from_chars.cc (pattern): Avoid reading past
> +	the end of the input. Remove unused variable.
> +	* testsuite/20_util/from_chars/127666.cc: New test.
> +
> +CVE: CVE-2026-115456
> +Upstream-Status: Backport [https://gcc.gnu.org/cgit/gcc/commit/?h=3Drele=
ases/gcc-16&id=3Df69969225a091c2dc6c70f0cf2a43cca1ec25318]
> +
> +Signed-off-by: Harish Sadineni <Harish.Sadineni@windriver.com>
> +(cherry picked from commit 524847fec983eaedca147840ce46fcbb0cd38952)

Hello,

Upstream commit had a `Reviewed-by: Tomasz Kami=C5=84ski <tkaminsk@redhat.c=
om>`
your patch does not have (There is a non-ASCII char in there so you
might want to check your tooling).

Can you send a v2 with this trailer preserved?

Thanks!
--=20
Yoann Congal
Smile ECS

