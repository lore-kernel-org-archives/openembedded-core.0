Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.8757.1796721283068201820
 for <openembedded-core@lists.openembedded.org>;
 Tue, 08 Dec 2026 01:14:43 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=G8IUVEqj;
 spf=pass (domain: smile.fr, ip: 209.85.221.47, mailfrom: yoann.congal@smile.fr)
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-48dee593f18so4295263f8f.3
        for <openembedded-core@lists.openembedded.org>; Tue, 08 Dec 2026 01:14:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1796721281; x=1797326081; darn=lists.openembedded.org;
        h=in-reply-to:references:to:from:subject:message-id:date:content-type
         :content-transfer-encoding:mime-version:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Eht5qSTagjz1YKrli+nchRdPDRM1zVPR+qMGiu/oTrQ=;
        b=G8IUVEqj5cm6iRYWHizVuOLPj0Y2o7rU9O7I/Ys3erPRsdJUvGl/3vBdmkt/YdjRAb
         0cw6vBqtSVlvFfLYG6hkRHVMdEj+9IoCvCsRqozPBx7sFY47VHcEW4ESaVpxn90Wwo/5
         IFDUQeIXed1cT2EkmIX0HzCd8o3kCjiwhJfrZAIh0VtkxljdoApz7DoD97zoM2YuKfH4
         ptgFQeiCbjywhHEDDLEYqGTuicX5jIQCfV05nPMvBJsol0cvAELSfv55n0Sm845y67Y1
         Si1N4SeF4lk6w7p9IrXqYnc1uwWvFEqphWDqO3bEBhzcOCoMKd0JXzCFJDHZKgvWVA5X
         hlOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796721281; x=1797326081;
        h=in-reply-to:references:to:from:subject:message-id:date:content-type
         :content-transfer-encoding:mime-version:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Eht5qSTagjz1YKrli+nchRdPDRM1zVPR+qMGiu/oTrQ=;
        b=kKc48NvOIvqG6mvQJKiJO3Q3eGjErtkk/owns9zgetpbhPoZJX8JSyjNiNohMmCQiD
         glsDVW0iIoHRnL0JnMFtL0p8S5q1MLnFZXylsqWJVFRX4bLsKUhyX9xHvkRPx6WoV0ZN
         /x14UjGw5INvnNftUVZJjXro09c8KUGBtOhAPvcG3SRMK8Voo8LosI4GhRPx1lxLbojq
         eqIE4sMQ1KrWZt3y4btCVtF6uPXJJQeZKZcT3rQ/Rm2T/W1lHp2YpGgU2o9UENU9wcAP
         lP22HSPGx+fzLMvJrXrRgiVgDUZ45v3VzuuIqQih+AovMtkfaIHoVpk/nhcx9Dz/IJ9S
         KYNg==
X-Forwarded-Encrypted: i=1; AL+hErHKIsVVK/EAAwmpgyQUmAWX/2mBrosXb9ZRTJxCsNbnYYfsS+we4b6Kk1qX3QdfD1BQPjM3Dc/CoSWqeuf2rX6qlQ==@lists.openembedded.org
X-Gm-Message-State: AB4q+uGrQFgPzmo64YStCRLQzZy5Y35Tto4mjyI76LrvRi118sJFUvWc
	PZZ21hqNw+RHis+E4+qMBuR0jfIg0JxMgsuK/rFgi3+ZpZ8nCjQA1qiB35F+QLMLa0k=
X-Gm-Gg: AZFdTZfPVZLX+29f+E4fkmTiZzdC355Y1qCHGGcwnZgoUHrTCm9ewYFQqgPQ/zoBnEZ
	kfEMMiEGZ1mbLEtuZWNwiFfEeAuPhIgUH3R8vzw1q+CpoP9D5RmpWUv2U1sOHxPElqPyarMROwj
	JH4UVqFQ+JA95xzFB9L3pvfhVrmz5KJPl264ydmAYurdIlaR4Sm7GPSqaCu5uD+L0fMfSgHy6yV
	tBLR45FqouUSh4YxhjnHJ8XNdbnIylGEfykyYwfCj34m15ic2z1CXtTrP5XAIqqRQo+bAaDyACY
	I7bZhQj4IXWywGTThiuqVCZp2BhvnI80aXA2mcpwQy5pYuxFjeTLcY1g82Zwk9Pge8V2RcUzIaZ
	3oSAGzE0XnUXUjeAaPUk5Bq65axBuPm3/HD1DsSfeLmWClmX3CGhUnmrDBJBsK8NokuyU6les4X
	ardRJvMi1UWdpyudvKXslmSwe10hbpKSsByn7btWHSF6h4li4qicIjGtkWedFJrSMdFjYJbvl3D
	oW2V9lVOYd/dyNgyqxP/FdCkTFK9/NjzDL++4yHIZcRgKWv5A80/MD9yeEyscS/uADz3hmvgZKL
	d/CELjZmjnPANAAG+g5INabxOpE2KRkTroOEnwD+nWvMzMqw057i1IQ2LLdbSLsRRHZ4j7+9DNI
	FOGWZkFm0foC6qEMXSE2/Kxzg5w3z2bm8zEbAsy4=
X-Received: by 2002:a05:6000:2c0a:b0:4aa:2afc:e63c with SMTP id ffacd0b85a97d-4d1ebab68e4mr26908045f8f.38.1796721281550;
        Tue, 08 Dec 2026 01:14:41 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from localhost (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17435e113sm30396605f8f.52.2026.12.08.01.14.41
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 01:14:41 -0800 (PST)
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 08 Dec 2026 10:14:40 +0100
Message-Id: <DNF8JDMBKW4A.21WD0TNCGC87Z@smile.fr>
Subject: Re: [OE-core][blacksail][PATCH] cups: Fix CVE-2026-107885
From: "Yoann Congal" <yoann.congal@smile.fr>
To: <asparmar@cisco.com>, <openembedded-core@lists.openembedded.org>
X-Mailer: aerc 0.20.0
References: <20261207085246.3200053-1-asparmar@cisco.com>
In-Reply-To: <20261207085246.3200053-1-asparmar@cisco.com>
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 08 Dec 2026 09:14:44 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252245

On Mon Dec 7, 2026 at 9:52 AM CET, Ashishkumar Parmar X (asparmar - E INFOC=
HIPS PRIVATE LIMITED at Cisco) via openembedded-core wrote:
> From: Ashishkumar Parmar <asparmar@cisco.com>
>
> This patch backports the upstream fix for CVE-2026-107885. The fixing
> commit is referenced in [1], and the security advisory is in [2].
>
> [1] https://github.com/OpenPrinting/cups/commit/6c61d23f5523055ec4374465e=
85d1dec9396994f
> [2] https://github.com/OpenPrinting/cups/security/advisories/GHSA-hhw5-qq=
mc-p6rg
>
> Signed-off-by: Ashishkumar Parmar <asparmar@cisco.com>
> ---
>  meta/recipes-extended/cups/cups.inc           |  1 +
>  .../cups/cups/CVE-2026-107885.patch           | 91 +++++++++++++++++++
>  2 files changed, 92 insertions(+)
>  create mode 100644 meta/recipes-extended/cups/cups/CVE-2026-107885.patch

Hello,

As far as I know, this also needs a fix on master.

Can you send it please?

Thanks!
--=20
Yoann Congal
Smile ECS

