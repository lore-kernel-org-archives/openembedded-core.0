Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.8361.1796855559396448843
 for <openembedded-core@lists.openembedded.org>;
 Wed, 09 Dec 2026 14:32:40 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=d4hjQlfe;
 spf=pass (domain: smile.fr, ip: 209.85.128.51, mailfrom: yoann.congal@smile.fr)
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so12506405e9.1
        for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 14:32:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1796855558; x=1797460358; darn=lists.openembedded.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=i7bRMB/6jEvpfzj0qx0b1Iba0b7/N0AW7x9kjqCGqzc=;
        b=d4hjQlfexd7NKAKJFig0XHPWl6oHPEdw/wXS1WbBoLTl7WAUEOkWtVRqbejnjdJIsU
         wIxVw3iB+AtQgnBJKoA28Q1PUSiDtZeQtBwdRE7M2RVyYHqRJ7WYwmOT5ggMqqHdfP75
         S/KnQBUmO4yfKninpBYDope/PTYvYWdYD6Hzzjv7Y1WZoWUOmSG4P0ZpURXSRXnssX5a
         30NoCstUnzUiJkkDDQvv78tRCbYVfrKpLLGaIwYXdMkpxUjB7BVoFOdcifNDg8Dc/8NU
         UZxa9oLkyj1RFE/59GWfaUoatdvqHJAYfp7qQMkGoBukylAp9Hams9wx2zdM2jCzsjje
         Q6NA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796855558; x=1797460358;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=i7bRMB/6jEvpfzj0qx0b1Iba0b7/N0AW7x9kjqCGqzc=;
        b=JQJlN17Y6uLzxtz6NtG2yhsj9GxRdrqDTxYzogze98VYU2SaLhaHOiTeTZJXVGT0B2
         R2EVoMIgCrR+cjaxmE2cfBTenuU2D7qYceB3EvI88kMP0sZ6z1FZwTq3Txd19/joeC3i
         XLL3VOAIZX4/ZwB5A0zG7KEM3T8luF9gG7oyjJ7ZWPwstvhc1rS8izEVKg8Z2FzS+Z5i
         R2mRUFJKE9RzPZlKvAUlHPIjLkraZUxt+sk3URV2QpJyb7s2qWSwND5iW0WOYU+ie0R6
         5pkQUg6mtuqfINmGDlqqvKS4heFL2nwI73B/yuiLqN51hkZRPWeqdY8NIq5GHEirJOQ8
         U88w==
X-Gm-Message-State: APuU4Z8KySZLUVmmDGBUvjLX0hgFJw2E9/kMU9j1jQ5bPknUQjbV2rvX
	SkGxc9O61mf84RNxasGbOq3DVjAlWP35CgYm2k3oYf4ttUwHCnpEkWO2j2y0Pzo+GUA+3kSJmTH
	+fszdm64=
X-Gm-Gg: AZFdTZcKPlNMRplEM795nWCMcfeK8jrcmehThWit4GxHD082MWFEun2ebG/nWJJtunz
	QJV1WUE45BkiZa4d0FlmrkKLsLQY/HR2329n9kYQ+42SCZYtDfiSo0uIUvwptEBPqycvUms9FMN
	jL/fi5RnEQd4JsYcaAbO4KR2phutPVREv1Zj+cGDcTPfqG65wfcwr2qenzSWPVBeYfgR3/CrWD0
	v1JB1TEhQOJHECbUpQLgYaHOv/izbinGUsW9oa31VT+Ya0QOD3Nn4T3B6Loq57Q2B01wBVFX6MS
	uQ3jm5XoyF8cYw1cYzOOP2inXE5H2tpJRC1di2S/0P0JNNW1mrXFi8i3sr6y4qabAV0MeoRvobJ
	DHxEk2JlMRg1dYnHoQReqKoJpf1eDSd1L3YFogsJdXzXmyDmLkPfSFATMG0oQV2Cx1N4rM6LFx/
	QjyjtkVX0FSifUupoQAm4T8HFwGukj+bUeAuKW7OLnSzO/8i7nTReUwmDX5cPgGEWvKlBtH8CF2
	+1JvDyBRTg5A+RaJ9wnfT9Breq6RnbSfn+pElZJItl9VJ1Cwk3tMq5oBihvc8cWOXissHXJ1jqa
	2JNwugIpDvw2RlyQZKJX7hdHc70lUJd+CukNwEaHnbl9+N+GlSg76wHqKLjpyqzLGLXeHxptBSQ
	59p/CqbO8kK4uIKUvAZ52yAXc7HbzA9B1/MwRWH6/8PF43RPN2g==
X-Received: by 2002:a05:600c:3b07:b0:4bb:a5e1:720a with SMTP id 5b1f17b1804b1-4bc0ed1901emr79369075e9.15.1796855557962;
        Wed, 09 Dec 2026 14:32:37 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from FRSMI25-LASER.home (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1a981011sm6222315e9.1.2026.12.09.14.32.37
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 14:32:37 -0800 (PST)
From: Yoann Congal <yoann.congal@smile.fr>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][blacksail 01/76] python3-sphinx: update 9.1.0 -> 9.1.1
Date: Wed,  9 Dec 2026 23:31:02 +0100
Message-ID: <db4ce8a3d66833b39975b1d054a2ac09911a9d53.1796836614.git.yoann.congal@smile.fr>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1796836614.git.yoann.congal@smile.fr>
References: <cover.1796836614.git.yoann.congal@smile.fr>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 22:32:44 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252406
Content-Type: text/plain; charset="utf-8"

From: Antonin Godard <antonin.godard@bootlin.com>

Changelog:

- LaTeX: PDF build crash since LaTeX June 2026 release if tables are
  styled with 'colorrows' (which is the default). Patch by Jean-François
  B.
- Fix JavaScript search for languages whose stemmer class name does not
  match the language name, such as Chinese (which reuses the English
  stemmer) and Dutch (which uses the Dutch Porter stemmer). Patch by
  Hugo van Kemenade.
- Fixed support for Python 3.16 alpha 0 (changes in the enum module).
  Patch by Adam Turner.

Tested a buildtools-docs-tarball and an HTML documentation build with it
with no issues.

License-Update: only a year change from 2025 to 2026
Signed-off-by: Antonin Godard <antonin.godard@bootlin.com>
Signed-off-by: Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
(cherry picked from commit e20006a3eab7204427561cb9a5c6cb126ec0989f)
Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
Signed-off-by: Fabien Thomas <fabien.thomas@smile.fr>
Signed-off-by: Yoann Congal <yoann.congal@smile.fr>
---
 .../{python3-sphinx_9.1.0.bb => python3-sphinx_9.1.1.bb}      | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)
 rename meta/recipes-devtools/python/{python3-sphinx_9.1.0.bb => python3-sphinx_9.1.1.bb} (85%)

diff --git a/meta/recipes-devtools/python/python3-sphinx_9.1.0.bb b/meta/recipes-devtools/python/python3-sphinx_9.1.1.bb
similarity index 85%
rename from meta/recipes-devtools/python/python3-sphinx_9.1.0.bb
rename to meta/recipes-devtools/python/python3-sphinx_9.1.1.bb
index 44ed739fc9f..36aed3a1552 100644
--- a/meta/recipes-devtools/python/python3-sphinx_9.1.0.bb
+++ b/meta/recipes-devtools/python/python3-sphinx_9.1.1.bb
@@ -2,9 +2,9 @@ SUMMARY = "Python documentation generator"
 HOMEPAGE = "http://sphinx-doc.org/"
 SECTION = "devel/python"
 LICENSE = "BSD-2-Clause AND MIT"
-LIC_FILES_CHKSUM = "file://LICENSE.rst;md5=e30c37a2b7fb0afa3adc0d72b85e8b04"
+LIC_FILES_CHKSUM = "file://LICENSE.rst;md5=00d5910f77dc7db0f754b71c3c11317b"
 
-SRC_URI[sha256sum] = "7741722357dd75f8190766926071fed3bdc211c74dd2d7d4df5404da95930ddb"
+SRC_URI[sha256sum] = "48b627f02908f22c601b3ba9c7b17265b4f315dd05c8bc64cd4da41183f44fbc"
 
 SRC_URI += "file://0001-Revert-singlehtml-deprecate-the-fix_refuris-helper-f.patch"
 
