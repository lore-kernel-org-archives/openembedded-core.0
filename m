Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.22103.1796913529988733351
 for <openembedded-core@lists.openembedded.org>;
 Thu, 10 Dec 2026 06:38:51 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@bootlin.com header.s=dkim header.b=uDSCzcAB;
 spf=pass (domain: bootlin.com, ip: 185.171.202.116, mailfrom: mathieu.dubois-briand@bootlin.com)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 4B694C08CBF;
	Thu, 10 Dec 2026 14:39:02 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id BC524604ED;
	Thu, 10 Dec 2026 14:38:47 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 6F4E311ED128B;
	Thu, 10 Dec 2026 15:38:44 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796913527; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=t6VWrmdB/3eMNeAFEHZkgbUDY+lYX4meX9+FagfwIQA=;
	b=uDSCzcABpQEnO4XRUVCYy6kDR7XXu0tLi8EB4lGI32m1vlbrhRKkZfVGdC+FsZ/xReN37/
	pIeMKjvHXbA9fBS7bvzDbQNkxMWjgg90zglXR5l4QmNHSKcZLb42IuVv7SKFbkZSeX0Z9v
	GVnzztzmy64pgQapUB8ykpM51lyS7v5REsKyjzqmaegxn+Ap+AxYf/5ybnQEiGHUEf84OW
	+S+aMmlmB493vMFJSrc9CwfhZhcJPzot6GT/TBMmWNF7pmqtqqBuihtW6SqygSuDnOe2wr
	8ELE3w/SNOJtscs6G8pbCbZQIqLXIwXXQHBFp6bpWK7e/ikCtJ90CTem44i0fQ==
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Thu, 10 Dec 2026 15:38:43 +0100
Message-Id: <DNH4OKT2DJDQ.2ONGIW7DJ8V86@bootlin.com>
Subject: Re: [OE-core] [PATCH] pipewire: enable bluez-lc3 codec
 PACKAGECONFIG
Cc: <khem.raj@oss.qualcomm.com>, <richard.purdie@linuxfoundation.org>,
 "Kumar Anurag" <kumar.singh@oss.qualcomm.com>
From: "Mathieu Dubois-Briand" <mathieu.dubois-briand@bootlin.com>
To: <kumaranu@qti.qualcomm.com>, <openembedded-core@lists.openembedded.org>
X-Mailer: aerc 0.21.0-0-g5549850facc2
References: <20261210061159.467692-1-kumaranu@qti.qualcomm.com>
In-Reply-To: <20261210061159.467692-1-kumaranu@qti.qualcomm.com>
X-Last-TLS-Session-Version: TLSv1.3
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 10 Dec 2026 14:38:58 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252544

On Thu Dec 10, 2026 at 7:11 AM CET, Kumar Anurag Singh via openembedded-cor=
e wrote:
> From: Kumar Anurag <kumar.singh@oss.qualcomm.com>
>
> The bluez-lc3 PACKAGECONFIG flag is already defined in this recipe
> (mapping to -Dbluez5-codec-lc3) but is never turned on, so the LC3
> Bluetooth codec is never built even when 'bluetooth' is in
> DISTRO_FEATURES.
>
> Add bluez-lc3 alongside bluez when bluetooth is enabled, so LC3 is
> available out of the box for Bluetooth audio devices that support it,
> the same way it previously was in meta-openembedded before the
> pipewire recipe moved here.
>
> Signed-off-by: Kumar Anurag <kumar.singh@oss.qualcomm.com>
> ---

Hi Kumar,

Thanks for your patch.

I'm sorry, you can't just enable bluez-lc3 here: this is adding a
dependency on liblc3, which is in meta-oe. So if we want to enable lc3,
either we need to import liblc3 in oe-core (I'm not sure of the whole
complexity) or find another way to enable it.

Thanks,
Mathieu


--=20
Mathieu Dubois-Briand, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

