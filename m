Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.77541.1797261725504859463
 for <openembedded-core@lists.openembedded.org>;
 Mon, 14 Dec 2026 07:22:05 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@linuxfoundation.org header.s=google header.b=Jimaid4y;
 spf=pass (domain: linuxfoundation.org, ip: 209.85.128.50, mailfrom: richard.purdie@linuxfoundation.org)
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bc2f602ac1so22415515e9.2
        for <openembedded-core@lists.openembedded.org>; Mon, 14 Dec 2026 07:22:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1797261724; x=1797866524; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=dLIVEf/BrudMwIqXsSAoOAef8vJWEDwiahg1WHG5DMY=;
        b=Jimaid4yVnzJ6xg1m4esmGnK1qx7ksNXciLrToen1qKvj7cBANMqjbFYcpc1hvWXGT
         k37mtuFdJLU5aeM3uq9mEapNEKrISgbz8kNFDALVWYYyM824EGxsQwi+0z5xxZQlRnEz
         U1725EbXFiD3VxH26ri/AbRmjsoGGwcZRlJuE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797261724; x=1797866524;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=dLIVEf/BrudMwIqXsSAoOAef8vJWEDwiahg1WHG5DMY=;
        b=pB11xCLpvgIc1MFhQe+3qXBCQkHvDGv2WCd9t6kv8Y7gFo/AjTUk34zOmghacN3gYv
         3QnqOsqeLuC6h8TaaUeHFIJ2aIYDN/uF9hJCr6BUHKuu0qTvU11pwGbncfsqQU19DFeC
         h/7+XsruxVnkPIN/Y1mM5YnbYLLwlerd95NHa5Bsch8imwfD2ZIVILE4cmNBH0nyoLDY
         5XWGzCk0noLNcf2PcQhhe4zwXbs6TrcgA2ZaAi42L5YTwd8QA4FgmxVu5uTdkb88iygC
         m6uAU0Zl6JUw6Gkb9kFT4X3SRQQOfTWkSkYBjpyNXE0QMPkGSvEqLnhki6d1DxR3he6o
         zpbA==
X-Gm-Message-State: APuU4Z8inYiIDdZlTMtm56DnJwJohA4e7oIhRJRVfvd/QeMBkq80jAh/
	UM8ucaFsVZi1mnKTErm3fbeJ5FlZjm27lz/JhQxA9V4MnZOHychRp5EwVyqgC/BUfYSVk5XFhgX
	toRdTxU0=
X-Gm-Gg: AZFdTZff2uQdg+77C4enVWqR4i7Nrl0kqYnnNVLicj5g32zsuaXeeeRjlCbk81vR2LV
	DtOExHLFRyzMUFOHikRSUdZXsw1LhAE/1ewpaYx89Wgk4AsUSKLXoLS/VUmdBeZ7AyBcJkRaFUR
	Oinb8kbukTrF3zAdfa6btKibCJKEhkhziGHkYdtapKQ4IfLkg/su+tQh2gYPhlLslNg57vnrNZS
	Y48prSBTaXVZkVALiGIDd6/Xry8pjcJH0tKrYJOL+IiiOPhXmP1bNhx1EUT8x+bJQdLz4As6J6Q
	gFiBzaYX0BztlG6SdDDT6fHaCsKlub0Q2IQtdxW9FbghJslSOOUkFdNHOVaSsulCJtYKj9JEfDB
	qqP/5UrL8E2XM0ZMp59KnHBOE/tLKT/NRJ/I5jOSjbJMqEZP5fUqa0bHBjbBF0yk8gnwW52doMi
	V2KOyQ5P4nyj7kZ6Qsbsy35ENtJH3oxY4vBMVDopVxdxck5/fmHLuiMLvTAq1XOgbv4rb/z/zpi
	V4Yx6i1kK10yT/aJvYl9pDQiJLfUoIfg2jSKIj/D3zODdIfNMJ4TEcrNFqocxH80FBZm8C0c/vA
	54bxhwgzQohNsXMBBI2v2PjpJISlaQpdQa3LgaorGhTXUP3aliP+RNaM
X-Received: by 2002:a05:600c:8012:b0:4bc:32b9:c413 with SMTP id 5b1f17b1804b1-4bc3681e7d6mr116423435e9.1.1797261723972;
        Mon, 14 Dec 2026 07:22:03 -0800 (PST)
Return-Path: <richard.purdie@linuxfoundation.org>
Received: from max.int.rpsys.net ([2001:8b0:aba:5f3c:3156:10ef:b35:2278])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd88439372sm16577845e9.1.2026.12.14.07.22.03
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:22:03 -0800 (PST)
From: Richard Purdie <richard.purdie@linuxfoundation.org>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH 05/26] sbom-cve-check-common: Use getBool() for SBOM_CVE_CHECK_SHOW_WARNINGS
Date: Mon, 14 Dec 2026 15:21:36 +0000
Message-ID: <20261214152157.592491-5-richard.purdie@linuxfoundation.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261214152157.592491-1-richard.purdie@linuxfoundation.org>
References: <20261214152157.592491-1-richard.purdie@linuxfoundation.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 14 Dec 2026 15:22:12 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252816
Content-Type: text/plain; charset="utf-8"

Convert to use a boolean value and getBool as the access mechanism.

AI-Generated: Uses Claude Opus 5.5
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
---
 meta/classes/sbom-cve-check-common.bbclass | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/meta/classes/sbom-cve-check-common.bbclass b/meta/classes/sbom-cve-check-common.bbclass
index 7918cb25f2a..914576b60fb 100644
--- a/meta/classes/sbom-cve-check-common.bbclass
+++ b/meta/classes/sbom-cve-check-common.bbclass
@@ -48,7 +48,7 @@ SBOM_CVE_CHECK_UPDATE_DB_DEPENDENCIES ?= " \
     sbom-cve-check-update-nvd-native:do_patch \
 "
 
-SBOM_CVE_CHECK_SHOW_WARNINGS ?= "1"
+SBOM_CVE_CHECK_SHOW_WARNINGS ?= True
 SBOM_CVE_CHECK_SHOW_WARNINGS[doc] = "Show warning messages when unpatched CVEs are found. \
 Requires the SBOM_CVE_CHECK_EXPORT_CVECHECK report type to be enabled"
 
@@ -120,7 +120,7 @@ def run_sbom_cve_check(d, sbom_path, export_base_name, export_link_name=None):
     except bb.process.ExecutionError as e:
         bb.fatal(f"sbom-cve-check failed: {e}")
 
-    show_warnings = bb.utils.to_boolean(d.getVar("SBOM_CVE_CHECK_SHOW_WARNINGS"))
+    show_warnings = d.getBool("SBOM_CVE_CHECK_SHOW_WARNINGS")
 
     for export_type, export_file, export_link in export_files:
         bb.note(f"sbom-cve-check exported: {export_file}")
