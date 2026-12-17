Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.3191.1797531879628704531
 for <openembedded-core@lists.openembedded.org>;
 Thu, 17 Dec 2026 10:24:40 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=LSopcCSZ;
 spf=pass (domain: smile.fr, ip: 209.85.128.41, mailfrom: yoann.congal@smile.fr)
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bd8494ac86so9368195e9.1
        for <openembedded-core@lists.openembedded.org>; Thu, 17 Dec 2026 10:24:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1797531878; x=1798136678; darn=lists.openembedded.org;
        h=in-reply-to:references:to:cc:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=hcPXw3lNaY6FyNLjy/kPabLkjFbwYXLB00XtQeVTX1A=;
        b=LSopcCSZapfO2S+95+slayZuSM8UARFxGCFNPLZXbaoQqzQ3eoN51F/sFvXtVyxnvo
         mrQcpJrPK0cik8nIChYiVqtOO+t8V1012eesA8bcX+8sB964SNkufQsd8upRCSWaJBeX
         rVYQ8MhCtOR0wHA4mhIeffM22ibUzo2/fsMtXXc+x1Orul1gDFx/jAaMdC7+YMmm0wuA
         JU4W9+Zyj2TKNQnyaHzPFXvx6wXmtI+iYGmGnVNKmMUaIdAQ39thHI0b/FZYmtaN7tmh
         jopcyIdrW5qsk+O9G+0s+/j33ZBEB6XW6EgO4yGz1j6ffisgse0lYIrzK+eEVQLzis6U
         ZiSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797531878; x=1798136678;
        h=in-reply-to:references:to:cc:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hcPXw3lNaY6FyNLjy/kPabLkjFbwYXLB00XtQeVTX1A=;
        b=Yh+ODu+oi+PAmK8snz3NbO+rPpc27L0YrIegUFqvvu+fy77Jj360LRGE5lw/Ic5pCU
         V6BcsFrqn3AuqEH8iyXjFZ6ziBqRzJcW5P4gOAQLrfrAjdGfRZnKGbmyjOb55IYYG5Y8
         aUHSKWd4iZqf/CikCDh0e6ZitdHFQN19gO0fSMiv+WL8KnbSazlh2I+rgbOIS0nn5FTc
         qqcj00yZfwDsc8aDuDQekOEC58yVskRGUVZCsO0Euudv2HzWylnjT9W8BQcsKm/o1ZBX
         oQdLcxYRpbJ//rPp3a3T/sMpkQGAxN3agIXtFGKEEjV9ZnTrFgI6bkgardy3jtBbsEBd
         X9JQ==
X-Forwarded-Encrypted: i=1; AL+hErG2WQtk965xJGOiMgEcI4oEIUWG6nFQKSwaH6M68rFqBr71DFSpPa7RdMm+wsUuHre2lr70ABzmhXr2I3WBlbZ56w==@lists.openembedded.org
X-Gm-Message-State: AB4q+uGPNUsJ54rqFojafwK/eKTPIFAM871xyRG4zyH3DLpJroBpDEYX
	aFeCkUn8ODRTeAWGQ7jD7gmu+Wr5ERaCTEIxgOohApO6m2naVIkOQQHqqEeWnp34VTo=
X-Gm-Gg: AZFdTZegxuIl7IUKN1h36+uTu0piDWiP/AgPE1DAicuYiD+YRQAYrL1S0DwjIAjXmgJ
	VteJK8H61+r5iooAY2arLBIHQyamiV8ZzHjxE/qzeJusrnLw00N8uYTUFKtWDFaUOrmVFaBS0Ee
	WqvdzsbJj7a26tUOQAd6mblsIOEzeQClYp3DyVknXIpPqKSkEwFjwddMp6w3Q1bgCD6yxSo7MxM
	m99vJLryhajrMea0k9QcKn43wycaGpxrQ9VJ8MY13WPZL1VUst1CSbc6oLJPMYyMihpZH6XyrLa
	ZgLYdyXhJdPuxg1L+GLvgVl3Fs3Cx0xT/rV7ya0ab0NMAZ4NkC818nntuCer2Waztn8SSvFD/0e
	OH3Vu9ngaM8djbinQxPqW1tciWou+nHDNyUzWYY8mcJmqtmT2/9mU8/KwLYwWxHLMRYjD+KpBk8
	d+5wqOFJpZB0thV/k6tGjtRiUkXvpFzmDg1sR3q6tGdQkVdHP7YB7vZVVk08yOkjThLkGxP9yHp
	QBnDRTcFhQheSTmEg6Uu6G/L7gc6SnYT7CXUyzsfeYQxeWYd98L6lNi2J62CirCzPAhjc96nXi6
	h3pw4JAgBqats+NJAaGlkUBJym1z0jfhMdQvDQai1JULTnBPzrFS6I+k4+dhLoe9/JG/M1dY123
	aWAyrace7vCMVD3nmkqMQBLXNKToRbkPRZ1ELUg==
X-Received: by 2002:a05:600c:a41:b0:4a1:88df:8a2a with SMTP id 5b1f17b1804b1-4bd9e11be54mr48546105e9.13.1797531877880;
        Thu, 17 Dec 2026 10:24:37 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from localhost (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfd2898sm224656855e9.12.2026.12.17.10.24.36
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 10:24:36 -0800 (PST)
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Thu, 17 Dec 2026 19:24:36 +0100
Message-Id: <DNN7VC3OC5LC.1VE8PH83ZJTV8@smile.fr>
Subject: Re: [OE-core] [scarthgap][PATCH 0/3] busybox: fix multiple High
 scored CVEs
From: "Yoann Congal" <yoann.congal@smile.fr>
Cc: <thomas.petazzoni@bootlin.com>
To: "Joao Marcos Costa" <joaomarcos.costa@bootlin.com>,
 <fabien.thomas@smile.fr>, <openembedded-core@lists.openembedded.org>
X-Mailer: aerc 0.20.0
References: <20261201155656.839273-1-joaomarcos.costa@bootlin.com>
 <DNMWF51EWOW4.1GEH6FW22YVI8@smile.fr>
 <3b688fef-e8e3-4277-b966-55fea673833a@bootlin.com>
 <DNMYNNFSCGQY.2PHZSKPYRH09H@smile.fr>
 <3f57832e-0c78-428f-9c21-5125a9f13e5d@bootlin.com>
In-Reply-To: <3f57832e-0c78-428f-9c21-5125a9f13e5d@bootlin.com>
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 17 Dec 2026 18:24:46 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253231

On Thu Dec 17, 2026 at 1:23 PM CET, Joao Marcos Costa wrote:
> Hello,
>
> On 12/17/26 12:11 PM, Yoann Congal wrote:
>> On Thu Dec 17, 2026 at 10:41 AM CET, Joao Marcos Costa wrote:
>>> Hello, Fabien
>>>
>>> On 12/17/26 10:26 AM, Fabien Thomas via openembedded-core wrote:
>>>> On Tue Dec 1, 2026 at 4:56 PM CET, Joao Marcos Costa via openembedded-=
core wrote:
>>>>> Hello,
>>>>>
>>>>> These patches come from fixes available in Busybox's mailing list, th=
at
>>>>> are not yet merged in master branch, hence the 'Upstream-Status: Pend=
ing'.
>>>>>
>>>>> They are, however, referenced by Debian's Security tracker and NVD,
>>>>> e.g.:
>>>>>
>>>>> https://security-tracker.debian.org/tracker/CVE-2026-38752 (Notes)
>>>>> https://nvd.nist.gov/vuln/detail/cve-2026-38752 (References to Adviso=
ries, Solutions, and Tools)
>>>>>
>>>>> Best regards,
>>>>>
>>>>> Jo=C3=A3o Marcos Costa (Schneider Electric) (3):
>>>>>     busybox: fix CVE-2026-38752
>>>>>     busybox: fix CVE-2026-38753
>>>>>     busybox: fix CVE-2026-38753
>>>>>
>>>>>    .../busybox/busybox/CVE-2026-38752.patch      | 85 +++++++++++++++=
++++
>>>>>    .../busybox/busybox/CVE-2026-38753.patch      | 57 +++++++++++++
>>>>>    .../busybox/busybox/CVE-2026-38755.patch      | 72 +++++++++++++++=
+
>>>>>    meta/recipes-core/busybox/busybox_1.36.1.bb   |  3 +
>>>>>    4 files changed, 217 insertions(+)
>>>>>    create mode 100644 meta/recipes-core/busybox/busybox/CVE-2026-3875=
2.patch
>>>>>    create mode 100644 meta/recipes-core/busybox/busybox/CVE-2026-3875=
3.patch
>>>>>    create mode 100644 meta/recipes-core/busybox/busybox/CVE-2026-3875=
5.patch
>>>>
>>>> Hi Jo=C3=A3o,
>>>>
>>>> Thanks for the series, and for the link to the Debian security tracker=
.
>>>>
>>>> This may answers the question Paul raised when Darsh sent these fixes =
for
>>>> master [1]. Could you join that discussion by replying there, with a l=
ink to
>>>> this Debian security tracker, so the master patches can move forward t=
oo?
>>>
>>> Done.
>>>
>>>>>> Once that is settled, these fixes will need to go through the newer =
branches
>>>> first. They have to be sent to Blacksail. They also have to be resent =
to
>>>> wrynose, because Yoann dropped them there [2].
>>>
>>> I can (re)send them for scarthgap, and send a series for blacksail.
>>> Regarding master and wrynose, I presume Darsh will take care of that.
>>=20
>> Hello,
>>=20
>> I would suggest that you follow these series closely and follow-up if
>> you don't see activity. Given the end-of-year period, there is a
>> non-small chance that this will be forgotten.
>>=20
>> Regards,
>
> I will do my best to send as much as I can until tomorrow, as speaking=20

Thanks! Submitted (with URLs) and cross-reference from Debian Security
Team is most likely the best we can do given the current maintenance
state of busybox. We can work with this.

> for myself I will be OOO until the end of January :)

Have a great holiday :)

Regards,
--=20
Yoann Congal
Smile ECS

