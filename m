Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.2150.1798528091442495338
 for <openembedded-core@lists.openembedded.org>;
 Mon, 28 Dec 2026 23:08:12 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@bootlin.com header.s=dkim header.b=Fwbw9d8q;
 spf=pass (domain: bootlin.com, ip: 185.246.85.4, mailfrom: mathieu.dubois-briand@bootlin.com)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 422FD4E41ADC;
	Tue, 29 Dec 2026 07:08:09 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 01B2C60772;
	Tue, 29 Dec 2026 07:08:09 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 08E8C1155006C;
	Tue, 29 Dec 2026 08:08:05 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798528088; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=a4cPj8RDS5xzqqgekOC7ise67FYTh6PcU4f59f3kzEE=;
	b=Fwbw9d8q9fjNFAdyuhi85NUWevLuaEAtOmvagfcvezbqfyXG38H2ZUsy93CxxrILSKE6rS
	a2700zj+w4oyO4GOFt5ffJh9ALdMH+5ykK+KEKGtKYUG3c64kjfpp4JkBMHUfioPZrUxeR
	UDM+Q8QxmR74jSGCP2JEnvic6LDXWeqZwj4ST97YxhtxnS6eqQ3foIB65mn59dcTsZbjwM
	9DWCQYUhfhL2TRvwzQVWGG8f5LUGYCD+u25LFqHSvn2tf6Yop7ujQG+BJNXWY6YfrE/D3c
	dmGV9oSJvu6/9KFGx6ps0GIcdA8OLiZoWn4Efj8L0l1ehGdV5oDCgs2XUUsnOA==
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 29 Dec 2026 08:08:04 +0100
Message-Id: <DNX0ZVVVBPA6.3FJVO7O2M2CZ3@bootlin.com>
Subject: Re: [OE-core] [PATCH v2 2/2] oeqa/selftest: fetch: test npm://
 fetch without nodejs-native
Cc: "Alexander Kanavin" <alex.kanavin@gmail.com>, "Richard Purdie"
 <richard.purdie@linuxfoundation.org>, "Thomas Perrot"
 <thomas.perrot@bootlin.com>, "Stefan Herbrechtsmeier"
 <stefan.herbrechtsmeier@weidmueller.com>, "Peter Marko"
 <peter.marko@siemens.com>, <stefano.tondo.ext@siemens.com>
From: "Mathieu Dubois-Briand" <mathieu.dubois-briand@bootlin.com>
To: <stondo@gmail.com>, <openembedded-core@lists.openembedded.org>
X-Mailer: aerc 0.21.0-0-g5549850facc2
References: <20261223132946.1179778-1-stondo@gmail.com>
 <20261223135701.1282937-1-stondo@gmail.com>
 <20261223135701.1282937-3-stondo@gmail.com>
In-Reply-To: <20261223135701.1282937-3-stondo@gmail.com>
X-Last-TLS-Session-Version: TLSv1.3
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 29 Dec 2026 07:08:13 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253784

On Wed Dec 23, 2026 at 2:57 PM CET, Stefano Tondo via openembedded-core wro=
te:
> From: Stefano Tondo <stefano.tondo.ext@siemens.com>
>
> Verify that npm:// SRC_URI entries do not add nodejs-native to
> do_fetch[depends] and that fetching and unpacking an npm:// recipe works
> in plain OE-Core without meta-oe.
>
> test_recipetool_create_npm and test_devtool_add_npm keep their meta-oe
> guard because scripts/lib/recipetool/create_npm.py still calls
> _ensure_npm() to run 'npm install' and 'npm shrinkwrap'.
>
> Signed-off-by: Stefano Tondo <stefano.tondo.ext@siemens.com>
> ---

Hi Stefano,

Thanks for your patch.

It looks like some selftest is failing on the autobuilder:

2026-12-27 20:54:20,335 - oe-selftest - INFO - buildoptions.SourceMirroring=
.test_yocto_source_mirror (subunit.RemotedTestCase)
2026-12-27 20:54:20,338 - oe-selftest - INFO -  ... FAIL
...
WARNING: npm-fetch-test-1.0.0-r0 do_fetch: Failed to fetch URL npm://regist=
ry.npmjs.org;package=3D@savoirfairelinux/node-server-example;version=3D1.0.=
0;sha512sum=3Df2dd7d88cb9a129fbb97eb87a8b5103bab24f783420fd7587f8000a355a12=
bf783f1263230afc588123958b73e36bb241f63eaf08119aac5aa2a870bc4de9223, attemp=
ting MIRRORS if available
ERROR: npm-fetch-test-1.0.0-r0 do_fetch: The URL: 'npm://registry.npmjs.org=
;package=3D@savoirfairelinux/node-server-example;version=3D1.0.0;sha512sum=
=3Df2dd7d88cb9a129fbb97eb87a8b5103bab24f783420fd7587f8000a355a12bf783f12632=
30afc588123958b73e36bb241f63eaf08119aac5aa2a870bc4de9223' is not trusted an=
d cannot be used
ERROR: npm-fetch-test-1.0.0-r0 do_fetch: Bitbake Fetcher Error: FetchError(=
'Unable to fetch URL from any source.', 'npm://registry.npmjs.org;package=
=3D@savoirfairelinux/node-server-example;version=3D1.0.0;sha512sum=3Df2dd7d=
88cb9a129fbb97eb87a8b5103bab24f783420fd7587f8000a355a12bf783f1263230afc5881=
23958b73e36bb241f63eaf08119aac5aa2a870bc4de9223')

https://autobuilder.yoctoproject.org/valkyrie/#/builders/29/builds/5382/ste=
ps/34/logs/stdio

I'm not sure if this is because of changes on the remote or issues
introduced by this patch. Can you have a look at this?

Thanks,
Mathieu

--=20
Mathieu Dubois-Briand, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

