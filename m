Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.8315.1796122242687600476
 for <openembedded-core@lists.openembedded.org>;
 Tue, 01 Dec 2026 02:50:43 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@bootlin.com header.s=dkim header.b=VKYD8s2S;
 spf=pass (domain: bootlin.com, ip: 185.171.202.116, mailfrom: antonin.godard@bootlin.com)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 53F48C2B9CB;
	Tue,  1 Dec 2026 10:50:50 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id D3AA3603CB;
	Tue,  1 Dec 2026 10:50:39 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id E906511EA1305;
	Tue, 01 Dec 2026 11:50:37 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796122239; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding; bh=m/XVjXwe2fDyeNprHhdY8rk9Cvd0TFoCbMXgMvGx2L8=;
	b=VKYD8s2SB39D6fTQM7TN0yHa2LlEBdt0spo4XpKbB+rLhqdbfblffIS9bSUqzzbnUT3VYD
	799dmHSkCqJr+5cvXb1HgHELPW+5a3tMLiO1EjFP+R1dybqh2ClyBoESF6PNaekXuhEb/6
	sd4ulMQcpedQCavsAW6tA5PB7P5kY15IHK0wgTLf/E7TzQl+rgkgw93LL58yIZcJTGU7+/
	arah6r/cUp41eJ1vQbnnr9/l/cjc6F28ARJUalyxwepsVvAIMWjVv+OCahWSjAt66vPMrL
	y43CTsKuNkW92XkNCe7XjPIqJMEO/uw1NPGw49OPq0C0/qKQiflyt2Adf8LyEQ==
From: Antonin Godard <antonin.godard@bootlin.com>
Subject: [PATCH 0/2] Refresh bblayers.conf.sample/sanity.conf wrt recent
 layer.conf changes
Date: Tue, 01 Dec 2026 11:50:23 +0100
Message-Id: <20261201-refresh-bblayers-conf-sample-v1-0-eef2580c99b3@bootlin.com>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQqDQAxA0atI1g04Iyh6ldLFTIwasaMktrSId
 ++0XT74/AOMVdigKw5QforJmjLcpQCaQhoZpc8GX/ra+dKh8qBsE8a4hDerIa1pQAv3bWF0TVX
 3DVFLoYK82HItr9/+evvbHnFm2r9POM8PaH6cMoAAAAA=
X-Change-ID: 20261201-refresh-bblayers-conf-sample-1736d7cc9ca3
To: openembedded-core@lists.openembedded.org
Cc: Richard Purdie <richard.purdie@linuxfoundation.org>, 
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 Antonin Godard <antonin.godard@bootlin.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=774;
 i=antonin.godard@bootlin.com; h=from:subject:message-id;
 bh=4k0FrCYuDVsjqBprYDpdP1dnX2+kcQNnAAHOaEdz2Yg=;
 b=owEBbQKS/ZANAwAKAdGAQUApo6g2AcsmYgBrDqZxM5qaGPA9KvF5SSRgpKKCaSNJFz1zrA7co
 9jVlqjGaF+JAjMEAAEKAB0WIQSGSHJRiN1AG7mg0//RgEFAKaOoNgUCaw6mcQAKCRDRgEFAKaOo
 NkI1D/45aGo35DcB47/43ccssjw1DyPP3DTqMYvkL0EFGXiaAPoMDnJDgc1aG9M7IlvegymHkPY
 qKyFz4zV+U3Gui9EtKgDPXdHfV1rzfZJLACnNq8ko25+P9fBAtZ1w59OcIa+xwk80yfAhcw7oKW
 vfUdi26b3B99Vzy8TpEwuYu+9h8IB6JloQ4plWlGKh0aOp46Mbowk3mRktf+Y6GHY0aq5BZueH9
 yCz890ICJzWOsD+0pOSBVheKAUU/9zPSRQX6cUs5AiAEyHxJrGkCCmlnwj8sM/S//4/YljB1zLX
 G3Lsge+6nKqc5fTGtoIHGvvIgYmYgiVycrCUEJfyeWmCk8A3l0hJRm/Lthka1GU/SN5V7yr5Kty
 7eoHnj+cnZi+l4L3JbyWp20Qcsrx1YGqYk2JEnKSwgSDG0ochbiFrNNsbrOkrml+syYy6Pf6fmU
 JJBi95dIPdv6TsPecYj+N5TBuC8pwNHMXweH2t8498YSAv3ZW8FLggpUZ0g/f0IKvFYlDJ7D2mc
 BHBns5hhmYsbt3nwQH2IfwAaTb7XdQEIJB6kwbNXnP8YrasKhKNUmTShXcRmQONCFvmT1C+ygf4
 A65pWeTPNe/FPdWUwOtTvQ80jdUDV1bYoyaYzSxIjzRldq74djT+vIw/EAVAx82gGX/FOJfJh6g
 aTpVCRNCtJk3h+g==
X-Developer-Key: i=antonin.godard@bootlin.com; a=openpgp;
 fpr=8648725188DD401BB9A0D3FFD180414029A3A836
X-Last-TLS-Session-Version: TLSv1.3
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 01 Dec 2026 10:50:45 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251709

Noticed this while refreshing the docs. This is to apply on current
master-next, after the layer configuration format change.

Patch 2/2: I'm not sure if this is what we want to do but this might
make sense to do now with all the recent layer configuration format
changes.

Signed-off-by: Antonin Godard <antonin.godard@bootlin.com>
---
Antonin Godard (2):
      templates: bblayers.conf.sample: remove unneeded assignments
      sanity.conf: bump LAYER_CONF_VERSION

 meta/conf/sanity.conf                            | 2 +-
 meta/conf/templates/default/bblayers.conf.sample | 5 +----
 2 files changed, 2 insertions(+), 5 deletions(-)
---
base-commit: 2215f1cdac2ae8d1eb7ae791ba4745b017fda721
change-id: 20261201-refresh-bblayers-conf-sample-1736d7cc9ca3

