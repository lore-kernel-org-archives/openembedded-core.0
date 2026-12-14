Received: from foss.arm.com (foss.arm.com [217.140.110.172])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.76530.1797259385350761762
 for <openembedded-core@lists.openembedded.org>;
 Mon, 14 Dec 2026 06:43:05 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@arm.com header.s=foss header.b=ijqSk7ht;
 spf=pass (domain: arm.com, ip: 217.140.110.172, mailfrom: ross.burton@arm.com)
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 3A5111476
	for <openembedded-core@lists.openembedded.org>; Mon, 14 Dec 2026 06:43:02 -0800 (PST)
Received: from cesw-amp-gbt-1s-m12830-04.lab.cambridge.arm.com (usa-sjc-imap-foss1.foss.arm.com [10.121.207.14])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id 890A33F628
	for <openembedded-core@lists.openembedded.org>; Mon, 14 Dec 2026 06:43:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797259384; bh=SlQR+IeAoMCqlbjzF/3Kbf81Vm/VqTjXJvasHfkh+jg=;
	h=From:To:Subject:Date:In-Reply-To:References:From;
	b=ijqSk7htWn5JyXwJQ74JRJeU4x3TLkzAtSNAHSgS8bgJHCc4nR2nZfWNDbjnurUI3
	 qktaVPeXB4duvrvp2oHSn1/qJHmBT6NJbmfrrQ+0PYDuNnpWPRpxSZEjj27ZbwKQUd
	 tcv4BaN79WCRF/mzIOF9cJq5O37DAoMSTdYy737o=
From: Ross Burton <ross.burton@arm.com>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH 2/2] python3: remove unzip dependency in python3-ptest
Date: Mon, 14 Dec 2026 14:42:59 +0000
Message-ID: <20261214144259.729001-2-ross.burton@arm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261214144259.729001-1-ross.burton@arm.com>
References: <20261214144259.729001-1-ross.burton@arm.com>
MIME-Version: 1.0
X-ARM-No-Footer: NoDisclaimer
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 14 Dec 2026 14:43:09 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252804
Content-Type: text/plain; charset="utf-8"

busybox's unzip is sufficient for test_shutil, so we don't need to
depend on unzip.

Signed-off-by: Ross Burton <ross.burton@arm.com>
---
 meta/recipes-devtools/python/python3_3.15.2.bb | 1 -
 1 file changed, 1 deletion(-)

diff --git a/meta/recipes-devtools/python/python3_3.15.2.bb b/meta/recipe=
s-devtools/python/python3_3.15.2.bb
index bc273ea0ed5..d1ed7ec3f2b 100644
--- a/meta/recipes-devtools/python/python3_3.15.2.bb
+++ b/meta/recipes-devtools/python/python3_3.15.2.bb
@@ -526,7 +526,6 @@ RDEPENDS:${PN}-ptest =3D "\
     locale-base-de-de \
     sed \
     tzdata \
-    unzip \
 "
 RDEPENDS:${PN}-ptest:append:libc-glibc =3D " locale-base-tr-tr"
 RDEPENDS:${PN}-tkinter +=3D "${@bb.utils.contains('PACKAGECONFIG', 'tk',=
 '${MLPREFIX}tk ${MLPREFIX}tk-lib', '', d)}"
--=20
2.43.0

