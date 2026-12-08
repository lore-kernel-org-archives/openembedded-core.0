Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.9751.1796726270950482182
 for <openembedded-core@lists.openembedded.org>;
 Tue, 08 Dec 2026 02:37:51 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=YrLSIE6L;
 spf=pass (domain: smile.fr, ip: 209.85.128.44, mailfrom: yoann.congal@smile.fr)
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bb6886d30aso41568885e9.3
        for <openembedded-core@lists.openembedded.org>; Tue, 08 Dec 2026 02:37:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1796726269; x=1797331069; darn=lists.openembedded.org;
        h=in-reply-to:references:to:from:subject:message-id:date:content-type
         :content-transfer-encoding:mime-version:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ItpP2GNfU3Ma9hGNbuQb8H1WjBnfh5PHNjWKq3XiGU8=;
        b=YrLSIE6LJFwunRYwstzFfOO6E6MtKYUJsSRnLmTweXs8Es335FohOm20UtDvFnt7hO
         /cIaVsqeGG4mXr7VZAqtLYaD/rFYgPQ8ga6ljTXUIMSvr8EqxXEw8CWE5sptrXxJtWzt
         vs8rjXlEL+KSMo2/jhbeayOF/qv+QiyQw/r5vA4WpIEeRxkqSIu0Bre0cxopyKcyi8gg
         L4iG2kLs8GsnJN49E+wrng5AxdBsKRjBRVRbDk8B470cJvyu5ZyQACZM1npDLos5wRzt
         OTdcRdUNSg227BOcGjcqelWXdxUFgfnPJibLRRMm8+TDGJUIZ0/4XpvhGJ3V2OipaFLE
         GRcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796726269; x=1797331069;
        h=in-reply-to:references:to:from:subject:message-id:date:content-type
         :content-transfer-encoding:mime-version:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ItpP2GNfU3Ma9hGNbuQb8H1WjBnfh5PHNjWKq3XiGU8=;
        b=lrXuSxJ82BAgz24ijgjsVaa25X9+QkyvrKkVTkjIu88aowMCtb0QTgoJZsFpy+7VnF
         1COC+KXTo5eI/9yJSqhq01mZ6QO45RWuizk5uH83pEMvgJEMJZwNI8Zk///cds77xaeG
         DNBlUQCwo1c7arvfhX0pAmU4EjWfhmKUpGdzI/IdxSWVuykmXTnG2zC9oAsuObCT7kpX
         hjsOoQwQ1Bgswvr44gA3Lx2euIswx2h/98Qrs7i/cHHrY7tjK9W8T7m4G18188MUIzE6
         Mb28mic+JG23k26s2e0O/DIpUZ21MLpk2xKkhoaATG8YgpXcgbgjtqQnbM4rWa+rXia1
         gzBQ==
X-Forwarded-Encrypted: i=1; AL+hErF65Q5DmuwgFs2KwdmBRCZ06FZUoPROzytYriQA3fcy61RZeNfs7g4/RPBq+amw0+3lhNSml3Qlefapyx+njuBIEw==@lists.openembedded.org
X-Gm-Message-State: APuU4Z9Xv+BuSspH07c94dzZZxvS+TZ9GoVe6MgrVYclecCqx63d1ZTH
	jx3JqXIfdkvwhFNLYk2ELsQ4T2+tUtW23BzqzTWa3KZQJeq8s66Ixml42EhT/F6/ZGg=
X-Gm-Gg: AZFdTZc+qwqTX/e1KijxqiSPPjrhGeu9oY9CJ3aqBgVMDx0gB0rWL0rh4sIw+ivlA76
	j6RM9eFmuaH6GImaanhBN8Jdec6fU8OOzwdBGKgY5TMqqYbipi5K6sXkjfIfZf2vJccZyuVQhNM
	8biRe2PIXx8TYxuZeMwDBkf5OAib0HgFF9JWJ1ayGJytwOgWYIp8E0rcgUFoczwSGaGnxb6u9J9
	ULELlu2XfviGvmnTA5EmHccWXQ1kB2gS4wNgApVf+yXZiqq3v5WlR/qtfWTUzdMexpvFMhS8jOI
	StC9H1remSv17fogrSw2a4OBqngQZ+xBs2ahNPXTHWXsXIjDkuCZOpMYRSXB76TVc9d2F4qc3UG
	TNUj2YowyfJ4b8Tq5/KtsfPejCauvTMxrq6+m5fYVPGc/+7ubjYLNOmAMKGAF5P9yATWK7+K1aJ
	LxcJr+LlP8AGmp9ysPGwpZPVaQ9iHDTJ/v2ab1NpIMEcv22msTxE7pNBo+KK4pZmH4QfsQGiu4m
	5UuNnNRh7YhEVHqsWb87LksXydckVK0koDBtU2r+XLhtXl4SKepiGEybgQZnx4ZQ+HGgDaAG/Su
	hCw1ndu6//l5QB47O0xav8G0dE1/c8g868FZVuUZxxihR6ChZBXq+fQbw12DNi/U44zUwSJoScW
	cAZNHNfK+vaAzXt4n
X-Received: by 2002:a05:600c:a49:b0:4bb:e8b5:7c8e with SMTP id 5b1f17b1804b1-4bbeb8cf93cmr251606035e9.35.1796726269114;
        Tue, 08 Dec 2026 02:37:49 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from localhost (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc06c4d1bcsm63575375e9.11.2026.12.08.02.37.48
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 02:37:48 -0800 (PST)
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 08 Dec 2026 11:37:48 +0100
Message-Id: <DNFAB0XFYX5W.2VR3BUD3A1ZOT@smile.fr>
Subject: Re: [OE-core][blacksail][PATCH 02/10] openssh: Fix CVE-2026-106586
From: "Yoann Congal" <yoann.congal@smile.fr>
To: <asparmar@cisco.com>, <openembedded-core@lists.openembedded.org>
X-Mailer: aerc 0.20.0
References: <20261124105533.348654-1-asparmar@cisco.com>
 <20261124105533.348654-3-asparmar@cisco.com>
In-Reply-To: <20261124105533.348654-3-asparmar@cisco.com>
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 08 Dec 2026 10:37:58 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252254

On Tue Nov 24, 2026 at 11:55 AM CET, Ashishkumar Parmar X (asparmar - E INF=
OCHIPS PRIVATE LIMITED at Cisco) via openembedded-core wrote:
> From: Ashishkumar Parmar <asparmar@cisco.com>
>
> This patch applies the upstream fix as referenced in [2], using the
> commit shown in [1].
>
> [1] https://github.com/openssh/openssh-portable/commit/991f1f31dde2797416=
acaf4319dbebe764446c6f
> [2] https://ubuntu.com/security/CVE-2026-106586
>
> Signed-off-by: Ashishkumar Parmar <asparmar@cisco.com>
> ---
>  .../openssh/openssh/CVE-2026-106586_p1.patch  | 36 +++++++
>  .../openssh/openssh/CVE-2026-106586_p2.patch  | 98 +++++++++++++++++++
>  .../openssh/openssh/CVE-2026-106586_p3.patch  | 35 +++++++
>  .../openssh/openssh_10.5p1.bb                 |  3 +
>  4 files changed, 172 insertions(+)
>  create mode 100644 meta/recipes-connectivity/openssh/openssh/CVE-2026-10=
6586_p1.patch
>  create mode 100644 meta/recipes-connectivity/openssh/openssh/CVE-2026-10=
6586_p2.patch
>  create mode 100644 meta/recipes-connectivity/openssh/openssh/CVE-2026-10=
6586_p3.patch
>
> diff --git a/meta/recipes-connectivity/openssh/openssh/CVE-2026-106586_p2=
.patch b/meta/recipes-connectivity/openssh/openssh/CVE-2026-106586_p2.patch
> new file mode 100644
> index 0000000000..587a92b7c7
> --- /dev/null
> +++ b/meta/recipes-connectivity/openssh/openssh/CVE-2026-106586_p2.patch
> @@ -0,0 +1,98 @@
> +From 44a9ef3a18d4a3bf4a5c720c1841d73130478095 Mon Sep 17 00:00:00 2001
> +From: "djm@openbsd.org" <djm@openbsd.org>
> +Date: Wed, 16 Sep 2026 04:51:28 +0000
> +Subject: [PATCH] upstream: correctly check sshauthopt->restricted mergin=
g
> +
> +OpenBSD-Regress-ID: e81e9267514338d6cf6bd2f83dcb722538af528e
> +
> +CVE: CVE-2026-106586
> +Upstream-Status: Backport [https://github.com/openssh/openssh-portable/c=
ommit/ded92bffa2e2f2db9b83245c5061812791bfa47f]
> +
> +Backport Changes:
> +- Omit the upstream OpenBSD revision-only hunks.
> +
> +Signed-off-by: Ashishkumar Parmar <asparmar@cisco.com>
> +---
> + regress/unittests/authopt/tests.c | 41 ++++++++++++++++---------------

> diff --git a/meta/recipes-connectivity/openssh/openssh/CVE-2026-106586_p3=
.patch b/meta/recipes-connectivity/openssh/openssh/CVE-2026-106586_p3.patch
> new file mode 100644
> index 0000000000..4bcd20c088
> --- /dev/null
> +++ b/meta/recipes-connectivity/openssh/openssh/CVE-2026-106586_p3.patch
> @@ -0,0 +1,35 @@
> +From ae2f6b84f35744066ad02ac1716b17b8ba1ded0e Mon Sep 17 00:00:00 2001
> +From: "djm@openbsd.org" <djm@openbsd.org>
> +Date: Wed, 16 Sep 2026 04:56:12 +0000
> +Subject: [PATCH] upstream: simpler
> +
> +OpenBSD-Regress-ID: c7f30b865abd0b3e0e5514f861509c32e352a760
> +
> +CVE: CVE-2026-106586
> +Upstream-Status: Backport [https://github.com/openssh/openssh-portable/c=
ommit/a30bafcbbd44dc4dc91916240c32ecabff899338]
> +
> +Backport Changes:
> +- Omit the upstream OpenBSD revision-only hunks.
> +
> +Signed-off-by: Ashishkumar Parmar <asparmar@cisco.com>
> +---
> + regress/unittests/authopt/tests.c | 5 +++--
> + 1 file changed, 3 insertions(+), 2 deletions(-)

Hello,

_p2 and _p3 are unit-tests but we use SKIP_UNIT=3D1 in run-ptest. So I
*think* those are not tested as part of usual autobuilder tests...
Are you sure we need those? Did you test them?

I'll hold this patch and continue review with the other ones for now.

Thanks!
--=20
Yoann Congal
Smile ECS

