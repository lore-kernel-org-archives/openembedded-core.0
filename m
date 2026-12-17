Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.21544.1797517552307876123
 for <openembedded-core@lists.openembedded.org>;
 Thu, 17 Dec 2026 06:25:53 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@bootlin.com header.s=dkim header.b=LgEy/KeJ;
 spf=pass (domain: bootlin.com, ip: 185.246.84.56, mailfrom: joaomarcos.costa@bootlin.com)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 215301A1AFA
	for <openembedded-core@lists.openembedded.org>; Thu, 17 Dec 2026 14:25:50 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id E29DD604ED;
	Thu, 17 Dec 2026 14:25:49 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 30C55103C1EA7;
	Thu, 17 Dec 2026 15:25:43 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797517545; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding; bh=hpdRjBzfmtdgHW6LxWi31qj4ein3Csf8INK8Dw/OFrk=;
	b=LgEy/KeJxdvvtHqIBjr8IZRtoIyw06Ty3XdUgmNbYgLXfaAyAHzXefLBd/ypUXFBRk/WrY
	s78XjPHYYN/8S3w4Mv9mwncDvUe6fglwyLcNGTgWHyUffDSACMqtKrvv0pae4uu0h0Xb8P
	OY1NbKd6NQO8hZcyB7bHJFUg8WA3XO0DfvozFLQ6Pa4MajA60Qj4p3y5K6fg9Uj7BwDQs7
	I+Kkw7kWW/d04jdqP9vcJeP/M4D8um+AKYWsSetiA0U74nJ93IhmEr2OjXoiiO9UNfZRSd
	LgksrGcOqwIYtFGyoyThAVYDZ6l+9eq5/o2awFByIrJbjD93Wzo4M7CfR7/9MQ==
From: =?UTF-8?q?Jo=C3=A3o=20Marcos=20Costa=20=28Schneider=20Electric=29?= <joaomarcos.costa@bootlin.com>
To: openembedded-core@lists.openembedded.org
Cc: thomas.petazzoni@bootlin.com,
	yoann.congal@smile.fr,
	fabien.thomas@smile.fr,
	=?UTF-8?q?Jo=C3=A3o=20Marcos=20Costa=20=28Schneider=20Electric=29?= <joaomarcos.costa@bootlin.com>
Subject: [scarthgap][PATCH v2 0/3] busybox: fix multiple High scored CVEs
Date: Thu, 17 Dec 2026 15:25:30 +0100
Message-ID: <20261217142533.797578-1-joaomarcos.costa@bootlin.com>
X-Mailer: git-send-email 2.55.0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
X-Last-TLS-Session-Version: TLSv1.3
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 17 Dec 2026 14:25:58 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253206

Hello,

These patches come from fixes available in Busybox's mailing list, that
are not yet merged in master branch, hence the 'Upstream-Status: Pending'=
.

They are, however, referenced by Debian's Security tracker and NVD,
e.g.:

https://security-tracker.debian.org/tracker/CVE-2026-38752 (Notes)
https://nvd.nist.gov/vuln/detail/cve-2026-38752 (References to Advisories=
, Solutions, and Tools)

Best regards,

Changes since v1:
- replaced 'Pending' by 'Submitted', to better reflect the upstream
  status of each patch
- fixed the copy-paste error in the third patch's subject
- added the respective references to Debian's Security tracker

Jo=C3=A3o Marcos Costa (Schneider Electric) (3):
  busybox: fix CVE-2026-38752
  busybox: fix CVE-2026-38753
  busybox: fix CVE-2026-38755

 .../busybox/busybox/CVE-2026-38752.patch      | 85 +++++++++++++++++++
 .../busybox/busybox/CVE-2026-38753.patch      | 57 +++++++++++++
 .../busybox/busybox/CVE-2026-38755.patch      | 72 ++++++++++++++++
 meta/recipes-core/busybox/busybox_1.36.1.bb   |  3 +
 4 files changed, 217 insertions(+)
 create mode 100644 meta/recipes-core/busybox/busybox/CVE-2026-38752.patc=
h
 create mode 100644 meta/recipes-core/busybox/busybox/CVE-2026-38753.patc=
h
 create mode 100644 meta/recipes-core/busybox/busybox/CVE-2026-38755.patc=
h

--=20
2.55.0

