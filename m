Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.4983.1797366825883220087
 for <openembedded-core@lists.openembedded.org>;
 Tue, 15 Dec 2026 12:33:46 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@linuxfoundation.org header.s=google header.b=ZweYdwDu;
 spf=pass (domain: linuxfoundation.org, ip: 209.85.128.53, mailfrom: richard.purdie@linuxfoundation.org)
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bc1c346855so12398935e9.1
        for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 12:33:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1797366824; x=1797971624; darn=lists.openembedded.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=xV4M62UsypRRxr+SvxGnAwoHMjwbc6QQafXuKw8Ah+w=;
        b=ZweYdwDu2ANnbApUu8rZt9dG/7rADnm+pBT1v2yrw2AkxzxOTnZGy3TfuJixADFctm
         tnCFLMzju/nWvl3Gh0g89EHi9Ev/U5y4aZnAitD3z4CMHBgEpSevwPdgwk4tc81H5qZy
         OVZpWtBL+BZzAmwDOkghNhzxds0LHXe60YmC0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797366824; x=1797971624;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xV4M62UsypRRxr+SvxGnAwoHMjwbc6QQafXuKw8Ah+w=;
        b=Vt2Nc4U8+Klf3Hg+Ep2J/GE6t+Fe3uQHIqxRezYFwsYRpKJpH50gPpf+OdyZCi97/+
         69OB1xZWw8VQwxnJbJ33r7nDvv3OPPZIR9dY0XAkSG+D0k1lpbkElHatqkqPTawUMt8Z
         kKlpv98/QIO7O04jmOzf1FxHK88bU9HDOUwna1stx6f8NQcD30NfeVgT/LvfWP3xt84L
         tZJVEpf1luHpGYdycZeVUoCFzSQKbjMkao46jQjd2OvW3eUiO6yNMYz5g/+Jf1mB92LJ
         WDegWGdVUVgNcfrrLt21Y8mU3N6HUTGAlTM91KdT4IVZx8Rn/xF/yzsTS8v7i6Mj34Mt
         mDww==
X-Gm-Message-State: AB4q+uELB9hvgB8CL4h80A3Ymh9/vxjLYQjyDD83QI7P23BjhW0odgnA
	woneXUNXiK5zteH8RnMMt0DVdDTiu8k1G0yAkvCvH2A+tNf6zuuAPR9QgrlkoqNGoQo=
X-Gm-Gg: AZFdTZe4xpObgUMA31AKWr13ZEMhe5zpp7uvOAlCoThAtIHcIJPu6iEnkO4JDwT0Afs
	JAZC2YEpRxZ6Ccy/iTNd4B1yWg8mCGTW24kLsVvxED+l4jnILxN11qhE2wY7+W2KDlh2wZjrEyw
	qE1FMZ0VD2glvoPJYBCvyD+/ljcP38f/cz1ObHU0TlYwFcphskCG2YrDEKpjWpJvSxOPCa5euXZ
	xQvkEQlYToyU194TZZ9n8GGTgRVWXQwBgeipLV3LWOT6bLxBIrsO4Isc57YTIoN37AnL1brnH7M
	ekxaVL034Ft83aNzJJQHdA08g5HJbgtqRP7iDYrWPaM+MuNjlC0/Swvtra7UY6PqA1dvOZpJepL
	+depDMimzXzu0SKYXNElWP5RUNwRFAQd3mDe03Y54SYXkkeCdewsHcbM+WPJQfqQb9J9E159ROF
	GZ/kZkfL3FUjHULfmAz8wCem9CvODEIXq2GGxv7dZSTosFhpIdXZStpUQccuPYRQTETKe9p6tf8
	q5JdPsYc8vCqzM8O/JsRGid5umRTPtIkX8EP43cmQVqgJzf6h2xDdmu2e7GGEmVxOXweWozL1QN
	ejFHNVk/jPG6gE6ywdNwxsS4151HGA0SwcPE8huQAEBiyZ2aS6pUhsHQxkcpm1UT/Q31gwawypM
	HBkTn578ysJHclI9bog==
X-Received: by 2002:a05:600c:5247:b0:4bd:8449:7903 with SMTP id 5b1f17b1804b1-4bd936cbe10mr2629135e9.28.1797366824296;
        Tue, 15 Dec 2026 12:33:44 -0800 (PST)
Return-Path: <richard.purdie@linuxfoundation.org>
Received: from ?IPv6:2001:8b0:aba:5f3c:7b7f:e569:642c:d475? ([2001:8b0:aba:5f3c:7b7f:e569:642c:d475])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bd7ec72sm102732495e9.2.2026.12.15.12.33.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 12:33:43 -0800 (PST)
Message-ID: <fd97fbeb364ed5c53af91a9eaa3d5a03214ad11e.camel@linuxfoundation.org>
Subject: Re: [OE-core] [PATCH] meta-skeleton: add an example selftest
From: Richard Purdie <richard.purdie@linuxfoundation.org>
To: alex.kanavin@gmail.com, antonin.godard@bootlin.com
Cc: openembedded-core@lists.openembedded.org, Thomas Petazzoni
	 <thomas.petazzoni@bootlin.com>
Date: Tue, 15 Dec 2026 20:33:43 +0000
In-Reply-To: <CANNYZj9-QAh8G-MbyNXpC6cVkRK2Hb-q9JHbVYGB6Cp-FWoaxg@mail.gmail.com>
References: <20261215-meta-skeleton-tests-v1-1-230ee883474a@bootlin.com>
	 <CANNYZj9-QAh8G-MbyNXpC6cVkRK2Hb-q9JHbVYGB6Cp-FWoaxg@mail.gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-10build1 
MIME-Version: 1.0
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 20:33:54 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252949

On Tue, 2026-12-15 at 19:16 +0100, Alexander Kanavin via openembedded-
core wrote:
> On Tue, 15 Dec 2026 at 11:47, Antonin Godard via openembedded-core
> <antonin.godard=3Dbootlin.com@lists.openembedded.org> wrote:
> > In meta-skeletin, show how layers can add their own selftests by
> > simply
> > creating the expected directory layout in lib/.
> >=20
>=20
>=20
> I wonder if we should have a selftest for this selftest, e.g. one of
> the tests in=C2=A0meta/lib/oeqa/selftest/cases/bblayers.py that adds meta=
-
> skeleton could run 'oe-selftest -l' and verify that this selftest is
> in the output?
>=20

In theory the test reports we get from release builds will list it as
missing on a regression report if it were not to run and had
previously.

Whether we'd notice that is a different question but that is the
theory. There is a lot of noise at the moment but that is slowly being
worked on and improving.

Cheers,

Richard
