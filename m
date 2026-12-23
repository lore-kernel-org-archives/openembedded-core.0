Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.9147.1798027524801386915
 for <openembedded-core@lists.openembedded.org>;
 Wed, 23 Dec 2026 04:05:26 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@bootlin.com header.s=dkim header.b=wc029HSS;
 spf=pass (domain: bootlin.com, ip: 185.246.84.56, mailfrom: mathieu.dubois-briand@bootlin.com)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id A6E601A1BC2;
	Wed, 23 Dec 2026 12:05:22 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 690116088F;
	Wed, 23 Dec 2026 12:05:22 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id C7E79103C1270;
	Wed, 23 Dec 2026 13:05:18 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798027521; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=TTO/C8VMBNqS+ALjtSVTB5rvw9pN0Cxv8L9sxQ5CIj8=;
	b=wc029HSSgRbmb8mvN2MTQQTYJDw3R8yD+C9zlR/uuvbCsn4ohDbx2IMVtP2El3zx+P21T0
	exWqtqoF/E4iX80fP6W1GYfrbfHbfZBXAZtyoB9T1eZkgEHm0ZNDdkpyUGL8nSZd9ChGRP
	1MAVJU7hFiANN2nMIbBVZmdu6Ablj/VITFHMrECGaHsvkAo70LqqVeV9wfrKiNZKOXIE96
	Zi/K9wdAxiZYcCRpqRa/R+0kBtKa/+kPq5FWSS5bPCpokhQqLuF7YflJBTwp8MYoH0AhI/
	PbfD6TrwP1k1QgEY/uALoJysrRL6Qc+EkhPqH3D0+IaMxkRm9D45aP0LPKYGxQ==
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Wed, 23 Dec 2026 13:05:17 +0100
Message-Id: <DNS3K6DC3UH8.100CFG0AMN1U1@bootlin.com>
Subject: Re: [OE-core] [PATCH] bluez5: backport test-runner arm64 support
Cc: "Dmitry Baryshkov" <dmitry.baryshkov@oss.qualcomm.com>, "Zijun Hu"
 <zijun_hu@icloud.com>
From: "Mathieu Dubois-Briand" <mathieu.dubois-briand@bootlin.com>
To: <zijun.hu@oss.qualcomm.com>, <openembedded-core@lists.openembedded.org>,
 <yoann.congal@smile.fr>
X-Mailer: aerc 0.21.0-0-g5549850facc2
References: <18F37000756CF29B.1170286@lists.openembedded.org>
 <363b6901-ec6d-46d2-af66-c9eb83aad168@oss.qualcomm.com>
In-Reply-To: <363b6901-ec6d-46d2-af66-c9eb83aad168@oss.qualcomm.com>
X-Last-TLS-Session-Version: TLSv1.3
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 23 Dec 2026 12:05:40 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253595

On Wed Dec 23, 2026 at 8:29 AM CET, Zijun Hu via openembedded-core wrote:
> On 12/22/2026 9:43 AM, Zijun Hu via openembedded-core wrote:
>> To test BT in KVM on arm64 host with a clearer console, for example:
>>=20
>>   btproxy -u
>>   test-runner -u -d/dev/null -k /path/to/Image -- /usr/bin/bluetoothctl
>>=20
>> backport the following changes from the BlueZ repository:
>>=20
>> commit 8615375f6eed ("tools/test-runner: Add arm64 support with QEMU")
>> commit 6cb0ee8817aa ("tools/test-runner: Add optional log path to -d for=
 QEMU")
>
> Hi,
>
> I noticed that Patchwork shows this patch as "Superseded", although I
> haven't sent a newer version.
>
> May I ask why it was marked that way, and whether there is anything I
> should change or resend?
>
> Thank you for your time and guidance.

Sorry, there was probably a bit of confusion, because we have several
patches on the list, without much details about the differences.

https://patchwork.yoctoproject.org/project/oe-core/list/?series=3D&submitte=
r=3D&state=3D*&q=3Dbluez5%3A+backport+test-runner&archive=3Dboth&delegate=
=3D

But I confirm your patch is still in my branch, pending for an in depth
review.

Thanks,
Mathieu

--=20
Mathieu Dubois-Briand, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

