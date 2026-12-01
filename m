Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.17435.1796147447866558939
 for <openembedded-core@lists.openembedded.org>;
 Tue, 01 Dec 2026 09:50:48 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@linuxfoundation.org header.s=google header.b=bDbopagg;
 spf=pass (domain: linuxfoundation.org, ip: 209.85.128.53, mailfrom: richard.purdie@linuxfoundation.org)
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4a2d6d01ecbso64255105e9.0
        for <openembedded-core@lists.openembedded.org>; Tue, 01 Dec 2026 09:50:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1796147446; x=1796752246; darn=lists.openembedded.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=o3ZUmPD5ripxj4x1VMZ0DS/J3u7dqWDPD67snuc7p6c=;
        b=bDbopaggMDOEwJYfD2bx/y/QA7fL6LI4u6Zbw99JnzYGdzeC1OY6HExN2r2C+z9pwz
         Q9dSIhjC7mnTdl934W/2Xn7xCe678HeQRmneO280MID2TJvMrmqFZlEdvul9KyEKPFo4
         UfdS0yVRLH2m4AHkqGU28ziBC3G5749bH3E9c=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796147446; x=1796752246;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=o3ZUmPD5ripxj4x1VMZ0DS/J3u7dqWDPD67snuc7p6c=;
        b=vhhLmLJtHZb4jcFncBc4JeNf05zsHDfxknfkH8UBYKIwvQlzrtME4hrSGNEigolKXa
         SiYxltAJmMOqyd5A4nULpksA7mT6bxIH96s15k0qTSRZLtGCt9Erfn/ViFuK5DMXtKij
         gCg7I70elzE1t54qexcaW6bqTT8M+kFogUSGo7RjHYeBZFPA5MdrTZxpfoNgBHhExzrQ
         NXQrBTshn5kxZqYX0WxBJuUe0smhCD2GD51IZ/piTqCT/27E05k5e5sF/g2UC0xNkETl
         usCvGhbXwyIH9l/a4nFxOFh8aTOvtwRMxrJJLa5TadJDiyVEmiGfMOQiHCJaoAjM86Iu
         p+4g==
X-Gm-Message-State: APuU4Z/R6hFRtF4NltZLCJ5pRzjS1gUPBLlZhetQz4BDxwCTQCOASI6y
	Cn7mTHCGxHz2UDII3SHP1xVbdAJzMhEaEzglUAXT5GqwmT2MtaXNocKsrCVv3/Emkuk=
X-Gm-Gg: AZFdTZfPWQTNq63P1tv5Kc4AQvwUZkl0FvcKnzZlbeYwZDFnMup5gYS+h8mZ5/HiOmj
	cq3AB7HV+lZqCxPfWdegV1YqV1h5/wmPNmbEnl1BvJfnYkgKYbB37CRmHwyU0Vt4NNctbM3tYdI
	723cO+2WWATAJrn8m+dolb22I3Jis3q20tiSadmOldFeaOvM7Jq00SiiXE6gIyuMcV0hVz8S3AO
	u7Z6zODDMelG6kcc4FV0hWI4YR9vAL33Eoz0caEDsZX1fMHfI035xgvs5S81FJh7nNIsVkT1J4G
	nmbLtRrjAE6gMpdKT9cGEcLZMN1alJzwQ+hCt5S36yY40YnAmq+HARkoa2yy1nARmYd5uSwm6G4
	DJxl7XjKR/01858eX6jwfLZYH4kRVW4yS4gJL4o0Q9xkJuvHUYnlupLubxsltWuv75kCuYkwwib
	oKuuXqKQyjdXhohCG4lkJIR5dU9FS1xUXT9/6MpZw5et1r08tsDR7gmstBD8ZupmEuetGyG5i3Q
	pUejVxS6ODYqHigBcFLl7up7DfJzV6Ns8HOLhkPT+cIDnY8I7w2vKOWdvDfsLAZT3h+SGwftFrp
	76r/0mCxq+e7TCFS06oB92Aqr9SxBlKaq5P3HCgmhNGaqgDmI4n4MYU4ExFdrZpJq69xhZNvBqL
	/H6x+b+bQYF1DFgoUpw==
X-Received: by 2002:a05:600c:638f:b0:4aa:2339:a375 with SMTP id 5b1f17b1804b1-4bb8880607cmr730745965e9.13.1796147445895;
        Tue, 01 Dec 2026 09:50:45 -0800 (PST)
Return-Path: <richard.purdie@linuxfoundation.org>
Received: from ?IPv6:2001:8b0:aba:5f3c:e574:34e4:fd6e:86f3? ([2001:8b0:aba:5f3c:e574:34e4:fd6e:86f3])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb8538b09bsm1885683695e9.4.2026.12.01.09.50.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 09:50:45 -0800 (PST)
Message-ID: <9ee86b3af78ab7d9c01b13b74c4b8dd072772717.camel@linuxfoundation.org>
Subject: Re: [OE-core] [PATCH] bitbake.conf: Allow fragments after the
 distro is included
From: Richard Purdie <richard.purdie@linuxfoundation.org>
To: Alexander Kanavin <alex.kanavin@gmail.com>
Cc: openembedded-core@lists.openembedded.org, Peter Kjellerstedt
	 <peter.kjellerstedt@axis.com>, Paul Barker <paul@pbarker.dev>, Mark Hatle
	 <mark.hatle@kernel.crashing.org>
Date: Tue, 01 Dec 2026 17:50:44 +0000
In-Reply-To: <CANNYZj8THGrfRd9_LL9z5Uaf5kdh3PUDnCDi4MKozcLVpaw5uA@mail.gmail.com>
References: <18ED3010F6D991D4.2226965@lists.openembedded.org>
	 <3b335d1229c242094d84dba9bb955c0f3a37608c.camel@linuxfoundation.org>
	 <CANNYZj8THGrfRd9_LL9z5Uaf5kdh3PUDnCDi4MKozcLVpaw5uA@mail.gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-10build1 
MIME-Version: 1.0
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 01 Dec 2026 17:50:55 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251767

On Tue, 2026-12-01 at 18:26 +0100, Alexander Kanavin wrote:
> On Tue, 1 Dec 2026 at 18:08, Richard Purdie via openembedded-core
> <richard.purdie=3Dlinuxfoundation.org@lists.openembedded.org> wrote:
> > I'm torn on this change.
> >=20
> > I've sent updated patches to bitbake so that for the purposes of
> > the
> > layer fragment recommendation check, it doesn't matter if you
> > "require
> > <some-fragment>.conf" or set it to use a fragment.
> >=20
> > This means if a distro wants to select a fragment, it can just
> > "include" or "require" that conf file.
> >=20
> > Is that enough that we should now just skip this patch?
>=20
> There are caveats I can think of.=C2=A0
>=20
> 'require fragment' means that it's not anymore possible to look at
> OE_FRAGMENTS (or other variable set via addfragments) to tell that
> something is enabled.
> Fragments also have non-specific summary/description assignments,
> which would step on each other if directly included?

Those are valid concerns. Perhaps we should:

Have a "enabled fragments" equivalent to BBINCLUDED

Add an "enable-fragment" directive so that conf can specifically set
one?

Cheers,

Richard

