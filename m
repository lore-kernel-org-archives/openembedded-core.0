Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.279.1796683930849869054
 for <openembedded-core@lists.openembedded.org>;
 Mon, 07 Dec 2026 14:52:11 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@linuxfoundation.org header.s=google header.b=VmLpnGSn;
 spf=pass (domain: linuxfoundation.org, ip: 209.85.128.49, mailfrom: richard.purdie@linuxfoundation.org)
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bb702a7548so26438265e9.1
        for <openembedded-core@lists.openembedded.org>; Mon, 07 Dec 2026 14:52:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1796683929; x=1797288729; darn=lists.openembedded.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:to:from:subject:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=RdNSDkDPzf/fulKGy8FiEoz0UoKcYNQYXZFn9jhbuzo=;
        b=VmLpnGSngcNudbYEsiY9Rr8OibXx52pTn1bxrw5MmM0MCJzvqkFRsiAz4o7SQUVjEA
         TVDMkdqf3Ld99J80JQlyQIiW2VuxaiKsGJMtvKotKs9NWD2PmPIjmIkW9F6bXK9yrguD
         9eM8R+f9xJebeLVZFsLS5teju+Yo1eq16yEAU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796683929; x=1797288729;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RdNSDkDPzf/fulKGy8FiEoz0UoKcYNQYXZFn9jhbuzo=;
        b=Kh6WuXsjODiso74nQU37eMVYCs7kVm+FLc7bt8Kws2zgkgpn6EsYWFq/93+UN+p+8a
         fVTrtR5BDylVZvk0bonEEtBC7b3yBtCab+1gMnlLXG9DprORb1SEPrQD45NDaU/DZ/E5
         mJgfgaqn4Xe6alEqfjfaS29kJtyn+gxx/pip7hjnv2HMr/bIJonseOAlN202GEAk+Vj3
         wVtPev0FJ1omMtKNvHXXGYUMbC7rZ6LI6VlcPGNBq0nB+jdZHQorOVnVtb+db7sNdZoR
         F5y8ZHXK41hGw3B0hIz+ubV/jwLsxLS98GAmyb0X4pTjAkGWOCooJKTrKW3k+c2vyERV
         3VmQ==
X-Forwarded-Encrypted: i=1; AL+hErHoJBQS+3TfNgJ5Bumgc4gxKuI/EazUIhaV0WCc/NOu9F9kwimYv01651dR4oWJACIqzk5faIR52fyMHZ50+DZTJw==@lists.openembedded.org
X-Gm-Message-State: APuU4Z9f8+O1vJnsFMuGZlWPmUCfTM0ZQh4qHD8AFTGUaWHkZfAPPB5i
	wNDh+uZCUkT+aFx3qn4FyTH4JC7sgHei3mRFb0BHZX4K1oliPvuuw0xPIg95GwcXxZA=
X-Gm-Gg: AZFdTZez+Qkazx5GFzpolzjU+pQ124ufFFWfIhhGoMJVMeAs+MCPZu+95/KWN9hFfHg
	2ZA2SVmEb0jEwSYXZZ31qbP/yIWKUYrhCc75LRj8a35omfoEcBPqOuXSuLJEYzCnvV8UdADESoo
	rERx8krKFVl2TnTG7PvERUfw1hGKE9r2VDWOUXhaMe+7R55LtnPB7WN0NlFKGGztXqyqNWGLvv/
	pNMP82BxO1azdQZ+cg8vBfuJ0wYZjuUw2R0sjIRMwPbkafxM+2Fk551Y+tEpz70S3NngXPKeN/r
	0PBzrAl9jXR3RGFtxHKP03xIMiQz4kTz1M/RJm8fZ8G53aPreI+7xYYZVHtNmmnETpm/6qhsexH
	7i+xTi2etwvwSQd4sXLM3yEgbPYa/fOOwC6RDQFRf0BfyUMir6ZOEsESNm8e2RwxuSl9nXdIi8b
	cz0GJK85tY7lT5drfiwzp3+i55VwSFb/ei/UEH7EiRExCThYZ6fAMl/nC2Rz4q1PAnSodqZFo3q
	S+RDav+ncuQCVzQuJ+y8w9PKUZL2fL5RSwDgtwKO2SlXgf7E7xUgkES6/2S1xbMVfzTXpQ0Yukv
	pajMGMWKFM2yTt7J1xSpUofyK5VghsLlWrUB2aAtFsSKTVX7AcA+Ho4S6P13yeeWIv2c0xsJYw3
	w0Kz+krwfYTgJ9CQT+g==
X-Received: by 2002:a05:600c:4505:b0:4b7:6a8b:9df2 with SMTP id 5b1f17b1804b1-4bbeb8e0e7dmr252759395e9.25.1796683929022;
        Mon, 07 Dec 2026 14:52:09 -0800 (PST)
Return-Path: <richard.purdie@linuxfoundation.org>
Received: from ?IPv6:2001:8b0:aba:5f3c:44dd:20eb:7d74:4381? ([2001:8b0:aba:5f3c:44dd:20eb:7d74:4381])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc07f60385sm14375895e9.4.2026.12.07.14.52.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 14:52:08 -0800 (PST)
Message-ID: <0538b19692cbcf900df4e83b0ea2eddc6db29bb7.camel@linuxfoundation.org>
Subject: Re: [OE-core] [PATCH] testimage.bbclass: remove stale comment
From: Richard Purdie <richard.purdie@linuxfoundation.org>
To: Antonin Godard <antonin.godard@bootlin.com>, 
	openembedded-core@lists.openembedded.org
Date: Mon, 07 Dec 2026 22:52:07 +0000
In-Reply-To: <DNEOVZGM7VUS.2XVP2B616UXYR@bootlin.com>
References: <20261201141125.390361-1-antonin.godard@bootlin.com>
	 <258ec1fd29f26cd3621bcd32af73030dbadebaed.camel@linuxfoundation.org>
	 <DNEOVZGM7VUS.2XVP2B616UXYR@bootlin.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-10build1 
MIME-Version: 1.0
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 07 Dec 2026 22:52:19 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252223

On Mon, 2026-12-07 at 18:50 +0100, Antonin Godard wrote:
> On Mon Dec 7, 2026 at 4:28 PM CET, Richard Purdie via openembedded-core w=
rote:
> > On Tue, 2026-12-01 at 15:11 +0100, Antonin Godard via openembedded-core
> > wrote:
> > > BBPATH isn't used in this class to find tests - BBLAYERS is iterated
> > > directly in get_runtime_paths().
> > >=20
> > > Signed-off-by: Antonin Godard <antonin.godard@bootlin.com>
> > > ---
> > > =C2=A0meta/classes-recipe/testimage.bbclass | 2 +-
> > > =C2=A01 file changed, 1 insertion(+), 1 deletion(-)
> >=20
> > We should really use BBPATH instead of BBLAYERS, this really needs to
> > be fixed...
>=20
> Why? So if someone looks at this (maybe me), they can include the reason =
in the
> commit message.

In the past, BBPATH was used for some things but not others and didn't
always cover a layer. I suspect this is why BBLAYERS was used. Now,
BBPATH will always cover layers so we can use it.

We're also aiming to make order of BBLAYERS unimportant. The search
path we use to find things therefore should be BBPATH and if that
doesn't work for some reason, I'd like to know about it and understand
why.

So in summary, anything iterating BBLAYERS to search for things
probably shouldn't be.

Cheers,

Richard

