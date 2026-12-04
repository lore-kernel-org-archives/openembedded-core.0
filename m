Received: from foss.arm.com (foss.arm.com [217.140.110.172])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.7712.1796390125429149899
 for <openembedded-core@lists.openembedded.org>;
 Fri, 04 Dec 2026 05:15:25 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@arm.com header.s=foss header.b=bCfl7iDU;
 spf=pass (domain: arm.com, ip: 217.140.110.172, mailfrom: ross.burton@arm.com)
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 103D714BF
	for <openembedded-core@lists.openembedded.org>; Fri,  4 Dec 2026 05:15:22 -0800 (PST)
Received: from cesw-amp-gbt-1s-m12830-04.lab.cambridge.arm.com (usa-sjc-imap-foss1.foss.arm.com [10.121.207.14])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id 866C33F632
	for <openembedded-core@lists.openembedded.org>; Fri,  4 Dec 2026 05:15:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796390124; bh=8RPRcY36+GtT3B48kyUW6ZtiH7FVXZPA4lmXwZ19Qqs=;
	h=From:To:Subject:Date:In-Reply-To:References:From;
	b=bCfl7iDU+YbzBbT3BHw5GMX8RVk2pgRFG8szfmFA5c2DUhHysc+cW6QeFTZT/MeGN
	 NixGzc/nfvi8rq7ZR1so0W957KhUCWCIIY1/blsni0SXNlJxx8FJo8OfwqQuI5NNjK
	 P1g+YGUBWC9h+3F43+JklY7NwSl+sioBopSjjnvc=
From: Ross Burton <ross.burton@arm.com>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH v2 4/8] oeqa/selftest: update for unzip-native changes
Date: Fri,  4 Dec 2026 13:15:15 +0000
Message-ID: <20261204131519.3476966-4-ross.burton@arm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261204131519.3476966-1-ross.burton@arm.com>
References: <20261204131519.3476966-1-ross.burton@arm.com>
MIME-Version: 1.0
X-ARM-No-Footer: NoDisclaimer
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 04 Dec 2026 13:15:31 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251972
Content-Type: text/plain; charset="utf-8"

The fetch dependencies test needs to reflect the user of
libarchive-native over unzip-native.

Remove unzip-native from the test_image_minimal_vs_base_do_configure
test, as we just need a representative list of native recipes here.

Signed-off-by: Ross Burton <ross.burton@arm.com>
---
 meta/lib/oeqa/selftest/cases/fetch.py       | 4 ++--
 meta/lib/oeqa/selftest/cases/sstatetests.py | 1 -
 2 files changed, 2 insertions(+), 3 deletions(-)

diff --git a/meta/lib/oeqa/selftest/cases/fetch.py b/meta/lib/oeqa/selfte=
st/cases/fetch.py
index 1beef5cfedb..d6effb115f8 100644
--- a/meta/lib/oeqa/selftest/cases/fetch.py
+++ b/meta/lib/oeqa/selftest/cases/fetch.py
@@ -80,7 +80,7 @@ class Dependencies(OESelftestTestCase):
             f =3D self.write_recipe(textwrap.dedent(r), tempdir)
             d =3D tinfoil.parse_recipe_file(f)
             self.assertIn("wget-native", d.getVarFlag("do_fetch", "depen=
ds"))
-            self.assertIn("unzip-native", d.getVarFlag("do_unpack", "dep=
ends"))
+            self.assertIn("libarchive-native", d.getVarFlag("do_unpack",=
 "depends"))
=20
             # Verify that the downloadfilename overrides the URI
             r =3D """
@@ -90,7 +90,7 @@ class Dependencies(OESelftestTestCase):
             f =3D self.write_recipe(textwrap.dedent(r), tempdir)
             d =3D tinfoil.parse_recipe_file(f)
             self.assertIn("wget-native", d.getVarFlag("do_fetch", "depen=
ds"))
-            self.assertIn("unzip-native", d.getVarFlag("do_unpack", "dep=
ends") or "")
+            self.assertIn("libarchive-native", d.getVarFlag("do_unpack",=
 "depends") or "")
=20
             r =3D """
             LICENSE =3D "CLOSED"
diff --git a/meta/lib/oeqa/selftest/cases/sstatetests.py b/meta/lib/oeqa/=
selftest/cases/sstatetests.py
index d33a696ba85..bb85d3818e3 100644
--- a/meta/lib/oeqa/selftest/cases/sstatetests.py
+++ b/meta/lib/oeqa/selftest/cases/sstatetests.py
@@ -886,7 +886,6 @@ expected_sametmp_output, expected_difftmp_output)
 'makedevs-native:do_configure',
 'pigz-native:do_configure',
 'update-rc.d-native:do_configure',
-'unzip-native:do_configure',
 'gnu-config-native:do_configure')
=20
         expected_output =3D ["Task {} couldn't be used from the cache be=
cause:".format(t) for t in change_bbtasks] + [
--=20
2.43.0

