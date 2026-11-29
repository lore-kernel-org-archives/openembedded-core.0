Received: from mail-qv1-f47.google.com (mail-qv1-f47.google.com [209.85.219.47])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.15603.1795970747565609889
 for <openembedded-core@lists.openembedded.org>;
 Sun, 29 Nov 2026 08:45:47 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=gapvYbIA;
 spf=pass (domain: gmail.com, ip: 209.85.219.47, mailfrom: alex.kanavin@gmail.com)
Received: by mail-qv1-f47.google.com with SMTP id 6a1803df08f44-91f0274f88cso130745286d6.0
        for <openembedded-core@lists.openembedded.org>; Sun, 29 Nov 2026 08:45:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795970746; cv=none;
        d=google.com; s=arc-20260327;
        b=SlzioRuffa429EcU4UQWXVIlL6GnxybrkbHk/HYa9P7/zDGAg47W/JZ1Nxa7e/r99T
         1jZnyokPW1HNIMDdVQSB9iOmyEFWueNmRErz+k+BJ7hv3iY5dB1KIKGFuicl3BFflJFt
         Vo42LK2hVRiHnaj+miK3G3ffpYaVXKH2ifSfBTx7hB7I/6NJ1p9NYZrSBh1RGiOLMTAX
         wdkA2eGm+LsmdX7GtWnLRKYDncPkRnhBMbavy8G/MhZMFJzbOjWd7CuyBzNqiQziFUn3
         Fpi6Nbr0s9ZTFs7F5krh5Pn6LMesCrv3jAX0tk4mlx3t/jShd3R1fvMUWpuMO+LKqjqg
         7FLw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=G/MHOYJzFCQSGHPVwPEAAHQH9swsYlX0+ChBX9Sx3uo=;
        fh=5WqXRqI6ug1yACSoa6PHrWl4WohnUzPE95rEea745qs=;
        b=h49vwAt8DQy6liTwW3vqBtixjSchatnHHjvGkdvTy1NxQjcR4+fPAqjlK6jSNZ3fss
         VXJNMPTTYNiSbF8UrCCUmYvokj6YKQ1tRBWiKMuwnSEeRT1pbOvR3b0SCYuuDYmgDb8m
         pl1gPxV+Vg7Vgi6tiU/i0RJfhLYifqZdhrpeP4X6LTcGPJSIWUvVcJW5VWkbdKTcPCag
         erABBo5+SHu3qxN3fi2jkny0B5Je9UbAhvMUE57qECFeOf+FlqKQoJ457L2CRitJt3iA
         8mr6PGJm/fEEGQnMJx+0Gm74Pxsm/brm1dej4UYO/V8q2YdpTknT+TCLhwwxYwzgCqFn
         JVXA==;
        darn=lists.openembedded.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795970746; x=1796575546; darn=lists.openembedded.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=G/MHOYJzFCQSGHPVwPEAAHQH9swsYlX0+ChBX9Sx3uo=;
        b=gapvYbIAENchQMeHwPDdesDgfmxBpjo/NnteYv764qB6oeki+MUmhzrCZWWWmrnE8y
         pREzk/PDJdoxP8Y9NzGKNto8cuB7iqhxHU2xXU1uG7zu3Z2l4jlPeVazT0U9R08BsJZ4
         si0jHDNnfHhUsN66CsCWUFk7vsBbSz3jIulU16GUykSVWWc2KfiuLuu621c0waEUQr7J
         jLXj+OQHem9KEWvACyJUTdDPS4rYc/1AMH0+ara8gXvOTnSLHYw0AZSGiLJTEBXK9gzS
         68IlptuSs/tyNnApZloOjbkRSt98hYS4XtmonzEmAKAzVc7xLvEgknmRFUsBICksh259
         WQSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795970746; x=1796575546;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=G/MHOYJzFCQSGHPVwPEAAHQH9swsYlX0+ChBX9Sx3uo=;
        b=H3MXP9Zw/YIUWPQNrF323ht7+UsmtQvP1k80lz5EM72iG/Y644YLAs6IW9cNHz4fss
         w7od/7j+43BCP84MNf4gepKVlL/HemOs+G75nYzLX3ifms+a2KncBSfBUoM9UhmaYsxl
         6dsesN7fUXtriByef9dJsatFphJnsxdcrdDVdAXVZJmQGNE8RRBRuHyzWMuO9biXaTVw
         HlqoE1cYphYgCVHAWL+9S0mM0aenAEiGy+o5bVRTMKGd5jfFfAwl/B6YwsYDu4j2KOAt
         D1JOHS8kuHq+mhBRwIbTYoq8Lw58nv0N/tkW/nXBMr3ngFRe12hBaNDdpEqzEGGNwupk
         BmoQ==
X-Gm-Message-State: APuU4Z/OhxdjdDDix0Z0Noa/XuQ2fxNKqb188Px+y53zMdsOJojNDJUD
	65x527whAk8mkebW14wjUSFRTVrv5YmU2SjJz1cS3R9Qr1QqOSfeQhYbLzx9Vw50fBPYbuLMcCP
	JleexKMACBC6We9lvjNhrkkdI4aqFvIc=
X-Gm-Gg: AZFdTZe7KRXO4iFQ8PgkU0XCCjfACLx3BzZ1NO5hzkV4H1R2fVpPtLwEcUCgNxhrbSO
	dDpf8WVdBisx/CNc+csjNJU0kgSaKrw2z//LLIAyeY3jZrwz519Jw/G1po0WjW2PG9Ey7kBA/FM
	SEVmwtdL7vUZZveOyb2zSw9Jywv4IcUGuQgmzMPdCl0pEUQBYrXbJr3lltU2Ber+O1MVeam1WXp
	2MhowAGnDFThANxbZ3QGnrqrkNBdPEZ/vrXLqVRZGLmqAwDx8nWSdqax6Pqycp8L1pHNe1xsNxH
	KvAr99qlOoN9K1Y2Fg6uPWhVZxe8HDA0Hbq1pinkiEVC50Wg80yCoxwAk/fBJcNPmhvB3QXRTvg
	nd/DjPoDLtp45Sz8EvxEkuDeqtEf8hLIc6pu6xIRuZEmxD2ImzNiC7/IsRiTF1bOIdsR1fwI=
X-Received: by 2002:a05:6214:20a2:b0:921:9186:7a25 with SMTP id
 6a1803df08f44-92191867ac7mr200601526d6.2.1795970746410; Sun, 29 Nov 2026
 08:45:46 -0800 (PST)
MIME-Version: 1.0
References: <20261129070552.3072212-1-khem.raj@oss.qualcomm.com>
 <CANNYZj-qZ4fNpKzY43OXY_Pv0nbnM4TO5-g4-A1yAGFHeEMsOw@mail.gmail.com> <CAMKF1srpsARVKh9VE+X-5ySTz0u7jeBcG=oULDpK8yjFen=VPA@mail.gmail.com>
In-Reply-To: <CAMKF1srpsARVKh9VE+X-5ySTz0u7jeBcG=oULDpK8yjFen=VPA@mail.gmail.com>
From: Alexander Kanavin <alex.kanavin@gmail.com>
Date: Sun, 29 Nov 2026 17:45:35 +0100
X-Gm-Features: Aa3M54rR0r3UuQYpLtM0sUJBecPuZgu0Bj24qNlb4DITic6R5np5tK1hY27eAm8
Message-ID: <CANNYZj88T40VtCacwAGP6_=RoyHhC1E5OV7aQCZaoguZM_h-Kg@mail.gmail.com>
Subject: Re: [OE-core] [PATCH] python_flit_core: Drop upper bounds on
 flit_core in build requires
To: Khem Raj <raj.khem@gmail.com>
Cc: openembedded-core@lists.openembedded.org, 
	Khem Raj <khem.raj@oss.qualcomm.com>
Content-Type: multipart/alternative; boundary="0000000000005deb6406616d0601"
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sun, 29 Nov 2026 16:45:49 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251530

--0000000000005deb6406616d0601
Content-Type: text/plain; charset="UTF-8"

On Sun, 29 Nov 2026 at 16:57, Khem Raj <raj.khem@gmail.com> wrote:

> Wait.
>>
>> flit-core 4.x is a major release with incompatible changes (as listed in
>> the next patch), so brute-forcing removal of build time version
>> restrictions is asking for trouble. Have you verified that these 35 recipes
>> do not break at runtime?
>>
>
>
> They built ok and I thought it's a build time dependency mainly, I am
> running
> ptests too but they do not cover all the recipes it's affecting.
>

Still, the correct way is to fix the upstream code. Yes there's a lot of
it, but we always go the hard way, or wait for upstreams to catch up,
carrying two versions meanwhile if necessary. Maybe you could try to see if
AI can do most of the grunt work?

Alex

--0000000000005deb6406616d0601
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div dir=3D"ltr">On Sun, 29 Nov 2026 at 16:57, Khem Raj &l=
t;<a href=3D"mailto:raj.khem@gmail.com">raj.khem@gmail.com</a>&gt; wrote:</=
div><div class=3D"gmail_quote gmail_quote_container"><blockquote class=3D"g=
mail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204=
,204,204);padding-left:1ex"><div dir=3D"ltr"><div class=3D"gmail_quote"><bl=
ockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-lef=
t:1px solid rgb(204,204,204);padding-left:1ex"><div dir=3D"ltr"><div class=
=3D"gmail_quote"><div>Wait.=C2=A0</div><div><br></div><div>flit-core 4.x is=
 a major release with incompatible changes (as listed in the next patch), s=
o brute-forcing removal of build time version restrictions is asking for tr=
ouble. Have you verified that these 35 recipes do not break at runtime?</di=
v></div></div></blockquote><div><br></div><div><br></div><div>They built ok=
 and I thought it&#39;s a build time dependency mainly, I am running</div><=
div>ptests too but they do not cover all the recipes it&#39;s affecting.=C2=
=A0</div></div></div></blockquote><br></div><div class=3D"gmail_quote gmail=
_quote_container">Still, the correct way is to fix the upstream code. Yes t=
here&#39;s a lot of it, but we always go the hard way, or wait for upstream=
s to catch up, carrying two versions meanwhile if necessary. Maybe you coul=
d try to see if AI can do most of the grunt work?</div><div class=3D"gmail_=
quote gmail_quote_container"><br></div><div class=3D"gmail_quote gmail_quot=
e_container">Alex</div></div>

--0000000000005deb6406616d0601--
