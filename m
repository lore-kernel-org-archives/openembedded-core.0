Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.11853.1796134311408653181
 for <openembedded-core@lists.openembedded.org>;
 Tue, 01 Dec 2026 06:11:51 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@bootlin.com header.s=dkim header.b=oCcI2Sf6;
 spf=pass (domain: bootlin.com, ip: 185.246.85.4, mailfrom: antonin.godard@bootlin.com)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id B3CE14E4181E
	for <openembedded-core@lists.openembedded.org>; Tue,  1 Dec 2026 14:11:49 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 897F9603CB
	for <openembedded-core@lists.openembedded.org>; Tue,  1 Dec 2026 14:11:49 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id A65F211EA25D1;
	Tue, 01 Dec 2026 15:11:48 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796134308; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding; bh=lLVfmNojLyi/2huzHadUarcrGfgCM8XyZ1ZmEk8fHiw=;
	b=oCcI2Sf6l7IpPlklUqUyv7HhO6YDmxZbgpRAJkbhL/ftpaTG6n5NEathGRDuPlOXTXJACz
	g61AhUv/NEgGrxzH4/YV6dbHmL5VaJ/cshLrVPPXK567yrt6LUvgzGkmzBjnzGyjBY5Y82
	NbEollxTuQRwT1g7rqI5OgS1i/lcEXRTSwj1rypBUHwV4YhA3sF5HjbmQcHLYMo7xntper
	KNm0tw7bs5GlSYhkJabSjDkpWaGXkHsfGk883shKRNkU1oV3XBwNLycW3R3SOCU3e09YGj
	c3PL6M9vt5GQJqN193r2U7bbLLHp74NsDSzKCK2f2iBKFdB9pgUaWj8CGLQxtg==
From: Antonin Godard <antonin.godard@bootlin.com>
To: openembedded-core@lists.openembedded.org
Cc: Antonin Godard <antonin.godard@bootlin.com>
Subject: [PATCH] testimage.bbclass: remove stale comment
Date: Tue,  1 Dec 2026 15:11:09 +0100
Message-ID: <20261201141125.390361-1-antonin.godard@bootlin.com>
X-Mailer: git-send-email 2.56.0
MIME-Version: 1.0
X-Last-TLS-Session-Version: TLSv1.3
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 01 Dec 2026 14:11:59 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251740
Content-Type: text/plain; charset="utf-8"

BBPATH isn't used in this class to find tests - BBLAYERS is iterated
directly in get_runtime_paths().

Signed-off-by: Antonin Godard <antonin.godard@bootlin.com>
---
 meta/classes-recipe/testimage.bbclass | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/meta/classes-recipe/testimage.bbclass b/meta/classes-recipe/=
testimage.bbclass
index 35eadef1f6..21a024ef77 100644
--- a/meta/classes-recipe/testimage.bbclass
+++ b/meta/classes-recipe/testimage.bbclass
@@ -47,7 +47,7 @@ TESTIMAGE_FAILED_QA_ARTIFACTS +=3D "${@bb.utils.contain=
s('DISTRO_FEATURES', 'ptest
 # but without such dependencies, tests run in the order in which they ar=
e listed
 # in TEST_SUITES.
 #
-# A layer can add its own tests in lib/oeqa/runtime, provided it extends=
 BBPATH as normal in its layer.conf.
+# A layer can add its own tests in lib/oeqa/runtime.
=20
 # TEST_LOG_DIR contains a command ssh log and may contain infromation ab=
out what command is running, output and return codes and for qemu a boot =
log till login.
 # Booting is handled by this class, and it's not a test in itself.
