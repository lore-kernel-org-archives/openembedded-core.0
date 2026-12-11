Received: from mail-qk1-f175.google.com (mail-qk1-f175.google.com [209.85.222.175])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.23322.1797027368216472149
 for <openembedded-core@lists.openembedded.org>;
 Fri, 11 Dec 2026 14:16:08 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=hFI2LqUO;
 spf=pass (domain: gmail.com, ip: 209.85.222.175, mailfrom: blaker1703@gmail.com)
Received: by mail-qk1-f175.google.com with SMTP id af79cd13be357-9497a167a6aso125186585a.1
        for <openembedded-core@lists.openembedded.org>; Fri, 11 Dec 2026 14:16:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797027367; x=1797632167; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ELxavt9CrHx+Uqx2yCnoSpR9FcfhEhEg5Hs9TBwWJOk=;
        b=hFI2LqUOfjI+86w/zUbmnZhJ665DBz7OP+RHSE/XU5t6P0ANBYV7XE7P86HiZOYd/I
         ynMJKHU22Qeae+uFeUQRHnRSgH/ixldPNTYbb5mKMl2Rc8aQjxRFic4Ux3YoyA8VBu1Y
         soMfLxCd3jyuO/wKIPqLbTh3ypQW7LrxXMICMnDBK0qzmt7IDlvWW1yvCd/gyrEKdTj1
         wh5ktNSa57BK2tEPFtqKZLBdzrefwcUBB3HxjqE97sHTefc1v2x4Wm3g5906cOS5BFWK
         Wx7S59ZQQVOiKLeVuAFbK1kIQHYama3QCgn+/jRJmFWdVKw/k0WFVMIfIaG+2BVG3kNb
         dcxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797027367; x=1797632167;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ELxavt9CrHx+Uqx2yCnoSpR9FcfhEhEg5Hs9TBwWJOk=;
        b=Yv2tzTfjMkgLz7o+sYSseCPx34Dq02DbSt+1lOW7n7HQTcZ63Vj5yHJLBQxO6LGuFI
         PdM0hCNfg8v9bfGP5obvJ+tsfuKwM8Lters8X08ugtkybF2y6fNRcP1d+E8F2jqlHU7P
         aErurZdPsynPxZy0MAtWsGsuOooLds8Z2dhIaJh3431APU9Q+lRtc4NOeZANhmxcEQTJ
         nti9p6tJtkDLmkOj2zuLVOHgeo4y1NgDxilpj/mWfbIWGn7qUOJFKbBcaVMPy41zr/R9
         Cj5nalt7Ok58z/vdnFXQPfjryXUQ6id6ocb8cRHY6doQKyR+vxK/TY6LF6hE6XkZDadP
         eopw==
X-Gm-Message-State: APuU4Z+ldndUzJr0AFRuqPDl/pxQGvmnUjDis+Vno+1Qtzx4GKbeUnm1
	OlZb6l+aTeeSIaJvN7F2lCKQUYcKwWaCJ3uWlOoMPzcc8joX/ybc/ky7pKHeo9i3
X-Gm-Gg: AZFdTZe10LWj+BfhQ1xd6+G9k12u+dFL5HvEUDIwlI/IuKRI58RUgiIQ5RZm3ZYWDGN
	OmO29u0VsWZxQzyV5yDcC2QqmXlA///Ua5lADjqjkzeKsyNGf6M5aBFVlKdKkJxvIPph6GbLLnH
	g1u3ohHeU2Vl6LWwzVZMdjoS3eUdb8BUAbu+NjVnUs5YTAfNIIBLtagOCYhSg3/3yJS7BMGngkL
	ddyntLw/pgj1SgiP61+4vZsGmXtGwEIW0RcJwHzEginaaBhpz7STEnn2K4aDaIPbp3GfzcUGBNe
	vpYXeO0yHmo07H84INGaHrHD9YibZvC0whg7HTHdv+dNwMdPGZ3U+0xe/0ILaRtKVvkP2CUBMKC
	EMjDaDZ4VkBOmQX2YG5hXe4h3jrcLRrSKiTCn+o2EImO8Kh2W8gxp0fHQimOYSYvzcowoYBnA/v
	NW4dq7Lwwu0SOzdHXI+pQMUS1DEeNKNV8X3NVaNu19vg0MhcyRHtsBff1q4OeH1ZdY3V3AXfsDI
	KsRTLaQw9qIg0BzX2R1eWUhGbLWpSEJX6gJKbt5b0NBwMIzkZaKEbSSdrquZbAe0/ZWxU7iXVxf
	xMGOQxsNFrMPPlVWjNsC5mDMeGHIiiTAGRERwn0G/NryvCtHxjukOHRAjhcNFzo7Xw==
X-Received: by 2002:a05:620a:2941:b0:949:7015:7968 with SMTP id af79cd13be357-94af877f639mr80968985a.18.1797027367219;
        Fri, 11 Dec 2026 14:16:07 -0800 (PST)
Return-Path: <blaker1703@gmail.com>
Received: from localhost.localdomain ([50.144.173.18])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ae4c01c7bsm330738885a.23.2026.12.11.14.16.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 14:16:06 -0800 (PST)
From: Blake Williams <blaker1703@gmail.com>
To: openembedded-core@lists.openembedded.org
Cc: Daniel Turull <daniel.turull@ericsson.com>,
	Hiago De Franco <hfranco@baylibre.com>,
	Blake Williams <blaker1703@gmail.com>
Subject: [PATCH] improve_kernel_cve_report: keep fix-file-included CVEs Patched
Date: Fri, 11 Dec 2026 17:15:47 -0500
Message-ID: <20261211221547.1448218-1-blaker1703@gmail.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 11 Dec 2026 22:16:18 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252682
Content-Type: text/plain; charset="utf-8"

cve_update() keeps a Patched entry against an "affected" verdict from
the kernel CNA only when its detail is "backported-patch" (0beef05be119,
guard fixed in f5da16b0d3c8). A CVE fixed by a "CVE:"-tagged patch in
SRC_URI has detail "fix-file-included" and is overwritten to Unpatched.

Treat "fix-file-included" like "backported-patch" in cve_update(), so
those CVEs stay Patched.

Tested with a one-entry report (linux-yocto 6.6.150, CVE-2025-40074,
Patched / fix-file-included): without this change the script flips it
to Unpatched; with it, it stays Patched. All other entries are
unchanged.

Signed-off-by: Blake Williams <blaker1703@gmail.com>
---
 scripts/contrib/improve_kernel_cve_report.py | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/scripts/contrib/improve_kernel_cve_report.py b/scripts/contrib/improve_kernel_cve_report.py
index 0b15395e36..e72209d520 100755
--- a/scripts/contrib/improve_kernel_cve_report.py
+++ b/scripts/contrib/improve_kernel_cve_report.py
@@ -365,8 +365,8 @@ def cve_update(cve_data, cve, entry):
         return
     if entry['status'] == "Unpatched" and cve_data[cve]['status'] == "Patched":
         # Backported-patch (e.g. vendor kernel repo with cherry-picked CVE patch)
-        # has priority over unpatch from CNA
-        if cve_data[cve].get('detail') == "backported-patch":
+        # or a CVE patch in SRC_URI (fix-file-included) has priority over unpatch from CNA
+        if cve_data[cve].get('detail') in ("backported-patch", "fix-file-included"):
             return
         logging.warning("CVE entry %s update from Patched to Unpatched from the scan result", cve)
         cve_data[cve] = copy_data(cve_data[cve], entry)
