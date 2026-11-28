Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.2558.1795896213326731710
 for <openembedded-core@lists.openembedded.org>;
 Sat, 28 Nov 2026 12:03:34 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@bootlin.com header.s=dkim header.b=sB4ZWWBU;
 spf=pass (domain: bootlin.com, ip: 185.246.85.4, mailfrom: mathieu.dubois-briand@bootlin.com)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id C16494E417BC;
	Sat, 28 Nov 2026 20:03:30 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 82979604C0;
	Sat, 28 Nov 2026 20:03:30 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id A336E11EA018F;
	Sat, 28 Nov 2026 21:03:28 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1795896210; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=g152S4QIXD7Ip/0NS4wdl1KxVMsjKOBVdC18StkD4mw=;
	b=sB4ZWWBUkRJLhxEKRa4+MaKyu31Rbnie6Q/VLfQyVkT0yXNBBeHSmUlKnh2kBPNykQQEqa
	tfj61qv2v4NjqU2y1aKrUIZEpGWn0eukZzuz6YA+iy1mBs1LFcrjf6oEj1ZO8jidoYz9Mj
	CkotKVyj4OGV50mQHmyH6K9X0eDG8+8kodPI8z72+v6sY51uCEal3Y2vBWRAsLDPvOPy3f
	iN7pj0oc87uMIYYcnYHHDZwyh9cwNxZX18ZWk+5ZGGnQ8d7cYF2J9JZK7XKuQVNmDW6IQX
	NbHPCCSogMJVAI/vD83OYj/hUen6UPpFdNiORVDJusCKTbgl4JD13b0Ngjc7VA==
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Sat, 28 Nov 2026 21:03:27 +0100
Message-Id: <DN742O06SVED.HYJBF91PHJG6@bootlin.com>
To: <mark.hatle@amd.com>, =?utf-8?q?David_Nystr=C3=B6m?=
 <david.nystrom@est.tech>
Subject: Re: [OE-core] [PATCH v3] pseudo: Update to 1.99.2 version
Cc: <openembedded-core@lists.openembedded.org>
From: "Mathieu Dubois-Briand" <mathieu.dubois-briand@bootlin.com>
X-Mailer: aerc 0.21.0-0-g5549850facc2
References: <20261126021504.2712290-1-mark.hatle@amd.com>
 <DN5SYWCJICB9.I7N9C1C4DHZI@bootlin.com>
 <8e691720-8af7-37ce-efb7-bfd1fbbbdba2@est.tech>
 <b88fee85-9692-4641-ba5a-db63b5bf5fa0@amd.com>
 <18EC379618CDAB37.2026940@lists.openembedded.org>
In-Reply-To: <18EC379618CDAB37.2026940@lists.openembedded.org>
X-Last-TLS-Session-Version: TLSv1.3
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sat, 28 Nov 2026 20:03:42 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251509

On Sat Nov 28, 2026 at 2:11 PM CET, Mathieu Dubois-Briand via openembedded-=
core wrote:
> On Fri Nov 27, 2026 at 4:28 PM CET, Mark Hatle via openembedded-core wrot=
e:
>> Ya, I had no idea about strtol.  I've updated master-next with this vers=
ion, but I don't have a way to run it across the build system.
>>
>> @Mathieu Dubois-Briand is this something you can run as a test?
>>
>> The branch is 'master-next', commit is '3a6fc1521198fd2cbbb63e607e379a65=
3872ca6b'
>
> Thanks, I just launched a build with the master-next branch.

Yes, it does look better!

https://autobuilder.yoctoproject.org/valkyrie/#/builders/29/builds/5214
https://git.yoctoproject.org/poky-ci-archive/commit/?h=3Doecore/autobuilder=
.yoctoproject.org/valkyrie/a-full-5214&id=3Dbe162acb12c5043373ba80e04983664=
627c3bf1b

Thanks,
Mathieu

--=20
Mathieu Dubois-Briand, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

