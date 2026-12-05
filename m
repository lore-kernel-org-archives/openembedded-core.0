Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.2605.1796458154343479581
 for <openembedded-core@lists.openembedded.org>;
 Sat, 05 Dec 2026 00:09:15 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@bootlin.com header.s=dkim header.b=ogScsUs1;
 spf=pass (domain: bootlin.com, ip: 185.246.85.4, mailfrom: mathieu.dubois-briand@bootlin.com)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 1FB1D4E418B1
	for <openembedded-core@lists.openembedded.org>; Sat,  5 Dec 2026 08:09:12 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id E43C560766;
	Sat,  5 Dec 2026 08:09:11 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id CA0BB11EA00F0;
	Sat, 05 Dec 2026 09:09:10 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796458151; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=AVxEoBgVhO6c2gCZiYzZjCmE8JmVyXRENKjGOzBdd7o=;
	b=ogScsUs1HgaPuviVUlqdJa/7/NnjBZpeNM+JKJesS7JR5mZO5I2VHOWmWXb8qAiGUG6K55
	MwYivmvj/NhzHNSvnRmJz/vo2aw3hontALfbghvIZR1LWUMwigPDNGIs4zmYXwBtJubtRd
	kwZpJYXSQ3z9UK+5Ul9cBSyIrQzBB7jSHO0FkJfS04rM98BgRuOZBr9JYyUV9Yl/dnG9Tm
	/O8tZmHnNgcfIYTBRsgBQrf5N9p8lsIuoj8gzbOvOHodCGYU3Q8P2magXoVPplHaQynCL7
	Jevhr+mnNOkLw5d86ubJWrsjS0cUoBLXOIm462UuUkU45GBfzt7HJ/aBAw9lIg==
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Sat, 05 Dec 2026 09:09:08 +0100
Message-Id: <DNCN9K6K4Z50.2OQNDIWY4YBX0@bootlin.com>
From: "Mathieu Dubois-Briand" <mathieu.dubois-briand@bootlin.com>
To: "Tim Orling" <tim.orling@konsulko.com>
Subject: Re: [OE-core] [PATCH v2 2/8] classes/package_rpm: disable
 rpmbuild's perllib provides generator
Cc: <openembedded-core@lists.openembedded.org>
X-Mailer: aerc 0.21.0-0-g5549850facc2
References: <DNABFAF9B3CD.16YCOTITINLS7@bootlin.com>
 <20261205050709.3769551-1-tim.orling@konsulko.com>
In-Reply-To: <20261205050709.3769551-1-tim.orling@konsulko.com>
X-Last-TLS-Session-Version: TLSv1.3
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sat, 05 Dec 2026 08:09:19 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252113

On Sat Dec 5, 2026 at 6:06 AM CET, Tim Orling wrote:
> On Wed Dec 2, 2026 at 3:27 PM CET, Mathieu Dubois-Briand wrote:
>> I believe this commit is creating some reproducibility errors:
>>
>> AssertionError: The following rpm packages are different and not in excl=
usion list:
>> /srv/pokybuild/yocto-worker/reproducible/build/build-st/reproducibleB-ex=
tended/tmp/deploy/rpm/./x86_64_v3/autoconf-2.73-r0.x86_64_v3.rpm
>>
>> https://autobuilder.yoctoproject.org/valkyrie/#/builders/37/builds/5471
>
> Resending with the list on Cc, sorry for the duplicate.
>
> Hi Mathieu,

Hi Tim,

Thanks for looking at this.

>
> Thanks for the report. The patch is not the cause: build A restored an
> autoconf rpm from shared sstate that was built before this patch, through
> hash equivalence. B, built from scratch with the patch, is the correct on=
e.
>
> In 5471, A's autoconf-2.73-r0.x86_64_v3.rpm is byte-identical to the rpm =
in
>
>   sstate:autoconf:x86-64-v3-poky-linux:2.73:r0:x86-64-v3:15:e362dfd29fa6c=
f2fd182f96b96111761c25c59db140fb1cf058e4be6e21cfac6_package_write_rpm.tar.z=
st
>
> Its siginfo has no __perllib_provides define, and the rpm has every
> perl(Autom4te::*) Provides twice, which is the bug this patch fixes.
>
> How it got there: before this patch, one task hash could give two rpms,
> with the duplicates if do_package ran in the same work directory
> (perl-generators-native in the sysroot), without them if do_package came
> from sstate. The first one was stored as e362. A build that got the clean
> rpm reported its output hash under the same task hash. With the patch, th=
e
> task hash changes, but the output is the clean rpm, so the hash server
> maps it to unihash e362, and any build that can use the shared sstate
> restores the old rpm with duplicates.
>
> Tests, each on 46b5ea9584 (your master-next of 5471) with
> reproducible.py limited to autoconf and automake (as control):
>
> - Locally, with a private sstate and a copy of the hash database, I
>   reproduced each step above: the patched build was mapped to the
>   unihash of the pre-patch object and restored its rpm.
> - 5504 [1] (branch timo/repro-autoconf-poison): fails the same way. A's
>   stamp is do_package_write_rpm_setscene.e362dfd2..., B ran the task
>   and got unihash e362 too. rpm 860 same, 1 different (autoconf);
>   deb/ipk all the same; automake the same.
> - 5505 [2] (timo/repro-autoconf-nohashequiv, adds OEBasicHash for A
>   only): passes, 861/861 for rpm, deb and ipk. A builds autoconf
>   itself, so the patched build is reproducible.
>
> Could someone who can write to pub/sstate on valkyrie (the directory is
> pokybuild:pokybuild) delete the object above and its .siginfo, in
> /srv/autobuilder/valkyrie.yocto.io/pub/sstate/e3/62/? I will then re-run
> 5504's configuration unchanged, which should pass. If valkyrie's sstate
> is synced to sstate.yoctoproject.org, the copy there should go too.
>

I have to say, I'm not really fond of removing data from the sstate
cache as a fix: this does fix the issue on the autobuilder, but other
users might hit the same issue with their own cache.

I will queue again you patch, probably a bit later today. If we are
lucky enough, the autoconf rebuild will be forced because of other
changes I have in my branch. Otherwise, if this is only hitting the
autoconf recipe, can't we get out of it just by incrementing PR?

Thanks,
Mathieu

> [1] https://autobuilder.yoctoproject.org/valkyrie/#/builders/37/builds/55=
04
> [2] https://autobuilder.yoctoproject.org/valkyrie/#/builders/37/builds/55=
05
>
> Thanks,
> Tim

--=20
Mathieu Dubois-Briand, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

