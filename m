Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.7799.1796716464380213589
 for <openembedded-core@lists.openembedded.org>;
 Mon, 07 Dec 2026 23:54:25 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@bootlin.com header.s=dkim header.b=vJRKOmdl;
 spf=pass (domain: bootlin.com, ip: 185.246.85.4, mailfrom: mathieu.dubois-briand@bootlin.com)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 1651D4E41903
	for <openembedded-core@lists.openembedded.org>; Tue,  8 Dec 2026 07:54:22 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id C3CFC60259;
	Tue,  8 Dec 2026 07:54:21 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 2B36111EA15F3;
	Tue, 08 Dec 2026 08:54:19 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796716461; h=from:subject:date:message-id:to:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=beDYTc885jsS4m/cK899gF4BAUUGrf6U2snOkI2hI5w=;
	b=vJRKOmdlRgcc42rdDdbRolQjmb4Y5VOPt5ElJ5FSHRcekPksk11IROye5XnRJVenfAtEd4
	UPMHhyqveNwatUJHjFntUW/tjLSOGXgiChUFXs5e9vwWpHcyZfiVg4lcckJRFNnFA8D96L
	SKG0qRdzAlpz61/CpAoo3+xzK/hkQNp2whBc4g6jwOo+52ItsA/rpTrGsLrKYJMlB/CnJA
	edupV8oboqrvUnGUi94yDpXoVJ9DtW8J/qgWJKb0GIWyf2mmlIOEntYb0ORBz+mx5U67FJ
	s7OIVbeWXByOc1ORw3P+DiFgRWzjVR8Eeo9EZxJRkebZw6KXKUdU72vtD174YQ==
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 08 Dec 2026 08:54:18 +0100
Message-Id: <DNF6TU82LQ6G.3Q1P64A4L9FVK@bootlin.com>
From: "Mathieu Dubois-Briand" <mathieu.dubois-briand@bootlin.com>
To: <wenwfu@qti.qualcomm.com>, <openembedded-core@lists.openembedded.org>
Subject: Re: [OE-core] [PATCH v2 2/2] initramfs-framework: add optional
 earlyesp module
X-Mailer: aerc 0.21.0-0-g5549850facc2
References: <20261207101050.857125-1-wenwfu@qti.qualcomm.com>
 <20261207101050.857125-2-wenwfu@qti.qualcomm.com>
In-Reply-To: <20261207101050.857125-2-wenwfu@qti.qualcomm.com>
X-Last-TLS-Session-Version: TLSv1.3
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 08 Dec 2026 07:54:31 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252242

On Mon Dec 7, 2026 at 11:10 AM CET, Wenwen Fu via openembedded-core wrote:
> With initramfs.udev-root-only=3D1 only the root device is coldplugged, so
> the ESP stays unprocessed until the real root's coldplug and units that
> depend on it start late. Add an optional module, selected by
> initramfs.esp-partlabel, that tags a vfat ESP-type partition with that
> PARTNAME for systemd and enqueues it through the new udev trigger hook,
> sharing the existing udev queue wait. It does not require root-only
> coldplug; without it the extra trigger is merely redundant.
>
> Install initramfs-module-earlyesp and pass
> initramfs.esp-partlabel=3D<GPT partition label> on the kernel command lin=
e
> to enable it.
>
> AI-Generated: Uses Claude Code (Claude Sonnet 5.5)
> Signed-off-by: Wenwen Fu <wenwfu@qti.qualcomm.com>
> ---

Hi Wenwen,

Thanks for your patch.

It looks like we can see a warning during the build:

ERROR: initramfs-module-earlyesp-1.0-r0 do_packagedata_setscene: Recipe ini=
tramfs-module-earlyesp is trying to install files into a shared area when t=
hose files already exist. The files and the manifests listing them are:
  /srv/pokybuild/yocto-worker/no-x11/build/build/tmp/pkgdata/qemux86-64/run=
time-reverse/initramfs-module-earlyesp
    (matched in manifest-qemux86_64-initramfs-framework.packagedata)
  /srv/pokybuild/yocto-worker/no-x11/build/build/tmp/pkgdata/qemux86-64/run=
time/initramfs-module-earlyesp
    (matched in manifest-qemux86_64-initramfs-framework.packagedata)
  /srv/pokybuild/yocto-worker/no-x11/build/build/tmp/pkgdata/qemux86-64/run=
time/initramfs-module-earlyesp.packaged
    (matched in manifest-qemux86_64-initramfs-framework.packagedata)
  /srv/pokybuild/yocto-worker/no-x11/build/build/tmp/pkgdata/qemux86-64/ext=
ended/initramfs-module-earlyesp.json.zstd
    (matched in manifest-qemux86_64-initramfs-framework.packagedata)
Please adjust the recipes so only one recipe provides a given file.

https://autobuilder.yoctoproject.org/valkyrie/#/builders/17/builds/4998
https://autobuilder.yoctoproject.org/valkyrie/#/builders/25/builds/5161

Can you have a look at this?

Thanks,
Mathieu

--=20
Mathieu Dubois-Briand, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

