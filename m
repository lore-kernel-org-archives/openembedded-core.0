Received: from mout-p-201.mailbox.org (mout-p-201.mailbox.org [80.241.56.171])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.5907.1795910849306321470
 for <openembedded-core@lists.openembedded.org>;
 Sat, 28 Nov 2026 16:07:29 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@mailbox.org header.s=mail20150812 header.b=h2oU3k1k;
 spf=pass (domain: mailbox.org, ip: 80.241.56.171, mailfrom: marek.vasut@mailbox.org)
Received: from smtp2.mailbox.org (smtp2.mailbox.org [IPv6:2001:67c:2050:b231:465::2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-201.mailbox.org (Postfix) with ESMTPS id 4jcSC16TcHzMlm5;
	Sun, 29 Nov 2026 01:07:25 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1795910845;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=aG/nDz8C2lmRaetThyFQ306HScwyj0FmM5g1Z9yMF54=;
	b=h2oU3k1k+tTxM7AZrshiyjNCg99XeO2l5owrYnGe7WuNgBk+VrL9fd18OqkceGJl/aiTvt
	b2wfhclyZtX0FiN8uKBjqueIJCI9yXADPzdOoYFG22oBhYjAo1sSSJJsk6P+8jWJSjkGN/
	6HAFR0f7piFwv/y29K2iKTmgxWAFhWjYsOKc9Yt/a8S4hCUTzecBEL8x1YYp1umFVKe2zb
	e1hP9h0lWiNxpgfxmehBwcnjJeU9SJg/oKjfruKGOahEY0tr5AEz9AKyVP5GxlYm0JTIMz
	OpUSAOynJnhtKNTv88Q0wvmW+LrafGBHO4QKicrIlLUD396w5UtbiOOnnu+r0A==
From: Marek Vasut <marek.vasut@mailbox.org>
To: openembedded-core@lists.openembedded.org
Cc: Marek Vasut <marek.vasut@mailbox.org>,
	Fabio Estevam <festevam@gmail.com>,
	Ross Burton <ross.burton@arm.com>,
	Ryan Eatmon <reatmon@ti.com>,
	Yoann Congal <yoann.congal@smile.fr>
Subject: [PATCH 2/2] selftest: uboot: Test UBOOT_ELF_SREC
Date: Sun, 29 Nov 2026 01:07:09 +0100
Message-ID: <20261129000720.272757-2-marek.vasut@mailbox.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261129000720.272757-1-marek.vasut@mailbox.org>
References: <20261129000720.272757-1-marek.vasut@mailbox.org>
MIME-Version: 1.0
X-MBO-RS-ID: 9efa5e564baefc5f3f4
X-MBO-RS-META: uw6bqpyaxo1shx56171puusku6a6wdqp
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sun, 29 Nov 2026 00:07:37 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251511
Content-Type: text/plain; charset="utf-8"

Test handling of UBOOT_ELF_SREC , which is a configuration that ships
u-boot-elf.srec alongside U-Boot build artifacts. The u-boot.elf may
not be built by default, so build it explicitly via UBOOT_MAKE_TARGET.
Test for the u-boot-elf.srec file existence after the build and confirm
that it is an S-record file by matching on the leading Sn characters
that must be present in an S-record file.

Signed-off-by: Marek Vasut <marek.vasut@mailbox.org>
---
Cc: Fabio Estevam <festevam@gmail.com>
Cc: Ross Burton <ross.burton@arm.com>
Cc: Ryan Eatmon <reatmon@ti.com>
Cc: Yoann Congal <yoann.congal@smile.fr>
---
DEPENDS: https://lists.openembedded.org/g/openembedded-core/message/25030=
3
         https://patchwork.yoctoproject.org/project/oe-core/patch/2026111=
6011833.2775540-1-marek.vasut@mailbox.org/
---
 meta/lib/oeqa/selftest/cases/uboot.py | 26 ++++++++++++++++++++++++++
 1 file changed, 26 insertions(+)

diff --git a/meta/lib/oeqa/selftest/cases/uboot.py b/meta/lib/oeqa/selfte=
st/cases/uboot.py
index fc2aea7d03a..556b1277330 100644
--- a/meta/lib/oeqa/selftest/cases/uboot.py
+++ b/meta/lib/oeqa/selftest/cases/uboot.py
@@ -6,7 +6,9 @@
 #
=20
 import os
+import re
 import textwrap
+import oeqa.utils.ftools as ftools
=20
 from oeqa.selftest.case import OESelftestTestCase
 from oeqa.utils.commands import bitbake, runqemu, get_bb_var, get_bb_var=
s
@@ -118,6 +120,30 @@ QB_DRIVE_TYPE =3D "/dev/vd"
=20
         self.assertExists(uboot_elf_binary_path)
=20
+    def test_uboot_elf_srec_binary(self):
+        """
+        Tests building the U-Boot u-boot-elf.srec file.
+        """
+
+        self.write_config(textwrap.dedent("""
+            UBOOT_MAKE_TARGET =3D "u-boot-elf.srec"
+            UBOOT_ELF_SREC =3D "u-boot-elf.srec"
+        """))
+
+        bitbake("u-boot")
+
+        bb_vars =3D get_bb_vars(["DEPLOYDIR", "UBOOT_ELF_SREC_BINARY"], =
"u-boot")
+
+        uboot_elf_srec_binary_path =3D os.path.realpath(os.path.join(
+            bb_vars["DEPLOYDIR"], bb_vars["UBOOT_ELF_SREC_BINARY"]
+        ))
+
+        self.assertExists(uboot_elf_srec_binary_path)
+
+        contents =3D ftools.read_file(uboot_elf_srec_binary_path)
+        find_in_contents =3D re.search(r"^S[0-9]", contents)
+        self.assertTrue(find_in_contents, msg =3D "Generated %s is not a=
n S-record" % uboot_elf_srec_binary_path)
+
     def test_uboot_initial_env_binary(self):
         """
         Tests building the initial U-Boot environment in binary format w=
ith
--=20
2.53.0

