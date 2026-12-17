Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.17065.1797500472760887144
 for <openembedded-core@lists.openembedded.org>;
 Thu, 17 Dec 2026 01:41:13 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@bootlin.com header.s=dkim header.b=cGhFgxNI;
 spf=pass (domain: bootlin.com, ip: 185.171.202.116, mailfrom: joaomarcos.costa@bootlin.com)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id BD62BC072A4;
	Thu, 17 Dec 2026 09:41:28 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 4511F604ED;
	Thu, 17 Dec 2026 09:41:11 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 1AAA2103C1C52;
	Thu, 17 Dec 2026 10:41:09 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797500470; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=IclAKmK5LKIQ8SNDzsb5q7c3QO3/RSCXXPOaZV0ezHY=;
	b=cGhFgxNI9Vsbebrr8yopxRK1qGGCUdkcFad2pZfnFDm0RnK7SJEMCjGEEws7zQBvlgH+nm
	Ap4kJKpBHktVGj1a0L4qvcQ0/EMtxNs6PazQ3AQpLe4bI5njGBf0+vVriMbyDS4hSKBKz0
	bFc94lt8leW3++NyJuz0+SjYIIrgGZvGhq2ouMEagJXqgefniA3ANwzh0pJf351gxr9JmO
	/fwSafKuLGJbG5jPe7wIb7mDOQgzPAW0ra+akbwcspn55YcRxHBBSGVlF9jiiY71c5yiKZ
	gHmEqOM/z3Ajk2UggUg4i+RAocKXtqfBhXF+Tv4zJ0ineB1dbRQr84yUFNvn3A==
Message-ID: <3b688fef-e8e3-4277-b966-55fea673833a@bootlin.com>
Date: Thu, 17 Dec 2026 10:41:09 +0100
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [OE-core] [scarthgap][PATCH 0/3] busybox: fix multiple High
 scored CVEs
To: fabien.thomas@smile.fr, openembedded-core@lists.openembedded.org
Cc: thomas.petazzoni@bootlin.com, yoann.congal@smile.fr
References: <20261201155656.839273-1-joaomarcos.costa@bootlin.com>
 <DNMWF51EWOW4.1GEH6FW22YVI8@smile.fr>
Content-Language: en-US, fr
From: Joao Marcos Costa <joaomarcos.costa@bootlin.com>
Organization: Bootlin
In-Reply-To: <DNMWF51EWOW4.1GEH6FW22YVI8@smile.fr>
Content-Type: text/plain; charset=UTF-8; format=flowed
X-Last-TLS-Session-Version: TLSv1.3
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 17 Dec 2026 09:41:19 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253169

Hello, Fabien

On 12/17/26 10:26 AM, Fabien Thomas via openembedded-core wrote:
> On Tue Dec 1, 2026 at 4:56 PM CET, Joao Marcos Costa via openembedded-c=
ore wrote:
>> Hello,
>>
>> These patches come from fixes available in Busybox's mailing list, tha=
t
>> are not yet merged in master branch, hence the 'Upstream-Status: Pendi=
ng'.
>>
>> They are, however, referenced by Debian's Security tracker and NVD,
>> e.g.:
>>
>> https://security-tracker.debian.org/tracker/CVE-2026-38752 (Notes)
>> https://nvd.nist.gov/vuln/detail/cve-2026-38752 (References to Advisor=
ies, Solutions, and Tools)
>>
>> Best regards,
>>
>> Jo=C3=A3o Marcos Costa (Schneider Electric) (3):
>>    busybox: fix CVE-2026-38752
>>    busybox: fix CVE-2026-38753
>>    busybox: fix CVE-2026-38753
>>
>>   .../busybox/busybox/CVE-2026-38752.patch      | 85 +++++++++++++++++=
++
>>   .../busybox/busybox/CVE-2026-38753.patch      | 57 +++++++++++++
>>   .../busybox/busybox/CVE-2026-38755.patch      | 72 ++++++++++++++++
>>   meta/recipes-core/busybox/busybox_1.36.1.bb   |  3 +
>>   4 files changed, 217 insertions(+)
>>   create mode 100644 meta/recipes-core/busybox/busybox/CVE-2026-38752.=
patch
>>   create mode 100644 meta/recipes-core/busybox/busybox/CVE-2026-38753.=
patch
>>   create mode 100644 meta/recipes-core/busybox/busybox/CVE-2026-38755.=
patch
>=20
> Hi Jo=C3=A3o,
>=20
> Thanks for the series, and for the link to the Debian security tracker.
>=20
> This may answers the question Paul raised when Darsh sent these fixes f=
or
> master [1]. Could you join that discussion by replying there, with a li=
nk to
> this Debian security tracker, so the master patches can move forward to=
o?

Done.

>=20
> Once that is settled, these fixes will need to go through the newer bra=
nches
> first. They have to be sent to Blacksail. They also have to be resent t=
o
> wrynose, because Yoann dropped them there [2].

I can (re)send them for scarthgap, and send a series for blacksail.=20
Regarding master and wrynose, I presume Darsh will take care of that.

>=20
> Only after that can I accept them for scarthgap. But one thing to fix t=
hough:
> 3/3 has the wrong subject, "busybox: fix CVE-2026-38753",
> while it actually fixes CVE-2026-38755.

Sure, yet another copy-paste error, I will fix it in v2.
> Regards,
>=20
> [1] https://lore.kernel.org/all/DMXEDBPVHWXK.3PLBST96AJJVE@pbarker.dev/
> [2] https://lore.kernel.org/all/DM8WCGGVI4ZL.3I5WIFP214YLF@smile.fr/
>=20
>=20
>=20
> -=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-
> Links: You receive all messages sent to this group.
> View/Reply Online (#253166): https://lists.openembedded.org/g/openembed=
ded-core/message/253166
> Mute This Topic: https://lists.openembedded.org/mt/122538151/8026893
> Group Owner: openembedded-core+owner@lists.openembedded.org
> Unsubscribe: https://lists.openembedded.org/g/openembedded-core/unsub [=
joaomarcos.costa@bootlin.com]
> -=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-
>=20

--=20
Best regards,
Jo=C3=A3o Marcos Costa

