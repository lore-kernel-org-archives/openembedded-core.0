Received: from foss.arm.com (foss.arm.com [217.140.110.172])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.9235.1796986244134960056
 for <openembedded-core@lists.openembedded.org>;
 Fri, 11 Dec 2026 02:50:44 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@arm.com header.s=foss header.b=FpgY2nHd;
 spf=pass (domain: arm.com, ip: 217.140.110.172, mailfrom: ross.burton@arm.com)
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 0595F1476
	for <openembedded-core@lists.openembedded.org>; Fri, 11 Dec 2026 02:50:41 -0800 (PST)
Received: from cesw-amp-gbt-1s-m12830-04.lab.cambridge.arm.com (usa-sjc-imap-foss1.foss.arm.com [10.121.207.14])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id 412733F632
	for <openembedded-core@lists.openembedded.org>; Fri, 11 Dec 2026 02:50:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796986243; bh=MarGjDapXjyHBfE/rMdjIPllQZ/8SPZdDBMh3XsLYxg=;
	h=From:To:Subject:Date:In-Reply-To:References:From;
	b=FpgY2nHdzO2neL5K9W05phpuV41o/ZIl6Tp8kaX/3tGAGp4Qkze1IaL/A2UvkxJCj
	 hHW6O4rM6oVS8fkU6pM/mX4REqZcQHjOcPvKfXIgOdHq5JyXPGGSkNgzIbQxyiSHeh
	 ti6ub7RfSGCnz7AwDUYepVifayTlThP39GH1qaks=
From: Ross Burton <ross.burton@arm.com>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH 4/4] qemu: remove duplicate pipewire PACKAGECONFIG
Date: Fri, 11 Dec 2026 10:50:27 +0000
Message-ID: <20261211105037.3608665-4-ross.burton@arm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211105037.3608665-1-ross.burton@arm.com>
References: <20261211105037.3608665-1-ross.burton@arm.com>
MIME-Version: 1.0
X-ARM-No-Footer: NoDisclaimer
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 11 Dec 2026 10:50:52 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252618
Content-Type: text/plain; charset="utf-8"

There is a duplicate pipewire PACKAGECONFIG, remove one of them.

Signed-off-by: Ross Burton <ross.burton@arm.com>
---
 meta/recipes-devtools/qemu/qemu.inc | 1 -
 1 file changed, 1 deletion(-)

diff --git a/meta/recipes-devtools/qemu/qemu.inc b/meta/recipes-devtools/=
qemu/qemu.inc
index b6a9813f21e..83367d52b7d 100644
--- a/meta/recipes-devtools/qemu/qemu.inc
+++ b/meta/recipes-devtools/qemu/qemu.inc
@@ -237,7 +237,6 @@ PACKAGECONFIG[slirp] =3D "--enable-slirp,--disable-sl=
irp,libslirp"
 PACKAGECONFIG[brlapi] =3D "--enable-brlapi,--disable-brlapi"
 PACKAGECONFIG[jack] =3D "--enable-jack,--disable-jack,jack,"
 PACKAGECONFIG[debuginfo] =3D "--enable-libdw,--disable-libdw,elfutils"
-PACKAGECONFIG[pipewire] =3D "--enable-pipewire,--disable-pipewire,pipewi=
re"
 PACKAGECONFIG[sndio] =3D "--enable-sndio,--disable-sndio,sndio"
 PACKAGECONFIG[libkeyutils] =3D "--enable-libkeyutils,--disable-libkeyuti=
ls,keyutils"
=20
--=20
2.43.0

