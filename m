Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.51479.1797153154702111437
 for <openembedded-core@lists.openembedded.org>;
 Sun, 13 Dec 2026 01:12:35 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@bootlin.com header.s=dkim header.b=zpCBBoYc;
 spf=pass (domain: bootlin.com, ip: 185.246.85.4, mailfrom: mathieu.dubois-briand@bootlin.com)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 508A34E41943
	for <openembedded-core@lists.openembedded.org>; Sun, 13 Dec 2026 09:12:32 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 1381860887
	for <openembedded-core@lists.openembedded.org>; Sun, 13 Dec 2026 09:12:32 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 6EC5211ED0D98;
	Sun, 13 Dec 2026 10:12:30 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797153151; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=491y2v5B+xOiPjgbKzI7puo5ZLXveh9SMBbAqatc2Bo=;
	b=zpCBBoYcjwnGlsvNmhMXDC5iIJ/YBnBpsrQ8viFQUOVSL32gGwSEu9aPg1AxM6ZpbSoKYA
	N1DeDORSJxgtZe77eZtS0t7yYpg4i1Qnfoxdy+hs+AXyjNweJyotQe1WK3Cx8A0eGJKqas
	q6446KXEueaFK17En/e4l4Fhc+q6f2rzcPoBC/8VJ18j63/NrtxckcMxzGUfD8mExLyuai
	IGr2OuCCmmPXjohkTTTRHtVfv4lK6izFT9up6mMjO6+9NnQGW5m0kGfmJpFNksaZPI9jeE
	Z8I6lRt1MZBkQedRplECMtkV1iW3H7/mM05BoDeb3D0vNhn6OHe/WKEvCU7qVw==
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Sun, 13 Dec 2026 10:12:28 +0100
Message-Id: <DNJHMF3I0VPZ.1R5HXGM6UIL7T@bootlin.com>
Subject: Re: [OE-core] [PATCH] scripts: add opt-in auto-completion for most
 scripts
Cc: "Thomas Petazzoni" <thomas.petazzoni@bootlin.com>
From: "Mathieu Dubois-Briand" <mathieu.dubois-briand@bootlin.com>
To: <antonin.godard@bootlin.com>, <openembedded-core@lists.openembedded.org>
X-Mailer: aerc 0.21.0-0-g5549850facc2
References: <20261211-argcomplete-v1-1-2825dd32cd83@bootlin.com>
In-Reply-To: <20261211-argcomplete-v1-1-2825dd32cd83@bootlin.com>
X-Last-TLS-Session-Version: TLSv1.3
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sun, 13 Dec 2026 09:12:44 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252709

On Fri Dec 11, 2026 at 2:32 PM CET, Antonin Godard via openembedded-core wr=
ote:
> After BitBake commit [1], we have a helper function to autocomplete
> scripts using argcomplete, an opt-in completion helper for bash/zsh.
> Like BitBake programs, add the call to the helper to provide automatic
> completion when argcomplete is installed and configured.
>
> [1]: https://git.openembedded.org/bitbake/commit/?id=3D8f33e52a1a2205c6df=
d26368239f1bada868bd6b
>
> Signed-off-by: Antonin Godard <antonin.godard@bootlin.com>
> ---

Hi Antonin,

Thanks for your patch.

We are seeing some failures with these changes:

ERROR: core-image-full-cmdline-1.0-r0 do_rootfs: [log_check] core-image-ful=
l-cmdline: found 1 error message in the logfile:
[log_check] ModuleNotFoundError: No module named 'bb'. Did you mean: 'bdb'?

https://autobuilder.yoctoproject.org/valkyrie/#/builders/4/builds/5204

Can you have a look at the issue?

Thanks,
Mathieu

--=20
Mathieu Dubois-Briand, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

