Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.6104.1796806942453149082
 for <openembedded-core@lists.openembedded.org>;
 Wed, 09 Dec 2026 01:02:23 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@bootlin.com header.s=dkim header.b=wX8wfm7v;
 spf=pass (domain: bootlin.com, ip: 185.246.84.56, mailfrom: mathieu.dubois-briand@bootlin.com)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 679981A19F5
	for <openembedded-core@lists.openembedded.org>; Wed,  9 Dec 2026 09:02:20 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 2BA84601DE;
	Wed,  9 Dec 2026 09:02:20 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 753DC11ED033D;
	Wed, 09 Dec 2026 10:02:18 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796806939; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=GPe1Y1qBxQ/CduBYVIfKvsHCq1DlJmZLytjeB2mbyrY=;
	b=wX8wfm7vNzTYiu5L7w10GCU9gKpgfEUCrBt80hxEmuFKqK9n/NzHo1z74J/EDffUKBfDZY
	UOZWyFMYpQYdP9yJ1GWKFi1sK81Fy7kP+didagkey9hOAMrtq94/zZxUd3uOK1Vbleu67g
	x8DEXR6+/wj8sSz6MX1sb7m6fxaNe2657q5qVsiwNrozhDVkWUGh2H6RR58rlXYHS2KXAI
	L/vs/KhrdUX3csoYmgQ3fd1ZL3y0Wn3xFpsXHq7RiEejF7cVuE6vTP+o6vVs3k6W0r/EI0
	3J6Gyb3zdwN7x30p7214Hq5jxzYqP09zB49If+ozFs1Q7dMHbSfXyWBW5Grgxw==
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Wed, 09 Dec 2026 10:02:17 +0100
Message-Id: <DNG2WFLMUSMJ.2LACYA8SM09Y5@bootlin.com>
Subject: Re: [OE-core] [PATCH 24/30] gawk: upgrade 5.4.1 -> 5.4.2
Cc: <openembedded-core@lists.openembedded.org>
From: "Mathieu Dubois-Briand" <mathieu.dubois-briand@bootlin.com>
To: <alex.kanavin@gmail.com>, <jaipaul.cheernam@est.tech>
X-Mailer: aerc 0.21.0-0-g5549850facc2
References: <20261208112600.18869-1-jaipaul.cheernam@est.tech>
 <20261208112600.18869-25-jaipaul.cheernam@est.tech>
 <CANNYZj9a+gsg3Mj+Rg3pXyBiE1KYEAbqtEPR0aRda9ggkz9mtw@mail.gmail.com>
In-Reply-To: <CANNYZj9a+gsg3Mj+Rg3pXyBiE1KYEAbqtEPR0aRda9ggkz9mtw@mail.gmail.com>
X-Last-TLS-Session-Version: TLSv1.3
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 09:02:31 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252348

On Tue Dec 8, 2026 at 8:10 PM CET, Alexander Kanavin via openembedded-core =
wrote:
> On Tue, 8 Dec 2026 at 12:26, Jaipaul Cheernam via openembedded-core
> <jaipaul.cheernam=3Dest.tech@lists.openembedded.org> wrote:
>
>> diff --git a/meta/recipes-extended/gawk/gawk_5.4.1.bb
>> b/meta/recipes-extended/gawk/gawk_5.4.2.bb
>> similarity index 98%
>> rename from meta/recipes-extended/gawk/gawk_5.4.1.bb
>> rename to meta/recipes-extended/gawk/gawk_5.4.2.bb
>> index d1a5114a4d4..7b3ad41fd56 100644
>> --- a/meta/recipes-extended/gawk/gawk_5.4.1.bb
>> +++ b/meta/recipes-extended/gawk/gawk_5.4.2.bb
>> @@ -31,7 +31,7 @@ SRC_URI =3D "${GNU_MIRROR}/gawk/gawk-${PV}.tar.xz \
>>
>> file://0002-printf-Avoid-undefined-behavior-converting-out-of-ra.patch \
>>             "
>>
>> -SRC_URI[sha256sum] =3D
>> "07f6f7342b7febe4313fc2c2542ad93d64fe20ad8717200109f105a826f5fd37"
>> +SRC_URI[sha256sum] =3D
>> "b95e4909533b5f988c6b5e5539b3b3ddf76e7d7df02ca2e5b5b7d6f62db78e6a"
>
>
> This version update needs a few additional tweaks to avoid ptest failures=
,
> feel free to copy-paste from my gawk update patch in
> https://git.openembedded.org/openembedded-core-contrib/log/?h=3Dakanavin/=
package-version-updates
> (or use that as guidance to come up with better fixes that don't just ski=
p
> the failing tests)
>
> Alex

Thanks Alex, I confirm we are seeing some failures:

AssertionError:
Failed ptests:
{'gawk': ['addcomma',
          'anchgsub',
          'anchor',
          'arrayind1',
          'arrayind2',
          'arrayind3',
          'arrayparm',
          'arrayprm2',
          'arrayprm3',
          'arrayref',
          'arrymem1',
          'arryref2',
          'arryref3',
          'arryref4',
	  ...

https://autobuilder.yoctoproject.org/valkyrie/#/builders/73/builds/5098
https://autobuilder.yoctoproject.org/valkyrie/#/builders/61/builds/5061
https://autobuilder.yoctoproject.org/valkyrie/#/builders/109/builds/1709
https://autobuilder.yoctoproject.org/valkyrie/#/builders/110/builds/1725

Thanks,
Mathieu

--=20
Mathieu Dubois-Briand, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

