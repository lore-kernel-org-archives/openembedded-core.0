Received: from foss.arm.com (foss.arm.com [217.140.110.172])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.183.1797353807879493871
 for <openembedded-core@lists.openembedded.org>;
 Tue, 15 Dec 2026 08:56:47 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@arm.com header.s=foss header.b=uvfR/0f4;
 spf=pass (domain: arm.com, ip: 217.140.110.172, mailfrom: ross.burton@arm.com)
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 955F6497
	for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 08:56:44 -0800 (PST)
Received: from cesw-amp-gbt-1s-m12830-04.lab.cambridge.arm.com (usa-sjc-imap-foss1.foss.arm.com [10.121.207.14])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id D965E3F632
	for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 08:56:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797353807; bh=T+dK56F0Hzm3sYpZYmOfu6ix+qfBVUe6oK+w5CBy2IA=;
	h=From:To:Subject:Date:In-Reply-To:References:From;
	b=uvfR/0f45a+FRAvmfcaQYJpU/Z8ZVMd8H8ViGXlZ68qfNVqZzv0M3REDpyVhkHzQt
	 yyODWZCqmk9cCbPT4YvlM4A0kKQHCtf9+pJk5lm77/6diPwbTSwa42zNap0BWxmafF
	 CgOvTrKqnPROeblfnQtkOqOQlIuYN/Cs5clXzY3s=
From: Ross Burton <ross.burton@arm.com>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH 6/8] kdb: inherit dlopen-rdepends
Date: Tue, 15 Dec 2026 16:56:36 +0000
Message-ID: <20261215165638.3352156-6-ross.burton@arm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261215165638.3352156-1-ross.burton@arm.com>
References: <20261215165638.3352156-1-ross.burton@arm.com>
MIME-Version: 1.0
X-ARM-No-Footer: NoDisclaimer
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 16:56:48 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252930
Content-Type: text/plain; charset="utf-8"

Since kbd 2.9.9[1] the compression libraries are loaded on demand using
dlopen().

[1] kbd 7fdd8de ("libkbdfile: Use zlib to decompress files")

Signed-off-by: Ross Burton <ross.burton@arm.com>
---
 meta/recipes-core/kbd/kbd_2.10.0.bb | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/meta/recipes-core/kbd/kbd_2.10.0.bb b/meta/recipes-core/kbd/=
kbd_2.10.0.bb
index fbdc1c3c197..cb79195b241 100644
--- a/meta/recipes-core/kbd/kbd_2.10.0.bb
+++ b/meta/recipes-core/kbd/kbd_2.10.0.bb
@@ -15,7 +15,7 @@ LICENSE:${PN}-keymaps-pine =3D "GPL-3.0-or-later"
 LICENSE:${PN}-keymaps =3D "GPL-2.0-or-later"
 LICENSE:${PN}-unimaps =3D "GPL-2.0-or-later"
=20
-inherit autotools gettext pkgconfig
+inherit autotools gettext pkgconfig dlopen-rdepends
=20
 DEPENDS +=3D "flex-native"
=20
--=20
2.43.0

