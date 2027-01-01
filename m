Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com [209.85.210.182])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.226.1798830642112743626
 for <openembedded-core@lists.openembedded.org>;
 Fri, 01 Jan 2027 11:10:42 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=uurS6N4e;
 spf=pass (domain: konsulko.com, ip: 209.85.210.182, mailfrom: tim.orling@konsulko.com)
Received: by mail-pf1-f182.google.com with SMTP id d2e1a72fcca58-8f2468a852dso3794475b3a.3
        for <openembedded-core@lists.openembedded.org>; Fri, 01 Jan 2027 11:10:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1798830641; x=1799435441; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=svnKmAsuPV2VRr+ByGmIVOcMVeYoHLlZ1nEW078SS5U=;
        b=uurS6N4eivgcQG1D0LP62yqyltIdLPkpG0JqVM5KbdygftLdCyunC/FoLbMzjtAIv4
         LtDdSqKYNvXKmn4eV4oTgKKRkEnFZfaLaelcrN9h6WnXpPWGv5z9ZCl7ikWnh1mxcPGZ
         0rJjnQ1S5MQGL4iK3jDNisIB6t+yEO7vh7Hy8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798830641; x=1799435441;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=svnKmAsuPV2VRr+ByGmIVOcMVeYoHLlZ1nEW078SS5U=;
        b=I46BwefsuzHgcv9finezBLsX8+c30Am3OVLGiQwr/P7Y8aBsLhTjtNau7iU2OM7NAF
         5135ZGojyP4gJ715GlbM56Ofhk9NtCHp2+KahcQj5aKJsStB75aVMORNhOcuBMdKqDzz
         XsFmF0P0WHWcROv5n4o2y8P37PeET78TpkQRF9gNo1XUDtG8Adttl0OgZTIRC4AfTZ3n
         24WMrZa3IAOaEpR8RTeucilP1kIGMlQ4HwmUMbEvcKSdTYvdbMua7q3MPcsvh05rByaY
         cq5sx7PpDO9z9AkYZnDUqLYix4YlDaqOSzVQXndDkmhrN/0epZE+OUVkMUqWzBXaVkIl
         CmRQ==
X-Gm-Message-State: AB4q+uG9UCi/23MnScrsXJFRL14RnYJvnwbO1boC23xrLdsGf/foIkLe
	xjB2L9Y+0nqQ28/9I6DlooFzWmnrXS5wujyVj/fKQ31jb05Kiy7FzcQR0dQQlb+FIXGIiMLXrFa
	uyhij
X-Gm-Gg: AZFdTZdZNJiRgvvLZyxK1e9LBo0feQkOCpn5PPlVg+X6bbgz9zvMq2O0Mjyl/Bm9abU
	9c9luQELvFeR84FH75d0awoS57RqHELWsJbZO5gJAOCESCVX4579F6KdmpPOp7i4Dw4HY8ICeoF
	+J6JknAA8GXBAlz8HhFShdlSQmMASNM33DO954A08gmkTwCO85QVpnYVNh7ihASOxb2A07S1qKX
	6c1+pG2KL5Aoz2DZsA8MFF/uJj6JttFdAP4ims5x/edxhMb8kmDK1v+3hS2iR+/O/HfEnYpXVyr
	MyGPDawKviewFuBeO5RuW/9kl+FDgSdwxmF7XabFurhAjcW8nyRyOKvhgbZbUIznK+MVgCeWo9g
	Fqi4SdMIiXmDV7bGcuqIRijfAlBXikxjKkTB3o66pQfJbYz3wKsS+eqJAIqe/EIobJhRvVHoCZH
	/CXn50+HTTIxTTWnfjTDbZygs6oN5YIrBCRcLaeSxVCdjUK9t2TKK+yt3PDeQ0MZB9oNrFln/pO
	TVdi0RxcI7jHqTI2t46HNyEomL85PZwYMhrj1/J3oG5bygCvDY0kQ5qIXSy0AocD3bzDZhuPtEa
	ERPDWWXhkzPjLDloLQRRa3j+egHQSBJOO+4XiTE8C3BbLD3d8hhaLKzqVWg9NECLYLzP6TYZiiS
	V4zpnfGPStkZajYQtTaB5C3CIlauCBWpkSeWJfw==
X-Received: by 2002:a17:90b:3bcb:b0:3b5:4f49:b828 with SMTP id 98e67ed59e1d1-3bbbb7d1171mr27212022a91.67.1798830641264;
        Fri, 01 Jan 2027 11:10:41 -0800 (PST)
Return-Path: <tim.orling@konsulko.com>
Received: from localhost ([2606:c800:6024:2000:4193:9b40:b64c:2612])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc0099250bsm46838455a91.2.2027.01.01.11.10.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 11:10:40 -0800 (PST)
From: Tim Orling <tim.orling@konsulko.com>
To: openembedded-core@lists.openembedded.org
Cc: Tim Orling <tim.orling@konsulko.com>
Subject: [PATCH] python3-attrs: upgrade 26.1.0 -> 26.2.0
Date: Fri,  1 Jan 2027 11:10:38 -0800
Message-ID: <20270101191038.4174614-1-tim.orling@konsulko.com>
X-Mailer: git-send-email 2.47.3
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 01 Jan 2027 19:10:46 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253915
Content-Type: text/plain; charset="utf-8"

Adds Python 3.15 support and drops 3.9. New features include converters
as field decorators, attrs.validators.ne(), attrs.KW_ONLY and generator
on_setattr hooks, plus lazy imports and faster asdict()/astuple().

Changelog: https://github.com/python-attrs/attrs/blob/26.2.0/CHANGELOG.md

Tested with core-image-ptest-python3-attrs on qemux86-64.

AI-Generated: Uses Claude Code (Claude Opus 5.5)
Signed-off-by: Tim Orling <tim.orling@konsulko.com>
---
 .../python/{python3-attrs_26.1.0.bb => python3-attrs_26.2.0.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta/recipes-devtools/python/{python3-attrs_26.1.0.bb => python3-attrs_26.2.0.bb} (85%)

diff --git a/meta/recipes-devtools/python/python3-attrs_26.1.0.bb b/meta/recipes-devtools/python/python3-attrs_26.2.0.bb
similarity index 85%
rename from meta/recipes-devtools/python/python3-attrs_26.1.0.bb
rename to meta/recipes-devtools/python/python3-attrs_26.2.0.bb
index 1c28809728..e0844fe1c0 100644
--- a/meta/recipes-devtools/python/python3-attrs_26.1.0.bb
+++ b/meta/recipes-devtools/python/python3-attrs_26.2.0.bb
@@ -3,7 +3,7 @@ HOMEPAGE = "http://www.attrs.org/"
 LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=5e55731824cf9205cfabeab9a0600887"
 
-SRC_URI[sha256sum] = "d03ceb89cb322a8fd706d4fb91940737b6642aa36998fe130a9bc96c985eff32"
+SRC_URI[sha256sum] = "6e19876ece1d8bd5020d0b66478b4142e1e24ba33a98e56124f3fec104b5fcb2"
 
 inherit pypi ptest-python-pytest python_hatchling
 
-- 
2.47.3

