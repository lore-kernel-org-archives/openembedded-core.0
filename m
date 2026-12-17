Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.17283.1797500429484999580
 for <openembedded-core@lists.openembedded.org>;
 Thu, 17 Dec 2026 01:40:30 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@bootlin.com header.s=dkim header.b=landU4Am;
 spf=pass (domain: bootlin.com, ip: 185.171.202.116, mailfrom: mathieu.dubois-briand@bootlin.com)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 4F1A1C072A3
	for <openembedded-core@lists.openembedded.org>; Thu, 17 Dec 2026 09:40:45 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id CAEFC604ED;
	Thu, 17 Dec 2026 09:40:27 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id B8CE9103C1D1F;
	Thu, 17 Dec 2026 10:40:26 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797500427; h=from:subject:date:message-id:to:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=HXC8pZCImkTIDz62osaJBTIFFVM7+EFWJTrh9mly5NY=;
	b=landU4Amx0pvCFvlaorislZa19b4EafLJZ14qLxatAbN4sfqU0Cq55pYcTZ+Q+ERAI9Da6
	+98dnCEskzTywAhB8uDMchQBOUnzDK7sLZ9eAetsjpt7DPamC/8GB6QKA7e5ePEny8DgeN
	ylxbJ+YBXhr1olhD/nsIjxUaFMdStRyKmgRAXJYE9T+kpoproXK+T8FDDH1tan0nUSuC27
	B5s8umihRQTc9nQ2RbWMDn0Uw9Q/HCdio8TIGZS/xf7Gj1JQF9bD3g7eMysMyK0r5W3xpf
	RGBQPH5tuq/2dIVpdnv35JSyOCVL24dY0oh9yesJAx63F3qZ+uxyEApt4waBbw==
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Thu, 17 Dec 2026 10:40:25 +0100
Message-Id: <DNMWPZWFNDFY.173K2C5CO3SBR@bootlin.com>
Subject: Re: [OE-core] [PATCH] uki.bbclass: support automatic device tree
 selection
From: "Mathieu Dubois-Briand" <mathieu.dubois-briand@bootlin.com>
To: <cs@sc.or.at>, <openembedded-core@lists.openembedded.org>
X-Mailer: aerc 0.21.0-0-g5549850facc2
References: <20261207094758.4135748-1-cs@sc.or.at>
In-Reply-To: <20261207094758.4135748-1-cs@sc.or.at>
X-Last-TLS-Session-Version: TLSv1.3
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 17 Dec 2026 09:40:39 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253168

On Mon Dec 7, 2026 at 10:47 AM CET, Christian Schaefer via openembedded-cor=
e wrote:
> Boards that share a kernel may still need different device trees.
> Add UKI_DEVICETREE_AUTO so a single UKI can carry trees for multiple
> boards and systemd-stub can select the matching one at boot.
>
> Check that ukify supports --devicetree-auto only when the new setting
> is used. Add a qemuarm64 selftest that checks the contents and order
> of the two .dtbauto sections and verifies that no fixed .dtb is present.
>
> AI-Generated: Uses GitHub Copilot
> Signed-off-by: Christian Schaefer <cs@sc.or.at>
> ---

Hi Christian,

Sorry, I thought I replied earlier, but forgot to do so.

This patch is conflicting with other recent changes in the uki class.
Do you mind rebasing on master and sending a new version?

Thanks,
Mathieu

--=20
Mathieu Dubois-Briand, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

