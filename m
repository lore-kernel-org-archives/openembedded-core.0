Received: from foss.arm.com (foss.arm.com [217.140.110.172])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.34082.1796212905361796995
 for <openembedded-core@lists.openembedded.org>;
 Wed, 02 Dec 2026 04:01:45 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@arm.com header.s=foss header.b=aGgenLs0;
 spf=pass (domain: arm.com, ip: 217.140.110.172, mailfrom: ross.burton@arm.com)
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 07A061682
	for <openembedded-core@lists.openembedded.org>; Wed,  2 Dec 2026 04:01:42 -0800 (PST)
Received: from cesw-amp-gbt-1s-m12830-04.lab.cambridge.arm.com (usa-sjc-imap-foss1.foss.arm.com [10.121.207.14])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id 7BC0A3F7D8
	for <openembedded-core@lists.openembedded.org>; Wed,  2 Dec 2026 04:01:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796212904; bh=E1E1/fI0f8ymECDXwBsYJnHcio+hofFUpWq04XUnx94=;
	h=From:To:Subject:Date:In-Reply-To:References:From;
	b=aGgenLs0Fskp3n33LCqMP0uiujbKE0LjijW1bpcBVtRj9QdaXjjXH8ndp/b4S+GhN
	 lB4DGk+3nuACIaeNz6QpQXvMXIeNn4kJfsBY5KCcwp9GIJdVUWoQpSuNlT27ijtJOW
	 BAizypTRjwJ1qTemiCqxzbgbKxKigYmQxGKr7WC8=
From: Ross Burton <ross.burton@arm.com>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH 2/2] python3-flit-core: remove native dependency on unzip-native
Date: Wed,  2 Dec 2026 12:01:38 +0000
Message-ID: <20261202120138.2924660-2-ross.burton@arm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261202120138.2924660-1-ross.burton@arm.com>
References: <20261202120138.2924660-1-ross.burton@arm.com>
MIME-Version: 1.0
X-ARM-No-Footer: NoDisclaimer
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 02 Dec 2026 12:01:52 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251825
Content-Type: text/plain; charset="utf-8"

python_pep517_do_bootstrap_install doesn't use unzip anymore, so we can
remove this dependency.

Signed-off-by: Ross Burton <ross.burton@arm.com>
---
 meta/recipes-devtools/python/python3-flit-core_3.12.0.bb | 1 -
 1 file changed, 1 deletion(-)

diff --git a/meta/recipes-devtools/python/python3-flit-core_3.12.0.bb b/m=
eta/recipes-devtools/python/python3-flit-core_3.12.0.bb
index 786906b4b41..bf90ba19b40 100644
--- a/meta/recipes-devtools/python/python3-flit-core_3.12.0.bb
+++ b/meta/recipes-devtools/python/python3-flit-core_3.12.0.bb
@@ -14,7 +14,6 @@ inherit pypi python_flit_core
=20
 # Need to install by hand as there's a dependency loop
 DEPENDS:remove:class-native =3D " python3-build-native python3-installer=
-native"
-DEPENDS:append:class-native =3D " unzip-native"
=20
 do_compile:class-native () {
     python_flit_core_do_manual_build
--=20
2.43.0

