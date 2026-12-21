Received: from naesa06.arrow.com (naesa06.arrow.com [216.150.161.27])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.46601.1797844328890457748
 for <openembedded-core@lists.openembedded.org>;
 Mon, 21 Dec 2026 01:12:09 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: message contains an insecure body length tag" header.i=@einfochips.com header.s=NAESA-Selector1 header.b=r5fq2SuR;
 spf=pass (domain: einfochips.com, ip: 216.150.161.27, mailfrom: parth.kansara@einfochips.com)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=einfochips.com; i=@einfochips.com; l=2940; q=dns/txt;
  s=NAESA-Selector1; t=1797844329; x=1829380329;
  h=from:to:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=kkY6HsYz/iZLG7wmMKrKBQ9IEgIa56DrhdS1qojnDzc=;
  b=r5fq2SuRG6SHNwrdkfXyhBMTQI1tAWbvNN1CwSll285SvTrpmOs7WFnY
   8m+PWCNq3glBztmo9Mcc2yPRwcwyoxs4k8kDyQD29mcmvDPT187n7xxhg
   zta8yXDRW9izjQJW+AN8F8/D1qSbgamDQgGQ8OEuR4EzRZSEKAnjXeJCj
   fyef7tUzL432JHjSZhQbcU1Xte/v+98ElrfyP+1XYNlwXuF/FQTSg3iS6
   AQwPrxmyjGu4ek6DVOo66Qs0q+EnVtp5vS9Ai6jZ1IhGT51i/D/SxRLGT
   HfWfyVhzRzaPvm2GVfPwqhZisVOcT79Kgvb6mi6sMvArLuDkhNQ7Y4IGJ
   Q==;
X-CSE-ConnectionGUID: ow24iNOqQZ+3WT/Pc0mksQ==
X-CSE-MsgGUID: 31k5X7RFTYS4ptacwFJM9w==
X-IronPort-AV: E=Sophos;i="6.29,118,1794898800"; 
   d="scan'208";a="72064461"
Received: from unknown (HELO AHMCPU2478.ap.corp.arrow.com) ([10.126.18.101])
  by naesa06out.arrow.com with ESMTP; 21 Dec 2026 02:12:07 -0700
From: Parth Kansara <parth.kansara@einfochips.com>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH 2/4] epiphany: Fix for CVE-2026-118598
Date: Mon, 21 Dec 2026 14:42:06 +0530
Message-ID: <20261221091206.1275345-1-parth.kansara@einfochips.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 21 Dec 2026 09:12:11 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253450
Content-Type: text/plain; charset="utf-8"

Pick the patch from [1], also referenced in the NVD report [2].

[1] https://gitlab.gnome.org/GNOME/epiphany/-/merge_requests/2249
[2] https://nvd.nist.gov/vuln/detail/CVE-2026-118598

Signed-off-by: Parth Kansara <parth.kansara@einfochips.com>
---
 meta/recipes-gnome/epiphany/epiphany_50.6.bb  |  1 +
 .../epiphany/files/CVE-2026-118598.patch      | 39 +++++++++++++++++++
 2 files changed, 40 insertions(+)
 create mode 100644 meta/recipes-gnome/epiphany/files/CVE-2026-118598.patch

diff --git a/meta/recipes-gnome/epiphany/epiphany_50.6.bb b/meta/recipes-gnome/epiphany/epiphany_50.6.bb
index b392f0070a..42a6bf7879 100644
--- a/meta/recipes-gnome/epiphany/epiphany_50.6.bb
+++ b/meta/recipes-gnome/epiphany/epiphany_50.6.bb
@@ -32,6 +32,7 @@ SRC_URI += "\
            file://distributor.patch \
            file://CVE-2026-18487_p1.patch \
            file://CVE-2026-18487_p2.patch \
+           file://CVE-2026-118598.patch \
            "
 SRC_URI[archive.sha256sum] = "458222a8694cfc914e7a2d6de9879067001a8d65e00a907d96112059c67ad446"
 
diff --git a/meta/recipes-gnome/epiphany/files/CVE-2026-118598.patch b/meta/recipes-gnome/epiphany/files/CVE-2026-118598.patch
new file mode 100644
index 0000000000..6bf370e3a8
--- /dev/null
+++ b/meta/recipes-gnome/epiphany/files/CVE-2026-118598.patch
@@ -0,0 +1,39 @@
+From ef294a0e48c576c285278d0b0dbf5a6de808000d Mon Sep 17 00:00:00 2001
+From: Parth Kansara <parth.kansara@einfochips.com>
+Date: Fri, 18 Dec 2026 12:20:27 +0530
+Subject: [PATCH] ephy-window: Fix condition when saving webcam and microphone
+ permissions
+
+set_permission() checked
+EPHY_PERMISSION_TYPE_ACCESS_WEBCAM_AND_MICROPHONE directly in an
+else-if clause rather than checking data->permission_type.
+Compare data->permission_type explicitly against
+EPHY_PERMISSION_TYPE_ACCESS_WEBCAM_AND_MICROPHONE.
+
+CVE: CVE-2026-118598
+Upstream-Status: Backport [https://github.com/GNOME/epiphany/commit/480c364890a996d893369b8e09e42e706140fc9e]
+
+Fixes: https://gitlab.gnome.org/GNOME/epiphany/-/work_items/2976
+Part-of: <https://gitlab.gnome.org/GNOME/epiphany/-/merge_requests/2249>
+(cherry picked from commit 480c364890a996d893369b8e09e42e706140fc9e)
+Signed-off-by: Parth Kansara <parth.kansara@einfochips.com>
+---
+ src/ephy-window.c | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/src/ephy-window.c b/src/ephy-window.c
+index a5a539475..8c08c9041 100644
+--- a/src/ephy-window.c
++++ b/src/ephy-window.c
+@@ -3121,7 +3121,7 @@ set_permission (EphyPermissionRequestData *data,
+                                              data->permission_type, data->origin,
+                                              response ? EPHY_PERMISSION_PERMIT
+                                                       : EPHY_PERMISSION_DENY);
+-  } else if (EPHY_PERMISSION_TYPE_ACCESS_WEBCAM_AND_MICROPHONE) {
++  } else if (data->permission_type == EPHY_PERMISSION_TYPE_ACCESS_WEBCAM_AND_MICROPHONE) {
+     ephy_permissions_manager_set_permission (permissions_manager,
+                                              EPHY_PERMISSION_TYPE_ACCESS_WEBCAM,
+                                              data->origin,
+-- 
+2.43.0
+
-- 
2.43.0

