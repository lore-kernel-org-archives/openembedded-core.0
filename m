Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.17313.1797501575666040973
 for <openembedded-core@lists.openembedded.org>;
 Thu, 17 Dec 2026 01:59:36 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@linuxfoundation.org header.s=google header.b=YqBRFqpJ;
 spf=pass (domain: linuxfoundation.org, ip: 209.85.128.51, mailfrom: richard.purdie@linuxfoundation.org)
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4a1fbd52ab6so4463215e9.0
        for <openembedded-core@lists.openembedded.org>; Thu, 17 Dec 2026 01:59:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1797501574; x=1798106374; darn=lists.openembedded.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:to:from:subject:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Vm72iE1ImKaLIa68KgSj1F7n5YFY29aT9KnGp3BcfEg=;
        b=YqBRFqpJleeXrBIsT0JkKl2JymIdvEFYqgUilzEeYGfqfxqyhf7I8/ydbhk+yPrQzh
         GNIS7qI++E8tQYnKDhcBEGrNAb5Bo1Gm6lMuawWRNnkm2su3jR2utnoI8cVtmnTsmbQk
         NVDScnDQvTdpiDVVx+awQTdm4M4Iy0pk740AU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797501574; x=1798106374;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Vm72iE1ImKaLIa68KgSj1F7n5YFY29aT9KnGp3BcfEg=;
        b=lB9VtZdRPmh7QqTFTqUw8LcDqrW+ReDlGWoIO3M45UE+cbJkeyiDEoJSN5aO01R0fs
         pGfM4YpNcvLc+o/vMymFOD2fh2BCLJE8e4iDDfEy3RCGbVF7eM01rQWuNjnZ7wQb2Goo
         W87nId7ayiRHrkNXmrkUPhgxh4akoIZH4Wl9NFyBGh6i07SeH0x8WzxceckuXBzi40wD
         3eAAJ3b/GWaEEH2tkH76Uj2hW2/vmjYW0g45jPe1Qy9nLY+qcIqOpDjdguAEqFVkNnIU
         g80nQNhAfZC4reH+39lBCADJtS24H+PB4V1ABDjOS+8/02CCfH0JQ41TlI9eWivzOJxL
         US4A==
X-Forwarded-Encrypted: i=1; AL+hErHCNlcMMUbAHixvy+AqfSFElK+Ka+cGlWPbNFFB9zLESM0Qpbtj2FUpA/2qT7hcOTQxL/IQ+GMQr3t+tYmBed2TZA==@lists.openembedded.org
X-Gm-Message-State: AB4q+uG6HaTMM88/a9NCu3HynLTGEWpnZxO5STZR/9F8j05+uPkLeYTD
	5/V9kDV6G1kDxp79VfCtNJWGlObq+fdTuNq9i+NG9JN2xbBsFh7vaH4XwA7FyeKFbLQ=
X-Gm-Gg: AZFdTZdoj9XVuAqCo6LLpY39lIW84WRcvfokPkH7S6zDOot/Dzw8I/0/os4guG7kGQg
	5MvzWByXu8J+Z8RlXO+Sm3L0EjftlmGAPs/CSN2TntG660YORl1TnRs5Ucd8q/cAWpFI4Hme1fM
	43tDk8AEz3tVAuVTwGlEobHVJV0Z28QdaHIbHJXoY/IkorniW/7AuOZXnWcSMGPFiRiGHW9n0T0
	7ujaiKGNi8neWhMqyOIe1/6SBx7WjCJILbThXm2Bbv1egZjTo31kTawfHPFauWJuyIND7ALiFL/
	JIbG3zkwefJuZvrzBUs2iQTe5F94DOvx3al7v5EQ+VugWZRTl1p7LywxEwl1tM/N0Gatz/srugG
	5hBS9PvfUh0zgcMMTMDpWoAYRn7vx49j/NmVhw3C0tFYUftVHIV72TVbt9WT3PS+hky63IxnsnS
	C4TAtPDUhpcJpjTLm9qFSCn/1AFBAT2v+654VQuM+F/nrNJMGoDkA56hf/4k+FQXQohE0bGleGU
	QM4z8Iq7t7EEG/GvUFdflcukGaqKazu3iK9cpgZL47w9/EEfPKemSe2gv4aVYwTYoc7vkMdOUop
	hrnCutRl24RtGhXc2nBkReXVPeTBD1Jcr4XR1zVi4rLZAYbgltRXvzhgjUY58yNnSFW9won9FO9
	Cci++laDlze5ub96pGGyMcN71ttUBSA6DcBPo/2TgWZgy/2x4gcfW
X-Received: by 2002:a05:600c:3146:b0:4bd:8ecf:55b1 with SMTP id 5b1f17b1804b1-4bd9e0c02f9mr26579605e9.24.1797501573908;
        Thu, 17 Dec 2026 01:59:33 -0800 (PST)
Return-Path: <richard.purdie@linuxfoundation.org>
Received: from ?IPv6:2001:8b0:aba:5f3c:b9ee:f:cd3c:50fc? ([2001:8b0:aba:5f3c:b9ee:f:cd3c:50fc])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd93490ebdsm82199465e9.3.2026.12.17.01.59.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 01:59:33 -0800 (PST)
Message-ID: <d044297b8e32694f583361ec79fe962775400bd2.camel@linuxfoundation.org>
Subject: Re: [OE-core] [PATCH] multilib.bbclass: Check COMPATIBLE_HOST and
 abort early
From: Richard Purdie <richard.purdie@linuxfoundation.org>
To: Mark Hatle <mark.hatle@amd.com>, openembedded-core@lists.openembedded.org
Date: Thu, 17 Dec 2026 09:59:32 +0000
In-Reply-To: <ccc8cf68-b17e-4746-a5d0-f01e88f4448c@amd.com>
References: <20261115221401.758706-1-mark.hatle@amd.com>
	 <8687a48070cf58d4302c21743a06da8328d67cc9.camel@linuxfoundation.org>
	 <ccc8cf68-b17e-4746-a5d0-f01e88f4448c@amd.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-10build1 
MIME-Version: 1.0
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 17 Dec 2026 09:59:40 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253172

On Wed, 2026-12-16 at 13:29 -0600, Mark Hatle wrote:
>=20
>=20
> On 12/16/26 12:01 PM, Richard Purdie wrote:
> > On Sun, 2026-11-15 at 15:14 -0700, Mark Hatle via openembedded-core wro=
te:
> > > The change duplicates the base.bbclass COMPATIBLE_HOST check in the
> > > multilib.bbclass, after doing a basic expansion to quickly exit if
> > > there is no reason to expand this recipe into a multilib.
> > >=20
> > > For a baremetal SDK toolchain, there is a configuration that contains
> > > 54 multilibs.=C2=A0 This causes a pathalogical case of multilib expan=
sion.
> > >=20
> > > To attempt to prevent unnecessary multlib expansion, the baremetal
> > > distribution sets:
> > >=20
> > > =C2=A0=C2=A0 COMPATOS =3D ""
> > > =C2=A0=C2=A0 # Set the regex for target recipes only, follow TARGET_O=
S default
> > > =C2=A0=C2=A0 COMPATOS:class-target =3D ".*-linux${LIBCEXTENSION}${ABI=
EXTENSION}"
> > > =C2=A0=C2=A0 COMPATIBLE_HOST ?=3D "${COMPATOS}"
> > >=20
> > > Parse time still was taking almost 18 minutes.=C2=A0 It was determine=
d that
> > > the system was still expanding most recipes and then deciding the
> > > multilib was not useful in that environment.
> > >=20
> > > With the change, we now detect the COMPATIBLE_HOST sooner in the
> > > multilib expansion and raise an exception if it should not be expande=
d.
> > >=20
> > > This lowers the parse time down to about 90 seconds for the same
> > > configuration.
> > >=20
> > > AI-Generated: Uses GitHub Copilot
> > > Signed-off-by: Mark Hatle <mark.hatle@amd.com>
> > > ---
> > > The Clause via Copilot helped me determine this case.=C2=A0 In my bar=
emetal
> > > SDK for microblaze, I have a configuration with 54 multilibs defined.
> > > This takes an exteremly long time (18 minutes or so) to parse before
> > > any building begins.=C2=A0 With this change, it drops down to about 9=
0s.
> > >=20
> > > I've looked at this change, and I understand clearly what it's doing
> > > and why, but I'm not really sure if it's right.=C2=A0 Also I'm not su=
re
> > > if there may be additional checks that should also be done at this
> > > point to help reduce the number of multilibs being processed when it
> > > is not necessary.=C2=A0 (i.e. SKIP_RECIPE or other reasons.)
> >=20
> > I had a look at this and the patch isn't ideal in its current form. I
> > really don't like the duplicate data store and override change in
> > particular.
> >=20
> > Looking at the code, DEFAULTTUNE is actually set at the end of the
> > function you're changing, so perhaps if you move this check to later in
> > the function, you can actually drop that entirely? I can't see that
> > causing much of a performance impact compared to your version it is is
> > *much* more maintainable.
> >=20
> > Can you try than and see if it still gives the performance boost you're
> > seeing?
>=20
> Reran this (on wrynose, but last I checked this path was still the same c=
ode)
>=20
> Parse as submitted in on of my configurations was 1m40s. (smaller then th=
e truely pathological one in the comment above, but still a lot of multilib=
s.)
>=20
> Moving the code to the end of the function the parse time is now 6m34s.=
=C2=A0 Moving the code around a bunch to try to clearly identify what is ha=
ppening, the comment from the LLM was good:
>=20
> ... expanding ALL_MULTILIB_PACKAGE_ARCHS ....
>=20
> If the check happens prior to:
>=20
> =C2=A0=C2=A0=C2=A0=C2=A0 # Expand this since this won't work correctly on=
ce we set a multilib into place
> =C2=A0=C2=A0=C2=A0=C2=A0 d.setVar("ALL_MULTILIB_PACKAGE_ARCHS", d.getVar(=
"ALL_MULTILIB_PACKAGE_ARCHS"))
>=20
> it's "fast".=C2=A0 If it happens after this, we get the longer time.=C2=
=A0 Expanding it further, the cause is:
>=20
> ALL_MULTILIB_PACKAGE_ARCHS =3D "${@all_multilib_tune_values(d, 'PACKAGE_A=
RCHS')}"
>=20
> ./meta/classes-global/utils.bbclass:
>=20
> all_multilib_tune_values will iterate over 'MULTILIB_VARIANTS', creating =
a localdata store (get_multilib_datastore -- oe.utils.get_multilib_datastor=
e(variant, d)) for each on and returning the value in a list.
>=20
> def get_multilib_datastore(variant, d):
> =C2=A0=C2=A0=C2=A0=C2=A0 localdata =3D bb.data.createCopy(d)
> =C2=A0=C2=A0=C2=A0=C2=A0 if variant:
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 overrides =3D localdata.=
getVar("OVERRIDES", False) + ":virtclass-multilib-" + variant
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 localdata.setVar("OVERRI=
DES", overrides)
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 localdata.setVar("MLPREF=
IX", variant + "-")
> =C2=A0=C2=A0=C2=A0=C2=A0 else:
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 origdefault =3D localdat=
a.getVar("DEFAULTTUNE_MULTILIB_ORIGINAL")
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 if origdefault:
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 =
localdata.setVar("DEFAULTTUNE", origdefault)
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 overrides =3D localdata.=
getVar("OVERRIDES", False).split(":")
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 overrides =3D ":".join([=
x for x in overrides if not x.startswith("virtclass-multilib-")])
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 localdata.setVar("OVERRI=
DES", overrides)
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 localdata.setVar("MLPREF=
IX", "")
> =C2=A0=C2=A0=C2=A0=C2=A0 return localdata
>=20
> So it's this that takes a long time, it means that for each multilib, we =
have to expand each multilib in a copy.. so in this 6+m test case, I have 2=
9 multilibs (including the base).=C2=A0 So 28 expansions of 29 items so at =
least 812 extract createCopy operations which is probably a big part of thi=
s slow down.
>=20
> (to be clear, I don't like the way this patch is implemented either, but =
I didn't find a better solution at the time.)

Just to close the loop on this, instead of this patch, we can move the
ALL_MULTILIB_PACKAGE_ARCHS expansion to happen once in the ParseConfig
event. That gives the bulk of the time savings Mark was seeing. It
misses out on the COMPATIBLE_HOST skip triggering at PreFinalise vs
Finalise which is where the rest of the time is.

That change may also be worth considering as a change to base.bbclass
but that is again a different patch and would also avoid the code
duplication of this one.

I've sent out the ALL_MULTILIB_PACKAGE_ARCHS change and we should be
able to merge that and get the biggest wins now.

Cheers,

Richard


