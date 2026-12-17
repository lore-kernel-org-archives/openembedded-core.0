Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.19377.1797510232547530354
 for <openembedded-core@lists.openembedded.org>;
 Thu, 17 Dec 2026 04:23:53 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@bootlin.com header.s=dkim header.b=VHztDfSn;
 spf=pass (domain: bootlin.com, ip: 185.171.202.116, mailfrom: joaomarcos.costa@bootlin.com)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id AA324C072A3;
	Thu, 17 Dec 2026 12:24:07 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 20DFF604ED;
	Thu, 17 Dec 2026 12:23:50 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 5D29B103C111F;
	Thu, 17 Dec 2026 13:23:47 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797510229; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=dKhqIuLiysmGCdSYPrHsHhdvURT4AAk2mTSpGF5HIec=;
	b=VHztDfSn+zP4jLEfEC/6YK8iO4TUqJwmhEcWyXzvir63jKHEBH/jyr/zDA/Zhez2Tsk0Is
	paEno5uyGrs9ioxWA9lXNGF/gh3JWBiyBIU+wH5eO/CT/N9hwyIlzyTcZ9bf623fJwEd+d
	W4V9qGgH3nKotuTx9g/2y9E5V9RWcuyNYmzVFOyeTrCvYTKkS8rrX9ck3aj9+cZGCMwOjh
	UjQ/DNQBXtcARxWNLt43rsFQCHsvFQkBGLYIpytPVEDpu2VC6XVUBfM7GpKfmVrYBPkO4a
	lM6B96v+E3KKeqn+J1EE4vlHB62wJg9XjGmQx4EGW7HDaF9CuESV1hN2pg0aaw==
Message-ID: <3f57832e-0c78-428f-9c21-5125a9f13e5d@bootlin.com>
Date: Thu, 17 Dec 2026 13:23:47 +0100
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [OE-core] [scarthgap][PATCH 0/3] busybox: fix multiple High
 scored CVEs
To: Yoann Congal <yoann.congal@smile.fr>, fabien.thomas@smile.fr,
 openembedded-core@lists.openembedded.org
Cc: thomas.petazzoni@bootlin.com
References: <20261201155656.839273-1-joaomarcos.costa@bootlin.com>
 <DNMWF51EWOW4.1GEH6FW22YVI8@smile.fr>
 <3b688fef-e8e3-4277-b966-55fea673833a@bootlin.com>
 <DNMYNNFSCGQY.2PHZSKPYRH09H@smile.fr>
Content-Language: en-US, fr
From: Joao Marcos Costa <joaomarcos.costa@bootlin.com>
Organization: Bootlin
In-Reply-To: <DNMYNNFSCGQY.2PHZSKPYRH09H@smile.fr>
Content-Type: text/plain; charset=UTF-8; format=flowed
X-Last-TLS-Session-Version: TLSv1.3
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 17 Dec 2026 12:24:05 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253192

Hello,

On 12/17/26 12:11 PM, Yoann Congal wrote:
> On Thu Dec 17, 2026 at 10:41 AM CET, Joao Marcos Costa wrote:
>> Hello, Fabien
>>
>> On 12/17/26 10:26 AM, Fabien Thomas via openembedded-core wrote:
>>> On Tue Dec 1, 2026 at 4:56 PM CET, Joao Marcos Costa via openembedded=
-core wrote:
>>>> Hello,
>>>>
>>>> These patches come from fixes available in Busybox's mailing list, t=
hat
>>>> are not yet merged in master branch, hence the 'Upstream-Status: Pen=
ding'.
>>>>
>>>> They are, however, referenced by Debian's Security tracker and NVD,
>>>> e.g.:
>>>>
>>>> https://security-tracker.debian.org/tracker/CVE-2026-38752 (Notes)
>>>> https://nvd.nist.gov/vuln/detail/cve-2026-38752 (References to Advis=
ories, Solutions, and Tools)
>>>>
>>>> Best regards,
>>>>
>>>> Jo=C3=A3o Marcos Costa (Schneider Electric) (3):
>>>>     busybox: fix CVE-2026-38752
>>>>     busybox: fix CVE-2026-38753
>>>>     busybox: fix CVE-2026-38753
>>>>
>>>>    .../busybox/busybox/CVE-2026-38752.patch      | 85 ++++++++++++++=
+++++
>>>>    .../busybox/busybox/CVE-2026-38753.patch      | 57 +++++++++++++
>>>>    .../busybox/busybox/CVE-2026-38755.patch      | 72 ++++++++++++++=
++
>>>>    meta/recipes-core/busybox/busybox_1.36.1.bb   |  3 +
>>>>    4 files changed, 217 insertions(+)
>>>>    create mode 100644 meta/recipes-core/busybox/busybox/CVE-2026-387=
52.patch
>>>>    create mode 100644 meta/recipes-core/busybox/busybox/CVE-2026-387=
53.patch
>>>>    create mode 100644 meta/recipes-core/busybox/busybox/CVE-2026-387=
55.patch
>>>
>>> Hi Jo=C3=A3o,
>>>
>>> Thanks for the series, and for the link to the Debian security tracke=
r.
>>>
>>> This may answers the question Paul raised when Darsh sent these fixes=
 for
>>> master [1]. Could you join that discussion by replying there, with a =
link to
>>> this Debian security tracker, so the master patches can move forward =
too?
>>
>> Done.
>>
>>>>> Once that is settled, these fixes will need to go through the newer=
 branches
>>> first. They have to be sent to Blacksail. They also have to be resent=
 to
>>> wrynose, because Yoann dropped them there [2].
>>
>> I can (re)send them for scarthgap, and send a series for blacksail.
>> Regarding master and wrynose, I presume Darsh will take care of that.
>=20
> Hello,
>=20
> I would suggest that you follow these series closely and follow-up if
> you don't see activity. Given the end-of-year period, there is a
> non-small chance that this will be forgotten.
>=20
> Regards,

I will do my best to send as much as I can until tomorrow, as speaking=20
for myself I will be OOO until the end of January :)

--=20
Best regards,
Jo=C3=A3o Marcos Costa

