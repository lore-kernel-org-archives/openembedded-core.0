Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.6849.1797583687474774621
 for <openembedded-core@lists.openembedded.org>;
 Fri, 18 Dec 2026 00:48:07 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@bootlin.com header.s=dkim header.b=Kz1VNo4A;
 spf=pass (domain: bootlin.com, ip: 185.246.85.4, mailfrom: mathieu.dubois-briand@bootlin.com)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 13CB34E41A1A;
	Fri, 18 Dec 2026 08:48:06 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id D66C16054E;
	Fri, 18 Dec 2026 08:48:05 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 3EF0E103C0FA5;
	Fri, 18 Dec 2026 09:48:03 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797583685; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=v2TFbR2Hlcepyl4KtcQeTh+8Xd93CpX+qBEJzGumb7Y=;
	b=Kz1VNo4ApCmafhz4IW17TqF6jX9ZthRFonP66Ge4hHFHO9TZIOvUuaPAlvDyiyn2P1QpcH
	If+HNP4AWuUGaRYtO2pF/bTBR2PSAJxczqNuSHmLBxIWZFZ0oWX5cP2L2OpCjNWCvAnSXm
	bF4/hTnbQTkFu01HsZzAFE3UO1x+THkEpXLM0TGUhaivrxSJb3q4MaU84vjtlv6265FNJe
	WxvRrBybvmKWFPro/ceC+gLTCZlQCTtbksoy9fN+OINcT4Mp6DxCO+wn3/9+M7WDOv1ktJ
	/ZjLBuAHNglq1kQcBKrcfRNhmpUK4xto6xPd9fWUtb6Kp1f0U6sM0m9SjY6AZw==
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Fri, 18 Dec 2026 09:48:02 +0100
Message-Id: <DNNQ8FMCCJE0.1DTRUZIV0I1RP@bootlin.com>
From: "Mathieu Dubois-Briand" <mathieu.dubois-briand@bootlin.com>
To: <deepesh.varatharajan@windriver.com>,
 <openembedded-core@lists.openembedded.org>
Subject: Re: [OE-core] [PATCH] rust: Re-enable passing tests in OE self-test
Cc: <Sundeep.Kokkonda@windriver.com>, <Deepesh.Varatharajan@windriver.com>
X-Mailer: aerc 0.21.0-0-g5549850facc2
References: <20261217054959.1377880-1-Deepesh.Varatharajan@windriver.com>
In-Reply-To: <20261217054959.1377880-1-Deepesh.Varatharajan@windriver.com>
X-Last-TLS-Session-Version: TLSv1.3
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 18 Dec 2026 08:48:13 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253269

On Thu Dec 17, 2026 at 6:49 AM CET, Deepesh via openembedded-core Varathara=
jan wrote:
> From: Sandhya Reddy <sandhyakamasani123@gmail.com>
>
> Several test cases were excluded because they failed on earlier Rust
> versions. Many of them now pass, so remove them from the exclude list
> and run them again in the test suite.
>
> Tested with rust 1.100.1 on x86, x86-64, arm, arm64 and riscv64.
>
> Signed-off-by: Sandhya Reddy <sandhyakamasani123@gmail.com>
> Signed-off-by: Deepesh Varatharajan <Deepesh.Varatharajan@windriver.com>
> ---

Hi Sandhya,

Thanks for this patch, enabling back tests is a good thing. Yet I can
see some are still failing on my side:

test [ui] tests/ui/abi/stack-probes.rs#x64 ... FAILED
test [ui] tests/ui/debuginfo/debuginfo-emit-llvm-ir-and-split-debuginfo.rs =
... FAILED
test [ui] tests/ui/abi/stack-probes-lto.rs#x64 ... FAILED

https://autobuilder.yoctoproject.org/valkyrie/#/builders/5/builds/5194
https://autobuilder.yoctoproject.org/valkyrie/#/builders/28/builds/5194
https://autobuilder.yoctoproject.org/valkyrie/#/builders/66/builds/5316

Thanks,
Mathieu

--=20
Mathieu Dubois-Briand, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

