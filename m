Received: from mout-p-101.mailbox.org (mout-p-101.mailbox.org [80.241.56.151])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.13307.1797677252952275868
 for <openembedded-core@lists.openembedded.org>;
 Sat, 19 Dec 2026 02:47:33 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@mailbox.org header.s=mail20150812 header.b=k4w9WkaQ;
 spf=pass (domain: mailbox.org, ip: 80.241.56.151, mailfrom: marek.vasut@mailbox.org)
Received: from smtp2.mailbox.org (smtp2.mailbox.org [IPv6:2001:67c:2050:b231:465::2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-101.mailbox.org (Postfix) with ESMTPS id 4js1SL2mDYz8vGj;
	Sat, 19 Dec 2026 11:47:30 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1797677250;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=f42TTDC4S2K/VXK+5UYWIRxHybn9btXqQkOQOaZiFE4=;
	b=k4w9WkaQYKa4OzO6vSa5OUMkCd9iVixRG4boOyBMDSo/cgsRXkmuP1h/H+sO2P+6+vk5UF
	RFWvgcTK06YbAPgyOmGS59+zS0qP2SjDXncL/eqr9zBzotRdG44y39ViePNZldguiz+KbK
	1adOj2T9KGVHNYgJ0I1Aa0kE8mlhzb2TXe9fvTy14auGHfiHHh5DWwhpLyWLhzrFNiBzzM
	DZPvKS0umWY87oGqWPUF7lUmx5gYmMolJBHe4hIpE0b8YoqNPhfDpOG28YB40DLpaIWd6/
	lPiVZ0izbM+VNOnOm9OmzEfZ7QFeLjq5yavhUG5gWwp0JZGHuDydiA9CmLDqMg==
From: Marek Vasut <marek.vasut@mailbox.org>
To: openembedded-core@lists.openembedded.org
Cc: yoann.congal@smile.fr,
	adrian.freihofer@siemens.com,
	Marek Vasut <marek.vasut@mailbox.org>,
	Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>,
	Rasmus Villemoes <ravi@prevas.dk>,
	Richard Purdie <richard.purdie@linuxfoundation.org>
Subject: [wrynose][PATCH] Revert "image-buildinfo.bbclass: add missing vardeps to buildinfo_target function"
Date: Sat, 19 Dec 2026 11:46:31 +0100
Message-ID: <20261219104728.7727-1-marek.vasut@mailbox.org>
X-Mailer: git-send-email 2.53.0
MIME-Version: 1.0
X-MBO-RS-ID: 7299165083a041f2d09
X-MBO-RS-META: ytm515kpnpbbitknyptam4xtyxupmqnp
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sat, 19 Dec 2026 10:47:36 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253365
Content-Type: text/plain; charset="utf-8"

This reverts commit 9988059d601fe88b2b3c824882dc786447d7bb7a.

This breaks qemuarm nodistro OE wrynose build of core-image-base
with the following addition to local.conf
"
INHERIT +=3D " image-buildinfo "
IMAGE_BUILDINFO_VARS:append =3D " NATIVELSBSTRING "
"

The report is as follows:
"
$ bitbake core-image-base
...
ERROR: When reparsing /oe-core/meta/recipes-core/images/core-image-base.b=
b:do_rootfs, the basehash value changed from d1613bc940983112b7f778e733b3=
105b83fcfda0cc55c8df1a4f48f75e1c1ecf to d95f1ea53f68f04d710c3ec9ee9a4f320=
e27a00b2c5bbe5da5364c8cd1cd3634. The metadata is not deterministic and th=
is needs to be fixed.
ERROR: The following commands may help:
ERROR: $ bitbake core-image-base -cdo_rootfs -Snone
ERROR: Then:
ERROR: $ bitbake core-image-base -cdo_rootfs -Sprintdiff
"

Signed-off-by: Marek Vasut <marek.vasut@mailbox.org>
---
Cc: Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
Cc: Rasmus Villemoes <ravi@prevas.dk>
Cc: Richard Purdie <richard.purdie@linuxfoundation.org>
Cc: Yoann Congal <yoann.congal@smile.fr>
---
Full local.conf:
MACHINE =3D "qemuarm"
DISTRO =3D "nodistro"
USER_CLASSES ?=3D "buildstats"
PATCHRESOLVE =3D "noop"
BB_DISKMON_DIRS ??=3D "\
    STOPTASKS,${TMPDIR},1G,100K \
    STOPTASKS,${DL_DIR},1G,100K \
    STOPTASKS,${SSTATE_DIR},1G,100K \
    STOPTASKS,/tmp,100M,100K \
    HALT,${TMPDIR},100M,1K \
    HALT,${DL_DIR},100M,1K \
    HALT,${SSTATE_DIR},100M,1K \
    HALT,/tmp,10M,1K"
CONF_VERSION =3D "2"
INHERIT +=3D " image-buildinfo "
IMAGE_BUILDINFO_VARS:append =3D " NATIVELSBSTRING "

Full bblayers.conf:
LCONF_VERSION =3D "7"
BBPATH =3D "${TOPDIR}"
BBFILES ?=3D ""
BBLAYERS ?=3D " \
  /oe-core/meta \
  "
---
 meta/classes/image-buildinfo.bbclass | 2 --
 1 file changed, 2 deletions(-)

diff --git a/meta/classes/image-buildinfo.bbclass b/meta/classes/image-bu=
ildinfo.bbclass
index eded3de7191..b83ce650ad4 100644
--- a/meta/classes/image-buildinfo.bbclass
+++ b/meta/classes/image-buildinfo.bbclass
@@ -41,8 +41,6 @@ def buildinfo_target(d):
         vars =3D (d.getVar("IMAGE_BUILDINFO_VARS") or "")
         return image_buildinfo_outputvars(vars, d)
=20
-buildinfo_target[vardeps] +=3D "${IMAGE_BUILDINFO_VARS}"
-
 python buildinfo() {
     if not d.getVar('IMAGE_BUILDINFO_FILE'):
         return
--=20
2.53.0

