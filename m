Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.23269.1797521620994569391
 for <openembedded-core@lists.openembedded.org>;
 Thu, 17 Dec 2026 07:33:42 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@bootlin.com header.s=dkim header.b=1mEzGMYU;
 spf=pass (domain: bootlin.com, ip: 185.171.202.116, mailfrom: joaomarcos.costa@bootlin.com)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 27F1FC072A4;
	Thu, 17 Dec 2026 15:33:56 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 8581F604ED;
	Thu, 17 Dec 2026 15:33:38 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 19880103C1D3C;
	Thu, 17 Dec 2026 16:33:32 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797521614; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding; bh=jOyEAqkCy+U9F4RKq+1lFh16tKL4ApOkNijBZsbet3A=;
	b=1mEzGMYUOU7umD/G7yMPRjgzg9EXv/4NbbQC3OhwufGy2CcLkXptOofqcI8YteKWj/lhRP
	1thtcjlWeONodVKujHrxp+W6DaedgnMu6O9J45oUxHbNbTm0u9T0QhHS/ivDmH5Nu2uN5c
	HrTbuN71MuKD9fCQMDs1zFgUQnVn4E+cb+4MxsrNJ5ESBazZHjg62dhf1Ii9NKhCFC1mh0
	dtuiyUDd+dEcQpgebmUtF5sOdsD1OlVi4wyj0miJAEWN8UqIyTqv8cBxRemlrf1kFwRpXV
	kTzisg001dA98e/hcu0nE80yjFGBy/yXIxz0Nwwr3wH5RQD8rcSOjrKfb13t+w==
From: =?UTF-8?q?Jo=C3=A3o=20Marcos=20Costa=20=28Schneider=20Electric=29?= <joaomarcos.costa@bootlin.com>
To: openembedded-core@lists.openembedded.org
Cc: thomas.petazzoni@bootlin.com,
	yoann.congal@smile.fr,
	fabien.thomas@smile.fr,
	=?UTF-8?q?Jo=C3=A3o=20Marcos=20Costa=20=28Schneider=20Electric=29?= <joaomarcos.costa@bootlin.com>
Subject: [blacksail][PATCH 0/3] busybox: fix multiple High scored CVEs
Date: Thu, 17 Dec 2026 16:33:22 +0100
Message-ID: <20261217153325.1490697-1-joaomarcos.costa@bootlin.com>
X-Mailer: git-send-email 2.55.0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
X-Last-TLS-Session-Version: TLSv1.3
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 17 Dec 2026 15:33:49 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253214

Hello,

These patches come from fixes available in Busybox's mailing list, that
are not yet merged in master branch, hence the 'Upstream-Status: Submitte=
d'.

They are, however, referenced by Debian's Security tracker and NVD,
e.g.:

https://security-tracker.debian.org/tracker/CVE-2026-38752 (Notes)
https://nvd.nist.gov/vuln/detail/cve-2026-38752 (References to Advisories=
, Solutions, and Tools)

Best regards,

Jo=C3=A3o Marcos Costa (Schneider Electric) (3):
  busybox: fix CVE-2026-38752
  busybox: fix CVE-2026-38753
  busybox: fix CVE-2026-38755

 .../busybox/busybox/CVE-2026-38752.patch      | 85 +++++++++++++++++++
 .../busybox/busybox/CVE-2026-38753.patch      | 56 ++++++++++++
 .../busybox/busybox/CVE-2026-38755.patch      | 72 ++++++++++++++++
 meta/recipes-core/busybox/busybox_1.38.0.bb   |  3 +
 4 files changed, 216 insertions(+)
 create mode 100644 meta/recipes-core/busybox/busybox/CVE-2026-38752.patc=
h
 create mode 100644 meta/recipes-core/busybox/busybox/CVE-2026-38753.patc=
h
 create mode 100644 meta/recipes-core/busybox/busybox/CVE-2026-38755.patc=
h

--=20
2.55.0

