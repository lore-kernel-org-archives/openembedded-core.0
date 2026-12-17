Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.885.1797526070105329222
 for <openembedded-core@lists.openembedded.org>;
 Thu, 17 Dec 2026 08:47:50 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@bootlin.com header.s=dkim header.b=Q9300UYU;
 spf=pass (domain: bootlin.com, ip: 185.246.84.56, mailfrom: joaomarcos.costa@bootlin.com)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 94D7F1A1B08;
	Thu, 17 Dec 2026 16:47:48 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 622E860439;
	Thu, 17 Dec 2026 16:47:48 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 05EFE103C1F10;
	Thu, 17 Dec 2026 17:47:46 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797526067; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding; bh=SXKOlYCM737O+xw/4FlX+eB5MlZaaxawNzheI1aCn/I=;
	b=Q9300UYU+lMgshILkqmu53T1jX+wYdCwesVdCpVCDHnVsEV8po6maiWzCbkhI6vr3D0l+Z
	DdyAyPD/SZCAZm+qGh01gxhec0jnsP0is7qw6F3ebkmINVqOo5VZ5GcDjobYO611KFgYN8
	RrgxrAkhO6b+NnVhh2YxKeLKoJDeU5KQsJfw2l1VmqR1e7nsFLGd1fqvFdg1yZRJTn2v19
	h/BxXicyOX2GsSn5+ezzMwb9S/q9WBS/Q6ARAGTHy2y3/AiRL2yUcVWF1xptA7XNoAF0sp
	76XTxGgGaOC0LbpcAtFhoQwIZ1GDLbU1GQfvhwwwqkEA3SGVmS9bgP2soptOKg==
From: =?UTF-8?q?Jo=C3=A3o=20Marcos=20Costa=20=28Schneider=20Electric=29?= <joaomarcos.costa@bootlin.com>
To: openembedded-core@lists.openembedded.org
Cc: thomas.petazzoni@bootlin.com,
	yoann.congal@smile.fr,
	fabien.thomas@smile.fr,
	=?UTF-8?q?Jo=C3=A3o=20Marcos=20Costa=20=28Schneider=20Electric=29?= <joaomarcos.costa@bootlin.com>
Subject: [wrynose][PATCH 0/3] busybox: fix multiple High scored CVEs
Date: Thu, 17 Dec 2026 17:47:32 +0100
Message-ID: <20261217164735.2860793-1-joaomarcos.costa@bootlin.com>
X-Mailer: git-send-email 2.55.0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
X-Last-TLS-Session-Version: TLSv1.3
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 17 Dec 2026 16:47:55 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253223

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
 meta/recipes-core/busybox/busybox_1.37.0.bb   |  3 +
 4 files changed, 216 insertions(+)
 create mode 100644 meta/recipes-core/busybox/busybox/CVE-2026-38752.patc=
h
 create mode 100644 meta/recipes-core/busybox/busybox/CVE-2026-38753.patc=
h
 create mode 100644 meta/recipes-core/busybox/busybox/CVE-2026-38755.patc=
h

--=20
2.55.0

