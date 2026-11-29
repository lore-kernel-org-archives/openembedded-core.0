Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.18257.1795980106711379848
 for <openembedded-core@lists.openembedded.org>;
 Sun, 29 Nov 2026 11:21:46 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=tpYY8VWQ;
 spf=pass (domain: konsulko.com, ip: 209.85.216.46, mailfrom: tim.orling@konsulko.com)
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3b501791bb5so1928790a91.1
        for <openembedded-core@lists.openembedded.org>; Sun, 29 Nov 2026 11:21:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1795980106; x=1796584906; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8uzPdERN6tPh4zyY27IZsWtiM3jZd0IUqBbYb47FiUI=;
        b=tpYY8VWQBF3DMtYxiS//oFLtXOoGicQ2qCBGsY7UDSF1r9UKsr5mP1bxaW1hE7c/E4
         rO1En99EiQl0N2BMagQPDL0BCTRkOV5U8N6A/XWzUFmZWpdUKxGKUMiKGlStV0oh5r3b
         2GK5Mol7nMetXkiYL2YK1k2etXBLjXJ1BjY/o=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795980106; x=1796584906;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8uzPdERN6tPh4zyY27IZsWtiM3jZd0IUqBbYb47FiUI=;
        b=1ceu3t3xPTa1jmZPDZh9t6YnrEMAOMQXkkrWttylMwfeXmKhP8XgjEkldH2p+NykJY
         tRssXCWmrpMJT1wcH6GUaKuDukhcy9LE8kMcJ2GdQX/i5wiTR6dfS6eYKq+CibPnVrh5
         Q1D1Ors25m9WD18yxe5jO35xygkroyicHQE7TLDLrTx9ni9jAhCSxv8d153+sLhUJ3DF
         pAsC1GW+o49uVhBF1RJv+DW6kFpf+Kc4cBPU4H9RAXJK1oeYQMLlD2bapkrf/9I5evjg
         i5t5OM/vDzvVG1RGMGqvMpzdTLw+qhOo5+1/A49cX6+/F/IR3dmJqxvF3JaLoIivkedR
         E/9w==
X-Gm-Message-State: APuU4Z+LRSsQCJVX/Gz6Dk6uzP5dv8uE6Tbl5BOSGjmeTC7o6iNscqh8
	IqWDigd6ElaQFsCz3ayGbrxeZQMX1yW+ZnKLnEVCVINCwUl9uXTFhab2kkTYaAeXT4XMbEQTPeb
	UlppU
X-Gm-Gg: AZFdTZeg0I03VA5+uytawkHguB0tJdzJMZUzBu72nb7vneGolu2sM+VYS+B2nqg0Eoq
	IuCdnJlosh0OGYqibcrmmGLp1cmKu/gsQWxauJgSA3+pi70MF2gW24GLTVjW3ZjoO/yCx3+2+v5
	qSC4e32PKHrBa+pfOJvp8jRiXPe/Y4o1M2Ci7HJzpUexYnOQ0KYrQEEaOaRMgJADtG2nu9Zbf//
	MlyuzRYp6M4X3SG/ru4ZUnBSVDxvpuwr/A5v/GA6gHn0rRrF06MebtP+iYf0vLnNMDYPkbIFR2p
	ZpmYY11WrI62eMmrDmOGPf1Zzpdu0+KahLVWj882ZXUACOrPifjjoDRVpN6tK0g4WR3x2r1Nv8J
	aBOcD59qx1KXaVF2rkCeOyUf7+M3qsEG8A34Hva9vgfG08lDp7cSfAvBuh2V7b/FExldSKCLB10
	Sb6NgOTrPMmVoxsIwQ8MdL1wwM6noT+19JWFBUMVW5q3JCArYdz/eG7kERll3MubE1Urzf7P4LT
	sSd/jpSTbylxwiXwMwssYUOwPU4ao7gT9r3rZxd2a1ZUqjg4+RijG/PHdpmymleq3rOaryQVwoK
	C3MMSghlyfGITaEYxLJ8uumMRfR4td6jtDPU7Fnv8q2lgCdUpduQowE3RRdcm2bXbOe9IHLdS/i
	p8B9ZYuSjZFtPrlAkUptpI+g6mY8431pmtQt46yQSeBaDhvfzFKMpQ6SQ5o6zChmZhg==
X-Received: by 2002:a17:90b:224e:b0:3a0:d265:3647 with SMTP id 98e67ed59e1d1-3b41c7d6084mr28521053a91.8.1795980106055;
        Sun, 29 Nov 2026 11:21:46 -0800 (PST)
Return-Path: <tim.orling@konsulko.com>
Received: from localhost (c-24-20-171-118.hsd1.or.comcast.net. [24.20.171.118])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde7f91c6f5sm13704311a12.27.2026.11.29.11.21.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 11:21:45 -0800 (PST)
From: Tim Orling <tim.orling@konsulko.com>
To: openembedded-core@lists.openembedded.org
Cc: Tim Orling <tim.orling@konsulko.com>
Subject: [PATCH 11/11] python3-more-itertools: upgrade 11.1.0 -> 11.2.1
Date: Sun, 29 Nov 2026 11:21:14 -0800
Message-ID: <20261129192114.12997-12-tim.orling@konsulko.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261129192114.12997-1-tim.orling@konsulko.com>
References: <20261129192114.12997-1-tim.orling@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sun, 29 Nov 2026 19:21:50 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251546
Content-Type: text/plain; charset="utf-8"

11.2.0 adds random_ordered_range() and subfactorial(), fixes several
edge cases and drops official Python 3.10 support. It requires
flit_core 4 to build, which is why the AUH runs for 11.2.0 and 11.2.1
failed. 11.2.1 only fixes the source distribution.

A new test uses tracemalloc, so add python3-misc to the ptest RDEPENDS.

https://more-itertools.readthedocs.io/en/stable/versions.html

Tested with core-image-ptest-python3-more-itertools on qemux86-64.

AI-Generated: Uses Claude Code (Claude Opus 5.5)
Signed-off-by: Tim Orling <tim.orling@konsulko.com>
---
 ...ols_11.1.0.bb => python3-more-itertools_11.2.1.bb} | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)
 rename meta/recipes-devtools/python/{python3-more-itertools_11.1.0.bb => python3-more-itertools_11.2.1.bb} (71%)

diff --git a/meta/recipes-devtools/python/python3-more-itertools_11.1.0.bb b/meta/recipes-devtools/python/python3-more-itertools_11.2.1.bb
similarity index 71%
rename from meta/recipes-devtools/python/python3-more-itertools_11.1.0.bb
rename to meta/recipes-devtools/python/python3-more-itertools_11.2.1.bb
index a291074daf..131c064814 100644
--- a/meta/recipes-devtools/python/python3-more-itertools_11.1.0.bb
+++ b/meta/recipes-devtools/python/python3-more-itertools_11.2.1.bb
@@ -3,18 +3,19 @@ HOMEPAGE = "https://github.com/erikrose/more-itertools"
 LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=3396ea30f9d21389d7857719816f83b5"
 
-SRC_URI[sha256sum] = "48e8f4d9e7e5878571ecf6f2b4e57634f93cd474cc8cfbd2376f2d11b396e30d"
+SRC_URI[sha256sum] = "cbf08fd0af284dc69718b9b76a8e6203df624d70209ea511e4219d350c856f63"
 
 SRC_URI += "file://run-ptest"
 
 inherit pypi python_flit_core ptest-python-pytest
 
 RDEPENDS:${PN} += " \
-        python3-asyncio \
-        "
+    python3-asyncio \
+"
 
 RDEPENDS:${PN}-ptest += " \
-	python3-statistics \
-        "
+    python3-misc \
+    python3-statistics \
+"
 
 BBCLASSEXTEND = "native nativesdk"
-- 
2.47.3

