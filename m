Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.38355.1798490135563650670
 for <openembedded-core@lists.openembedded.org>;
 Mon, 28 Dec 2026 12:35:35 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=r3AboNJS;
 spf=pass (domain: konsulko.com, ip: 209.85.214.174, mailfrom: tim.orling@konsulko.com)
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f7c08fa3bdso15487995ad.0
        for <openembedded-core@lists.openembedded.org>; Mon, 28 Dec 2026 12:35:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1798490135; x=1799094935; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=yJHPvMJW1aEVd1WbfJZuLDH/PFMHzkvdM2OitUzQAoE=;
        b=r3AboNJSb/OVeBlSCenWvGqC+Bv5CAgYCcgMKmT40j1rvmywdmdnIM+Gi7AhoPvcyv
         39srb+lIvsglQSTNw5734GWY5DTImk8xU5LJWzSCDgLulCGvVBIC+okNGEuG7Rqmc0WF
         bwCbTtXWv1kPKzfJDEv6MHaBoNGQ39udrNUlU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798490135; x=1799094935;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yJHPvMJW1aEVd1WbfJZuLDH/PFMHzkvdM2OitUzQAoE=;
        b=jH513v+D7zEGBu42vDcY6RdPeI14PdvLDyXVXir9e3eXet9vcCzlGSpbLpX7g5vSqM
         F2m0nCTnqwC3AunM2n19aRr16oKBcnGLYgZGnRUYW8O5kyRai2Wle4ptC/imkMrE/Txj
         yphYYdBXwibLe7CqfaJJNwSzHG+q8XuvhqX+avvEmtXKPHSlhitFdaJSD10L9h2OzOXU
         gWcc2Hw1TtDelzkJINnLXJdMT6ej3qh/Z/2uUtH8WOZxQ9acb0INml+4l/zHvk1e1sw/
         yIj+hpgHbr0FSX5HbGTu/Sy9yZGM03WzCj3PhalQNLaEfu8Hxix0JVUoEJgDZ7R0Sy5u
         7OVw==
X-Gm-Message-State: AB4q+uHh3tew4yy+uHYuA6q/AV3QZctQpkhFnwpLPlTQ9BFmoenEuRy4
	V93l70iNC332b0feDV03QnwzwXgfjm6Ju30ZSuoCJjNETkTOzLtJx31FHSc0fm8EDYUubQt3mp+
	pvKbF
X-Gm-Gg: AZFdTZf5AYq26T6ZlvTrDAZKvbJL8h09zcIosRnq5gMchBFjBCycfYy3dxBfEzoLzyH
	zZ9pZXJgvk1xzeuKdbK3nXdyb7UpZ6Gp435SeOswnx6D1F16e/UbK65/3nQaOFQPvSt/p/XLuH2
	FLjiPQ+99yT8uN+f72CljhGClSU8kUYog8RindNB9ud8lg+wVPJjt/ujVBP/ox690Ya2fohZdUO
	rWlqaJ03ffIVqrR/ycMIvFLZxT+UvrX/zuuXku9ODdQvMmLkKl0PsHitwU7K6BrwYl7phk0R6OO
	nAlwmPWjRRDYdujUn33extvQsuJVcIfksf4XAg2Qtgb9sKGMSGJopsoRo1BxY7KFxiR5QQHN5K7
	lW9HlAe6DsFKNdiOsH8/OBNM5CUFuMi23u0rq3gb+/RjXBq49R8KdQXSmYHV9ZlUkWIlZBspXR5
	6PbIeorJCBznPtM3OEZHzUTUN6Djw/ervufb8Pv1e6f/ANDooeoQFIqAgGI/xg+clW0lx6owAg5
	DX5eETcxTJjJdOxbGKEiNeqdx4VdaDmIPmdSUizes2pcuWAOFi+qtYNzFUXRSKlQlFvrNNKqKnV
	+FSr75pzaCXdq0ob4Ywe1VYDDSXSYXanzk65U4IxZVt/VCnN2WZ+ebwi/O7AFsvApt04XS78WZm
	16HHeNVo5wD9P5nFszvSjJuSF9rOiynpLkaM=
X-Received: by 2002:a17:903:1663:b0:2f3:fec6:6f04 with SMTP id d9443c01a7336-2f7722fea6fmr185030555ad.27.1798490134828;
        Mon, 28 Dec 2026 12:35:34 -0800 (PST)
Return-Path: <tim.orling@konsulko.com>
Received: from localhost ([2606:c800:6024:2000:8aa:ec1c:f08:6f97])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f752673088sm157695205ad.8.2026.12.28.12.35.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 12:35:34 -0800 (PST)
From: Tim Orling <tim.orling@konsulko.com>
To: openembedded-core@lists.openembedded.org
Cc: Tim Orling <tim.orling@konsulko.com>
Subject: [PATCH] python3-imagesize: upgrade 2.0.1 -> 2.0.2
Date: Mon, 28 Dec 2026 12:35:19 -0800
Message-ID: <20261228203518.3404430-2-tim.orling@konsulko.com>
X-Mailer: git-send-email 2.47.3
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 28 Dec 2026 20:35:39 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253766
Content-Type: text/plain; charset="utf-8"

Bug fix release:
* HEIF/AVIF: fix the irot to EXIF orientation mapping (90 and 270
  degrees were swapped)
* JPEG: treat JFIF unit 0 with 1:1 density as an aspect ratio, not as
  a 1 dpi resolution
* GIF: read width and height as unsigned, so sizes over 32767 are
  correct

Changes:
https://github.com/shibukawa/imagesize_py/compare/2.0.1...2.0.2

Drop redundant SECTION = "devel/python" already set by pypi.

Tested with the upstream unittest suite on python3-native.

AI-Generated: Uses Claude Code (Claude Opus 5.5)
Signed-off-by: Tim Orling <tim.orling@konsulko.com>
---
 .../{python3-imagesize_2.0.1.bb => python3-imagesize_2.0.2.bb} | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)
 rename meta/recipes-devtools/python/{python3-imagesize_2.0.1.bb => python3-imagesize_2.0.2.bb} (74%)

diff --git a/meta/recipes-devtools/python/python3-imagesize_2.0.1.bb b/meta/recipes-devtools/python/python3-imagesize_2.0.2.bb
similarity index 74%
rename from meta/recipes-devtools/python/python3-imagesize_2.0.1.bb
rename to meta/recipes-devtools/python/python3-imagesize_2.0.2.bb
index f9c3581255..b3d0dd73c2 100644
--- a/meta/recipes-devtools/python/python3-imagesize_2.0.1.bb
+++ b/meta/recipes-devtools/python/python3-imagesize_2.0.2.bb
@@ -1,10 +1,9 @@
 SUMMARY = "Parses image files' header and return image size."
 HOMEPAGE = "https://github.com/shibukawa/imagesize_py"
-SECTION = "devel/python"
 LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://LICENSE.rst;md5=0c128f0f7e8a02e1b83884c0b5a41cda"
 
-SRC_URI[sha256sum] = "b2ba6a4dea487a7ebcd53248d3476aca449d30db12a2dde5e0c5ca9624fd77e5"
+SRC_URI[sha256sum] = "04bb6059acb22cbc4bc4bd6f292bd8ade46cd9fa0aa26095eb94e21611d38196"
 
 inherit pypi python_setuptools_build_meta
 
-- 
2.47.3

