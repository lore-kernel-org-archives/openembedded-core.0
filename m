Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.14366.1796141333763989132
 for <openembedded-core@lists.openembedded.org>;
 Tue, 01 Dec 2026 08:08:54 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@bootlin.com header.s=dkim header.b=jHbw8aWm;
 spf=pass (domain: bootlin.com, ip: 185.246.85.4, mailfrom: joaomarcos.costa@bootlin.com)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 2DE884E417A5;
	Tue,  1 Dec 2026 16:08:51 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 03B76603CB;
	Tue,  1 Dec 2026 16:08:51 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id D1F6011EA2532;
	Tue, 01 Dec 2026 17:08:45 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796141326; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding; bh=OSM6d6u/gJ5V7VXz/E2j5mAktVALLE0B+YVUWmuaVXA=;
	b=jHbw8aWmiMNNKl22q54SiThydrY13lZMUDcgwud5gEXg5JtVbr4enl6FBfS6z3XX8E/MjO
	7bk94fsm3PvL3r3eHjZOKbwyuePwGdWTPFuu0ej1sR2jOHKHKH9493lQSak3T2GGNW0GgY
	tbNxyo4IK9JcawkOoQTZK6cBNh8voyAtYynPrurfctdUqlY+sYumEMTE2+H/DF7i6Qwwii
	yNDXo5TX3hmv6twCS9nvIb3su0o3cWN0mJVEHRKWb4nnkx47d4zgRez4eQMxSIgyG+ceEn
	isYC2CEFpEWWJ69XSgT1v2d+6BveZRrQCS98fVpgzFSBIvB3W7RF94jvyjly6w==
From: =?UTF-8?q?Jo=C3=A3o=20Marcos=20Costa=20=28Schneider=20Electric=29?= <joaomarcos.costa@bootlin.com>
To: openembedded-core@lists.openembedded.org
Cc: thomas.petazzoni@bootlin.com,
	yoann.congal@smile.fr,
	=?UTF-8?q?Jo=C3=A3o=20Marcos=20Costa=20=28Schneider=20Electric=29?= <joaomarcos.costa@bootlin.com>
Subject: [scarthgap][PATCH 0/3] busybox: fix multiple High scored CVEs
Date: Tue,  1 Dec 2026 16:56:53 +0100
Message-ID: <20261201155656.839273-1-joaomarcos.costa@bootlin.com>
X-Mailer: git-send-email 2.55.0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
X-Last-TLS-Session-Version: TLSv1.3
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 01 Dec 2026 16:09:02 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251749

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

Jo=C3=A3o Marcos Costa (Schneider Electric) (3):
  busybox: fix CVE-2026-38752
  busybox: fix CVE-2026-38753
  busybox: fix CVE-2026-38753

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

