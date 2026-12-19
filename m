Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.13813.1797680127283716263
 for <openembedded-core@lists.openembedded.org>;
 Sat, 19 Dec 2026 03:35:27 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@linuxfoundation.org header.s=google header.b=bFa3Gv/m;
 spf=pass (domain: linuxfoundation.org, ip: 209.85.128.42, mailfrom: richard.purdie@linuxfoundation.org)
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bd999df950so20211785e9.3
        for <openembedded-core@lists.openembedded.org>; Sat, 19 Dec 2026 03:35:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1797680126; x=1798284926; darn=lists.openembedded.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=b/++dyxzKpMlnPJl+hiKnwCnwX6fv23BIFZcdtM65gk=;
        b=bFa3Gv/mybUQBw0sDRoupvV8Wzgfj98xiYzEwhoQkXccvuEg3MPWjspJ8/wWWrMs5b
         6iLDFCjCRD/Rb6c/XFRfKra048oPvA+EkkcvN6zGqiCe0Fg7YQh0PuX0VTa3HIQpH9CM
         wY/BFkduthYA+avpoTqFY0KzyVkt1lRP1V0TQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797680126; x=1798284926;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=b/++dyxzKpMlnPJl+hiKnwCnwX6fv23BIFZcdtM65gk=;
        b=VtfD5yhfk3aeirTh+S84FaiIN+e9SFhS+zhzJ8/h0mlrbLj51UjFafHBaUUmFrr6QU
         gy2/OEvXYjAVCxmUVifVKtMIjhCRvXen5aOJvi+qjRPtVTG7Y2BWpLpqq2mw/s+aBXGD
         mf9sizheZ4/mvOGMWc0SMOOUEWtwzKxO8nSlywV6DdrXGE9K4wgyMBxtMOcKTEkcTXPk
         Zh0kpj6IT9wt/yv5QW/MGCU3sHTB/lxW2cl2qdClo7ik0N0pzu4P9KUJ3UptrUMurAjV
         t8QozCn6xC24tFmUnbJ3TKngY/T02uxx/EeMCu1WOpgnigVMMZH84UcYXuDXpFzP/2sZ
         ygJw==
X-Gm-Message-State: AB4q+uHH6iStJG06K3Fu6T1tVQ0LX3EOkGEtFaZ20jl4WhiyQfz0+dLl
	ojoUVy7yseFgxP+MjoPm0o0Vsq3jSIlninqV/mGRsJUoBqorjc/F8IYImjr4RnnkDVs=
X-Gm-Gg: AZFdTZcwOmHX2/QydtqpvIhPe6MXAba/XJF6IqHlrWO5aIMCYXFqYhG2E/q5qvCG2SF
	RH4sVLOdop5dEtq5Z0n1Thml6Qy9yiIp+iq/5sgP0k1VNT/v2JAHsV6KWu/K/0Bk9DZr2XnVxks
	R8ibHdq/IBr8LleI84a5IZ8LYuR4B+CNEDffwVeYypftRj4iK86nATnZ6x8VIFPcRccMq/jNUsJ
	gPUMyPDWKJbDhF1hOOdltmTD/Ix1NjOUFDf3GA3oiYhnwXAEPFKAN+vNANX5YJ1snojPmYjqDqR
	Kz7ie9AP66TTJkA4J2Y4ZpC7umsbxS7qp8dx9E8tBZHtD7FYiiUHLuWy4DpFH7HXAA9megPtwSj
	v1qnDwTZSZiBi3U27wknIpc23nW0lr2hn9KLx2QSGsFR4esY6XSDoopmGxEW1M3t9z1kkQeJyQG
	U35H+4azTDIBRO/f3EJQi1FM0FbKUKi0BqwRou3+G5szfEKGq5/OOIkxOzPbT7bAGUmdJXBH/CJ
	lV6uonXF7x+Ip2mkMja0GSY9gGsqlWb7f33wNZHiUbn/JpS1OGMrnH0N17oDe2cJyh9TkD826oI
	m+e2nTy6kQKzbm3C8AYoxXv8gZkcPbz4b9/f35tGKyalNNdK2U7uhn252KmV1answ4oOhjccWJl
	rrkp0IDwa1BKWuD/2Pdxi1umoqEK3+/hcmElOKqpVTHHEPy/lMIbEUJaWHYNx
X-Received: by 2002:a05:600c:4ece:b0:4bd:813f:5585 with SMTP id 5b1f17b1804b1-4bdb25331a4mr23277605e9.6.1797680125727;
        Sat, 19 Dec 2026 03:35:25 -0800 (PST)
Return-Path: <richard.purdie@linuxfoundation.org>
Received: from ?IPv6:2001:8b0:aba:5f3c:aa24:2824:70de:decf? ([2001:8b0:aba:5f3c:aa24:2824:70de:decf])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb102b098sm33545085e9.7.2026.12.19.03.35.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 03:35:24 -0800 (PST)
Message-ID: <d183c028377a7eeea8894a5093d5716bff16fd43.camel@linuxfoundation.org>
Subject: Re: [OE-core] [PATCH] classes/lib: Use named fields to access
 BB_TASKDEPDATA instead of indexes
From: Richard Purdie <richard.purdie@linuxfoundation.org>
To: martin.jansa@gmail.com
Cc: openembedded-core@lists.openembedded.org, Your Name <you@example.com>
Date: Sat, 19 Dec 2026 11:35:24 +0000
In-Reply-To: <CA+chaQeaLgwQa9H20eb5m1_hEJHQd5XNEv+7SQYyroB63Ke6Ug@mail.gmail.com>
References: <20261218161922.3168764-1-richard.purdie@linuxfoundation.org>
	 <CA+chaQeaLgwQa9H20eb5m1_hEJHQd5XNEv+7SQYyroB63Ke6Ug@mail.gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-10build1 
MIME-Version: 1.0
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sat, 19 Dec 2026 11:35:36 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253369

On Fri, 2026-12-18 at 17:20 +0100, Martin Jansa via openembedded-core wrote=
:
> Something went wrong with the authorship:
> From: Your Name <you@example.com>

Thanks, I've fixed on my branch. I did try and Ctrl+C the send but
wasn't fast enough!

Cheers,

Richard
