Received: from naesa04.arrow.com (naesa04.arrow.com [216.150.161.24])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.47460.1797849762259372361
 for <openembedded-core@lists.openembedded.org>;
 Mon, 21 Dec 2026 02:42:42 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: message contains an insecure body length tag" header.i=@einfochips.com header.s=NAESA-Selector1 header.b=dw6pKu36;
 spf=pass (domain: einfochips.com, ip: 216.150.161.24, mailfrom: parth.kansara@einfochips.com)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=einfochips.com; i=@einfochips.com; l=2932; q=dns/txt;
  s=NAESA-Selector1; t=1797849762; x=1829385762;
  h=from:to:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=Ibq46k/c+2ZxdmIWcBb2dR11oU2UxgtUQwt8I91mQZo=;
  b=dw6pKu361KKQmSZsHsLX2aKmgZuOIdOSX3hgdcT8XRgle1FToHEr0clm
   c78Xkr5HI1hzc1Q3Bn/q2TgrSo5f5u4GVS5+eOZNzSuRmPUixu5Sve12o
   Pk3f5dOpriTkicBXcq0uF4SKqpyVv2KdJwuP7lRIV7t+9S4+X044LIMPe
   jrqGYQ9flhXBeDMdZ6pP59qlPPQYyJqRIvaa9MzIoGT1JgZl/jZb7X6y9
   wSr+wL4SKs8TYilxCFA96Uyy9ZwZHLxbmAdyUH+2qWDs0cdWM+caVC9x0
   ps2W9w0KllXRIWeH36oyrEJKmagFYaqQshy6QH3VxGLsgZ1kTqVbJohmD
   w==;
X-CSE-ConnectionGUID: 8tGat36URuGK4XBSCyki2A==
X-CSE-MsgGUID: uemzxIPCTQOQUyrJXk/7Qg==
X-IronPort-AV: E=Sophos;i="6.29,118,1794898800"; 
   d="scan'208";a="131078075"
Received: from unknown (HELO AHMCPU2478.ap.corp.arrow.com) ([10.126.18.101])
  by naesa04out.arrow.com with ESMTP; 21 Dec 2026 03:42:41 -0700
From: Parth Kansara <parth.kansara@einfochips.com>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][blacksail][PATCH] epiphany: Fix for CVE-2026-118598
Date: Mon, 21 Dec 2026 16:12:39 +0530
Message-ID: <20261221104239.1356066-1-parth.kansara@einfochips.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 21 Dec 2026 10:42:52 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253453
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
index 5e9e1f9ec1..08e44da01b 100644
--- a/meta/recipes-gnome/epiphany/epiphany_50.6.bb
+++ b/meta/recipes-gnome/epiphany/epiphany_50.6.bb
@@ -32,6 +32,7 @@ SRC_URI += "\
            file://distributor.patch \
            file://CVE-2026-115683_p1.patch \
            file://CVE-2026-115683_p2.patch \
+           file://CVE-2026-118598.patch \
            "
 SRC_URI[archive.sha256sum] = "458222a8694cfc914e7a2d6de9879067001a8d65e00a907d96112059c67ad446"
 
diff --git a/meta/recipes-gnome/epiphany/files/CVE-2026-118598.patch b/meta/recipes-gnome/epiphany/files/CVE-2026-118598.patch
new file mode 100644
index 0000000000..5d0fb6a354
--- /dev/null
+++ b/meta/recipes-gnome/epiphany/files/CVE-2026-118598.patch
@@ -0,0 +1,39 @@
+From cce6acfb0f6a57af1e935ba07a774b1190627188 Mon Sep 17 00:00:00 2001
+From: John Cardullo <john@jcarmedia.org>
+Date: Fri, 23 Oct 2026 22:42:21 -0700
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

