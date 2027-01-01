Received: from mail-pg1-f169.google.com (mail-pg1-f169.google.com [209.85.215.169])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.2991.1798827879387196784
 for <openembedded-core@lists.openembedded.org>;
 Fri, 01 Jan 2027 10:24:39 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=FKel6edi;
 spf=pass (domain: konsulko.com, ip: 209.85.215.169, mailfrom: tim.orling@konsulko.com)
Received: by mail-pg1-f169.google.com with SMTP id 41be03b00d2f7-cc4be0e5351so3252455a12.0
        for <openembedded-core@lists.openembedded.org>; Fri, 01 Jan 2027 10:24:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1798827879; x=1799432679; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=aOLXjVbS5woPwbXEtXR6hslJ6EQnaa7KzsEGarJdO7I=;
        b=FKel6ediktu7Hj2JWL2zkxYxJYqyMDNSLtyoSjyxBtnRsds/n6VlW2oAH4ghDD3hsS
         ojU79YNYKpthCTy3XAb64Ywreh+gi1GnNtnQ9vRwO91RyJNb15sHQnP3xkNG12mfYtdG
         ubDE1IuxU6aZQ8wT3DN+SiHwoLtTN9GEvsW1I=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798827879; x=1799432679;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aOLXjVbS5woPwbXEtXR6hslJ6EQnaa7KzsEGarJdO7I=;
        b=zMX7M6a07dPOx1EiAIkIGeO5IFhAm2XWXUQdBI/lS+l68JAWynMauz9DdD4C7c/1p6
         WYW9jANORFVpHCLLJXWc0yjkjKkpK/4j3fe5ipiGRZ0lccaMcGRW58Z2OFfeatBEsD0F
         eswHD+LzHDviRXGglkIvVUsT2mkfLAkpurJpiarxStgx/uIwmxqkewB6JqfO1Z1ly7oX
         LA34dgqG+BNwFlTFOUetIS5J0jO9a/ye/VVT9lJ8X2jba/cNchmq0l2uyDWpNWJsPXT7
         7TLSQPF5C/sntlWApA5yVzMR5UYDO1kaZW1gm3J7KoX38iREN1P8yZayLKjLwGNgQ3M9
         uCOw==
X-Gm-Message-State: AB4q+uGl0CnV76DFWN+HWx5XVftHnBDX5Esdz2SMJMwjIpKjUk5BhNev
	F5nruxLwu3DAdV24bwPh5MCP3/DcUAN9XEfeEsrWf8n7VAA2YiEUV9jVtHCkdqPLgd7uH9uMY5J
	lDrP6
X-Gm-Gg: AZFdTZfAe/d0G95hlEaOCiYwYg9hV+O4sVXpGKwtkkX+RgYeZzieNhgZwpL14hhuFKy
	W+fNBEVgB3AWPgEHazNPTbLsQcyPKxtYiRx3CHOTmgmS3HfrXj6IoY8uQwzkktm0v1Sk6MrlyuE
	OuyWcnY2deO51ObVsXD5s3W3qHOxDUiDohpZeVerh6X/f1ErbxYZHUELOCEQc4v+7GW0xykWu2P
	+uqWg/VcXM+2YrEXNRB8Q10dgjq/AhWwpJDk2OK71+Uc4SIfhOh2qgymCoGQgq6RVb5Bh8GWBB3
	T6GtwWVK3t69yUJjD/naYXNxeYC3wfdYgCV3ps/VgUz9hNv24AGlmKs4VQY7IMojjK69Cy+nWqC
	QT//GgneHVCF+kP/HTVaT6FNZi/M8ffvxNayrrXruSJdjFJjKMJgDauPt+7G7hzyicyL5RU5BvV
	8uiCMXzW063snQZOoPJyo+mrVyZLM7KtWMuPLc7eKBULXpmMVsyHSIFid6qbDzyDNvAmE49rpEN
	Gcbev274gjS4/XBm8JDmq3+Eq4GSZkYc87NQ0xVuLXc9pH1aQN284KEBW2j4eD1ZJ1WYSWRsTJg
	6Bv8iT1vzqSe4+z5CWuSIn/zm8GSPIth9UqZYiH2NMDmqyDriHVMpKzRizbkalCHwiW9oQexb9A
	gf+wXgYqGxYIkF4APxzNV99D8L17jPsvqqtBndA==
X-Received: by 2002:a05:6a21:ed12:b0:426:df6b:c495 with SMTP id adf61e73a8af0-430dd320618mr31448523637.19.1798827878667;
        Fri, 01 Jan 2027 10:24:38 -0800 (PST)
Return-Path: <tim.orling@konsulko.com>
Received: from localhost ([2606:c800:6024:2000:4193:9b40:b64c:2612])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce4a09a5358sm7954039a12.6.2027.01.01.10.24.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 10:24:38 -0800 (PST)
From: Tim Orling <tim.orling@konsulko.com>
To: openembedded-core@lists.openembedded.org
Cc: Tim Orling <tim.orling@konsulko.com>
Subject: [PATCH v2 1/3] sqlite3: merge SRC_URI into one assignment
Date: Fri,  1 Jan 2027 10:24:36 -0800
Message-ID: <20270101182436.1569700-1-tim.orling@konsulko.com>
X-Mailer: git-send-email 2.47.3
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 01 Jan 2027 18:24:44 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253912
Content-Type: text/plain; charset="utf-8"

Use a single SRC_URI assignment instead of several appends, as requested
in review of the five FTS5 CVE fixes.

AI-Generated: Uses Claude Code (Claude Opus 5.5)
Signed-off-by: Tim Orling <tim.orling@konsulko.com>
---
 meta/recipes-support/sqlite/sqlite3_3.55.0.bb | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/meta/recipes-support/sqlite/sqlite3_3.55.0.bb b/meta/recipes-support/sqlite/sqlite3_3.55.0.bb
index 1a15f90c78..8c8d9e0386 100644
--- a/meta/recipes-support/sqlite/sqlite3_3.55.0.bb
+++ b/meta/recipes-support/sqlite/sqlite3_3.55.0.bb
@@ -19,12 +19,14 @@ SQLITE_PV = "${@sqlite_download_version(d)}"
 S = "${UNPACKDIR}/sqlite-autoconf-${SQLITE_PV}"
 B = "${WORKDIR}/build"
 
-SRC_URI = "https://www.sqlite.org/2026/sqlite-autoconf-${SQLITE_PV}.tar.gz"
-SRC_URI += "file://0001-Add-option-to-disable-zlib.patch"
-SRC_URI += "file://CVE-2026-152923.patch"
-SRC_URI += "file://CVE-2026-154741.patch"
-SRC_URI += "file://CVE-2026-154740_CVE-2026-154742.patch"
-SRC_URI += "file://CVE-2026-154739.patch"
+SRC_URI = "\
+    https://www.sqlite.org/2026/sqlite-autoconf-${SQLITE_PV}.tar.gz \
+    file://0001-Add-option-to-disable-zlib.patch \
+    file://CVE-2026-152923.patch \
+    file://CVE-2026-154741.patch \
+    file://CVE-2026-154740_CVE-2026-154742.patch \
+    file://CVE-2026-154739.patch \
+"
 
 SRC_URI[sha256sum] = "1d9c4569215c99f8e8e1c4a8aa405a89105de45bb1ce010a6bfba9dfa74049e8"
 
-- 
2.47.3

