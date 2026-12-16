Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.7642.1797416153004759689
 for <openembedded-core@lists.openembedded.org>;
 Wed, 16 Dec 2026 02:15:53 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=Hw9NzhZh;
 spf=pass (domain: smile.fr, ip: 209.85.128.47, mailfrom: yoann.congal@smile.fr)
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so15393995e9.2
        for <openembedded-core@lists.openembedded.org>; Wed, 16 Dec 2026 02:15:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1797416151; x=1798020951; darn=lists.openembedded.org;
        h=in-reply-to:references:from:subject:to:message-id:date:content-type
         :content-transfer-encoding:mime-version:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gdpobDNV2yKgGWNruDeyBl5HzGfKs5xA6HTCPlQ3nFY=;
        b=Hw9NzhZhkDJp/YKEcg1Ozg1qEEzI+x/YHM/QmkwiAv5LELvCYyzFLDFScfLY9Jp6d+
         Nj2D/alSuCwgrCLKQ5Plo44gRvudBEhySOTMVpgSZr00j+55WzCsBArRxdISsSSu/x8H
         UouNQi5lzOB15Ha9XVfduQw+/fS+4lkbA5YkzbG352cBGUyGpIPkI2MFQB5guc+6TW7o
         r31QDfwKmLi4yU5O0CAK1/Hd/A5ZlOH2ZQ48mnxPTS+pKnSnvfp0+hdzLN/oz1+FLKKc
         3OcEu+p5PqLHFAntXtREqGy7OKuBM7L8yNFhgKsr6qO3hyXj6LxstNBTeQzD61NlIBkn
         caTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797416151; x=1798020951;
        h=in-reply-to:references:from:subject:to:message-id:date:content-type
         :content-transfer-encoding:mime-version:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=gdpobDNV2yKgGWNruDeyBl5HzGfKs5xA6HTCPlQ3nFY=;
        b=q3UlLZD1C0ug/Jiip5AoaaM2KLef5ikkrKzbR3kPRWRzo8uUSuydAv2dFrp0ZdfsUd
         Nqpp6fIbJ6w7nwf5N9HGCrO6gVf/K4elKRakKK7kZOj7TRPpmYTWS9EOpkYSdQo2kmM3
         gqPsraPn+X63jKkojF8wptf7bieE4PbcSdWtvUq2N432EYNWTJ7ZYVh+CSbkXbltzV5d
         8tlqWvyVtkVxx/K/YNVaLVhRWXxidDOljt7fXAL7vahC71/5Ma38t0by/sREB9k2NWRa
         pe45oPrxU4GCz0hlf/LXmfQDvGaVO0aVO1Wv/pNwg+5jFW6cnZ2XvMEagMHpeuHyqS0g
         wISQ==
X-Forwarded-Encrypted: i=1; AL+hErF0quiClYwdjSzcYk10WB5BRXlt8ybQPMnTWxBJDG3tEfP3VSzMtf4OfnIz9HaTbfYQPUqCFfp6Pj/hJyxRt6uOyg==@lists.openembedded.org
X-Gm-Message-State: AB4q+uHU7A5EoQH7gbZqmD2Jd73KAfH16Anf4KPr45x2p+SHPSYH56kn
	UCuXNf0szbQuHUNX1BcKG98JQbz1vD+qGa9JoeF3N3Z7+B6y4bxF/skYbcJMtGf8YkE=
X-Gm-Gg: AZFdTZfUrZKfts+9jzGmIb/DxjasCHS3DzhBLduExCkVYpndNxZi0GgErlA7ZhSsrOd
	MEHy4OjbTv8yfhKvhYKaXbFvoTZroPAhwdDmJHqmkRgFWsqGRdZdiQ+cuCo4Y5o8AxiXS5kIY13
	lqMUSISe4qhINOBO8Cr64a9pLIVshggiMwy44P8TJNoLLI2dYdA6omZgD9Di4WxE4ZPwXvMNM+S
	NwaNvbnSYj0HPiVmzFFi99klN2Jw4K5PVYkOpVtenGVwJafLBNNNuyKn5VUlvHxbNatsu/AgwUK
	iGqAfvJVHxetbNTD01UqzqdnQ7GUw5FseDTEi9THwa7ayoPZCoSDZIGTmK+h3yoglECP5C6yPdY
	875jwSk1wQn8kuaTtkqQvZIRT3/VomEMkPnFPdFZrsRKRFf0CoAio7JnVBMIDiCyVXM4hVE2OCW
	FMU7wu8r+jifJPV2uLgcldFKUE/m0DvyTbyaxaWixEjNK8ZAIjaVSA5a4GFdoelZmKT+t7K3Tyd
	Z9CGFgmEAoEKvmaWyE67V2Yb01DZriiygY+oZ5JxGz9cbjlQkNTJlnDaenvrDch4l3iggEjVylF
	2BbYC3HHP6oXmhm1vbj7tf5d1x3vpns0Ct+jFbOwNqJBYZlOwGJ4zklbV4kWKCOPZN7ZxxuiGPI
	aCyaN/GMZmaNS63a3WqypY7wnPYrAE337DlCJ53g=
X-Received: by 2002:a05:600c:6749:b0:4a2:1612:637a with SMTP id 5b1f17b1804b1-4bd936bc73amr32061735e9.16.1797416150553;
        Wed, 16 Dec 2026 02:15:50 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from localhost (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8968fc11sm128813195e9.0.2026.12.16.02.15.50
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 02:15:50 -0800 (PST)
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Wed, 16 Dec 2026 11:15:49 +0100
Message-Id: <DNM2UK2BIA37.IQUA0ZCVUEH5@smile.fr>
To: <asparmar@cisco.com>, <openembedded-core@lists.openembedded.org>
Subject: Re: [OE-core][scarthgap][PATCH 0/8] cups: backport eight CVE fixes
 (2026-11-24)
From: "Yoann Congal" <yoann.congal@smile.fr>
X-Mailer: aerc 0.20.0
References: <20261124084033.72286-1-asparmar@cisco.com>
In-Reply-To: <20261124084033.72286-1-asparmar@cisco.com>
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 16 Dec 2026 10:15:56 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253078

On Tue Nov 24, 2026 at 9:40 AM CET, Ashishkumar Parmar X (asparmar - E INFO=
CHIPS PRIVATE LIMITED at Cisco) via openembedded-core wrote:
> From: Ashishkumar Parmar <asparmar@cisco.com>
>
> Backport eight upstream CUPS security changes to the CUPS 2.4.11 recipe
> in OE-Core scarthgap. The recipe version and source archive checksum
> are unchanged.
>
> The series contains:
>
> - CVE-2026-55453: control characters in quoted IPP attribute strings.
> - CVE-2026-55467: control characters in fax destination and pre-dial
>   strings.
> - CVE-2026-55480: unsafe temporary PPD creation.
> - CVE-2026-61702: missing attributes-natural-language validation.
> - CVE-2026-107888: held jobs whose destination has disappeared.
> - CVE-2026-107890: unnamed group separators in job creation requests.
> - CVE-2026-107886: dangling class-printer array pointers after freeing.
> - CVE-2026-107885: jobs held open beyond MultipleOperationTimeout.
>
> Each change is carried as a separate source patch and added to SRC_URI
> in cups.inc. The source patches retain their upstream messages and
> release-note changes, with the corresponding CVE identifiers and
> upstream commit URLs.
>
> Ashishkumar Parmar (8):
>   cups: Fix CVE-2026-55453
>   cups: Fix CVE-2026-55467
>   cups: Fix CVE-2026-55480
>   cups: Fix CVE-2026-61702
>   cups: Fix CVE-2026-107888
>   cups: Fix CVE-2026-107890
>   cups: Fix CVE-2026-107886
>   cups: Fix CVE-2026-107885
>
>  meta/recipes-extended/cups/cups.inc           |  8 ++
>  .../cups/cups/CVE-2026-107885.patch           | 99 +++++++++++++++++++
>  .../cups/cups/CVE-2026-107886.patch           | 41 ++++++++
>  .../cups/cups/CVE-2026-107888.patch           | 61 ++++++++++++
>  .../cups/cups/CVE-2026-107890.patch           | 41 ++++++++
>  .../cups/cups/CVE-2026-55453.patch            | 52 ++++++++++
>  .../cups/cups/CVE-2026-55467.patch            | 70 +++++++++++++
>  .../cups/cups/CVE-2026-55480.patch            | 40 ++++++++
>  .../cups/cups/CVE-2026-61702.patch            | 73 ++++++++++++++
>  9 files changed, 485 insertions(+)
>  create mode 100644 meta/recipes-extended/cups/cups/CVE-2026-107885.patch
>  create mode 100644 meta/recipes-extended/cups/cups/CVE-2026-107886.patch
>  create mode 100644 meta/recipes-extended/cups/cups/CVE-2026-107888.patch
>  create mode 100644 meta/recipes-extended/cups/cups/CVE-2026-107890.patch
>  create mode 100644 meta/recipes-extended/cups/cups/CVE-2026-55453.patch
>  create mode 100644 meta/recipes-extended/cups/cups/CVE-2026-55467.patch
>  create mode 100644 meta/recipes-extended/cups/cups/CVE-2026-55480.patch
>  create mode 100644 meta/recipes-extended/cups/cups/CVE-2026-61702.patch
>
>
> base-commit: fc4316861becc9f0d41857b49f6438929ab4c291

Hello,

I think this series has the same issues as the wyrnose one: see:
Re: [OE-Core][wrynose][PATCH 4/8] cups: Fix CVE-2026-61702
https://lore.kernel.org/openembedded-core/DNM2D1FFO0MM.P0FJVHS6Z008@smile.f=
r/
Re: [OE-Core][wrynose][PATCH 6/8] cups: Fix CVE-2026-107890
https://lore.kernel.org/openembedded-core/DNM2OORUL66L.1BM3WVX5DYTT1@smile.=
fr/

Regards,
--=20
Yoann Congal
Smile ECS

