Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.11244.1798035586901667255
 for <openembedded-core@lists.openembedded.org>;
 Wed, 23 Dec 2026 06:19:47 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@bootlin.com header.s=dkim header.b=QSvhyDe0;
 spf=pass (domain: bootlin.com, ip: 185.171.202.116, mailfrom: antonin.godard@bootlin.com)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 2BFDAC0D608
	for <openembedded-core@lists.openembedded.org>; Wed, 23 Dec 2026 14:19:43 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id DC5DD6088F
	for <openembedded-core@lists.openembedded.org>; Wed, 23 Dec 2026 14:19:43 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 5CFD4103C1A9F;
	Wed, 23 Dec 2026 15:19:42 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798035583; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding; bh=UE0qDLzrdvBJIvRuVlnkna84Ur5oSbFNtgNRTA+dh1w=;
	b=QSvhyDe06WBUVWEPaSNXR0s5vFOHgDKpHLuYrGlFQhAE6XNrzP3jnPHOGptp0eDVA48Lob
	8IJIgdSP3gFJxXkIMNS+Tcjgf8IJf45twg+opbKtIfl0f85Lkq0CKi4t2L+OiL63WJWyTw
	g1l6hUS1RFpf6jZmE+ABnnvMEj0eOZbqi1snSAYOKYLeQS5B5M8BQbsYd9lfwBm4NKgzUJ
	pYVe1pHXQi43Tr3Gh03dUDQXCO8+PIJS6JfN65Y7rtTuK0ZghXpmJwsSdk3ODA0R3+yiIA
	RGf2JqvOUIGi2fXEjTpyABsfEinA264w8Ot/C/ONsTqf6URlCsmi2D8Ttc/aYw==
From: Antonin Godard <antonin.godard@bootlin.com>
Date: Wed, 23 Dec 2026 15:19:35 +0100
Subject: [PATCH] python3-pygments: update 2.21.0 -> 2.21.1
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261223-update-pygments-v1-1-9acf9ca05eca@bootlin.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQrCMBBG4auUWRtoRiitVxEXSfPbTsEYMmlRS
 u9u1OW3eG8nRRYoXZqdMjZRecYKe2ponF2cYCRUE7fcWeazWVNwBSa9pwdiUePtgC44+J4HqlX
 KuMvrd7ze/tbVLxjLd0PH8QEWYQYfcwAAAA==
X-Change-ID: 20261223-update-pygments-b19e6daeb829
To: openembedded-core@lists.openembedded.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 Antonin Godard <antonin.godard@bootlin.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1423;
 i=antonin.godard@bootlin.com; h=from:subject:message-id;
 bh=DjCKjaP1YibASAl0m09MpvwUXC6OAXBzJ1XM5b8rOFQ=;
 b=owEBbQKS/ZANAwAKAdGAQUApo6g2AcsmYgBrK9h4fJxqtRKgHnryhUeHdhqlSM5PH+MYUv5y1
 YuTbaT6+HWJAjMEAAEKAB0WIQSGSHJRiN1AG7mg0//RgEFAKaOoNgUCayvYeAAKCRDRgEFAKaOo
 Nnd1D/4ojELwBTPj1awOOmj7Jrfy4KlxU1mPED+durAc7hu9+4kD8NO7Kbj1MFkFBRkqVh9JXBQ
 1frlBCpKA8FBr+SDPk5bJKdHtttkAj3z19rJUyWffnX10aJuZfozvWbp/gC855+1zM+zfGd5z2x
 KlAgoNTIVcEvPTmaFc/DXyBf0XR0EZ01oeARzOobMZl14un0aS6nR5vY06v97Outt2TnSzImcX5
 bZ47crMykLgKCTwaaDqWlGGv7US7TXa0xdtMuZA3yZfUtdn2FCSvvWLGbUhHxbRQKRp530fWJLR
 zigX2U7dErlRKrSvbhlYTG/sOJSc9IPoHcw33oJfAejSy1IMCyFXuUhhgkj1v1iqp1+UnCAie9T
 h+Iw0gowYKxoKBwNUIbihoBREKkbJEdaESJdhpkS5xX4yFhIp8KUevt3j8xhFJh42Em3QzTZxTt
 czWV0OYHJ/PKdC9H+3B081MHao9xz9PWPeaGm25gPjW2NbLlx7tneQ1NOCyTcHN3u3JSvSDxLVp
 ImP002XfzTjftrtVlPwnKM342tY/3AdKrJeNK5nhYpzVcYecZORmtHccuPxOnMppsgqYdejNqvG
 qiAYoFFINI+x9Na8uoeBsXG02J5N4wcCgAjga8laWhc/RMVgt+3c1ieARqBPwzQmOX5nqhNV51k
 7fSrWiKTQ3opgkw==
X-Developer-Key: i=antonin.godard@bootlin.com; a=openpgp;
 fpr=8648725188DD401BB9A0D3FFD180414029A3A836
X-Last-TLS-Session-Version: TLSv1.3
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 23 Dec 2026 14:19:51 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253610

This release fixes "superlinear regex blowup bugs and infinite loops" as
well as other various bugs. The full changelog is available at:
https://github.com/pygments/pygments/releases/tag/2.21.1

Tested a buildtools-docs-tarball build and built the YP documentation
with it, with no issues.

Signed-off-by: Antonin Godard <antonin.godard@bootlin.com>
---
 .../python/{python3-pygments_2.21.0.bb => python3-pygments_2.21.1.bb}   | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/meta/recipes-devtools/python/python3-pygments_2.21.0.bb b/meta/recipes-devtools/python/python3-pygments_2.21.1.bb
similarity index 81%
rename from meta/recipes-devtools/python/python3-pygments_2.21.0.bb
rename to meta/recipes-devtools/python/python3-pygments_2.21.1.bb
index b58e58a745..7a1ac33ffd 100644
--- a/meta/recipes-devtools/python/python3-pygments_2.21.0.bb
+++ b/meta/recipes-devtools/python/python3-pygments_2.21.1.bb
@@ -5,7 +5,7 @@ LICENSE = "BSD-2-Clause"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=36a13c90514e2899f1eba7f41c3ee592"
 
 inherit python_hatchling
-SRC_URI[sha256sum] = "610ca751c9bc2492b38eb9a38a7fbc93edbbb2d7182edaf34e66ae493dee5c8c"
+SRC_URI[sha256sum] = "53c6f74de0141a082ac434e208b3f467b4698804b75b40e5e1570f331b04243d"
 
 RDEPENDS:${PN} += "python3-html"
 

---
base-commit: 176ee54aaf44248135a8e87238b8553f54318f36
change-id: 20261223-update-pygments-b19e6daeb829

