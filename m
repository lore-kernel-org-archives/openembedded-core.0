Received: from naesa05.arrow.com (naesa05.arrow.com [216.150.161.26])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.47698.1797849800000652803
 for <openembedded-core@lists.openembedded.org>;
 Mon, 21 Dec 2026 02:43:20 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: message contains an insecure body length tag" header.i=@einfochips.com header.s=NAESA-Selector1 header.b=HE355/Td;
 spf=pass (domain: einfochips.com, ip: 216.150.161.26, mailfrom: parth.kansara@einfochips.com)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=einfochips.com; i=@einfochips.com; l=2868; q=dns/txt;
  s=NAESA-Selector1; t=1797849800; x=1829385800;
  h=from:to:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=m3o2YUh6TlV6ZkQaB0YWkgm3AQpJWN4HJK39aOK4IRA=;
  b=HE355/Tdi6CwpmSLMqWWnSB/PyG0vViAAB9HGeM5SUI9UYtalVKYRoWs
   mh9WckYQuzCMbE11EmU+KSr7YRdTMNeP2XCRe2VY8NEqzhTF/pDGLrrvf
   /8RnsXuG/54XSAUfeyuprPxIbaR2TgiAZlQMFu8gmQ282K8zyseW/Ut9p
   ARratJuiE1qFh6JIZ9PHmMUln4+fWqE9LBaoa2pLPLSiOLV8yhH7AHuO1
   jYQSJftE3o4/Tu09vtZi6XhGwe9tKZRdBmaDrhORj/ypP4M4zei8p8pCb
   SRllLuvyrcalQm+jmvM3lmWF0B9GxBgbJhT6kjIbdySUE1M4R2pDDyjXn
   Q==;
X-CSE-ConnectionGUID: d5XTvF9OTqC7dMhjp8dcNA==
X-CSE-MsgGUID: A6CrO74URvqo/3e7xhabCg==
X-IronPort-AV: E=Sophos;i="6.29,118,1794898800"; 
   d="scan'208";a="71626835"
Received: from unknown (HELO AHMCPU2478.ap.corp.arrow.com) ([10.126.18.101])
  by naesa05out.arrow.com with ESMTP; 21 Dec 2026 03:43:18 -0700
From: Parth Kansara <parth.kansara@einfochips.com>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][blacksail][PATCH] epiphany: Fix for CVE-2026-118599
Date: Mon, 21 Dec 2026 16:13:17 +0530
Message-ID: <20261221104317.1356552-1-parth.kansara@einfochips.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 21 Dec 2026 10:43:22 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253454
Content-Type: text/plain; charset="utf-8"

Pick the patch from [1], also referenced in the NVD report [2].

[1] https://gitlab.gnome.org/GNOME/epiphany/-/merge_requests/2248
[2] https://nvd.nist.gov/vuln/detail/CVE-2026-118599

Signed-off-by: Parth Kansara <parth.kansara@einfochips.com>
---
 meta/recipes-gnome/epiphany/epiphany_50.6.bb  |  1 +
 .../epiphany/files/CVE-2026-118599.patch      | 39 +++++++++++++++++++
 2 files changed, 40 insertions(+)
 create mode 100644 meta/recipes-gnome/epiphany/files/CVE-2026-118599.patch

diff --git a/meta/recipes-gnome/epiphany/epiphany_50.6.bb b/meta/recipes-gnome/epiphany/epiphany_50.6.bb
index 08e44da01b..67fa7aca1a 100644
--- a/meta/recipes-gnome/epiphany/epiphany_50.6.bb
+++ b/meta/recipes-gnome/epiphany/epiphany_50.6.bb
@@ -33,6 +33,7 @@ SRC_URI += "\
            file://CVE-2026-115683_p1.patch \
            file://CVE-2026-115683_p2.patch \
            file://CVE-2026-118598.patch \
+           file://CVE-2026-118599.patch \
            "
 SRC_URI[archive.sha256sum] = "458222a8694cfc914e7a2d6de9879067001a8d65e00a907d96112059c67ad446"
 
diff --git a/meta/recipes-gnome/epiphany/files/CVE-2026-118599.patch b/meta/recipes-gnome/epiphany/files/CVE-2026-118599.patch
new file mode 100644
index 0000000000..993e9cdd7b
--- /dev/null
+++ b/meta/recipes-gnome/epiphany/files/CVE-2026-118599.patch
@@ -0,0 +1,39 @@
+From d8065f11c314fa7363a3a61632b88c236b5e9134 Mon Sep 17 00:00:00 2001
+From: =?UTF-8?q?Fernando=20Mu=C3=B1oz?= <fernando@null-life.com>
+Date: Fri, 23 Oct 2026 16:55:57 -0500
+Subject: [PATCH] web-extension-manager: Only extract ZIP archives when
+ installing XPIs
+
+libarchive was configured to accept every archive format, so a tar file
+renamed to .xpi was extracted. Register only the ZIP reader so anything
+else fails to open.
+
+Fixes #2988
+
+CVE: CVE-2026-118599
+Upstream-Status: Backport [https://github.com/GNOME/epiphany/commit/0cc9ab5506689a4b82a4b1a41ad71e895cfa48d4]
+
+Part-of: <https://gitlab.gnome.org/GNOME/epiphany/-/merge_requests/2248>
+(cherry picked from commit 0cc9ab5506689a4b82a4b1a41ad71e895cfa48d4)
+Signed-off-by: Parth Kansara <parth.kansara@einfochips.com>
+---
+ src/webextension/ephy-web-extension-manager.c | 3 +--
+ 1 file changed, 1 insertion(+), 2 deletions(-)
+
+diff --git a/src/webextension/ephy-web-extension-manager.c b/src/webextension/ephy-web-extension-manager.c
+index ae610203a..97726bfc9 100644
+--- a/src/webextension/ephy-web-extension-manager.c
++++ b/src/webextension/ephy-web-extension-manager.c
+@@ -540,8 +540,7 @@ decompress_xpi_thread (GTask        *task,
+   flags |= ARCHIVE_EXTRACT_SECURE_SYMLINKS;
+ 
+   archive = archive_read_new ();
+-  archive_read_support_format_all (archive);
+-  archive_read_support_filter_all (archive);
++  archive_read_support_format_zip (archive);
+ 
+   ext = archive_write_disk_new ();
+   archive_write_disk_set_options (ext, flags);
+-- 
+2.43.0
+
-- 
2.43.0

