Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.1216.1798793941778179726
 for <openembedded-core@lists.openembedded.org>;
 Fri, 01 Jan 2027 00:59:03 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@bootlin.com header.s=dkim header.b=rvWyYFkd;
 spf=pass (domain: bootlin.com, ip: 185.246.85.4, mailfrom: mathieu.dubois-briand@bootlin.com)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 6BB844E40503;
	Fri,  1 Jan 2027 08:58:59 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 2822D608D0;
	Fri,  1 Jan 2027 08:58:59 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 8187811550051;
	Fri, 01 Jan 2027 09:58:57 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798793938; h=from:subject:date:message-id:to:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=I3MuTDZ6d3U/vPzuMhSEzrfEIlD2J6KNbMea/OEu7Z0=;
	b=rvWyYFkdPCqY7QnVl9FPGjzqtPYRYnXB5EWont/36cYv0r7Oi41hQOiuKQUWiPAxGw47p2
	KGO0nXGKCLiFma7I9tivc2vscbz+PEowYcGdrRpQ8mYYcutoMPpneIs3ULTksrZ28ptX8S
	VObq7wMfl5VtlBb9A3eSTtzSiiEuLtacUb14b+MbNb9QdNDMbMSBZhGkxLreMQk0EGn4CU
	j17KIdqrgtjOUQZ/g+sOZcVbF/ekgsCvWl4Enhg3ar3UqqB60rnwX5HDf6k3IqAyiTgc7M
	Ypg0wcZsFLj8SmAoPAyqwuyOvlJbIssZs1e5iz7gFtY/MIvL8M4Gvz0O5EHlNA==
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Fri, 01 Jan 2027 09:58:54 +0100
Message-Id: <DNZN8DOGD0EW.PGEOXSQ84P48@bootlin.com>
To: <yamane07ynct@gmail.com>, <openembedded-core@lists.openembedded.org>
Subject: Re: [OE-core] [PATCH 2/8] classes/insane: add host-libs QA check
 for native and cross
From: "Mathieu Dubois-Briand" <mathieu.dubois-briand@bootlin.com>
X-Mailer: aerc 0.21.0-0-g5549850facc2
References: <20261228102700.758394-1-yamane07ynct@gmail.com>
 <20261228102700.758394-3-yamane07ynct@gmail.com>
In-Reply-To: <20261228102700.758394-3-yamane07ynct@gmail.com>
X-Last-TLS-Session-Version: TLSv1.3
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 01 Jan 2027 08:59:04 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253907

On Mon Dec 28, 2026 at 11:26 AM CET, Daisuke Yamane via openembedded-core w=
rote:
> Native and cross recipes have no do_package_qa, so nothing noticed when a
> configure script picked up a library from the build host. The binaries th=
en
> fail on another host which reuses the sstate, with errors such as "versio=
n
> GLIBC_2.xx not found" that do not point to the cause.
>
> Check the libraries that these binaries need when the sysroot is populate=
d,
> and warn about those which are neither in the recipe nor in its native
> sysroot. The C library, libxcrypt and the compiler runtime are allowed, a=
s
> they come from uninative. A recipe which uses another library of the host
> on purpose can add it to QA_HOST_LIBS_ALLOWED.
>
> Limitations:
> - A library can only be reported on a host where it is installed.
> - Only names are compared, so a library of the host is missed if one with
>   the same name is in the sysroot.
> - Libraries loaded with dlopen() are not checked.
>
> [YOCTO #14986]
>
> AI-Generated: Uses Claude Code (Claude Opus 5.6)
> Signed-off-by: Daisuke Yamane <yamane07ynct@gmail.com>
> ---

Hi Daisuke,

Thanks for your patch.

We can see some warnings during the build:

WARNING: libcxx-native-23.1.8-r0 do_populate_sysroot: QA Issue: libraries f=
rom the build host are used, they are neither in the recipe nor in its nati=
ve sysroot:
  libatomic.so.1: needed by /usr/lib/libc++.so.1.0 [host-libs]

https://autobuilder.yoctoproject.org/valkyrie/#/builders/59/builds/5296
https://autobuilder.yoctoproject.org/valkyrie/#/builders/17/builds/5113
https://autobuilder.yoctoproject.org/valkyrie/#/builders/3/builds/5322

Should libatomic.so.1 be added to the list of allowed dependencies?

Thanks,
Mathieu

--=20
Mathieu Dubois-Briand, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

