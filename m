Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.64420.1797203476206111630
 for <openembedded-core@lists.openembedded.org>;
 Sun, 13 Dec 2026 15:11:16 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=lfEtL2jM;
 spf=pass (domain: smile.fr, ip: 209.85.221.48, mailfrom: yoann.congal@smile.fr)
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-492f0a1b685so1913060f8f.0
        for <openembedded-core@lists.openembedded.org>; Sun, 13 Dec 2026 15:11:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1797203475; x=1797808275; darn=lists.openembedded.org;
        h=in-reply-to:references:to:from:subject:message-id:date:content-type
         :content-transfer-encoding:mime-version:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SvEa7TE9LJskg59CLJHvAp9ss07VDCbRScg4+e5APrQ=;
        b=lfEtL2jMDyi0z07f+RT1jnWOlOfl4NZqL9VwxnCC8uCBSEorwA2nQnBBIrLkvKCzi8
         8wkeufCbHkZxMVMH5WXMkdZ1Lwz/0TApALv/EWj7FM9F3ikag4VObKz7qox6iDJCAHCQ
         fBa+buQnBUbC9RblkS49KwA2Db3X2hgNvmLaQitYFOMe+zRlzE/9LPceC2t0wM8nsxPZ
         Tsnr4cQv3IpUQ1aw3Hbakxyz/al7XU5+d1NYV1vtzvCNVLIP3yYhmhz5YJKHuxtEqi5X
         WywvijyJ86KjM0bRKKfsf8jjtp8XvIyoXBfw+gJ9P9YWG6IzkGp9anQDKqj9Vwkz8cdS
         vFuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797203475; x=1797808275;
        h=in-reply-to:references:to:from:subject:message-id:date:content-type
         :content-transfer-encoding:mime-version:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=SvEa7TE9LJskg59CLJHvAp9ss07VDCbRScg4+e5APrQ=;
        b=Xjr1CgqYH2QG8tuiA3U8gJEj8/qKJsdA4JfXytKyrhG4RFGrDWWM3jPTuoVcVwCLhu
         EzW5vZX9cA206BSZHB7Rk7n3C2WslJEKw3a+3DKrzB/igbuPRA262BdDH/5+sQb0hfm8
         u4G49q80EyG0aD2jMc3FZJ4CFdWoMODEVj7innTGHU1qB5nifzWp0Tq6OFebzOPdgm3r
         YFB9Nq2DETAoEp+gkeENrFvrgb9UuvS9zXmc14zHPiWhCkzivT/xAxSDWNZkw1VJubYe
         Glcxi/n4FYQLtKXEtMTHdZsZ/HIIFmpYE5UMMuSz5TCdBz+WE4q22kV23fB0kvEd09sK
         jdCw==
X-Forwarded-Encrypted: i=1; AL+hErEbi0Be2uujUuw/srvj7/B153yU4w+J6Y8WoncATQKRZAzm+N+na28xHvLqU6/MrtDabEfUmT6DKamOJM+4j0OfYA==@lists.openembedded.org
X-Gm-Message-State: AB4q+uEKbXzNI7yMl38Cmd+B3/H1DIJF2v+B56/1ijY+q5vKv5A/eZrp
	bpi2dksw9lEbnhH+/9I6TZEq8K7C1/hffMZ2UNrdq/4r1yiCuKl+1SeR1KuWxofjoes=
X-Gm-Gg: AZFdTZe7nCh9CPz6+kzpRd1oWJLzjpZ0Uv/EcfWI4ayVhwwGllDdE9rbQ+Q0hHv82mq
	4dtm7GFx3GHxQ+FRnsGZsrI8f39cyjh3SqzZQz3MztbQ3bCMcVnqW2peSuAIUZ9bCYvrgnQ06T9
	z3Q47LY3r/bvgAc4Ufjcp9z9mZCFF2oMTdrlfSQLHSa25B/DEOv8myvqRhmMGIDXT84teGZNvey
	MUtHch4XbbJRywAUctEZOEqjrzAoslC4FBoU8Zk1wuh3GlKzKwIa+A1ofUmybT0DAc94o63Gk/t
	iwfC/nM+nUsHiicdjC8tx79wPtDtStGM2ZV8BxW1h562+pNHegXglGRgjsRT+aYhVDujLKUtQlM
	IGLDOvch6CTT5ZJklWER9EXAKyqtltTKVYqNInfEj4T8ZuIctOnvRHTKAXeGFcH9YlQu8sgRIB8
	UKszptEtic6NLmQm6coee2o4X7dsNi9KCaZqEVbN0dkmMqa2spxUKHe1wK9R8ZMx7fmGTnxnUiS
	6PwReinxhU5kj89/C1W7acAJ7OaIb3x/HJsA2xQyUbKU+m142spkjYSIt5sU+xMiSI9Y2q0Jjyl
	EPMfS7lSCm234IliEmqVg06lkLJj8LPtWlhcBtby9re/yjcy5cktp0sJmBRn+1ln40srKNv3lp1
	NLlFsivS9jJDCs+ESVD3CbrkJYpn1mopHtxf1rA==
X-Received: by 2002:a05:6000:2408:b0:48f:d7cd:a5af with SMTP id ffacd0b85a97d-4e4df4d0d61mr9286784f8f.0.1797203474672;
        Sun, 13 Dec 2026 15:11:14 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from localhost (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e674706b57sm5851287f8f.30.2026.12.13.15.11.14
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 13 Dec 2026 15:11:14 -0800 (PST)
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 14 Dec 2026 00:11:14 +0100
Message-Id: <DNJZGM3E5WIK.20O8WQJ3BRTGI@smile.fr>
Subject: Re: [OE-core][wrynose][v3 PATCH 03/27] python3-git: Fix
 CVE-2026-67325
From: "Yoann Congal" <yoann.congal@smile.fr>
To: <yurade@cisco.com>, <openembedded-core@lists.openembedded.org>
X-Mailer: aerc 0.20.0
References: <20261106144331.3354811-1-yurade@cisco.com>
 <20261119042242.1640611-1-yurade@cisco.com>
 <20261119042242.1640611-4-yurade@cisco.com>
In-Reply-To: <20261119042242.1640611-4-yurade@cisco.com>
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sun, 13 Dec 2026 23:11:22 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252727

On Thu Nov 19, 2026 at 5:22 AM CET, Yogita Urade -X (yurade - E INFOCHIPS P=
RIVATE LIMITED at Cisco) via openembedded-core wrote:
> CVE-2026-67325 concerns bypasses using abbreviated long options.
> Commit [1] introduces rejection of those abbreviations, and [2]
> refines that check. The CVE description is in [3].
>
> [1] https://github.com/gitpython-developers/GitPython/commit/2ab051697940=
144545a14d2f4a639c6409c3187f
> [2] https://github.com/gitpython-developers/GitPython/commit/181e8ede7543=
dbbdcee92756cea260f675316c63
> [3] https://nvd.nist.gov/vuln/detail/CVE-2026-67325
>
> Signed-off-by: Yogita Urade <yurade@cisco.com>
> ---
> Changes in v2:
> - Kept p1's UnsafeOptionError raise in upstream's multi-line form.
> - Formatted p2's exact-match UnsafeOptionError raise on one line to match
>   upstream.
> ---
>  .../python3-git/CVE-2026-67325_p1.patch       | 49 +++++++++++++++++
>  .../python3-git/CVE-2026-67325_p2.patch       | 52 +++++++++++++++++++
>  .../python/python3-git_3.1.43.bb              |  2 +
>  3 files changed, 103 insertions(+)
>  create mode 100644 meta/recipes-devtools/python/python3-git/CVE-2026-673=
25_p1.patch
>  create mode 100644 meta/recipes-devtools/python/python3-git/CVE-2026-673=
25_p2.patch

On 2/27 removed from the series, this one fails to apply cleanly.

Regards,
--=20
Yoann Congal
Smile ECS

