Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.37266.1796221627401564749
 for <openembedded-core@lists.openembedded.org>;
 Wed, 02 Dec 2026 06:27:07 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@bootlin.com header.s=dkim header.b=oEC5Mhuw;
 spf=pass (domain: bootlin.com, ip: 185.246.85.4, mailfrom: mathieu.dubois-briand@bootlin.com)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id F19134E41845
	for <openembedded-core@lists.openembedded.org>; Wed,  2 Dec 2026 14:27:05 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id C61486075F;
	Wed,  2 Dec 2026 14:27:05 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id E6CDF11EA1B6B;
	Wed, 02 Dec 2026 15:27:04 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796221625; h=from:subject:date:message-id:to:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=EVmbHzQKH1VSSgxZy3Cl8iAje+e8iUGC+gWEJ4S3Bs0=;
	b=oEC5MhuwQ+zzJUrwECG0YbHfNAuW7a9tMzOijGJxOOyRPkoNBTqQvZaIjRD7dZif/2nZx2
	gnRq3+EsP/UmVXMoEp8mRzZh3b0OaVHCA/CCFtMbX5Bt0Xnb7q1/9sJvX+C559lyO563zr
	oFs5Pd6WCCuQTkaY6gybYfcfyGfB5tEuEHskAoCW/Ro/0v8AqnH+KanOLUj5myH4DZJq0g
	vtA2bSzZjSN5XsMrsNdWLdtmuZnr3EyMctIcJFFfd4XMr2/90PoeKpxnRuIsoHFqaOUcaw
	Pg/+aUi6eWrLPDvcnPEt3kjPjZjOkeo30LudkNdktBuX0Nr6XYaE1dda72Zn8A==
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Wed, 02 Dec 2026 15:27:03 +0100
Message-Id: <DNABFAF9B3CD.16YCOTITINLS7@bootlin.com>
From: "Mathieu Dubois-Briand" <mathieu.dubois-briand@bootlin.com>
To: <tim.orling@konsulko.com>, <openembedded-core@lists.openembedded.org>
Subject: Re: [OE-core] [PATCH v2 2/8] classes/package_rpm: disable
 rpmbuild's perllib provides generator
X-Mailer: aerc 0.21.0-0-g5549850facc2
References: <20261130011401.68860-1-tim.orling@konsulko.com>
 <20261130172147.791861-1-tim.orling@konsulko.com>
 <20261130172147.791861-3-tim.orling@konsulko.com>
In-Reply-To: <20261130172147.791861-3-tim.orling@konsulko.com>
X-Last-TLS-Session-Version: TLSv1.3
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 02 Dec 2026 14:27:12 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251839

On Mon Nov 30, 2026 at 6:18 PM CET, Tim Orling via openembedded-core wrote:
> perl-generators ships fileattrs/perllib.attr. When perl-generators-native
> is in the recipe sysroot during do_package_write_rpm, rpmbuild runs
> perl.prov itself and adds each perl() Provides a second time, next to
> the ones taken from FILERPROVIDES. Whether it is there depends on
> whether do_package ran in the same work directory or came from sstate,
> so the rpms are not reproducible. Disable it like the other internal
> generators.
>
> AI-Generated: Uses Claude Code (Claude Opus 5.5)
> Signed-off-by: Tim Orling <tim.orling@konsulko.com>
> ---

Hi Tim,

I believe this commit is creating some reproducibility errors:

AssertionError: The following rpm packages are different and not in exclusi=
on list:
/srv/pokybuild/yocto-worker/reproducible/build/build-st/reproducibleB-exten=
ded/tmp/deploy/rpm/./x86_64_v3/autoconf-2.73-r0.x86_64_v3.rpm

https://autobuilder.yoctoproject.org/valkyrie/#/builders/37/builds/5471

The diffoscope output can be found here:
https://valkyrie.yocto.io/pub/repro-fail/oe-reproducible-20261201-c9eof1os/=
packages/diff-html/

Can you have a look at the issue?

Thanks,
Mathieu

--=20
Mathieu Dubois-Briand, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

