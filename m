Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.18255.1795980104719975181
 for <openembedded-core@lists.openembedded.org>;
 Sun, 29 Nov 2026 11:21:44 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=bWaqeVgH;
 spf=pass (domain: konsulko.com, ip: 209.85.214.178, mailfrom: tim.orling@konsulko.com)
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f0634667aaso36092055ad.0
        for <openembedded-core@lists.openembedded.org>; Sun, 29 Nov 2026 11:21:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1795980104; x=1796584904; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=W9w5WmAdbBtoZZ0GtxAIoVN4JfHAokbykag6qo+l/2E=;
        b=bWaqeVgH+txVrU8d9AxBI0CyEenVkJfRT67LbGyrQJke0kmYSnThFbM6+Sm1F1l5QN
         dM+bEV+a0+DFhcfxHQRS4kJ6dWypsmgv3gCXypNECiSK5eeQK6UOT5yEsN5Wm3DogP5y
         ka5XVyc0SnuS1GUQXSF108IcVHKTWu3PqH2/A=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795980104; x=1796584904;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=W9w5WmAdbBtoZZ0GtxAIoVN4JfHAokbykag6qo+l/2E=;
        b=Hd4jCALoF3gzTiqtNeUNdn0vRacLgO7qdUTSrQMRLxO3FbO08slCgMW44RV1VsN5oo
         Q4ssZFmbsKuX3chLJPXBTY+AGhHWblIPXb/87eMlgNtck3RkSfrnmXnri4PuzipVGHMT
         dQcSSXdq7rExCgk14FwHFcOcP5KuJMywPD47BE3mOqkiVvOL2+LKjgwZw+8x+iKPdn7T
         lvoC4HZXqXNSfyt1FZ0cGWDBodaNX0g8e9JuiUMrxCBF0aNSWSmB0A4mpWBAXOfZsUQA
         ZS9o1pEHdvTqSnl4WWkDjtBdp+AQKBcOr+90uLAcE4YXS2ETU3Qak4L/KB1nlN1xRSyg
         5Xzw==
X-Gm-Message-State: APuU4Z+hFS8GufnFVZR6/GHQs4+WRWPIo4ZNomV26qwipi+LJ193bWxR
	f8jp+LxAi8P43v2/UoOcHM4YJ7M6NoeFXXw52Q5Y5Db3UaCjefG5Zv2f4QQU6UvHsmr6dDTcSbr
	zoiJw1EQ=
X-Gm-Gg: AZFdTZfiuFy75MloRlWjwBy9wa2gxac7BJZZp5gJ3rWzehcLcAtBvBWP63H4QM7DVKc
	zbxshEMXDiam3+aoZTWLYDFKVW5jtAxjNUnlV+AjEbqNTozbjM5mRJmiiZ6hu4AYBsiY3qsk9zK
	0/hpem/ewCdtrMUefIRyt1MtfHdLyfS2fuhW4rwCRF6kt3LqgPd9OF0p3519hXimFruKJ+0jhv4
	vzk8O/ggrkXR9eqzk7iPsYuEFVzRK7rDtC0JTr5Epy2hcr3kWz3hyrLj2z8Y2WHLsefw16cF7z0
	GbJTqDXE1czgMJs0+M5ir6V87mnVIuvZpIgGR/2AgVjcKpsjy5fgRkcqJQlzQwm2ywAAjPhfnmJ
	rJniYQksqtXISYVAEOkpuZTCw78TkkUpGNMBCMccKqMbSXh32UYzZOPfG0AlTxvQ4h/QnaKGJEe
	SgAbvgXMlSm5K36ehgTeptnTD9pl2KakOcd8OovJQeCjk88ajhjYKH6/IczttnJawI3JamQ9A5H
	DMkNGShZtu/+pfk5ad1MWpKXOk2CcOsdscK8NJXuoDwcCvrYtFkp26+WBRfZRYVQd16qwm7Npx8
	SptNCBcSnq0D9JaqUcawQizSKR7iMFGWBLPDc3DXWgQF/Nuqet42z3kIsKiUn9VaLev1OdRcNqO
	Xzb21XvvugmzoZ9g5fjQ4C8T1RUKKClJWWTwP6FNZTUTz3Ci/gac+SvcEkxsS2UtOYg==
X-Received: by 2002:a17:902:e948:b0:2df:b510:cebb with SMTP id d9443c01a7336-2f03efa4028mr228948035ad.6.1795980104070;
        Sun, 29 Nov 2026 11:21:44 -0800 (PST)
Return-Path: <tim.orling@konsulko.com>
Received: from localhost (c-24-20-171-118.hsd1.or.comcast.net. [24.20.171.118])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03ee848c1sm152078545ad.10.2026.11.29.11.21.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 11:21:43 -0800 (PST)
From: Tim Orling <tim.orling@konsulko.com>
To: openembedded-core@lists.openembedded.org
Cc: Tim Orling <tim.orling@konsulko.com>
Subject: [PATCH 10/11] python3-flit-core: upgrade 3.12.0 -> 4.2.0
Date: Sun, 29 Nov 2026 11:21:13 -0800
Message-ID: <20261129192114.12997-11-tim.orling@konsulko.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261129192114.12997-1-tim.orling@konsulko.com>
References: <20261129192114.12997-1-tim.orling@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sun, 29 Nov 2026 19:21:50 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251545
Content-Type: text/plain; charset="utf-8"

flit_core 4 stops reading the [tool.flit.metadata] table and drops
--setup-py and VCS-based sdists. 4.1 accepts license expressions with
WITH, and 4.2 matches sdist include/exclude patterns regardless of
Unicode normalisation and refuses symlinks that point outside the
project.

The previous commits let the oe-core recipes that pinned flit_core <4
build with it; meta-python needs the matching meta-openembedded series.

https://flit.pypa.io/en/stable/history.html

Tested by building every flit_core recipe in oe-core and meta-python,
for target and native.

AI-Generated: Uses Claude Code (Claude Opus 5.5)
Signed-off-by: Tim Orling <tim.orling@konsulko.com>
---
 .../{python3-flit-core_3.12.0.bb => python3-flit-core_4.2.0.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta/recipes-devtools/python/{python3-flit-core_3.12.0.bb => python3-flit-core_4.2.0.bb} (90%)

diff --git a/meta/recipes-devtools/python/python3-flit-core_3.12.0.bb b/meta/recipes-devtools/python/python3-flit-core_4.2.0.bb
similarity index 90%
rename from meta/recipes-devtools/python/python3-flit-core_3.12.0.bb
rename to meta/recipes-devtools/python/python3-flit-core_4.2.0.bb
index 786906b4b4..5f490ca303 100644
--- a/meta/recipes-devtools/python/python3-flit-core_3.12.0.bb
+++ b/meta/recipes-devtools/python/python3-flit-core_4.2.0.bb
@@ -8,7 +8,7 @@ BUGTRACKER = "https://github.com/pypa/flit/issues"
 LICENSE = "BSD-3-Clause"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=41eb78fa8a872983a882c694a8305f08"
 
-SRC_URI[sha256sum] = "18f63100d6f94385c6ed57a72073443e1a71a4acb4339491615d0f16d6ff01b2"
+SRC_URI[sha256sum] = "84e4e4d8fdd45ba2613800a3ebc6834de26d47ec9746efc3719f94181137b460"
 
 inherit pypi python_flit_core
 
-- 
2.47.3

