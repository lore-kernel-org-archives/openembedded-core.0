Received: from mail-lf1-f42.google.com (mail-lf1-f42.google.com [209.85.167.42])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.18714.1795982873566614444
 for <openembedded-core@lists.openembedded.org>;
 Sun, 29 Nov 2026 12:07:53 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=idKNMFp3;
 spf=pass (domain: gmail.com, ip: 209.85.167.42, mailfrom: ticotimo@gmail.com)
Received: by mail-lf1-f42.google.com with SMTP id 2adb3069b0e04-5c148d4dbfbso8025746e87.3
        for <openembedded-core@lists.openembedded.org>; Sun, 29 Nov 2026 12:07:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795982871; cv=none;
        d=google.com; s=arc-20260327;
        b=B8Uqyms8UN/A9jiHVV2nay2mtbfoZgHL+W1I4rp4TlE4FB6StrKoRHMxcUkMoSXPxv
         jsQxtfJuI7WzzEoadV4iNcMQaXgjK8MhvHF7zO376CNSMSNlwpnqbT5Vvv/qH8moqgky
         J7sf3vnttOVmQDV/Mc44WG3rBOYb+5QBnYPgesFevPxiC+YneJwml48aiz2x/FFAhkRo
         FStzc7WhJUh4QHMGZbczpHPP6GBnYRovu0YuvuVv0x/lxGJn7FgCmgcfarT8FmvmyoCD
         NmudJtTOcXOIYmsGe+DHwH4hIpw3xkH+vRYCDAAKx4Y+uNfubTXUOgUHevKhsTuNWgWF
         5wwg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=DFCx9rUIJKHupxgwtvCftxevpelcAjqkXlskP7OafnE=;
        fh=/20gkeHi/tMNmh/Y/w48S8+kELOBJMp+iH/e5iNb8No=;
        b=mAK+hF2K3joS/4vInWqehG8IdyPMt+ONtu/rtjR7IKjM5sOyvYgK/Iawvc2BhldFmN
         KeUnEUJkgGpfGwaUbMXr5NWvtmOPixYmaJoIu4oPquaRyD3FZjt5D4w/75JM8vx22SB5
         a2EmNAS/rw0/XtUVhdwFcYcqcd8Zt5Y/2xJbBQvwFZvKQI68dM81rq4/k8ZomzIqxrIh
         +VPEquRizCfDb77ioLkuPUvRXVNNU6gTp4uo1a0A0pB69y20Rfruy8/E5P3mcXYJdhSX
         ZNuRBRZan389Hb+a1WZHIr6x9h3tMSBidsddmaPWhwSWUWqZ5BEsxB25cEU8PmdRWjE9
         Qfgw==;
        darn=lists.openembedded.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795982871; x=1796587671; darn=lists.openembedded.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DFCx9rUIJKHupxgwtvCftxevpelcAjqkXlskP7OafnE=;
        b=idKNMFp34LzOHdKSAd9AgH+WUH2lkYHrlg41EJlQ5PSu5w5d4mwa4EmfKa0iy+wh1+
         CFlOFGmOAn/eEmUtBr0/d718Tm+fkp3Vpp+hJ+DCvebhLrketUhDUmVTPnj+QgfWcNGm
         uVcWTEq0FNzjms+YMo1jXAzi6DD5H4c0T6QLW1eemofj7+P5qxF+H4GdPD5qnA6ndImv
         cZuKVhP3oaK8VPk4gnwwvMdEGUIRSb6gjvCsUAOppoF1MKKRnq42OX3WWB/PZIHhcy+0
         juFlmvc14lJFYW1RcurWTH1Zu8EX12PAdADzWwBu4epbBk5BLk4YZEkxfT3r0OiB/VoE
         y/3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795982871; x=1796587671;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=DFCx9rUIJKHupxgwtvCftxevpelcAjqkXlskP7OafnE=;
        b=i3FYVE1+HtAoU1SeVHUdUscfHwepMWD2xjR3K5U5Wpaavyxy9XVMlhoLMu6/2KU88/
         I38etisyVm1cZg3c2QtSFBp+HptZNUzem4Sa6FXC7fsv3CI1+ZTtZXbAuZzaAVjiyGb7
         i8ebtPQn2rzdxSGUSvhul8jyqxjAMswoGL37lGuhfRrT4kJ2z937OSEpJtCa/l1MrQ6u
         yP7BrjYDEiiOhUY0u5nPzN7lfS7mBfBwIwD8811w7Mvu4zh3seA7qeXS3Y7og6t/xqkT
         cdk6wkyRBuJJ9ICyL/4c4fpPOK8CHFaXEsW2hKQlrKD/6L/5Ne0t1SaAY9a04Ld66R6B
         b92w==
X-Forwarded-Encrypted: i=1; AL+hErHqMPvO3Z28rFjDQSxCGQzOIt/WLLbv7chNTG3goMhfpSheumSdqqI0exHHgcU3hlSsjnf7Cph3cDWpUSJqiIhZKw==@lists.openembedded.org
X-Gm-Message-State: APuU4Z+we5+vvuhuEUCQQrz5k1RMof7o4i137rYAizUkHvj9tbJ4MaGg
	SgaZEtyAJTMMgmqkTXv/zPixSOmWXQyCRE4rhWZuZymptbYbo/pl0DSaHPXvOx7ESFCeKB5Yn7x
	Fo6+X0+rmmwySPSYwSE+W8//YlAPfk7a3rpOHurA=
X-Gm-Gg: AZFdTZd6vqBsijnAAllebDDaL4DkbkgGCkLjbQF1cXnfaSbGbpGObEVTHxxDvG81wpz
	nAovvN2+ZAj/W0JijG94i1xwVCJImr2Oozetx1zvzQdWOS4lWxR+rn16ZgwZ03GqsPi6XC+9oOp
	/TcmfGK4Zo3ZIUIFB4UmMHf8LE2gQpTi1rBcfMJXJygN2YvassHIRC3kBiktz4hLPVOLrHbTOab
	FCODPayGtVECYsTyzntmQvEhoopPHaH5CdmPZO87EAvGGbe/1LoOdMsYILoI1a2OPy2lzWdSQqP
	uhiVSpB5N+9pvrw2uqysmrVwbqLIU6ICq08ZkUHavL+/1uQ/lAvbXWQCTMPF+eTt8DIS3e0D3Ci
	HIbP4tgUWfGN5DIVrJlNQjf/TwLdVE280+nf7
X-Received: by 2002:a05:6512:85ca:20b0:5c1:5970:ae1f with SMTP id
 2adb3069b0e04-5c1bc863452mr6720412e87.63.1795982871014; Sun, 29 Nov 2026
 12:07:51 -0800 (PST)
MIME-Version: 1.0
References: <20261129070552.3072212-1-khem.raj@oss.qualcomm.com>
 <CANNYZj-qZ4fNpKzY43OXY_Pv0nbnM4TO5-g4-A1yAGFHeEMsOw@mail.gmail.com>
 <CAMKF1srpsARVKh9VE+X-5ySTz0u7jeBcG=oULDpK8yjFen=VPA@mail.gmail.com>
 <CANNYZj88T40VtCacwAGP6_=RoyHhC1E5OV7aQCZaoguZM_h-Kg@mail.gmail.com> <CAMKF1sqtwd_-4StwgR_Fn+sYNsMq-epJJO7Z9sGYhE2JRKynxA@mail.gmail.com>
In-Reply-To: <CAMKF1sqtwd_-4StwgR_Fn+sYNsMq-epJJO7Z9sGYhE2JRKynxA@mail.gmail.com>
From: Tim Orling <ticotimo@gmail.com>
Date: Sun, 29 Nov 2026 12:07:38 -0800
X-Gm-Features: Aa3M54qFud2ZNMyVBO-sbF5-uXP3oe5H0kR4HmUCDVjDXoLPuGGpyElh9vMIi80
Message-ID: <CANx9H-DTBBmfYrQqEb4Ua50z6eo6HrwUf2SExNz+NE6scAKhQw@mail.gmail.com>
Subject: Re: [OE-core] [PATCH] python_flit_core: Drop upper bounds on
 flit_core in build requires
To: raj.khem@gmail.com
Cc: Alexander Kanavin <alex.kanavin@gmail.com>, openembedded-core@lists.openembedded.org, 
	Khem Raj <khem.raj@oss.qualcomm.com>
Content-Type: multipart/alternative; boundary="0000000000000cb46006616fd9e0"
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sun, 29 Nov 2026 20:08:04 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251547

--0000000000000cb46006616fd9e0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Nov 29, 2026 at 8:53=E2=80=AFAM Khem Raj via openembedded-core <raj=
.khem=3D
gmail.com@lists.openembedded.org> wrote:

>
>
> On Sun, Nov 29, 2026 at 8:45=E2=80=AFAM Alexander Kanavin <alex.kanavin@g=
mail.com>
> wrote:
>
>> On Sun, 29 Nov 2026 at 16:57, Khem Raj <raj.khem@gmail.com> wrote:
>>
>>> Wait.
>>>>
>>>> flit-core 4.x is a major release with incompatible changes (as listed
>>>> in the next patch), so brute-forcing removal of build time version
>>>> restrictions is asking for trouble. Have you verified that these 35 re=
cipes
>>>> do not break at runtime?
>>>>
>>>
>>>
>>> They built ok and I thought it's a build time dependency mainly, I am
>>> running
>>> ptests too but they do not cover all the recipes it's affecting.
>>>
>>
>> Still, the correct way is to fix the upstream code. Yes there's a lot of
>> it, but we always go the hard way, or wait for upstreams to catch up,
>> carrying two versions meanwhile if necessary. Maybe you could try to see=
 if
>> AI can do most of the grunt work?
>>
>
> Yes, I think, it will be a better outcome as well.
>

I had already gone this route a month ago, but held back because I was on
the
fence about sending patches upstream so they aren't "all Pending". The two
series have been built and ptests have been run where supported [1][2].

[1]
https://lore.kernel.org/openembedded-core/20261129192114.12997-1-tim.orling=
@konsulko.com/T/#t
[2]
https://lore.kernel.org/openembedded-devel/20261129192919.14731-1-tim.orlin=
g@konsulko.com/T/#t



>
>
>>
>> Alex
>>
>
> -=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-
> Links: You receive all messages sent to this group.
> View/Reply Online (#251531):
> https://lists.openembedded.org/g/openembedded-core/message/251531
> Mute This Topic: https://lists.openembedded.org/mt/122496350/924729
> Group Owner: openembedded-core+owner@lists.openembedded.org
> Unsubscribe: https://lists.openembedded.org/g/openembedded-core/unsub [
> ticotimo@gmail.com]
> -=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-
>
>

--0000000000000cb46006616fd9e0
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div dir=3D"ltr"><br></div><br><div class=3D"gmail_quote g=
mail_quote_container"><div dir=3D"ltr" class=3D"gmail_attr">On Sun, Nov 29,=
 2026 at 8:53=E2=80=AFAM Khem Raj via openembedded-core &lt;raj.khem=3D<a h=
ref=3D"mailto:gmail.com@lists.openembedded.org">gmail.com@lists.openembedde=
d.org</a>&gt; wrote:<br></div><blockquote class=3D"gmail_quote" style=3D"ma=
rgin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);padding-left:=
1ex"><div dir=3D"ltr"><div dir=3D"ltr"><br></div><br><div class=3D"gmail_qu=
ote"><div dir=3D"ltr" class=3D"gmail_attr">On Sun, Nov 29, 2026 at 8:45=E2=
=80=AFAM Alexander Kanavin &lt;<a href=3D"mailto:alex.kanavin@gmail.com" ta=
rget=3D"_blank">alex.kanavin@gmail.com</a>&gt; wrote:<br></div><blockquote =
class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px sol=
id rgb(204,204,204);padding-left:1ex"><div dir=3D"ltr"><div dir=3D"ltr">On =
Sun, 29 Nov 2026 at 16:57, Khem Raj &lt;<a href=3D"mailto:raj.khem@gmail.co=
m" target=3D"_blank">raj.khem@gmail.com</a>&gt; wrote:</div><div class=3D"g=
mail_quote"><blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0=
.8ex;border-left:1px solid rgb(204,204,204);padding-left:1ex"><div dir=3D"l=
tr"><div class=3D"gmail_quote"><blockquote class=3D"gmail_quote" style=3D"m=
argin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);padding-left=
:1ex"><div dir=3D"ltr"><div class=3D"gmail_quote"><div>Wait.=C2=A0</div><di=
v><br></div><div>flit-core 4.x is a major release with incompatible changes=
 (as listed in the next patch), so brute-forcing removal of build time vers=
ion restrictions is asking for trouble. Have you verified that these 35 rec=
ipes do not break at runtime?</div></div></div></blockquote><div><br></div>=
<div><br></div><div>They built ok and I thought it&#39;s a build time depen=
dency mainly, I am running</div><div>ptests too but they do not cover all t=
he recipes it&#39;s affecting.=C2=A0</div></div></div></blockquote><br></di=
v><div class=3D"gmail_quote">Still, the correct way is to fix the upstream =
code. Yes there&#39;s a lot of it, but we always go the hard way, or wait f=
or upstreams to catch up, carrying two versions meanwhile if necessary. May=
be you could try to see if AI can do most of the grunt work?</div></div></b=
lockquote><div><br></div><div>Yes, I think, it will be a better outcome as =
well.</div></div></div></blockquote><div><br></div><div>I had already gone =
this route a month ago, but held back because I was on the</div><div>fence =
about sending patches upstream so they aren&#39;t &quot;all Pending&quot;. =
The two</div><div>series have been built and ptests=C2=A0have been run wher=
e supported [1][2].</div><div><br></div><div>[1]=C2=A0<a href=3D"https://lo=
re.kernel.org/openembedded-core/20261129192114.12997-1-tim.orling@konsulko.=
com/T/#t">https://lore.kernel.org/openembedded-core/20261129192114.12997-1-=
tim.orling@konsulko.com/T/#t</a></div><div>[2]=C2=A0<a href=3D"https://lore=
.kernel.org/openembedded-devel/20261129192919.14731-1-tim.orling@konsulko.c=
om/T/#t">https://lore.kernel.org/openembedded-devel/20261129192919.14731-1-=
tim.orling@konsulko.com/T/#t</a>=C2=A0<br>=C2=A0</div><blockquote class=3D"=
gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(20=
4,204,204);padding-left:1ex"><div dir=3D"ltr"><div class=3D"gmail_quote"><d=
iv>=C2=A0</div><blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0p=
x 0.8ex;border-left:1px solid rgb(204,204,204);padding-left:1ex"><div dir=
=3D"ltr"><div class=3D"gmail_quote"><br></div><div class=3D"gmail_quote">Al=
ex</div></div>
</blockquote></div></div>
<br>
-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-<br>
Links: You receive all messages sent to this group.<br>
View/Reply Online (#251531): <a href=3D"https://lists.openembedded.org/g/op=
enembedded-core/message/251531" rel=3D"noreferrer" target=3D"_blank">https:=
//lists.openembedded.org/g/openembedded-core/message/251531</a><br>
Mute This Topic: <a href=3D"https://lists.openembedded.org/mt/122496350/924=
729" rel=3D"noreferrer" target=3D"_blank">https://lists.openembedded.org/mt=
/122496350/924729</a><br>
Group Owner: <a href=3D"mailto:openembedded-core%2Bowner@lists.openembedded=
.org" target=3D"_blank">openembedded-core+owner@lists.openembedded.org</a><=
br>
Unsubscribe: <a href=3D"https://lists.openembedded.org/g/openembedded-core/=
unsub" rel=3D"noreferrer" target=3D"_blank">https://lists.openembedded.org/=
g/openembedded-core/unsub</a> [<a href=3D"mailto:ticotimo@gmail.com" target=
=3D"_blank">ticotimo@gmail.com</a>]<br>
-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-<br>
<br>
</blockquote></div></div>

--0000000000000cb46006616fd9e0--
