Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.8309.1796855566082702131
 for <openembedded-core@lists.openembedded.org>;
 Wed, 09 Dec 2026 14:32:46 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=UoiIoHKf;
 spf=pass (domain: smile.fr, ip: 209.85.221.43, mailfrom: yoann.congal@smile.fr)
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4deb7e5518aso1068011f8f.2
        for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 14:32:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1796855564; x=1797460364; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Y4IrRh2Bty8dolI0aSlZbCcOesm5y8uPG9DGhooEljE=;
        b=UoiIoHKf/VhYlEF2Egj0XlEHmiyBnLoUtlWhSwl+RbIdKt4mCmnAaVBo5AjoJ8ME9g
         j/YKyBcgR8brU/YR4GFWVDWBMahVVwf3gTYWduFZUabw7MDvBz7VRfJyReUpUTZUBGcE
         LdRXM8RI6oWiWgST2df0ochwzcv+r2NKzV55+sjaasLL+w/epSXomkNmG1cDUz3wqNhI
         rr9/EJ75iiLGJ5vCT+XJXWxX7NAZbTljQQ9G4PQCUQ/l8kBK643TFMif3filJ3X95+x6
         Im/NOLlbkBSkDbFhwITsWBrOLkH+E4Cb40bu/gdFiUDbeNvmzl8xRz76Yb7UlikVUl2U
         dNDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796855564; x=1797460364;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=Y4IrRh2Bty8dolI0aSlZbCcOesm5y8uPG9DGhooEljE=;
        b=WF4wjtjwPbgCBGk9iXflWp/WM87PDj8uPJTE6LePdRtuPxsXFXsp8xg2n+cwMGtiXp
         k+dDdU+OK8plkUv+fh3SmMKRUn+BuX+htj5ALZZm/00rh7kt9yhZrnyer8AbzjRtOjNJ
         pFgBW1lhcJmKw6tG3wwq6xsSHQxnJEYN0O33ggH1T8LcIFGqZ2FeRKv03oqOV2JpuRaS
         nUT/V1zhflH2FDoTzTQdx9L958i7+WYofxdSEt1j79Py99EQNcFaH8n2L3L/byDec7bx
         voiYfg/9yGlpV3KXQN7GnDT21UL/wt2a3XUHhTU0ixRQLznOfjjJQaP3BU44AHMMyqgq
         ODQg==
X-Gm-Message-State: APuU4Z/9F8NQkbLJNwv9QEnlrpbz6582GZlqcbiJGnyAnXyIO0Kep2yI
	xqLJw9wUhN+zSqkiPgLd0yeSDE1zxYbrMfVqwfb7j8ULjfWjUKhiG8guavm3p96X2bucad5D1px
	Zidd54mo=
X-Gm-Gg: AZFdTZe1NnmGdekrVBwMhfsR64zO2g40ppSjspY8WV6rfo56TZcmpwFa+XQO/EA7isL
	8AVdtYP5pYYzTMEqjtVBGY1L6Z/cJhQ3x6tZLCbkhw8Jr524vrIxYG8MXpr3G3dh3S2YFb325Oe
	tchTBTw54DUk7ISJKzoq8cKSoxskf4hvvYjQuz83WtlTpicqJYw9wucmRriO3aohRpBTRJkXlFR
	+UU77FPQNgjVxVM7AMGgb9X2PyGUQEzNyxlrQ4nYuZ8EyecXyGolpUV6hYhmGR9UiT29yx2EXWL
	qI2Eu0lZO2qDkGWXHF6WOZz6djiIdU7lmpKmdIn1iY09TByQ73M3segbz7lJzKV6l+mp2FBm0Si
	e7XiK7O+ySawq1OY2bInz3T7xSk3rChYT0ANnYpYNARUDLw8ew5cRyDrW8cX/oBRUawF9H79WxN
	nCdcq8S0L65FfeXFlseqGrNatTH+JONoZja/V9ZV4odgdjMMA5Z8PZT+NeIqjX1zcXl703DuXpd
	PoErjQXlsOtvmoZfg7apZmqU06l3IaNFp7QSH/F+9d/DQjpPP89bwZxj+Gu8W8tEbrVouBx8nGH
	UUa4oFsDyRuf8b7sII2g3eSsWu2PddwG2I+0L6vqlaDgDMJ7oDZ7OP/miXXfoqcV6elMSl1Oj4d
	Mxvm4mLuWetODhcB4xPrRZI+xoBfn
X-Received: by 2002:a05:600d:82f1:b0:4a1:6992:f861 with SMTP id 5b1f17b1804b1-4bc0ecc4b03mr88734555e9.1.1796855564609;
        Wed, 09 Dec 2026 14:32:44 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from FRSMI25-LASER.home (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1a981011sm6222315e9.1.2026.12.09.14.32.43
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 14:32:43 -0800 (PST)
From: Yoann Congal <yoann.congal@smile.fr>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][blacksail 13/76] spdx30: Make source download enrichment part of the task signature
Date: Wed,  9 Dec 2026 23:31:14 +0100
Message-ID: <15514ca01031fb61cb9042aeea91872826eb641b.1796836614.git.yoann.congal@smile.fr>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1796836614.git.yoann.congal@smile.fr>
References: <cover.1796836614.git.yoann.congal@smile.fr>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 22:32:47 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252419
Content-Type: text/plain; charset="utf-8"

From: Stefano Tondo <stefano.tondo.ext@siemens.com>

bitbake does not track module functions whose names start with an
underscore when it computes task signatures. _enrich_source_package()
and _generate_git_purl() were therefore not part of the do_create_spdx
signature, and neither was SPDX_GIT_PURL_MAPPINGS, which
_generate_git_purl() reads. Changing the mappings or this code did not
rerun do_create_spdx, and the previous SPDX was restored from sstate.

Rename both functions so that bitbake tracks them. This changes the
do_create_spdx signature of every recipe once.

Signed-off-by: Stefano Tondo <stefano.tondo.ext@siemens.com>
Signed-off-by: Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
(cherry picked from commit e57ec14f8d9bbe2e789163739df5c991e2eebe5e)
Signed-off-by: Stefano Tondo <stefano.tondo.ext@siemens.com>
Signed-off-by: Bastien Jauny <bastien.jauny@smile.fr>
Signed-off-by: Yoann Congal <yoann.congal@smile.fr>
---
 meta/lib/oe/spdx30_tasks.py | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/meta/lib/oe/spdx30_tasks.py b/meta/lib/oe/spdx30_tasks.py
index b6456a214ab..19661152ff2 100644
--- a/meta/lib/oe/spdx30_tasks.py
+++ b/meta/lib/oe/spdx30_tasks.py
@@ -337,7 +337,7 @@ def collect_dep_sources(dep_objsets, dest):
             index_sources_by_hash(e.to, dest)
 
 
-def _generate_git_purl(d, download_location, srcrev):
+def generate_git_purl(d, download_location, srcrev):
     """Generate a Package URL for a Git source from its download location.
 
     Parses the Git URL to identify the hosting service and generates the
@@ -395,7 +395,7 @@ def _generate_git_purl(d, download_location, srcrev):
     return None
 
 
-def _enrich_source_package(d, dl, fd, file_name, primary_purpose):
+def enrich_source_package(d, dl, fd, file_name, primary_purpose):
     """Enrich a Git source download package with version, PURL, and external refs.
 
     For Git sources, extracts the full SHA-1 from SRCREV as the version,
@@ -414,7 +414,7 @@ def _enrich_source_package(d, dl, fd, file_name, primary_purpose):
         # Generate PURL for Git hosting services
         download_location = getattr(dl, "software_downloadLocation", None)
         if version and download_location:
-            purl = _generate_git_purl(d, download_location, version)
+            purl = generate_git_purl(d, download_location, version)
 
     if version:
         dl.software_packageVersion = version
@@ -502,7 +502,7 @@ def add_download_files(d, objset):
                 )
             )
 
-            _enrich_source_package(d, dl, fd, file_name, primary_purpose)
+            enrich_source_package(d, dl, fd, file_name, primary_purpose)
 
             if fd.method.supports_checksum(fd):
                 for checksum_id in bb.fetch.CHECKSUM_LIST:
