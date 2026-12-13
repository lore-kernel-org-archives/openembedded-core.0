Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.64337.1797203510461677264
 for <openembedded-core@lists.openembedded.org>;
 Sun, 13 Dec 2026 15:11:50 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=IDSM/Qv6;
 spf=pass (domain: smile.fr, ip: 209.85.221.49, mailfrom: yoann.congal@smile.fr)
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4ac08f4a0b2so1880318f8f.3
        for <openembedded-core@lists.openembedded.org>; Sun, 13 Dec 2026 15:11:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1797203509; x=1797808309; darn=lists.openembedded.org;
        h=in-reply-to:references:to:from:subject:message-id:date:content-type
         :content-transfer-encoding:mime-version:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1svfpiSavhPMSlt/pLjKD6anLYSV5fX1OgRqEd5PFak=;
        b=IDSM/Qv6cehkWeqzpMds3APSBCMip6pm3wJ5OxkTQun2JZM3wZxI/RngYDTrya7i1Q
         QKtHHLeRmgDFDaJBooAwwyWCaGkqG85zlrkGqsHrVIQaegXT984HxgmwGQ/mG86JyEGX
         Y6P8YX5OGG2AE4NUhcnwNcT0vnpMgXpZYFZj3iE/NUfbzZR5RdFr7rgNoO1zOdJu7+6j
         KN+MrVBROqW5S3XX7IbPSBLeUxeI0pkh3VEJFaFnmuiISOOxpgcuH7R3VU6RkIBCJJbz
         48WsIpBSYg834QQJZAxQL3pu9DtCOu3ER0hz9kw9VFq6NTvwJ3Go3dt2ZqADVHQv6E0u
         uwcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797203509; x=1797808309;
        h=in-reply-to:references:to:from:subject:message-id:date:content-type
         :content-transfer-encoding:mime-version:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=1svfpiSavhPMSlt/pLjKD6anLYSV5fX1OgRqEd5PFak=;
        b=K9xvnO/oRQ6ijulg6oV9JHhc+5Qt+TKcJHBMzIilYkWp+LI8xDd65S5XyTmWs1QRoz
         meCeHwjpXG8DwPYTfbolBvwCVCMx8jWiuesp4CFGBDZZzFnvqG4mh5SdoFPEJSx8fSrp
         l4tD8gprJy+SpvfhAJ8z0E2zEavuId9PM0yEc0CFTyr2Oj+C5L4waWi4DaK3EDG9CeKx
         5Y1VCrMPf5M/q/PxyR6LNXUv5zAzaBKgEnNBKDQUPnN4EjZ9gMUMv5HTh1fEYhQUHpIG
         5voF2sZ2IjK3RUmo0BOh13el9s3vTxIdvYO55BPmVymA1sclDlL9/zsNS5L1YNnlSe0O
         oraQ==
X-Forwarded-Encrypted: i=1; AL+hErFa+3g2aLZgNlzo1uoIXdzb8r/9BxI1+D+brBwT1mcRISdmWZGFD+ivUWuNHBh7iPK+DFc8jF7IyT/TyvnKMl9GeA==@lists.openembedded.org
X-Gm-Message-State: AB4q+uFvb0CrhRCq3hwTOJ9l2r1dUO3e6SpQeS814+Tsv5aJT+P+qADL
	DZrF6PiT0qbb9aqTBGkHs9M1st/uBC45RLhLx8Te8LFLkdq/KZEoN+YwZaiUj2TmRg3CkGVT7Pb
	8Ol45nIo=
X-Gm-Gg: AZFdTZfrD6YIL/9VOy1nSuvAlJFkXZgE9U7Ohf7tWXefjaLjwtvlPMTit5qP+vN6klg
	45QnxT4VQdnrrXFP5ULAIa/MiwqiwbVMtvYYC28ipIYtK0SiSO9hpVNx2k1Tye1+IlibFya7xWH
	gihV1FeVSyBKzGo6Zmbbgr+30YloyXDyZ0lLmF8BBq3LUdF1B8fpFQg6mIoTZpeQpBfe26HJ1pI
	9HCUt1cw8bgrRihO5SWW1sOl7gyV2KyeR6GFFd4IwkulhxMVR5qFfsELOh/fRyqzDXVsy0a1JaM
	UKvr64vfcKwL8r8bJnCvWBTV84TLgWJCEG7zPrWYsOXknaCulaTufTStmBh2KRj/WT9ZJnoACRG
	nncvnzjp825A3IWAURgEAlHvoQ/eryClTuEUdvQDz9wyxU6DjXgUWGPu4DRJpOcFffZ3qasDN3k
	yiHaG4xASWRhk8GEQCwegUDxAuFeHc8BYsi15S8PnqNa12g9ZTUdvHma4rdtu8WtSrXyNzf0kfF
	V1hZN5gd28YW6G+qYQS9ceZnPoYQEKiFor7SOx1hw3VC8RyQ2NuBqXHUgjZIbB3j5+A2/YmGDig
	EnmPCDt3AfVPlorAM+nuGGBa1V/AKAwe4Lj4cHVmzJ+mIedBt9ydlV4lgy4VWsagkdLbagungB6
	OJFszBdZHP56LljBladFScOpsDNPeCcBQBdXMeQ==
X-Received: by 2002:a05:6000:186d:b0:485:8cc8:1f5f with SMTP id ffacd0b85a97d-4e55a8ce594mr7695342f8f.42.1797203508786;
        Sun, 13 Dec 2026 15:11:48 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from localhost (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e674706b57sm5854036f8f.30.2026.12.13.15.11.48
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 13 Dec 2026 15:11:48 -0800 (PST)
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 14 Dec 2026 00:11:48 +0100
Message-Id: <DNJZH1TS5YUN.2XYE9Z9S257XW@smile.fr>
Subject: Re: [OE-core][wrynose][v3 PATCH 04/27] python3-git: fix
 CVE-2026-67324
From: "Yoann Congal" <yoann.congal@smile.fr>
To: <yurade@cisco.com>, <openembedded-core@lists.openembedded.org>
X-Mailer: aerc 0.20.0
References: <20261106144331.3354811-1-yurade@cisco.com>
 <20261119042242.1640611-1-yurade@cisco.com>
 <20261119042242.1640611-5-yurade@cisco.com>
In-Reply-To: <20261119042242.1640611-5-yurade@cisco.com>
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sun, 13 Dec 2026 23:11:52 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252728

On Thu Nov 19, 2026 at 5:22 AM CET, Yogita Urade -X (yurade - E INFOCHIPS P=
RIVATE LIMITED at Cisco) via openembedded-core wrote:
> Upstream commit [1] adds joined-short-option parsing, including
> clustered forms such as -fuVALUE, while preserving safe attached
> values. This behavior matches CVE-2026-67324's description [2] and
> the upstream advisory [3]. The commit also adjusts clone-option
> handling to preserve long-option abbreviation checks.
>
> This patch follows the earlier backport that adds default unsafe-option
> validation. It closes the joined short-option bypass in that validation.
> The published affected range names GitPython 3.1.50; this patch completes
> the validation guard when the full series is applied to Wrynose=E2=80=99s=
 3.1.43
> source, rather than asserting that unmodified 3.1.43 is in that range.
>
> [1] https://github.com/gitpython-developers/GitPython/commit/56806080c134=
8749b07daa4a2024ce47b3cad285
> [2] https://nvd.nist.gov/vuln/detail/CVE-2026-67324
> [3] https://github.com/gitpython-developers/GitPython/security/advisories=
/GHSA-v396-v7q4-x2qj
>
> Signed-off-by: Yogita Urade <yurade@cisco.com>
> ---
> Changes in v2:
> -  Refreshed patch context and removed trailing whitespace.
> ---
> Changes in v3:
> - Added rationale explaining that this patch completes the joined
>   short-option guard introduced earlier in the series for GitPython 3.1.4=
3;
>   the published affected range names GitPython 3.1.50.
> ---
>  .../python/python3-git/CVE-2026-67324.patch   | 94 +++++++++++++++++++
>  .../python/python3-git_3.1.43.bb              |  1 +
>  2 files changed, 95 insertions(+)
>  create mode 100644 meta/recipes-devtools/python/python3-git/CVE-2026-673=
24.patch

Once 2/27 removed from the series, this one fails to apply cleanly.

Regards,
--=20
Yoann Congal
Smile ECS
