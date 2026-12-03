Received: from mta-64-228.siemens.flowmailer.net (mta-64-228.siemens.flowmailer.net [185.136.64.228])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.15048.1796308258496549749
 for <openembedded-core@lists.openembedded.org>;
 Thu, 03 Dec 2026 06:30:59 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=adrian.freihofer@siemens.com header.s=fm1 header.b=STNvwF33;
 spf=pass (domain: rts-flowmailer.siemens.com, ip: 185.136.64.228, mailfrom: fm-1329275-202612031430557493ffc824000207c7-hor8tc@rts-flowmailer.siemens.com)
Received: by mta-64-228.siemens.flowmailer.net with ESMTPSA id 202612031430557493ffc824000207c7
        for <openembedded-core@lists.openembedded.org>;
        Thu, 03 Dec 2026 15:30:56 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm1;
 d=siemens.com; i=adrian.freihofer@siemens.com;
 h=from:from:sender:to:to:cc:cc:subject:subject:content-type:content-transfer-encoding:content-transfer-encoding:References:In-Reply-To:Date:Message-ID:MIME-Version;
 bh=EjBrjIE0KdKXOm8roeF4t+MEUzQUObStyo1CxSTuQBc=;
 b=STNvwF33xsd/yORw7FcM8ybmeZHM/0ua8xOo/XISBhESBQ+kIx44PXAqCW4gHsh6gG/yE3
 ZPI3jB2ltjd3zmVqm8DNQgUDvk4Iyf9Wr4mgdZqDEQJeBC95MM/NHL8oacPZsRZaZkoWaKEB
 K3KPB1yHgWZM56jfdki4DCEXCWutseHw8A0UiNIcvavuhRO/BSHJbPUmoSwseCbO2m6UNyOA
 HcXB6paYstuaKU5WIuB7QVHQVdiDHMZ2aCN9pW3lh9mKypgdMxuR4+KonK1A1cUbBPhqzfQI
 cYxabIrsSh9Brhre9cJ4h4H3GmoRE/9n/AF5CBvbcL5lxnVTM9828r8A==;
From: AdrianF <adrian.freihofer@siemens.com>
To: openembedded-core@lists.openembedded.org
Cc: marex@nabladev.com,
	Adrian Freihofer <adrian.freihofer@siemens.com>
Subject: [PATCH 1/8] oe.fitimage: drop unused runCmd import
Date: Thu,  3 Dec 2026 15:30:04 +0100
Message-ID: <20261203143044.592073-2-adrian.freihofer@siemens.com>
In-Reply-To: <20261203143044.592073-1-adrian.freihofer@siemens.com>
References: <20261203143044.592073-1-adrian.freihofer@siemens.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Flowmailer-Platform: Siemens
Feedback-ID: 519:519-1329275:519-21489:flowmailer
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 03 Dec 2026 14:31:04 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251903
Content-Type: text/plain; charset="utf-8"

From: Adrian Freihofer <adrian.freihofer@siemens.com>

runCmd from oeqa.utils.commands has never been used by the library code.
Importing the oeqa test framework from a library which is used at build
time is not needed.

Signed-off-by: Adrian Freihofer <adrian.freihofer@siemens.com>
---
 meta/lib/oe/fitimage.py | 2 --
 1 file changed, 2 deletions(-)

diff --git a/meta/lib/oe/fitimage.py b/meta/lib/oe/fitimage.py
index dec1da79ff..f2f4b9055b 100644
--- a/meta/lib/oe/fitimage.py
+++ b/meta/lib/oe/fitimage.py
@@ -10,8 +10,6 @@ import shlex
 import subprocess
 import bb
 
-from oeqa.utils.commands import runCmd
-
 class ItsNode:
     INDENT_SIZE = 8
 
-- 
2.56.1

