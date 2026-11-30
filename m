Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.29585.1796033876378769860
 for <openembedded-core@lists.openembedded.org>;
 Mon, 30 Nov 2026 02:17:57 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@bootlin.com header.s=dkim header.b=FwT0hjJ6;
 spf=pass (domain: bootlin.com, ip: 185.171.202.116, mailfrom: antonin.godard@bootlin.com)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 74B05C2AC64
	for <openembedded-core@lists.openembedded.org>; Mon, 30 Nov 2026 10:18:04 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 6E3336007C;
	Mon, 30 Nov 2026 10:17:54 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 6440111EA1219;
	Mon, 30 Nov 2026 11:17:49 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796033870; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=zgaCn/p65Z6xvIMeyKXD1+Uk8veTy/xg2B+Ubye8RX0=;
	b=FwT0hjJ6istA51IMeHFg7V8wfBYuuQ5rzjYx/sItRaxtIK5oUXmtecXdnDTsgRvfdKJf26
	1KahKIR615qX/9Pm9EWz2Kd0ReN9b9/KOSJhZtcj4YiMfXzvy6wT0UpD/X0IxljnJm3Yv0
	2eBThHDrWzRgkvgASGgYF08z1f412dKFOcuxSp/p5GHequsFt4FAxg/dyF5rAzSRVkecYp
	pAoRmaN3d3wbxhUJ35Doj5TxpQQRQCuLOYRcnnlXnEK6Y6Frd6xnY5i6wMfKTvKgWF00OM
	oSiMIi10LL01Ib/o+Xv80ZNlFICDhbTX/B+3E4x9apallAnFaVECAMzWMOSJZg==
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 30 Nov 2026 11:17:48 +0100
Message-Id: <DN8GVCQDCVK2.V0EY81ZXXCVX@bootlin.com>
From: "Antonin Godard" <antonin.godard@bootlin.com>
To: "Marko, Peter" <Peter.Marko@siemens.com>,
 "openembedded-core@lists.openembedded.org"
 <openembedded-core@lists.openembedded.org>
Subject: Re: [OE-core] [PATCH v3] zstd: add bench, compress, dict, trace to
 PACKAGECONFIG
Cc: "Thomas Petazzoni" <thomas.petazzoni@bootlin.com>
References: <20261130-zstd-1-6-0-v3-1-b3664570bd09@bootlin.com>
 <AS8PR10MB5073FC237375C28420C30478FD4E2@AS8PR10MB5073.EURPRD10.PROD.OUTLOOK.COM>
In-Reply-To: <AS8PR10MB5073FC237375C28420C30478FD4E2@AS8PR10MB5073.EURPRD10.PROD.OUTLOOK.COM>
X-Last-TLS-Session-Version: TLSv1.3
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 30 Nov 2026 10:18:01 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251588

On Mon Nov 30, 2026 at 10:34 AM CET, Peter Marko wrote:
[...]
>> +# Extra configuration tweaks have to be passed in MOREFLAGS when
>> compiling
>> +# zstd, which we define using our PACKAGECONFIG definition.
>> +ZSTD_MOREFLAGS =3D "\
>> +    ${@bb.utils.contains("PACKAGECONFIG", "bench", "", "-DZSTD_NOBENCH"=
,
>> d)} \
>> +    ${@bb.utils.contains("PACKAGECONFIG", "compress", "", "-
>> DZSTD_NOCOMPRESS", d)} \
>> +    ${@bb.utils.contains("PACKAGECONFIG", "dict", "", "-DZSTD_NODICT", =
d)} \
>> +    ${@bb.utils.contains("PACKAGECONFIG", "trace", "", "-DZSTD_NOTRACE"=
,
>> d)} \
>
> These should be embedded in PACKAGECONFIG instead of adding extra code, e=
.g.
> PACKAGECONFIG[bench] =3D ",-DZSTD_NOBENCH"

It doesn't work. Zstd expects these to be passed in MOREFLAGS, as far as I
understand, because passing them directly through the make command is a no-=
op.

Antonin
