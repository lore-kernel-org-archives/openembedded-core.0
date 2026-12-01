Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.10457.1796131342778591115
 for <openembedded-core@lists.openembedded.org>;
 Tue, 01 Dec 2026 05:22:23 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@bootlin.com header.s=dkim header.b=CNEDuHAc;
 spf=pass (domain: bootlin.com, ip: 185.246.85.4, mailfrom: joaomarcos.costa@bootlin.com)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 5F8604E417A4
	for <openembedded-core@lists.openembedded.org>; Tue,  1 Dec 2026 13:22:20 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 34611603CB;
	Tue,  1 Dec 2026 13:22:20 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 379B111EA0670;
	Tue, 01 Dec 2026 14:22:17 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796131339; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=8cxhfsTE1YhFh1aN0q9wE67q6hT17d6HsOtdd6l4UKE=;
	b=CNEDuHAc6WQF79LvPowegKMAXzr46JyaU7sTK3CahtCZ95HQ+KJn0oxRpweeCvqXdIym32
	h6CKdvwfND6vlwCeq7JYyvaLW4C4k2R7DSRxtbCcZb4PqIm2hCIET44giNGvYdS9naZzHJ
	fz4URg2wenKWhIzaDHhZ4TGtTPEra20UyBLc+/kf8TWfdPWYQlNjsYUr8GSZ5ZNSMq3SuJ
	o0v1K5ApKASLmwVcCiW90QLQrAoHHrHbdu5FNop1oEe9YKTjsqhN2NzrYMlhxTr7WwkSk8
	KzYEljmfLDkQSkpzeCwJJnx3IHVvnmJxE62F/GFISiUXPaPpUK1JEuEF/BENLw==
Message-ID: <e8b9b17c-65d4-4267-8049-fe25eba8bb05@bootlin.com>
Date: Tue, 1 Dec 2026 14:22:16 +0100
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [OE-core] [scarthgap][PATCH v2 1/3] sqlite3: fix CVE-2026-119373
To: "Devansh Patel -X (devanshp - E INFOCHIPS PRIVATE LIMITED at Cisco)"
 <devanshp@cisco.com>,
 "openembedded-core@lists.openembedded.org"
 <openembedded-core@lists.openembedded.org>
Cc: "thomas.petazzoni@bootlin.com" <thomas.petazzoni@bootlin.com>,
 "yoann.congal@smile.fr" <yoann.congal@smile.fr>
References: <20261125145239.4173659-1-joaomarcos.costa@bootlin.com>
 <20261125145239.4173659-2-joaomarcos.costa@bootlin.com>
 <PH0PR11MB7616D086D123CA668099DA27D3422@PH0PR11MB7616.namprd11.prod.outlook.com>
Content-Language: en-US, fr
From: Joao Marcos Costa <joaomarcos.costa@bootlin.com>
Organization: Bootlin
In-Reply-To: <PH0PR11MB7616D086D123CA668099DA27D3422@PH0PR11MB7616.namprd11.prod.outlook.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
X-Last-TLS-Session-Version: TLSv1.3
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 01 Dec 2026 13:22:28 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251733

Hello, Devansh (cc Yoann)

On 11/26/26 9:20 AM, Devansh Patel -X (devanshp - E INFOCHIPS PRIVATE=20
LIMITED at Cisco) wrote:
> Hi Jo=C3=A3o and Yoann,
>=20
> Could you add a Backport Changes: section to the inner=20
> CVE-2026-119373.patch header? The upstream fix changes ext/fts5/=20
> fts5_index.c, while this backport applies it to sqlite3.c. Please also=20
> explain why ext/fts5/test/fts5prefix2.test, manifest, and manifest.uuid=
=20
> are omitted.
>=20
> Thanks,
> Devansh
> -----------------------------------------------------------------------=
-

Sure, I'm preparing a v3. Same for the other 2 patches in this series.

--=20
Best regards,
Jo=C3=A3o Marcos Costa

