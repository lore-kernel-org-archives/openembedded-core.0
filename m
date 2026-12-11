Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.15216.1797005044397594043
 for <openembedded-core@lists.openembedded.org>;
 Fri, 11 Dec 2026 08:04:04 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@linuxfoundation.org header.s=google header.b=Xxyk1/xu;
 spf=pass (domain: linuxfoundation.org, ip: 209.85.221.48, mailfrom: richard.purdie@linuxfoundation.org)
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-491f34b4e0fso375152f8f.2
        for <openembedded-core@lists.openembedded.org>; Fri, 11 Dec 2026 08:04:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1797005043; x=1797609843; darn=lists.openembedded.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=Rz9/hsvqWokb1BYrkot8KtpAUB3W3pzGXe2DtJZJiFI=;
        b=Xxyk1/xu2knjtubLN7OxhH2qA7qKxQ3P8Rtq5T2dULua1DwbgTLYQghWCIHtQMdsoP
         xwYe5lhNnR7ThoSxd3Pisjzq84MxOFX/xLZvgoESpufLWtKGZ+slTpZZGgAUKlQrzhMo
         PlTx8/0eu03gIW4HZhyXLp3+YGVEjgBYhoH8w=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797005043; x=1797609843;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Rz9/hsvqWokb1BYrkot8KtpAUB3W3pzGXe2DtJZJiFI=;
        b=H4c0CfHOK10NTwXVy2z+IMOhZVdqUArieM5wMY7kBhnBfMM39xOLgCNvuwEoCsRSDv
         6exRmjTJS1PmwSjT8q1qDSJrAxfvZnKSll8DsxZY+pP3PXpFtgrtaL8Q8SYxnGQsJJGr
         Q8AjQFrOPjHQx78pr4LM57TDVDhXJkYSDFII1vZJzAbP4rFZ9bibZHEmn8T17vtMtE6Y
         iFX29ZkLroXOW+zZ8pI+/ASbbt3Gi/blVztqwZ0JFxXbSv4oDmt2rH5d9jlBzYrnX+cd
         CC0K79TVst0Jfc70y57JEr0XauGiXWKNqk3Jo1ScbxsiTdAsvHZvquDNAOo+jWnU+yK/
         gh5Q==
X-Gm-Message-State: AB4q+uEziAIbwYdG5csTHkcAhFRgUM2VIU1ljPErm5IaThVJQ8RL47uH
	I2oLihDkH5VRwIvIx8+J0fseRdcAt4PQuDw3fENhvG4D3u4Xf6MuiV9BnX/fiipFg6/iX+8TZzM
	r6y4Nv10=
X-Gm-Gg: AZFdTZfXTJMg3A5Yhi5dpfRmv3lBhZR+a/IBY5RyhqnKHnDh3rnsfaOOZAABdVFSQwS
	fmE3y37RPHQWIHIUqnXFaZrAo8wyWn18dcKqb20UDNgDCs46azA0CeHRagDeKRGNG4/6+geZf2p
	398ck1SvRQ0RPFxfKutOVrcpXzq31fmIlMPp2cbwo3/3B2JT+WeK0Z/MI0A1WMmS22i74aFIEgy
	75tWiNc33pqz8ORX14OD1YL2cMhHWe0/aSv5qO+sj5Cj3I0F2iItiYjWG9kpq/Um+Q5QsvD0NPL
	oxqO/eMZY0W0BoL0L95cYUHOmehUfDYRkROoVmV1W4Ti4Na/2yvNoZHQh9JUoEm/AQRgy3InQxM
	6+5RMX1p5Qe9N1afJ6bG3Y+6Lgj+baV+f3E7RnQPayzoLC5LAcR49K0/tTKGX/SpwiFGv9mknTk
	bN9ukCOy/sNCx88QU1cQ+w6MOTQUNRHtueq51QAhwZccszVELRjSpozVeVCHYjvs7VZDaO+OCqm
	gSI13lffu4VqtGmvV68pYyP61sSqijV1UDy4MHdt0r81+gfBW0iG7/SKldwy1zOdz3utMCrj1w5
	Fnq4i0OYlEaCOwBWnDtmWucctT/EFIvLtKaDvPkqP99oGBEF2mUQa7riykQVSPmQDk1tuAHYtq/
	QM0xd5fQttyrCrhfsBaE=
X-Received: by 2002:a05:6000:2dc3:b0:4a7:557:f96 with SMTP id ffacd0b85a97d-4e33cd985d0mr5529215f8f.21.1797005042639;
        Fri, 11 Dec 2026 08:04:02 -0800 (PST)
Return-Path: <richard.purdie@linuxfoundation.org>
Received: from ?IPv6:2001:8b0:aba:5f3c:2d57:2457:b247:88f6? ([2001:8b0:aba:5f3c:2d57:2457:b247:88f6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3418b336bsm6485624f8f.13.2026.12.11.08.04.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:04:01 -0800 (PST)
Message-ID: <d016b3f40617520c477ef203457812f9c1618a35.camel@linuxfoundation.org>
Subject: Re: [OE-core] [PATCH] pipewire: Drop spurious RDEPENDS
From: Richard Purdie <richard.purdie@linuxfoundation.org>
To: Alexander Kanavin <alex.kanavin@gmail.com>, Ross Burton
	 <Ross.Burton@arm.com>
Cc: "openembedded-core@lists.openembedded.org"
	 <openembedded-core@lists.openembedded.org>
Date: Fri, 11 Dec 2026 16:04:01 +0000
In-Reply-To: <CANNYZj_Zv2WsvyJJybxVh3gaG4_jQ-q8hu8npcu5sTqBCRjsAA@mail.gmail.com>
References: <20261211151614.2737788-1-richard.purdie@linuxfoundation.org>
	 <CANNYZj-hJiRsd8=KzDAc2exF2KX_0aXAdS61dMw9acVe8hjY9Q@mail.gmail.com>
	 <3ABC7D15-4AD4-45D1-B33C-2363299ADC3D@arm.com>
	 <CANNYZj_Zv2WsvyJJybxVh3gaG4_jQ-q8hu8npcu5sTqBCRjsAA@mail.gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-10build1 
MIME-Version: 1.0
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 11 Dec 2026 16:04:09 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252665

On Fri, 2026-12-11 at 16:59 +0100, Alexander Kanavin wrote:
> On Fri, 11 Dec 2026 at 16:29, Ross Burton <Ross.Burton@arm.com>
> wrote:
> > > This is not a native recipe! From memory (and that memory may not
> > > be correct), this is a target module that has an unfortunate -
> > > native suffix in its name.
> >=20
> > Do we need to rename these to pipewire-[foo]-protocol instead?
> >=20
>=20
> I just built target pipewire and yes:
>=20
> $ ls tmp/work/x86-64-v3-poky-linux/pipewire/1.6.12/deploy-rpms/x86_64_v3/=
*native*
> tmp/work/x86-64-v3-poky-linux/pipewire/1.6.12/deploy-rpms/x86_64_v3/pipew=
ire-modules-protocol-native-1.6.12-r0.x86_64_v3.rpm

That makes more sense now but we really should rename that as our *-
native namespace is going to struggling with it.

It is probably easiest just to pull it out of dynamic packaging and
rename it that way.

Cheers,

Richard
