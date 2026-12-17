Received: from foss.arm.com (foss.arm.com [217.140.110.172])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.3184.1797543237882767299
 for <openembedded-core@lists.openembedded.org>;
 Thu, 17 Dec 2026 13:33:58 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@arm.com header.s=foss header.b=j8O0Kx6e;
 spf=pass (domain: arm.com, ip: 217.140.110.172, mailfrom: ross.burton@arm.com)
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 904611476
	for <openembedded-core@lists.openembedded.org>; Thu, 17 Dec 2026 13:33:54 -0800 (PST)
Received: from cesw-amp-gbt-1s-m12830-04.lab.cambridge.arm.com (usa-sjc-imap-foss1.foss.arm.com [10.121.207.14])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id CF5D23F632
	for <openembedded-core@lists.openembedded.org>; Thu, 17 Dec 2026 13:33:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797543237; bh=2N+dy9JJEE5vDbOmQLqB6SLULFkk93CitSuwKqYps1o=;
	h=From:To:Subject:Date:In-Reply-To:References:From;
	b=j8O0Kx6ei0+9ohV13D65SA6sUkecTSzOpQSICH3FC4PIF3JtwD+6J7lhmdpusFRok
	 UzcSu989QbUc+GgSY4n7Tyd60eB+Mi4dtXf9aDS4edKujZsZKfgbYGnVKp33fUbUCk
	 Ro765nJ3oDa1UkmioBO81CMEfKHuQapCHdsVt+00=
From: Ross Burton <ross.burton@arm.com>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH 4/4] python3: remove obsolete bzip2-native DEPENDS
Date: Thu, 17 Dec 2026 21:33:52 +0000
Message-ID: <20261217213352.4091339-4-ross.burton@arm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261217213352.4091339-1-ross.burton@arm.com>
References: <20261217213352.4091339-1-ross.burton@arm.com>
MIME-Version: 1.0
X-ARM-No-Footer: NoDisclaimer
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 17 Dec 2026 21:34:02 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253240
Content-Type: text/plain; charset="utf-8"

It's not obvious why this was a dependency, as there's nothing that uses
the native bzip2 binary or library in the build.

Signed-off-by: Ross Burton <ross.burton@arm.com>
---
 meta/recipes-devtools/python/python3_3.15.3.bb | 1 -
 1 file changed, 1 deletion(-)

diff --git a/meta/recipes-devtools/python/python3_3.15.3.bb b/meta/recipe=
s-devtools/python/python3_3.15.3.bb
index 02b409e3ec6..1cbe7f84f21 100644
--- a/meta/recipes-devtools/python/python3_3.15.3.bb
+++ b/meta/recipes-devtools/python/python3_3.15.3.bb
@@ -56,7 +56,6 @@ ALTERNATIVE_TARGET[python3-config] =3D "${bindir}/pytho=
n${PYTHON_MAJMIN}-config-${
 DEPENDS =3D "\
     autoconf-archive-native \
     bzip2 \
-    bzip2-native \
     expat \
     libffi \
     ncurses \
--=20
2.43.0

