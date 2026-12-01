Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.11382.1796134006810355906
 for <openembedded-core@lists.openembedded.org>;
 Tue, 01 Dec 2026 06:06:47 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@bootlin.com header.s=dkim header.b=V/ULUHvu;
 spf=pass (domain: bootlin.com, ip: 185.246.85.4, mailfrom: joaomarcos.costa@bootlin.com)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 5CC7B4E4182E
	for <openembedded-core@lists.openembedded.org>; Tue,  1 Dec 2026 14:06:44 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 28F0D603CB;
	Tue,  1 Dec 2026 14:06:44 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 1090311EA25B9;
	Tue, 01 Dec 2026 15:06:41 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796134003; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding; bh=CTmGkNkDmU2W3YSzzSSIAGwLhCrYezdbrxaZcftsRtc=;
	b=V/ULUHvuA0o78WRR+SDZ7xP1hSBWveZoRbAFY/v2Aoka79aCTDry3At9/Ssf7lZ7DJRZBo
	0YB0PObVVUagOVcSQI84wmeZuGkGK3fbEBERQT0AOYVisk59sWDJleZ67bl6tOP+QPyVtg
	aSAuvW8zd07pRrcMFfgCIoiPhzv+Nxz+XGj52Cwjm8JfvLnUE3RaRxtS9NbShwbwcHe5+M
	ti8nYxORhqo0lZw+uuNDgGXvUTo6EpM0QxH2sS47/5utMtm6nlHN51lh49aUi3Ug798zds
	8rkcdY0Nw+TrkSXbKTvpGU1HSAAWNzjCp1YxGeeK7i+RpO4I4J8Z2TQ7OLODXA==
From: =?UTF-8?q?Jo=C3=A3o=20Marcos=20Costa=20=28Schneider=20Electric=29?= <joaomarcos.costa@bootlin.com>
To: openembedded-core@lists.openembedded.org
Cc: thomas.petazzoni@bootlin.com,
	yoann.congal@smile.fr,
	devanshp@cisco.com,
	=?UTF-8?q?Jo=C3=A3o=20Marcos=20Costa=20=28Schneider=20Electric=29?= <joaomarcos.costa@bootlin.com>
Subject: [scarthgap][PATCH v3 0/3] sqlite3: fix multiple High scored CVEs
Date: Tue,  1 Dec 2026 14:54:19 +0100
Message-ID: <20261201135422.739530-1-joaomarcos.costa@bootlin.com>
X-Mailer: git-send-email 2.55.0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
X-Last-TLS-Session-Version: TLSv1.3
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 01 Dec 2026 14:06:48 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251736

Hello,

These backports focus on the actual fix, ported from the original file
(e.g. ext/session/sqlite3session.c) to sqlite3.c respecting the amalgamat=
ed SQLite layout,
and do not include the changes in files such as 'manifest' and 'manifest.=
uuid'.

Best regards,

Changes since v2:
- added 'Backport Changes' sessions to each inner patch, to explicitly
  list the differences I vaguely mention here in the cover letter's body.

Jo=C3=A3o Marcos Costa (Schneider Electric) (3):
  sqlite3: fix CVE-2026-119373
  sqlite3: fix CVE-2026-119374
  sqlite3: fix CVE-2026-119379

 .../sqlite/sqlite3/CVE-2026-119373.patch      | 58 ++++++++++++++
 .../sqlite/sqlite3/CVE-2026-119374-pre1.patch | 48 +++++++++++
 .../sqlite/sqlite3/CVE-2026-119374-pre2.patch | 63 +++++++++++++++
 .../sqlite/sqlite3/CVE-2026-119374.patch      | 77 ++++++++++++++++++
 .../sqlite/sqlite3/CVE-2026-119379.patch      | 80 +++++++++++++++++++
 meta/recipes-support/sqlite/sqlite3_3.45.3.bb |  7 +-
 6 files changed, 332 insertions(+), 1 deletion(-)
 create mode 100644 meta/recipes-support/sqlite/sqlite3/CVE-2026-119373.p=
atch
 create mode 100644 meta/recipes-support/sqlite/sqlite3/CVE-2026-119374-p=
re1.patch
 create mode 100644 meta/recipes-support/sqlite/sqlite3/CVE-2026-119374-p=
re2.patch
 create mode 100644 meta/recipes-support/sqlite/sqlite3/CVE-2026-119374.p=
atch
 create mode 100644 meta/recipes-support/sqlite/sqlite3/CVE-2026-119379.p=
atch

--=20
2.55.0

