Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.11956.1796297646302835281
 for <openembedded-core@lists.openembedded.org>;
 Thu, 03 Dec 2026 03:34:08 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@bootlin.com header.s=dkim header.b=RcO5gv0T;
 spf=pass (domain: bootlin.com, ip: 185.171.202.116, mailfrom: mathieu.dubois-briand@bootlin.com)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 47F79C0133E
	for <openembedded-core@lists.openembedded.org>; Thu,  3 Dec 2026 11:34:14 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id B0466604ED;
	Thu,  3 Dec 2026 11:34:02 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 2D07511EA1862;
	Thu, 03 Dec 2026 12:33:56 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796297638; h=from:subject:date:message-id:to:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=Amuh8NCEDyibuluegv69YFoygTem3FO/KUClv56GKxc=;
	b=RcO5gv0TyFAr0r+ywZCl5U+EBtr8qPKRS9PcngHaRa4g2XZdnLI4qoEqenqc1VWz7faxyd
	YyH43uxsYLJKdVhJt8NlsfCSZmEPwzR0lu/UDIJ/PLcJJE4DVqgx7vSWSt7WrQOw7kHMiB
	gckyQMA/pfay9uzQ8cZgFyTwyYn3f4P8L3TalJiBAIm7ArAECZXOBWUQs2MhbRX/Zlry91
	m3oWEUCHsKOl6g0gvTqdvBEjOyWdqIXhIpUNuFiUoPb9v/LAUusfnfc6UN+wUt5k0Sk39Z
	8Ey4xc1eUtTExvEW+lwpDQtPfaOmXWXaQfH5rNEfWfikZlKE9DFEudtbLz054g==
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Thu, 03 Dec 2026 12:33:55 +0100
Message-Id: <DNB2D9LL2ORC.1JUWTW3G655W7@bootlin.com>
From: "Mathieu Dubois-Briand" <mathieu.dubois-briand@bootlin.com>
To: <daiane.angolini@oss.qualcomm.com>,
 <openembedded-core@lists.openembedded.org>
Subject: Re: [OE-core] [PATCH] meta/conf/fragments/yocto/rm-work.conf: add
 fragment
X-Mailer: aerc 0.21.0-0-g5549850facc2
References: <20261127152712.3705004-1-daiane.angolini@oss.qualcomm.com>
In-Reply-To: <20261127152712.3705004-1-daiane.angolini@oss.qualcomm.com>
X-Last-TLS-Session-Version: TLSv1.3
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 03 Dec 2026 11:34:12 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251886

On Fri Nov 27, 2026 at 4:27 PM CET, Daiane Angolini via openembedded-core w=
rote:
> Add a fragment to enable rm_work with bitbake-config-build instead of
> adding it to INHERIT in the conf/local.conf.
>
> Tested by enabling and disabling the fragment.
>
> AI-Generated: Uses Claude Code
> Signed-off-by: Daiane Angolini <daiane.angolini@oss.qualcomm.com>

Hi Daiane,

Thanks for your patch.

> --- /dev/null
> +++ b/meta/conf/fragments/yocto/rm-work.conf

We did discuss this during the patch review, and we think it should be
moved to meta/conf/fragments/rm-work.conf, dropping the yocto/ folder,
as this is not Yocto specific.

Can you send a v2 with the file moved?

Thanks,
Mathieu

--=20
Mathieu Dubois-Briand, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

