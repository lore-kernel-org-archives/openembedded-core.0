Received: from AM0PR83CU005.outbound.protection.outlook.com (AM0PR83CU005.outbound.protection.outlook.com [52.101.69.41])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.1752.1796416793471248033
 for <openembedded-core@lists.openembedded.org>;
 Fri, 04 Dec 2026 12:39:54 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@axis.com header.s=selector1 header.b=qyuebStk;
 spf=pass (domain: axis.com, ip: 52.101.69.41, mailfrom: peter.kjellerstedt@axis.com)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=T+aBVNo8cfvOrH5RnJUirChQ1xjvoqvpoOyLbN7YQTxS3IeWJjsaHsWZMvR5DGbDLj+en6dQxnjVc7HY8Dyw3sBgrvuK4vPftIAVN1Fl5u1AK2m0hQUJmuf1J4Hz4QgELcWcZn53ppTema6QKy0RbZ7Z0A/1mLxoZtVT2Lj9rUc4I3G14Dj96BIEZQsFK1GhKk3ABVonPTupKyoewuy5WsU/mNQsnfDId9Q0QDJl4kIVv8Dsd8rZsmaajPAj4f3RS75MeRmn9pjk4FirrtIcI8suiNBXISzbEkAAo4mFourX5+UHycEnsdI+wLWvQvHZ1iomrt5CI16upnlrhoYIwg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=nk4X4NrT4skCjhKZ9CR288wQqLQ6CWKMtSPOOP29Zz0=;
 b=jqcsKPEmi9mjC4q5ZXppkhfpwKrRHR2NAdHPnwfK4xSfz67jE0byYZabcC4oF2uR5JfrYzkOgahTjfSbuzcofOrxOKBQzk5/uYYEr1m2t/pBxqwbLBXkL62diuWs6BRSGZzF1j7mT0hsM5hyInXIQJvF4SZwDsTy0rTYl7CF8AyOl8AtFcaMgYT1iDCkY9wrW7kzuER0qDhFzuk2QQDoZsKd5R6PqWf/+OEQFElWx38eQ15Mfm9WlF52pwSroS1J1EHcl67D+t4OIb3OqO1BGu3KRktxaThS+Kwcs1V/+QtXRUQJKyILg3Bmzt6aFc97inlihrniUoYQcDZNo90j7g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass (sender ip is
 195.60.68.100) smtp.rcpttodomain=lists.openembedded.org
 smtp.mailfrom=axis.com; dmarc=pass (p=none sp=none pct=100) action=none
 header.from=axis.com; dkim=none (message not signed); arc=none (0)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=axis.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=nk4X4NrT4skCjhKZ9CR288wQqLQ6CWKMtSPOOP29Zz0=;
 b=qyuebStkCwzReg3Wfbtkd8oVCGld/lOAFIkUw47JZEAIa2qmCDv9w67mokbOI21nlPZv64OA9a7kggM5ytnbJjv68OAinBW6ItGirx6UCvXdAkPEaIQBuOiEEwv26d2IY5GZfWSsSc/FVg2eYPBZMWHsAsFcld97nQaWUrtcstQ=
Received: from PA7P264CA0113.FRAP264.PROD.OUTLOOK.COM (2603:10a6:102:34c::19)
 by GVXPR02MB11086.eurprd02.prod.outlook.com (2603:10a6:150:221::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 4 Dec
 2026 20:39:45 +0000
Received: from MI3PEPF00008550.eurprd05.prod.outlook.com
 (2603:10a6:102:34c:cafe::7b) by PA7P264CA0113.outlook.office365.com
 (2603:10a6:102:34c::19) with Microsoft SMTP Server (version=TLS1_3,
 cipher=TLS_AES_256_GCM_SHA384) id 15.21.688.13 via Frontend Transport; Fri, 4
 Dec 2026 20:39:42 +0000
X-MS-Exchange-Authentication-Results: spf=pass (sender IP is 195.60.68.100)
 smtp.mailfrom=axis.com; dkim=none (message not signed)
 header.d=none;dmarc=pass action=none header.from=axis.com;
Received-SPF: Pass (protection.outlook.com: domain of axis.com designates
 195.60.68.100 as permitted sender) receiver=protection.outlook.com;
 client-ip=195.60.68.100; helo=mail.axis.com; pr=C
Received: from mail.axis.com (195.60.68.100) by
 MI3PEPF00008550.mail.protection.outlook.com (10.167.240.4) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.6 via Frontend Transport; Fri, 4 Dec 2026 20:39:41 +0000
Received: from SE-MAILARCH01W.axis.com (10.20.40.15) by se-mail10w.axis.com
 (10.20.40.10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.2.1748.39; Fri, 4 Dec
 2026 21:39:41 +0100
Received: from se-mail11w.axis.com (10.20.40.11) by SE-MAILARCH01W.axis.com
 (10.20.40.15) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id 15.1.2507.61; Fri, 4 Dec
 2026 21:39:41 +0100
Received: from se-intmail02x.se.axis.com (10.4.0.28) by se-mail11w.axis.com
 (10.20.40.11) with Microsoft SMTP Server id 15.2.1748.39 via Frontend
 Transport; Fri, 4 Dec 2026 21:39:41 +0100
Received: from pc56063-2339.se.axis.com (pc56063-2339.se.axis.com [10.92.3.2])
	by se-intmail02x.se.axis.com (Postfix) with ESMTP id 24D421885;
	Fri,  4 Dec 2026 21:39:41 +0100 (CET)
Received: by pc56063-2339.se.axis.com (Postfix, from userid 14323)
	id 1EB1C129C01; Fri,  4 Dec 2026 21:39:41 +0100 (CET)
From: Peter Kjellerstedt <pkj@axis.com>
Date: Fri, 4 Dec 2026 21:39:36 +0100
Subject: [PATCH] pipewire: upgrade 1.6.11 -> 1.6.12
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-ID: <20261204-pipewire-1-6-12-v1-1-0968ca7c8d9d@axis.com>
X-B4-Tracking: v=1; b=H4sIAAclE2sC/x3MTQqAIBBA4avIrBtwtP+rRIvIqWZjolCBdPek5
 bd4L0PiKJxgVBkiX5Lk9AVUKViPxe+M4orBaNOS0TUGCXxLZCRskQzaoWmoX/TWOQulCpE3ef7
 jNL/vBybWBkhhAAAA
To: <openembedded-core@lists.openembedded.org>
CC: Khem Raj <khem.raj@oss.qualcomm.com>, Peter Kjellerstedt
	<peter.kjellerstedt@axis.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=5071; i=pkj@axis.com;
 h=from:subject:message-id; bh=VyIq4Oic+bt1dn0ncxTHQlLReZU/2ZLbLhaE9lft8vU=;
 b=owGbwMvMwCS45tKsBMWwIC/G02pJDNnCqjwPZq2qiVE0sVqgWLp5VbvioVhfw1KX5r2Jn7lzV
 1s+TRPuiGVhEGRikBVTZPn0aOF573NCvEHLpkfAzGFlAhnCwMUpABNpnsEwz+rIv8/3fcJn87bV
 LDEpdD/LZ6pxiWHBocMPsoVf3bkQO/1crqr3TfbnwVNqAQ==
X-Developer-Key: i=pkj@axis.com; a=openpgp;
 fpr=F2E2A1CF4BCE120D52A69758ACD29A602156524A
Return-Path: peter.kjellerstedt@axis.com
X-EOPAttributedMessage: 0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MI3PEPF00008550:EE_|GVXPR02MB11086:EE_
X-MS-Office365-Filtering-Correlation-Id: c783d377-6045-4714-2253-08df5246b931
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|1800799024|23010399003|36860700016|376014|82310400026|10067099003|56012099006|260925021311599003|260925022911599003|260925021911599003|261102123227099003|261026140227099003|261021121427099003|261026121527099003|261021123027099003|261022105027099003|261028144727099003|261009223027099003|18002099003|11063799006|6133799003|13003099007|3023799007;
X-Microsoft-Antispam-Message-Info: NH5i8Jbm/mSWY7wcx3cRtVygcz0M/l6kKw/80dBMtoxrgZDf6/Bg+0zZmkINF+QyxflJ9km0FGUGVSQlKcbzb7TowZvYCbrV0mcbSGp5wR5qxhBQaEGPG6vXenHN8CRWSbMAvRtIsWXphr/3hTzjtNJWTW0GbfWzv+wDocTriTai4v+uPa9pI2rCIqkXrbLwSVoegSpPWNyn7j1Z605xwUnOfi3oqM4Qx3uXO/NQYLbW/fcMdaz9sol15mHhpFZmKl1moGBUsSCmND4wu8jzK1/uhGKy3bbG3cXxyNxtHu0DUs31iExi8f29SvsykjLhe7lYXhSvNjY4uZ5cJrHVl3XwxQYqM/fU3XKx4Cjwb8uwAj6qYkANI1C12Fi1BBvDqNmZJV3F5pMn8qTJqbFbS1ftf3VGqhJj7QbEuH2NZVKNH2Fqbh4e6t5KE7aON79XpWryUuH0R2WdxxSQUalorB6VW0aQ2TUDxhgceYMbn2+OMhsW7lII6murXZUG8sRzohmOGSmu9l4QS6UHPEESzSJxdxr1UDJtmow4PBLS1G79XkdzxJ0ksbm7B0HtUNYKITDbOMtXHc7SSVEstdwURuNxKcz5TNQw88QV9WRtrEizK6261FIBeInJn3HoY83xdnWjbHNv4eoteJAC9NMDBEJlyqM+7fJKlV8s69fX4uE=
X-Forefront-Antispam-Report: CIP:195.60.68.100;CTRY:SE;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:mail.axis.com;PTR:InfoDomainNonexistent;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(36860700016)(376014)(82310400026)(10067099003)(56012099006)(260925021311599003)(260925022911599003)(260925021911599003)(261102123227099003)(261026140227099003)(261021121427099003)(261026121527099003)(261021123027099003)(261022105027099003)(261028144727099003)(261009223027099003)(18002099003)(11063799006)(6133799003)(13003099007)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: Fp9LDnHJgvK18TDxIT54XI+1YN/8GmESiCHpbdACa9wn9GMfKdwGqtFcEZbslEQ1/Nmvjs9pl2rTjwsFFNWjahfxObhYlh9xv3kVkp1AcoAKGxbJLNZT9v0rJj49G0Itisk80JUx/1gaP8MMORtly7Q0ZbyNmHWzgOwzMLhybrepkRrUfpC/0072M05HAm8me0c/XCojw7Yn0K1+LJMby6y6qpnm7ZW9cKe5JKpOcRm1nVOfBqTA9bPeLge8CYKAizxzZN2uD6kBUkkX+iEyTiOVPjtT0O70bnoOu8+YEyU1YTFOPn4uReYuIidpsJPSxQoXUelUnlv1BhOWSQ8NiqQFhgzN4W2t7X98kw2KI2jtQuSB9jhZTLrIvUtPhJB6DIkZvyF4dURxaH+sLwrP20CKpuMMQb3sbHM36rutQLBYpmKIHC98M4lKZqzx1MHF
X-OriginatorOrg: axis.com
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 20:39:41.7516
 (UTC)
X-MS-Exchange-CrossTenant-Network-Message-Id: c783d377-6045-4714-2253-08df5246b931
X-MS-Exchange-CrossTenant-Id: 78703d3c-b907-432f-b066-88f7af9ca3af
X-MS-Exchange-CrossTenant-OriginalAttributedTenantConnectingIp: TenantId=78703d3c-b907-432f-b066-88f7af9ca3af;Ip=[195.60.68.100];Helo=[mail.axis.com]
X-MS-Exchange-CrossTenant-AuthSource: MI3PEPF00008550.eurprd05.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Anonymous
X-MS-Exchange-CrossTenant-FromEntityHeader: HybridOnPrem
X-MS-Exchange-Transport-CrossTenantHeadersStamped: GVXPR02MB11086
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 04 Dec 2026 20:39:57 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252109

From: Khem Raj <khem.raj@oss.qualcomm.com>

Bug fix release:
- pulse-server: avoid ringbuffer wrap around and ignore monitor nodes
  when finding the default source.
- Fix races in the data loop and thread loop, and a stream crash with
  reliable output and no buffer I/O.
- Improve link permission checks.
- GStreamer, V4L2, ALSA plugin, JACK and echo-cancel fixes.
- libcamera 0.8 compatibility.

Drop 0003-spa-libcamera-device-0.8-compatibility.patch, a backport of
upstream 15c4a92cea which is in this release.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>

Also drop BLUETOOTH_AAC as its use was removed in the migration from
meta-openembedded.

Signed-off-by: Peter Kjellerstedt <peter.kjellerstedt@axis.com>
---
This is a backport of the update to 1.6.12 that Khem made in
meta-openembedded, but which was lost in the migration.
---
 meta/recipes-multimedia/pipewire/pipewire/0003-spa-libcamera-device-0.8-compatibility.patch | 50 --------------------------------------------------
 meta/recipes-multimedia/pipewire/{pipewire_1.6.11.bb => pipewire_1.6.12.bb}                 |  4 +---
 2 files changed, 1 insertion(+), 53 deletions(-)

diff --git a/meta/recipes-multimedia/pipewire/pipewire/0003-spa-libcamera-device-0.8-compatibility.patch b/meta/recipes-multimedia/pipewire/pipewire/0003-spa-libcamera-device-0.8-compatibility.patch
deleted file mode 100644
index 1030d6aaaf..0000000000
--- a/meta/recipes-multimedia/pipewire/pipewire/0003-spa-libcamera-device-0.8-compatibility.patch
+++ /dev/null
@@ -1,50 +0,0 @@
-From 15c4a92ceae560a4e8c6c14b8c338db075860a57 Mon Sep 17 00:00:00 2001
-From: =?UTF-8?q?Barnab=C3=A1s=20P=C5=91cze?= <pobrn@protonmail.com>
-Date: Tue, 27 Oct 2026 21:28:56 +0100
-Subject: [PATCH] spa: libcamera: device: 0.8 compatibility
-
-Version 0.8 of libcamera has incompatible changes, so adjust the code,
-while keeping compatibility with older versions as well.
-
-(cherry picked from commit 54f2f51f5233026e608f8235f5377b9b473918e3)
-
-Upstream-Status: Backport [https://gitlab.freedesktop.org/pipewire/pipewire/-/commit/15c4a92ceae560a4e8c6c14b8c338db075860a57]
-Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
----
- spa/plugins/libcamera/libcamera-device.cpp | 10 ++++++++++
- 1 file changed, 10 insertions(+)
-
-diff --git a/spa/plugins/libcamera/libcamera-device.cpp b/spa/plugins/libcamera/libcamera-device.cpp
-index 0aeaed855..c6b6106bc 100644
---- a/spa/plugins/libcamera/libcamera-device.cpp
-+++ b/spa/plugins/libcamera/libcamera-device.cpp
-@@ -28,6 +28,7 @@
- 
- #include <libcamera/camera.h>
- #include <libcamera/property_ids.h>
-+#include <libcamera/version.h>
- 
- using namespace libcamera;
- 
-@@ -69,12 +70,21 @@ const char *cameraLoc(const Camera& camera)
- {
- 	if (auto location = camera.properties().get(properties::Location)) {
- 		switch (location.value()) {
-+#if LIBCAMERA_VERSION_MAJOR > 0 || (LIBCAMERA_VERSION_MAJOR == 0 && LIBCAMERA_VERSION_MINOR >= 8)
-+		case properties::LocationFront:
-+			return "front";
-+		case properties::LocationBack:
-+			return "back";
-+		case properties::LocationExternal:
-+			return "external";
-+#else
- 		case properties::CameraLocationFront:
- 			return "front";
- 		case properties::CameraLocationBack:
- 			return "back";
- 		case properties::CameraLocationExternal:
- 			return "external";
-+#endif
- 		}
- 	}
- 
diff --git a/meta/recipes-multimedia/pipewire/pipewire_1.6.11.bb b/meta/recipes-multimedia/pipewire/pipewire_1.6.12.bb
similarity index 98%
rename from meta/recipes-multimedia/pipewire/pipewire_1.6.11.bb
rename to meta/recipes-multimedia/pipewire/pipewire_1.6.12.bb
index 5fe4f3cb90..52ecc1ae5c 100644
--- a/meta/recipes-multimedia/pipewire/pipewire_1.6.11.bb
+++ b/meta/recipes-multimedia/pipewire/pipewire_1.6.12.bb
@@ -12,12 +12,11 @@ LIC_FILES_CHKSUM = " \
 
 DEPENDS = "dbus"
 
-SRCREV = "4287f31510771fc999f8a58a024c81ca10b8d55f"
+SRCREV = "d3069f761fe7d6e54980d55d59de22ce8cdf6bb4"
 BRANCH = "${@oe.utils.trim_version('${PV}', 2)}"
 SRC_URI = "git://gitlab.freedesktop.org/pipewire/pipewire.git;branch=${BRANCH};protocol=https;tag=${PV}"
 SRC_URI += "file://0001-pipewire-compress-offload.patch"
 SRC_URI += "file://0002-spa-plugins-alsa-acp-compat.h-p-is-already-const-do-.patch"
-SRC_URI += "file://0003-spa-libcamera-device-0.8-compatibility.patch"
 
 inherit meson pkgconfig systemd gettext useradd
 
@@ -89,7 +88,6 @@ LDFLAGS += "${@bb.utils.contains_any('TUNE_FEATURES', 'riscv32 armv5 mips ppc32
 PIPEWIRE_SESSION_MANAGER ??= "wireplumber"
 
 FFMPEG_AVAILABLE = "${@bb.utils.contains('LICENSE_FLAGS_ACCEPTED', 'commercial', 'ffmpeg', '', d)}"
-BLUETOOTH_AAC = "${@bb.utils.contains('LICENSE_FLAGS_ACCEPTED', 'commercial', 'bluez-aac', '', d)}"
 
 PACKAGECONFIG:class-target ??= " \
     ${@bb.utils.contains('DISTRO_FEATURES', 'zeroconf', 'avahi', '', d)} \

---
base-commit: 09ba457b9f2bcbf4e44bb9d262c0e1b7f4b8a707
change-id: 20261204-pipewire-1-6-12-395518a0f7d3

Best regards,
-- 
Peter Kjellerstedt <pkj@axis.com>

