Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.7527.1797415692363718858
 for <openembedded-core@lists.openembedded.org>;
 Wed, 16 Dec 2026 02:08:12 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=BzW2hIL4;
 spf=pass (domain: smile.fr, ip: 209.85.218.49, mailfrom: yoann.congal@smile.fr)
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c526cd606f0so283362766b.3
        for <openembedded-core@lists.openembedded.org>; Wed, 16 Dec 2026 02:08:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1797415691; x=1798020491; darn=lists.openembedded.org;
        h=in-reply-to:references:to:cc:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=wXMgp9uNlmYPwGu5Qrw2kqxIsVpP/PR1a5QRHFmA410=;
        b=BzW2hIL4C8tA+TUdH2UQCwNNAxrTqN+1r/UZraEfrjNeZxyDDWgp/Q/eVJFD6EVzRp
         +xjO2krlOk/HM+uA9I6hfOzv/SJKyy+rG7XG/yXSp7Ox4BP1yciO5InmV2vevBsdBZfl
         6gQ5pJTv5gAgKN9KSxNYwQ+BFQdwPHDTYMDtZaB7PMr2TwJtUcgbbxLQr99a1+zFnsTh
         Dt94SFuJx2RkGmU7Gx9z4YRz4k4bCu6cJhogg304C1088tMl8U0DgqDbPPgQGNsW3vJB
         yzttKw3zDYdQkNO808hNdjvRTc/aF8PrywOVQ0P2eoPgSAvzDOKQHhFoLWJ7hNZrviJO
         57Zw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797415691; x=1798020491;
        h=in-reply-to:references:to:cc:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wXMgp9uNlmYPwGu5Qrw2kqxIsVpP/PR1a5QRHFmA410=;
        b=EyoKotQvoROlN+XtXOYSsPjTd7YD1j3N+PXXIxxpU3fSvWNx7LtsyZgLVMe+NCdMBC
         QAXc9WovuaeD9SDmTK+h7rb0muMHk8CVAd9bkKrg1/kL3x2PTwpCr2aGHHVmpAUG4otb
         0ruNNzj/yVQ3/twKO7xEptXpKlhwd8fjsyuJF2ttt1LHMhA/ELna6u49GHo+W9ILdgcK
         oRK4au5TDFyDhoYMfKHxSp5ubyVoKRL4RpGF+tfg+mg10ljxYtkECcjvXCXAquEBopRR
         4Dudd+TSByHKhe6GqaeEvp1pSca995FW5zc+UmJc8iQtzae86nlU7Y2Rd+Dpk5PwqTBi
         Mskg==
X-Forwarded-Encrypted: i=1; AL+hErH8/Gy+x+qaCeXk/5z/mztH2makfrAjxIxYZpQEPrBUumY8OvOXM04XLTjiu0CyCTXO2ZEDsjN728JCQwypN3ZxSQ==@lists.openembedded.org
X-Gm-Message-State: AB4q+uF+4Z99an+0NXCDvlLS2i7oUuhY2+oZsIGl22Y74YLY2r0/D2i1
	QH8JxJP0Jm9kPaOwmC+FE3h6ChYCFkUQEoqYrML/Jpa6EZS1UHUdjGUxU7UZIbLOcA8=
X-Gm-Gg: AZFdTZelj9ZyKhV1UJP6GUNiJvrA4w2wVCTH2XjRRxjf0biUxqr41OYBq//cFfbXRi5
	6IRezUNbQT8CXh72t1p9/PD+xW9ysqJvBSoe6WId/C8SjENfYKnuBGd+XCoLNEjP18APtFle7ug
	JmBOSUfFyGCE4p5zOu2pOj7ibWkOgB5sc+dJ8mstLzqGbM39hSvCDuWbPkkK9F0gKub2aXsjg3b
	UZSaY23JSW0SHqPHaos9oQa8k8wIfEMrd5cOdhZ2k6l5lrTcgcCWVybp09gTfrwspcvbg3BcwBV
	cMgTjbZ+3xu18biGGZrtLC1wu88gOzbdtfH3zi3+WYQtSpKLUKe9EMHs01y02mMaGFfjIewx47s
	EElWH1VU2Dp/j77l/czoEZl/qgIhBb7TEk4mAqI9nDXk5JyAFuVyQruktq5jJJKn9oAK8+hgLDi
	HlSndiAEj4PzPcfpXUKdofqUQdryWfzxJWojpQJ/aAgGPCug0PDYUdNgngafIJUmAT/P/XmJD6w
	KMVsywCgVML0pxAan1b8HoIBWsSkyF6qlLrb1oAgHnKQVmK6BB8FNiyFuhU0MejK3a4o859BjeM
	FwwAkjBPCd1moNIlCVP0uaN3/2wlBoliGdpVE1AZF2UjHfuaVnuO6JCmhQHIzGXnKuub8gmvYCm
	I8Utah7odGAMEkLNJcoqQDc9zKoZfs/2kOGD1ng==
X-Received: by 2002:a17:906:2091:b0:c56:7855:1f42 with SMTP id a640c23a62f3a-c567855215cmr67987066b.14.1797415690806;
        Wed, 16 Dec 2026 02:08:10 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from localhost (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c7f27bbsm4367373f8f.48.2026.12.16.02.08.10
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 02:08:10 -0800 (PST)
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Wed, 16 Dec 2026 11:08:10 +0100
Message-Id: <DNM2OORUL66L.1BM3WVX5DYTT1@smile.fr>
Subject: Re: [OE-Core][wrynose][PATCH 6/8] cups: Fix CVE-2026-107890
From: "Yoann Congal" <yoann.congal@smile.fr>
Cc: <xe-linux-external@cisco.com>
To: <asparmar@cisco.com>, <openembedded-core@lists.openembedded.org>
X-Mailer: aerc 0.20.0
References: <20261120105720.2197092-1-asparmar@cisco.com>
 <20261120105720.2197092-7-asparmar@cisco.com>
In-Reply-To: <20261120105720.2197092-7-asparmar@cisco.com>
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 16 Dec 2026 10:08:21 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253076

On Fri Nov 20, 2026 at 11:57 AM CET, Ashishkumar Parmar X (asparmar - E INF=
OCHIPS PRIVATE LIMITED at Cisco) via openembedded-core wrote:
> From: Ashishkumar Parmar <asparmar@cisco.com>
>
> This patch applies the upstream fix referenced in [2], using the commit
> shown in [1].
>
> [1] https://github.com/OpenPrinting/cups/commit/f3fb41912e4e29dbbbe7c4afd=
4fe48508af21bc0
> [2] https://github.com/OpenPrinting/cups/security/advisories/GHSA-wjc4-qh=
jr-5m5x
>
> Signed-off-by: Ashishkumar Parmar <asparmar@cisco.com>

Hello,

Bastien noticed that this fix is incomplete, a new advisory was
published:
https://github.com/OpenPrinting/cups/security/advisories/GHSA-xvwj-4wgx-qjp=
c
"cupsd: incomplete fix for GHSA-wjc4-qhjr-5m5x, repeated IPP group tags
still crash 2.4.20"

Can you look into this?
The completing fix is between 2.4.20 and 2.4.21, that will most
likely mean an upgrade on master and something (upgrade/backport) on
blacksail.

Than you can send a completed fix for wrynose and scarthgap. You will
need to rebase your branch (I think I will merge 1-3/8 of this series).

Thanks!
--=20
Yoann Congal
Smile ECS

