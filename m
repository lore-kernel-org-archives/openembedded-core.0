Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.9126.1798027428001293126
 for <openembedded-core@lists.openembedded.org>;
 Wed, 23 Dec 2026 04:03:48 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@linuxfoundation.org header.s=google header.b=ARjx2bax;
 spf=pass (domain: linuxfoundation.org, ip: 209.85.221.44, mailfrom: richard.purdie@linuxfoundation.org)
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4ef23c94113so1436343f8f.1
        for <openembedded-core@lists.openembedded.org>; Wed, 23 Dec 2026 04:03:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1798027426; x=1798632226; darn=lists.openembedded.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:to:from:subject:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=IeEy3rRIwpWaC1cYSACI2D4d1evc+Q8gcuMGQud/6Mo=;
        b=ARjx2baxMNLu9XI6SwLcQ78VWKshQlhmPU+z1MaFXM5W5Pbcws57hBGJOBGg04Dbbh
         FTKlq1/LSkb0VZ9voNaz8Ck7AokIp/CAtquyv5isqOyIOujeVz4TmgNUGgrkupCF+RA/
         3oNbY67Ue7Mvn/u5MzPwX3vgMf1A3rAtgZ8Jo=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798027426; x=1798632226;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IeEy3rRIwpWaC1cYSACI2D4d1evc+Q8gcuMGQud/6Mo=;
        b=fUdcxhw5pts2sdjBraCDxKvtYW2VJ/zvx3CRgEHR9oVsTRmpPFNhstW0Vpb3i3vnVf
         C+dpZ2ZjG/osHVVk9YuPLEF4F3OQfHN2JcMuYbZ4k+fCK7rEob5vWdkNkN49uvLAcSZN
         GfKsad5BkVGCeIfwmlU3FoLTT1bB/hTtFQWvq71iQGegzsBhd5WB2YCQ8oXVILf/rbpx
         5SCg7+VOfzvRXeWYE0aOk23wDsoGHvm0+FsL96Nj4XquezilUEAE1Yw+AAE88VWzv6wr
         h+X3x0Ug9n2WSDmQm4wDfzVRDIj3beMLLXlVala87Ca7UVhrzmIC4pualy+B3sIo/aeG
         Qv7g==
X-Forwarded-Encrypted: i=1; AL+hErH2Xt04FgC5/ajhmJee7Z6IRCCTvpOuiOXUZjz19wGCbTVnJH4IvPhKjIOqDQCwKJqzoOfNTBtnRrchoCdSrugp2w==@lists.openembedded.org
X-Gm-Message-State: AB4q+uF8Y9UwRtIcO+Y0gINYYB+sBfdiS6BtFtS+/N16MBFXp5i7rAF7
	8+qbHqXHymMgwQoi0w9+jvROabB1iBWgrKnLVO7Zhzi2AzSYGxlG4YQGABNaSMac6J4=
X-Gm-Gg: AZFdTZcSPBu2/vv9/RIOsZMJMLal89iYOXfW7LjIzqqYyIsG3eWW9V+KLPwXkzcNcx2
	lzf/XBgN7X3QiBqm0eAAyh8XbcGE+sq04rffeP1uhiIDW47pkCS2Y1eFPkeb/5dnhopwXWQX0cW
	lFEDguwa4mSjr4Yh1YbR96kqJzWUyhfV+SCBv2ZuqlNLbbOlolGc3eh9r8qM1UtQozQbozQ9HUL
	xlfhrL7WjtMexBBMy3eoxof6YaTKgnZEuSmWvnEaD+BGVyADYjPjJjVg/4n4dtHSO6FM2YDZvgf
	yDBKMjHRJvSCFkkBqIST9yUpAWJASwdXKNVStSBaEUvTyZMwd03tVoP4LrlXJdCXP/m1cOTDy/k
	aV6ZIdOv2TscJ47t/XEY3KnveBx5NeSMNgpe8DoYBHaTH0d7UpTDsbv5HllFsIPo4P5RDyZpAJp
	mraJUAHIBry6s0cEtkCNHZgT6X815lGlBG5iXIAiRi/6JWT7FM+rLyMUG5BxQWoAKzEs5tNkZjx
	jNPye5RsEK1dWiz2dR2N5TrQbBJLKHsN4fgFyKM+ZT/VBikvw70096yBM0QAk0CNtzOa3r1pW3n
	MH+8IHGXXJC87ihjy7yyfCbw/cc6jcj/xLaanA1tCu76cu6SNzFQIhta9bwEF32JOErJYqNn1zN
	R275Ey7pjazJHylNqIJCFG9RPQLnAK5+fj4YhBYCqo3zHa8px4FgwnL12hpZX
X-Received: by 2002:a05:6000:18a7:b0:4e3:212b:2031 with SMTP id ffacd0b85a97d-4eff7a226demr14254945f8f.10.1798027426112;
        Wed, 23 Dec 2026 04:03:46 -0800 (PST)
Return-Path: <richard.purdie@linuxfoundation.org>
Received: from ?IPv6:2001:8b0:aba:5f3c:73a1:885c:d4f0:8166? ([2001:8b0:aba:5f3c:73a1:885c:d4f0:8166])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efbba2373fsm23153720f8f.27.2026.12.23.04.03.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:03:45 -0800 (PST)
Message-ID: <68eea216b4b79336f0e7ebce646dba5a6951f076.camel@linuxfoundation.org>
Subject: Re: [OE-core] Adding ssh and other fetcher applications to
 RECIPE_HOSTTOOLS does not work as intended
From: Richard Purdie <richard.purdie@linuxfoundation.org>
To: "Marko, Peter" <Peter.Marko@siemens.com>, "peter.kjellerstedt@axis.com"
	 <peter.kjellerstedt@axis.com>, "OE Core
 (openembedded-core@lists.openembedded.org)"
	 <openembedded-core@lists.openembedded.org>
Date: Wed, 23 Dec 2026 12:03:44 +0000
In-Reply-To: <AS8PR10MB50733B673035A8FBEF42A3DCFD58A@AS8PR10MB5073.EURPRD10.PROD.OUTLOOK.COM>
References: <DB5PR02MB10213FE66B49976A4719C744EEF5C2@DB5PR02MB10213.eurprd02.prod.outlook.com>
	 <dcc9b6e5d826b69e665629440be418ad241b78f9.camel@linuxfoundation.org>
	 <AS8PR10MB50733B673035A8FBEF42A3DCFD58A@AS8PR10MB5073.EURPRD10.PROD.OUTLOOK.COM>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-10build1 
MIME-Version: 1.0
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 23 Dec 2026 12:03:50 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253594

On Tue, 2026-12-22 at 09:34 +0000, Marko, Peter wrote:
> > >=20
> > > The problem is that when bb.fetch.get_hashvalue() is called, the
> > > recipe hosttools directories have not been setup yet.
> >=20
> > I did wonder what kind of corner cases we might hit on this one.
> >=20
> > ssh might be special enough we could put it back into
> > HOSTTOOLS_NONFATAL...
> >=20
> > When we *know* it will be needed, getting proper errors is still
> > good
> > so I'm not sure I regret taking it out and improving things though.
> >=20
> > Cheers,
> >=20
> > Richard
>=20
> I just hit additional problem related to this.
>=20
> We use global "git insteadOf" to convert https to ssh for git access.
> We have 2 good reasons for it - avoiding github/gitlab
> unauthenticated public repo rate limits and handling differences
> between developer and CI git auth for private repos.
>=20
> Since the recipe does not declare ssh protocol, ssh is not added to
> hosttools and do_fetch (or already parsing in case of AUTOREV) fails.
> Adding ssh to HOSTTOOLS works but is sub-optimal because it modifies
> sstate hashes and thus prevents using CDN sstate build acceleration.

I've sent a patch adding it to HOSTTOOLS_NONFATAL. We've documented why
we need it in some corner cases and most people will have it on their
systems anyway. It isn't a significant cause of build determinism
issues.

Cheers,

Richard
