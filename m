Received: from mail-yx1-f48.google.com (mail-yx1-f48.google.com [74.125.224.48])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.14845.1795967846880030567
 for <openembedded-core@lists.openembedded.org>;
 Sun, 29 Nov 2026 07:57:27 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=ot4qYTrV;
 spf=pass (domain: gmail.com, ip: 74.125.224.48, mailfrom: raj.khem@gmail.com)
Received: by mail-yx1-f48.google.com with SMTP id 956f58d0204a3-67db6d4054eso10405103d50.1
        for <openembedded-core@lists.openembedded.org>; Sun, 29 Nov 2026 07:57:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795967846; cv=none;
        d=google.com; s=arc-20260327;
        b=abewO7hIGdrg4DXvSTCwU+UBgqMdpr61c+wRYLstn2sKwBFvE+/ZfUh68qrDrGRozx
         8Kbm6XustlumzQ5StfPvqFluNPie2HLldlk35atW15/H/GNZ7UJeZsbzC2jjVyNRal8x
         YBbhd0WByZy69w8YCY2fgcvEmu4gjRCWhq73WK3SSWN0/TBGdr9K28O4z1zH2J/UDxxH
         e65SKmGbw8EVPh6lPX+wrNdBqZaYtLoWOud3NYaY+vuXiSPPKnwY/netOrwNhYw1acy5
         4PIDdSbshd6rIhOhvngwD7YVgYY2YwHrPlKU+4fWA3C2LkZ0/1/jM49VYr5XALi9z3MN
         /cGQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=UdYDFISNk//1735BFciartuvcg2RcILdF8PHJbh0Ojg=;
        fh=n/jYWVuQ8NLGcE3Bom6SI8sdLTUAM1X3oOAqOCp12/I=;
        b=Ws+DlBQJOXPv3HKwz+ZJJkiQmt2xJKRAE9gRKriAgix6WAK9VnTVgrKx0/HAUuPihe
         tXI+KOwqZ/xqd6E1rtsFjOYMxItoZESJogZyUNaWRxnNKZelY+y/THpKYyVJPTI00cNf
         ajLWMlcfBLS/O1JDndjSgGcbnY1FXTN+YjihIE+cZPRvjyUGwLtDJS9gLi1KVFFB71Ht
         wUFfsidhQ1/EhSSipdXQg9tED1oc/6orz38Oxbz35YwSqYxR0ogHDq0LGrjaKoSpLOOr
         LRgZdkvIKz0KrozBUi4ARYNyRytpNjN7nogVU1PIVWdE/lrvtYa9mzK0AaGZ6OzD/fb5
         FOOg==;
        darn=lists.openembedded.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795967846; x=1796572646; darn=lists.openembedded.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UdYDFISNk//1735BFciartuvcg2RcILdF8PHJbh0Ojg=;
        b=ot4qYTrVYKsURrL1ty+t7+vc4Ii3jVTKMjXsXMbge3bJCD/nPGdZmeqoKFtSHVgHoE
         NTqv7S1BeWciRLuJsFFyXS2Y0+dh/Po4/sh/xJHQd2SZ7EbN/RWTjDmQ631F+VGa/d76
         mBHGIv0a6Tr+D4jG7NFRAJG8NsSs8vi8w5y1RXqpb6Pl6o7MBU0MaA2wlC0vey/oE81D
         SyQ8Yu0a/uT9bwwUMtdhfFW5u+PkJSfrD9sEHIB79GgwwvAdVjvX7dKc6RaSjMlMQfpU
         UqYkud7gH/yvCBSzfAPu/tST3KoqnPN/D51boxWCA0UCiFAw+8AZOXYo5Oe/JH8+KmjV
         nFSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795967846; x=1796572646;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=UdYDFISNk//1735BFciartuvcg2RcILdF8PHJbh0Ojg=;
        b=lP03AcPhkkIao5Z0z202SrG0+CGod1Yfon4OldSpUywd36USSZOzUFcizJ7uplVtaV
         b/ILWcMJZ4dSYF5kGI9+fmcWxgMf8JABmqV+D5pWp0Z5hjORmY2mJtXEnaJqgCJQ9mwn
         hfdpMWkRTbJShY2yAb6zBkm5M+IZ6iM7MfD8Mz8XKr7D08RWY/obTmYHzhAIWgLY0TSR
         x1zhHgqkf8/QGwjVhZc+06hIb+RknxvvSfWsbiF3zeO//7TgTwnmStbTKYwWn5RunNRN
         pcO82eaBS4UN+lwVYKGes5s8FNnwQ1E2HbWW+7z1F6tLllO8xgXh31CnTKboqht/Uh60
         xgpQ==
X-Gm-Message-State: APuU4Z+f00B0rEc7OEsbqFQlwHzo5iyzKOiGHwdO/gblkOyR+FEhWhvs
	EUc0inMKCMf+1Zwlp8qOxh7EK9IA8ISEKRQE2d86+u6AXot8wtKkuG8F6YFnKLdIJdP9h+fSs1/
	cPKKvdpIfkMfMksInsD36EcHfVympJ98=
X-Gm-Gg: AZFdTZczY2YHc32Edq/d9w0gms0w6MgTwb7gAMmmT3D8CH6tPk12qC0Ay2h1QWjdVn9
	Yen7w/5rJFU2ztMio0rcUVm7GIHEo0ODYkoFM4CEi8q7G8UBemLjoHpFD9iHK69Ca7yYVGjT2at
	+AkK/Q9B+UfFVUtVHI0e8IycGXxFPHfmn+PH0x5qFpakWdzaI42EHVcXD3T9vZOfrivv77zxujX
	MJUzu5Zw+M3m55pyFN3uKgDINPqA7/GstgfNNMKexaXevFUeujMdByIr4Zy+m79U6Lq7QjNKUEi
	tu0r6q7rfoBLRdkGp5yLvtidwdMMU2bpITR6Y/HlqDE4Zay59gELM3qHg4+V81zMZAdu1ZAnsqw
	1XYVfC3BA3EeNf+i7utxmHeAj0ahMBPm+W2glgVlDcnX70EY0czH/a0jQdzqjeYQsMjLhTm7tSP
	z8gAzP7Wt2q7T4NoCQOZlqWaiswla6Vf0h2uA2n+FSdvvdwGFkctgPfcrOavNUXQrhdI7c7VrfW
	E31LHmYGB3UiFGPz0jFfoBBdge3hKGpj0ukBOJOemiAXdIjJh0mhiWd1PkrbijEjgQo0G8iEGNk
	V4zt4pvhb2BvGUNxxYIKbC+RTjifoEcPd+1kzjkvV9ShcfFiRqsOMT/V3VjK/FGDKAshXB/UZ8m
	0xkSt456rc0kaQ0jOC30+84k=
X-Received: by 2002:a05:690e:e8e:b0:67d:ab75:a924 with SMTP id
 956f58d0204a3-67df43fbb1cmr12086597d50.45.1795967845869; Sun, 29 Nov 2026
 07:57:25 -0800 (PST)
MIME-Version: 1.0
References: <20261129070552.3072212-1-khem.raj@oss.qualcomm.com> <CANNYZj-qZ4fNpKzY43OXY_Pv0nbnM4TO5-g4-A1yAGFHeEMsOw@mail.gmail.com>
In-Reply-To: <CANNYZj-qZ4fNpKzY43OXY_Pv0nbnM4TO5-g4-A1yAGFHeEMsOw@mail.gmail.com>
From: Khem Raj <raj.khem@gmail.com>
Date: Sun, 29 Nov 2026 07:56:59 -0800
X-Gm-Features: Aa3M54po1S37Z5RRFMdwQGghAskxt5vdIt6LA7I3PRjFmIwPNI0ImTmaWKRhi4Y
Message-ID: <CAMKF1srpsARVKh9VE+X-5ySTz0u7jeBcG=oULDpK8yjFen=VPA@mail.gmail.com>
Subject: Re: [OE-core] [PATCH] python_flit_core: Drop upper bounds on
 flit_core in build requires
To: Alexander Kanavin <alex.kanavin@gmail.com>
Cc: openembedded-core@lists.openembedded.org, 
	Khem Raj <khem.raj@oss.qualcomm.com>
Content-Type: multipart/alternative; boundary="0000000000007b2df506616c595a"
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sun, 29 Nov 2026 15:57:28 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251524

--0000000000007b2df506616c595a
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Nov 29, 2026 at 1:07=E2=80=AFAM Alexander Kanavin <alex.kanavin@gma=
il.com>
wrote:

> On Sun, 29 Nov 2026 at 08:05, Khem Raj via openembedded-core <raj.khem=3D
> gmail.com@lists.openembedded.org> wrote:
>
>> Most projects pin the flit_core build backend below its next major
>> version (flit_core <4 or <5) in pyproject.toml. With flit-core 4.2.0,
>> pyproject-build rejects 35 recipes in oe-core and meta-openembedded,
>> including python3-typing-extensions, python3-docutils, python3-jinja2
>> and python3-click, before flit_core is even called.
>>
>> Remove the upper bound on flit_core from pyproject.toml before
>> configure, so the flit-core we ship satisfies these requirements.
>> Projects that still use the [tool.flit.metadata] table, which
>> flit_core 4 removed, need their own fix.
>>
>> AI-Generated: Uses Claude Code
>
>
> Wait.
>
> flit-core 4.x is a major release with incompatible changes (as listed in
> the next patch), so brute-forcing removal of build time version
> restrictions is asking for trouble. Have you verified that these 35 recip=
es
> do not break at runtime?
>


They built ok and I thought it's a build time dependency mainly, I am
running
ptests too but they do not cover all the recipes it's affecting.


>
> Alex
>

--0000000000007b2df506616c595a
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div dir=3D"ltr"><br></div><br><div class=3D"gmail_quote g=
mail_quote_container"><div dir=3D"ltr" class=3D"gmail_attr">On Sun, Nov 29,=
 2026 at 1:07=E2=80=AFAM Alexander Kanavin &lt;<a href=3D"mailto:alex.kanav=
in@gmail.com">alex.kanavin@gmail.com</a>&gt; wrote:<br></div><blockquote cl=
ass=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid=
 rgb(204,204,204);padding-left:1ex"><div dir=3D"ltr"><div dir=3D"ltr">On Su=
n, 29 Nov 2026 at 08:05, Khem Raj via openembedded-core &lt;raj.khem=3D<a h=
ref=3D"mailto:gmail.com@lists.openembedded.org" target=3D"_blank">gmail.com=
@lists.openembedded.org</a>&gt; wrote:</div><div class=3D"gmail_quote"><blo=
ckquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left=
:1px solid rgb(204,204,204);padding-left:1ex">Most projects pin the flit_co=
re build backend below its next major<br>
version (flit_core &lt;4 or &lt;5) in pyproject.toml. With flit-core 4.2.0,=
<br>
pyproject-build rejects 35 recipes in oe-core and meta-openembedded,<br>
including python3-typing-extensions, python3-docutils, python3-jinja2<br>
and python3-click, before flit_core is even called.<br>
<br>
Remove the upper bound on flit_core from pyproject.toml before<br>
configure, so the flit-core we ship satisfies these requirements.<br>
Projects that still use the [tool.flit.metadata] table, which<br>
flit_core 4 removed, need their own fix.<br>
<br>
AI-Generated: Uses Claude Code</blockquote><div><br></div><div>Wait.=C2=A0<=
/div><div><br></div><div>flit-core 4.x is a major release with incompatible=
 changes (as listed in the next patch), so brute-forcing removal of build t=
ime version restrictions is asking for trouble. Have you verified that thes=
e 35 recipes do not break at runtime?</div></div></div></blockquote><div><b=
r></div><div><br></div><div>They built ok and I thought it&#39;s a build ti=
me dependency mainly, I am running</div><div>ptests too but they do not cov=
er all the recipes it&#39;s affecting.=C2=A0</div><div>=C2=A0</div><blockqu=
ote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px=
 solid rgb(204,204,204);padding-left:1ex"><div dir=3D"ltr"><div class=3D"gm=
ail_quote"><div><br></div><div>Alex</div></div></div>
</blockquote></div></div>

--0000000000007b2df506616c595a--
