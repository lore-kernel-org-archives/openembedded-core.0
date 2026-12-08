Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.10101.1796727944079544054
 for <openembedded-core@lists.openembedded.org>;
 Tue, 08 Dec 2026 03:05:44 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=Qus3MQ2/;
 spf=pass (domain: smile.fr, ip: 209.85.128.51, mailfrom: yoann.congal@smile.fr)
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so35962095e9.2
        for <openembedded-core@lists.openembedded.org>; Tue, 08 Dec 2026 03:05:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1796727942; x=1797332742; darn=lists.openembedded.org;
        h=in-reply-to:references:to:from:subject:message-id:date:content-type
         :content-transfer-encoding:mime-version:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=z+bEoje0epY5zTheuLswWR5K8euvzFNkvgZG9gbY0u0=;
        b=Qus3MQ2/CfnwfGkR3aLsdCDdZ9Sq7vbYWMXO/ZLk39BUyki5Th5S641g19YSuB/+wD
         OAOXbIpNR9lBQo3zlqZ7psqmuT0fzbtJq2b8EwK3ANl+e1is1gfR6LkK8uN0i/zk+Dp+
         nWGgYwNL8Gc5xlUon/AU69tlvD3nOHza2QQapxUo7VLkxiGrW7fi5U3L8U/0zodyCdyA
         DWWh36Xd0D7zTdWVUUeN3wJGmAVlsSdoQem7zjwvSMn46tiTtP0frz86shnFIJ3XaTax
         7Os4tS42crsn89D3+MPsjYp8FkfOvQ28lTdT97GYpIApmXdyfJ1gl4KAkd7kD3TgOXkB
         IkJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796727942; x=1797332742;
        h=in-reply-to:references:to:from:subject:message-id:date:content-type
         :content-transfer-encoding:mime-version:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=z+bEoje0epY5zTheuLswWR5K8euvzFNkvgZG9gbY0u0=;
        b=RVJkVIZRWRalJCBop/yTIU/aJZr7ArHnCvS5qOJK5/NKuwrvwWppcHp6Sr+zF7k8Gu
         siv+QB/mDmLbEA+Z0ayCx+NJNiW3MIBcBqCAGnM3vIdIU46z70igmUYEBr5kttKixFzY
         8OU93hfPSRe9ZJ/pGJTK4PErcgLXr5nWVWAHLXF1wUddHfCV0cmM14ttK6Yklyj5WpdE
         581Yr6sJnjM5nx9DjmehFvYAWaKSlR7de7+0VuCp1QPBb2MoB4PV7h6lXBcH9rLQk1Z/
         HRoHqPht+vYVgmvTnSRclhsBiPjiSjObhD0ziC5cfxxIYIiUYd3PgpYUsGCuW3h1eNfF
         nD6g==
X-Forwarded-Encrypted: i=1; AL+hErFwFKHTy5nj4jt0lgm/1rQR00bhGjjGVViPYWqBbo5E6VUlzQrwVj18xuUsHMuJpxkg0tg0pNmv4SWSeZWcid78Xg==@lists.openembedded.org
X-Gm-Message-State: APuU4Z9W6k0Qb7psmGdR/RrdDsAW2Vc3jF3zxmcWDvmViAf956sgNKFR
	j7UEXGIaXlJ6N24/9TDaDHPktc8oYHT4GhUWUjMN12qYr6034wEGpk46bWdyzCNWSyI=
X-Gm-Gg: AZFdTZf2Uhk5Sa+lRYuxdHBZYghinQXl2KmFlx9xsP34rs+7LQOVUHqaLWme/IAJja/
	BSBNUWmAmMnakviY9Erhh3BcdL1j/32nuYgfHY8Zmgy555WK9HlIJ6rTjw6WDD0lI2ZoDchXfwP
	KjJQaLrPkevU+cwvE2m0CkLJd2ByDrS3rf5A75/rv24SlXxNOi3mVlMb6XWmMp4tpaQe4rl8S7C
	vZq8RH6pspPGose0nArYUEk9tGREFaX3Cg9odeRs1GBvTkTYDurM08ZV9t770+QacM+nWJ6txs7
	WFnaMLbFwHmPSQ+CR1JWcLbpJa/4Fk5++7Q8L3LjHo3Xx0flNDUz/3rhflWk6f3r1cVGjiWep/g
	NfxvUgoeDeOYU0039dGQvih61RkFNEab21ynVCgwpAosxxDmfJ9opoZde9Y2yI4HKquzNF2Q1Pu
	5VB4bx5if6hyvPfObvcN9rtV93cxsrlQQlSpifG2aMhk9Qdp+b00Nll49HfzPpZJ4Qse2q0Xq6t
	HUO7RVSt1QcER9SGkty5a5F634foIxhPST6x8O0x1/1Mv6g4VgY3bLDpGUzRk7A/ZCWKpMlqkwA
	ZRBA2Zg+Fse6KMu9Qg3Hn2ljGJrcl0en/dLKMH+yeRdSicp1HvVBVLPXm14qnfR8Aa8ouIVLlgW
	tM7TJr1lauznKLk9b
X-Received: by 2002:a05:600c:8b86:b0:4bb:d46d:a400 with SMTP id 5b1f17b1804b1-4bbeb8df1femr247997325e9.25.1796727942391;
        Tue, 08 Dec 2026 03:05:42 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from localhost (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4def4e64ad8sm2031678f8f.4.2026.12.08.03.05.41
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 03:05:42 -0800 (PST)
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 08 Dec 2026 12:05:41 +0100
Message-Id: <DNFAWDKXCHZV.1HW3HCTZFPZ4T@smile.fr>
Subject: Re: [OE-core][blacksail][PATCH 03/10] openssh: Fix CVE-2026-106587
From: "Yoann Congal" <yoann.congal@smile.fr>
To: <asparmar@cisco.com>, <openembedded-core@lists.openembedded.org>
X-Mailer: aerc 0.20.0
References: <20261124105533.348654-1-asparmar@cisco.com>
 <20261124105533.348654-4-asparmar@cisco.com>
In-Reply-To: <20261124105533.348654-4-asparmar@cisco.com>
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 08 Dec 2026 11:05:48 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252256

On Tue Nov 24, 2026 at 11:55 AM CET, Ashishkumar Parmar X (asparmar - E INF=
OCHIPS PRIVATE LIMITED at Cisco) via openembedded-core wrote:
> From: Ashishkumar Parmar <asparmar@cisco.com>
>
> This patch applies the upstream fix as referenced in [2], using the
> commit shown in [1].
>
> [1] https://github.com/openssh/openssh-portable/commit/526fd2771342f36142=
099bec82c49ce0457c5016
> [2] https://ubuntu.com/security/CVE-2026-106587
>
> Signed-off-by: Ashishkumar Parmar <asparmar@cisco.com>
> ---
>  .../openssh/openssh/CVE-2026-106587.patch     | 56 +++++++++++++++++++
>  .../openssh/openssh_10.5p1.bb                 |  1 +
>  2 files changed, 57 insertions(+)
>  create mode 100644 meta/recipes-connectivity/openssh/openssh/CVE-2026-10=
6587.patch
>
> diff --git a/meta/recipes-connectivity/openssh/openssh/CVE-2026-106587.pa=
tch b/meta/recipes-connectivity/openssh/openssh/CVE-2026-106587.patch
> new file mode 100644
> index 0000000000..db60004ea2
> --- /dev/null
> +++ b/meta/recipes-connectivity/openssh/openssh/CVE-2026-106587.patch
> @@ -0,0 +1,56 @@
> +From 65a4ca5e5fe7b0980991829f09f06c3c66572289 Mon Sep 17 00:00:00 2001
> +From: "djm@openbsd.org" <djm@openbsd.org>
> +Date: Wed, 16 Sep 2026 00:35:09 +0000
> +Subject: [PATCH] upstream: Correctly handle some options that accept "no=
ne"
> +
> +Some options, including AuthorizedPrincipalsFile were documented as acce=
pting
> +"none" as a way to disable them, however when overriddes by a ssh_config=
(5)
> +Match keyword, this argument was being interpreted as a literal file.
> +
> +With Chris Rohlf in collaboration with Claude and Anthropic Research
> +
> +ok markus, deraadt
> +
> +OpenBSD-Commit-ID: 802f3a7695eba20924c05e500b0ecd34ec877756
> +
> +CVE: CVE-2026-106587
> +Upstream-Status: Backport [https://github.com/openssh/openssh-portable/c=
ommit/526fd2771342f36142099bec82c49ce0457c5016]
> +

Hello,

> +Backport Changes:
> +- Omit the servconf.c OpenBSD revision-only hunk.
     ^ This is obvious enough that you can omit stating these.

> +- Retain the existing post-authentication cleanup and undefine
> +  CLEAR_ON_NONE after clearing the three pre-authentication options.
     ^ Here you explained *what* you changed but not *why*. I need this
       reasoning to judge the validity of the backport.

Since this is the second review on the 10 patch series, can you look
through those patches and, if applicable, do the same fixes?

Thanks!
--=20
Yoann Congal
Smile ECS

