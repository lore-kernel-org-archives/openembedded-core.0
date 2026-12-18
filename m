Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.6627.1797636690683735930
 for <openembedded-core@lists.openembedded.org>;
 Fri, 18 Dec 2026 15:31:31 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=VWhzMU4d;
 spf=pass (domain: smile.fr, ip: 209.85.221.49, mailfrom: yoann.congal@smile.fr)
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4ec2361c706so1504835f8f.3
        for <openembedded-core@lists.openembedded.org>; Fri, 18 Dec 2026 15:31:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1797636689; x=1798241489; darn=lists.openembedded.org;
        h=in-reply-to:references:to:cc:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=8X5Hi0SrohKaazzAR7ZKGbUrlaIAN8i/LvPnmZy/VkE=;
        b=VWhzMU4duPw/hqq6ChlPCgZeKSEnZd8cbu1dJCPZyWUNDZC/zn0gaDtD7FK7xXPOKW
         hunc/j+Fx43OzFOXziB7hJe8RHUvcbCmfujqsHVkIIkJTY191JUlNwRyRB+kqOzrYLDD
         UnWNuhyYV3cUPAWgR8liVMhjCsFHp4BI8iJw8sbZUfvsoUaLOwTHhpqOoNWSynldjF3m
         5NbOp4H2Moa2OdetvBKSYLvnSbCyKOyhw1tWIbtETaDrKENXiYSf7/BFyPBwTBoZlF5Y
         xk21uJ/FOKsSXZ60bmE0j8z6vG42MbLdoUKLnJsvgM8rhpOmxHii1RvBd4qaA1gvK05a
         dRQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797636689; x=1798241489;
        h=in-reply-to:references:to:cc:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8X5Hi0SrohKaazzAR7ZKGbUrlaIAN8i/LvPnmZy/VkE=;
        b=0FWC8JXrjMKTxfyp5xyfwROBRFb79e8j0xYNy3HlNguEDmfI94ehaI7+iFucydc0CG
         364rNAbB5Coxv/gdSFnO+8peRCaBwZxjshiu7mICMBiQsiqejB3wpV8Bstr8VsrxYCrU
         +FwMiPmmY2LeDzDKQjrvw0yul8zO6gcxyIOoOW4HlhHVH8rMPAA3uOWbONTlNwkF3bHz
         T9QutjztIsz0WiwntKzvsH6XnqA5dLCe7yzgPMS3h4IEok7Em+eHpELh9zyfiVa0l+6h
         5jSejx55flgnhsswkyTCSAtbvWDd3zmd9NjgmWDLMj658z0Q8v2J45YS4bb9H+hSq6Cj
         MHzA==
X-Forwarded-Encrypted: i=1; AL+hErEtmmQJy1Rg4uwJv569F8izUoOdBM8LDUq8ZnIxv2+4WqbKT69Fw2yOQfccMnH+R57AMB4W//QDE7/tEkPwpDnS+g==@lists.openembedded.org
X-Gm-Message-State: AB4q+uGEV0lsRyeveeh3UEn/Y8U6jSB5ls7ZDtXeh38Xqxdnq4Q0KgeT
	qypCV/xAvZris3uPunibBKh1xusqU4SI7F1jKzffBKdJ/f5Y/UoozJrSgbfj1Jd5dWA=
X-Gm-Gg: AZFdTZced84QH9c1mpFrQGo5PqETJ+ePmyEYC6pgnNdqOnKYChDoJxejtZBGhd3o6T8
	5LgE8hLi3pNNs3u1p4ubPmUxdiGrgdYJwxcDiu0z/qVtN+IKixQCEFGnJrCSoyeQ4iQfp+hwRK9
	EqEIgpzLo1flUhm39OPPWLxKmTnKoqR/98qLKzebVWuV9pS/hCql4MLshA/rEP43g2GBvZcR636
	fo8GsfUCF7LCMXdA8dL7kgpvdBIFY+kP5iLtKaaKzXmBR51w7eoZSZkyjb6gPJ3VJVHwxLDl7rK
	vDGsAL8r3KEvOa5dbZ/6Mz8BX/QUk+IYV7iJ4F09KIStyFYXe1K6D6dwE1jVQjhCJ31cNHVKavb
	hqLY1P+VuGyXS63JE6Vjw4pPCUH5VCsP6khg0UK14xT8uPPyETLeBKS7y5RFR2KRqJR/VE6nYIe
	h+GmkT12ZZzgqljiqqce5ez/aRCSZ1Meu9xpYQe3vQMjJz62gr12tXO7LyK8iksPwR5qN+3XhLr
	AxDf4fOAdphdGBdZsZyw6Kj40F1Q9QMKPrrexRXQ6MClyXdpV6nrQY2URCb+6w5+yyzguSszaTY
	z01Y0JJYqdeoXmmgRwTZNfxl6N06OWkqnbqFp4ykr0ekfa+gmlAN2NNthaV0ZWl9qQ7MA64TS2K
	0yhbvfkdSSb5F7htUSLH5oJ7dmpdrMz4F0MMD5A==
X-Received: by 2002:a5d:5c89:0:b0:4a7:150e:cfe5 with SMTP id ffacd0b85a97d-4ec1d6a640amr11636791f8f.42.1797636689055;
        Fri, 18 Dec 2026 15:31:29 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from localhost (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c7cesm22679213f8f.24.2026.12.18.15.31.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 15:31:28 -0800 (PST)
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Sat, 19 Dec 2026 00:31:28 +0100
Message-Id: <DNO90TZJKNIL.2BI5K3WZ919KS@smile.fr>
Subject: Re: [OE-core][wrynose][PATCH v3 3/3] curl: fix CVE-2026-80255
From: "Yoann Congal" <yoann.congal@smile.fr>
Cc: <paul@pbarker.dev>
To: "Darsh Kelaiya -X (dkelaiya - E INFOCHIPS PRIVATE LIMITED at Cisco)"
 <dkelaiya@cisco.com>, <openembedded-core@lists.openembedded.org>
X-Mailer: aerc 0.20.0
References: <20261208093247.906636-1-dkelaiya@cisco.com>
 <20261208093247.906636-3-dkelaiya@cisco.com>
In-Reply-To: <20261208093247.906636-3-dkelaiya@cisco.com>
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 18 Dec 2026 23:31:34 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253335

On Tue Dec 8, 2026 at 10:32 AM CET, Darsh Kelaiya -X (dkelaiya - E INFOCHIP=
S PRIVATE LIMITED at Cisco) wrote:
> From: Darsh Kelaiya <dkelaiya@cisco.com>
>
> Backport the TAB-handling fix [1] for [2] to curl 8.19.0, with the
> complete parser refactor [3] and preceding TAB-value correction [4].
>
> Keep upstream's extracted parsing helpers and per-attribute validation,
> including its combined cookie name/value length limit. Extend test1151
> to cover the changed individual-field and combined-length boundaries.
>
> Retain test2885's malformed-attribute and ordinary Secure controls. Run
> it over HTTP localhost, which curl treats as a secure cookie context,
> so the existing ptest package can execute it without HTTPS helpers.
>
> [1] https://github.com/curl/curl/commit/4f6aa41a0145e930e766775dbe860883d=
350aa0a
> [2] https://curl.se/docs/CVE-2026-80255.html
> [3] https://github.com/curl/curl/commit/67300814294ab0aa311b8568b460619ec=
c522949
> [4] https://github.com/curl/curl/commit/8e8bdd36048c146fe843d8948a912fbd3=
98d1c5d
>
> Signed-off-by: Darsh Kelaiya <dkelaiya@cisco.com>
> ---
> Changes in v3:
> - Carry the complete upstream parser refactor instead of selected hunks.
> - Keep upstream's combined name/value limit and extend test1151 for
>   the individual and combined length boundaries.
> - Run test2885 over HTTP localhost using curl's secure-context rule,
>   so ptest needs no HTTPS helper or certificate fixtures.
> - Refresh recipe context after the current Wrynose fixes.
> ---
>  .../curl/CVE-2026-80255-dependent_p1.patch    | 141 +++++
>  .../curl/CVE-2026-80255-dependent_p2.patch    | 510 ++++++++++++++++++
>  .../curl/curl/CVE-2026-80255.patch            | 116 ++++
>  meta/recipes-support/curl/curl_8.19.0.bb      |   3 +
>  4 files changed, 770 insertions(+)
>  create mode 100644 meta/recipes-support/curl/curl/CVE-2026-80255-depende=
nt_p1.patch
>  create mode 100644 meta/recipes-support/curl/curl/CVE-2026-80255-depende=
nt_p2.patch
>  create mode 100644 meta/recipes-support/curl/curl/CVE-2026-80255.patch

Hello,

Sorry, I know I sugested the complete backport but looking at it now, I
don't think it's a good idea either.
Ubuntu did patch it with a reasonnable looking patch[0]. Can you look if
we can use it?
[0]: https://launchpadlibrarian.net/878023605/curl_8.18.0-1ubuntu2.5_8.18.0=
-1ubuntu2.7.diff.gz

Thanks,
--=20
Yoann Congal
Smile ECS

