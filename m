Received: from foss.arm.com (foss.arm.com [217.140.110.172])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.13194.1796302897943642961
 for <openembedded-core@lists.openembedded.org>;
 Thu, 03 Dec 2026 05:01:38 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@arm.com header.s=foss header.b=Wk0E5Bgy;
 spf=pass (domain: arm.com, ip: 217.140.110.172, mailfrom: ross.burton@arm.com)
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 8E93A14BF
	for <openembedded-core@lists.openembedded.org>; Thu,  3 Dec 2026 05:01:34 -0800 (PST)
Received: from cesw-amp-gbt-1s-m12830-04.lab.cambridge.arm.com (usa-sjc-imap-foss1.foss.arm.com [10.121.207.14])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id 0607D3F86F
	for <openembedded-core@lists.openembedded.org>; Thu,  3 Dec 2026 05:01:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796302897; bh=KardocL+Ga1R7UonvmXSOKghAeUDzcTrS9rf6pq0H5o=;
	h=From:To:Subject:Date:From;
	b=Wk0E5BgyiOz5m18BVG8L+zjPJXfq2FLn9tpmf0Nji+iucrgwSsNke5x7Ixu/TK84R
	 UkpI0wRimt/6SrWvWg/BohhUikrjg/1gUPVkHFrnR2bN6j1+U92BTChhtvln9x1mV0
	 bMCX/fxQKDadMftWFci5ADO++5Q+bCDZv2+xm8EA=
From: Ross Burton <ross.burton@arm.com>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH] python3-unittest-automake-output: upgrade 0.4 -> 0.5
Date: Thu,  3 Dec 2026 13:01:28 +0000
Message-ID: <20261203130128.3389153-1-ross.burton@arm.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
X-ARM-No-Footer: NoDisclaimer
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 03 Dec 2026 13:01:43 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251888
Content-Type: text/plain; charset="utf-8"

Upstream changelog:

- pyproject.toml: raise flit-core dependency to <5
- tests: handle new dict comparison output in pytest 9.2.0
- pytest: use hookimpl(trylast=3DTrue) instead of mark.trylast
- Rewrite the PyTest plugin

Drop now-redundant patches.

Signed-off-by: Ross Burton <ross.burton@arm.com>
---
 ...tput_0.4.bb =3D> python3-unittest-automake-output_0.5.bb} | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)
 rename meta/recipes-devtools/python/{python3-unittest-automake-output_0.=
4.bb =3D> python3-unittest-automake-output_0.5.bb} (60%)

diff --git a/meta/recipes-devtools/python/python3-unittest-automake-outpu=
t_0.4.bb b/meta/recipes-devtools/python/python3-unittest-automake-output_=
0.5.bb
similarity index 60%
rename from meta/recipes-devtools/python/python3-unittest-automake-output=
_0.4.bb
rename to meta/recipes-devtools/python/python3-unittest-automake-output_0=
.5.bb
index f16cda97c39..c75a758fd59 100644
--- a/meta/recipes-devtools/python/python3-unittest-automake-output_0.4.b=
b
+++ b/meta/recipes-devtools/python/python3-unittest-automake-output_0.5.b=
b
@@ -3,12 +3,9 @@ HOMEPAGE =3D "https://gitlab.com/rossburton/python-unitt=
est-automake-output"
 LICENSE =3D "MIT"
 LIC_FILES_CHKSUM =3D "file://LICENSE;md5=3Df6f16008d9fb7349f06609329f1ab=
93b"
=20
-SRC_URI =3D "git://gitlab.com/rossburton/python-unittest-automake-output=
;protocol=3Dhttps;branch=3Dmain;tag=3D${PV} \
-           file://0001-pytest-use-hookimpl-trylast-True-instead-of-mark.=
try.patch \
-           file://0002-pyproject.toml-allow-building-with-flit_core-4.pa=
tch \
-           "
+SRC_URI =3D "git://gitlab.com/rossburton/python-unittest-automake-output=
;protocol=3Dhttps;branch=3Dmain;tag=3D${PV}"
=20
-SRCREV =3D "4d64324a8910ad28b3157f902c35f19fcb479bc0"
+SRCREV =3D "b04271fdc536fb0fdc8000769123dbddbd9a76cf"
=20
 inherit python_flit_core
=20
--=20
2.43.0

