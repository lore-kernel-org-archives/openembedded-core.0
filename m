Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.658.1796665855569462772
 for <openembedded-core@lists.openembedded.org>;
 Mon, 07 Dec 2026 09:50:56 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@bootlin.com header.s=dkim header.b=oxYeHg+0;
 spf=pass (domain: bootlin.com, ip: 185.171.202.116, mailfrom: antonin.godard@bootlin.com)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 20BC7C08C86
	for <openembedded-core@lists.openembedded.org>; Mon,  7 Dec 2026 17:51:06 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id C3F9F60435;
	Mon,  7 Dec 2026 17:50:52 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 6273911EA15F3;
	Mon, 07 Dec 2026 18:50:47 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796665848; h=from:subject:date:message-id:to:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=b5n+vVUMJNY2F2LZBUWmwx6edfwCK+rWjiahGOsrmhw=;
	b=oxYeHg+0OVZ78QGD4UDLIQtMBvQqUp1QiYqTuO8zLTXR2o/m4FwsWeoq/HkKWWeHhqflJy
	o84cuIZCjxutPXH3fTrhacgD1rvxq3Y67wa1kCdeJK/BdOQSIIyGjuX73v71Z2bKdns2KT
	q1Dbph79DaZlP7i+Yvwgkb7sENwpT+e3nb8tZ0lc+8CCmphzV/Dwn2OOasa/bVMUUbQ4G7
	Sqa0Kf2ZCK1B64ND71tl7bJB2kSJfcMfLzNEa9yrBbPVlaZ6FoTkTP3mcXNDAxuM3yJTih
	M2v65sf2to0sXXsOOYIZa8h3FFyq/GIMkP50t4dNRPVlaMzqH6RN+tkbdWTNWg==
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 07 Dec 2026 18:50:46 +0100
Message-Id: <DNEOVZGM7VUS.2XVP2B616UXYR@bootlin.com>
From: "Antonin Godard" <antonin.godard@bootlin.com>
To: <richard.purdie@linuxfoundation.org>,
 <openembedded-core@lists.openembedded.org>
Subject: Re: [OE-core] [PATCH] testimage.bbclass: remove stale comment
References: <20261201141125.390361-1-antonin.godard@bootlin.com>
 <258ec1fd29f26cd3621bcd32af73030dbadebaed.camel@linuxfoundation.org>
In-Reply-To: <258ec1fd29f26cd3621bcd32af73030dbadebaed.camel@linuxfoundation.org>
X-Last-TLS-Session-Version: TLSv1.3
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 07 Dec 2026 17:51:02 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252218

On Mon Dec 7, 2026 at 4:28 PM CET, Richard Purdie via openembedded-core wro=
te:
> On Tue, 2026-12-01 at 15:11 +0100, Antonin Godard via openembedded-core
> wrote:
>> BBPATH isn't used in this class to find tests - BBLAYERS is iterated
>> directly in get_runtime_paths().
>>=20
>> Signed-off-by: Antonin Godard <antonin.godard@bootlin.com>
>> ---
>> =C2=A0meta/classes-recipe/testimage.bbclass | 2 +-
>> =C2=A01 file changed, 1 insertion(+), 1 deletion(-)
>
> We should really use BBPATH instead of BBLAYERS, this really needs to
> be fixed...

Why? So if someone looks at this (maybe me), they can include the reason in=
 the
commit message.

Thanks,
Antonin
