Received: from foss.arm.com (foss.arm.com [217.140.110.172])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.179.1797353805641935836
 for <openembedded-core@lists.openembedded.org>;
 Tue, 15 Dec 2026 08:56:45 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@arm.com header.s=foss header.b=A6NImcDP;
 spf=pass (domain: arm.com, ip: 217.140.110.172, mailfrom: ross.burton@arm.com)
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 6EED0497
	for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 08:56:42 -0800 (PST)
Received: from cesw-amp-gbt-1s-m12830-04.lab.cambridge.arm.com (usa-sjc-imap-foss1.foss.arm.com [10.121.207.14])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id B27963F632
	for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 08:56:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797353805; bh=gxbnQ1GCisx6UDPucys/BFU46pXC19iQGCnN8LO40j8=;
	h=From:To:Subject:Date:In-Reply-To:References:From;
	b=A6NImcDPXOtrGPs9fzhlYZwkRo+rTSNzV7NIc642J8Y3cEaaem5ZYRQXDfXuqOGtP
	 GHO7utPdrm9kl5pkz7Hw9sdAcsVq2cUWMqtUAIciaqUe/et1C/akWMslT2OCmo1rcL
	 F6XBQTfrMRrDgEFTUBtzUib3i3ejSzPQPkx5DVmg=
From: Ross Burton <ross.burton@arm.com>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH 3/8] classes/dlopen-rdepends: handle the 'priority' field being missing
Date: Tue, 15 Dec 2026 16:56:33 +0000
Message-ID: <20261215165638.3352156-3-ross.burton@arm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261215165638.3352156-1-ross.burton@arm.com>
References: <20261215165638.3352156-1-ross.burton@arm.com>
MIME-Version: 1.0
X-ARM-No-Footer: NoDisclaimer
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 16:56:48 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252927
Content-Type: text/plain; charset="utf-8"

This is an optional field, so if it's not set assume the library is
recommend (as per the specification).

Signed-off-by: Ross Burton <ross.burton@arm.com>
---
 meta/classes-recipe/dlopen-rdepends.bbclass | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/meta/classes-recipe/dlopen-rdepends.bbclass b/meta/classes-r=
ecipe/dlopen-rdepends.bbclass
index 17adac0a902..e2b8ed065db 100644
--- a/meta/classes-recipe/dlopen-rdepends.bbclass
+++ b/meta/classes-recipe/dlopen-rdepends.bbclass
@@ -77,7 +77,7 @@ python package_generate_dlopen_deps() {
                         for soname in dep["soname"]:
                             if soname in shlibs:
                                 package, version =3D list(shlibs[soname]=
.values())[0]
-                                dependency =3D dep_map[dep["priority"]]
+                                dependency =3D dep_map[dep.get("priority=
", "required")]
                                 bb.note(f"{pkg}: adding {dependency} on =
{package} via .note.dlopen")
                                 d.appendVar(f"{dependency}:{pkg}", f" {p=
ackage} (>=3D {version})")
                                 break
--=20
2.43.0

