Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.23172.1797521305018375999
 for <openembedded-core@lists.openembedded.org>;
 Thu, 17 Dec 2026 07:28:26 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@pengutronix.de header.s=20260414 header.b=aGvtCbug;
 spf=pass (domain: pengutronix.de, ip: 185.203.200.13, mailfrom: uol@pengutronix.de)
Received: from dude03.red.stw.pengutronix.de (dude03.red.stw.4.pengutronix.de [10.17.1.7])
	(Authenticated sender: relay-from-dude03.red.stw.pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 9114F2020E6;
	Thu, 17 Dec 2026 16:28:18 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797521298;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=oFplSEUhChbpOgrfhnWFGJ0bXq1AHD23FxKZQyaOAp8=;
	b=aGvtCbugl9guNGyNdLKPWEQoW6EYt4jBsCFTVZNKV+BrDSXbXLYu/Xt2ceOqQurl06LYHd
	BVxKW3SiDi8emABz+BLeVVor+a+VjGV9JB1x4azDRcPxioxMyQVG+41PeUH+2UaaRUSiFI
	bGjDTUZMnC5oXbaAIgNn8HPdJnt2tp0USnhsPsaEVxolWvp+xMVRxfAXWBlgnEbl0ACs6Y
	2Tke97yCYz1gRW/KTvEtDWs4tTKllEEImWwJ7ToiyLu+GJFPn5y6RGmz3NwkIau3/JoaMR
	fea3MLRWBroXL5SP2rHL2T8tZ8Giquc5M1QQ+WS/JRKUVKqYlSyKAfBZqxUymg==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797521298; a=rsa-sha256;
	cv=none;
	b=EKj9nrU6+lsxmlQUxg6sKKNhD4PnY5mwB3xtUn7FLeeM1HUSe+FLVIkeNpYh8BB2QXUSjm
	uM15kr0HRG+LaHMC1kuIyDew4S8yGyzLOQUhFDJldTNJi++tUzxumsiNIGPHZM1rPcuMb5
	EhnI7wr0NLa5oDjHt3Nw2eSqyItWBKN5Vg/WbKLEOcqtlaXaLQ/TDEtbiuUvznp/8Mk6VX
	WYqdcAyhXlIcl4txWfQOf1YGvcTBcC1A0Zrks0P7Bpc42ak9bP7+MhhwFVg7qpH6hPDINK
	elZIuGZnOFEaV4laxRqvuXz1xXNOifPrn7/AQ6Y6KNT9GNFvqa5JfQTWGQIz3A==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=relay-from-dude03.red.stw.pengutronix.de smtp.mailfrom=uol@pengutronix.de
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797521298;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=oFplSEUhChbpOgrfhnWFGJ0bXq1AHD23FxKZQyaOAp8=;
	b=IvgkgXHbP1YqABmmPKhynqo7RfAuDzz0GlA5BJzUqL2hgY4TGPRKaognwyoWK3JLZVs4X0
	2MOlVnye2qmyFBsfp4u31IyYq7aqWsWJqZQu2gw4e8Cnt7BPcU1SRoOQ/UsEzrEGZ7jQRG
	/uK7oPhLMjdJBJ9kDaa/MllrTdP6MdNaTXm7Py1uMnNASZVlrRLcR5G5MceZZfBYMm4Bde
	3k9qQ/ZkNbAnUxZZHiCnkFzPjmxwnyaznfHMF9fAYefiX3qGFa9bjj0Za32n5K4hSR9+Xt
	qZhIcjE1DQZ95V8uNRj0ijZZ2MX0CrrWv4OcY/xNIs2Dakeba1+hQNhwvrVW3w==
Received: by dude03.red.stw.pengutronix.de (Postfix, from userid 1052)
	id 7A8E62C3275; Thu, 17 Dec 2026 16:28:18 +0100 (CET)
From: =?UTF-8?q?Ulrich=20=C3=96lmann?= <u.oelmann@pengutronix.de>
To: OpenEmbedded Core Developers <openembedded-core@lists.openembedded.org>
Cc: yocto@pengutronix.de,
	=?UTF-8?q?Ulrich=20=C3=96lmann?= <u.oelmann@pengutronix.de>
Subject: [PATCH v2] local.conf.sample: fix typo
Date: Thu, 17 Dec 2026 16:28:15 +0100
Message-ID: <20261217152815.4110011-1-u.oelmann@pengutronix.de>
X-Mailer: git-send-email 2.47.3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 17 Dec 2026 15:28:29 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253212

Fixes: 6e572580164d ("local.conf.sample: update IMAGE_FEATURES comments t=
o remove debug-tweaks")
Signed-off-by: Ulrich =C3=96lmann <u.oelmann@pengutronix.de>
---
 meta/conf/templates/default/local.conf.sample | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/meta/conf/templates/default/local.conf.sample b/meta/conf/te=
mplates/default/local.conf.sample
index 0e903e42ec87..876dd88267ba 100644
--- a/meta/conf/templates/default/local.conf.sample
+++ b/meta/conf/templates/default/local.conf.sample
@@ -118,7 +118,7 @@ MACHINE ??=3D "qemux86-64"
 #  "tools-testapps"       - add useful testing tools (ts_print, aplay, a=
record etc.)
 #  "allow-empty-password" - allow users to have an empty password
 #  "empty-root-password"  - the root user has no password set
-#  "allow-root-login      - the root user can login
+#  "allow-root-login"     - the root user can login
 # There are other features that can be used here too, see
 # meta/classes-recipe/image.bbclass and
 # meta/classes-recipe/core-image.bbclass for more details.
--=20
2.47.3

