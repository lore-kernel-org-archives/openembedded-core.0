Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.98732.1797337668276812278
 for <openembedded-core@lists.openembedded.org>;
 Tue, 15 Dec 2026 04:27:48 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@kernel.org header.s=k20260515 header.b=c7b0+jIQ;
 spf=pass (domain: kernel.org, ip: 172.234.252.31, mailfrom: devnull+daniel.turull.ericsson.com@kernel.org)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 5E6D240833;
	Tue, 15 Dec 2026 12:27:47 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797337667;
	b=QL8tGwGGV4LS6uHn+STOqY1/aGoWbK/0sLaC90quCAXDHscKkMXB/OI3wGTddGp4cODM
	 YopM+YzrwF/TEr+LPytqtq4VBjeWZf/4w38K1BuvMh1xy6Kl908XkQGk6mYwLhXLYaY38
	 uPlY8PKEYSA6J+/KFQ775WF0Oq3ykAkIts90xHUiJlkWKAuTQiNEV3bshRJfgy24b84Rz
	 ndbNDgbl6Q9pF6YEo16Vpy8eB4GvlxY+JvVTrwisRnvNaZvmrI1sncWy7dNOXkjHvLV1H
	 +M2h4ibCSnLJtu+4eGiVaQffBsqgHLn15enbNCyo05YRWGdGdeIa5OKYc4s2zgykM/Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797337667;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=GCHzKpGxM69ZYKph72rhvev005+kAg7w5NLHEI6yixI=;
	b=hKecgcWbmyv7E9jkgJADFRY4LiU4Oy9Gu/IhNxQ76fVqNHIPe0tf0av3kAOtVeZY2Xf4
	 MeEpTgvVEIGVM2d/VxwqRqHG56e9rA1gyqG8hMi/l6FeroaQ7j2A5J+M7QFE1w2gwMYIa
	 uUU/2uv6EK/XZ1HHAD7YcUoALBN2FVxdsvOoIP6FbPxuPNztkudX/O8JJYPAz0dnlziN2
	 oeD6s20oMjmEK4IGXBX92nh1un2LJwwhcQjPEiOHWnv7VGTBSrPA/Bbj/w8oP+a7MjpXJ
	 QdrUCvRNmqKFcH+cAH/ebux6Q/5+805oDXaA5O4iY7prb1n4lx568cl5VcYyW7dU6yg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id AAECB1F01564;
	Tue, 15 Dec 2026 12:27:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797337667;
	bh=GCHzKpGxM69ZYKph72rhvev005+kAg7w5NLHEI6yixI=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=c7b0+jIQlCc4fBM1DUOuAmChiHARD217LwX6zDAUsWgMQ2lh8+EZ5ft2P8wWJyUsk
	 e4j78ZTPG1k4jjAGiz1hkvzKwrMF2tA5TmubjIqMauOVu7mLNiQyCnQY0V9XnpJ0Yn
	 xQAqMvxEGDPrZymYLuV9QSiaA40wf80ywAuc5RvaUm9rOJ1xAn9bIZ1ULCf/xvuCoW
	 F6qXy2VJtxMS2jkEPERElogSGkj8bCi6AabdlLW3F5VTEDBUSbWKBfRAbqVimuulF0
	 dKf6Ya8zKuU/E6V2oxb4me8yAa+00ii1BVD5GeV+EqxmTL0VfaazRe8K6ABnUEphVs
	 M6GIw2wbfB/9w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0CB5C540EB;
	Tue, 15 Dec 2026 12:27:46 +0000 (UTC)
From: Daniel Turull via B4 Relay <devnull+daniel.turull.ericsson.com@kernel.org>
Date: Tue, 15 Dec 2026 12:27:39 +0000
Subject: [scarthgap][PATCH] wget: fix CVE-2026-16599
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261215-wget-cves-v1-1-cca712a2823a@ericsson.com>
X-B4-Tracking: v=1; b=H4sIADoyIWsC/yXMQQqDMBBA0avIrBtIpjRIryIu4mSM48JKJlVBv
 HvTdvng809QzsIKz+aEzJuovJYKd2uAprAkNhKrAS16h7Y1e+JiaGM1ZH1Ed8f48CPUfs08yvF
 7df3f+h5mpvIddEohlymFtYfr+gAKELpJeAAAAA==
X-Change-ID: 20261208-wget-cves-c06d2132d56f
To: openembedded-core@lists.openembedded.org
Cc: Daniel Turull <daniel.turull@ericsson.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797337665; l=4014;
 i=daniel.turull@ericsson.com; s=20261019; h=from:subject:message-id;
 bh=phNvV5sAey5CRID50s0DNSmhKL9GFUXQcX4LeD5kHI8=;
 b=m3406VkdH0btdq7arSqHCOvk2WVV0VOT9Z2eMKrm1tYaYFooIEbWE73/XKuGfpcv0j81xRv0+
 smSf1C54kXUD0L8d+Ci410nAIfV3yy8Omqpq4OxfS0k3mdNTMQjCtgz
X-Developer-Key: i=daniel.turull@ericsson.com; a=ed25519;
 pk=1QF/qsfvjFl7t7iTI/kFZLai0GKLGnc1IqJ5WJopBbY=
X-Endpoint-Received: by B4 Relay for daniel.turull@ericsson.com/20261019
 with auth_id=1240
X-Original-From: Daniel Turull <daniel.turull@ericsson.com>
Reply-To: daniel.turull@ericsson.com
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 12:27:57 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252882

From: Daniel Turull <daniel.turull@ericsson.com>

Backport patch to fix CVE-2026-16599.

References:
  https://nvd.nist.gov/vuln/detail/CVE-2026-16599
  https://osv.dev/list?q=3DCVE-2026-16599

Upstream fix:
  https://gitlab.com/gnuwget/wget/commit/e9697d98e7249b0f68a6be040a4f3dcc=
5bc101fa [osv]

Signed-off-by: Daniel Turull <daniel.turull@ericsson.com>
---
Backport CVE fixes for wget to scarthgap:

wget: fix CVE-2026-16599
---
 .../wget/wget/CVE-2026-16599.patch                 | 63 ++++++++++++++++=
++++++
 meta/recipes-extended/wget/wget_1.21.4.bb          |  1 +
 2 files changed, 64 insertions(+)

diff --git a/meta/recipes-extended/wget/wget/CVE-2026-16599.patch b/meta/=
recipes-extended/wget/wget/CVE-2026-16599.patch
new file mode 100644
index 0000000000..d1c0db5f4b
--- /dev/null
+++ b/meta/recipes-extended/wget/wget/CVE-2026-16599.patch
@@ -0,0 +1,63 @@
+From 2fa19d10b77ca0315f34aa92ed86b4ffa8aa8a71 Mon Sep 17 00:00:00 2001
+From: =3D?UTF-8?q?Tim=3D20R=3DC3=3DBChsen?=3D <tim.ruehsen@gmx.de>
+Date: Sat, 20 Jun 2026 14:39:54 +0200
+Subject: [PATCH] Fix server-controlled unbounded MD5 loop in FTP OPIE
+MIME-Version: 1.0
+Content-Type: text/plain; charset=3DUTF-8
+Content-Transfer-Encoding: 8bit
+
+* src/ftp-basic.c (ftp_login): Limit the skey sequence to 9999.
+
+Report:
+wget accepts an unbounded server-controlled integer as the iteration
+count for its OPIE/S-KEY MD5 key-derivation loop. No upper bound is
+enforced on the sequence number supplied by the server in the FTP
+challenge line. The value is passed directly to skey_response() as a
+loop counter, causing wget to perform up to ~2.1 billion full MD5
+computations before responding to the authentication challenge.
+
+Reported-by: Micha=C5=82 Majchrowicz and Marcin Wyczechowski
+
+CVE: CVE-2026-16599
+Upstream-Status: Backport [https://gitlab.com/gnuwget/wget/commit/e9697d=
98e7249b0f68a6be040a4f3dcc5bc101fa]
+Signed-off-by: Daniel Turull <daniel.turull@ericsson.com>
+---
+ src/ftp-basic.c | 15 +++++++++++----
+ 1 file changed, 11 insertions(+), 4 deletions(-)
+
+diff --git a/src/ftp-basic.c b/src/ftp-basic.c
+index d999027a..f648f9e7 100644
+--- a/src/ftp-basic.c
++++ b/src/ftp-basic.c
+@@ -204,12 +204,11 @@ ftp_login (int csock, const char *acc, const char =
*pass)
+       "331 s/key ",
+       "331 opiekey "
+     };
+-    size_t i;
+     const char *seed =3D NULL;
+=20
+-    for (i =3D 0; i < countof (skey_head); i++)
++    for (size_t i =3D 0; i < countof (skey_head); i++)
+       {
+-        int l =3D strlen (skey_head[i]);
++        size_t l =3D strlen (skey_head[i]);
+         if (0 =3D=3D c_strncasecmp (skey_head[i], respline, l))
+           {
+             seed =3D respline + l;
+@@ -222,7 +221,15 @@ ftp_login (int csock, const char *acc, const char *=
pass)
+=20
+         /* Extract the sequence from SEED.  */
+         for (; c_isdigit (*seed); seed++)
+-          skey_sequence =3D 10 * skey_sequence + *seed - '0';
++          {
++            skey_sequence =3D 10 * skey_sequence + *seed - '0';
++            if (skey_sequence > 9999)
++              {
++                xfree (respline);
++                return FTPLOGREFUSED;
++              }
++          }
++
+         if (*seed =3D=3D ' ')
+           ++seed;
+         else
diff --git a/meta/recipes-extended/wget/wget_1.21.4.bb b/meta/recipes-ext=
ended/wget/wget_1.21.4.bb
index 6ae0fc75b1..e755e04860 100644
--- a/meta/recipes-extended/wget/wget_1.21.4.bb
+++ b/meta/recipes-extended/wget/wget_1.21.4.bb
@@ -10,6 +10,7 @@ SRC_URI =3D "${GNU_MIRROR}/wget/wget-${PV}.tar.gz \
            file://CVE-2026-58472-regression.patch \
            file://CVE-2026-58470.patch \
            file://CVE-2026-58470-regression.patch \
+          file://CVE-2026-16599.patch \
           "
=20
 SRC_URI[sha256sum] =3D "81542f5cefb8faacc39bbbc6c82ded80e3e4a88505ae72ea=
51df27525bcde04c"

---
base-commit: f8a0c99b3a8130d2ce60ecdec01f0b6c4b79b305
change-id: 20261208-wget-cves-c06d2132d56f

Best regards,
-- =20
Daniel Turull <daniel.turull@ericsson.com>


