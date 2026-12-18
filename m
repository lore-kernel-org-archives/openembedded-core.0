Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.12671.1797607172410313080
 for <openembedded-core@lists.openembedded.org>;
 Fri, 18 Dec 2026 07:19:33 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@linuxfoundation.org header.s=google header.b=WsaG6/XA;
 spf=pass (domain: linuxfoundation.org, ip: 209.85.221.53, mailfrom: richard.purdie@linuxfoundation.org)
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4a68190a2a7so1663463f8f.1
        for <openembedded-core@lists.openembedded.org>; Fri, 18 Dec 2026 07:19:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1797607171; x=1798211971; darn=lists.openembedded.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=uvdam2vBaNZKtG1dya0StGCaiGa/RFhg9Di3a2hRyAU=;
        b=WsaG6/XAqBJxKYktA4c6kpJuSgIa2xolFtaH1a/8+FTKTVT5kgkEg3KJf6oc3834Uw
         lN1r3gxI2sdDgeUWqTYbN3WJEwiwphv5joU2yfH7V0rni2wDtcJMo1XQrmHIP1jDCb8g
         qW/UlOG7tAE48KPKCAM9bK1asjxWsg8v//hOs=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797607171; x=1798211971;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uvdam2vBaNZKtG1dya0StGCaiGa/RFhg9Di3a2hRyAU=;
        b=B7oBpDA1guQ9sJl85LaVDMPLGIdJfwvsaZ5qgkoNNs+KzSkbK1ZvWZpsxygqyMVAcC
         0ncS7cLfIQfoBjlCMmVcX4cwatEYfJdWzWl2rvMDpih5/uK5onWKLvz1krfaF7CbxSqY
         wiAden9js37AI1lojUtMZgg/JMVe7z5cWsYqQakKAkOUFZ6pLyLaH5IJfdYaO0hZ6zud
         IzD383YlZ9D7VIFzpj7POVsuPzMQbSVyu4GlKLQsBCpF0HgAAWYX2wMIFtaBjFJxSScf
         vnmthrVchYcUW+ULXlXHSYD6JC1ez6lae43hS9ZA5cSSYtbZSZtVkUxt+MZld9HGqmsi
         dJkA==
X-Forwarded-Encrypted: i=1; AL+hErFW/5DDPByYJ4GOgfbZFsUNQbl9AAdT+7wBdX/kHXPV0nmz4dsC3Kw/paXPjf0UyJn8DbTA1VgXW/55TlxEqAlSfw==@lists.openembedded.org
X-Gm-Message-State: AB4q+uFI3AhYx1LveRXBQ4g+UXcrtkL8BeiywCWYyBRrpvx8WSs/jpwE
	W1jiTtKH8ORrejikOBtGrrnCN49nz+GeCvbloODkBXQztjBGNc46o3LSjzZveGNGutY=
X-Gm-Gg: AZFdTZcCEItSFlKmJYA56iZIX406lzv2WrxrzfEuq3igwIReJ6YY4+YSAyZc5vRKoaL
	MEPAaO21TODNRA9+BhpYnylySCP4FQxQ8BrD1Kw/bODy6CZsrRBSl9urc/Zt+GWinEdN86sFE20
	QpoIE1a4ZP4zCYeVm4BAughWtLj4TaFyN018R2pULPwcCJKnTSWPGwikpyEjKlKvl/ilh3RPFJ5
	bmk55gbbDPhjB5APMKjDhqt6kaRkphv7RU4NkgaxNl8Z/Y9aKF0Ii88rMeEGzo5YvX7tAYoe9RV
	O/EySEz0vuHxOutPlpphtM07PM84xfWUwnSdDLLlxMUMzQVf+7TghaW5aULlBROZRoFagGx7z3M
	POND+vRFVbLvB1A5Qc4E179GN/KVSb2knb5RSh84hcn8UYmBonV9sZ9+nMqzmqcRgQte6UjVXQw
	PSVof7iSZxa0DTiAuqerCRkq1fNyNkiteExcNBlJ84UIkJXNAvaORq6mLhXo95BODWJ1Q8kv8G4
	6E2zGB+h8TvpZDjjmvil76ApY1t8WIKkKBwvGr58IJ894xMSWMM5eUvzbm/CqmnphXntuqtG978
	lH/BOWYlRIcWuj61iuUw8u92IawASCUvqjt5Cbg3xo6hrR+C24oX/i/8J6SG78cvVdn/kO1i/xw
	50/aPR6PuojRKNSv/JpOGPw4QpFEs/BI/EE2Goa1a6JD5WtZ1BSyMOIAe9Q==
X-Received: by 2002:a05:6000:268a:b0:4eb:9983:4d17 with SMTP id ffacd0b85a97d-4ec207d0adfmr9918456f8f.54.1797607170749;
        Fri, 18 Dec 2026 07:19:30 -0800 (PST)
Return-Path: <richard.purdie@linuxfoundation.org>
Received: from ?IPv6:2001:8b0:aba:5f3c:860a:5c40:8c36:cb4? ([2001:8b0:aba:5f3c:860a:5c40:8c36:cb4])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5b89e600sm19028096f8f.13.2026.12.18.07.19.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 07:19:29 -0800 (PST)
Message-ID: <4300c5e54f42ef4320712af55661e2e74485af06.camel@linuxfoundation.org>
Subject: Re: [meta-arm] [OE-core] [RFC PATCH 0/4] Move generic OP-TEE
 recipes from meta-arm to oe-core
From: Richard Purdie <richard.purdie@linuxfoundation.org>
To: jdmason@kudzu.us, mikko.rapeli@linaro.org
Cc: Nylon Chen <nylon.chen@sifive.com>, 
	openembedded-core@lists.openembedded.org, thomas.perrot@bootlin.com, 
	ross.burton@arm.com, raj.khem@gmail.com, quaresma.jose@gmail.com, 
	meta-arm@lists.yoctoproject.org, peter.lin@sifive.com, zong.li@sifive.com, 
	greentime.hu@sifive.com, michelangelo.desimone@sifive.com
Date: Fri, 18 Dec 2026 15:19:28 +0000
In-Reply-To: <CAPoiz9zGeWkZHrHZ1Bn5=kESymGa9NYMwgeEknQJr1BxxcGuOw@mail.gmail.com>
References: <20261217095511.909837-1-nylon.chen@sifive.com>
	 <ayPS_8ssrqPQLAio@nuoska>
	 <CAHh=Yk-WSCvbBz0eu0Oczk0ZaSSpZTGqymtjbXwdWvNXuxTEXQ@mail.gmail.com>
	 <18F24B6A6F4E5ADB.1106168@lists.openembedded.org> <ayTwFRw-eMmllIkv@nuoska>
	 <CAPoiz9zGeWkZHrHZ1Bn5=kESymGa9NYMwgeEknQJr1BxxcGuOw@mail.gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-10build1 
MIME-Version: 1.0
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 18 Dec 2026 15:19:37 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253319

On Fri, 2026-12-18 at 08:50 -0500, Jon Mason via meta-arm wrote:
> On Fri, Dec 18, 2026 at 3:34=E2=80=AFAM Mikko Rapeli via openembedded-cor=
e
> <mikko.rapeli=3Dlinaro.org@lists.openembedded.org> wrote:
> >=20
> > Hi,
> >=20
> > On Fri, Dec 18, 2026 at 10:21:57AM +0200, Mikko Rapeli via openembedded=
-core wrote:
> > > On Fri, Dec 18, 2026 at 10:19:47AM +0800, Nylon Chen wrote:
> > > > Hi Mikko,
> > > > Thanks for the detailed suggestions. I agree these are valuable, an=
d I
> > > > would like to keep them out of the current series so that v2 review
> > > > can stay focused on the restructuring Jose asked for.
> > > > My proposal is to handle them as follow-up series after v2 lands:
> > > >=20
> > > > - Series A: porting the oeqa runtime wrapper for optee-test, plus a
> > > > selftest that builds the same configuration as qemuarm64-secureboot
> > > > and runs optee-test via oeqa on qemuarm64 (with other architectures
> > > > able to follow the same pattern).
> > > >=20
> > > > - Series B: the optee-ftpm recipe and its matching oeqa runtime tes=
t.
> > > > Would this work for you? I would also appreciate the meta-arm
> > > > maintainers' view on the maintenance burden of this build and test
> > > > setup, as it will help shape Series A and B.
> > >=20
> > > Sure, these are ok for me. But I have gotten the impression that
> > > recipes can only be added to oe-core if they are covered by active
> > > build configurations with tests. I guess Richard decides on this.
> > > Maybe this could also be codified in oe-core README.md.
> > >=20
> > > Options are to include OP-TEE in default build configs for qemu machi=
nes,
> > > maybe not such a good idea, or to separate the config and tests into =
a selftest,
> > > though usually these are for bbclasses. Maybe this is an exception si=
nce the recipe
> > > and its tests span from boot firmware to kernel and userspace and all=
 of these need
> > > to work together.
> >=20
> > Or another idea could be to provide qemuarm64-secureboot type machine c=
onfiguration
> > with OP-TEE in meta-yocto with tests to match the full stack.
> >=20
> > For genericarm64 machine in meta-yocto, we have already enabled OP-TEE =
and RPMB support in
> > linux-yocto kernel config but the oe-core/meta-yocto builds and images =
are missing
> > optee-client and optee-test and the oeqa runtime tests to verify the st=
ack. And major
> > limitation is that genericarm64 does not build the boot firmware. That =
is supposed to
> > be on HW already, possibly with OP-TEE. And sadly OP-TEE tests are very=
 specific
> > the exact version version of OP-TEE in firmware so it's hard to get tes=
ts passing
> > on different versions of OP-TEE in firmware of various boards.
>=20
> Even worse, no one is actively running them as a part of CI because
> they take anywhere from 30 mins to 2 hours, depending on the (virtual)
> platform.
>=20
> Putting qemuarm64-secureboot in meta-yocto (or really anywhere outside
> of meta-arm) is going to be painful because that will require
> including meta-arm for Trusted Firmware A, and I think this would be a
> deal breaker for RP (but I'll let him say that).=C2=A0 Really, anything A=
rm
> is going to need tf-a.

I'd be reluctant to have meta-yocto require meta-arm, that seems more
of a clear sign some pieces should be in core.

> Would the AB be free to do occasional runs of optee tests if it were adde=
d?

30 mins of tests is probably ok, we have other ptests which probably take l=
onger?

Cheers,

Richard
