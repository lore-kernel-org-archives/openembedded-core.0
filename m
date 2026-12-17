Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.18509.1797505886528231376
 for <openembedded-core@lists.openembedded.org>;
 Thu, 17 Dec 2026 03:11:26 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=on6vPvYH;
 spf=pass (domain: smile.fr, ip: 209.85.128.54, mailfrom: yoann.congal@smile.fr)
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bc1c8e8e73so3897575e9.1
        for <openembedded-core@lists.openembedded.org>; Thu, 17 Dec 2026 03:11:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1797505885; x=1798110685; darn=lists.openembedded.org;
        h=in-reply-to:references:to:cc:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=yJxjiqV6t57guuv83mVM0XX70d1ei0KgVndzNsggGvg=;
        b=on6vPvYHNw5OKXH2oCn3qQMeCquKyUQT0hibye2JNfGSN2EsqhBg7ai+1A0Fi7Jn0J
         BBql8T0/tGT6sAFX9kAvDlfEMpE+2d4THgw+JV74nIDLEXA8GHaCFPsCl5bCz4TGRnIK
         gDaUqAOQM+vgv3f4vtwls6OtoPen4/E02Ri1hbEuSYcgdoZcwjGn69aowXkXu6PDGlNP
         6CAOoEmC6bdDWYeBS6QROM03KK7ZSMxJ74N9yU+BEqsP0Xruq62qaaY3dVUj3DkRJTbX
         K4yw/3XI6xqssDDpsLye8MGkP5OBG2kPOEUAWw8WYFMUv70NAyIS5bcsioak2s7t2zDR
         77TQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797505885; x=1798110685;
        h=in-reply-to:references:to:cc:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yJxjiqV6t57guuv83mVM0XX70d1ei0KgVndzNsggGvg=;
        b=ugRsvHbe6UZGufJK94thCkdpqlmeve44E2Jh+RRbnqBqPQzOWw2ejfpEpL++kCq8SH
         vD8M8aDlOq3VwidJ1vHpBS5AXIRPCBJs0RNYcw7J5k5N2ptI9nOtGgrGiuYTGZzGbiS8
         797mVN+IV4RvwZ2pC/4R/PnzYWt6LtBS3ffR2VTBwXC/wqyEE1pTjaLQTQCwwcOKNwAw
         /ZbvY3OPNxWMKJqJF3VTa0Vpr+rhhfufrmN5akjhjxEuNEBhrPqhnyuAzBHOFAeNGH9a
         MB8ZokB8C136g1p/xVz/dGMFZkTiLFfcV+/kbBIYqHV+VDmHZsCxFKd0cwtNtrH/9a8b
         bjTA==
X-Forwarded-Encrypted: i=1; AL+hErHi+U2FPVNSVoHFDu5RGHzLzM1SlOkojgiSfvg6Ck5b/qUb6Cv9mkMtT25QoO6imtmSQc9u+ixb6Cy/uL/R8A18SA==@lists.openembedded.org
X-Gm-Message-State: AB4q+uEKP7I/pGw3Mz2vRCFG72RWNgBj2Ntwb8HgWaipwOsrgfQ44w9J
	VUuxvERoZ5e6+bN6qxs8A7Ml+Q/450iBObKMZuNipxb32rpcPQoXTawvFaCE0G2x5yU=
X-Gm-Gg: AZFdTZcvhB80aJiw++Jn8u4t2/pglAgesWjCpgzGTzfgYe2V0J5Ifyt0HVZdCkZZXqy
	MTZBBn4G+TLvJPvVWkwqmujby5W/2J6N59MIElOo/WK0C8j7ULQDxSHj6rhgDcFJXe3W3ECpd9m
	GtEG0xm1K/wRldUmaoZ/azeygdrp9yupmkCZUxQmoj0Pa7kUbLQHvb0gWYdEb/B1nDvm73Ln/dn
	YMygfIEA3zqtH1ugyeD/G/eIpuya55QXJdnONxMG5YK8w2gGHEsNM3AvWR2COnc5yB2xDk6riZZ
	PlasceQZXWjDaXaZ+d3edWHHJhiGm7DkBaUzKrEYdIgMM5cPH6VdRl1RhO05JqnaL5WSWZtLqtw
	8t+P6tdz6PycIWTKx4c2RIkG/3kC4NpQzSZ5atyxdOLidyXrBqNoycIUwhhE+rnMe763/OpmvRE
	GmHjipTkSIdSkmPzPQBRaN7zrZ/iG3wc7petfagO3uPOqhdOuytWpsK2QVRYs8nQsZAjIYymzpk
	r07zjSdh4oyi1adaVBx2Ev8i066ICLnT9Qu23iRBPJWrlnhtIUidUqe/HBWvz3lnTcujV/5Nm98
	dbCDQEFbkPS+d+a67dSbLZ/nZoEqeUlE9TEYLjc9cg2YHZ4WXuvcJT13EIYobu4VvupkGrluCEH
	XtHwvr9ToiGR2Ze5aZxSM68ddjNiKQBoJ9KF4uQ==
X-Received: by 2002:a05:600c:6610:b0:4bd:8c73:a94 with SMTP id 5b1f17b1804b1-4bd9e0ad8c7mr26178095e9.7.1797505884849;
        Thu, 17 Dec 2026 03:11:24 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from localhost (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897b559fsm196673405e9.13.2026.12.17.03.11.24
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 03:11:24 -0800 (PST)
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Thu, 17 Dec 2026 12:11:24 +0100
Message-Id: <DNMYNNFSCGQY.2PHZSKPYRH09H@smile.fr>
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
In-Reply-To: <3b688fef-e8e3-4277-b966-55fea673833a@bootlin.com>
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 17 Dec 2026 11:11:34 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253181

On Thu Dec 17, 2026 at 10:41 AM CET, Joao Marcos Costa wrote:
> Hello, Fabien
>
> On 12/17/26 10:26 AM, Fabien Thomas via openembedded-core wrote:
>> On Tue Dec 1, 2026 at 4:56 PM CET, Joao Marcos Costa via openembedded-co=
re wrote:
>>> Hello,
>>>
>>> These patches come from fixes available in Busybox's mailing list, that
>>> are not yet merged in master branch, hence the 'Upstream-Status: Pendin=
g'.
>>>
>>> They are, however, referenced by Debian's Security tracker and NVD,
>>> e.g.:
>>>
>>> https://security-tracker.debian.org/tracker/CVE-2026-38752 (Notes)
>>> https://nvd.nist.gov/vuln/detail/cve-2026-38752 (References to Advisori=
es, Solutions, and Tools)
>>>
>>> Best regards,
>>>
>>> Jo=C3=A3o Marcos Costa (Schneider Electric) (3):
>>>    busybox: fix CVE-2026-38752
>>>    busybox: fix CVE-2026-38753
>>>    busybox: fix CVE-2026-38753
>>>
>>>   .../busybox/busybox/CVE-2026-38752.patch      | 85 ++++++++++++++++++=
+
>>>   .../busybox/busybox/CVE-2026-38753.patch      | 57 +++++++++++++
>>>   .../busybox/busybox/CVE-2026-38755.patch      | 72 ++++++++++++++++
>>>   meta/recipes-core/busybox/busybox_1.36.1.bb   |  3 +
>>>   4 files changed, 217 insertions(+)
>>>   create mode 100644 meta/recipes-core/busybox/busybox/CVE-2026-38752.p=
atch
>>>   create mode 100644 meta/recipes-core/busybox/busybox/CVE-2026-38753.p=
atch
>>>   create mode 100644 meta/recipes-core/busybox/busybox/CVE-2026-38755.p=
atch
>>=20
>> Hi Jo=C3=A3o,
>>=20
>> Thanks for the series, and for the link to the Debian security tracker.
>>=20
>> This may answers the question Paul raised when Darsh sent these fixes fo=
r
>> master [1]. Could you join that discussion by replying there, with a lin=
k to
>> this Debian security tracker, so the master patches can move forward too=
?
>
> Done.
>
>> >> Once that is settled, these fixes will need to go through the newer b=
ranches
>> first. They have to be sent to Blacksail. They also have to be resent to
>> wrynose, because Yoann dropped them there [2].
>
> I can (re)send them for scarthgap, and send a series for blacksail.=20
> Regarding master and wrynose, I presume Darsh will take care of that.

Hello,

I would suggest that you follow these series closely and follow-up if
you don't see activity. Given the end-of-year period, there is a
non-small chance that this will be forgotten.

Regards,

>
>>=20
>> Only after that can I accept them for scarthgap. But one thing to fix th=
ough:
>> 3/3 has the wrong subject, "busybox: fix CVE-2026-38753",
>> while it actually fixes CVE-2026-38755.
>
> Sure, yet another copy-paste error, I will fix it in v2.
>> Regards,
>>=20
>> [1] https://lore.kernel.org/all/DMXEDBPVHWXK.3PLBST96AJJVE@pbarker.dev/
>> [2] https://lore.kernel.org/all/DM8WCGGVI4ZL.3I5WIFP214YLF@smile.fr/

--=20
Yoann Congal
Smile ECS

