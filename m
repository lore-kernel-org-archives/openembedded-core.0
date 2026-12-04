Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.31.1796411973726879396
 for <openembedded-core@lists.openembedded.org>;
 Fri, 04 Dec 2026 11:19:33 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=pMaiZl/A;
 spf=pass (domain: konsulko.com, ip: 209.85.210.173, mailfrom: tim.orling@konsulko.com)
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8b5e5e64494so810739b3a.1
        for <openembedded-core@lists.openembedded.org>; Fri, 04 Dec 2026 11:19:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1796411973; x=1797016773; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OdP0lR3VrKgRdQtZ9hGwFTrq/dPQtECcI5f3cUacoaE=;
        b=pMaiZl/AwK65Jv5QvTCOgtANR26fQOr2Jqg+VC4VOegye9sAbKtFPoRl6B25LanIT2
         /ILqQiKQZ5EIr5zxK94ZlCk8/DTQAj/0ThIFbOOJ6mrcBkAz5cGY7CtE7REA4ovpWhA4
         BuW2+tG70o2fn7pm/0QqIRpOAFzi8mDVmC5ZQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796411973; x=1797016773;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OdP0lR3VrKgRdQtZ9hGwFTrq/dPQtECcI5f3cUacoaE=;
        b=ajTM5YEs8ACOO6CW1ULVEQFgCKR+TD1YfR4n4ivha2tAznud8qnhUzbdUx1xl9Yl7x
         BGTJIWuPc4K1CS5vwDyP/7Gzs/4d+xhY3ueL8QHqOy0QFgSVdJTzCn5P6WMfXBe+DPeN
         fcBGt4mOwlNCnstMeyzOrSIGc5R6cRUQTQgzA02zlLCOengd6afkFZoqvm1vXWwkQUm1
         7DLznaUo2Nup7quNi02LGWKjgWFi/XE262H8RxLEgl/8I/DHzdPBMahJzv29+/LOTdQL
         II7dnepjjaDr9nHAv+GxMmE6YroIDANADlD5vbw5CQXiObq6Yg2w4ocjh7GVZUY7bOaC
         cPHA==
X-Gm-Message-State: APuU4Z/M7VMjGyXwCX9t5gIErD8JekXeDp9rL2a5AwNc09JJqGgX0i8g
	2tbgJbp7MrDSgqVy1OnayQ2kGRhaGj4DQQJZhW/Caj5PZDTTItb/LN4RwbwbUI5tsOi/1jXuKfV
	EGZq7
X-Gm-Gg: AZFdTZdomca3SCNc7GrpEMaiRBBLYV1saC2Nj4kYs9kc54PVO3tC9Zvl9gOYdk6XrRw
	A865rES8OzrtNpzhAWxAtXzWySRobmxSIqLCxtFmFeJRimpvfIekFwQN/N6sBWLfpP4xPBq2XD3
	hRPcFRSgHYxERG46W8YOWwJrhpV+JkQg7tFG1RyyWoZx8lzlNG/L1g+R4WTSDjQ/ibk123egaqV
	12wNMLOWLqGQ6eG+ZGY8EiwpNa7zAMc4AdKJjENE1xxR6zA376cATuAWp0Wj7DDc0s8Vywy3was
	KgzuutCTM4q3g5M5EtIYyjhO8K3RV3hTgji6znUTb4sw8qCRBb6owOxwaCM9m6SUJzyqwRBG02l
	UoTVANjeIBy3B3rbbfGX+pehRparwK0fDdHNkoTMppcVCNAiQOJ4d3jhK41gm26P2bj4RvkarCE
	IRjxwJB3Cfl8FFqz8vC/pQ6ZD6Fa48vmfpG/zc6TiArRjJgT1ialugNx/k/xjMRBqnveUITssKU
	lF4aQbmRWKe7i6m3L4u7ZbZGPxumu3tTYVjQ3i/D8bVo2lM/ZN972qRyKyLgXHLUTuE0gQVkxah
	2tw6LIQ3vv+uMLGbM8/GvjZ6HHYuuY/OM8QmUTnI7UclfA8WawsvzbD24n62sg4Ieuq3raKIlTR
	WbTdWHB7+FWVa5wY=
X-Received: by 2002:a05:6a00:1f18:b0:89f:db69:1adc with SMTP id d2e1a72fcca58-8de2d03a37dmr2852449b3a.11.1796411973117;
        Fri, 04 Dec 2026 11:19:33 -0800 (PST)
Return-Path: <tim.orling@konsulko.com>
Received: from localhost ([2606:c800:6024:2000:5eeb:9d70:b81f:8b6])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de0f0101c0sm2203250b3a.3.2026.12.04.11.19.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 11:19:32 -0800 (PST)
From: Tim Orling <tim.orling@konsulko.com>
To: openembedded-core@lists.openembedded.org
Cc: Tim Orling <tim.orling@konsulko.com>
Subject: [PATCH 4/7] python3-wcwidth: upgrade 0.9.5 -> 0.9.6
Date: Fri,  4 Dec 2026 11:17:21 -0800
Message-ID: <20261204191922.676542-4-tim.orling@konsulko.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261204191922.676542-1-tim.orling@konsulko.com>
References: <20261204191922.676542-1-tim.orling@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 04 Dec 2026 19:19:36 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252095
Content-Type: text/plain; charset="utf-8"

Bug fixes for wrap() and libwcwidth, and faster ljust(), rjust(),
center() and clip().

Changelog: https://github.com/jquast/wcwidth/blob/0.9.6/docs/history.rst

Tested with core-image-ptest-python3-wcwidth on qemux86-64.

AI-Generated: Uses Claude Code (Claude Opus 5.5)
Signed-off-by: Tim Orling <tim.orling@konsulko.com>
---
Test results:
ptest on qemux86-64 (KVM): 2031 passed, 14 skipped, 0 failed.

 .../{python3-wcwidth_0.9.5.bb => python3-wcwidth_0.9.6.bb}      | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta/recipes-devtools/python/{python3-wcwidth_0.9.5.bb => python3-wcwidth_0.9.6.bb} (88%)

diff --git a/meta/recipes-devtools/python/python3-wcwidth_0.9.5.bb b/meta/recipes-devtools/python/python3-wcwidth_0.9.6.bb
similarity index 88%
rename from meta/recipes-devtools/python/python3-wcwidth_0.9.5.bb
rename to meta/recipes-devtools/python/python3-wcwidth_0.9.6.bb
index 55d2372a59..a489b5923c 100644
--- a/meta/recipes-devtools/python/python3-wcwidth_0.9.5.bb
+++ b/meta/recipes-devtools/python/python3-wcwidth_0.9.6.bb
@@ -4,7 +4,7 @@ HOMEPAGE = "https://github.com/jquast/wcwidth"
 LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=b15979c39a2543892fca8cd86b4b52cb"
 
-SRC_URI[sha256sum] = "713534e2ecb16e0fc39f19e0a5dda997da76d010953e9e8f803e7971f8accd80"
+SRC_URI[sha256sum] = "17ed780897b9dcc95eb71324425b2bc0500a6f4d4f2461db6ac4fd212daa3f3c"
 
 inherit pypi python_setuptools_build_meta ptest-python-pytest
 
-- 
2.47.3

