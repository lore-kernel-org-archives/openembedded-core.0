Received: from foss.arm.com (foss.arm.com [217.140.110.172])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.76470.1797259385088203072
 for <openembedded-core@lists.openembedded.org>;
 Mon, 14 Dec 2026 06:43:05 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@arm.com header.s=foss header.b=bOtwcKRn;
 spf=pass (domain: arm.com, ip: 217.140.110.172, mailfrom: ross.burton@arm.com)
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 8D3D4143D
	for <openembedded-core@lists.openembedded.org>; Mon, 14 Dec 2026 06:43:01 -0800 (PST)
Received: from cesw-amp-gbt-1s-m12830-04.lab.cambridge.arm.com (usa-sjc-imap-foss1.foss.arm.com [10.121.207.14])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id DC1AF3F628
	for <openembedded-core@lists.openembedded.org>; Mon, 14 Dec 2026 06:43:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797259384; bh=A11PHmMGZIgGdJw0Tu0hD1EF/bb9rqT0gNEJsOUAoIM=;
	h=From:To:Subject:Date:From;
	b=bOtwcKRnGo4tye+/T2JfACjuyjHr9ButntHWujv8HNHDHxMnKlx8kEnuRqqPkgaM/
	 QqELeFDiZfBvZJrFX74PusT2cLd8RBIT9ZtcPun8Cfh0J7f9kXzhnWo3SnFPFzgEUN
	 3VCU9qNOJDcuIPTqYAamPfaHa1aShOl3IRWy5Gsc=
From: Ross Burton <ross.burton@arm.com>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH 1/2] ltp: remove unzip from RDEPENDS
Date: Mon, 14 Dec 2026 14:42:58 +0000
Message-ID: <20261214144259.729001-1-ross.burton@arm.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
X-ARM-No-Footer: NoDisclaimer
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 14 Dec 2026 14:43:09 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252803
Content-Type: text/plain; charset="utf-8"

With the goal of removing unzip from oe-core, remove unzip from ltp's
RDEPENDS.  testcases/commands/unzip will skip if unzip isn't present,
and busybox also provides an unzip binary so the test will still be ran.

Signed-off-by: Ross Burton <ross.burton@arm.com>
---
 meta/recipes-extended/ltp/ltp_20260930.bb | 1 -
 1 file changed, 1 deletion(-)

diff --git a/meta/recipes-extended/ltp/ltp_20260930.bb b/meta/recipes-ext=
ended/ltp/ltp_20260930.bb
index c5f3f2c9df7..cf15911bd61 100644
--- a/meta/recipes-extended/ltp/ltp_20260930.bb
+++ b/meta/recipes-extended/ltp/ltp_20260930.bb
@@ -115,7 +115,6 @@ RDEPENDS:${PN} =3D "\
     python3-kirk \
     procps \
     quota \
-    unzip \
     util-linux \
     which \
     tar \
--=20
2.43.0

