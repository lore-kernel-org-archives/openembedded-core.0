Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.51590.1797865109779467961
 for <openembedded-core@lists.openembedded.org>;
 Mon, 21 Dec 2026 06:58:30 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@bootlin.com header.s=dkim header.b=ia+YE1m4;
 spf=pass (domain: bootlin.com, ip: 185.246.84.56, mailfrom: antonin.godard@bootlin.com)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 8E2B61A1B65
	for <openembedded-core@lists.openembedded.org>; Mon, 21 Dec 2026 14:58:27 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 5370D60360
	for <openembedded-core@lists.openembedded.org>; Mon, 21 Dec 2026 14:58:27 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 85A0E103C0F9C;
	Mon, 21 Dec 2026 15:58:22 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797865102; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=55zWL5G/zI2HxAVVrZErKxftk77Ws5v+PLRo8gZrayM=;
	b=ia+YE1m4FaRsdZGJhBHk9ZCgE2XE4RAtzmz2NBLgTcHCCU3YYsiy2E55+EKsUImWvR8irx
	K+Htv9yCTXdytUGCSV+soeKxmDBrJZBTKTw82VubmDSMp5XzUSZn2H0FfM4dzflwGtfzB6
	YZQDvcz3v+5UF1unruorgVOF6gePF2S3AKFHU2DzhU+m3iaKRzrSODvBM7tIoGyjbgJ865
	ct4mHpUZ4pI6ZZI3n6ju/gqpEQojNWjnExGpqIhLDTW7OS6aytHcCZe8p3Z6NLrSjhV50+
	b20PeKpjh2RvmGIk2mZ1Pt+vMEFHdbJwNaYHGGdhLA13ihqNLV572mbrO7KY9A==
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 21 Dec 2026 15:58:22 +0100
Message-Id: <DNQHZLSP2JNY.3CU4GIY6KLLRJ@bootlin.com>
Cc: "Thomas Petazzoni" <thomas.petazzoni@bootlin.com>, "Antonin Godard"
 <antonin.godard@bootlin.com>
From: "Antonin Godard" <antonin.godard@bootlin.com>
To: <openembedded-core@lists.openembedded.org>
Subject: Re: [PATCH 1/2] scripts/contrib: add convert-boolean-variables to
 help convert to booleans
References: <20261221-identify-boolean-variables-v1-0-0e25149d5c07@bootlin.com> <20261221-identify-boolean-variables-v1-1-0e25149d5c07@bootlin.com>
In-Reply-To: <20261221-identify-boolean-variables-v1-1-0e25149d5c07@bootlin.com>
X-Last-TLS-Session-Version: TLSv1.3
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 21 Dec 2026 14:58:38 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253478

On Mon Dec 21, 2026 at 3:55 PM CET, Antonin Godard wrote:
> In order to have a way to keep track of converted boolean variables, add
> a contrib script that helps users converting layers to use the new
> syntax. It uses regular expressions to try and find occurrences of the
> old syntax, and tries to give a suggestion for how to switch to the new
> value. It also tries to avoid matching false-positives: PACKAGECONFIG
> freeform flash, inline Python expressions or variables referencing others=
.
>
> The script can also be used to keep track of newly converted variables
> as they get converted.

Small typo noticed after sending...

> Example output for meta-virtualization as of writing:
                                        ^ "and meta-openembedded"

Antonin
