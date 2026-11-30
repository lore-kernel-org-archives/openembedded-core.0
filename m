Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.29655.1796033335432658798
 for <openembedded-core@lists.openembedded.org>;
 Mon, 30 Nov 2026 02:08:56 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@bootlin.com header.s=dkim header.b=0LXNnp9O;
 spf=pass (domain: bootlin.com, ip: 185.171.202.116, mailfrom: mathieu.dubois-briand@bootlin.com)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id A4E7AC2AC64
	for <openembedded-core@lists.openembedded.org>; Mon, 30 Nov 2026 10:09:02 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 9AE966007C;
	Mon, 30 Nov 2026 10:08:52 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 0BBAF11EA0120;
	Mon, 30 Nov 2026 11:08:50 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796033332; h=from:subject:date:message-id:to:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=f++Wcp834IMxHEqazUDOIaAkoi0VZTBU4u6odqs79Yg=;
	b=0LXNnp9OjUasNqUkDzV/IUYuiWXyC6dRZyOMxWvAR99W2ZXNi5rWWQtfaU7M1zOjqjy87N
	jkUTkwBySCrIQ1FwtOLuucvw7Wtfl/mOGpjN43UdL+6uiIQRTcrtwTb3M5CPy/BZnOEUKR
	I1n1WegwBSn/y+A+GS5CYEeHvWe4pJ2U7WxPTczeLQVqlhS7If0KOCGPjUOMDkrs8RbYG7
	J1FMQTizpKtT+/PVEijhTp1Qj1yDNUvvrJEs1P6ANJFHEXeVTst0sbgIjNFB1uLy1kLf6f
	kmhIFpyLG97t0XZvOhg9k4VgRvh7fQSusomnynJK0JS0NqsGJPNhQ48HY2Jm5Q==
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 30 Nov 2026 11:08:50 +0100
Message-Id: <DN8GOHF1CO3K.1E2CATFL4I80T@bootlin.com>
Subject: Re: [OE-core] [PATCH 5/5] perl: generate perl-rdepends.txt with
 perl.req
From: "Mathieu Dubois-Briand" <mathieu.dubois-briand@bootlin.com>
To: <tim.orling@konsulko.com>, <openembedded-core@lists.openembedded.org>
X-Mailer: aerc 0.21.0-0-g5549850facc2
References: <20261130011401.68860-1-tim.orling@konsulko.com>
 <20261130011401.68860-6-tim.orling@konsulko.com>
In-Reply-To: <20261130011401.68860-6-tim.orling@konsulko.com>
X-Last-TLS-Session-Version: TLSv1.3
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 30 Nov 2026 10:09:06 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251587

On Mon Nov 30, 2026 at 2:14 AM CET, Tim Orling via openembedded-core wrote:
> The egrep/sed pipeline in do_create_rdepends_inc missed many module
> dependencies and needed a growing exclusion list, so most perl-module
> packages lacked e.g. Carp, Scalar::Util and File::Spec. Rewrite it as a
> python task which maps modules to packages by file path and perl.prov
> and takes requirements from perl.req, including indented requires, which
> in perl are mostly lazy loads. Modules shipped in perl itself (strict,
> warnings, ...) are no longer listed, as every module package already
> depends on perl.
>
> This adds 771 dependencies and drops 20; five of the dropped ones are
> real but not detected by perl.req (e.g. "use autouse Cwd") and move to
> the manual preamble. Tested on qemux86-64: with only oe-core in pkgdata,
> perl-rdeps warnings for perl drop from 344 to 1 (perl-misc).
>
> [YOCTO #13376]
>
> AI-Generated: Uses Claude Code (Claude Opus 5.5)
> Signed-off-by: Tim Orling <tim.orling@konsulko.com>
> ---

Hi Tim,

It looks like this commit is breaking libxml-sax-base-perl ptests:

Failed ptests:
{'libxml-sax-base-perl': ['t/13handlerswitch',
                          't/09resoldriver',
                          't/12sax2multiclass',
                          't/01simpledriver',
                          't/06lexhdriver',
                          't/03chdriver',
                          't/02simplefilter',
                          't/05dtdhdriver',
                          't/15parentswitch',
                          't/08errorhdriver',
                          't/16gethandlers',
                          't/10dochdriver',
                          't/04chfilter',
                          't/11sax1multiclass',
                          't/07declhdriver',
                          't/14downstreamswitch']}

https://autobuilder.yoctoproject.org/valkyrie/#/builders/73/builds/5043
https://autobuilder.yoctoproject.org/valkyrie/#/builders/61/builds/5013
https://autobuilder.yoctoproject.org/valkyrie/#/builders/110/builds/1678
https://autobuilder.yoctoproject.org/valkyrie/#/builders/109/builds/1660

Can you have a look at the issue?

Thanks,
Mathieu

--=20
Mathieu Dubois-Briand, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

