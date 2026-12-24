Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.6298.1798106057456685944
 for <openembedded-core@lists.openembedded.org>;
 Thu, 24 Dec 2026 01:54:17 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=VwVD3/Em;
 spf=pass (domain: gmail.com, ip: 209.85.221.53, mailfrom: jan.vermaete@gmail.com)
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4eff3b8cf92so1505729f8f.0
        for <openembedded-core@lists.openembedded.org>; Thu, 24 Dec 2026 01:54:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798106056; x=1798710856; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=pi0Jrkd0asmTmzChzzC9QJfwLzTFZgNE9ij9RFvD/Ig=;
        b=VwVD3/Em7NC/fPXRtVll9DckhpSNW43dGHr+nxn17yYR+Cd3o2rDskqo4CY37FWxrv
         9hYJcYRoinqOKRA5xU7gTs3ZMWk8hozubCi/w75k9a1J2ABmcodzWEnU64djK0PZzZhF
         ffIUqEVUMA3loI+4VFL//b0pR0M5sbeGQXIK5lC9UU/OEdIOkP3TiU3UAk6Fdg36t6ds
         pxIFxLisNv0V1L6jl+oEZeWnRnzxghka3o+fG3C0G58CLKV0iedI+6fQR+KCuQrcaMw1
         tl3SDkEdf0a54/khshVUz0B2jwOtNPHdH/41t91Ae4wGKph1cj39BB8nMvpux084/12G
         2JWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798106056; x=1798710856;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pi0Jrkd0asmTmzChzzC9QJfwLzTFZgNE9ij9RFvD/Ig=;
        b=OLs8TpUSC/1uhVNQstm3ttZhuHkO8E81epFMtOgvCrM76kQwA+z26zHlw3PoyZt0x9
         9+EPuBQqcvjnUc6Pnr8cJrHXsv8dbFIqWd0F4DMoMb7AtpdBItRI6W/oKYXLCiMKoNQZ
         bQgH//Oa7zsGET0oE4HiBjDUTIKLk9jJrXZkRFASG0zmJ5LtJUvMOD9klYVYSuY8tl8W
         cfhMnDEnxUdrDMY0vW1nsSTV+cB4/2cE6AqD+318vqx3nkN44rgPK6ZPq+YavPLCYtaW
         uXEgQUh2tD6FUf6WnC64rBqKty7OJlRKpeziuXJ2MhcsorjoxzN2YfulqQtW3AJqBikJ
         5gtA==
X-Gm-Message-State: AB4q+uEnS3YkqDNSWuDoRmRKfw+rHCP8X1fC/aLQrH8e3MEGOEce/l/A
	AOT4dZMhI9DhmX8XHbtCqD33sMVUA7+AaaqyzoxbqpoUzEPKNwwEZ/cQlBd5o9hX3Vs=
X-Gm-Gg: AZFdTZf1CD/uNbiiSo/XO2nM4vStUckbg3lEUMAN3oRjCI08TN1/pz5BUppgS0wczbr
	vjoFHRG+/mKvHTxkbFkQZWfa8tMJi7VpGms/Wd48KDKtyCWhNhp8DFclV2ZO9Q3Y9hlSaPdDJJi
	UxKbyRV4s3ftpl8J691wpBoD/JoEfcBMUhZekrcDTS0nMlaE2polSuiylieTsTIsm54Fs/X30KT
	NF3weOqk7g9bnvEL07mBTTr1nwc73KAAzi9H5nS05cEiW19qWdOQqEoD57weOoiv6vGAr/8TI7l
	BWTp3onTbxQIWdoI/B5+0dxlCALy+T72zP+UjNpC+1I7R+uLWAuJT4R1/0RjKrliYDtW0o1ipDg
	tm5UEkroSzhFrxoR1D0TfcUipRUaPtHPrXPfwec4/tRlwoPJuxUKyTFc7IUB1k3CBO8etQ/HoEz
	jt9zgNSuz1eqaNk+TZco510qLlJD8RUYbmglcIhZ5p1PBgAtkXZuqc03wpZwhvWiNs1V2GBVZya
	yJzmTl3Bs2xiC+CQGh5rtqNq103m6nykpyFmRocbMf4I+VJSf4nVahQmIwULsiw0bueUPrVUaVO
	Itb9z1sszKrw0qIzygbGEHSlFoszaLMXf1PvImAJPuLjHzSSSYKfnlMt5UDCxjMr3SCWULZMCd0
	Tr66CtsvVmF3SaFynMMq7DG0NTyg5BchFdAXjMfnAvmWvgdGSN7W4kSNTMRUEnaTGENHLYbafA9
	0Zy0pnWkPeQZ/e25w0fKNA
X-Received: by 2002:a05:600c:a086:b0:4bd:c0fe:1d5d with SMTP id 5b1f17b1804b1-4bdcf8b06f4mr150402665e9.20.1798106055498;
        Thu, 24 Dec 2026 01:54:15 -0800 (PST)
Return-Path: <jan.vermaete@gmail.com>
Received: from localhost.localdomain (2a02-1812-512-2c00-cd82-7e98-acb7-6944.ip6.access.telenet.be. [2a02:1812:512:2c00:cd82:7e98:acb7:6944])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2e934bsm419395485e9.3.2026.12.24.01.54.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 01:54:15 -0800 (PST)
From: Jan Vermaete <jan.vermaete@gmail.com>
To: openembedded-core@lists.openembedded.org
Cc: Jan Vermaete <jan.vermaete@gmail.com>
Subject: [PATCH v2] sbom-cve-check: adding a _MIRROR variable
Date: Thu, 24 Dec 2026 10:54:05 +0100
Message-ID: <20261224095406.252460-1-jan.vermaete@gmail.com>
X-Mailer: git-send-email 2.47.3
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 24 Dec 2026 14:22:36 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253651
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
index bd779f2c11..52b4532c63 100644
--- a/meta/recipes-devtools/sbom-cve-check/sbom-cve-check-update-cvelist-native_2026-12-04.bb
+++ b/meta/recipes-devtools/sbom-cve-check/sbom-cve-check-update-cvelist-native_2026-12-04.bb
@@ -3,7 +3,7 @@ LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://${COMMON_LICENSE_DIR}/MIT;md5=0835ade698e0bcf8506ecda2f7b4f302"
 
 HOMEPAGE = "https://github.com/CVEProject/cvelistV5"
-SRC_URI = "git://github.com/CVEProject/cvelistV5.git;branch=main;protocol=https;destsuffix=;tag=${PV}_baseline"
+SRC_URI = "${CVEPROJECT_MIRROR}/cvelistV5.git;branch=main;protocol=https;destsuffix=;tag=${PV}_baseline"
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

