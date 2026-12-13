Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.64221.1797202829916987139
 for <openembedded-core@lists.openembedded.org>;
 Sun, 13 Dec 2026 15:00:30 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=a2x1LXxS;
 spf=pass (domain: smile.fr, ip: 209.85.128.49, mailfrom: yoann.congal@smile.fr)
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bc2ca6bc6eso14804805e9.0
        for <openembedded-core@lists.openembedded.org>; Sun, 13 Dec 2026 15:00:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1797202828; x=1797807628; darn=lists.openembedded.org;
        h=in-reply-to:references:from:subject:to:message-id:date:content-type
         :content-transfer-encoding:mime-version:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bvHOURmvtUFRGnLts99ehZnnWPuMZhRu0+iKu9/8v/k=;
        b=a2x1LXxSB5xccYb1U+kDZVanNkRsgyrpMoLxi57YEfmkKnrF6+0/lUmpjj89pLm/oy
         cXJGQ/WxPT67xYd3GdIVAXwuLqyeqnx3dFPtF0Hqx41V0m+b/svq2O4yb/Os9tFTKyjF
         8n+7Lbd0d5hbWN3d5j1IFuGrFUkwvoRtjiKKADqnOpdBDN7SsbPDOcaEBfanY5wXfysX
         3NSaB7K3U5oRi3Dz6puHF5UxZY6j7AQhjFmw1HOUuVmik9fWXJHeTqegGpyCAeGR4pel
         xMb3uSDK3bXYoMuYRsFaWG09OPCEYz9m+3H/yNVW99/ZimkOXb60a+DAWdiCRStt0+26
         TJ3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797202828; x=1797807628;
        h=in-reply-to:references:from:subject:to:message-id:date:content-type
         :content-transfer-encoding:mime-version:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=bvHOURmvtUFRGnLts99ehZnnWPuMZhRu0+iKu9/8v/k=;
        b=ETe9CCaCDZND9IaIrtkpOU2qn5nynYHhZc48hS+wB2wMoZ6CVtxAgOWYLEv60QqcRG
         rsWZZ6ph7ZekrJGihsZb9BuoBhnjwoOnau0b9Pd0gno1sHgSU4HqHHV5bhaB6HfBFbZW
         DMmpYJmUKSIOj931KLDeYrfClpMFdN3zI6ea3xStrzLzysc7bOuypyX2rLmhsYvh51oX
         cuYgtSpoRFBHM5POwL8R28agmCi608pH1NvgZugENcLXQioNJfkoZMpXCxSkWkM7pw0h
         FTjetLVA7mqMqOdp/pwQEevOGSa97Ufb9odgDEupsN+32DpXrUjbCRQz6OfwL0ztS7XI
         1T2A==
X-Forwarded-Encrypted: i=1; AL+hErHq1udCpWw44V9PHZHpLMZWjomoY0lsYmBvyOQrvjkTsaE0O3f7EMTI/JjkQQ5zxfDj2aspSsl47XFxMI4XUURFhw==@lists.openembedded.org
X-Gm-Message-State: APuU4Z/ixWogMjO0QOe8pYAUa7CWjCFCDV7L8mcjy7CapiuXsA4XJY5E
	WZBI9gOSw0N87BT/TkHVtbkJQmuqyKFQ1vuNiAkYNGB629LYdEv6O1bg1GLl8+8PCqI=
X-Gm-Gg: AZFdTZfTZ7eHrwaOZhIGTP/F07C+bmaE5Yhal05fMzYoE7ZKdSCnIaY5F2Fhxb3mtvp
	hSlwF0IjYgfQ9gHnar99EGDsSEy2bfvcHondPznARTLrO5Rz1isTp9X8CeqTP+Kch8m6nyfmkuM
	H3kF5f/8CglKh41hI5Vgm0GTpAo9uKwLbhyY70alfHr+VbGYFFUTcOzAtqK7AU8qP0nI209u+LT
	u3uXP8yZVbeDsLAjMW6bLQ+O4X3zDTQZOaZWHCh2M5aVrCZoSYU0p2c0lgKsOzqMgeKCJtsiSyZ
	UhkGfg8bpgxL4cSvpkTbS599Q5KTT8ADoShQnqnf0YOOlasv3wYNu/sNH8bKzB0/k5V6JUMrxFO
	9ElAIfXev7+veQyIGf89YqDHE07/BIGrp6tXk+kvaE/Rr1qeEWhArCEusVgWKRPhPOOdS4+e+hX
	pQmRJWlEIO5p95C1/pdWGzJejs2KQezwPSdvSIBfNH/1t0Js4B+rWgdwKNtVWaufgdVgfu8UT7e
	mJ5d21ighEvNMm8ce6ttVtuPyZyHGZVl2OEVncVYJ+n7sIL4aqOgLoDyycJVsqaGtrkPgeH3Irx
	6HJtPyfem3saH+axDQ0XzpVBnJOP5Ii2LUQObkgwP+Ho4HMsTIHMMEcDrwjR6RKY7yVuw3VFk7U
	Q5vLEZx1PFDsKr8zQaVJujivfPQMcxEB4oDC1Iw==
X-Received: by 2002:a05:600c:4790:b0:4bd:8462:77e6 with SMTP id 5b1f17b1804b1-4bd84627969mr3854605e9.6.1797202828262;
        Sun, 13 Dec 2026 15:00:28 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from localhost (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64cc9ce04sm5516030f8f.40.2026.12.13.15.00.27
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 13 Dec 2026 15:00:27 -0800 (PST)
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 14 Dec 2026 00:00:27 +0100
Message-Id: <DNJZ8D24M1UU.12ZCH598BNMT6@smile.fr>
To: <yurade@cisco.com>, <openembedded-core@lists.openembedded.org>
Subject: Re: [OE-core][wrynose][v3 PATCH 07/27] python3-git: fix
 CVE-2026-73625
From: "Yoann Congal" <yoann.congal@smile.fr>
X-Mailer: aerc 0.20.0
References: <20261106144331.3354811-1-yurade@cisco.com>
 <20261119042242.1640611-1-yurade@cisco.com>
 <20261119042242.1640611-8-yurade@cisco.com>
In-Reply-To: <20261119042242.1640611-8-yurade@cisco.com>
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sun, 13 Dec 2026 23:00:32 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252726

On Thu Nov 19, 2026 at 5:22 AM CET, Yogita Urade -X (yurade - E INFOCHIPS P=
RIVATE LIMITED at Cisco) via openembedded-core wrote:
> This patch applies the upstream fix as referenced in [2],
> using the commit shown in [1].
>
> [1] https://github.com/gitpython-developers/GitPython/commit/e8d0fbf774d1=
f6baa3b481adfe48bd262e43b453
> [2] https://security-tracker.debian.org/tracker/CVE-2026-73625
>
> Signed-off-by: Yogita Urade <yurade@cisco.com>
> ---
> Changes in v2:
> - Changed the advisory reference from NVD to Debian Security Tracker.
>   Refreshed the embedded hunk context and index hashes.
> ---
>  .../python/python3-git/CVE-2026-73625.patch   | 59 +++++++++++++++++++
>  .../python/python3-git_3.1.43.bb              |  1 +
>  2 files changed, 60 insertions(+)
>  create mode 100644 meta/recipes-devtools/python/python3-git/CVE-2026-736=
25.patch
>
> diff --git a/meta/recipes-devtools/python/python3-git/CVE-2026-73625.patc=
h b/meta/recipes-devtools/python/python3-git/CVE-2026-73625.patch
> new file mode 100644
> index 0000000000..8f2638017c
> --- /dev/null
> +++ b/meta/recipes-devtools/python/python3-git/CVE-2026-73625.patch
> @@ -0,0 +1,59 @@
> +From ef95f1434023af72deabaf91e7154260d4625271 Mon Sep 17 00:00:00 2001
> +From: "GPT 5.6" <codex@openai.com>
> +Date: Wed, 22 Jul 2026 04:39:00 +0200
> +Subject: [PATCH] fix: validate split short-option values
> +
> +<!-- agent -->
> +
> +Single-character keyword arguments are transformed into an option token =
and
> +a separate value token. The unsafe-option candidate builder only checked=
 the
> +keyword name, allowing an option-like value to bypass guards shared by c=
lone,
> +remote, revision, blame, and archive operations.
> +
> +Include dash-prefixed values only when short options are actually split,
> +including sequence values, while preserving bare values and the non-spli=
tting
> +compatibility path.
> +
> +Git baseline a23bace9 defines clone -n and --upload-pack as distinct opt=
ions,
> +matching the argv boundary this validation now preserves.
> +
> +Refs GHSA-r9mr-m37c-5fr3.
> +
> +CVE: CVE-2026-73625
> +Upstream-Status: Backport [https://github.com/gitpython-developers/GitPy=
thon/commit/e8d0fbf774d1f6baa3b481adfe48bd262e43b453]
> +
> +Backport Changes:
> +- Omitted test/test_git.py because the current PyPI source archive
> +  does not include the test suite and the python3-git recipe does
> +  not run it.
> +
> +Co-authored-by: Sebastian Thiel <sebastian.thiel@icloud.com>
> +(cherry picked from commit e8d0fbf774d1f6baa3b481adfe48bd262e43b453)
> +Signed-off-by: Yogita Urade <yurade@cisco.com>
> +---
> + git/cmd.py | 7 +++++++
> + 1 file changed, 7 insertions(+)

Hello,

with 2/27 removed, this patch (7/27) does not apply anymore and if I remove=
 this
7/27 as well other patches do not apply.
I'll try to review 1,3-6/27 and let you rebase the rest but I think you
can apply the same review elements to the rest of the series.

Regards,
--=20
Yoann Congal
Smile ECS

