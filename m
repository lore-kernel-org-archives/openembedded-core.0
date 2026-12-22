Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.63140.1797898965911673951
 for <openembedded-core@lists.openembedded.org>;
 Mon, 21 Dec 2026 16:22:46 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=k6k2Gps2;
 spf=pass (domain: smile.fr, ip: 209.85.128.46, mailfrom: yoann.congal@smile.fr)
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so2252615e9.2
        for <openembedded-core@lists.openembedded.org>; Mon, 21 Dec 2026 16:22:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1797898964; x=1798503764; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=7/9c+QXXxc07rgleqprfJOXoiI81EriRhgSp631XLc0=;
        b=k6k2Gps2UYwtfO/X05vAiiYG7vVP3hQfyfaXluK96ynLxeqKus01ddaT4H36WPvYOX
         5HyQLFce+z4iAbxXNJZwUaVCxBZn+gpMQIqeAUS6lFxutAJhEfbNhaSXJjvaRYFist7A
         kxx8IRwfxNh/pj7uCHL/iGqqPr1F8Fo94/QrAAu1jOlV0+K7J2s+5QAbIdivrYAA4vy0
         JQF4m75mPzsF3woD2B2kZHnriQ3Q0B5a9+LPVFPd7Jpj8jGsPU+epIZR63JjhL8LQmfk
         FUDh5lsR3Jao7Hq9h9UK+pU9GyIUECZlnIYwOq/FyuGaw5h2M2gDbjL6Fo/QZSQPcylC
         Y1Vg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797898964; x=1798503764;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=7/9c+QXXxc07rgleqprfJOXoiI81EriRhgSp631XLc0=;
        b=U42y0zE1ZPhtjUOA3j38MsqhWRf8iQOJHDmeZ0GReWclnYmJgmIJOm3TZBOi3I+CWW
         wSziaClotNS+rTzTywJHnLJif2bI9Twfk3DbhAo8oXZBjtQmg8ylmQpUnFWuosE4mkq2
         XoXwnLaGOaDhIwUTec85atiKUtd8W+zIp6qoWg4gboyXW+69UF52uR/y82WnSbpFAyXD
         E+o3q8NVNLVZdavR9aKBnH+Y+hsciwNJRbH1nQqqYlyWzwDlYDXB5LsMq1ZBh2SA9pep
         6Mptm63vZQOTRoO704O0bTAisEeHE6cMJKCKuO0rxqH0BPEdBj32AGpHd8I2ROjccTAm
         hjMw==
X-Gm-Message-State: AB4q+uF3Oz5o9MFAR8HdZiJf2qNsq/98I9iyBU7uo/mfd7LrT9lIlH9x
	dT1Ci1By4eO/ecqZUcK+IPVUD4IxMXjAuE1q0P/c0HWlQ1fatAtC9wTcICHlaCRTn/trqg/laMb
	cqTK2fGA=
X-Gm-Gg: AZFdTZcIxCJS6tkRGWagBPTvpzoZJkJP/Hmfv82C1fhYKqWbgMA+bn8Bi94TDRTrXVo
	qvX+US3ZggDRV5FwpAL4dzjkpUdTcOU9nsTIPww0szVl1cy9Z4eL6+vxiaQV8JBRxepWzkEUhMN
	ITtnETJpIVKNjfTdaSIvBHH1YfzLS8FKAxh7WfrTNnac1lXMkovPXnz548SPPazDUy0xP6UP1rW
	2L6Zwu+rlnDtRzJg5l9/FyuJUfAvaKGFsAq6zNg8dEQDak4v2EUKuIn9Gg8UHoUIlha93v+3tz9
	XYm5A3uOENhFg6EOs0XWSfJjQR9LZSkJdCiY5PMnbsuIPKqzLa4YgobKr/uzgvwXDw2CYbJvFAi
	M4IcMFa330YG3mDuJ04k08vvMWzONdz6dApFb+Dt8gLN8l3FQST6Sv4qiUE25u5AQG7I7Mi+Gs2
	sq+p2zF7TQcRVFwj9OwZckG+D7VoqAbnqc1VOMe7adbhn68brGu4auwCE7LIIvJ9HC+NRdu8S8E
	RksUWanMoTdirfom2KzwFTmh+LY4VUFsxrC6xaqKHg6yZ/v56j+OBSFwe7m5jgGZQuPmOwyL5XE
	bTlZpJWOTai5zUYxaDg6UUimClWv08bFW8HEWUBsA75JL8iebLfd1Z5BIGn58XPGligqI5u+wql
	zK2qWoYv5gSo6m/HYfMDzjosE7l5m8a+5ev2Lm+ma0I1b94tTJg==
X-Received: by 2002:a05:600c:3e85:b0:4bb:56bb:1196 with SMTP id 5b1f17b1804b1-4bdcf8cf2e5mr5874305e9.23.1797898964424;
        Mon, 21 Dec 2026 16:22:44 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from FRSMI25-LASER.home (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda46c0163sm196721285e9.3.2026.12.21.16.22.43
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 16:22:44 -0800 (PST)
From: Yoann Congal <yoann.congal@smile.fr>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][blacksail 34/34] epiphany: Fix for CVE-2026-118599
Date: Tue, 22 Dec 2026 01:22:06 +0100
Message-ID: <ae6c8c73d14b1a18e22e4ee595e4e0974bda82b6.1797898656.git.yoann.congal@smile.fr>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1797898656.git.yoann.congal@smile.fr>
References: <cover.1797898656.git.yoann.congal@smile.fr>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 22 Dec 2026 00:22:48 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253539
Content-Type: text/plain; charset="utf-8"

From: Parth Kansara <parth.kansara@einfochips.com>

Pick the patch from [1], also referenced in the NVD report [2].

[1] https://gitlab.gnome.org/GNOME/epiphany/-/merge_requests/2248
[2] https://nvd.nist.gov/vuln/detail/CVE-2026-118599

Signed-off-by: Parth Kansara <parth.kansara@einfochips.com>
Signed-off-by: Yoann Congal <yoann.congal@smile.fr>
---
 meta/recipes-gnome/epiphany/epiphany_50.6.bb  |  1 +
 .../epiphany/files/CVE-2026-118599.patch      | 39 +++++++++++++++++++
 2 files changed, 40 insertions(+)
 create mode 100644 meta/recipes-gnome/epiphany/files/CVE-2026-118599.patch

diff --git a/meta/recipes-gnome/epiphany/epiphany_50.6.bb b/meta/recipes-gnome/epiphany/epiphany_50.6.bb
index 9d9bc81ffac..a6a8a0b0748 100644
--- a/meta/recipes-gnome/epiphany/epiphany_50.6.bb
+++ b/meta/recipes-gnome/epiphany/epiphany_50.6.bb
@@ -31,6 +31,7 @@ SRC_URI += "\
            file://migrator.patch \
            file://distributor.patch \
            file://CVE-2026-118598.patch \
+           file://CVE-2026-118599.patch \
            "
 SRC_URI[archive.sha256sum] = "458222a8694cfc914e7a2d6de9879067001a8d65e00a907d96112059c67ad446"
 
diff --git a/meta/recipes-gnome/epiphany/files/CVE-2026-118599.patch b/meta/recipes-gnome/epiphany/files/CVE-2026-118599.patch
new file mode 100644
index 00000000000..993e9cdd7b1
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
