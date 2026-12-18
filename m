Received: from mout-p-103.mailbox.org (mout-p-103.mailbox.org [80.241.56.161])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.5910.1797633871691651497
 for <openembedded-core@lists.openembedded.org>;
 Fri, 18 Dec 2026 14:44:32 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@mailbox.org header.s=mail20150812 header.b=JxzKVvWB;
 spf=pass (domain: mailbox.org, ip: 80.241.56.161, mailfrom: marek.vasut@mailbox.org)
Received: from smtp1.mailbox.org (smtp1.mailbox.org [IPv6:2001:67c:2050:b231:465::1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-103.mailbox.org (Postfix) with ESMTPS id 4jrjQ34Xg8zKnvN;
	Fri, 18 Dec 2026 23:44:27 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1797633867;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=7nmojFrDhCkCngjJyAC2Cgq4uYWdZ7Ymp+B1r5LUyYc=;
	b=JxzKVvWB4vpqPTXQzU65vemGmhq4BfHCS/v4w73ihx1sIDu649CCdzwYuSn1qWgK91QEpX
	uhREAGHgN7mYyQege25SPunFlMS+iBHh94Nkctr9wi5LSMwhUxaBgxWJGzT6SLPzLDnehV
	Kn9shMICQX6Iostnn6sRv+sNbzdHhX518lzrN1uRoxWXIcVrebkwRmjHOrluG/VwqC4QF9
	hKgVtJgnw+13063EDKSkXFqEG008PBCnU2apkeCr4KYkealntUn/Vb9Ef7uprqGTqyw6xz
	Z82/eVneNAqUsSSnH088q1heZzhOxN2GG0DyfofG7qXeCxd2sEmBjbHOfCNxzA==
From: Marek Vasut <marek.vasut@mailbox.org>
To: openembedded-core@lists.openembedded.org
Cc: Marek Vasut <marek.vasut@mailbox.org>,
	Daniel Turull <daniel.turull@ericsson.com>,
	Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>,
	Richard Purdie <richard.purdie@linuxfoundation.org>
Subject: [PATCH] lib/oe/patch: Restore Upstream-Status regex into qa.py
Date: Fri, 18 Dec 2026 23:44:06 +0100
Message-ID: <20261218224423.554153-1-marek.vasut@mailbox.org>
X-Mailer: git-send-email 2.53.0
MIME-Version: 1.0
X-MBO-RS-META: sumburwk8emqat3ag17b9f5t36z9j5ar
X-MBO-RS-ID: 6413e803682d7e9726a
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 18 Dec 2026 22:44:34 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253333
Content-Type: text/plain; charset="utf-8"

Since oe-core 279710f9c137 ("lib/oe/patch: add get_upstream_status()"),
patchreview.py depends on bitbake, which for such a trivial tool is a
large new dependency. This dependency is unnecessary, simply do not pull
in the oe.patch in qa.py. Now patchreview.py works as pure oe-core tool
again.

Fixes: 279710f9c137 ("lib/oe/patch: add get_upstream_status()")
Signed-off-by: Marek Vasut <marek.vasut@mailbox.org>
---
Cc: Daniel Turull <daniel.turull@ericsson.com>
Cc: Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
Cc: Richard Purdie <richard.purdie@linuxfoundation.org>
---
 meta/lib/oe/qa.py | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/meta/lib/oe/qa.py b/meta/lib/oe/qa.py
index f8760357070..cd36cb5070d 100644
--- a/meta/lib/oe/qa.py
+++ b/meta/lib/oe/qa.py
@@ -225,9 +225,8 @@ def exit_if_errors(d):
=20
 def check_upstream_status(fullpath):
     import re
-    import oe.patch
     kinda_status_re =3D re.compile(r"^.*upstream.*status.*$", re.IGNOREC=
ASE | re.MULTILINE)
-    strict_status_re =3D oe.patch.UPSTREAM_STATUS_RE
+    strict_status_re =3D re.compile(r"^Upstream-Status: (Pending|Submitt=
ed|Denied|Inappropriate|Backport|Inactive-Upstream)( .+)?$", re.MULTILINE=
)
     guidelines =3D "https://docs.yoctoproject.org/contributor-guide/reci=
pe-style-guide.html#patch-upstream-status"
=20
     with open(fullpath, encoding=3D'utf-8', errors=3D'ignore') as f:
--=20
2.53.0

