Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.33209.1796209156489534421
 for <openembedded-core@lists.openembedded.org>;
 Wed, 02 Dec 2026 02:59:17 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@bootlin.com header.s=dkim header.b=xd+d4E+5;
 spf=pass (domain: bootlin.com, ip: 185.246.84.56, mailfrom: joaomarcos.costa@bootlin.com)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id E815A1A18DD
	for <openembedded-core@lists.openembedded.org>; Wed,  2 Dec 2026 10:59:13 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id B61926075F;
	Wed,  2 Dec 2026 10:59:13 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id E8FAB11EA2A39;
	Wed, 02 Dec 2026 11:59:08 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796209149; h=from:subject:date:message-id:to:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=jpQmxA1tXe6tARzAqAnYB1f/H1Yp61RNoGOwvuOk2hQ=;
	b=xd+d4E+5Ms3yZKRyfy5zQOClP+HWbo0et1gKxZqBtTvKPdl0e1o0tf0OYCv7kIuDlmdSo0
	jc2Wigog6wOsQr0M1gFGJKrFkOv3mmLLyKRPL1yVGb4gWYHHr3GNZA052gUfazR0Imsc6F
	nEit0InBHUYpzqfh5CoCitdTkGNHISFlI9BIMxMP6otbNxMssi5kho3XWpuboDbLhOinl5
	GunkX2t+FIB8CeiYyrfAj2F0K7lZP+P2dEwFHQh6VLtOBTUvUEmhcYJ12+BAc3uF8bJi/A
	Dd3nKc6j1pSP9jpnYvtAgMhu586d4PWhgEHjuhOHSGSgZiHhmVOMAXpE9P9pbQ==
Message-ID: <04f32857-8861-401e-938c-77a0caaa65e6@bootlin.com>
Date: Wed, 2 Dec 2026 11:59:07 +0100
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [OE-core] [PATCH] sudo: fix CVE-2026-82474
To: openembedded-core@lists.openembedded.org,
 "Marko, Peter" <Peter.Marko@siemens.com>
References: <20261202085609.1006236-1-joaomarcos.costa@bootlin.com>
 <AS8PR10MB50738B3513F308E58416FF1CFD4C2@AS8PR10MB5073.EURPRD10.PROD.OUTLOOK.COM>
Content-Language: en-US, fr
From: Joao Marcos Costa <joaomarcos.costa@bootlin.com>
Organization: Bootlin
In-Reply-To: <AS8PR10MB50738B3513F308E58416FF1CFD4C2@AS8PR10MB5073.EURPRD10.PROD.OUTLOOK.COM>
Content-Type: text/plain; charset=UTF-8; format=flowed
X-Last-TLS-Session-Version: TLSv1.3
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 02 Dec 2026 10:59:21 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251811

Hello, Peter

On 12/2/26 11:54 AM, Peter Marko via openembedded-core wrote:
> Which release is this for?
>=20
> Peter

I missed the scarthgap prefix in both patches I sent this morning, I=20
will resend them.

--=20
Best regards,
Jo=C3=A3o Marcos Costa

