Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.2322.1798529185799725370
 for <openembedded-core@lists.openembedded.org>;
 Mon, 28 Dec 2026 23:26:26 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@bootlin.com header.s=dkim header.b=sL9fAhrL;
 spf=pass (domain: bootlin.com, ip: 185.171.202.116, mailfrom: mathieu.dubois-briand@bootlin.com)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id E844EC12D56;
	Tue, 29 Dec 2026 07:26:21 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 874B760772;
	Tue, 29 Dec 2026 07:26:22 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id C599011550051;
	Tue, 29 Dec 2026 08:26:19 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798529181; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=vKQskP+NS0f57XZTEPL5j/uva3G9UFzf6ZfKvegOPZI=;
	b=sL9fAhrLMhGZ3sEIPfy/zJliRcXZ5NpbF/HkwMWLudklIio+ujBL7rPy/yr4245KTy+Wa2
	5P67L6/2MLn8l2LDgFVeRvbBcANYnuPc/91oViCdIcpgzYdsh5vvArxOEZRVAfHe+UFSZW
	3DyQWkRJa2AwuncXckq0qJMKq5Kvk4XFLs6IEEh6KFnfbGZ1RqNIpHvHJxLX9i2Jy7r7Kz
	oJJmfj1Bil0qaRWcFP/qmILTcbx3myg4aIi9yfZ4U7wfcE0ypxSls46vASxCqoSmOctWXb
	dCQAna+b/i69N4Z7EtRbP8w5S9Z54cl1z0A41mKZBQOcRWkissd9rF5ZewGqcg==
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 29 Dec 2026 08:26:18 +0100
Message-Id: <DNX1DUGGTOPW.3JJR67J437186@bootlin.com>
From: "Mathieu Dubois-Briand" <mathieu.dubois-briand@bootlin.com>
To: "Babanpreet Singh" <bbnpreetsingh@gmail.com>
Subject: Re: [PATCH] kernel.bbclass: keep the sources when
 do_symlink_kernsrc reruns
Cc: "Etienne Cordonnier" <ecordonnier@snap.com>,
 <openembedded-core@lists.openembedded.org>, "Bruce Ashfield"
 <bruce.ashfield@gmail.com>, "Richard Purdie"
 <richard.purdie@linuxfoundation.org>, "Julien Stephan"
 <jstephan@baylibre.com>
X-Mailer: aerc 0.21.0-0-g5549850facc2
References: <20261114185527.6-1-bbnpreetsingh@gmail.com>
 <20261229013703.7-1-bbnpreetsingh@gmail.com>
In-Reply-To: <20261229013703.7-1-bbnpreetsingh@gmail.com>
X-Last-TLS-Session-Version: TLSv1.3
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 29 Dec 2026 07:26:33 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253785

On Tue Dec 29, 2026 at 2:37 AM CET, Babanpreet Singh wrote:
> Hi Mathieu,
>
> This was in master-next at the start of December, but it has since
> dropped out and isn't in master either. Did it break something? It
> still applies cleanly to master.
>
> Thanks,
> Baban

Hi Baban,

This patch is still in my branch. I do not remember the whole context,
but the review team had some doubts and will need to have a closer look
at this patch. The issue is we lack a bit of time to do that right now.

https://git.openembedded.org/openembedded-core-contrib/log/?h=3Dmathieu/mas=
ter-next&ofs=3D50

Thanks,
Mathieu

--=20
Mathieu Dubois-Briand, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

