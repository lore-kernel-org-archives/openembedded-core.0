Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.2276.1796404987841941271
 for <openembedded-core@lists.openembedded.org>;
 Fri, 04 Dec 2026 09:23:09 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@bootlin.com header.s=dkim header.b=p7Cf9G5r;
 spf=pass (domain: bootlin.com, ip: 185.171.202.116, mailfrom: mathieu.dubois-briand@bootlin.com)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 46141C026D9
	for <openembedded-core@lists.openembedded.org>; Fri,  4 Dec 2026 17:23:17 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 56988603C4;
	Fri,  4 Dec 2026 17:23:05 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 43C8211EA0505;
	Fri, 04 Dec 2026 18:22:59 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796404980; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=rs5SmyUKBcuEDYqMVN7NS82tHg3pB8eqrnXVy44uYX4=;
	b=p7Cf9G5rpmftie7izZg6ei0ipxiriuXAG3NNV1S144Y3ndimeP6LAxgDr5insRqe+cA0RI
	ZQihIDeu65xqIHwhfL58Rerc+QN6oDQH1pC6cL3G4RfrZg9m0JFtZnaMeSocaupauRzyz6
	Xvc3LfIvxJW/fugSVKXcthtfFE2R/zwmbPtFW+VUybIZTZLhqycaAYq40pw/nPghr+LmY6
	tOC1vZEnZ+Gz4d9GYRVYuSKxOQgr5Jrg8SZjLAkqyEIMql3H2LbRFLToCRTexdnSvunN/D
	Hf/Obdj4mu92fMihzK9OCeoCz/77c0olvT6slkU38sBXyMSGObHQHH8zEK3lOg==
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Fri, 04 Dec 2026 18:22:59 +0100
Message-Id: <DNC4F2OOI17S.1B91ZID58KQJ8@bootlin.com>
Cc: <openembedded-core@lists.openembedded.org>
From: "Mathieu Dubois-Briand" <mathieu.dubois-briand@bootlin.com>
To: "Etienne Cordonnier" <ecordonnier@snap.com>
Subject: Re: [OE-core] [PATCH v4 2/2] archiver.bbclass: remove .git from
 original git source archives
X-Mailer: aerc 0.21.0-0-g5549850facc2
References: <20261202205446.2442999-1-ecordonnier@snap.com>
 <20261202205446.2442999-3-ecordonnier@snap.com>
 <DNBR1X3O29DU.13N1NI6YVYR7N@bootlin.com>
 <CAHUKmYZx5_tAMavEa4_wohGQTMRUDeOg=gqVLaaqRTGddehnYg@mail.gmail.com>
In-Reply-To: <CAHUKmYZx5_tAMavEa4_wohGQTMRUDeOg=gqVLaaqRTGddehnYg@mail.gmail.com>
X-Last-TLS-Session-Version: TLSv1.3
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 04 Dec 2026 17:23:13 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252006

On Fri Dec 4, 2026 at 6:02 PM CET, Etienne Cordonnier wrote:
> Hi Mathieu,
>
> in https://lists.openembedded.org/g/openembedded-core/message/251855 , I
> indicated that the v4 of the oe-core patches drops the bitbake patch from
> v3. The tests were run with the v4 oe-core patches and the bitbake patch
> from v3, and thus fail.
> Please drop the patch "fetch/git: return the shallow tarball as localpath
> when there is no clone" from bitbake master-next.
>
> =C3=89tienne

My bad, I missed that point. This series in back in my branch, it will
be part of the next run.

Thanks,
Mathieu

--=20
Mathieu Dubois-Briand, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

