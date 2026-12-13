Received: from mta-65-226.siemens.flowmailer.net (mta-65-226.siemens.flowmailer.net [185.136.65.226])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.57092.1797178444876334538
 for <openembedded-core@lists.openembedded.org>;
 Sun, 13 Dec 2026 08:14:05 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=peter.marko@siemens.com header.s=fm2 header.b=cJS0fprL;
 spf=pass (domain: rts-flowmailer.siemens.com, ip: 185.136.65.226, mailfrom: fm-256628-20261213161401bd153ba9da00020718-t2se3r@rts-flowmailer.siemens.com)
Received: by mta-65-226.siemens.flowmailer.net with ESMTPSA id 20261213161401bd153ba9da00020718
        for <openembedded-core@lists.openembedded.org>;
        Sun, 13 Dec 2026 17:14:02 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm2;
 d=siemens.com; i=peter.marko@siemens.com;
 h=from:from:sender:to:to:cc:cc:subject:subject:content-type:content-transfer-encoding:content-transfer-encoding:Date:Message-ID:MIME-Version;
 bh=p63B64uj36Oixx743NRYJhp8fnbua9oOuK1XJVnJ1kc=;
 b=cJS0fprLOARPM2rhmjMNEBJZk0mg3nEQ7YbFBKCGUk7r4ji2VNWCUu4rpDiUySSpTAUj08
 pWeAbORoEAfb8luSrFciM7UoBZAmq9y1ApoOnpUtsnL+Yp8BlvHDp5Ibi5amprK6raUQSVu7
 DW4l/b9+dREA6QteFfPFR/vqRISLL+JYQBCnbWt91JRtemFEVXUnzf8H4TRVyoGBNj8N9QJK
 FnnLtdfQuyUBtPjW+IPNt4j5h6zBzTdMbYStTqJHTwJusfITHXpChIdpMUPiw1DXJol7JM7V
 FTTAQHD5oyhVmmlgvip+DX7VwSmDfxpxxwrpsWNALGO3/hMikpG7xDLA==;
From: Peter Marko <peter.marko@siemens.com>
To: openembedded-core@lists.openembedded.org
Cc: Peter Marko <peter.marko@siemens.com>
Subject: [PATCH] grub: fix upstream check version
Date: Sun, 13 Dec 2026 17:13:46 +0100
Message-ID: <20261213161346.49295-1-peter.marko@siemens.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Flowmailer-Platform: Siemens
Feedback-ID: 519:519-256628:519-21489:flowmailer
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sun, 13 Dec 2026 16:14:12 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252712
Content-Type: text/plain; charset="utf-8"

From: Peter Marko <peter.marko@siemens.com>

Currently latest version is reported as 2.18 due to presence of tag
2.18-rc1. Adapt regex to only report full tags.

Signed-off-by: Peter Marko <peter.marko@siemens.com>
---
 meta/recipes-bsp/grub/grub2.inc | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/meta/recipes-bsp/grub/grub2.inc b/meta/recipes-bsp/grub/grub2.inc
index ad5708d582..962596689c 100644
--- a/meta/recipes-bsp/grub/grub2.inc
+++ b/meta/recipes-bsp/grub/grub2.inc
@@ -23,7 +23,7 @@ SRC_URI = "https://gitlab.freedesktop.org/api/v4/projects/26558/packages/generic
 SRC_URI[sha256sum] = "f0db0104927df0b9a48bc41b735c702936190d17eb2d73d3018fa77474a0cabe"
 
 UPSTREAM_CHECK_URI = "https://gitlab.freedesktop.org/gnu-grub/grub/-/tags"
-UPSTREAM_CHECK_REGEX = "grub-(?P<pver>\d+(\.\d+)+)"
+UPSTREAM_CHECK_REGEX = "grub-(?P<pver>\d+(\.\d+)+)$"
 
 CVE_STATUS[CVE-2019-14865] = "not-applicable-platform: applies only to RHEL"
 CVE_STATUS[CVE-2023-4001]  = "not-applicable-platform: Applies only to RHEL/Fedora"
