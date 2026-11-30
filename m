Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.27023.1796018773418964320
 for <openembedded-core@lists.openembedded.org>;
 Sun, 29 Nov 2026 22:06:14 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@bootlin.com header.s=dkim header.b=jcdT3kmv;
 spf=pass (domain: bootlin.com, ip: 185.246.85.4, mailfrom: mathieu.dubois-briand@bootlin.com)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id C47594E41802;
	Mon, 30 Nov 2026 06:06:10 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 791A46007C;
	Mon, 30 Nov 2026 06:06:10 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id D479811EA039C;
	Mon, 30 Nov 2026 07:06:05 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796018769; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=8Z6YZXjQSsyR9j7g8p7SI+GtiPITW6P9eB9ogwbrOwI=;
	b=jcdT3kmvV6w0bo6YkM0XA1UCf2krT0xaOJJ9KizmfodZjLKezHBmuZoF687nwVSuBPfV5z
	2CaBxhf4U7fMBDe+bL819aUU7yoG2XzRUEizyTXN7iFXtZfGsOU+NXq+nwgqg/3pNT/1Zi
	yZbBY961bRbOglsOMJCW2D1V2AUmPGkMw4nZK0sx6vawa2KDOkLuj2eLWZxM4bcgFzIC0l
	ITFHKdotjwbNq1Punv6UbkDHZv/69IkMRqkulRqh9uNcdwis++R4L6HVYe+BL7LGv+37/v
	WB1UyY5BJIkp3gcuKwIQBR77C+b9wNMoCLD/wQGT409I6y/C4fEaGjdT7KBdog==
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 30 Nov 2026 07:06:04 +0100
Message-Id: <DN8BILXPM4Q6.DC1FOIFDWV4S@bootlin.com>
Subject: Re: [OE-core] [PATCH v3] pseudo: Update to 1.99.2 version
Cc: <openembedded-core@lists.openembedded.org>
From: "Mathieu Dubois-Briand" <mathieu.dubois-briand@bootlin.com>
To: "Mark Hatle" <mark.hatle@kernel.crashing.org>, <mark.hatle@amd.com>,
 =?utf-8?q?David_Nystr=C3=B6m?= <david.nystrom@est.tech>
X-Mailer: aerc 0.21.0-0-g5549850facc2
References: <20261126021504.2712290-1-mark.hatle@amd.com>
 <DN5SYWCJICB9.I7N9C1C4DHZI@bootlin.com>
 <8e691720-8af7-37ce-efb7-bfd1fbbbdba2@est.tech>
 <b88fee85-9692-4641-ba5a-db63b5bf5fa0@amd.com>
 <18EC379618CDAB37.2026940@lists.openembedded.org>
 <DN742O06SVED.HYJBF91PHJG6@bootlin.com>
 <5f780189-2b01-4519-8aab-4050f67a1a4f@kernel.crashing.org>
In-Reply-To: <5f780189-2b01-4519-8aab-4050f67a1a4f@kernel.crashing.org>
X-Last-TLS-Session-Version: TLSv1.3
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 30 Nov 2026 06:06:18 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251581

On Sun Nov 29, 2026 at 11:58 PM CET, Mark Hatle wrote:
>
>
> On 11/28/26 2:03 PM, Mathieu Dubois-Briand via openembedded-core wrote:
>> On Sat Nov 28, 2026 at 2:11 PM CET, Mathieu Dubois-Briand via openembedd=
ed-core wrote:
>>> On Fri Nov 27, 2026 at 4:28 PM CET, Mark Hatle via openembedded-core wr=
ote:
>>>> Ya, I had no idea about strtol.  I've updated master-next with this ve=
rsion, but I don't have a way to run it across the build system.
>>>>
>>>> @Mathieu Dubois-Briand is this something you can run as a test?
>>>>
>>>> The branch is 'master-next', commit is '3a6fc1521198fd2cbbb63e607e379a=
653872ca6b'
>>>
>>> Thanks, I just launched a build with the master-next branch.
>>=20
>> Yes, it does look better!
>>=20
>> https://autobuilder.yoctoproject.org/valkyrie/#/builders/29/builds/5214
>
> I see the reported issue poky qa for meta-arm / sbsa-ref.  However I don'=
t=20
> (directly) see anything that says it is pseudo.  There is the reference t=
o ssh=20
> failing, with a timeout, and connection reset.  However, I don't think we=
're=20
> doing in pseudo that should be related to this.
>

No sorry, my link was there to keep a trace of the corresponding build,
but as I said, the build does look better. The meta-arm / meta-virt are
other pending issues, they can be ignored. Both of these have been
failing for the last few days, I was so used to see them that I didn't
thought it could be misinterpreted as a pseudo failure. Sorry for that.

Thanks,
Mathieu

> If it's believed this is pseudo, we will need to back out changes or try =
to come=20
> up with an external reproducer.
>
>> https://git.yoctoproject.org/poky-ci-archive/commit/?h=3Doecore/autobuil=
der.yoctoproject.org/valkyrie/a-full-5214&id=3Dbe162acb12c5043373ba80e04983=
664627c3bf1b
>
> I verified, your change looks like what I expected.
>
> --Mark
>
>>=20
>> Thanks,
>> Mathieu
>>=20
>>=20
>>=20
>> -=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-
>> Links: You receive all messages sent to this group.
>> View/Reply Online (#251509): https://lists.openembedded.org/g/openembedd=
ed-core/message/251509
>> Mute This Topic: https://lists.openembedded.org/mt/122456464/3616948
>> Group Owner: openembedded-core+owner@lists.openembedded.org
>> Unsubscribe: https://lists.openembedded.org/g/openembedded-core/unsub [m=
ark.hatle@kernel.crashing.org]
>> -=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-
>>=20




--=20
Mathieu Dubois-Briand, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

