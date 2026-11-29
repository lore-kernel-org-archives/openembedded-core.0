Received: from mail-yx1-f47.google.com (mail-yx1-f47.google.com [74.125.224.47])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.15719.1795971218182178048
 for <openembedded-core@lists.openembedded.org>;
 Sun, 29 Nov 2026 08:53:38 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=yr6xwQ5I;
 spf=pass (domain: gmail.com, ip: 74.125.224.47, mailfrom: raj.khem@gmail.com)
Received: by mail-yx1-f47.google.com with SMTP id 956f58d0204a3-67583c777abso9899409d50.1
        for <openembedded-core@lists.openembedded.org>; Sun, 29 Nov 2026 08:53:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795971217; cv=none;
        d=google.com; s=arc-20260327;
        b=P2ZFC5z/6pqLzuH2uQe8yTWJIesfLGHOR+EQt+d0sKW6pVG48XAT6erO3EXVFAqeDp
         Ryq9zOsKBitAXt4NeJ2wpF9fG7Kna9Ckw7DXEfyMgkSGwy4Q/CSOZrrXx76oat4JaUu1
         OPU9kCMSsVDQF0OqBJw6VdVsktDMunYOoUMpqHxK6guNhE4OZ+Qa2FALi7pt+KjtfLub
         RuCiEwKeXP9lGBcoDB/Pc1mQlXE6YAlI1NVj6o9JdTg4AYCZ2XxLlIRCFohEEcXFAqs4
         85C9f7hlgcwBX37r46cFqpR8NB/umy2AAvpDq+agHwWc/oKRxzA+bli6SCBTdqUt79Y4
         WELg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=CTuARfECBhFpeFT0+dknvoIaTtFshYdTMoiIzCkUAbU=;
        fh=n/jYWVuQ8NLGcE3Bom6SI8sdLTUAM1X3oOAqOCp12/I=;
        b=RdcuEcGhUQrJZp0OelGMyngr7wO1Hpl2xK7Gm8b/Ap95cA4h1A0ljduvSdLSIGLgel
         pvLpzGQlnMTimWGv+BXUNHAHaQRzD3BHuTF56FMoWkvW5l9jcCNqCGbJAL2GrvspIuQx
         Fq9DBzPGmQ4FHhIBijXC36F3BCKpYWNU4dTzNEb7YCGeLAsQEWqy7DBsrWObKDlIZZFV
         4oNfUbdelwVWiWTKztdA6HoiZXWUypdEt49FJiDwUmzSnelMDiY10sdnm2qE5KxjVrcx
         u8GpDutx0rjAkeo2GP0fT6n5D0edpZLGMLhK1ku8flrSY7xitYOQNrPwr+dU2/8i6eCR
         F7KA==;
        darn=lists.openembedded.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795971217; x=1796576017; darn=lists.openembedded.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CTuARfECBhFpeFT0+dknvoIaTtFshYdTMoiIzCkUAbU=;
        b=yr6xwQ5IfPPLAxyM6YFf9ZSyRseu6kg6e/0S73oivaSTHmuBPs1+xxOerHlcnrAJRm
         FeA6HZB6DgHCz4TTheccRUK9Os2gXGIXxAsGxbLdwfAZSCGM7gqsvyki3gScDYYyIXXE
         mXCxT4d2YHcPpgQ6h6kRDMW3l/aD667k21xGBMt42PCBnKPkwkcPAWJluZuQ7S042mii
         oL7VaAfTjqvejZyzUwB0X6tASVClKlpbZP5DN+lOkMM48m9Qx7YaZYp+DM0htHOehKWb
         8/xEktQr15oaNoY3Nf4/AiuYhLorDbs3G/g7ziKCOQNU6XrCvTqbXrCUWRZmEVSTcFYk
         ZjVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795971217; x=1796576017;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=CTuARfECBhFpeFT0+dknvoIaTtFshYdTMoiIzCkUAbU=;
        b=LZ6+LVItRGNKCKSWlMUAVazE7+Gu3TAtJ7UukUwezuKVmnrcvacg23pHGilDXHMl3+
         GuD7sqEbNyJ8UEh19N8/dj8cEwqQxVWny5sUPmDK8zGFc9V0LrGsfuqq0WmquscdARLg
         Ny04EbLZ9ugpUI9HqgaOgiQEQy99G36IyT9ZyifgfroSQbKDaNtnYs2YxRilmOk3UgVx
         XXbUMED3gQ042CKfXEgPNrZSJr997Bfci7mwTGSe/C5JpyDN7/oOQ6/YCqdCknuXuqQQ
         elX6DkgzSfUbDk5kA9JkI+EvrMuXQw07PdEoUNC4kbh20XqU+FtQl+zKCbmq41+g/1Ek
         40Ag==
X-Gm-Message-State: APuU4Z/mOlGHn0oTfm7DOa5WGLWJCpLGZ2xrWPSioVk4P3R3cpyEVr9p
	3Xgp5NwJ8DnKI4IHBbOwYMr+BSizgLja8zd/X7idwMJ06okcuOXYdsbJlW4CrNZaxIvcN4EgMlY
	XhEjD62iBpS+kAGWTemaTSuo19yHBupg=
X-Gm-Gg: AZFdTZdtWaoYIF96HYASKSz/z59JZhjDjUg5ggcGforQcMPVH8ax9ubDGYZO1GO/j6O
	TP3iTq8H6xcfwhE/vLFxsGC8y31LHtyK/ThO8eTPqTwiQy4N+wQkJFJfJmkX6HdPrOYsZr/DJAn
	eG3s5ibSp5dmubL/5RCooY0W9Sl/hPKZnX7572HnP+L7GORWQpQ1lvaUJsXCE+tNxOw2WxLtasW
	YFk5B51GsY+qEMlHljBFsfI+W0zZTUnFe/a9SAgazWIFb1Vw1L0zBakTsGS/St9XoSPGtEUZAMU
	i6s3uXqURDJRGZ2bKbiCt2ESklmWCdqy8tL94AEW+g2ZNmIp1cI/qmsPZaLlWB7QqgYW8TkW6Jl
	i+UbO4oJXTpsGArygjJ8qhxakrMnC89TsKjBtHhedsorULmWEC9KRKNmzHTgw17/vOFVf6HSm0S
	Km6OlqHmPXGVx5lw4p1k3C+gv1UO5VMSHMNFLs61YmoMdJdJqt+WLHZ/l/N9S8RNTfklUSvmrIE
	y/w4NyGCfv9eHBs9JxTEff8mgJ6OAUP2mD9wcV/B2C1ncrLEjc6ieygjHaRHDteKU9NmVlg4U2e
	a1JVvyDyf/FhQDipC9bmdh8lEx4QEVqUxzkcWvMRPasJzdCyQXWyFaz8vg56ifcMYOxHsUoYqA0
	pVOLFkffZlRAOSah4qSlHMCU5jsPVCYzM1xYjZnf1BNHx
X-Received: by 2002:a05:690e:191b:b0:67d:c184:8fa1 with SMTP id
 956f58d0204a3-67dec4fb71amr11807331d50.50.1795971217209; Sun, 29 Nov 2026
 08:53:37 -0800 (PST)
MIME-Version: 1.0
References: <20261129070552.3072212-1-khem.raj@oss.qualcomm.com>
 <CANNYZj-qZ4fNpKzY43OXY_Pv0nbnM4TO5-g4-A1yAGFHeEMsOw@mail.gmail.com>
 <CAMKF1srpsARVKh9VE+X-5ySTz0u7jeBcG=oULDpK8yjFen=VPA@mail.gmail.com> <CANNYZj88T40VtCacwAGP6_=RoyHhC1E5OV7aQCZaoguZM_h-Kg@mail.gmail.com>
In-Reply-To: <CANNYZj88T40VtCacwAGP6_=RoyHhC1E5OV7aQCZaoguZM_h-Kg@mail.gmail.com>
From: Khem Raj <raj.khem@gmail.com>
Date: Sun, 29 Nov 2026 08:53:11 -0800
X-Gm-Features: Aa3M54q_GJXCOjPBHEBNPoaMacplWr9vy8f2uYpRUrrXqbmyHRIxvO1C6AOq5n4
Message-ID: <CAMKF1sqtwd_-4StwgR_Fn+sYNsMq-epJJO7Z9sGYhE2JRKynxA@mail.gmail.com>
Subject: Re: [OE-core] [PATCH] python_flit_core: Drop upper bounds on
 flit_core in build requires
To: Alexander Kanavin <alex.kanavin@gmail.com>
Cc: openembedded-core@lists.openembedded.org, 
	Khem Raj <khem.raj@oss.qualcomm.com>
Content-Type: multipart/alternative; boundary="0000000000006dbd3c06616d22b8"
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sun, 29 Nov 2026 16:53:39 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251531

--0000000000006dbd3c06616d22b8
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Nov 29, 2026 at 8:45=E2=80=AFAM Alexander Kanavin <alex.kanavin@gma=
il.com>
wrote:

> On Sun, 29 Nov 2026 at 16:57, Khem Raj <raj.khem@gmail.com> wrote:
>
>> Wait.
>>>
>>> flit-core 4.x is a major release with incompatible changes (as listed i=
n
>>> the next patch), so brute-forcing removal of build time version
>>> restrictions is asking for trouble. Have you verified that these 35 rec=
ipes
>>> do not break at runtime?
>>>
>>
>>
>> They built ok and I thought it's a build time dependency mainly, I am
>> running
>> ptests too but they do not cover all the recipes it's affecting.
>>
>
> Still, the correct way is to fix the upstream code. Yes there's a lot of
> it, but we always go the hard way, or wait for upstreams to catch up,
> carrying two versions meanwhile if necessary. Maybe you could try to see =
if
> AI can do most of the grunt work?
>

Yes, I think, it will be a better outcome as well.


>
> Alex
>

--0000000000006dbd3c06616d22b8
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div dir=3D"ltr"><br></div><br><div class=3D"gmail_quote g=
mail_quote_container"><div dir=3D"ltr" class=3D"gmail_attr">On Sun, Nov 29,=
 2026 at 8:45=E2=80=AFAM Alexander Kanavin &lt;<a href=3D"mailto:alex.kanav=
in@gmail.com">alex.kanavin@gmail.com</a>&gt; wrote:<br></div><blockquote cl=
ass=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid=
 rgb(204,204,204);padding-left:1ex"><div dir=3D"ltr"><div dir=3D"ltr">On Su=
n, 29 Nov 2026 at 16:57, Khem Raj &lt;<a href=3D"mailto:raj.khem@gmail.com"=
 target=3D"_blank">raj.khem@gmail.com</a>&gt; wrote:</div><div class=3D"gma=
il_quote"><blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8=
ex;border-left:1px solid rgb(204,204,204);padding-left:1ex"><div dir=3D"ltr=
"><div class=3D"gmail_quote"><blockquote class=3D"gmail_quote" style=3D"mar=
gin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);padding-left:1=
ex"><div dir=3D"ltr"><div class=3D"gmail_quote"><div>Wait.=C2=A0</div><div>=
<br></div><div>flit-core 4.x is a major release with incompatible changes (=
as listed in the next patch), so brute-forcing removal of build time versio=
n restrictions is asking for trouble. Have you verified that these 35 recip=
es do not break at runtime?</div></div></div></blockquote><div><br></div><d=
iv><br></div><div>They built ok and I thought it&#39;s a build time depende=
ncy mainly, I am running</div><div>ptests too but they do not cover all the=
 recipes it&#39;s affecting.=C2=A0</div></div></div></blockquote><br></div>=
<div class=3D"gmail_quote">Still, the correct way is to fix the upstream co=
de. Yes there&#39;s a lot of it, but we always go the hard way, or wait for=
 upstreams to catch up, carrying two versions meanwhile if necessary. Maybe=
 you could try to see if AI can do most of the grunt work?</div></div></blo=
ckquote><div><br></div><div>Yes, I think, it will be a better outcome as we=
ll.=C2=A0</div><div>=C2=A0</div><blockquote class=3D"gmail_quote" style=3D"=
margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);padding-lef=
t:1ex"><div dir=3D"ltr"><div class=3D"gmail_quote"><br></div><div class=3D"=
gmail_quote">Alex</div></div>
</blockquote></div></div>

--0000000000006dbd3c06616d22b8--
