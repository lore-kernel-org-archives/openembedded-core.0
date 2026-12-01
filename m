Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.8316.1796122243329555434
 for <openembedded-core@lists.openembedded.org>;
 Tue, 01 Dec 2026 02:50:43 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@bootlin.com header.s=dkim header.b=DndzEazF;
 spf=pass (domain: bootlin.com, ip: 185.246.84.56, mailfrom: antonin.godard@bootlin.com)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id E2DCA1A189B
	for <openembedded-core@lists.openembedded.org>; Tue,  1 Dec 2026 10:50:40 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id A8B8B603CB;
	Tue,  1 Dec 2026 10:50:40 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id A4A7C11EA13BE;
	Tue, 01 Dec 2026 11:50:39 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796122240; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=nqa6ImBLMCZs6T6aBPIcVaVcJI35mMy3ZnaAcvY/WRw=;
	b=DndzEazF0EQYxlfn+ubgSfqgZ7DTgLHFy7YscTAksg/AmdHSMQ37LjhBOoDa7ku3HdCv7g
	9tL2al5QiAbzMbRXQWnEUhzU1FYlU00Hmfvs7x4L9V+nZfZlauSR01B3KpTlPQsSd8hNxf
	zVyccbx50TvK7iFflpKVSpcb+AfCUGs6jUphjN4WvUHVQc6cODYtW+QzWyc8ge397OU3xb
	uALT9YyzTWzjrkWM7qmPRN5Eb/v4e2j7VrjhnGd0RL/OLFQWaY46s86IrfBFej+KBhvNDO
	ZEuhcnEBM9HQNdgDTYewr+77Qay2FicDshaGVsGjFcjj9oxfIj3wdNQPJIztVw==
From: Antonin Godard <antonin.godard@bootlin.com>
Date: Tue, 01 Dec 2026 11:50:24 +0100
Subject: [PATCH 1/2] templates: bblayers.conf.sample: remove unneeded
 assignments
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-refresh-bblayers-conf-sample-v1-1-eef2580c99b3@bootlin.com>
References: <20261201-refresh-bblayers-conf-sample-v1-0-eef2580c99b3@bootlin.com>
In-Reply-To: <20261201-refresh-bblayers-conf-sample-v1-0-eef2580c99b3@bootlin.com>
To: openembedded-core@lists.openembedded.org
Cc: Richard Purdie <richard.purdie@linuxfoundation.org>, 
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 Antonin Godard <antonin.godard@bootlin.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=714;
 i=antonin.godard@bootlin.com; h=from:subject:message-id;
 bh=XLdFf9GqK9LCXGaUxd+iVTONgAmP5J8tmwl10D9MHXk=;
 b=owEBbQKS/ZANAwAKAdGAQUApo6g2AcsmYgBrDqZy0P3c9M/DVVnQJSSEGQPrUtKcjV6LoErtl
 d6MZ8CK5maJAjMEAAEKAB0WIQSGSHJRiN1AG7mg0//RgEFAKaOoNgUCaw6mcgAKCRDRgEFAKaOo
 Nu8iD/9ChmK0WlRTSsSNNuUhpFsOWTiXjPjHsnSWjYBJ57/3z7RK1d183FyCFzthoaZ2lWLEXdz
 4e6rgKULZso3BiHlPJAEz0ytFFpevStl2ZUWh03gTqUr8XZhhIGMVsDEqv9zqpo4sSA2bX8B6wg
 GfnvrUBHhuhjWyNbpniE2Xkc3zsz2+d/er0GMe4UFdNUoGtMrwure3ADPv0jWZuydUTiiqIkOd1
 TNRmVX/EcxJWx64WftRcSSt+u4gKdzU81jmALClOTFvIM+p2IG7CXGH9MNFyKagB1Q0SGP8jyxI
 IF9oaOIBEhRbf7QuNVb3M7YAPO9nFJXrhaxuIKuTb9rdPS0eMkhNgnxBEf3Y2gIZZtid/Sufljj
 PXHjc9elaZye10FJgRnqVeQdK80pRn5nv8oXFtkhM74KdyRGn6fb8siUdmpKGo5950wpLXHyBda
 fXxpzzr4Yz/3aZG0qdV2zU+YCODVAVY2+G7XSIfHKTGQUBvOhDwp546TvQasJr/J2GfIFWiGaty
 MgvuK+cUvhMp3d6Etj6ScCa7SdD+Vf4QLzJKwHQ9gDUjN23rQkBX+2UL9ZcjOh+uKorHPKGXjhq
 uUiwgEBWkdwnvLeziC6zWqYMFYEBDIcM1MaNY9HTjLp9vaIVypDMpTxXYkHWk7OskBc3TMInJC8
 0s1IZGHInmQAO/w==
X-Developer-Key: i=antonin.godard@bootlin.com; a=openpgp;
 fpr=8648725188DD401BB9A0D3FFD180414029A3A836
X-Last-TLS-Session-Version: TLSv1.3
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 01 Dec 2026 10:50:45 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251711

After the layer configuration format changes, the BBPATH and BBFILES
variables no longer need to be set in this file.

Signed-off-by: Antonin Godard <antonin.godard@bootlin.com>
---
 meta/conf/templates/default/bblayers.conf.sample | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/meta/conf/templates/default/bblayers.conf.sample b/meta/conf/templates/default/bblayers.conf.sample
index c985f4f242..b7437863e9 100644
--- a/meta/conf/templates/default/bblayers.conf.sample
+++ b/meta/conf/templates/default/bblayers.conf.sample
@@ -2,9 +2,6 @@
 # changes incompatibly
 LCONF_VERSION = "7"
 
-BBPATH = "${TOPDIR}"
-BBFILES ?= ""
-
 BBLAYERS ?= " \
   ##OEROOT##/meta \
   "

-- 
2.56.0

