Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.15021.1796308207754426086
 for <openembedded-core@lists.openembedded.org>;
 Thu, 03 Dec 2026 06:30:08 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@bootlin.com header.s=dkim header.b=K/lRqrYI;
 spf=pass (domain: bootlin.com, ip: 185.246.85.4, mailfrom: mathieu.dubois-briand@bootlin.com)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 84C384E41868
	for <openembedded-core@lists.openembedded.org>; Thu,  3 Dec 2026 14:30:05 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 5A832604ED
	for <openembedded-core@lists.openembedded.org>; Thu,  3 Dec 2026 14:30:05 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id A383A11EA0883;
	Thu, 03 Dec 2026 15:30:03 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796308204; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding; bh=XDDQsyk9ZYG4eIadWmakMUhS0Rf7r8c9IQZK4B+mMXM=;
	b=K/lRqrYIkFYMVDWngrgPd8xcJIIVwDoaGyQpHEtrMAjoYW3Us9LAL0+Gvvl5hOjF2zqDUh
	BpD8/nQTJS008dsqnPfQUD1SpjHeZjdt9ntxd447vdu5hRe+8wZpQRZy8XAzvR6agoViaP
	NRvUzme6p5gKV+yYV1zIeFN55GUN/aVBbgAVaNjAindwMj44K+ERnzw6WzfRuPZJHssa55
	6eZOkS+IjUl6PLuUXVjZAWw77dHsBEBGyR7JXv8bklzGIELs+fHFv8PsixeQdFVwyvxLPJ
	2WnbREB9Nd76eEW0NbkRcE6+ZOEHuejgfU0liSi60dUMZvctasCOKn+T4hF1Zg==
From: Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
Date: Thu, 03 Dec 2026 15:29:49 +0100
Subject: [PATCH] conf: fragments: Move monitor-disk-space to non yocto
 specific folder
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-mathieu-move-fragments-v1-1-1b8b8c8f08de@bootlin.com>
X-B4-Tracking: v=1; b=H4sIANx8EWsC/x3MOw6AIBAA0auYrd2Ej1J4FWOBuMoWoAE1Joa7S
 yxfMfNCpsSUYWheSHRz5j1WyLYB523cCHmpBiWUkUpoDPb0TBeG/SZck90CxTNjp3rjjJtNJzX
 U+Ei08vOPx6mUD1N3zp9oAAAA
X-Change-ID: 20261203-mathieu-move-fragments-4256c6cb6413
To: openembedded-core@lists.openembedded.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796308203; l=779;
 i=mathieu.dubois-briand@bootlin.com; s=20241219; h=from:subject:message-id;
 bh=4fMzQsPjDpU+PphNsdd+0+AyIt6WLgsf6yEEexdJBMg=;
 b=uzExHyR/cmtt1da+DZslYU+lt8DRzTe1sR/QQ68TPx1ms1LIlll3eX+ozngc9ae4WtHwN8+S7
 M32Z4MEQexgAXU7i4+oaPl9eJuzr2UjGNs6B6e2py7GPKQwvNIiGwNk
X-Developer-Key: i=mathieu.dubois-briand@bootlin.com; a=ed25519;
 pk=1PVTmzPXfKvDwcPUzG0aqdGoKZJA3b9s+3DqRlm0Lww=
X-Last-TLS-Session-Version: TLSv1.3
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 03 Dec 2026 14:30:14 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251896

The yocto/ folder is meant to contain Yocto specific fragments. Oe-core
generic fragments should go just in the fragments/ folder.

Signed-off-by: Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
---
 meta/conf/fragments/{yocto => }/monitor-disk-space.conf | 0
 1 file changed, 0 insertions(+), 0 deletions(-)

diff --git a/meta/conf/fragments/yocto/monitor-disk-space.conf b/meta/conf/fragments/monitor-disk-space.conf
similarity index 100%
rename from meta/conf/fragments/yocto/monitor-disk-space.conf
rename to meta/conf/fragments/monitor-disk-space.conf

---
base-commit: 09ba457b9f2bcbf4e44bb9d262c0e1b7f4b8a707
change-id: 20261203-mathieu-move-fragments-4256c6cb6413

Best regards,
-- 
Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>

