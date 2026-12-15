Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.102264.1797347915852451808
 for <openembedded-core@lists.openembedded.org>;
 Tue, 15 Dec 2026 07:18:36 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=Cx+4NpbI;
 spf=pass (domain: smile.fr, ip: 209.85.221.41, mailfrom: yoann.congal@smile.fr)
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-492fcbfaa88so605729f8f.3
        for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 07:18:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1797347914; x=1797952714; darn=lists.openembedded.org;
        h=in-reply-to:references:subject:to:cc:from:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=AfNwB1UGa8cb/+/lMjgWHStSygRSQ52MlYEkHzqum8k=;
        b=Cx+4NpbI3EvwkTKgJ1QcS0BKX/XVsLKU8QnFjf56GF0IzbskhO3jzVcl4E3KUQSC3z
         Eiv32srDK1KX6IgWvcGEtmUS3pJ6K20NPl+EyOkhg9r2/GbsNv/xAMxjD3kzIzlzuHL0
         UlcimAtkl3KZ21qFQ/P+8Mxp8MsvZpdtZFrcawzbk5WWTTcmsLGO9kS0YXVmgu4QAbIR
         cq260bOT8JrqKYzZ2i6uLLnfoqs6wLGVu3chNR0cEkMhlVLmfu49NRC4bPbWKxveuxUh
         PjaGVvzrWwpiL4Q7vbBTM4Ym8vQJi6AgDR+GWlbln/pwXZxGmPRy3G1ViFqNkoCM+6+n
         QS1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797347914; x=1797952714;
        h=in-reply-to:references:subject:to:cc:from:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AfNwB1UGa8cb/+/lMjgWHStSygRSQ52MlYEkHzqum8k=;
        b=LWPyCgu4cMpiR5g/9ok1sU+069kbChuWKuxdfxSt0q7dyUjfhRWi5jpDgRGmVvz6zs
         5Hje1hd9wCjZmXh5ky58xpMrQtGJc5qti6Vl//9wnSw65JjvnO3DXXvTlnX0qL3T+chU
         IiCucgwxAxMuDeT4MOGmr2/9ft7JUoN7EL3XE/DJ4aym+/+SC7+FUdd9mw+DAcES9kge
         B3OtjCmevjRGQ25rfjK1rLHBUTF/loItemOr+uUJijlvDT9EoFtFDexXQHxUINMxV2jM
         dx5tkppwHj7Z/t4/7hXlcRfvyXqAEopbJvcsGW29p/WiDfqRIH8oc4qKDFX4dmOsUQZc
         AfvA==
X-Forwarded-Encrypted: i=1; AL+hErEkvCCewU5ujkvTKkQGj364YVMlLH/Ze34xDm14+GpD7upYNBpkGBMbqnYFWETdaHdDBTmk++Yd/5s3oOjM/jzn0A==@lists.openembedded.org
X-Gm-Message-State: AB4q+uG4xWKjilwLBzo4Qx+1gYBVD27ZYq0mWale6SX/4rS++Pkxoudk
	OZXhkvraITbUj3aaRVsIY3Jo+xBGf+/X/wW4ccMvC92l7C7sU4RpVxdQnPeA4EILrTA=
X-Gm-Gg: AZFdTZcVoPHvC1RVIFf4SjDQuKTk69FvWH2TkR4uR9HTj6OlCvfRo/ime5ixYyTzlBc
	B7Ckg/P/fLTA/C3brpUKoVl8A2y33ds30plCBFFl5wX6TdKiX6gZWve4BCaAKRUaXUxdY5AvoVX
	18Jg05phIPiZaEhkUPzvq0J8aLTR9TLEQwrIhc+0A+cqmFvdwv+qJBXjsUx0yKPGt4Vws1r4K/H
	ZYKMt9ZU1f5TwGmm5BSrXZ8dNxDrjc1g5JuGPKtdYzl7taw+pCbvwk075t2kIe/s1p2rctESf2r
	G3hLzLZr9SemUa0LfZZ0Y1F7D9YKLSfQTxHppDpIetePcSw5wfeIqehRcpp9FU4/roSJEa/33hH
	x5hanaxy4Nk7Jj+daGx8fWd6fSjQRvJIF/h4oFmTFQLcMbxiYWDePVtLvnIXWQhUIe4o23CbwEN
	0jVp9B5ttAFlzhIDuiw7XwFB0gx6z82jN46Z5iaIgIiZjJHAlrJlspaKshycUdMKVtbmu73r9oP
	uC7k/BNe49HfNmZdW5bIcz/66fmqtnCB0YJ2w2dnpvCkc/dNryOpabTwIMbgePLX1JR3LbH6zLO
	xXy19ta6OUzXwH5Rfa0f1XoRgXf4jyxVpPiO6EYFXwCsUK2UN5lUny8R/h7ZSwxnqSYRK/xcNbq
	/SjGz81WA8xgMs3ecRr9i+ugnf1Nq+0OyTi4=
X-Received: by 2002:a5d:5849:0:b0:498:88f:14c8 with SMTP id ffacd0b85a97d-4e557c7fe24mr18620741f8f.9.1797347914317;
        Tue, 15 Dec 2026 07:18:34 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from localhost (static-css-ccs-204145.business.bouyguestelecom.com. [176.157.204.145])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e96d7b33bdsm4638995f8f.8.2026.12.15.07.18.33
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 07:18:33 -0800 (PST)
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 15 Dec 2026 16:18:33 +0100
Message-Id: <DNLENSQTKMB6.21ZDWWDXYISRB@smile.fr>
From: "Yoann Congal" <yoann.congal@smile.fr>
Cc: <ross.burton@arm.com>, <Peter.Marko@siemens.com>,
 <olivier.benjamin@bootlin.com>, <mathieu.dubois-briand@bootlin.com>,
 <thomas.petazzoni@bootlin.com>, "Richard Purdie"
 <richard.purdie@linuxfoundation.org>
To: <benjamin.robin@bootlin.com>, <openembedded-core@lists.openembedded.org>
Subject: Re: [OE-core] [wrynose][PATCH] python3-sbom-cve-check: update to
 version 1.4.0
X-Mailer: aerc 0.20.0
References: <20261106-sbom-cve-check-update-1-4-0-wrynose-v1-1-c67d4bcb139c@bootlin.com>
In-Reply-To: <20261106-sbom-cve-check-update-1-4-0-wrynose-v1-1-c67d4bcb139c@bootlin.com>
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 15:18:40 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252906

On Fri Nov 6, 2026 at 10:32 AM CET, Benjamin Robin via openembedded-core wr=
ote:
> For details on this new release, see:
> https://github.com/bootlin/sbom-cve-check/releases/tag/v1.4.0
>
> Signed-off-by: Benjamin Robin (Schneider Electric) <benjamin.robin@bootli=
n.com>
> Signed-off-by: Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
> Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
> ---
> This release introduces an OpenVEX export type and fixes various issues.
> Most importantly, it corrects the CVE assessment for the Linux kernel:
> previously, a large number of CVEs were incorrectly marked as fixed when
> they should have been marked as affected.

Hello,

FYI, I think the above paragraph is worth being in the commit message
If you did not known everything below a "---" line will be removed by
most of the mail -> git-commits tools.

I'll move that into the commit message for wrynose.

Thanks!
--=20
Yoann Congal
Smile ECS

