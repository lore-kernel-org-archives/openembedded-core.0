Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.19778.1797510976761984819
 for <openembedded-core@lists.openembedded.org>;
 Thu, 17 Dec 2026 04:36:17 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@bootlin.com header.s=dkim header.b=DFzef+OZ;
 spf=pass (domain: bootlin.com, ip: 185.246.85.4, mailfrom: antonin.godard@bootlin.com)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id E44F64E419FA
	for <openembedded-core@lists.openembedded.org>; Thu, 17 Dec 2026 12:36:14 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id B15ED604ED;
	Thu, 17 Dec 2026 12:36:14 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 1E5B1103C1CE8;
	Thu, 17 Dec 2026 13:36:08 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797510970; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=+exhNroOCyJnUnfADnXBfmHTOY9fSDGBN1664c1qNVE=;
	b=DFzef+OZEd39V2PaGMavlNy7fInHogO5bX2EJ9r1nTFIs5Ad93Q43aqpLjiyHPBaKLasZF
	Ixsfnv3ihpfpA3BdfCgg9T5hGcu95HlYMvn1Q3eWoVNLNPiPmvZesiVpMA3lkkTcIep3El
	m6cazBqqgXcYBgZiQPGzWO9nFMR3/PX7RBxyCZA3jzzYs5JEcVfn1Wf/gXLtgGcFtv0YaP
	iAiW3SDc7UEK3UvnFAm/hKXKloFrvy1cuZpRGYpBGdxpRdsepGQVNeOAG8ViPziHr6/5UA
	KmGjUI95teO9Bf9urE2Xj3SCGA/67zpBjpTIh2/JGInnWfKFDuasOtGS+r3vUw==
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Thu, 17 Dec 2026 13:36:08 +0100
Message-Id: <DNN0GJ52NC7Y.GLBWEVFY9GFW@bootlin.com>
Subject: Re: [OE-core] [PATCH v3] zstd: add bench, compress, dict, trace to
 PACKAGECONFIG
Cc: "openembedded-core@lists.openembedded.org"
 <openembedded-core@lists.openembedded.org>, "Thomas Petazzoni"
 <thomas.petazzoni@bootlin.com>
From: "Antonin Godard" <antonin.godard@bootlin.com>
To: "Ross Burton" <Ross.Burton@arm.com>, "peter.marko@siemens.com"
 <peter.marko@siemens.com>
References: <20261130-zstd-1-6-0-v3-1-b3664570bd09@bootlin.com>
 <AS8PR10MB5073FC237375C28420C30478FD4E2@AS8PR10MB5073.EURPRD10.PROD.OUTLOOK.COM> <F148B7B0-F002-4890-A742-D6B7827538ED@arm.com>
In-Reply-To: <F148B7B0-F002-4890-A742-D6B7827538ED@arm.com>
X-Last-TLS-Session-Version: TLSv1.3
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 17 Dec 2026 12:36:25 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253193

On Wed Dec 16, 2026 at 7:02 PM CET, Ross Burton wrote:
> On 30 Nov 2026, at 09:34, Peter Marko via openembedded-core <peter.marko=
=3Dsiemens.com@lists.openembedded.org> wrote:
>>=20
>>> +PACKAGECONFIG:append:class-target =3D
>>> "${@bb.utils.contains("DISTRO_FEATURES", "ptest", " bench dict", "", d)=
}"
>>=20
>> This should be ${@bb.utils.contains('PTEST_ENABLED', '1', ...
>> Having ptest in distro does not mean that the recipe compiles ptests=E2=
=80=A6
>
> Indeed.  There=E2=80=99s actually no need to use the overrides either, si=
mply look at
> PTEST_ENABLED in the default value.  Unless overridden, that is only enab=
led
> in target builds anyway.

Sorry Peter, I saw the other comment but missed this one.

Thanks both for the review, I'll send a v4 of this patch.

Antonin
