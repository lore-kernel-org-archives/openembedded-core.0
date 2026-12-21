Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.47416.1797849510811947103
 for <openembedded-core@lists.openembedded.org>;
 Mon, 21 Dec 2026 02:38:31 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@bootlin.com header.s=dkim header.b=TfQe5YCE;
 spf=pass (domain: bootlin.com, ip: 185.246.85.4, mailfrom: antonin.godard@bootlin.com)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 82A694E41A73
	for <openembedded-core@lists.openembedded.org>; Mon, 21 Dec 2026 10:38:28 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 5694C60360;
	Mon, 21 Dec 2026 10:38:28 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 93459103C10DB;
	Mon, 21 Dec 2026 11:38:26 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797849508; h=from:subject:date:message-id:to:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=X3aD5y+dpUvvwHSWVmcSxiwOvTAesqdzQ9cRPQzsTNE=;
	b=TfQe5YCEGLdwScV5KOoKk+hSAcv7YjpMAISMjrmhxoHXhWKJY7Bid2fgtzoSUtkb4Sfgl0
	KTozMtc7PhyxHfDJlYcDUPONd/Qv73hzMf5MSZa7BoIN3sLo05GAQcpWtp60u+9sUoE5fh
	jiBRhmJjeGpHHgYcTv/CFkqviih79JLAOMxiWmZgzonQh4br7bcsTtDMWmz2xRLqfp7WnM
	RU22GOjgbdc2SGERw2ejuDfeozdQuK7CiSUUSIDSfcctcY4BJGAvVx6qlp6C6dwFI9Pa0X
	lqADCrqegqDthPWuvSyVscMlFV+pbXbKmbSivi9v+fMbU9JnM+pBp5biEkd8jg==
Content-Type: text/plain; charset=UTF-8
Date: Mon, 21 Dec 2026 11:38:25 +0100
Message-Id: <DNQCGL14QPPP.229G8LO15U8RX@bootlin.com>
Subject: Re: [OE-core] [PATCH v2 0/4] Add support for multiple kernels in
 FIT images
From: "Antonin Godard" <antonin.godard@bootlin.com>
To: <vgharaee@gmail.com>, <openembedded-core@lists.openembedded.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
References: <20261020133551.90185-1-vgharaee@gmail.com>
In-Reply-To: <20261020133551.90185-1-vgharaee@gmail.com>
X-Last-TLS-Session-Version: TLSv1.3
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 21 Dec 2026 10:38:42 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253451

Hi,

This made it to master. Can you please document these additions to yocto-do=
cs?

Specifically, the new FIT_KERNELS/FIT_CONFIGS variable in the variable
glossary[1]. And anything else you think is important to document to unders=
tand
how to use this feature.

You need to subscribe to https://lists.yoctoproject.org/g/docs and send you=
r
patches to docs@lists.yoctoproject.org.

[1]: https://git.yoctoproject.org/yocto-docs/tree/documentation/ref-manual/=
variables.rst

Thanks!
Antonin
