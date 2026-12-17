Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.17021.1797500213314749516
 for <openembedded-core@lists.openembedded.org>;
 Thu, 17 Dec 2026 01:36:54 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@bootlin.com header.s=dkim header.b=p6MdqvAn;
 spf=pass (domain: bootlin.com, ip: 185.171.202.116, mailfrom: joaomarcos.costa@bootlin.com)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 7E358C072A0;
	Thu, 17 Dec 2026 09:37:07 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 03A4E604ED;
	Thu, 17 Dec 2026 09:36:50 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 34E55103C1C52;
	Thu, 17 Dec 2026 10:36:46 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797500209; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:content-language:in-reply-to:references;
	bh=xp7jgTGmBdeZ7EMMCUINUw0ktY1H0I6HTdnNOeAt5Os=;
	b=p6MdqvAnQjMy510/m+yHJcXlLpdnkqL4yw/AO4/3BR8dOJWlBgUwH5vkxQPmnCn/v/S3cQ
	gBgABzvwXz8Bgrq30HF2dns5y/QRNJZxNC+przpPyInkzFsQkg8wc59Qyq5mR9ojBqzqdD
	WMslSMlKZiAwxrH3PJNf+mYZXqe+avfz+tOrZ3hXguvNWSTHfRNbQHnMkqYXdFgLwU749i
	h/eFFyr3ghabvJhzYZVJ1FDZ1f1EAVQ/88TB6CtahDdGtj4fjYTdY+AgvbeObRYID/8ik/
	/XEH+kNjrWMO+aTMeNNuU3j/o2zX+K7IRUjULKBDzkFJKBrlviwflC0GfdlVlw==
Message-ID: <0ffc285a-d0c2-41d7-a10a-60387d8af45b@bootlin.com>
Date: Thu, 17 Dec 2026 10:36:46 +0100
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [OE-core][master][PATCH 1/3] busybox: fix CVE-2026-38752
To: Paul Barker <paul@pbarker.dev>,
 "Darsh Kelaiya -X (dkelaiya - E INFOCHIPS PRIVATE LIMITED at Cisco)"
 <dkelaiya@cisco.com>, openembedded-core@lists.openembedded.org
References: <20261105073452.890881-1-dkelaiya@cisco.com>
 <DMXEDBPVHWXK.3PLBST96AJJVE@pbarker.dev>
Content-Language: en-US, fr
Cc: Fabien Thomas <fabien.thomas@smile.fr>
From: Joao Marcos Costa <joaomarcos.costa@bootlin.com>
Organization: Bootlin
In-Reply-To: <DMXEDBPVHWXK.3PLBST96AJJVE@pbarker.dev>
Content-Type: text/plain; charset=UTF-8; format=flowed
X-Last-TLS-Session-Version: TLSv1.3
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 17 Dec 2026 09:36:59 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253167

Hello, Paul (cc Fabien)

On 11/17/26 11:00 AM, Paul Barker wrote:
> On Thu Nov 5, 2026 at 7:34 AM GMT, Darsh Kelaiya -X (dkelaiya - E INFOC=
HIPS PRIVATE LIMITED at Cisco) wrote:
>> From: Darsh Kelaiya <dkelaiya@cisco.com>
>>
>> This patch applies the upstream fix shown in [1].
>> The advisory identifying the fix is referenced in [2].
>>
>> [1] https://lists.busybox.net/pipermail/busybox/2026-June/092351.html
>> [2] https://nvd.nist.gov/vuln/detail/cve-2026-38752
>>
>> Signed-off-by: Darsh Kelaiya <dkelaiya@cisco.com>
>=20
> Hi Darsh,
>=20
> The patches here have been submitted to busybox but have not received
> any upstream review. Can you point to any evidence that these are good,
> e.g. other distros taking these patches?
>=20
> TBH I wonder how this is even a CVE issue. As busybox isn't a CNA, and
> their patch review process is known to be slow, it's very easy for
> someone to just file nonsense CVE reports.
>=20
>      A stack overflow in the evaluate() function (editors/awk.c) of
>      BusyBox commit 371fe9 allows attackers to cause a Denial of Servic=
e
>      (DoS) via supplying a crafted AWK script.
>=20
> If you can supply your own AWK script, you could just run:
>=20
>      BEGIN { while (1) print "looping..." }
>=20
> Or some other misbehaviour. Bug, yes. Security bug? I don't see how.
>=20
> Please step back and do some analysis, I don't think trying to play
> whack-a-mole on every CVE report is sustainable.
>=20
> Best regards,
A few weeks ago, I also sent a patch series fixing the same CVEs for=20
Scarthgap. To answer your first question, here are the references I used=20
in my series:

https://security-tracker.debian.org/tracker/CVE-2026-38752
https://security-tracker.debian.org/tracker/CVE-2026-38753
https://security-tracker.debian.org/tracker/CVE-2026-38755

Hope this helps!

--=20
Best regards,
Jo=C3=A3o Marcos Costa

