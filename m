Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.18437.1797506571040500557
 for <openembedded-core@lists.openembedded.org>;
 Thu, 17 Dec 2026 03:22:52 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@pengutronix.de header.s=20260414 header.b=LHQT5y3d;
 spf=pass (domain: pengutronix.de, ip: 185.203.200.13, mailfrom: uol@pengutronix.de)
Received: from dude03.red.stw.pengutronix.de (dude03.red.stw.4.pengutronix.de [10.17.1.7])
	(Authenticated sender: relay-from-dude03.red.stw.pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id C9C222022C4;
	Thu, 17 Dec 2026 12:22:48 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797506568;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=JWqwZ2y6rZM6xal4sBlAdVpkTNtUoB7jnxuZ1lIwhpY=;
	b=LHQT5y3d2L3DHhGrHLG7OltXIT2XGLz2bv7Gc6cZXpKs6fCksNU5z2iGuerKb7elbhct5g
	EYfh3TvHwinds0dYhd9G4+yeVpxUZzt0I0YAhLFyJQcdX1dIeaIQrEaG9iRcP5x9NM6DpO
	ZnCB0R3IzfbYOxAtvLSINBU0GeNpV1kyQcxPWldffz+rZ2aJU2VlfTD5ILwh+m+Zzw6oRm
	AD3tkbawr+8wiSSDMcQFqqtvyImuwGB3JKp9JFrFrE6QQEy38JZgdf/YctEBuvF29d6sUb
	Vi3m53j7jq1mVtEUDMu7HssFVPuOxhUAecceuqlR333DMrs3yrKM7LaiWX8nJw==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797506568; a=rsa-sha256;
	cv=none;
	b=EvKFwQodsQN7r/5hvOKVDUinDZfm003uPhXssrRtaq7acDwQJsH/EDsEyKEsGerRck+ThO
	qngIBIzweZDuHa58ZI+AtEK2qERVKQBtNwgiDucjhrilYEI8BYwQMYI3Pf8S/fByqCjRi1
	biCfJooQ70eG8E7kgLNU/lGBJ+dq6R9EZtjJOZW+Psf4b1Sgnq9Yh05zwKLsLObN/qdrgX
	TkQ859/EC/7u4vG1cuIaCqUAGJq0n+jj9MbIXc1y2QAt8rumhMdQhPz6s7FH8xr5T2PnUt
	2bQmFjq+kPb+wyaC0jzhl2p8vKb1nZdooo9R39pofWZSjaGY71pQMk7/UMu2BQ==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=relay-from-dude03.red.stw.pengutronix.de smtp.mailfrom=uol@pengutronix.de
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797506568;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=JWqwZ2y6rZM6xal4sBlAdVpkTNtUoB7jnxuZ1lIwhpY=;
	b=S0JTjo3XtYyE6FJfeJXmIhb9q1uHME/8xXF4IZUqOe77FIr6wDl536O500GseSvw3ehuiW
	u/ZO6DHJLCa/O5+d5OQHrC3Rb7yf+XiXmn2ghxkdBeivepkfsXI+wo1qkB4GJxiXoC/hCu
	CjR7kF44XeZEb6QNP2S+w2W+aJ2uWT2EEaLpwYzHEWN97uJHeIlXEO/tEezBwgAK/jN0Mz
	Ikgq555DOrtQSDTFZdl3ESX0ojMfk/2LQqjK++2jd8FOGNSVkgBuGCdc2lkNGnvNkV66LP
	hKzgdc3Srfbh7VEe9WrwwHhg2lox2NnZlczc6bjngB1XBDBDPQnknQ2Es916LQ==
Received: by dude03.red.stw.pengutronix.de (Postfix, from userid 1052)
	id B1BB52C82F2; Thu, 17 Dec 2026 12:22:48 +0100 (CET)
From: =?UTF-8?q?Ulrich=20=C3=96lmann?= <u.oelmann@pengutronix.de>
To: OpenEmbedded Core Developers <openembedded-core@lists.openembedded.org>
Cc: yocto@pengutronix.de,
	=?UTF-8?q?Ulrich=20=C3=96lmann?= <u.oelmann@pengutronix.de>
Subject: [PATCH] local.conf.sample: fix typo
Date: Thu, 17 Dec 2026 12:22:43 +0100
Message-ID: <20261217112243.3886013-1-u.oelmann@pengutronix.de>
X-Mailer: git-send-email 2.47.3
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 17 Dec 2026 11:22:54 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253182
Content-Type: text/plain; charset="utf-8"

Fixes: 6e572580164d ("local.conf.sample: update IMAGE_FEATURES comments t=
o remove debug-tweaks")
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

