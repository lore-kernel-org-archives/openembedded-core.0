Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.1181.1796764983316496054
 for <openembedded-core@lists.openembedded.org>;
 Tue, 08 Dec 2026 13:23:04 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@pengutronix.de header.s=20260414 header.b=bxZu/OWD;
 spf=pass (domain: pengutronix.de, ip: 185.203.200.13, mailfrom: a.fatoum@pengutronix.de)
Received: from [0.0.0.0] (ptz.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::77])
	(Authenticated sender: afa@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 4A31A201AF4;
	Tue, 08 Dec 2026 22:22:55 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796764975;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=a6/m9ooSm3Qt56VWnuRQ0LiOrunHfTyBNleRSzI/gpI=;
	b=bxZu/OWDM2Uw2jUmiS/+XWY4LZCDKQlp99nqhUUM9TA/I29PVqnKOyed/UGtY4XEPasj9A
	RvJgTXNipgPZ7YxAsrNiuei1XNMJMAfsk9OkJt4kJpawNAiMVwxHy0AayI8+MBeJBC4OPT
	cPQOvEc//9Iof25Dh+tO/5iUPLSL4rf4QiNl0GVmKYYzM9Bcw3Eozzn8+VdyezQC90Py6u
	GTdiQ95Rw1lB10oMIiyavhl2KIG9SjgonPpZhG8M96rCxuBB9ER7BK5kmgQS6/Qvj8kK0m
	/d7kXtBviaOP/l8noH23WMToNiyFTvpZv+8774PUxt1UJBbZBqj+JFLy7/Q8Ug==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796764975;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=a6/m9ooSm3Qt56VWnuRQ0LiOrunHfTyBNleRSzI/gpI=;
	b=OwhbDmfSLAsfyytARCTG3bqEjzx2vsdx1r70XsuYWI90PwxS4U3R+h1U5WChS7fZEufw6a
	M/X9ltZ6Jrj7LBCa29FbPvhFo8wLkNO5E2xlY4DO85Nyswp7ofCwPYlTmt2aWVQSEpwcBQ
	HCbY4QqxHv7gRA+Dqpk6Cb+FiERm4/POrOgr8SqUKF4b922fdOXGtPo1b8MypYguVMtkF4
	ilFrQzsH7tNTzhhnNqhYkyExgapkDYhjX38ik12ggiWgmisx8TlIIroYpqyL2mukwq3ihh
	kzLQPf+ELbG5PcVWMB8c6CEeqUMr9wsrhhpSrR4raeceHKuNOCc7U3RHUD7d9g==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=afa@pengutronix.de smtp.mailfrom=a.fatoum@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796764975; a=rsa-sha256;
	cv=none;
	b=AX/7I/GKbjNCCM9zMAep+UEpOZ1Riv94KmKZEi939gWjLinkrJyHbaBsciNR8mAAxbsMa3
	Nzy2JSsxGqjb2J/rB1Oof7p9iraV9/S/mck7WSiOctzbjUtgjxXvqs4ljoIEzImNvBkfMq
	9C7j8inx+Wlu+F276ZnwC5/PSAGJD9VMCQhddya7ZxaTzDXlZtwbp8y1OZtXTDcEkhStI3
	SHXu/JZCxd8Xpe+H0kTZYM1magDrUawTzmzru+PVK7Ya+gQATQF5mGvm7UsUp/wcXgPbDh
	rSdNIPbBr3zYQDAy7SAzKpf6w62MJcbe2/ApMsHO0WOTQhgL0DDU4fBEfAtZ3g==
Message-ID: <03f4ffa5-e2f0-44bd-afa9-c18e51134297@pengutronix.de>
Date: Tue, 8 Dec 2026 22:22:54 +0100
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [OE-core] [PATCH 18/30] barebox-tools: upgrade 2026.09.0 ->
 2026.11.0
To: Jaipaul Cheernam <jaipaul.cheernam@est.tech>,
 openembedded-core@lists.openembedded.org
References: <20261208112600.18869-1-jaipaul.cheernam@est.tech>
 <20261208112600.18869-19-jaipaul.cheernam@est.tech>
Content-Language: en-US, de-DE, de-BE
From: Ahmad Fatoum <a.fatoum@pengutronix.de>
In-Reply-To: <20261208112600.18869-19-jaipaul.cheernam@est.tech>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 08 Dec 2026 21:23:12 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252308

Hello Jaipaul,

Thanks for taking care of this!

On 12/8/26 12:25 PM, Jaipaul Cheernam wrote:
> ReleaseInfo: https://github.com/barebox/barebox/blob/v2026.11.0/Documentation/migration-guides/migration-2026.11.0.rst

Just a nitpick: These are the migration notes. The release notes are:
https://github.com/barebox/barebox/releases/tag/v2026.11.0

But no need to resend just for that.

> Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>

Reviewed-by: Ahmad Fatoum <a.fatoum@pengutronix.de>

Cheers,
Ahmad

> ---
>  meta/recipes-bsp/barebox/barebox-common.inc | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
> 
> diff --git a/meta/recipes-bsp/barebox/barebox-common.inc b/meta/recipes-bsp/barebox/barebox-common.inc
> index d94798193b3..f0924e3e8ef 100644
> --- a/meta/recipes-bsp/barebox/barebox-common.inc
> +++ b/meta/recipes-bsp/barebox/barebox-common.inc
> @@ -3,6 +3,6 @@ SECTION = "bootloaders"
>  
>  LIC_FILES_CHKSUM = "file://COPYING;md5=f5125d13e000b9ca1f0d3364286c4192"
>  
> -PV = "2026.09.0"
> +PV = "2026.11.0"
>  SRC_URI = "https://barebox.org/download/barebox-${PV}.tar.bz2"
> -SRC_URI[sha256sum] = "491b504c8a79b5a4e30c419b824916b7329bad8abfe34987ba066bafa1fbcfc5"
> +SRC_URI[sha256sum] = "81e10862fd4178aa10d8704e98f023c47ed7d1597f15e31d04e369599e1bd160"
> 
> 
> 
> -=-=-=-=-=-=-=-=-=-=-=-
> Links: You receive all messages sent to this group.
> View/Reply Online (#252277): https://lists.openembedded.org/g/openembedded-core/message/252277
> Mute This Topic: https://lists.openembedded.org/mt/122652361/4830399
> Group Owner: openembedded-core+owner@lists.openembedded.org
> Unsubscribe: https://lists.openembedded.org/g/openembedded-core/unsub [a.fatoum@pengutronix.de]
> -=-=-=-=-=-=-=-=-=-=-=-
> 

-- 
Pengutronix e.K.                  |                             |
Steuerwalder Str. 21              | http://www.pengutronix.de/  |
31137 Hildesheim, Germany         | Phone: +49-5121-206917-0    |
Amtsgericht Hildesheim, HRA 2686  | Fax:   +49-5121-206917-5555 |

