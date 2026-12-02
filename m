Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.38899.1796226057268073704
 for <openembedded-core@lists.openembedded.org>;
 Wed, 02 Dec 2026 07:40:58 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@bootlin.com header.s=dkim header.b=hHD1EuFu;
 spf=pass (domain: bootlin.com, ip: 185.171.202.116, mailfrom: joaomarcos.costa@bootlin.com)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id E493CC01336;
	Wed,  2 Dec 2026 15:41:05 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id E0F106075F;
	Wed,  2 Dec 2026 15:40:54 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 0630711EA18F7;
	Wed, 02 Dec 2026 16:40:49 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796226050; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=fJSpVyUOodxShIz57tTDYljvms6BJY/E+zGPzEHfvxs=;
	b=hHD1EuFuFeKvNeWtAn3OBzBbZZOX1+rEZc2oKiJGYc1o+M61FWXgTJMqtSTvMIIAJv3Ure
	WAYQS2HjJgeNBT+6SdEHTuXsN5yMVR5OtkI3rg5nf10muVWHwxQvYZZQdZP5ofZ30IfPEU
	pWtmCVgSc516JldJHXOpeRDFk62s5kO3kKf1yOnm7kXx/YY8sOwPycZRYl26MCFV9utwaQ
	RVnxTE9eWvBL+Naq4us9MqYteNTEqqroS/tVR4BRIZ9VQVXFkDKwMGRYaFO+3dVXqEKLcQ
	enbB3/bNm4J47DmVLjyk2zJ8dLRIGn2EJNjI3NA7mtyfGYefBJpkVHmRPWRH9A==
Message-ID: <a3d152db-2a0c-489f-bc68-f0e9b9d40477@bootlin.com>
Date: Wed, 2 Dec 2026 16:40:48 +0100
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [scarthgap][PATCH RESEND] zlib: fix CVE-2026-85091
To: openembedded-core@lists.openembedded.org
Cc: thomas.petazzoni@bootlin.com, yoann.congal@smile.fr
References: <20261202114735.1577393-1-joaomarcos.costa@bootlin.com>
Content-Language: en-US, fr
From: Joao Marcos Costa <joaomarcos.costa@bootlin.com>
Organization: Bootlin
In-Reply-To: <20261202114735.1577393-1-joaomarcos.costa@bootlin.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
X-Last-TLS-Session-Version: TLSv1.3
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 02 Dec 2026 15:41:04 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251841

Hello,

On 12/2/26 12:47 PM, Jo=C3=A3o Marcos Costa (Schneider Electric) wrote:
> This vulnerability, marked as High [1], was fixed upstream [2] since
> v1.4.
>=20
> Backport the fix to zlib v1.3.1.
(...)

That's actually a duplicated one...
Devansh P. sent this a week ago:=20
https://lists.openembedded.org/g/openembedded-core/message/250994

--=20
Best regards,
Jo=C3=A3o Marcos Costa

