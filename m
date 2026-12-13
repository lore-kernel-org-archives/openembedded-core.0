Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.51709.1797154207381065105
 for <openembedded-core@lists.openembedded.org>;
 Sun, 13 Dec 2026 01:30:07 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@bootlin.com header.s=dkim header.b=m6XVRM3k;
 spf=pass (domain: bootlin.com, ip: 185.246.85.4, mailfrom: mathieu.dubois-briand@bootlin.com)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 164A04E4199E
	for <openembedded-core@lists.openembedded.org>; Sun, 13 Dec 2026 09:30:05 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id CDB1A60887;
	Sun, 13 Dec 2026 09:30:04 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 554FE11ED2838;
	Sun, 13 Dec 2026 10:30:03 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797154204; h=from:subject:date:message-id:to:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=9GJ9wbCcM9C1PmgyaelaNNCI7SylyrZ/KvGJeepBzko=;
	b=m6XVRM3kl+BzBYQejtuvTlOZmty8433MCxljGwTFRA3AHuHsCOLkOk00gT+DYTLh5363uh
	tSseILufw2t7eNr4WbN4L0+TDHz1yYBGF3R6ok9SBmsvEiIYMOgnglUhAbBYUPRK8k5WVb
	RC2v3L1xwoliDIkbP0loOSTpQip0l1lSMAm6KbTsER6quYu9wyE7u823PzGfBUfK/4G26f
	Mqadat3IDHXOaBkSYsL0AXYKa5ErRXF87muqpfXJA4G6Vdp2EyClrAw0cNfFpxERALVFZe
	iEua1+L4K2QaHB9MBg2K1nITiQP4DnDevkcz8S61tQSNrOpUBilHxOR58VPRkA==
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Sun, 13 Dec 2026 10:30:02 +0100
Message-Id: <DNJHZV3RIWFF.3U0HRK431MA8N@bootlin.com>
From: "Mathieu Dubois-Briand" <mathieu.dubois-briand@bootlin.com>
To: <ross.burton@arm.com>, <openembedded-core@lists.openembedded.org>
Subject: Re: [OE-core] [PATCH] gzip: remove obsolete DEFS assignment
X-Mailer: aerc 0.21.0-0-g5549850facc2
References: <20261211141110.3212409-1-ross.burton@arm.com>
In-Reply-To: <20261211141110.3212409-1-ross.burton@arm.com>
X-Last-TLS-Session-Version: TLSv1.3
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sun, 13 Dec 2026 09:30:14 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252710

On Fri Dec 11, 2026 at 3:11 PM CET, Ross Burton via openembedded-core wrote=
:
> This recipe sets DEFS=3D"NO_ASM" to because if assembler is supported and
> the target is 32-bit x86 with musl, textrels are generated that broke
> musl[1].
>
> However, this case is now detected upstream in 1.15[2], so we don't need
> to disable assembler code anymore.
>
> Don't get too excited about potential speed improvements: the hand-coded
> assembler only exists for x86, 680x0, and ia64.
>
> [1] oe-core cc41d3b14c7 ("gzip: Fix build with musl")
> [2] gzip 3d8a75c ("build: Fix broken executable on 32-bit x86 systems
>     with musl libc")
>
> Signed-off-by: Ross Burton <ross.burton@arm.com>
> ---

Hi Ross,

Thanks for your patch.

It looks like this is failing to build:

ERROR: gzip-1.15-r0 do_package_qa: QA Issue: gzip: ELF binary /usr/bin/gzip=
.gzip has relocations in .text [textrel]
ERROR: gzip-1.15-r0 do_package_qa: Fatal QA errors were found, failing task=
.

https://autobuilder.yoctoproject.org/valkyrie/#/builders/59/builds/5217
https://autobuilder.yoctoproject.org/valkyrie/#/builders/20/builds/5139
https://autobuilder.yoctoproject.org/valkyrie/#/builders/65/builds/5152

Can you have a look at the issue?

Thanks,
Mathieu

--=20
Mathieu Dubois-Briand, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

