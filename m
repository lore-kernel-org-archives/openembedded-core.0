Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.51232.1797864950560643549
 for <openembedded-core@lists.openembedded.org>;
 Mon, 21 Dec 2026 06:55:50 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@bootlin.com header.s=dkim header.b=ImXHOjG/;
 spf=pass (domain: bootlin.com, ip: 185.171.202.116, mailfrom: antonin.godard@bootlin.com)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 06CA6C10B72
	for <openembedded-core@lists.openembedded.org>; Mon, 21 Dec 2026 14:56:07 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id AE71D60360
	for <openembedded-core@lists.openembedded.org>; Mon, 21 Dec 2026 14:55:47 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id BBE2E103C103C;
	Mon, 21 Dec 2026 15:55:42 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797864943; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding; bh=FrXJCnXCx95Z7Nd4QiF4esOEb9hcuPsIiOoIWkPp7q8=;
	b=ImXHOjG/SFTqjxXk/AgeS+L9nfwglYnLdgnrdrLU61GHoZn7UP9ttEVgj3y9GWFFXAoI2I
	ijPCis6TTTSQ48OMe1VFHvnFpxXb8GF2ZZCuKg5D9jb6lraI5HHpKgrX4Zu5VvdEAa2j45
	VrBmNqvKJNeSVO8msxeOQavxMAvpoXGLxtL/xaM4pTMXDCxM9AkDUdA0HvjeTwBYczvT+C
	SbZ/jH7IB9UdNp9C5J1b+EyM3/BA9NrpwfWlXYklvFljTTZXMnO/TKSUOl9WD6Gz86/Pi5
	ZK4GOCGyzvqwjczgf/lCIONZJJiCuuSHPYFQwFYflVjzCJrq3LbJ6cz+l/BM2w==
From: Antonin Godard <antonin.godard@bootlin.com>
Subject: [PATCH 0/2] Add convert-boolean-variables helper script
Date: Mon, 21 Dec 2026 15:55:25 +0100
Message-Id: <20261221-identify-boolean-variables-v1-0-0e25149d5c07@bootlin.com>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQrCMBAF0KuUWRtIRlH0KuJiEn91pCSSaYtSe
 nejLt/mLWSoCqNTt1DFrKYlN4RNR+ku+Qan12Ziz/vAHBqRR+3fLpYyQLKbparEAeYSyzEegk+
 7racWPCt6ff3y8+Vvm+IDafyOtK4f9hcr4n4AAAA=
X-Change-ID: 20261221-identify-boolean-variables-c2a9b710c430
To: openembedded-core@lists.openembedded.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 Antonin Godard <antonin.godard@bootlin.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=892;
 i=antonin.godard@bootlin.com; h=from:subject:message-id;
 bh=ym6hHzYc74Pvkcp6kZCgOtOzqYPs0S/p1116bS9PyyE=;
 b=owEBbQKS/ZANAwAKAdGAQUApo6g2AcsmYgBrKT3jmgLItrliHV1iKa5KYUt/OU3Rqh3YfARyk
 vPXDZ6e/uOJAjMEAAEKAB0WIQSGSHJRiN1AG7mg0//RgEFAKaOoNgUCayk94wAKCRDRgEFAKaOo
 NgyKEAChiFQ/i9DcdFIEok+xNhLvahWlFOdxUh/kkwfOcf7P5yPx8zOdgkwziZDbV+a31hBKAek
 nLw4RvJwvKw0Ny0c37octK2BbQeFBIZ6D6DY3q0chms9Pyjk6dfkN8lBnAN3u3+LayCmuBt0YNS
 QB26HeUqYr99Qkr0ZeB1LKM+1ade3sH6AzeyIbUglJok5h9urTnmgPK4/SkTk7lm8fV+jXHk9UN
 ls7omoRzoSOpRp070unSUn7nHWtdMDZmwIJx6QsTWfDyp8/qf/JAWUeRiW7inYmmZKt2acZCzws
 XlDC9tCjDzADxDrXh/0QZJ+y/5tKsf+US8sOQGX8qrdG+gzKNtOtdIiPtZ6XkcF5lkBgdJZqpbg
 3FtjPJgpddWvpP41dRs92IP8aOUaRsj+1gqvI+Sj7yHrjoasonG7m4PLBXt+6zVIi8mU3Vok/gs
 hNJtSaReCJDO+Yfj2k0Sb1+BEVBKC94+NBDOOOGVpZxgV8PZJDnQRL+P/nAkk3yed8dMvZjYa6J
 xKuIO2jEg94xhW2z+2rEOCZ+LRhmZ5Gs7k1LHg9KjZxm8eZTTGx2o5LTWqNtcvj19k7GmxsN6Di
 lmmp7+DJvqSTmJvi3m80h1oBoEDmei936AkT/MuLTbNrCH7i/Q1Vr36nRw/phZi6s5KMDxfdSfx
 66iyMoky13Kvumw==
X-Developer-Key: i=antonin.godard@bootlin.com; a=openpgp;
 fpr=8648725188DD401BB9A0D3FFD180414029A3A836
X-Last-TLS-Session-Version: TLSv1.3
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 21 Dec 2026 14:55:56 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253475

As part of writing the migration documentation I had to gather all the
newly converted variables in a single document. I figured I might as
well try to write a script to help conversion and help keeping track of
all the new syntax changes. This script is provided by patch 1/2. Patch
2/2 fixes an issue found with the script.

Signed-off-by: Antonin Godard <antonin.godard@bootlin.com>
---
Antonin Godard (2):
      scripts/contrib: add convert-boolean-variables to help convert to booleans
      meta-selftest: sysroot-la-test: use boolean for REMOVE_LIBTOOL_LA

 .../sysroot-test/sysroot-la-test_1.0.bb            |   2 +-
 scripts/contrib/convert-boolean-variables          | 223 +++++++++++++++++++++
 2 files changed, 224 insertions(+), 1 deletion(-)
---
base-commit: 2351ed5c6d4cfc44f3501a3613f99a195bc13ebe
change-id: 20261221-identify-boolean-variables-c2a9b710c430

