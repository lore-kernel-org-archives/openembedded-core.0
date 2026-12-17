Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.17094.1797499577688478567
 for <openembedded-core@lists.openembedded.org>;
 Thu, 17 Dec 2026 01:26:18 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=D51F8Rkk;
 spf=pass (domain: smile.fr, ip: 209.85.128.52, mailfrom: fabien.thomas@smile.fr)
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bd88ecdb6cso4828995e9.0
        for <openembedded-core@lists.openembedded.org>; Thu, 17 Dec 2026 01:26:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1797499576; x=1798104376; darn=lists.openembedded.org;
        h=in-reply-to:references:cc:to:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=fzSVeDCVIsHn8JHSVnKDT9pP+XOOQjeDbAP3owh+FoY=;
        b=D51F8Rkk8xV2CzKh1PqnGmsi9xwvN/g/KVBzqHYETb9AY0d8BauqDf4mAQjaY39JIn
         cL07XqzUGAPg/IHTkvHjI/E8Qhb1+OGX8ePwmw+QbuhjHsKclyUOcd1ruEhGuEueL3wV
         F2DHKVqrDEj4PMsGd124bljkjekBBXwQMcHJZfXMD5gT2sGox7ZTqhadqhV2jogvjSnq
         XT4xTsBHg/sPmXtO0U7C8hmRNjsH+5f9Uaz7aK4DqEtMarD9CrdC8NjfToLj02QMxX2g
         iAKD4oRIG1rXCPLcKnyu04i716gEYebOwIZcxobUkBVgxvifu3GHU50o/uvaUT7VDpOJ
         95vQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797499576; x=1798104376;
        h=in-reply-to:references:cc:to:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fzSVeDCVIsHn8JHSVnKDT9pP+XOOQjeDbAP3owh+FoY=;
        b=svAPaoss5MDUmiHhzauXriIlIf5i+BVbls5LvCJvICtqt7Vhd9Qt3qrO16E+fTMUlI
         zMQfUsSfPTGdxAI3DDQjz6jA5E9Gz6yS9czSkQYrAh9KSWQ0QvKbjEerEMLZXb9BLyaB
         k2qhM8mCygOFsTnSlC+UhFnozMND9wQKu9Co8qZUkQRORIlWo/LFyHzNv2DjkU7AT1nz
         YbulAnROiLiAbqT13JdoQ83XB4fa6meerxw75x1unrLtVncXlcSMqH0FsHJ/px3jRce5
         GcHuw8LfDLjQ6f3D1NbNWRDWBPmbbqFYnNs8yQK/FcgH0vWVBPYJTmMCSRt/+lE9nW2p
         rpDg==
X-Forwarded-Encrypted: i=1; AL+hErGfj+goFdl7ez/cJeXo6AHDl7rM18uBXZlIXJMm1DwdFOC1m6Het3QnmhimMPNQiGigL1TeQ6PD3NXF+jFiQ97nNA==@lists.openembedded.org
X-Gm-Message-State: AB4q+uEtNCf5CrUyqR5+lhGmV75dWGOegqomciExn3qUHU9AB/EUDDjL
	cRdnWUrmp0QnbsMqZtVRkSI/lFAj+v2VTYzXmz2Mk8sTwbUdL8nmB4WlDZAtnHIBliU=
X-Gm-Gg: AZFdTZcdRaTw0xqCUkIlEL5HXlb8a5mXwj3Mqsdg+J/x0iDHwvfq8v8jcble4wheM5z
	I2UXtkKoJCTvEkBQV3Vh5P0Y1yv3pY12Ojkh6/3T/wQGEJCBTQGU41CxW2As9TRD4AgtAkB5PKZ
	nHfzXLCl5xPZzz2tow15lJD/EdzYTH1Yw2uemJJiv41EkmsLkMwh1ngxSQaE7QHi0bGnYiUGZdE
	vNAYjovS/B9ZAVLcBy74l21IPeP/eogZU3AehjGvAIm60LyN2f0BoXDyDJ0GQRMZWuB+dQqVHCD
	pnUw/xnWkdbLbglFucptKQ5FPWHKUO+ZX+K5iuXycjtdrFyHxa9qF/lC2e2HzUbAojZFVOfLvFN
	lMI1CfMTWGGP3pFakw7EtpyT4DMt8rtcjWwuwy6/aPr7ENTwnYai7nuxhr054sGVdcPlZzgRH9M
	BH/P8pgnF3RpbQXjGsywRMOfpp1khY+nLwk5Fi1q7L2bbD1U2AW22oCBolWhsQ2BmBLdbZn3ty+
	Km31z2TU3LTiBAIV0htlgFikQIpAXvU7qSeWom9EWmb+XSv6XzA0J18DDTcC5YlWjHGvsm4iaCY
	Rrk/10meUXIKTBi8QuuLsjNtkSSLKbJhuEiOR3wPcedzeur2pQlj/5utvUjP593OQlDRipt6wyE
	44t1DbxOIbKW3l8gjyCdSvqyZ8tPdbj0bZw6vs9Q/e/TdfCBJvXoGjC0GRVXTz+SL89IigjKRPT
	v2dJJCZzXrWtGpIt8tebsvsX2pyUOPs60GoqgF3e7nN6RxJW7xK3+CRQ==
X-Received: by 2002:a05:600c:4e90:b0:4bc:319b:358 with SMTP id 5b1f17b1804b1-4bd9e0b405fmr20895035e9.6.1797499576145;
        Thu, 17 Dec 2026 01:26:16 -0800 (PST)
Return-Path: <fabien.thomas@smile.fr>
Received: from localhost (static-css-ccs-204145.business.bouyguestelecom.com. [176.157.204.145])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bd7ec72sm250132255e9.2.2026.12.17.01.26.15
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 01:26:15 -0800 (PST)
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Thu, 17 Dec 2026 10:26:15 +0100
Message-Id: <DNMWF51EWOW4.1GEH6FW22YVI8@smile.fr>
Subject: Re: [OE-core] [scarthgap][PATCH 0/3] busybox: fix multiple High
 scored CVEs
From: "Fabien Thomas" <fabien.thomas@smile.fr>
To: <joaomarcos.costa@bootlin.com>,
 <openembedded-core@lists.openembedded.org>
Cc: <thomas.petazzoni@bootlin.com>, <yoann.congal@smile.fr>
X-Mailer: aerc 0.22.0
References: <20261201155656.839273-1-joaomarcos.costa@bootlin.com>
In-Reply-To: <20261201155656.839273-1-joaomarcos.costa@bootlin.com>
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 17 Dec 2026 09:26:19 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253166

On Tue Dec 1, 2026 at 4:56 PM CET, Joao Marcos Costa via openembedded-core =
wrote:
> Hello,
>
> These patches come from fixes available in Busybox's mailing list, that
> are not yet merged in master branch, hence the 'Upstream-Status: Pending'=
.
>
> They are, however, referenced by Debian's Security tracker and NVD,
> e.g.:
>
> https://security-tracker.debian.org/tracker/CVE-2026-38752 (Notes)
> https://nvd.nist.gov/vuln/detail/cve-2026-38752 (References to Advisories=
, Solutions, and Tools)
>
> Best regards,
>
> Jo=C3=A3o Marcos Costa (Schneider Electric) (3):
>   busybox: fix CVE-2026-38752
>   busybox: fix CVE-2026-38753
>   busybox: fix CVE-2026-38753
>
>  .../busybox/busybox/CVE-2026-38752.patch      | 85 +++++++++++++++++++
>  .../busybox/busybox/CVE-2026-38753.patch      | 57 +++++++++++++
>  .../busybox/busybox/CVE-2026-38755.patch      | 72 ++++++++++++++++
>  meta/recipes-core/busybox/busybox_1.36.1.bb   |  3 +
>  4 files changed, 217 insertions(+)
>  create mode 100644 meta/recipes-core/busybox/busybox/CVE-2026-38752.patc=
h
>  create mode 100644 meta/recipes-core/busybox/busybox/CVE-2026-38753.patc=
h
>  create mode 100644 meta/recipes-core/busybox/busybox/CVE-2026-38755.patc=
h

Hi Jo=C3=A3o,

Thanks for the series, and for the link to the Debian security tracker.

This may answers the question Paul raised when Darsh sent these fixes for
master [1]. Could you join that discussion by replying there, with a link t=
o
this Debian security tracker, so the master patches can move forward too?

Once that is settled, these fixes will need to go through the newer branche=
s
first. They have to be sent to Blacksail. They also have to be resent to
wrynose, because Yoann dropped them there [2].

Only after that can I accept them for scarthgap. But one thing to fix thoug=
h:=20
3/3 has the wrong subject, "busybox: fix CVE-2026-38753",=20
while it actually fixes CVE-2026-38755.

Regards,

[1] https://lore.kernel.org/all/DMXEDBPVHWXK.3PLBST96AJJVE@pbarker.dev/
[2] https://lore.kernel.org/all/DM8WCGGVI4ZL.3I5WIFP214YLF@smile.fr/
--=20
Fabien Thomas
Smile

