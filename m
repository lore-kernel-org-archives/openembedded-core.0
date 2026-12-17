Received: from mail-qv1-f54.google.com (mail-qv1-f54.google.com [209.85.219.54])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.16756.1797499186298780965
 for <openembedded-core@lists.openembedded.org>;
 Thu, 17 Dec 2026 01:19:46 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=TheSPKkF;
 spf=pass (domain: gmail.com, ip: 209.85.219.54, mailfrom: alex.kanavin@gmail.com)
Received: by mail-qv1-f54.google.com with SMTP id 6a1803df08f44-923d573f6cbso3144346d6.3
        for <openembedded-core@lists.openembedded.org>; Thu, 17 Dec 2026 01:19:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797499185; cv=none;
        d=google.com; s=arc-20260327;
        b=U8yYE7t6I6f4Q2ruYCwhWr/bQ9AyyUDJZFTl/aPmibToefU5ljdnKlBXcfBLnE/l1V
         I6KOj1CsTH73sNaQtiESRYNzmwb7W9for/YfYyQeiEV3WXc06rSXwIhpY26vxcxQC//7
         Kopyz+eLx+mm86otvuorOiIQpkpFRJsS1xHHQI/ZF78Hztbr/iG5g6dHxz3GYr/UdypW
         ByxrPfbqDnd5vrLfkxdqtKPCoT5OFQws2MBM3EgNYK8FxNSLOmcBeOdTvRpiWm8lAC+s
         Ync6zXe0JKwdYahT51ReZ4Swg8Vv0Zz6RwR33tXbUueNWOjZZJsvq8iLqwQHTWEcz/ku
         W7AQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=gYeKYZMbJjOBjsd1XZmDcOwA4YCW0erVek21EfvTmrg=;
        fh=rb84+OQe10zKeC3N4sMRX7xZc1qFiP13KRIaNb1RjXU=;
        b=Gbk55qmC4uyEXw5R1bAv5ExbhFXeoN+gOftxC5J6ZqytX+1UxmDOpmV1BD3Esda3Rq
         r/ghPUkoXw27HNOCABYeUO+M4vASHNH/MQe90zHfxXPbAp93TaAgVm5wsO915VcMzDvS
         +rdTbXSqRDaw3TkYIlbu6qj4QqvHZgpy9Ri1ZFQpqPgzzLY3Jb4aP6kraoyXNvu7/BSJ
         OVAgJ+lxFyECK8wwX9mO/Cro+qWZ/CmSHCtxaj9oZhsyO3RXChqvUotgWj9TP8Af4HrS
         pTbsB1RT4EfiU2aSsQ6OgpwL7JYRKo2w3Io30P0QchB6c2RhBAY5kpaXAZglIJoW+hvE
         SQIg==;
        darn=lists.openembedded.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797499185; x=1798103985; darn=lists.openembedded.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gYeKYZMbJjOBjsd1XZmDcOwA4YCW0erVek21EfvTmrg=;
        b=TheSPKkF2kZ0FPnUkKv6dyjPVTYWx8NjeoVOVw2nedpH32sxoa6kVLh1G5FZ3f7b9j
         BmQYuXY10TCMXH17fRVioB6J38upDXe7e7KBujLD6m5DCpfb104o+2dc5taxHRLcp1Va
         K6WuhR4z40bnp+syzFKlv/IJHsLcPsnCaQCHlDJvVdxpoM72QxDKZCI9/aRn+Bc1N+gO
         OQPVOoPoyKjY0tG4C3HZ64/zIqER8YaIduMDGambGV3gitADQcw/fHdlJTYakT8RV/qp
         xocFbR3euu61BPy/mSsVi5PSR3oRb4h0A4pSVMQwVDh6CV5pL3be5DjpSm/GMCvxNj6l
         UJRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797499185; x=1798103985;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=gYeKYZMbJjOBjsd1XZmDcOwA4YCW0erVek21EfvTmrg=;
        b=EXYyY3MMU3qh9CFcUO3o0O08XHVXysu/Z3OJQNnJ2ZHjqd/SwHl6XHNodwbnWv3Hbs
         43GQk4j/mJoNJlXjnB4vIE+0osMz9oWsGcYwz5HWCu+88ffYyzePVmUlu7Jd05buytte
         ZbI8WhSRyQzIC0Id3UxY7N554yqUgX/Cy90gn3eDx8p9uKPzYYQ6qG/ZsOe7z6ieqDtC
         baMEfPAsf0ij+xMHoskhRFgcARzyv4ul3Zj0eQBvI+SBV4XHhHYFVD+msXd7kasErwcN
         AyczRpr6/VU5VAaMDuEqWooV6thq5hVtJMBYwv8U3nlG8sbILHyvVeiDb3fjxoLQ1g0i
         fyYA==
X-Forwarded-Encrypted: i=1; AL+hErHSmCCe5BXAuHhB1Xlezx4Vb6hkdb/6E5s6nr0Egh3+5crdrpHQv+6zY5IlH478cEu+qq+NJLIwbwWQxsAlBbVmEQ==@lists.openembedded.org
X-Gm-Message-State: AB4q+uFQULSmCZP8gJYgj4+ROY4CDZMq8/l0PuwEeINYHeU3GIZXwzsX
	c76LuttemC/X3sDAqr2MpEBl0gST6uw3owu8i+fYnjImq2FnQEBIbJap7fSctAc8mS47WD6u8Wq
	8LKuEVmP2FcyjeG5jtNgXLY9pDongRIE=
X-Gm-Gg: AZFdTZdnPsUtFiYCLNpFGG4ZBd78R121PsyQ8e/ewwLQorgCeGIBCRMYZYdHrQn13pJ
	o45VLyNI+TsgVnOmtGCSgcauoHCfv14ZHW5EWIWgbz4ICOhJXK+ICLWt1AHQtSyurV2LPcS707E
	VTl2FnoL1+GQsN01zGkn4KF8qEclinHJNUogouyjvCaDAHq3pRg3ME/QKMGQR78TqiG1SJBPmLI
	AulS+ve/QtjBJMdyUvSYVjcvnMJwkWdHbsdIlGEYf1XZ8awqLJcG4q/iB69V+nNkM0wmJBdVmqy
	snR7hJxtxkSdJkjQVEpNN1vlX3auP/nAoNuMYPdYJn4MQzTaBCbnFjOCnQpd6Tt34zFpyqhcWTy
	25bUB3WMFtAuEANCGgIt2aT4wZkBsepLtvLYAgFckSr+/P5/3urFIVeoBeLjx/pWDBFO0T4QlQS
	KN2xNYX642auU8/g/T
X-Received: by 2002:a05:6214:20e3:b0:921:7b03:3fa2 with SMTP id
 6a1803df08f44-924534d1f99mr21701586d6.55.1797499185338; Thu, 17 Dec 2026
 01:19:45 -0800 (PST)
MIME-Version: 1.0
References: <l5ogadq4dfkqvvtxvz525rlnaeads4b4tt7vrzdbtaxepmlcop@yqcfrokogupm>
 <CANNYZj_6VETBkaGVH0diMJvXDAO8oe_Bs=gbGApTUHdMUeU8Lg@mail.gmail.com>
 <yfirk6gjymxlwvqdmpvkq6o2ihxwxrw3hthpfi7umqdprb4ywt@2p2ff43veugp>
 <CANNYZj8qgZDqbpA6v9DETZUDX8K9ZbPboxoar-BF8NSuDkjh3w@mail.gmail.com>
 <usvy6eeaehhimagavbpvexhuiokg4hyykmkm6yanvk2fwffhbn@zlie7tx5nanz>
 <CANNYZj8=PBYnfKtp8a07nDsnpyzB3d8ntEnhqfZ++mGtLbNk5g@mail.gmail.com>
 <dqw4qqiofgtorzaczgr6sftiiuzrr5tuid46rmdidna46bntac@l5eawrc3wdrl>
 <CANNYZj_n2S5Nmv1FujpkVVA-j3K87HRBKSpFPQE8skChAEqcNQ@mail.gmail.com>
 <mf3hwd4yin2d3272vvbyzflpc4p6j7jjvb4v5mdvyxfjb54pxb@f54hw7dadcnc>
 <CANNYZj_w93ay8LS_P+P2mse0coMVNbXkQang6ovJ940i=Lx4aQ@mail.gmail.com> <7qcgnf344s33u7hswxfefk3bcnw7en7xx3t5cnhp6zvwcsiult@wivg5bg6ekp7>
In-Reply-To: <7qcgnf344s33u7hswxfefk3bcnw7en7xx3t5cnhp6zvwcsiult@wivg5bg6ekp7>
From: Alexander Kanavin <alex.kanavin@gmail.com>
Date: Thu, 17 Dec 2026 10:19:32 +0100
X-Gm-Features: Aa3M54o4Q59TuEYTxCWx8d3ZAxvThcQ3ywgqryuGj2bim5OnMgQ1NGGoFvdZyus
Message-ID: <CANNYZj8Q59rxiNFH_Xk0gGS2O2P-zCWAaOKeZGW_EuG5fFUdBQ@mail.gmail.com>
Subject: Re: [yocto] [OE-core] [PATCH v5 2/4] classes/cargo-update-recipe-crates:
 support v1 Cargo.lock format
To: Marco Felsch <m.felsch@pengutronix.de>
Cc: peter.kjellerstedt@axis.com, paul@pbarker.dev, 
	antoine.lubineau@tld-robotics.com, yocto@pengutronix.de, 
	openembedded-core@lists.openembedded.org
Content-Type: multipart/alternative; boundary="0000000000006d1f7e0662d0e42f"
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 17 Dec 2026 09:19:49 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253163

--0000000000006d1f7e0662d0e42f
Content-Type: text/plain; charset="UTF-8"

On Thu, 17 Dec 2026 at 00:55, Marco Felsch <m.felsch@pengutronix.de> wrote:

> > I'd still very much like to see those optimization options and numbers.
> Can
> > you show them?
>
> Numbers are:
>  - initramfs size and static linked rsinit (musl): ~90-100KB
>  - initramfs size and static linked rsinit (glibc): ~450-500KB
>  - initramfs size and dynamic linked rsinit (glibc): ~2-3MB
>
> Of course loading time is faster but I have no measurements on my hand
> currently.
>
> Execution time is also not measured because it also depends on the
> kernel to init the block device.
>

Thanks, please include these should you want to add the recipe or class to
core.

The first response to this patch was:

"Is there some archaic software you have to maintain? Is it built with some
equally old yocto release? In other words, what prompted writing this
patch?"

The response to this (fairly broad) question was the hyper-specific "The
cfg-if crate still uses the old syntax. (steps to see the old syntax in the
crate).  Reason for the old syntax might be to be compatible with legacy
Rust.".

Maybe it wasn't fully clear, but yes, I wanted to know the full picture of
what you're working on already at that point. So it is really best to start
from the beginning, and reply with something like "I am working towards
integrating rsinit (link to github) into yocto, I'd like to optimize its
footprint and I ran into the following issue: ...". Don't expect reviewers
to do their own research, or go and read anything else than the patch that
is being responded to. Don't worry about providing too much information,
too many links, or something that you think isn't very relevant. You want
to make me and others your allies, not your opponents, and this is how you
do it.

Cheers,
Alex

--0000000000006d1f7e0662d0e42f
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div dir=3D"ltr"><div class=3D"gmail_quote"><div dir=3D"lt=
r" class=3D"gmail_attr">On Thu, 17 Dec 2026 at 00:55, Marco Felsch &lt;<a h=
ref=3D"mailto:m.felsch@pengutronix.de" target=3D"_blank">m.felsch@pengutron=
ix.de</a>&gt; wrote:<br></div><blockquote class=3D"gmail_quote" style=3D"ma=
rgin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);padding-left:=
1ex">
&gt; I&#39;d still very much like to see those optimization options and num=
bers. Can<br>
&gt; you show them?<br>
<br>
Numbers are:<br>
=C2=A0- initramfs size and static linked rsinit (musl): ~90-100KB<br>
=C2=A0- initramfs size and static linked rsinit (glibc): ~450-500KB<br>
=C2=A0- initramfs size and dynamic linked rsinit (glibc): ~2-3MB<br>
<br>
Of course loading time is faster but I have no measurements on my hand<br>
currently.<br>
<br>
Execution time is also not measured because it also depends on the<br>
kernel to init the block device.<br></blockquote><br></div><div class=3D"gm=
ail_quote">Thanks, please include these should you want to add the recipe o=
r class to core.</div><div class=3D"gmail_quote"><br></div><div class=3D"gm=
ail_quote">The first response to this patch was:</div><div class=3D"gmail_q=
uote"><br></div><div class=3D"gmail_quote">&quot;Is there some archaic soft=
ware you have to maintain? Is it built with some equally old yocto release?=
 In other words, what prompted writing this patch?&quot;</div><div class=3D=
"gmail_quote"><br></div><div class=3D"gmail_quote"><div class=3D"gmail_quot=
e">The response to this (fairly broad) question was the hyper-specific &quo=
t;The cfg-if crate still uses the old syntax. (steps to see the old syntax =
in the crate).=C2=A0
Reason for the old syntax might be to be compatible with legacy Rust.&quot;=
.</div></div><div class=3D"gmail_quote"><br></div><div class=3D"gmail_quote=
">Maybe it wasn&#39;t fully clear, but yes, I wanted to know the full pictu=
re of what you&#39;re working on already at that point. So it is really bes=
t to start from the beginning, and reply with something like &quot;I am wor=
king towards integrating rsinit (link to github) into yocto, I&#39;d like t=
o optimize its footprint and I ran into the following issue: ...&quot;. Don=
&#39;t expect reviewers to do their own research, or go and read anything e=
lse than the patch that is being responded to. Don&#39;t worry about provid=
ing too much information, too many links, or something that you think isn&#=
39;t very relevant. You want to make me and others your allies, not your op=
ponents, and this is how you do it.</div><div class=3D"gmail_quote"><br></d=
iv><div class=3D"gmail_quote">Cheers,</div><div class=3D"gmail_quote">Alex<=
/div></div>
</div>

--0000000000006d1f7e0662d0e42f--
