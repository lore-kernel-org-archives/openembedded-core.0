Received: from mout-p-103.mailbox.org (mout-p-103.mailbox.org [80.241.56.161])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.5747.1795910848595209428
 for <openembedded-core@lists.openembedded.org>;
 Sat, 28 Nov 2026 16:07:28 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@mailbox.org header.s=mail20150812 header.b=k6bUTujM;
 spf=pass (domain: mailbox.org, ip: 80.241.56.161, mailfrom: marek.vasut@mailbox.org)
Received: from smtp2.mailbox.org (smtp2.mailbox.org [IPv6:2001:67c:2050:b231:465::2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-103.mailbox.org (Postfix) with ESMTPS id 4jcSC10x5KzKmxW;
	Sun, 29 Nov 2026 01:07:25 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1795910845;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=HsDbgUaLnW9y33SoEF+ARRM6HHhYuQhe+FdZmq5EU10=;
	b=k6bUTujMjv8YzKM5jY/mmaTfxuJT2ptZ8iwfJOlMF9Z058cGyTHGxRxSDVm3W5qnSQNGZ8
	msoPk4lP90lNuGVEbzNrYvqQuxQM7+dN2WD+ez9uAPFhtNWL8ZX/cP0A8ADiePhgzUvwu6
	8TvkaJnnkQJV5gCghLhvqhnYONhBJCVzkc1AsCJhg+qxyY212HQ19zdvGM5rnAFTeYJdJX
	/7Kddsncml83gtaKKz+z1L/WSMVv7uqILT6g9XkMYhTBVZ0aECoKgXs6nbT2aSxQW2KkEE
	ZsxBkv1z2pPdaR5c6rk/q2JK37mos6DNQ9MtGlxv/JQsr25TGudK1qERmr/aqg==
From: Marek Vasut <marek.vasut@mailbox.org>
To: openembedded-core@lists.openembedded.org
Cc: Marek Vasut <marek.vasut@mailbox.org>,
	Fabio Estevam <festevam@gmail.com>,
	Ross Burton <ross.burton@arm.com>,
	Ryan Eatmon <reatmon@ti.com>,
	Yoann Congal <yoann.congal@smile.fr>
Subject: [PATCH 1/2] selftest: uboot: Test UBOOT_ELF
Date: Sun, 29 Nov 2026 01:07:08 +0100
Message-ID: <20261129000720.272757-1-marek.vasut@mailbox.org>
X-Mailer: git-send-email 2.53.0
MIME-Version: 1.0
X-MBO-RS-ID: a6b97758b0c507fdc81
X-MBO-RS-META: du1b6z8c43511swx1sb4rrcwddsfykjf
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sun, 29 Nov 2026 00:07:37 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251510
Content-Type: text/plain; charset="utf-8"

Test handling of UBOOT_ELF , which is a configuration that ships
u-boot.elf alongside U-Boot build artifacts. The u-boot.elf may not
be built by default, so build it explicitly via UBOOT_MAKE_TARGET.
Test for the u-boot.elf file existence after the build.

Signed-off-by: Marek Vasut <marek.vasut@mailbox.org>
---
Cc: Fabio Estevam <festevam@gmail.com>
Cc: Ross Burton <ross.burton@arm.com>
Cc: Ryan Eatmon <reatmon@ti.com>
Cc: Yoann Congal <yoann.congal@smile.fr>
---
 meta/lib/oeqa/selftest/cases/uboot.py | 20 ++++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/meta/lib/oeqa/selftest/cases/uboot.py b/meta/lib/oeqa/selfte=
st/cases/uboot.py
index 847fa205a13..fc2aea7d03a 100644
--- a/meta/lib/oeqa/selftest/cases/uboot.py
+++ b/meta/lib/oeqa/selftest/cases/uboot.py
@@ -98,6 +98,26 @@ QB_DRIVE_TYPE =3D "/dev/vd"
             # with KVM enabled
             self.assertTrue("KVM: hypervisor services detected" in outpu=
t, msg=3Doutput)
=20
+    def test_uboot_elf_binary(self):
+        """
+        Tests building the U-Boot u-boot.elf file.
+        """
+
+        self.write_config(textwrap.dedent("""
+            UBOOT_MAKE_TARGET =3D "u-boot.elf"
+            UBOOT_ELF =3D "u-boot.elf"
+        """))
+
+        bitbake("u-boot")
+
+        bb_vars =3D get_bb_vars(["DEPLOYDIR", "UBOOT_ELF_BINARY"], "u-bo=
ot")
+
+        uboot_elf_binary_path =3D os.path.realpath(os.path.join(
+            bb_vars["DEPLOYDIR"], bb_vars["UBOOT_ELF_BINARY"]
+        ))
+
+        self.assertExists(uboot_elf_binary_path)
+
     def test_uboot_initial_env_binary(self):
         """
         Tests building the initial U-Boot environment in binary format w=
ith
--=20
2.53.0

