Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.4245.1796933741822709581
 for <openembedded-core@lists.openembedded.org>;
 Thu, 10 Dec 2026 12:15:42 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=Ro8d9LoH;
 spf=pass (domain: gmail.com, ip: 209.85.221.51, mailfrom: alex.kanavin@gmail.com)
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4a5024b3c28so831346f8f.0
        for <openembedded-core@lists.openembedded.org>; Thu, 10 Dec 2026 12:15:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796933740; x=1797538540; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WgkbYKjJsRXVVdDZ899RmON2jWl18gBn1tUGJyrU4lU=;
        b=Ro8d9LoHpiDPdd45BN4w9mCA8TUlDptB8HcBgZ4vxnr7is+2mi3R88m72kqVSAoNLY
         /XhiGHZvlkV/PKGg7LmBi4dFaRgTSxmE0JEzeq8q4koTcieicaGef4RPJlhVFsyWNFf5
         sT4d9GF1WlBZWsVz/ycM+ua8G5mp+RHA23DBkIEcO5CxXmgoRXlvEPaQec9nNKaRtg8d
         NLPQjjutf0looq5Ul80TIIaizGzvkfoC5j5PtbsMzbxUR9+Oqt8NPVJiV0zcetbAXVO9
         L3OipvH+EQwjc+GZBt2YpUkFC0f6FJmfhvLPJW/BIOECdiFgKvOAABSkvnVoF2yqSYRH
         324w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796933740; x=1797538540;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WgkbYKjJsRXVVdDZ899RmON2jWl18gBn1tUGJyrU4lU=;
        b=DRZzZSynsJi18kP4PJXKbeVEBugtYkGTp78rexdDaQiLLdiXcdf1YCDZJ+Cz9RtflB
         l6GpKQcBEfSmTLxSWxds0ZQHCzm+QwC269UpVqKLSzIimg0WOlxZ/e9n95yLaPDwTnTs
         VoX+vOQDYp+ktWO8X/Kw6GTIBvTOKlvZYdThABVEwU6FvsJQd4yRpfLy9PRtBYhkIIwJ
         aYcQI6lkhLXarft+PvGu7hfxunhnbPOF4a9An2QtmTiCtJBkrHr908xUmUpOI5mYousV
         Ifgw77TilXCdnWj+EEey+tRFSICxjMKSlhN6OCwpJdYfVLLgND6sMhRH6Iaf9uQyBymh
         Kf/w==
X-Gm-Message-State: APuU4Z90J8v6VvyFCRaCfJhi2nKjOCEiQfGJvpDAwvU4PT7ddDdcEq0D
	NEi53t916lXbX//mc1WECsK38TkxpgEzjGw/jGdHF47T/q6wZB3fNm9ENUBl0g==
X-Gm-Gg: AZFdTZc8FPIZHAkumGzQ9P092v3INxyI9ejOiwMX92BpdEzIlqn5dpn+XkX+doDOnGZ
	IKc/mwZr8A9CgViiJL5LuZCfQKP0W2731kyfne1jfR+pPW3OIExmGkVTBDkmawipc3KEuk46vIh
	Ncuwmt52j7Vn6tW6rh8ja2IPWN6ChJkHMOd4JIa0AqcKXUD5pZfEKsv0y1SGxwX7jEYN0KvvxN0
	IYQh/r31/Ewie8ok7W3UVUCNWTs+Viz/B+m+NN4hPDx5CA7qdR+tiZHDgoNeaSOu/c0cXtGAkQF
	W/ZEjDIiPXFUd/8W2vgczEQGkCXjHGc8/U5VMnmQ9FxRFSQjR1U4Wjh3jxLFQP+J1QjJL1UTtmN
	FoGdi7Bl9B/r7QnI9MrvS5k9mJKd6KwtOcNqxxStpG5J4MUCBWkGqeTS4Cb56tvIq/JCnaFuUJC
	EeGuwB5/Ei6YXF0+GVuKk662Dxe9EAR2MPtaqIapsQtpHcyGaaVZ9Mgvkp79h1OGCZrMH1Z+FKI
	g/mYRoOEVc8lxvgqStdzA9TlNHfbMRHb6xB8sGDv/FHW0Yb2Gna1PN3A3QUz6+uzI/dwTdTg/Uq
	0EfBuKhsuDxSvbfcdIMKFuQzyIYYeUOu8vF4g/V8V64UKkMUZgry31dxrPLkPGs3lw==
X-Received: by 2002:a05:600c:8719:b0:4bb:ab2c:67f7 with SMTP id 5b1f17b1804b1-4bc286704demr4248785e9.8.1796933740369;
        Thu, 10 Dec 2026 12:15:40 -0800 (PST)
Return-Path: <alex.kanavin@gmail.com>
Received: from Zen2.lab.linutronix.de. (drugstore.linutronix.de. [80.153.143.164])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc27d31477sm8408145e9.1.2026.12.10.12.15.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 12:15:39 -0800 (PST)
From: Alexander Kanavin <alex.kanavin@gmail.com>
To: openembedded-core@lists.openembedded.org
Cc: Alexander Kanavin <alex@linutronix.de>
Subject: [PATCH 24/25]  sbom-cve-check-update-nvd-native,sbom-cve-check-update-cvelist-native: upgrade 2026.09.12-000023 -> 2026.12.04-010015,2026-09-12 -> 2026-12-04
Date: Thu, 10 Dec 2026 21:15:14 +0100
Message-ID: <20261210201515.809939-24-alex.kanavin@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261210201515.809939-1-alex.kanavin@gmail.com>
References: <20261210201515.809939-1-alex.kanavin@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 10 Dec 2026 20:15:46 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252582
Content-Type: text/plain; charset="utf-8"

From: Alexander Kanavin <alex@linutronix.de>

Signed-off-by: Alexander Kanavin <alex@linutronix.de>
---
 ...12.bb => sbom-cve-check-update-cvelist-native_2026-12-04.bb} | 2 +-
 ...bb => sbom-cve-check-update-nvd-native_2026.12.04-010015.bb} | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)
 rename meta/recipes-devtools/sbom-cve-check/{sbom-cve-check-update-cvelist-native_2026-09-12.bb => sbom-cve-check-update-cvelist-native_2026-12-04.bb} (89%)
 rename meta/recipes-devtools/sbom-cve-check/{sbom-cve-check-update-nvd-native_2026.09.12-000023.bb => sbom-cve-check-update-nvd-native_2026.12.04-010015.bb} (89%)

diff --git a/meta/recipes-devtools/sbom-cve-check/sbom-cve-check-update-cvelist-native_2026-09-12.bb b/meta/recipes-devtools/sbom-cve-check/sbom-cve-check-update-cvelist-native_2026-12-04.bb
similarity index 89%
rename from meta/recipes-devtools/sbom-cve-check/sbom-cve-check-update-cvelist-native_2026-09-12.bb
rename to meta/recipes-devtools/sbom-cve-check/sbom-cve-check-update-cvelist-native_2026-12-04.bb
index b29be0d46f6..bd779f2c112 100644
--- a/meta/recipes-devtools/sbom-cve-check/sbom-cve-check-update-cvelist-native_2026-09-12.bb
+++ b/meta/recipes-devtools/sbom-cve-check/sbom-cve-check-update-cvelist-native_2026-12-04.bb
@@ -6,7 +6,7 @@ HOMEPAGE = "https://github.com/CVEProject/cvelistV5"
 SRC_URI = "git://github.com/CVEProject/cvelistV5.git;branch=main;protocol=https;destsuffix=;tag=${PV}_baseline"
 SBOM_CVE_CHECK_DB_NAME = "cvelist"
 
-SRCREV = "9b9889cfd98306bf29b91df076c5118aae80b63f"
+SRCREV = "732d1c71ae1b41606f9c258ccd3c4360c2a01bec"
 UPSTREAM_CHECK_GITTAGREGEX = "(?P<pver>.+)_baseline"
 
 require sbom-cve-check-update-db.inc
diff --git a/meta/recipes-devtools/sbom-cve-check/sbom-cve-check-update-nvd-native_2026.09.12-000023.bb b/meta/recipes-devtools/sbom-cve-check/sbom-cve-check-update-nvd-native_2026.12.04-010015.bb
similarity index 89%
rename from meta/recipes-devtools/sbom-cve-check/sbom-cve-check-update-nvd-native_2026.09.12-000023.bb
rename to meta/recipes-devtools/sbom-cve-check/sbom-cve-check-update-nvd-native_2026.12.04-010015.bb
index 70e09050b97..6241102b1ab 100644
--- a/meta/recipes-devtools/sbom-cve-check/sbom-cve-check-update-nvd-native_2026.09.12-000023.bb
+++ b/meta/recipes-devtools/sbom-cve-check/sbom-cve-check-update-nvd-native_2026.12.04-010015.bb
@@ -6,7 +6,7 @@ HOMEPAGE = "https://github.com/fkie-cad/nvd-json-data-feeds"
 SRC_URI = "git://github.com/fkie-cad/nvd-json-data-feeds.git;branch=main;protocol=https;destsuffix=;tag=v${PV}"
 SBOM_CVE_CHECK_DB_NAME = "nvd-fkie"
 
-SRCREV = "82336c26ab85706ae56efaa36ef5851ab92dd32c"
+SRCREV = "60fd80de4e442c92c036e80da80f1ff22d2ee8fb"
 UPSTREAM_CHECK_GITTAGREGEX = "v(?P<pver>.+)"
 
 require sbom-cve-check-update-db.inc
-- 
2.47.3

