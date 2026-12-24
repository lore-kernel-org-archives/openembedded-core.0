Received: from mail-lf1-f53.google.com (mail-lf1-f53.google.com [209.85.167.53])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.5069.1798098955910988075
 for <openembedded-core@lists.openembedded.org>;
 Wed, 23 Dec 2026 23:55:56 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=KfO0R/GU;
 spf=pass (domain: gmail.com, ip: 209.85.167.53, mailfrom: jan.vermaete@gmail.com)
Received: by mail-lf1-f53.google.com with SMTP id 2adb3069b0e04-5c5c0260906so1425824e87.0
        for <openembedded-core@lists.openembedded.org>; Wed, 23 Dec 2026 23:55:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798098954; x=1798703754; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=36RXUPGW3404GBVs8PStrM4oI5cAcMLsEAcn0n8eLsk=;
        b=KfO0R/GUCgvXlkNhPcHUbiP2K6SY/XA3rZTUe/K4lf9w4+QNjZiJRT2qBdFXH0mN7f
         qdtzzrGHJAiB920dWh5WSOPXLBuCigB+7lEdDxqGmU0jUby9hgtjNeSNvrBh2rgQrQ78
         lkP2KHAGV2ltold+r1oO8r4nSPJTjxDjPRff9DqEml3hIzf5QXql+HJz+85x4fDBCKEA
         58kpujz6QrvC95z1iElAuGuoQ26RiqdK9B259H8GaqrvVc2qtShM/ZDM8/P+01zcIgFo
         gtnp2HDbKbrdRIHDMnVxvzOgY1I823vuv6CdUFbkWSRP2g6SfvlnxyZ2m5a9nRBzqUWq
         Nyvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798098954; x=1798703754;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=36RXUPGW3404GBVs8PStrM4oI5cAcMLsEAcn0n8eLsk=;
        b=SMj3bb4Tsl5ctDAocH2YuIdXPySXLyY19/xHsMM23/Mmd0JxAFasq7KazSzyy52JDR
         hFVCHROzA2gVgmVGWgK9Y6Voo4K01rwkBst9N4UjZKiK6+pN5DqyCXr4w7hLCoBiW4r/
         MMVycLV7xLdw8ej9B0/l3uqLITEaDxpy/er9WvgOT1ARVAepwlSJDqzPTn2VjwGZgJNR
         vszmODQcefosK9IjgMmg5/E40GRAzc6Vil+t5rksfOHrdr+zsULKcsm/tISPV1pK0us8
         PDfLG7U4EwRzzkx9d1zNgAShp/NRnHAiTAqAdKEaBtXytrdJmphM3serhTX6tOkx6V9u
         eS9Q==
X-Gm-Message-State: AB4q+uE7bh57tDz45Eg3ympdXsudUSxqKsQp71UrQ1dURmh+J0s8XHgl
	/F/WK/8LSUb5Yh5sunTWjCq5543YdTDMPJlxWFOrqACo0rGY86gm82Vl+eCEEXbl
X-Gm-Gg: AZFdTZcaHZcpaXWnGOANM8fsM4tqzdUSjmIPvcKzJqh8BMUhUJqAIVspg9Z6/cVAWyy
	JRQJqiUt08xePxDnKKK/tJD6HhQr9rvvYTqvwJmSt9auwn+MOraIVqdXnw9r3JbT1AuGc7PMTJr
	fkclgVqSGXkemvO7D89P1BC+IBmKinKeAMXEJxlfdLIrWVhS7XmYyUHsxgZviidprEr6dFiPqMy
	MYmjTRqjB+RLeoK4VgiHqen4PsRVGZ9qSyi1Y/FT6YwqyM99LHNmW+K5SPKl+WSCZmno07tqU2D
	khqBO9WA+kte+aLALynEZPNxLpIENaFxVjQOxF5xFv5RaLx5GiEv9cEYPti2wOcO5xBS/0RQGmb
	7LiXTcVNiCDYywICZMrRfPBlivLSO0WPAQoy1ce9D9qYg+8vAWc2SYFLHMtUEAUMhkucOCZ5SW5
	PCdy2S9oyiTyDBt1YIRklyV5bRgiy1PEPXgN3P0UdKtMhknEQ0v0QBuxkvCni4XxkBdMoWab45U
	lyz5aTml6V79ezBY6UQXQ9E+beunQJGLt8+1z7O0onTO0tQFggbvJ1EjiMwAI7U/oDjSqE/oXQM
	YoEtLe6GA0RZ55XGGuVvrT+orkfPw0dhshn/8Ugqo+W1xhebd4PKjXj35adepUUCeAhzhfuVRv+
	nFdYAhG2XAC50P3BbRsZa6czo4KKlz2cwfSSO+kkVNxzecyR8nSNti88g6ww3osyfQ9tHLUteMV
	iFNhRaS3WjaBZks3/OG8Zq
X-Received: by 2002:a05:600c:3507:b0:4bd:93a4:5101 with SMTP id 5b1f17b1804b1-4bdcf8b9125mr136879005e9.28.1798098533124;
        Wed, 23 Dec 2026 23:48:53 -0800 (PST)
Return-Path: <jan.vermaete@gmail.com>
Received: from localhost.localdomain (2a02-1812-512-2c00-cd82-7e98-acb7-6944.ip6.access.telenet.be. [2a02:1812:512:2c00:cd82:7e98:acb7:6944])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2a5171sm494611855e9.2.2026.12.23.23.48.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 23:48:52 -0800 (PST)
From: Jan Vermaete <jan.vermaete@gmail.com>
To: openembedded-core@lists.openembedded.org
Cc: Jan Vermaete <jan.vermaete@gmail.com>
Subject: [PATCH] sbom-cve-check: adding a _MIRROR variable
Date: Thu, 24 Dec 2026 08:48:42 +0100
Message-ID: <20261224074842.5374-1-jan.vermaete@gmail.com>
X-Mailer: git-send-email 2.47.3
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 24 Dec 2026 08:33:46 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253641
Content-Type: text/plain; charset="utf-8"

Introduce CVEPROJECT_MIRROR and FKIECAD_MIRROR variables to allow fetching
from alternative sources, sush as company-maintained forks.

Signed-off-by: Jan Vermaete <jan.vermaete@gmail.com>
---
 meta/conf/bitbake.conf                                          | 2 ++
 .../sbom-cve-check-update-cvelist-native_2026-12-04.bb          | 2 +-
 .../sbom-cve-check-update-nvd-native_2026.12.04-010015.bb       | 2 +-
 3 files changed, 4 insertions(+), 2 deletions(-)

diff --git a/meta/conf/bitbake.conf b/meta/conf/bitbake.conf
index c46e97247c..76f0925afb 100644
--- a/meta/conf/bitbake.conf
+++ b/meta/conf/bitbake.conf
@@ -686,7 +686,9 @@ BBLAYERS_FETCH_DIR ??= "${COREBASE}"
 
 APACHE_MIRROR = "https://archive.apache.org/dist"
 CPAN_MIRROR = "https://cpan.metacpan.org"
+CVEPROJECT_MIRROR = "git://github.com/CVEProject"
 DEBIAN_MIRROR = "http://deb.debian.org/debian/pool"
+FKIECAD_MIRROR = "git://github.com/fkie-cad"
 GENTOO_MIRROR = "http://distfiles.gentoo.org/distfiles"
 GNOME_GIT = "git://gitlab.gnome.org/GNOME"
 GNOME_MIRROR = "https://download.gnome.org/sources/"
diff --git a/meta/recipes-devtools/sbom-cve-check/sbom-cve-check-update-cvelist-native_2026-12-04.bb b/meta/recipes-devtools/sbom-cve-check/sbom-cve-check-update-cvelist-native_2026-12-04.bb
index bd779f2c11..0f67a4a0fa 100644
--- a/meta/recipes-devtools/sbom-cve-check/sbom-cve-check-update-cvelist-native_2026-12-04.bb
+++ b/meta/recipes-devtools/sbom-cve-check/sbom-cve-check-update-cvelist-native_2026-12-04.bb
@@ -3,7 +3,7 @@ LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://${COMMON_LICENSE_DIR}/MIT;md5=0835ade698e0bcf8506ecda2f7b4f302"
 
 HOMEPAGE = "https://github.com/CVEProject/cvelistV5"
-SRC_URI = "git://github.com/CVEProject/cvelistV5.git;branch=main;protocol=https;destsuffix=;tag=${PV}_baseline"
+SRC_URI = "${CVEPROJCT_MIRROR}/cvelistV5.git;branch=main;protocol=https;destsuffix=;tag=${PV}_baseline"
 SBOM_CVE_CHECK_DB_NAME = "cvelist"
 
 SRCREV = "732d1c71ae1b41606f9c258ccd3c4360c2a01bec"
diff --git a/meta/recipes-devtools/sbom-cve-check/sbom-cve-check-update-nvd-native_2026.12.04-010015.bb b/meta/recipes-devtools/sbom-cve-check/sbom-cve-check-update-nvd-native_2026.12.04-010015.bb
index 6241102b1a..f65772a67a 100644
--- a/meta/recipes-devtools/sbom-cve-check/sbom-cve-check-update-nvd-native_2026.12.04-010015.bb
+++ b/meta/recipes-devtools/sbom-cve-check/sbom-cve-check-update-nvd-native_2026.12.04-010015.bb
@@ -3,7 +3,7 @@ LICENSE = "cve-tou"
 LIC_FILES_CHKSUM = "file://LICENSES/cve-tou.md;md5=bc5bbf146f01e20ece63d83c8916d8fb"
 
 HOMEPAGE = "https://github.com/fkie-cad/nvd-json-data-feeds"
-SRC_URI = "git://github.com/fkie-cad/nvd-json-data-feeds.git;branch=main;protocol=https;destsuffix=;tag=v${PV}"
+SRC_URI = "${FKIECAD_MIRROR}/nvd-json-data-feeds.git;branch=main;protocol=https;destsuffix=;tag=v${PV}"
 SBOM_CVE_CHECK_DB_NAME = "nvd-fkie"
 
 SRCREV = "60fd80de4e442c92c036e80da80f1ff22d2ee8fb"
-- 
2.47.3

