Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.5296.1796429079687627680
 for <openembedded-core@lists.openembedded.org>;
 Fri, 04 Dec 2026 16:04:40 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=EYdUBRwb;
 spf=pass (domain: smile.fr, ip: 209.85.128.51, mailfrom: yoann.congal@smile.fr)
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so12704035e9.1
        for <openembedded-core@lists.openembedded.org>; Fri, 04 Dec 2026 16:04:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1796429078; x=1797033878; darn=lists.openembedded.org;
        h=in-reply-to:references:to:cc:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=oD+d7XlveicXIEsnxNn9Rp1dMagVNN3F2YMStrovxtE=;
        b=EYdUBRwbmRmDxz5yNXmtuCEQVsJDxrp/QLVjp8w+boa5LI6wIj6U1+uJqlK/++R2ch
         iLWabGhhEZhqCQQm3q84dA/BJj1LE9ZoxgYFv4AtAeQgubgwH3DWRzKbxVYP8SlWFDGv
         jJMJM0vx4fU47U5P9LvQiyTHbBbh8UmpyoUQ976w+/zYAuPb43eUtHI5XgI1zccrb14k
         o1oherTSBgMlru4vhgw/+oQb5gcJxY4uS5qI3OlAYfGcuKbeKE+aDFJHd2PXiykPQEGy
         NsyUx/swfennneC4S9y8P64wjtJDMjFmd2d/f0foA2aUClJ81OWyA2ysaekYUf7tZ/K3
         oYHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796429078; x=1797033878;
        h=in-reply-to:references:to:cc:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oD+d7XlveicXIEsnxNn9Rp1dMagVNN3F2YMStrovxtE=;
        b=x492L5RZjCG5g3ezKNIIrRr5G6/89mxhoz+granRBdpGyxsbzGmBIvBIQ9BlhQ7TUu
         2GIiQYhIkwF4uwoCT9k8L0S5DlJXp7avtdMhT8a6WOgPT87n3j6DCbF24x0aA4C03Egx
         /SauOf1+QuMt9odLx7syAs7w1nTDhm0bsnMLLLq0lJZvoh7/RDhH3oyWQkkcZQB7Au2G
         /93T+adjXSqdhs5e1gMoxOE//CGi1uHl4ay4a8p6FUr28vo2ycpaueOvH32fxldOh2gQ
         PdTG/QFS+/HtnWbeMqIrf9Ldk1U9QDqv6roqJIF/a97lUE5SK/rTzJOk/E+Mh8f6frEc
         9Muw==
X-Forwarded-Encrypted: i=1; AL+hErE3p7o3L6xEz1huFwq2jUeh+eZSDXqYgonVPpG4QA/OXWEE0AS/VP+kY4AWA8gGbLAm9OQN+XkZ0NbCNuba0XwX+w==@lists.openembedded.org
X-Gm-Message-State: APuU4Z8LagQUbYJ9jUs46Y2oh64CskcNfDTTxjUWZScDCAG12MxuvMbO
	JGptHwoTfyyEfblE+c1CUe8ZURc0SNTqUKQ4qwbvfO52+IdLfw5lMOxmZcfaZhJilfY=
X-Gm-Gg: AZFdTZcSSgOBmyOGciutH8DySBDvfsSReOFwSApFxxL8cSvnb3FahqEqu/hDG3gctUC
	Fjtab7xeAFeCMfRXcYtHdP92iDbYiVcV8Irm+t47OmdraxOeHw/vz91/KJe+zcm5+LBBoe6ds3q
	CG83XNLHbRheZMIA+BegFqOXkbFZu6zErvN56aNXPtznP0BEBZ66fCd5nwT7vQIaTAAUFvcRAkZ
	69fuDskGEIvzlh2bhgucq37YpPma2ZFFC2ZsqAf9akn9+gizIY8MDN76oRxdW61KBuNO+zhnmy3
	1xJj1dL/Q4X0HaHM7QeCGbZodEYpr4Mgh2WohqR9c/ZWThyrCful+eZp7H0VpdgVi6Dg5ZengTX
	LffVGr8zqr63cxy1lRyyuT8TLY1g4Hqj0Smavr+sAK4c8BhNKsWh33S8KdxOSuTlsB39wTK+3Qx
	8+8iW4gSN47Qm4b1BascIVQDSKMc4lSlwTLZG0kJ7MrHg+lPg7BoMr8+C6ImCmpBEW9HjVS345A
	NPDqBJDTJ1YW5xAKz8m9joMaE9fLgYHTDSczrgGZH/WEIngFBZZ69cYQ0o9aP9TEJmoHrRHkBYP
	Tuo/7NxaLkxdQGa/dgyzdlfEfpio+XIS/W5ibtbBWj0N8Iruz64QqdcX0ZSmTUYUYJMSo4X6m1/
	NarQMK5vm3kDEefpm
X-Received: by 2002:a05:600c:3e17:b0:4bb:679a:86ee with SMTP id 5b1f17b1804b1-4bbeb8ecbf2mr67067105e9.29.1796429077985;
        Fri, 04 Dec 2026 16:04:37 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from localhost (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbf17c68f0sm11481345e9.3.2026.12.04.16.04.37
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 16:04:37 -0800 (PST)
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Sat, 05 Dec 2026 01:04:37 +0100
Message-Id: <DNCCYL3M2QUK.3MYPMETWKXO5F@smile.fr>
Subject: Re: [OE-core] [wrynose][PATCH] glibc: Do not use Transparent Huge
 Pages in malloc by default
From: "Yoann Congal" <yoann.congal@smile.fr>
Cc: "Khem Raj" <khem.raj@oss.qualcomm.com>, "Dora, Sunil Kumar"
 <SunilKumar.Dora@windriver.com>, "Kokkonda, Sundeep"
 <Sundeep.Kokkonda@windriver.com>, <ecordonnier@snap.com>,
 <openembedded-core@lists.openembedded.org>
To: <randy.macleod@windriver.com>
X-Mailer: aerc 0.20.0
References: <20261120160746.314-1-ecordonnier@snap.com>
 <6996e110-d88b-4dc0-9267-2eddc38ec073@windriver.com>
In-Reply-To: <6996e110-d88b-4dc0-9267-2eddc38ec073@windriver.com>
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sat, 05 Dec 2026 00:04:48 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252110

On Fri Dec 4, 2026 at 8:08 PM CET, Randy MacLeod via openembedded-core wrot=
e:
> Yoann,
>
> I don't see this in:
> https://git.openembedded.org/openembedded-core-contrib/log/?h=3Dstable/wr=
ynose-next
> https://git.openembedded.org/openembedded-core-contrib/log/?h=3Dstable/wr=
ynose-nut
> https://git.openembedded.org/openembedded-core-contrib/log/?h=3Dstable/wr=
ynose-review
>
> and I don't see a reply the patch on this list.
>
> Did you miss it ?
>
> ../Randy

Missed, no.

But I put it aside to focus on the scarthgap 5.0.22 release cycle. This
should be part of the usual wrynose series, hopefully next week.

Regards,
--=20
Yoann Congal
Smile ECS

