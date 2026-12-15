Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.1517.1797377986350487828
 for <openembedded-core@lists.openembedded.org>;
 Tue, 15 Dec 2026 15:39:46 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=Wp8lt4aN;
 spf=pass (domain: smile.fr, ip: 209.85.128.43, mailfrom: yoann.congal@smile.fr)
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bbcb9bccf6so14548075e9.1
        for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 15:39:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1797377985; x=1797982785; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=DDOIqo6z+hCLoxPE8MHiIQPsAeye6FUGBtZPFTBxvow=;
        b=Wp8lt4aNtk6PxH0VuKW14M98XLIBL1SOAen9FVBXvxcpTap3YU7Z3S01FnH/5VIGNj
         5WY2oJESSANIDKkRR0MtolXQQkOslCwXu9+UR+3zVQJbRig+myGOLvk6vgTTG80eBuNc
         G/TXZ07Hp+Iaex4di7OcfRNVsoxYVAO+t0e/riwbaIfWN42jpIqVI21Z2LkvlyKaJcb5
         wgwIKymlaX0+QNC6mlTivi5cSsnbawKcUuQDlZhu4ozoEtEahLslqevHCPWMj8/Kbkfi
         9YtKlhlyeCBZRZyZI8k/xnyy1cp+HzIHdKiH3VylEMuPhEZUD+E+lH/o+ANDdAzjUTjL
         BmoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797377985; x=1797982785;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=DDOIqo6z+hCLoxPE8MHiIQPsAeye6FUGBtZPFTBxvow=;
        b=RG1FjU0QKvD1Icw6vt/F62oIh62qJPm0pcceXEIgtKuOyfNGUUSa/OMDzqQyMjuV2S
         byaisija6jsbgQb+LKG6XnCuZXlfuewXU8T0IALEtdEpQfjtJHG8Y67i1u+4HWzjraxB
         /PR0yCGJNf0ReBm4CgVEAfm5DaQdRF8t2H5PLDS6OLy1F5G6EC+DRZpjKKhepMEkkJbR
         wvFWcPC1hev08RXybLYmSXSyvt4ovgHNRhC3tYJl44OcR8KVUohilnR97SWHURcSL/xf
         5jv5BKvnWB/ZF/0/YMk9wZwRStn3ksOqSWu2ogzLH1Gz80yIzjV/o1hfk/DrUmYXw073
         CZJw==
X-Gm-Message-State: AB4q+uF086xHbtdx8THD/7SUGZMHb/Vo+Jxy1OTVURDXzQyn8hP5C7R+
	I9iNsgiWpsWHfjAYYBZPVgdTLbLK1F5NNG+8N5t3oOPAncF3dD7FxB+H+baDcfJ9IODPOk3Polr
	8xoh8ArA=
X-Gm-Gg: AZFdTZd1LcG5VaGbjz+A7N0TJCd5zS3ltC0VHv/terYYQ42oJx0pp43zHEZmwzaTk0E
	T1WZZPw5UD2sqZgNwLm9xPJ8HFilIGMPFHaQT3251Aag1wHhZ9yFtGXThyZphVvSCPcVqCfvB0S
	CD2hoSH/7BH87OZmTDqjGN5zWLT5kTFBN3t2D/sg2ttnqTkygIYvfHec86w45XZyBpB7SU5ItCY
	LwUxvniFpoY3MnPLc3yC8YBOsjM18oM3x/FVOn1lzlEkxoRdcA7VCL5N0pFJXlDrar5ns80mKJt
	/7TRIojQC7TKA3urUHQmnlykwyb9uZRq1be72dbZsImWfnsR0aYEwK46DuwcgBFZ/0BxyK9o/Vb
	tnFXTJWsoin5TEB9viKwY63HITfhkXijVaLg3gwH8WqVZCZUHgEEXedCFG2bJAD3YcX+LJhafHy
	ERYX6VjIjo5f/bt9w53pLU1SCgZZVr1jF+Ps0rUyX3hC1vXmeRoHxnt/Oxsy+7w/xtdbvdcj82v
	qWMshb+8FY+ZQtpol04p66jZuNzxL2/K53vX8UgX0zLYDcf2wpukf+SVDX7rwvh8uMypAVZKLAe
	d23gqIclx00TNzauntsOzFhix86KK6qZuOhOzy5LrO3RA5EmpW0ylEWTL7CS3OfWGuP25iQTdKm
	E1hBt4i1RDG1oUAFdAZjdf77fJNgpwXH1ufKi8FNDU4E7IernKA==
X-Received: by 2002:a05:600c:3e14:b0:4bc:1d2d:840a with SMTP id 5b1f17b1804b1-4bd93a094c6mr9580915e9.5.1797377984868;
        Tue, 15 Dec 2026 15:39:44 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from FRSMI25-LASER.home (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5ccbf3b0sm1571071f8f.58.2026.12.15.15.39.44
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:39:44 -0800 (PST)
From: Yoann Congal <yoann.congal@smile.fr>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][wrynose 18/78] python3-lxml: Fix CVE-2026-49825
Date: Wed, 16 Dec 2026 00:38:13 +0100
Message-ID: <dc1eebab958cfd660b3981c1c6aaa92b50ab5b10.1797373627.git.yoann.congal@smile.fr>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1797373627.git.yoann.congal@smile.fr>
References: <cover.1797373627.git.yoann.congal@smile.fr>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 23:39:51 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252975
Content-Type: text/plain; charset="utf-8"

From: Ashishkumar Parmar <asparmar@cisco.com>

This patch applies the upstream fix referenced in [2], using the commit
shown in [1].

[1] https://github.com/lxml/lxml/commit/5927a6d5e851845140975d99b65461e255caaab0
[2] https://nvd.nist.gov/vuln/detail/CVE-2026-49825

Signed-off-by: Ashishkumar Parmar <asparmar@cisco.com>
Signed-off-by: Bastien Jauny <bastien.jauny@smile.fr>
Signed-off-by: Yoann Congal <yoann.congal@smile.fr>
---
 .../python/python3-lxml/CVE-2026-49825.patch  | 42 +++++++++++++++++++
 .../python/python3-lxml_6.0.2.bb              |  3 +-
 2 files changed, 44 insertions(+), 1 deletion(-)
 create mode 100644 meta/recipes-devtools/python/python3-lxml/CVE-2026-49825.patch

diff --git a/meta/recipes-devtools/python/python3-lxml/CVE-2026-49825.patch b/meta/recipes-devtools/python/python3-lxml/CVE-2026-49825.patch
new file mode 100644
index 00000000000..90652b02165
--- /dev/null
+++ b/meta/recipes-devtools/python/python3-lxml/CVE-2026-49825.patch
@@ -0,0 +1,42 @@
+From 7344b7424424b838ff177ba1ae87fb124f9dc140 Mon Sep 17 00:00:00 2001
+From: Stefan Behnel <stefan_ml@behnel.de>
+Date: Sun, 17 May 2026 21:42:51 +0200
+Subject: [PATCH] Add missing "xlink:href" to the known HTML link attributes.
+ Closes
+ https://github.com/fedora-python/lxml_html_clean/security/advisories/GHSA-4jhm-jv67-739f
+
+CVE: CVE-2026-49825
+Upstream-Status: Backport [https://github.com/lxml/lxml/commit/5927a6d5e851845140975d99b65461e255caaab0]
+
+Signed-off-by: Ashishkumar Parmar <asparmar@cisco.com>
+---
+ src/lxml/html/defs.py | 6 ++++--
+ 1 file changed, 4 insertions(+), 2 deletions(-)
+
+diff --git a/src/lxml/html/defs.py b/src/lxml/html/defs.py
+index b70b443..b1cefc7 100644
+--- a/src/lxml/html/defs.py
++++ b/src/lxml/html/defs.py
+@@ -24,7 +24,9 @@ link_attrs = frozenset([
+     # Not standard:
+     'dynsrc', 'lowsrc',
+     # HTML5 formaction
+-    'formaction'
++    'formaction',
++    # XLink as used by HTML5 (including embedded SVG/MathML)
++    'xlink:href',
+     ])
+ 
+ # Not in the HTML 4 spec:
+@@ -117,7 +119,7 @@ font_style_tags = frozenset([
+ frame_tags = frozenset([
+     'frameset', 'frame', 'noframes',
+     ])
+-    
++
+ html5_tags = frozenset([
+     'article', 'aside', 'audio', 'canvas', 'command', 'datalist',
+     'details', 'embed', 'figcaption', 'figure', 'footer', 'header',
+-- 
+2.35.6
+
diff --git a/meta/recipes-devtools/python/python3-lxml_6.0.2.bb b/meta/recipes-devtools/python/python3-lxml_6.0.2.bb
index 75894460ec5..863c187e1e5 100644
--- a/meta/recipes-devtools/python/python3-lxml_6.0.2.bb
+++ b/meta/recipes-devtools/python/python3-lxml_6.0.2.bb
@@ -21,7 +21,8 @@ DEPENDS += "libxml2 libxslt"
 SRC_URI[sha256sum] = "cd79f3367bd74b317dda655dc8fcfa304d9eb6e4fb06b7168c5cf27f96e0cd62"
 
 SRC_URI += "${PYPI_SRC_URI} \
-            file://CVE-2026-41066.patch"
+            file://CVE-2026-41066.patch \
+            file://CVE-2026-49825.patch"
 
 inherit pkgconfig pypi setuptools3
 
