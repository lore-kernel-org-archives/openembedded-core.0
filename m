Received: from www50.your-server.de (www50.your-server.de [213.133.104.50])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.32109.1796200529582298088
 for <openembedded-core@lists.openembedded.org>;
 Wed, 02 Dec 2026 00:35:29 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@triplebit-solutions.de header.s=default2507 header.b=IJ9x7QlB;
 spf=pass (domain: triplebit-solutions.de, ip: 213.133.104.50, mailfrom: kmeinecke@triplebit-solutions.de)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=triplebit-solutions.de; s=default2507; h=Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References;
	bh=g4y0zHtCn8kFo7Ksling2BJpNxOMtXK7q9X+thZBwyo=; b=IJ9x7QlBytu2kez/lkLDNHPe4u
	amNg4EXje7y9vJHznmOObQwonwvepiei7mSdwwd+Y6AkksEeEuvDAf9T2gf1JnOMz2EQEBxS0CxBg
	dPiLldodpLy7cwJKmpU1fzkkPoSz4KlzO8dmRKJr129kCfzFGrik0jRrQn8oQ9ESMe6vnAWQSo66n
	h4U+SMv3xUaG3EGsNuk6Xp47gdSTwek2VNKNvd9O27oHro8FqGiGN6gOF64/mhVmldY3CpLQPahSj
	K36HCRh90WL6X3zoalgTFeUuFA2CyXp3HplRpht0wEqW0rn4sulbje8Ogv5ZWu+ytFsHSafEWpr7r
	SfNGCoXA==;
Received: from sslproxy08.your-server.de ([78.47.166.52])
	by www50.your-server.de with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.96.2)
	(envelope-from <kmeinecke@triplebit-solutions.de>)
	id 1xYfYW-000IVb-2b;
	Wed, 02 Dec 2026 09:19:12 +0100
Received: from localhost ([127.0.0.1])
	by sslproxy08.your-server.de with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <kmeinecke@triplebit-solutions.de>)
	id 1xYfYV-000KUO-3C;
	Wed, 02 Dec 2026 09:19:12 +0100
From: Karsten Meinecke <kmeinecke@triplebit-solutions.de>
To: openembedded-core@lists.openembedded.org
Cc: yoann.congal@smile.fr,
	Maxin John <maxin.john@gehealthcare.com>,
	Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>,
	Richard Purdie <richard.purdie@linuxfoundation.org>,
	Karsten Meinecke <kmeinecke@triplebit-solutions.de>
Subject: [OE-core][wrynose][PATCH] insane: fix unimplemented-ptest error handling
Date: Wed,  2 Dec 2026 09:18:17 +0100
Message-ID: <20261202081817.202973-1-kmeinecke@triplebit-solutions.de>
X-Mailer: git-send-email 2.53.0
MIME-Version: 1.0
X-Virus-Scanned: Clear (ClamAV 1.4.6/28199/Wed Dec  2 07:27:10 2026)
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 02 Dec 2026 11:28:41 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251817
Content-Type: text/plain; charset="utf-8"

From: Maxin John <maxin.john@gehealthcare.com>

Avoid TypeError when the unimplemented-ptest check encounters
a FileNotFoundError.

Signed-off-by: Maxin John <maxin.john@gehealthcare.com>
Signed-off-by: Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
(cherry picked from commit b62d5e681741394ad90501a83a1c66b0e3ab7ce3)
Signed-off-by: Karsten Meinecke <kmeinecke@triplebit-solutions.de>
---
 meta/classes-global/insane.bbclass | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/meta/classes-global/insane.bbclass b/meta/classes-global/insane.bbclass
index feddfe0335..8626d781b9 100644
--- a/meta/classes-global/insane.bbclass
+++ b/meta/classes-global/insane.bbclass
@@ -1300,7 +1300,7 @@ python do_qa_patch() {
         except FileNotFoundError:
             # pathlib.Path.glob() might throw this when file/directory
             # disappear while scanning.
-            bb.note("unimplemented-ptest: FileNotFoundError exception while scanning (disappearing file while scanning?). Check was ignored." % d.getVar('PN'))
+            bb.note("Recipe %s QA: unimplemented-ptest: FileNotFoundError exception while scanning (disappearing file while scanning?). Check was ignored." % d.getVar('PN'))
             pass
         return False
 
-- 
2.55.0

