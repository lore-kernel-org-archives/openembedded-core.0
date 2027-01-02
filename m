Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.6757.1798878292254823159
 for <openembedded-core@lists.openembedded.org>;
 Sat, 02 Jan 2027 00:24:53 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@bootlin.com header.s=dkim header.b=l4vV/iPw;
 spf=pass (domain: bootlin.com, ip: 185.246.85.4, mailfrom: mathieu.dubois-briand@bootlin.com)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 360914E405A6
	for <openembedded-core@lists.openembedded.org>; Sat,  2 Jan 2027 08:24:50 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id E84A7608CC;
	Sat,  2 Jan 2027 08:24:49 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 4EECB11550051;
	Sat, 02 Jan 2027 09:24:47 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798878289; h=from:subject:date:message-id:to:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=8TWYq2PbLzsWHINZ4OYLsnni6J4qzQ1f0WdULvr0VJE=;
	b=l4vV/iPwD/GQwsfLvkyK/91OGHqWg1TcYqt0hX+snDwnfvFsR+ir5xVTx0g2vSm3eQAwXj
	dVSVQYPNKD7T7mTYUb1lev5PbKcHBC1B56sB5bPfG326AVEQI6KHHCUdBF5kM6LhMWVHDG
	H9w/gj7Ot+6dHJMnW4n87njKNPcjzkYEIOlib+TjBqJTcx1/ak/GoYmlHy9eQjMVnLVDAv
	KARGLYF+ah2l093zYMLDULOwl8niIbLRVwWU7SxqIn+OaSPNmF3/Ihce95mOk0FBHjzZtg
	lvb3mSgngF6iAookT9DgayoUUOgoIGou0jFt+a7eFf1Mq1dRlLN58M5I5P8Mww==
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Sat, 02 Jan 2027 09:24:45 +0100
Message-Id: <DO0H4RS70OIF.2BYEZ94AKEJMM@bootlin.com>
Subject: Re: [OE-core] [PATCH v2 5/7] sqlite3: fix five FTS5 CVEs
From: "Mathieu Dubois-Briand" <mathieu.dubois-briand@bootlin.com>
To: <tim.orling@konsulko.com>, <openembedded-core@lists.openembedded.org>
X-Mailer: aerc 0.21.0-0-g5549850facc2
References: <DNYXPWHRIYC6.3CBPLAB461BBL@pbarker.dev>
 <20261231210431.3758095-2-tim.orling@konsulko.com>
In-Reply-To: <20261231210431.3758095-2-tim.orling@konsulko.com>
X-Last-TLS-Session-Version: TLSv1.3
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sat, 02 Jan 2027 08:24:56 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253924

On Thu Dec 31, 2026 at 10:04 PM CET, Tim Orling via openembedded-core wrote=
:
> Backport the upstream fixes for CVE-2026-152923, CVE-2026-154739,
> CVE-2026-154740, CVE-2026-154741 and CVE-2026-154742, as 3.55.0 is still
> the latest release. FTS5 is enabled in the default PACKAGECONFIG.
>
> The upstream commits change ext/fts5, so the patches apply the same
> changes to the sqlite3.c amalgamation. One commit fixes both
> CVE-2026-154740 and CVE-2026-154742.
>
> Tested on qemuarm64 with tests based on the upstream ones for all five
> CVEs, which fail without the patches. Build tested on qemux86-64.
>
> AI-Generated: Uses Claude Code (Claude Opus 5.6)
> Signed-off-by: Tim Orling <tim.orling@konsulko.com>
> ---
>

Hi Tim,

Thanks for the v2, but I can see the v1 was already merged.

Thanks,
Mathieu

--=20
Mathieu Dubois-Briand, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

