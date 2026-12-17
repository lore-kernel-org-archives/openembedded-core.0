Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.725.1797525803330232590
 for <openembedded-core@lists.openembedded.org>;
 Thu, 17 Dec 2026 08:43:24 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@bootlin.com header.s=dkim header.b=VmWQzdR0;
 spf=pass (domain: bootlin.com, ip: 185.246.85.4, mailfrom: joaomarcos.costa@bootlin.com)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 297454E419DA;
	Thu, 17 Dec 2026 16:43:21 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id F2CBE60439;
	Thu, 17 Dec 2026 16:43:20 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 33027103C104C;
	Thu, 17 Dec 2026 17:43:18 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797525800; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding; bh=UFj6A5/awcik6UciJswMFCwIcWa0O6JfFJA1X6hum2E=;
	b=VmWQzdR0LHlrYhLTuChYJnIT5Qdg7ymmsYrESFlRCPlZDtw1RcmYX5g2RKybjyYMTptaVl
	YId7AYrHsqGBcXxfEapGseVw/rt8Il2GDEnHiisjp221Ezj++H2zzmdQVLFGOt/tfo9kxX
	9vMpCegrRJLfr5zEIX3otl6ay+pKBM2AhMhwTsbDtKGfCIS8cXc1oElGVpD7qJfnDA92Rs
	3ti7/esI9OUVRXQRGtkufv/XKRFe2NCdmmAhn2gXZyqdfRDxhQ+Au27hhmA5VbnwgJ6r2i
	WBVAHx6y0wkGNlQB1lIl06JALV6OMK0gIA1xhQ1elsd0b6gQ32jHy/FtODWmCg==
From: =?UTF-8?q?Jo=C3=A3o=20Marcos=20Costa=20=28Schneider=20Electric=29?= <joaomarcos.costa@bootlin.com>
To: openembedded-core@lists.openembedded.org
Cc: thomas.petazzoni@bootlin.com,
	yoann.congal@smile.fr,
	fabien.thomas@smile.fr,
	=?UTF-8?q?Jo=C3=A3o=20Marcos=20Costa=20=28Schneider=20Electric=29?= <joaomarcos.costa@bootlin.com>
Subject: [PATCH 0/3] busybox: fix multiple High scored CVEs
Date: Thu, 17 Dec 2026 17:43:10 +0100
Message-ID: <20261217164313.2858659-1-joaomarcos.costa@bootlin.com>
X-Mailer: git-send-email 2.55.0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
X-Last-TLS-Session-Version: TLSv1.3
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 17 Dec 2026 16:43:25 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253219

Hello,

These patches come from fixes available in Busybox's mailing list, that
are not yet merged in master branch, hence the 'Upstream-Status: Submitte=
d'.

They are, however, referenced by Debian's Security tracker and NVD,
e.g.:

https://security-tracker.debian.org/tracker/CVE-2026-38752 (Notes)
https://nvd.nist.gov/vuln/detail/cve-2026-38752 (References to Advisories=
, Solutions, and Tools)

While someone else already sent a patch series to provide the same patche=
s, I'm hoping to provide my own, including the references to Debian's Sec=
urity tracker, for master, wrynose, blacksail, and scarthgap.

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

