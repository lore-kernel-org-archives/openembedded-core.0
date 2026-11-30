Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.33938.1796050156292859948
 for <openembedded-core@lists.openembedded.org>;
 Mon, 30 Nov 2026 06:49:16 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@bootlin.com header.s=dkim header.b=VA2vK7Ny;
 spf=pass (domain: bootlin.com, ip: 185.246.84.56, mailfrom: mathieu.dubois-briand@bootlin.com)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id C3AEA1A1888
	for <openembedded-core@lists.openembedded.org>; Mon, 30 Nov 2026 14:49:13 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 8A3F36007C;
	Mon, 30 Nov 2026 14:49:13 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 8BE1711EA03F7;
	Mon, 30 Nov 2026 15:49:11 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796050153; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=LOGIR/YM3uMm5+B9QNkrbFnNef6l0mLa/Gb7pebkJfg=;
	b=VA2vK7NyEVp6ixnjaMoeAZvQiV58UphUIWleAH7DxE6/32ZYK5/6pOFkUSlxeWC41RmLTx
	PcPd3vlHzfUykOM8xLaz0YFnosfianR7Fxz5cE8tYIAsXDKz9hDNTHS2GrDlrAOBFd+aTv
	KmQvcrnEu5uQ6rZzu4S1Qnhuhdu3KFivfjTcKYx6e4PLFiJDcWKMaVsAXYNRi9+WFZD2WL
	yFTmP+zSg1Rx2M1IxkU+qUOVxl1Unq6GzA3D5R4ni2vBTqm9vYT3UpTJzPp2ADe3OqBrp4
	2z8BUT85R7HFKOKpCUP4ATPGcR0XdZPywkSAnOpOpntjl1QOQqnimiMFGsZ5Bw==
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 30 Nov 2026 15:49:10 +0100
Message-Id: <DN8MN4JA8GFQ.15YMB98AOI01R@bootlin.com>
Subject: Re: [OE-core] [PATCH v2 00/18] devtool: ide-sdk: add support for
 Rust recipes
Cc: <openembedded-core@lists.openembedded.org>, "Adrian Freihofer"
 <adrian.freihofer@siemens.com>
From: "Mathieu Dubois-Briand" <mathieu.dubois-briand@bootlin.com>
To: "Enguerrand de Ribaucourt"
 <enguerrand.de-ribaucourt@savoirfairelinux.com>, "Adrian Freihofer"
 <adrian.freihofer@gmail.com>
X-Mailer: aerc 0.21.0-0-g5549850facc2
References: <20261109-devtool-ide-sdk-cargo-v2-0-d56134000561@savoirfairelinux.com> <DMRJ1ZHRD2GY.3FYG0JMUT4C3I@bootlin.com> <CAB3asfiNShsoU4MzCjkUieDaBqs36MiGLuV6oLb7K1tX3ufbTw@mail.gmail.com> <72b94c28-8f93-4c2d-8423-d63f6c093552@savoirfairelinux.com> <DN1PPP14OJFU.2WACOJI87M8F5@bootlin.com> <18EAB0361F0B4C03.1542659@lists.openembedded.org>
In-Reply-To: <18EAB0361F0B4C03.1542659@lists.openembedded.org>
X-Last-TLS-Session-Version: TLSv1.3
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 30 Nov 2026 14:49:19 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251607

On Mon Nov 23, 2026 at 2:38 PM CET, Mathieu Dubois-Briand via openembedded-=
core wrote:
>> I'm adding this series back into my branch, we will see how often the
>> test fails. This mean I will probably open a bug report to track the
>> corresponding test failures.
>
> Here: https://bugzilla.yoctoproject.org/show_bug.cgi?id=3D16534
>
> My first thought is it does happen a bit too often to be merged as-is, I
> will keep the patches in my branch a bit longer to have more data.
>
> Thanks,
> Mathieu

This is impacting my builds, as a-full builds do launch 3 selftest
sessions: in most situation, at least one of these is failing.

I will drop this series from my branch, sorry. I will apply it back once
we have the required fixes. Feel free to ping me about it a bit later.

Thanks,
Mathieu
--=20
Mathieu Dubois-Briand, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

