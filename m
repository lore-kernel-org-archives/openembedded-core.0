Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.34870.1796216142090611437
 for <openembedded-core@lists.openembedded.org>;
 Wed, 02 Dec 2026 04:55:43 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@bootlin.com header.s=dkim header.b=LQQ6gm7B;
 spf=pass (domain: bootlin.com, ip: 185.246.85.4, mailfrom: joaomarcos.costa@bootlin.com)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 8A6E04E41835;
	Wed,  2 Dec 2026 12:55:39 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 606AE6075F;
	Wed,  2 Dec 2026 12:55:39 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 6F9FB11EA18E3;
	Wed, 02 Dec 2026 13:55:32 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796216134; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding; bh=aZPtN3mrsDIyeRreQvwhGyu57PHdYZ1/bixd+mJ42UA=;
	b=LQQ6gm7BHbcRff4ENLnydCPlnG6h/vUvSZuE/qSj5fdsIQA8wtdiUmXj7C+XBglfqiQYZE
	8ZsHpJrkPe6506RiFby0p7ABJGzv5YNi5drRXJsGQ0auwK2X71ZuBqLl8YmwTtAWZRlc/V
	AUwKedpnSntRmdRtsW1YoQCqgi6ecNrZLH7Ow51rBvSgiBT7Ykv/frdFcbVXWyfv0iBAZr
	ECU00oQZzbzp4c3ffrCBvL0+su0HaYgDBaS3s5YE1AUzLEgLwfrUxMfLMO3UIz+67dSERB
	KWrsUbYvXhMOifsBYO461MgDexkHdvUh7Ke0sjxrC4JLFaea2QiI5HUZihGLug==
From: =?UTF-8?q?Jo=C3=A3o=20Marcos=20Costa=20=28Schneider=20Electric=29?= <joaomarcos.costa@bootlin.com>
To: openembedded-core@lists.openembedded.org
Cc: thomas.petazzoni@bootlin.com,
	yoann.congal@smile.fr,
	Peter Marko <peter.marko@siemens.com>,
	Richard Purdie <richard.purdie@linuxfoundation.org>,
	=?UTF-8?q?Jo=C3=A3o=20Marcos=20Costa=20=28Schneider=20Electric=29?= <joaomarcos.costa@bootlin.com>
Subject: [scarthgap][PATCH] gnutls: set status for CVE-2023-0361
Date: Wed,  2 Dec 2026 13:52:23 +0100
Message-ID: <20261202125223.1670502-1-joaomarcos.costa@bootlin.com>
X-Mailer: git-send-email 2.55.0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
X-Last-TLS-Session-Version: TLSv1.3
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 02 Dec 2026 12:55:53 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251832

From: Peter Marko <peter.marko@siemens.com>

New version of sbom-cve-check makes more torough version validation
and version strings with distro specific suffix is no longer accepted,
thus leaving some CVEs without version to compare (no-version-ranges).

Per [1] this CVE was fixed in v3.8.0.

[1] https://security-tracker.debian.org/tracker/CVE-2023-0361

Signed-off-by: Peter Marko <peter.marko@siemens.com>
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
(From OE-Core rev: 9d9b944d390efdf45196e53e4283e3ec2acfd0fd)
Signed-off-by: Peter Marko <peter.marko@siemens.com>
Signed-off-by: Yoann Congal <yoann.congal@smile.fr>
Signed-off-by: Jo=C3=A3o Marcos Costa (Schneider Electric) <joaomarcos.co=
sta@bootlin.com>
---
 meta/recipes-support/gnutls/gnutls_3.8.4.bb | 1 +
 1 file changed, 1 insertion(+)

diff --git a/meta/recipes-support/gnutls/gnutls_3.8.4.bb b/meta/recipes-s=
upport/gnutls/gnutls_3.8.4.bb
index 7f7f9c9c05..d0363c0643 100644
--- a/meta/recipes-support/gnutls/gnutls_3.8.4.bb
+++ b/meta/recipes-support/gnutls/gnutls_3.8.4.bb
@@ -144,5 +144,6 @@ pkg_postinst_ontarget:${PN}-fips () {
     fi
 }
=20
+CVE_STATUS[CVE-2023-0361] =3D "fixed-version: fixed in version 3.8.0"
 CVE_STATUS[CVE-2026-3832] =3D "fixed-version: vulnerable multi-record OC=
SP response handling was introduced in 3.8.8 and is not present in 3.8.4"
 CVE_STATUS[CVE-2026-1584] =3D "fixed-version: vulnerable code not presen=
t, introduced with 3.8.11"
--=20
2.55.0

