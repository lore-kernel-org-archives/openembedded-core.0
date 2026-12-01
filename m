Received: from foss.arm.com (foss.arm.com [217.140.110.172])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.9536.1796127468196687926
 for <openembedded-core@lists.openembedded.org>;
 Tue, 01 Dec 2026 04:17:48 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@arm.com header.s=foss header.b=N8BRt4++;
 spf=pass (domain: arm.com, ip: 217.140.110.172, mailfrom: ross.burton@arm.com)
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id F2B5B1570
	for <openembedded-core@lists.openembedded.org>; Tue,  1 Dec 2026 04:17:44 -0800 (PST)
Received: from cesw-amp-gbt-1s-m12830-04.lab.cambridge.arm.com (usa-sjc-imap-foss1.foss.arm.com [10.121.207.14])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id 6EEA73F86F
	for <openembedded-core@lists.openembedded.org>; Tue,  1 Dec 2026 04:17:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796127467; bh=giTqWqVf0QBj0xSph4xVvHfMypvt9shQuzmZlEODgts=;
	h=From:To:Subject:Date:In-Reply-To:References:From;
	b=N8BRt4++HPuFPjduT3xOrOzOQYgS1tD6KGSrXT7cdB3Dxd2WxrC4NG+5n62cM4htC
	 d29uoE68vSZHliP3QRMQdgY8I6Vd6Az1V6413ulycDFAI1wxo+6OZ43QHFQuqx9Lgb
	 lQ6mamPO9JOMkVNKo2TGnTr/oUSh0nFTLKB+LBcE=
From: Ross Burton <ross.burton@arm.com>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH 5/8] packagegroup-self-hosted: pull in bsdtar instead of zip
Date: Tue,  1 Dec 2026 12:17:38 +0000
Message-ID: <20261201121743.1889751-5-ross.burton@arm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201121743.1889751-1-ross.burton@arm.com>
References: <20261201121743.1889751-1-ross.burton@arm.com>
MIME-Version: 1.0
X-ARM-No-Footer: NoDisclaimer
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 01 Dec 2026 12:17:57 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251726
Content-Type: text/plain; charset="utf-8"

Info-Zip was last released in 2008 and is both entirely unmaintained and
accumulating CVEs.

libarchive's 'bsdtar' can create zip files, so add that to the package
group to cater for the "create a zip" use-case.  zip isn't part of the
ASSUME_PROVIDED variable so this is actually not needed, but a review
of the contents of this packagegroup can happen in the future.

Signed-off-by: Ross Burton <ross.burton@arm.com>
---
 meta/recipes-core/packagegroups/packagegroup-self-hosted.bb | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/meta/recipes-core/packagegroups/packagegroup-self-hosted.bb =
b/meta/recipes-core/packagegroups/packagegroup-self-hosted.bb
index c3862677819..a17ff3eb9a6 100644
--- a/meta/recipes-core/packagegroups/packagegroup-self-hosted.bb
+++ b/meta/recipes-core/packagegroups/packagegroup-self-hosted.bb
@@ -108,6 +108,7 @@ RDEPENDS:packagegroup-self-hosted-debug =3D " \
     tcf-agent"
=20
 RDEPENDS:packagegroup-self-hosted-extended =3D "\
+    bsdtar \
     bzip2 \
     chrpath \
     cpio \
@@ -172,7 +173,6 @@ RDEPENDS:packagegroup-self-hosted-extended =3D "\
     which \
     xinetd \
     xz \
-    zip \
     zlib \
     zstd \
     "
--=20
2.43.0

