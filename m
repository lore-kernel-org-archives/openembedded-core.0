Received: from foss.arm.com (foss.arm.com [217.140.110.172])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.15959.1797006922161947963
 for <openembedded-core@lists.openembedded.org>;
 Fri, 11 Dec 2026 08:35:22 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@arm.com header.s=foss header.b=QS6/N/CO;
 spf=pass (domain: arm.com, ip: 217.140.110.172, mailfrom: ross.burton@arm.com)
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id BEE8715A1
	for <openembedded-core@lists.openembedded.org>; Fri, 11 Dec 2026 08:35:18 -0800 (PST)
Received: from cesw-amp-gbt-1s-m12830-04.lab.cambridge.arm.com (usa-sjc-imap-foss1.foss.arm.com [10.121.207.14])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id 177B93F632
	for <openembedded-core@lists.openembedded.org>; Fri, 11 Dec 2026 08:35:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797006921; bh=n4wWejD3SGXfvzbe1VYGxresTlx2FXdE+e3mKzCRhXo=;
	h=From:To:Subject:Date:In-Reply-To:References:From;
	b=QS6/N/COxzJsD5mBeSz12TmylUh6U7lkGnqCA9Rvv8gQ6SYCO7G//yka/sHbrYFR9
	 XfpYmhtjxxYABimLl7eJNuF1de3vENJBe0DTuxQztqP4JXrg1jT3P8pWOdMrB5oFO8
	 dj6NuH4RZdr0dNWvSk/PBlo7HsEXZN0YeEgB7eP8=
From: Ross Burton <ross.burton@arm.com>
To: openembedded-core@lists.openembedded.org
Subject: [RFC PATCH 2/2] wireplumber: update depends for new module names
Date: Fri, 11 Dec 2026 16:35:18 +0000
Message-ID: <20261211163518.1896842-2-ross.burton@arm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261211163518.1896842-1-ross.burton@arm.com>
References: <20261211163518.1896842-1-ross.burton@arm.com>
MIME-Version: 1.0
X-ARM-No-Footer: NoDisclaimer
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 11 Dec 2026 16:35:31 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252669
Content-Type: text/plain; charset="utf-8"

Signed-off-by: Ross Burton <ross.burton@arm.com>
---
 meta/recipes-multimedia/wireplumber/wireplumber_0.5.20.bb | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/meta/recipes-multimedia/wireplumber/wireplumber_0.5.20.bb b/=
meta/recipes-multimedia/wireplumber/wireplumber_0.5.20.bb
index 24a7dbde089..8e39b35fc5b 100644
--- a/meta/recipes-multimedia/wireplumber/wireplumber_0.5.20.bb
+++ b/meta/recipes-multimedia/wireplumber/wireplumber_0.5.20.bb
@@ -177,6 +177,6 @@ FILES:${PN}-modules =3D ""
 RRECOMMENDS:${PN}-modules +=3D "${PN}-modules-meta"
=20
 FILES:${PN}-ptest +=3D "${datadir}/wireplumber/scripts/lib/test-utils.lu=
a ${datadir}/wireplumber/scripts/lib/suspend-test-utils.lua ${datadir}/wi=
replumber/scripts/testlib.lua"
-RDEPENDS:${PN}-ptest +=3D "${MLPREFIX}pipewire-modules-protocol-native $=
{PN}-scripts \
+RDEPENDS:${PN}-ptest +=3D "${MLPREFIX}pipewire-protocol-native-module ${=
PN}-scripts \
     ${@'dbus' if d.getVar('WP_DBUS_TESTS') =3D=3D 'true' else ''} \
 "
--=20
2.43.0

