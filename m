Received: from mta-64-228.siemens.flowmailer.net (mta-64-228.siemens.flowmailer.net [185.136.64.228])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.60594.1797190817541889213
 for <openembedded-core@lists.openembedded.org>;
 Sun, 13 Dec 2026 11:40:18 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=peter.marko@siemens.com header.s=fm2 header.b=boE2BcD/;
 spf=pass (domain: rts-flowmailer.siemens.com, ip: 185.136.64.228, mailfrom: fm-256628-202612131940148f31110bed000207b6-yrrdcs@rts-flowmailer.siemens.com)
Received: by mta-64-228.siemens.flowmailer.net with ESMTPSA id 202612131940148f31110bed000207b6
        for <openembedded-core@lists.openembedded.org>;
        Sun, 13 Dec 2026 20:40:15 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm2;
 d=siemens.com; i=peter.marko@siemens.com;
 h=from:from:sender:to:to:cc:cc:subject:subject:content-type:content-transfer-encoding:content-transfer-encoding:Date:Message-ID:MIME-Version;
 bh=hvI2T2ZIOMCYzu4UjXY8TY2hTFl2cadVaaH30MwVRms=;
 b=boE2BcD/Iw9BaE1e2NAiMM5em/HvGJJmjfXDwFC7t1SojmStyVF+bC7DGeDlZa6hwu5iF/
 HPcPHnapDpEXLjIArixIgfRWs+JWR5K5/ZQWiG03LHefoa6XD8BkLTSUdEL4uNMnBcBxOiVP
 FlETdzQmTdCnvnd6at80GcPZLb2/jQ5plAc59EHfBJYo2DuaJfBct+rUQBs4UVNdqtYbxneU
 wpGNeuCzOoanE2u+BlFcHiE0bGBAcp5HwXLABBjtCHL//aroq4pEJ3nWBc1Lc4LabouA9hyo
 5OIeMB0kGWFcqkJALU3ns0ifJCKKl1UNk1AOXuIEixpxtIXq1EPZCx3w==;
From: Peter Marko <peter.marko@siemens.com>
To: openembedded-core@lists.openembedded.org
Cc: Peter Marko <peter.marko@siemens.com>
Subject: [PATCH] glib-networking: set status for CVE-2026-2574
Date: Sun, 13 Dec 2026 20:40:04 +0100
Message-ID: <20261213194004.1950527-1-peter.marko@siemens.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Flowmailer-Platform: Siemens
Feedback-ID: 519:519-256628:519-21489:flowmailer
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sun, 13 Dec 2026 19:40:23 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252720
Content-Type: text/plain; charset="utf-8"

From: Peter Marko <peter.marko@siemens.com>

This is a RedHat version-less CVE.
Set fixed version per [1].

[1] https://gitlab.gnome.org/GNOME/glib-networking/-/blob/2.90.0/NEWS?ref_type=tags

Signed-off-by: Peter Marko <peter.marko@siemens.com>
---
 meta/recipes-core/glib-networking/glib-networking_2.90.1.bb | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/meta/recipes-core/glib-networking/glib-networking_2.90.1.bb b/meta/recipes-core/glib-networking/glib-networking_2.90.1.bb
index b214bab78c..8c8de83ab1 100644
--- a/meta/recipes-core/glib-networking/glib-networking_2.90.1.bb
+++ b/meta/recipes-core/glib-networking/glib-networking_2.90.1.bb
@@ -45,3 +45,5 @@ FILES:${PN}-staticdev += "${libdir}/gio/modules/libgio*.a"
 RDEPENDS:${PN}-ptest += "bash"
 
 BBCLASSEXTEND = "native nativesdk"
+
+CVE_STATUS[CVE-2026-2574] = "fixed-version: Fixed from version 2.90.0"
