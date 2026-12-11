Received: from mail-qk1-f180.google.com (mail-qk1-f180.google.com [209.85.222.180])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.15186.1797004976871209336
 for <openembedded-core@lists.openembedded.org>;
 Fri, 11 Dec 2026 08:02:57 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=EAPhdME5;
 spf=pass (domain: gmail.com, ip: 209.85.222.180, mailfrom: c137.marques@gmail.com)
Received: by mail-qk1-f180.google.com with SMTP id af79cd13be357-94958650b09so103377285a.1
        for <openembedded-core@lists.openembedded.org>; Fri, 11 Dec 2026 08:02:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797004976; cv=none;
        d=google.com; s=arc-20260327;
        b=WwW4IRU3VGPinGulZs3bUTVYXvGnw4eFYd0jcDU2WF+tJwUKFCES7D6SeqUy4Qsrwj
         c3BMPVNlOjnkowaYGWwX0F9vthb8oK8VPnHUjaNajo+aKAohOOdotR5+YelxeliOp+M/
         ZR4PcTsjrabwzpoVyxl8XRu/w7f9VejcGZYpCabvVW+2j0/Nno+Ap5NjnfuMKO/S0LJS
         BFfcMgPkYdNg9NYky7iNFWyHP8JNTqYNCy5Lcepn9idgtEmHfidX8Hr+mam3rjl8Ugi6
         t+Y9pHMBgtjpSb6JmjphnzqEzKua1LKcOhPBRg5i1mlQmpfDFE9LtK/GfpqKNy2Tr5/7
         d3Cw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=aqWWNIpRgSz99D4HURRKiK/BWUQGxqatCnYAWJsC3iw=;
        fh=O7DIqrWRfDMdA/nUqBBkogzYAiRmkslKe29Gt5cKnx0=;
        b=ctDGxJl4tuiN712+x7ZR1Vd1txn5wY9gAZ1NryNFxDV5w8+RM6i4kg73ElFBXX33TI
         Ta8BZ/nV/vfQl2iiFqRQr62GHZm7mvNUgM/3ELSfDt4fwb9A27+AfVHPBkNZAPZOaibe
         iyaAPlJmWqCNDBcPWxMaME9VZzUNRWk8yUH/0dOeSdbx7FC1Af0mqHAU5Uau3k25Y0C2
         xhr9yKT/MvxwDz0YndyTWJBSUtgqnTNQffaT3vOcKDJdGUmW8BTQF1brHj7e+ADwEC4b
         roKgKLeoxXuZ/FwpLuN+PsRBywTYUBW2787RL70d5S13g8QDrjCI67XOQFd0rTJM+x5+
         Y8NA==;
        darn=lists.openembedded.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797004976; x=1797609776; darn=lists.openembedded.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aqWWNIpRgSz99D4HURRKiK/BWUQGxqatCnYAWJsC3iw=;
        b=EAPhdME5qWWTHXoGcgDssvsvvBEEsiqYCn5Zyn0Y5MJ7/HRr85rkzZ2QcL+dvU/nIg
         Xg9TILqwBtaHqnwfReWttB885/Uwhda8miyyoEUVgepHbzYvfdjRS82hNtuoHYFTItJF
         /TOS04tpD0uOsJEnyRq5GenWH39h+kyucNOxZiEch08PifeTorllIwyGlv7qmPZAKuNn
         WaT2fq6MCb4NSasVxkh+cHhJjbYLwuGQ+07TsuPVczu7+T7ZwXpotD9//6W6Iraun5ro
         2xg6ciaIcnprrDBMPL/V0eBZheNPbIVy/U/zHGa47oPhe5E1Rve5upcRNRor2I+5I7Kq
         vltw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797004976; x=1797609776;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=aqWWNIpRgSz99D4HURRKiK/BWUQGxqatCnYAWJsC3iw=;
        b=PuXTG0nx7v8w+aO3Rt6KF9PBJOYr6dYnxdkAVwH531BiO8OOD5a5TzHoiHZT0WQ1LE
         VzgAabTBluEcKcdJ8W/x07STj+/+YM2KvHSYlVjMR1A/BoWtQwu1pAxrRzpRo1A8vunP
         6C5JSKJW5O9OUx8MDVdLIeiqhI92XocbX9Hv1vWFGMb+hEfRXafqG/cRrhhrYjydP6xQ
         QydScb522Hm28iMOgcJSzjVpinhrrX4D2VehA+LNj1iWFC1GFuW0fxcmJybA65JeoLxs
         XBAZf2Agu3X9ydR+K2OAGAU2nooT4oRKwErpBEYhzBMmU7wbCIrWjtEWjPC93YZ5U10c
         lVww==
X-Gm-Message-State: APuU4Z8L+5C0gj5kcpiz58wo46yMCYekFDnKM7cmjx0/4OWwtUUzhacG
	EGUctGyMiOe5C0EbdVkrpt7/qDSXo4Rq5yIOaMZ62gszbetbCYgStvUF8W9Ag9V8sHSYnWAEXV4
	cjaSFFu9qFOwbaGK5SMWdoqnIbOIbeek=
X-Gm-Gg: AZFdTZfte8aLFz8v+qpWa6oWi+2V5jPKsh31pJOzzzsmTX0Vks6D2WuLcwcYqf5WN9k
	yYqK+OfRtaKSkN/WuCH52MetvBevVamifGeq6SmkCXpLSnQtnRK0fv1h+JEjSQUA1sidVWojm01
	iKduGkwICH43HUCwIzHtn2N3BU8FEQZjLPG4xeQ1duaqsLDHd0vhjthPSsT7r4QyT5IUQDk9vzG
	MRsnjpzqCCnFaVlh3SMQd+hxD35MQvAg1+mU4du5CDIyWKhtPje9Ru9lRF0n3qEQnObtnqZFpIJ
	l0j8hHjYgxgxqkTjG0xMGImyW1tzgRRCG8SYUsI0qprvTOGxU18oydvW0seYz5/J3BD/33n0mNg
	wI6T0xNPJItoJJ3Zfo9yzgBvaWOu+ViEwS5P3f8LBrWJ/ZJoZXbUkKD7LIVeeCZx1uZbZK4XDkU
	SxS0sR8JOhddfaW+ZFdFw=
X-Received: by 2002:a05:620a:414f:b0:93e:c12c:f11e with SMTP id
 af79cd13be357-94ae6f0f5ddmr469438485a.74.1797004975658; Fri, 11 Dec 2026
 08:02:55 -0800 (PST)
MIME-Version: 1.0
References: <20261128005009.4101905-1-c137.marques@gmail.com>
 <20261128005009.4101905-2-c137.marques@gmail.com> <DNHZRAULWUJF.234S0RK07926D@smile.fr>
In-Reply-To: <DNHZRAULWUJF.234S0RK07926D@smile.fr>
From: Alexandre Marques <c137.marques@gmail.com>
Date: Fri, 11 Dec 2026 16:02:18 +0000
X-Gm-Features: Aa3M54oseDVdGqtN_c0q5WFpnwSatYNIevAsrEuEG2SBNfdMeY7QZb9A5XRwaaU
Message-ID: <CAAh2Ah8ziv8pSEr3aTVWmOw5FMQf=HKT9bFTBV9N2G6J4R-jOg@mail.gmail.com>
Subject: Re: [wrynose][PATCH 1/2] spdx30_tasks: include the SDK target
 packages in the SDK SBOM
To: Yoann Congal <yoann.congal@smile.fr>
Cc: openembedded-core@lists.openembedded.org, 
	Prasanth R <ragaprasanth@gmail.com>, Prasanth R <prasanth.r@lineo.co.jp>, 
	Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>, 
	Richard Purdie <richard.purdie@linuxfoundation.org>, 
	Alexandre Marques <alexandre.marques@ctw.bmwgroup.com>
Content-Type: multipart/alternative; boundary="0000000000003bdb3106625dd37f"
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 11 Dec 2026 16:02:59 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252664

--0000000000003bdb3106625dd37f
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Yoann,

Sure thing. Patch 2/2 (a67f44021f, "spdx30_tasks: fix missing SPDX runtime
dependencies") is already in blacksail, so only 1/2 (06452702d0) needs
a blacksail backport. I'll test it and send it as [blacksail][PATCH].

Thanks,
Alexandre

On Fri, Dec 11, 2026 at 2:59=E2=80=AFPM Yoann Congal <yoann.congal@smile.fr=
> wrote:

> On Sat Nov 28, 2026 at 1:50 AM CET, Alexandre Marques wrote:
> > From: Prasanth R <ragaprasanth@gmail.com>
> >
> > The SDK target and host parts both write sdk-rootfs.spdx.json. The host
> > part runs last and overwrites the target one, so the SDK SBOM lists the
> > nativesdk packages but none of the target sysroot packages.
> >
> > Write separate target and host documents, with their own build IDs, and
> > include both in the SDK SBOM.
> >
> > SPDX 2.2 wrote separate host and target SBOMs, so this was lost when
> > the SDK SBOM moved to SPDX 3.0.
> >
> > AI-Generated: Uses Claude
> > Signed-off-by: Prasanth R <prasanth.r@lineo.co.jp>
> > Signed-off-by: Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com=
>
> > Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
> > (cherry picked from commit 06452702d0694c13534555e7097a772641c39f19)
> > Signed-off-by: Alexandre Marques <alexandre.marques@ctw.bmwgroup.com>
> > ---
> >  meta/lib/oe/spdx30_tasks.py | 34 ++++++++++++++++++++++------------
> >  1 file changed, 22 insertions(+), 12 deletions(-)
>
> Hello,
>
> I think the 2 patches of this series should be applied to blacksail as
> well can you send the patches there please?
>
> Thanks!
> --
> Yoann Congal
> Smile ECS
>
>

--0000000000003bdb3106625dd37f
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">Hi Yoann,<br><br>Sure thing. Patch 2/2 (a67f44021f, &quot;=
spdx30_tasks: fix missing SPDX runtime<br>dependencies&quot;) is already in=
 blacksail, so only 1/2 (06452702d0) needs<br>a blacksail backport. I&#39;l=
l test it and send it as [blacksail][PATCH].<br><br>Thanks,<br>Alexandre</d=
iv><br><div class=3D"gmail_quote gmail_quote_container"><div dir=3D"ltr" cl=
ass=3D"gmail_attr">On Fri, Dec 11, 2026 at 2:59=E2=80=AFPM Yoann Congal &lt=
;<a href=3D"mailto:yoann.congal@smile.fr">yoann.congal@smile.fr</a>&gt; wro=
te:<br></div><blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px =
0.8ex;border-left:1px solid rgb(204,204,204);padding-left:1ex">On Sat Nov 2=
8, 2026 at 1:50 AM CET, Alexandre Marques wrote:<br>
&gt; From: Prasanth R &lt;<a href=3D"mailto:ragaprasanth@gmail.com" target=
=3D"_blank">ragaprasanth@gmail.com</a>&gt;<br>
&gt;<br>
&gt; The SDK target and host parts both write sdk-rootfs.spdx.json. The hos=
t<br>
&gt; part runs last and overwrites the target one, so the SDK SBOM lists th=
e<br>
&gt; nativesdk packages but none of the target sysroot packages.<br>
&gt;<br>
&gt; Write separate target and host documents, with their own build IDs, an=
d<br>
&gt; include both in the SDK SBOM.<br>
&gt;<br>
&gt; SPDX 2.2 wrote separate host and target SBOMs, so this was lost when<b=
r>
&gt; the SDK SBOM moved to SPDX 3.0.<br>
&gt;<br>
&gt; AI-Generated: Uses Claude<br>
&gt; Signed-off-by: Prasanth R &lt;<a href=3D"mailto:prasanth.r@lineo.co.jp=
" target=3D"_blank">prasanth.r@lineo.co.jp</a>&gt;<br>
&gt; Signed-off-by: Mathieu Dubois-Briand &lt;<a href=3D"mailto:mathieu.dub=
ois-briand@bootlin.com" target=3D"_blank">mathieu.dubois-briand@bootlin.com=
</a>&gt;<br>
&gt; Signed-off-by: Richard Purdie &lt;<a href=3D"mailto:richard.purdie@lin=
uxfoundation.org" target=3D"_blank">richard.purdie@linuxfoundation.org</a>&=
gt;<br>
&gt; (cherry picked from commit 06452702d0694c13534555e7097a772641c39f19)<b=
r>
&gt; Signed-off-by: Alexandre Marques &lt;<a href=3D"mailto:alexandre.marqu=
es@ctw.bmwgroup.com" target=3D"_blank">alexandre.marques@ctw.bmwgroup.com</=
a>&gt;<br>
&gt; ---<br>
&gt;=C2=A0 meta/lib/oe/spdx30_tasks.py | 34 ++++++++++++++++++++++---------=
---<br>
&gt;=C2=A0 1 file changed, 22 insertions(+), 12 deletions(-)<br>
<br>
Hello,<br>
<br>
I think the 2 patches of this series should be applied to blacksail as<br>
well can you send the patches there please?<br>
<br>
Thanks!<br>
-- <br>
Yoann Congal<br>
Smile ECS<br>
<br>
</blockquote></div>

--0000000000003bdb3106625dd37f--
