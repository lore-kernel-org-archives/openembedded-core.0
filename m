Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.8317.1796122243413981197
 for <openembedded-core@lists.openembedded.org>;
 Tue, 01 Dec 2026 02:50:43 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@bootlin.com header.s=dkim header.b=Op1BfOej;
 spf=pass (domain: bootlin.com, ip: 185.246.84.56, mailfrom: antonin.godard@bootlin.com)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id B41DD1A18A7
	for <openembedded-core@lists.openembedded.org>; Tue,  1 Dec 2026 10:50:41 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 8B0D7603CB;
	Tue,  1 Dec 2026 10:50:41 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 70C1111EA139B;
	Tue, 01 Dec 2026 11:50:40 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796122241; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=uX17ij2XDdKCiFOYDudNb56KdBFdqFHToc10Bkvg+4A=;
	b=Op1BfOejN2lygVnGvPQHzjV/cKNmWs69k4c015aMUZEWSeFhmp/wOX7SEdFdx4EKYBKDLt
	wA3vnGYPe5Xb9fnRKM+Xh6iy4Rg+r+EbUXaUrOaEpuaVPNyfEw5RuSCeyRRBk4TbySlOhV
	hGBEe2T6Kf5zrOgbQWtLZWhXuoXiPVJRItI9WI0OByn+1lrYtBHzS3z41CAnuj0fsrYp8j
	7gOx1ZKiQMZ1axSdLmUhhSZ6GebFuoiHXyFNlrWZNYqLn9YhmEw12MJTf6QgNggYWlVtet
	bz6MFsIyW8uz0af9b1sL8NMcRP/P0gKkVdAG3rd33Ykxrczm1CWKDbYGRm3nrw==
From: Antonin Godard <antonin.godard@bootlin.com>
Date: Tue, 01 Dec 2026 11:50:25 +0100
Subject: [PATCH 2/2] sanity.conf: bump LAYER_CONF_VERSION
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-refresh-bblayers-conf-sample-v1-2-eef2580c99b3@bootlin.com>
References: <20261201-refresh-bblayers-conf-sample-v1-0-eef2580c99b3@bootlin.com>
In-Reply-To: <20261201-refresh-bblayers-conf-sample-v1-0-eef2580c99b3@bootlin.com>
To: openembedded-core@lists.openembedded.org
Cc: Richard Purdie <richard.purdie@linuxfoundation.org>, 
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 Antonin Godard <antonin.godard@bootlin.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1236;
 i=antonin.godard@bootlin.com; h=from:subject:message-id;
 bh=h18b3oOk1O8umWYzRnetWcshy+UwInIo1GgOcHKON8E=;
 b=owEBbQKS/ZANAwAKAdGAQUApo6g2AcsmYgBrDqZyHEWjZlaq+R7pdhqUeiheLNd5VYgE4TniV
 7ifPym9BjiJAjMEAAEKAB0WIQSGSHJRiN1AG7mg0//RgEFAKaOoNgUCaw6mcgAKCRDRgEFAKaOo
 NvP9D/0eVt6MWKwLkizDyzH9sL5jirj4mCLZs4NKeVB7cP70q6Ef0VZ2EBHNPcuXgtLmIIjf0Cx
 c3BL90YPLo4cGRpny9RtcL9Fk8zmc9xetDqhatELYg3n8j76C8yKi2qRTNg+6t0QSmFv0Cp8ujF
 wWBpU1mXzSTO1K4AWUHQFKkXXYjmGwwzz9dTiu/Esx0p+HRWzHofVtwUp/64SWlck74pGIYz6cy
 CT6OKQTn8d6IVB/3RwYAIY0wKXVndyIPy3Z6TRX9cmihIKUrvJnq4yiyeQfLsUNlLSjDlJs8Lob
 prYEmuiRLYmI3/2PRnH8SFP5azVOqrlf5qIHdixXSQ471XCaywelUQefEMH7q/q47AYmMJULb5c
 nTpFKQw/bBLsLBp1nmDjCLssCObttODGDPGipDNP5jTcS5DfmHe02nqRBnlygxBOx/z3arWt8Si
 qhFqypex6swOyOYL/M1HZG1nnnY/Th01xhCpfE3c9R9gn3adlfzPo6idVPL7m7NWnvZl78YFX/o
 NYQdv5Lb0iz3DHdshkSQjTlJOP9Z+14FkbqNeSmIkJOg6DZcSJGPFAZ19omJKWf/dplQZsjBXQ/
 zcraMnuxjkGFWA04yYxWWpugQ+MOhrSqslZk61sVa0/twOAvRDKiY7n3kofqh2FVZsBU9kaSHVm
 7DBR2w0U5rpQsbw==
X-Developer-Key: i=antonin.godard@bootlin.com; a=openpgp;
 fpr=8648725188DD401BB9A0D3FFD180414029A3A836
X-Last-TLS-Session-Version: TLSv1.3
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 01 Dec 2026 10:50:45 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251710

The recent layer configuration format changes are not
backward-compatible, so bump our LAYER_CONF_VERSION and the one we set
in our template.

Signed-off-by: Antonin Godard <antonin.godard@bootlin.com>
---
 meta/conf/sanity.conf                            | 2 +-
 meta/conf/templates/default/bblayers.conf.sample | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/meta/conf/sanity.conf b/meta/conf/sanity.conf
index ea39170c70..6ec1c57c1c 100644
--- a/meta/conf/sanity.conf
+++ b/meta/conf/sanity.conf
@@ -9,7 +9,7 @@ SANITY_ABIFILE = "${TMPDIR}/abi_version"
 
 SANITY_VERSION ?= "1"
 LOCALCONF_VERSION  ?= "2"
-LAYER_CONF_VERSION ?= "7"
+LAYER_CONF_VERSION ?= "8"
 SITE_CONF_VERSION  ?= "1"
 
 INHERIT += "sanity"
diff --git a/meta/conf/templates/default/bblayers.conf.sample b/meta/conf/templates/default/bblayers.conf.sample
index b7437863e9..356be8584c 100644
--- a/meta/conf/templates/default/bblayers.conf.sample
+++ b/meta/conf/templates/default/bblayers.conf.sample
@@ -1,6 +1,6 @@
 # LAYER_CONF_VERSION is increased each time build/conf/bblayers.conf
 # changes incompatibly
-LCONF_VERSION = "7"
+LCONF_VERSION = "8"
 
 BBLAYERS ?= " \
   ##OEROOT##/meta \

-- 
2.56.0

