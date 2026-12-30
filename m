Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.17195.1798645139000369446
 for <openembedded-core@lists.openembedded.org>;
 Wed, 30 Dec 2026 07:39:00 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@bootlin.com header.s=dkim header.b=irm/eQxk;
 spf=pass (domain: bootlin.com, ip: 185.246.85.4, mailfrom: mathieu.dubois-briand@bootlin.com)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id E996D4E41B48
	for <openembedded-core@lists.openembedded.org>; Wed, 30 Dec 2026 15:38:56 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 9DE45604C9;
	Wed, 30 Dec 2026 15:38:56 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 17B5E11550077;
	Wed, 30 Dec 2026 16:38:50 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798645132; h=from:subject:date:message-id:to:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=xtnygI632lSOrjPLdRbZlypZj4SBr3P4672mQKFKMLs=;
	b=irm/eQxk5R+XBZA+Ru8FHaS9awV2KvGw2evI8CTD5J3C5Nn5KBcJvpgU7XL0qJiPf8psm2
	E0fF33ZPcljopfymtAzQDV/u0wCGFE2Y5NgvApIQwVMZj4+TooNj0S5FpAK6bHsnD4fymq
	AthOgZ2Mf/L7IG/eovYowU96ecfHbqZyZBXlhDCZJejfLIn2hqOy3Hf9q/46A9jsuRyhC1
	cnv8F+MR/Rd0zGP8Cwm9rEfSUH1q4IK9Zq2OFT6It9mQrJAFUsbszXlR+D1XKNaVuoxWS0
	mzqEKVoVFDuerq/SobsmYZaKhQ8WE5/XT8CFqoPTsdF0+/ewmE11/t3kjoL1/w==
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Wed, 30 Dec 2026 16:38:50 +0100
Message-Id: <DNY6HHQKMQGV.20KK7PH9FAYB@bootlin.com>
To: <ankur.tyagi85@gmail.com>, <openembedded-core@lists.openembedded.org>
Subject: Re: [OE-core][PATCH 11/14] mtools: upgrade 4.0.50 -> 4.0.51
From: "Mathieu Dubois-Briand" <mathieu.dubois-briand@bootlin.com>
X-Mailer: aerc 0.21.0-0-g5549850facc2
References: <20261230091013.1040055-1-ankur.tyagi85@gmail.com>
 <20261230091013.1040055-11-ankur.tyagi85@gmail.com>
In-Reply-To: <20261230091013.1040055-11-ankur.tyagi85@gmail.com>
X-Last-TLS-Session-Version: TLSv1.3
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 30 Dec 2026 15:39:00 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253863

On Wed Dec 30, 2026 at 10:10 AM CET, Ankur Tyagi via openembedded-core wrot=
e:
> From: Ankur Tyagi <ankur.tyagi85@gmail.com>
>
> Improvements since the 4.0.50 release are:
> - Minor manpage fixes (contributed by manpage-l10n project)
> - Fixes for dealing with edge cases and bad input
>
> Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
> ---

Hi Ankur,

Thanks for the upgrade.

It looks like some patch is not applying correctly after the upgrade:

ERROR: mtools-native-4.0.51-r0 do_patch: Applying patch '/srv/pokybuild/yoc=
to-worker/genericx86-64/build/layers/openembedded-core/meta/recipes-devtool=
s/mtools/mtools/disable-hardcoded-configs.patch' on target directory '/srv/=
pokybuild/yocto-worker/genericx86-64/build/build/tmp/work/x86_64-linux/mtoo=
ls-native/4.0.51/sources/mtools-4.0.51'
CmdError('quilt --quiltrc /srv/pokybuild/yocto-worker/genericx86-64/build/b=
uild/tmp/work/x86_64-linux/mtools-native/4.0.51/recipe-sysroot-native/etc/q=
uiltrc push', 1, 'stdout: Applying patch disable-hardcoded-configs.patch
patching file config.c
Hunk #1 FAILED at 849.
1 out of 1 hunk FAILED -- rejects in file config.c

https://autobuilder.yoctoproject.org/valkyrie/#/builders/4/builds/5297

Can you have a look at the issue?

Thanks,
Mathieu

--=20
Mathieu Dubois-Briand, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

