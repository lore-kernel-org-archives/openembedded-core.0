Received: from mail-yx1-f48.google.com (mail-yx1-f48.google.com [74.125.224.48])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.18447.1797699688935218403
 for <openembedded-core@lists.openembedded.org>;
 Sat, 19 Dec 2026 09:01:29 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=X+wGQNoW;
 spf=pass (domain: gmail.com, ip: 74.125.224.48, mailfrom: raj.khem@gmail.com)
Received: by mail-yx1-f48.google.com with SMTP id 956f58d0204a3-67db763cec7so2483409d50.1
        for <openembedded-core@lists.openembedded.org>; Sat, 19 Dec 2026 09:01:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797699688; cv=none;
        d=google.com; s=arc-20260327;
        b=aSUBP1DfUaudAv+sz/SpEBJsPsNOj2ngHz+zZvCkpMcLFmc/nGU1H6gBPD1/Oww2L+
         dRxRgmofKQF8fd88FHWdvsY02wr+XtK+x7wxzjbuGtZZ/v1RAGhHefkGqWqTebn3S1+k
         m8zibpgEuHRh5lEMIc/H6/G8azFzMV+8NFuBFESvF3/jV1TDbHlhv/KMpmXLqFGXVv/f
         hCymAOYmFIpMWS+16oJu3MfcOaNQjf16NuOlMBlY7TP/4neyoMEzFKdUGj3GNxf/IlTA
         4+7rsdtFDxFhqBIdvL+WkgogQrtmcVchXAd0O4UAJQeVYBZHqibHKepn0eakfA8go/Q+
         KY3w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=LRzLaK5sgQpZy+FiJVbxM7LsaOdOk+44ejzY188p7Fs=;
        fh=/Gub2EJLiPuVz14pNegtsf2hICdI65VjlGkqvby2YMk=;
        b=ZX01OrEuSRvZVnl7unogRAlgBo6SGEmvQOhZPvETq0LsOBVa3Srary8/6drgXigwjb
         u/MrJjGQ2EGFJwjWfRXoV7QvC2jNDAD3smTDj7uymxB0BakD3iwinI96r8vIKBD8emJR
         aL7/gEvPya8U8Sjw0+WkXE2HI+mqPkbgHu62jhJbfTzAVUU93xtlD5/Et3O5xUhstuYe
         x8YvmWUtm/Kd/AE8gMhmbiBkOSFn3edH5m0jRwDpQM1C7ycqiVl7UL9Eg0tErQNGcjYS
         Mgftw2hsLCU9A2GSc62fe4K7v+LSbaFEn/7bknPv2nYNxfBH9mVd9zehrrwlT+Fq6z6r
         J6gQ==;
        darn=lists.openembedded.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797699688; x=1798304488; darn=lists.openembedded.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LRzLaK5sgQpZy+FiJVbxM7LsaOdOk+44ejzY188p7Fs=;
        b=X+wGQNoWbP2xnMNFqHk4Laj9UtxNL06hcmYSWKYMHMY0IYdDpbuA/xni31oD6nhckn
         4UoSYgZpYr3OmFydnu+ksfz3aOL7yBVFVAGGEof3IA39BqI+06HY8vPGgsENChF3/6xu
         eXGadTyLC/R+lgvI5yLi7QxyN4DjDHm25cZodXJNRLaBt9TfpsoBVvGE/wTORGsZE5yo
         eLAYp8kMeoG2ndv+uhlcFZAROyLtr0leWHweFG3Pe8zvbRu3c+FcMT9wPk88NQZ+xJL+
         H1a3ro+PBOHF9YIpDibe80qSiqTf6vdTkSMuMpzC0rww+uYikwgoXeZyHhzwrimJ7pmI
         QGcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797699688; x=1798304488;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=LRzLaK5sgQpZy+FiJVbxM7LsaOdOk+44ejzY188p7Fs=;
        b=RJIj8YEk7dNZw06bwKzK0WM6+igYAubGWHfiRGst5EFAtr7sS9X1W7Iv3tFqWhar8M
         IeFA3GnS2pX29fDRlnfi8y2D1y3MZdpotXvI9BLIz0r6eeUhMiPNqS/RZLGKf8f8g5Sp
         yy2j7zUmEYm6mcFJJ31T+K9DZxG0JfQFlaT5zJQF5jVMHUbnw+wPaPBYhNouGSPwZUnh
         gregcZcGMZ4qK/zROyiVPAl//AewqSPPTNtHfaXkxPt6jEtn8fCtweKpeX4wlozm92I1
         nGQniFeCBNujXE+WPbp6zgdqm3kG1Gsdv2EI9zSQMHExaM9uaorJ8vTE3laCMdERg/zF
         Q7OA==
X-Forwarded-Encrypted: i=1; AL+hErFGLvG94z3esMM+asC61tOKjnS0kPIx34KrVIgLtk11I9u9B5M+P1tT4rIc9MllUyhpJBDiFVd6KAXtiAqFYbnf0g==@lists.openembedded.org
X-Gm-Message-State: AB4q+uF/RA2UZDLQD5MzOUS5PkqdZL4i6iPXD9TAjPaaQIl5ilzpAbbI
	NWy657dipo84GarPvYJORlP/ZuqV6FqwIx5JM3GeAzMMIwS6VmUKyUMmvU8Hwkw47Nu4A+sMDge
	+Q9Cu9rzKVlww6UNj4/jRMqMcBly01Is=
X-Gm-Gg: AZFdTZfdTzw4uMWMIqWd4GkPoo1+JdLQZ+TJ/4tlCahqR/xczY0XUh7F1LBiQ3t+tQa
	2Bm4VIfCvm/+WSxA/SfyMiQ3UNDo8J/Jl10kkgMROw9b6Jvi9xXRJd1ybGnhhBwxBHc3iGO05Lh
	DpIGF3TRFirCuY9pYHLJ+EpWHsMl1hNs8zfFGu18DH604Bo/tC3Svbrmd+DdPYl81U3jk2lzm1s
	pXDFvvFP5gpTwX08BWbVXhAD3Hos/g/SnQB4iw0R64MfTyVQmiF45Cs/i6BCbPESj2Or9kGcfgp
	H47CafglfiORPR0r6AC+ttrne00Joi5ai4s3PxYB7Uoz4jOSSJ7LjZMyY61gPOiGoAnBizzLmr1
	2adMPJgB+ZCll4qU6RxWQHjrmg99eM4BVYmsFB04Tg7uZzdDLih8M8zbxG7dUk7ChMc0guDoDPl
	6SpifAwQ2ZQWJpZH1Q6U6qwXG+a1Ssblz672uaVX/ZYMhpX7ZJGDP9C6IkWntyP4PzQMYe1Tsrh
	S45IMH90A6jm+v3wXZneSc+PSsozSI7gTivF4rAsoDDC6msGwH843BWEH8QmPfWHUREeAxSnGFm
	8wThqLqjkGoEtFioSrHHwR+WydD2M1hIUeOlQ3aRzUULVGyI2AjaWHH4wR7d3QYSb5WLI9AoX+b
	P7j1NfuL4CDoZui7a/rsP4sCirw7Ek1CjtG4bAo6AaiPu
X-Received: by 2002:a05:690e:4399:b0:680:47e1:3257 with SMTP id
 956f58d0204a3-681d9f577d8mr320666d50.143.1797699688108; Sat, 19 Dec 2026
 09:01:28 -0800 (PST)
MIME-Version: 1.0
References: <20261217095511.909837-1-nylon.chen@sifive.com>
 <ayPS_8ssrqPQLAio@nuoska> <CAHh=Yk-WSCvbBz0eu0Oczk0ZaSSpZTGqymtjbXwdWvNXuxTEXQ@mail.gmail.com>
 <18F24B6A6F4E5ADB.1106168@lists.openembedded.org> <ayTwFRw-eMmllIkv@nuoska>
 <CAPoiz9zGeWkZHrHZ1Bn5=kESymGa9NYMwgeEknQJr1BxxcGuOw@mail.gmail.com> <4300c5e54f42ef4320712af55661e2e74485af06.camel@linuxfoundation.org>
In-Reply-To: <4300c5e54f42ef4320712af55661e2e74485af06.camel@linuxfoundation.org>
From: Khem Raj <raj.khem@gmail.com>
Date: Sat, 19 Dec 2026 09:01:16 -0800
X-Gm-Features: Aa3M54pJ9uJ17lY1uPMtXw5vMM91ErRc1RybrrcrF8rvmPhD4uFGj2aoR7W80Vg
Message-ID: <CAMKF1spdqhw49rdTSfiDxZppR1i-PCnnnxQMZi+73weravRFGQ@mail.gmail.com>
Subject: Re: [meta-arm] [OE-core] [RFC PATCH 0/4] Move generic OP-TEE recipes
 from meta-arm to oe-core
To: Richard Purdie <richard.purdie@linuxfoundation.org>
Cc: Jon Mason <jdmason@kudzu.us>, Mikko Rapeli <mikko.rapeli@linaro.org>, 
	Nylon Chen <nylon.chen@sifive.com>, 
	Patches and discussions about the oe-core layer <openembedded-core@lists.openembedded.org>, 
	Thomas Perrot <thomas.perrot@bootlin.com>, Ross Burton <ross.burton@arm.com>, 
	Jose Quaresma <quaresma.jose@gmail.com>, meta-arm@lists.yoctoproject.org, 
	peter.lin@sifive.com, zong.li@sifive.com, greentime.hu@sifive.com, 
	michelangelo.desimone@sifive.com
Content-Type: multipart/alternative; boundary="0000000000005296190662ff9340"
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sat, 19 Dec 2026 17:01:37 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253380

--0000000000005296190662ff9340
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Maybe we can also explore turning qemuriscv64 to use optee flow by default
as an alternative

On Fri, Dec 18, 2026, 7:19=E2=80=AFAM Richard Purdie <
richard.purdie@linuxfoundation.org> wrote:

> On Fri, 2026-12-18 at 08:50 -0500, Jon Mason via meta-arm wrote:
> > On Fri, Dec 18, 2026 at 3:34=E2=80=AFAM Mikko Rapeli via openembedded-c=
ore
> > <mikko.rapeli=3Dlinaro.org@lists.openembedded.org> wrote:
> > >
> > > Hi,
> > >
> > > On Fri, Dec 18, 2026 at 10:21:57AM +0200, Mikko Rapeli via
> openembedded-core wrote:
> > > > On Fri, Dec 18, 2026 at 10:19:47AM +0800, Nylon Chen wrote:
> > > > > Hi Mikko,
> > > > > Thanks for the detailed suggestions. I agree these are valuable,
> and I
> > > > > would like to keep them out of the current series so that v2 revi=
ew
> > > > > can stay focused on the restructuring Jose asked for.
> > > > > My proposal is to handle them as follow-up series after v2 lands:
> > > > >
> > > > > - Series A: porting the oeqa runtime wrapper for optee-test, plus=
 a
> > > > > selftest that builds the same configuration as qemuarm64-securebo=
ot
> > > > > and runs optee-test via oeqa on qemuarm64 (with other architectur=
es
> > > > > able to follow the same pattern).
> > > > >
> > > > > - Series B: the optee-ftpm recipe and its matching oeqa runtime
> test.
> > > > > Would this work for you? I would also appreciate the meta-arm
> > > > > maintainers' view on the maintenance burden of this build and tes=
t
> > > > > setup, as it will help shape Series A and B.
> > > >
> > > > Sure, these are ok for me. But I have gotten the impression that
> > > > recipes can only be added to oe-core if they are covered by active
> > > > build configurations with tests. I guess Richard decides on this.
> > > > Maybe this could also be codified in oe-core README.md.
> > > >
> > > > Options are to include OP-TEE in default build configs for qemu
> machines,
> > > > maybe not such a good idea, or to separate the config and tests int=
o
> a selftest,
> > > > though usually these are for bbclasses. Maybe this is an exception
> since the recipe
> > > > and its tests span from boot firmware to kernel and userspace and
> all of these need
> > > > to work together.
> > >
> > > Or another idea could be to provide qemuarm64-secureboot type machine
> configuration
> > > with OP-TEE in meta-yocto with tests to match the full stack.
> > >
> > > For genericarm64 machine in meta-yocto, we have already enabled OP-TE=
E
> and RPMB support in
> > > linux-yocto kernel config but the oe-core/meta-yocto builds and image=
s
> are missing
> > > optee-client and optee-test and the oeqa runtime tests to verify the
> stack. And major
> > > limitation is that genericarm64 does not build the boot firmware. Tha=
t
> is supposed to
> > > be on HW already, possibly with OP-TEE. And sadly OP-TEE tests are
> very specific
> > > the exact version version of OP-TEE in firmware so it's hard to get
> tests passing
> > > on different versions of OP-TEE in firmware of various boards.
> >
> > Even worse, no one is actively running them as a part of CI because
> > they take anywhere from 30 mins to 2 hours, depending on the (virtual)
> > platform.
> >
> > Putting qemuarm64-secureboot in meta-yocto (or really anywhere outside
> > of meta-arm) is going to be painful because that will require
> > including meta-arm for Trusted Firmware A, and I think this would be a
> > deal breaker for RP (but I'll let him say that).  Really, anything Arm
> > is going to need tf-a.
>
> I'd be reluctant to have meta-yocto require meta-arm, that seems more
> of a clear sign some pieces should be in core.
>
> > Would the AB be free to do occasional runs of optee tests if it were
> added?
>
> 30 mins of tests is probably ok, we have other ptests which probably take
> longer?
>
> Cheers,
>
> Richard
>

--0000000000005296190662ff9340
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">Maybe we can also explore turning qemuriscv64 to use opte=
e flow by default as an alternative=C2=A0</div><br><div class=3D"gmail_quot=
e gmail_quote_container"><div dir=3D"ltr" class=3D"gmail_attr">On Fri, Dec =
18, 2026, 7:19=E2=80=AFAM Richard Purdie &lt;<a href=3D"mailto:richard.purd=
ie@linuxfoundation.org">richard.purdie@linuxfoundation.org</a>&gt; wrote:<b=
r></div><blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex=
;border-left:1px solid rgb(204,204,204);padding-left:1ex">On Fri, 2026-12-1=
8 at 08:50 -0500, Jon Mason via meta-arm wrote:<br>
&gt; On Fri, Dec 18, 2026 at 3:34=E2=80=AFAM Mikko Rapeli via openembedded-=
core<br>
&gt; &lt;mikko.rapeli=3D<a href=3D"mailto:linaro.org@lists.openembedded.org=
" target=3D"_blank" rel=3D"noreferrer">linaro.org@lists.openembedded.org</a=
>&gt; wrote:<br>
&gt; &gt; <br>
&gt; &gt; Hi,<br>
&gt; &gt; <br>
&gt; &gt; On Fri, Dec 18, 2026 at 10:21:57AM +0200, Mikko Rapeli via openem=
bedded-core wrote:<br>
&gt; &gt; &gt; On Fri, Dec 18, 2026 at 10:19:47AM +0800, Nylon Chen wrote:<=
br>
&gt; &gt; &gt; &gt; Hi Mikko,<br>
&gt; &gt; &gt; &gt; Thanks for the detailed suggestions. I agree these are =
valuable, and I<br>
&gt; &gt; &gt; &gt; would like to keep them out of the current series so th=
at v2 review<br>
&gt; &gt; &gt; &gt; can stay focused on the restructuring Jose asked for.<b=
r>
&gt; &gt; &gt; &gt; My proposal is to handle them as follow-up series after=
 v2 lands:<br>
&gt; &gt; &gt; &gt; <br>
&gt; &gt; &gt; &gt; - Series A: porting the oeqa runtime wrapper for optee-=
test, plus a<br>
&gt; &gt; &gt; &gt; selftest that builds the same configuration as qemuarm6=
4-secureboot<br>
&gt; &gt; &gt; &gt; and runs optee-test via oeqa on qemuarm64 (with other a=
rchitectures<br>
&gt; &gt; &gt; &gt; able to follow the same pattern).<br>
&gt; &gt; &gt; &gt; <br>
&gt; &gt; &gt; &gt; - Series B: the optee-ftpm recipe and its matching oeqa=
 runtime test.<br>
&gt; &gt; &gt; &gt; Would this work for you? I would also appreciate the me=
ta-arm<br>
&gt; &gt; &gt; &gt; maintainers&#39; view on the maintenance burden of this=
 build and test<br>
&gt; &gt; &gt; &gt; setup, as it will help shape Series A and B.<br>
&gt; &gt; &gt; <br>
&gt; &gt; &gt; Sure, these are ok for me. But I have gotten the impression =
that<br>
&gt; &gt; &gt; recipes can only be added to oe-core if they are covered by =
active<br>
&gt; &gt; &gt; build configurations with tests. I guess Richard decides on =
this.<br>
&gt; &gt; &gt; Maybe this could also be codified in oe-core README.md.<br>
&gt; &gt; &gt; <br>
&gt; &gt; &gt; Options are to include OP-TEE in default build configs for q=
emu machines,<br>
&gt; &gt; &gt; maybe not such a good idea, or to separate the config and te=
sts into a selftest,<br>
&gt; &gt; &gt; though usually these are for bbclasses. Maybe this is an exc=
eption since the recipe<br>
&gt; &gt; &gt; and its tests span from boot firmware to kernel and userspac=
e and all of these need<br>
&gt; &gt; &gt; to work together.<br>
&gt; &gt; <br>
&gt; &gt; Or another idea could be to provide qemuarm64-secureboot type mac=
hine configuration<br>
&gt; &gt; with OP-TEE in meta-yocto with tests to match the full stack.<br>
&gt; &gt; <br>
&gt; &gt; For genericarm64 machine in meta-yocto, we have already enabled O=
P-TEE and RPMB support in<br>
&gt; &gt; linux-yocto kernel config but the oe-core/meta-yocto builds and i=
mages are missing<br>
&gt; &gt; optee-client and optee-test and the oeqa runtime tests to verify =
the stack. And major<br>
&gt; &gt; limitation is that genericarm64 does not build the boot firmware.=
 That is supposed to<br>
&gt; &gt; be on HW already, possibly with OP-TEE. And sadly OP-TEE tests ar=
e very specific<br>
&gt; &gt; the exact version version of OP-TEE in firmware so it&#39;s hard =
to get tests passing<br>
&gt; &gt; on different versions of OP-TEE in firmware of various boards.<br=
>
&gt; <br>
&gt; Even worse, no one is actively running them as a part of CI because<br=
>
&gt; they take anywhere from 30 mins to 2 hours, depending on the (virtual)=
<br>
&gt; platform.<br>
&gt; <br>
&gt; Putting qemuarm64-secureboot in meta-yocto (or really anywhere outside=
<br>
&gt; of meta-arm) is going to be painful because that will require<br>
&gt; including meta-arm for Trusted Firmware A, and I think this would be a=
<br>
&gt; deal breaker for RP (but I&#39;ll let him say that).=C2=A0 Really, any=
thing Arm<br>
&gt; is going to need tf-a.<br>
<br>
I&#39;d be reluctant to have meta-yocto require meta-arm, that seems more<b=
r>
of a clear sign some pieces should be in core.<br>
<br>
&gt; Would the AB be free to do occasional runs of optee tests if it were a=
dded?<br>
<br>
30 mins of tests is probably ok, we have other ptests which probably take l=
onger?<br>
<br>
Cheers,<br>
<br>
Richard<br>
</blockquote></div>

--0000000000005296190662ff9340--
