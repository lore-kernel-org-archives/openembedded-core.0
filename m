Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.38603.1796225189463075059
 for <openembedded-core@lists.openembedded.org>;
 Wed, 02 Dec 2026 07:26:29 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=Ww74W3ID;
 spf=pass (domain: smile.fr, ip: 209.85.128.53, mailfrom: yoann.congal@smile.fr)
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4a2000d5fb1so78506475e9.1
        for <openembedded-core@lists.openembedded.org>; Wed, 02 Dec 2026 07:26:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1796225188; x=1796829988; darn=lists.openembedded.org;
        h=in-reply-to:references:from:subject:to:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=LuV2gI2kr86RfUyJVZgFEnbtIzIZZk7ssGjfGKCvOC4=;
        b=Ww74W3IDE0cwD/v1vS7+Ea5AjCq3icmQLIw9e2DmUIXmciTjCkNN6KFqBog6pDQQSh
         G6eQ3gXjan5n9mKzBRS3PnoIe4X5bkwpuli5OugFLyXB+O+1x3mjKeeF+5tXP66qq4EV
         uIGYCwnonlHHPNqjbEVwDf7t8y6Soa4tfAYzBJEr6Su7blDdllxq5MtR7gETeXt6mtW0
         R2+yZlNF6TLSNfcaQ+2Cz4BR51/8+kctXamOVHMOIR7EIYP3ywJ6EEr4puq9rkCK5DvI
         l0Yl95ckTDks9guIF4nEAoP5fjr+FRE7OZpIRouGjv7klQtateIvoY1qooTe4enAEwjU
         1Zeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796225188; x=1796829988;
        h=in-reply-to:references:from:subject:to:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LuV2gI2kr86RfUyJVZgFEnbtIzIZZk7ssGjfGKCvOC4=;
        b=QdzXp7w8v5163mtLkxbNrWUXkMFa2UVggCNJnk5dczySt+aVipFTk93jYYfJuMPdo5
         o06qr4iE8d7RrXjTUt+Px+ma2iCul90ByNZiqEaiMGaqvr01DIyLtvRLe7DJlUwpl0AP
         ZBZ4EMx3y/bTSAEuekpeWO9yUUXgesuN/MLWNd8BThuizRyRUdqYX50Jd4t6Az3/RFIS
         v5ny+hf+49gwXy5XXuChdmml/NXiotPG8IEztrWX/kOK2OI4P0WyKIxp7mSksFl1N6di
         mWrv0aXkOeacoLewN65yrUzbhtG/GYQVXDfEhPmbqFYe/zongNIW+TgrKfzC/1CDX3Nj
         SpfQ==
X-Forwarded-Encrypted: i=1; AL+hErEG8SDXgq10GHNjjdOnlvbgJshRujpUk4TzfdGfP45PQA2UhwWHwIKDq+ldPNMYXQnKjigT+Y6VugvymrmV2iMvyw==@lists.openembedded.org
X-Gm-Message-State: APuU4Z8g1sC/eLwU41TFLpnyO/Cnn0Z7bi/ySOecGMgreLYUgVftdyb1
	vdEjqD0JqAOKoiAwQ2rfg4Ox9kRDPhvznwI2mfUOhbZfVAx7b/tgiVp+ssamGas1dUY=
X-Gm-Gg: AZFdTZfSyL4bgQ3+JgehWYVRbYVqi2JTqBinPi+FhpfOB6jUYj/3FeDIdlg5rCikzac
	BCwQG6LBvbyIjjbpAIlMJZw3t7BqzEde22O/y3WpWua4M0NE/temxtebECmrcdBVblt0U3AjYCm
	nLxhaQ5ZlPc49sU4TRHLJiFO97r2HoX3z3BR9tQeuHLQsjLyVnBx+llpBtcBVIY23eOnnM3Rmj4
	W4IJG+WgHiOgWbFWSygUMyVUb7/y3qjssE9jEmJMkq87unpe2/VhxRr7HvLASCiUFP3F2a4kk1U
	CxPpRk67xwoHzyY9m9OKK2j1zSLN44EXQ2tarwmqg11G0z0ci1Qpgy+5TxaMkPkJ2zbRIsgtblM
	e1nXR7NaFJUTDeXMp5RDIMmFkuwmD/dxVR3JTbcwrULtM2NFHRYr9zl6LiqhXWUWmYliXvw7VL+
	TvgoblJTYIS3526n1cREtotgmgQIakfA4XfLEEyKyRMyKBmkjaflKaI1ueOy8JQRnHE9teOmtUj
	ICWEsSsh02FiWC+Bb4BlQYi8STa1eLCGU5fBIOdGoaRVfBS4AWT2/sou1zoObqYAruTBFCs+K7B
	vkHJTJlJoiuM0T1GYNSPh4IfAOzBh2xzNFMqWfoPSrPLVG6AvGcI7wEDhGOBtYZ3H5/l6NbUSXe
	3+ohr1ed/ZLA11KMxiw==
X-Received: by 2002:a05:600c:a55:b0:4a1:992f:d0e7 with SMTP id 5b1f17b1804b1-4bb889234a7mr772740415e9.16.1796225187662;
        Wed, 02 Dec 2026 07:26:27 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from localhost (2a01cb001331aa00f9b2b638fc091846.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:f9b2:b638:fc09:1846])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884ab091sm1492791945e9.11.2026.12.02.07.26.27
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 07:26:27 -0800 (PST)
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Wed, 02 Dec 2026 16:26:27 +0100
Message-Id: <DNACOR9LS1X4.1074TBIETFB4V@smile.fr>
Cc: <Randy.MacLeod@windriver.com>
To: "Abinivesh G A" <Abinivesh.GA@windriver.com>,
 <openembedded-core@lists.openembedded.org>
Subject: Re: [wrynose][PATCH] ffmpeg: Fix for CVE-2026-75143
From: "Yoann Congal" <yoann.congal@smile.fr>
X-Mailer: aerc 0.20.0
References: <20261125092501.731392-1-Abinivesh.GA@windriver.com>
In-Reply-To: <20261125092501.731392-1-Abinivesh.GA@windriver.com>
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 02 Dec 2026 15:26:33 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251840

On Wed Nov 25, 2026 at 10:25 AM CET, Abinivesh G A wrote:
> Pick the patch from [1], also referenced in the NVD report [2].
>
> [1] https://code.ffmpeg.org/FFmpeg/FFmpeg/commit/1c10bcc2e17255dacb717a25=
ab3db142ce390602
> [2] https://nvd.nist.gov/vuln/detail/cve-2026-75143
>
> Signed-off-by: Abinivesh G A <Abinivesh.GA@windriver.com>
> ---
>
> Notes:
>     Build-tested: bitbake ffmpeg on qemux86-64 (poky wrynose), patch appl=
ies without fuzz.
>     RIST support is not enabled by default (no librist PACKAGECONFIG).
>     master (ffmpeg 9.0.2) already contains the fix, so this goes directly=
 to wrynose.
>
>  .../ffmpeg/ffmpeg/CVE-2026-75143.patch        | 33 +++++++++++++++++++
>  .../recipes-multimedia/ffmpeg/ffmpeg_8.0.3.bb |  1 +
>  2 files changed, 34 insertions(+)
>  create mode 100644 meta/recipes-multimedia/ffmpeg/ffmpeg/CVE-2026-75143.=
patch

We received the same CVE fix a minute ealier for someone else at
Windriver:
https://lore.kernel.org/all/20261125092434.1291033-1-Abhishek.Bachiphale@wi=
ndriver.com/
Any recomendation on which patch to take?
My default rule is to take the earlier one.

Regards,
--=20
Yoann Congal
Smile ECS

