Received: from foss.arm.com (foss.arm.com [217.140.110.172])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.10817.1797601320514697401
 for <openembedded-core@lists.openembedded.org>;
 Fri, 18 Dec 2026 05:42:00 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@arm.com header.s=foss header.b=b/aSvQRQ;
 spf=pass (domain: arm.com, ip: 217.140.110.172, mailfrom: ross.burton@arm.com)
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 1B9A61476
	for <openembedded-core@lists.openembedded.org>; Fri, 18 Dec 2026 05:41:57 -0800 (PST)
Received: from cesw-amp-gbt-1s-m12830-04.lab.cambridge.arm.com (usa-sjc-imap-foss1.foss.arm.com [10.121.207.14])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id 60E5A3F632
	for <openembedded-core@lists.openembedded.org>; Fri, 18 Dec 2026 05:41:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797601319; bh=DVM8PUdevBam5+FSiqpEerv9ho8NxHICDqWXEkh4dF4=;
	h=From:To:Subject:Date:From;
	b=b/aSvQRQA0jLOuDVfl7rg3VxCbl1QXUml2O5CHyTFHbDhTD0E6ClwLON9w0fDAfpD
	 V+6PKdRu09jPNWiwVLY0U5b6h/pZAn2g52Om6ljVDReu4xFB41N1eScCzmNOkwpYLK
	 JBVvIjNSV8AnqSQ6+V2uhwEgAXVYJ2+q2RoErqpU=
From: Ross Burton <ross.burton@arm.com>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH] classes/image_types_wic: stringify variables when writing the wicenv
Date: Fri, 18 Dec 2026 13:41:54 +0000
Message-ID: <20261218134154.4075492-1-ross.burton@arm.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
X-ARM-No-Footer: NoDisclaimer
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 18 Dec 2026 13:42:05 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253309
Content-Type: text/plain; charset="utf-8"

Some variables may be bools instead of strings now, so just str() the
value to coerce them into strings.  Code that reads the value back can
use the correct helper to interpret non-string values, but importantly
this stops the rootfs failing with an exception that bool doesn't have a
strip() method.

Signed-off-by: Ross Burton <ross.burton@arm.com>
---
 meta/classes-recipe/image_types_wic.bbclass | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/meta/classes-recipe/image_types_wic.bbclass b/meta/classes-r=
ecipe/image_types_wic.bbclass
index bc460fb10d1..8cc9f6b13d0 100644
--- a/meta/classes-recipe/image_types_wic.bbclass
+++ b/meta/classes-recipe/image_types_wic.bbclass
@@ -222,7 +222,7 @@ python do_rootfs_wicenv () {
         for var in wicvars.split():
             value =3D d.getVar(var)
             if value:
-                envf.write('%s=3D"%s"\n' % (var, value.strip()))
+                envf.write('%s=3D"%s"\n' % (var, str(value).strip()))
     envf.close()
 }
 addtask do_flush_pseudodb after do_rootfs before do_image do_image_qa
--=20
2.43.0

