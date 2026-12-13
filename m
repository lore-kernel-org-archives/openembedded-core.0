Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.51773.1797154614314862913
 for <openembedded-core@lists.openembedded.org>;
 Sun, 13 Dec 2026 01:36:55 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@bootlin.com header.s=dkim header.b=cjyAEaIw;
 spf=pass (domain: bootlin.com, ip: 185.171.202.116, mailfrom: mathieu.dubois-briand@bootlin.com)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id DF691C0A2A0;
	Sun, 13 Dec 2026 09:37:06 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 0BAE460887;
	Sun, 13 Dec 2026 09:36:51 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id F2C3411ED00DB;
	Sun, 13 Dec 2026 10:36:49 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797154610; h=from:subject:date:message-id:to:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=O3Keu7wkwyDui8ypxXtMl/RnwU544z3bP4KPJT6tKwU=;
	b=cjyAEaIw1I86f/2nldICVQjdLJEismxqv/YAAw+2RtwXUp0WFFBniz6TZnpQ01l1p36gZV
	BBbCRgwO0o+QtI8k5zs8CkeIewDg7WviyHVMyQ6Snq4NXYbY+M20FpSsbM2m7m5VnA+HWM
	O53s4P4wx4pVbSMKVWMe3LGQHYAL6IU9w8lg+EinGoHvY0O2e1L+CYONXZjJOlleLaNalV
	xaukac/oCJjpXb8/773iA9RbyDfdWbpZlWeuOgD7cidK8u4A2tS9GT57tl4f+xOvHZpkZb
	yeZ2IAQhpl+gnFAbeX1JrtVj6tomro7glrY0vJGamKM3I/TD1x9y2CqTthlhiA==
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Sun, 13 Dec 2026 10:36:49 +0100
Message-Id: <DNJI51UOQMTM.298RBSFT4070X@bootlin.com>
Subject: Re: [OE-core] [PATCH] unzip: remove recipe (moving to meta-oe)
From: "Mathieu Dubois-Briand" <mathieu.dubois-briand@bootlin.com>
To: <ross.burton@arm.com>, <openembedded-core@lists.openembedded.org>
X-Mailer: aerc 0.21.0-0-g5549850facc2
References: <20261211182042.2368768-1-ross.burton@arm.com>
In-Reply-To: <20261211182042.2368768-1-ross.burton@arm.com>
X-Last-TLS-Session-Version: TLSv1.3
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sun, 13 Dec 2026 09:37:04 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252711

On Fri Dec 11, 2026 at 7:20 PM CET, Ross Burton via openembedded-core wrote=
:
> Nothing in core uses unzip, now that unpacking is done with libarchive's
> bsdunzip.
>
> As this is a source of security issues and has been unmaintained since
> 2009, remove it from oe-core.
>
> Signed-off-by: Ross Burton <ross.burton@arm.com>
> ---

Hi Ross,

I'm not sure if I forgot to pick a patch or if more work is needed: it
looks like python still has a dependency on unzip:

ERROR: Nothing RPROVIDES 'unzip' (but /srv/pokybuild/yocto-worker/genericx8=
6-64/build/layers/openembedded-core/meta/recipes-devtools/python/python3_3.=
15.3.bb, /srv/pokybuild/yocto-worker/genericx86-64/build/layers/openembedde=
d-core/meta/recipes-extended/ltp/ltp_20260930.bb RDEPENDS on or otherwise r=
equires it)

https://autobuilder.yoctoproject.org/valkyrie/#/builders/4/builds/5222

Noting this, I will have a closer look at it tomorrow.

Thanks,
Mathieu

--=20
Mathieu Dubois-Briand, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

