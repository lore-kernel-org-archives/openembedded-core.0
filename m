Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.8382.1796855571288989738
 for <openembedded-core@lists.openembedded.org>;
 Wed, 09 Dec 2026 14:32:51 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=U2G9xQ2N;
 spf=pass (domain: smile.fr, ip: 209.85.128.48, mailfrom: yoann.congal@smile.fr)
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bb5b8ef642so14004705e9.1
        for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 14:32:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1796855570; x=1797460370; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=hj1Xc0LXYy0OQU+gY1PMmj/RmnVv2EH8PhVG+VRuu1g=;
        b=U2G9xQ2NCPIcFF+20mTwwqUXOe/mJHPx76lV9Z5nlzfh6fMGuS3KfGp5EIR1hDgJzH
         mmZQtS8VW4xonLruWYNT8FMRGLvHFFaJhnkH51DU5p4lPSWHkaNtfx4FRpzm9Pr4e0rK
         1U9lnkhhlm/9+WqsGvyPpehcI66fgTB4k3jgYSyMZ17AgzdPeEhJXuMFLete4fMiHc2y
         f7rtWUjYJ649lwVOy1PstX0LW/Pv5swA+eXoBUrdlR8tQEeq2CPcJJGl786hZNR/tJjl
         uKZdxPdSsrxOi5Cf1QochesX25bVH/qm1W4LZjWgUh7syw4/gAaGmMgQIui37ONuouWb
         58QA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796855570; x=1797460370;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=hj1Xc0LXYy0OQU+gY1PMmj/RmnVv2EH8PhVG+VRuu1g=;
        b=wxRkpwygCSNLHRDM28eJn9o0R3pqZsdnzlX+Ck6Jlft++TasodIYcqo1VDFG3I1TYd
         1qMc3L5HLc169/9THgqqWPWrJG4nMUv6fiKrJ7eBSsWa+rfU/oV36hRFjHyKHvq5UOWK
         aTat707ipBA79aVozQWl+zjn0DuKdqBnIgX4cnbh7/9aHN+XKfAlOQazU7U7gRn+YJYV
         m8ePsDcDNYWtjr0Jb2j5EqxYcMjGEYX/2p/N2f3TKERTrtEZl5wcrEvHtEoDQs8Pt365
         qoNArntLvmLX8UJCDXriyiXGuobxum/FswdhBAYPOCPINqNm13PuM/J6TElrLfwmgYAM
         Whcg==
X-Gm-Message-State: APuU4Z/56z5/10hj+Xh531ZTzckEI8a7PX035Kj07riyBvoU2DnWDZwl
	soyrLY0752rWWv5kZqy2LzIEzOYhJj9ihYNoHHH+1b+2g13JAAXYZu+fsTb0RPo2XyACT5WhnmQ
	VLc3Vs3c=
X-Gm-Gg: AZFdTZdZWE59Rdm0tjqWM7FDDw27y3de6jphD6zNfEPsZnpLtCrVtwmq8TmAxv2lGxi
	eLb+cm4ay8hF5HbRHRhatJIBYxZSDyRPo5PansJSPFMdqwQEDdP0YhKAjoVfKd8QdyelR4AcKSr
	wHQfwrik716soU3RenvyjXUGqj3IXik37jUpkA5kUHV+I7VWpn7lTVLNnPLTDthfyySJis49OhL
	viYVPLE6ijFP+sR5u9TVbJdp6+CBh4dUuORRuEU6DNdLLEsvo/xB5T4Zj6Lpc9G/qL+IrPBm8/z
	3LiEk98/4eAzqPvZC/2FUQitEtyax66r7QqslCNXZ3zZ1mMxpCBLkYlpMT9qXXJxfNEzOh6oBWN
	z7HqZb2djGJ91tcalng6vmI2O0u4URP4zi/l/nW9eU4gLaIUWsHis3bYlQE4D9X75qc0SLnYzlm
	/HVmNbWBUf8sFbtcSnNNz8yWfihrDxsocKb1q8Y3EzMI6HHSYVgJCFLECmzXfK/7wz2NijwJ6MX
	jK3JpLKVP3rujJ0St0B+OghmoJzhSkwaM118vJIq8lTz3Kqz2dN2qgNfgh8ylLptUhFCaPPqluC
	JDB5gOchl4iCCHbsNnrFzpNO2SefKLaHcrOfE1NUWh9DdXeX53NyLtYNMyb0wGKCVxjRGm5iRCc
	4XY7QWXFPJkTP/z8GT1RJ3L1L2rUs
X-Received: by 2002:a05:600c:524f:b0:4bb:a5f1:fb56 with SMTP id 5b1f17b1804b1-4bc0ed53394mr77254655e9.26.1796855569818;
        Wed, 09 Dec 2026 14:32:49 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from FRSMI25-LASER.home (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1a981011sm6222315e9.1.2026.12.09.14.32.49
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 14:32:49 -0800 (PST)
From: Yoann Congal <yoann.congal@smile.fr>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][blacksail 23/76] zlib: patch CVE-2026-85091
Date: Wed,  9 Dec 2026 23:31:24 +0100
Message-ID: <9c45cf3041ce747ec9b84b97f9dce2021bdefe75.1796836614.git.yoann.congal@smile.fr>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1796836614.git.yoann.congal@smile.fr>
References: <cover.1796836614.git.yoann.congal@smile.fr>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 22:32:58 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252429
Content-Type: text/plain; charset="utf-8"

From: Peter Marko <peter.marko@siemens.com>

Pick path per [1].

[1] https://security-tracker.debian.org/tracker/CVE-2026-85091

Signed-off-by: Peter Marko <peter.marko@siemens.com>
Signed-off-by: Fabien Thomas <fabien.thomas@smile.fr>
Signed-off-by: Yoann Congal <yoann.congal@smile.fr>
---
 .../zlib/zlib/CVE-2026-85091.patch            | 31 +++++++++++++++++++
 meta/recipes-core/zlib/zlib_1.3.2.bb          |  1 +
 2 files changed, 32 insertions(+)
 create mode 100644 meta/recipes-core/zlib/zlib/CVE-2026-85091.patch

diff --git a/meta/recipes-core/zlib/zlib/CVE-2026-85091.patch b/meta/recipes-core/zlib/zlib/CVE-2026-85091.patch
new file mode 100644
index 00000000000..b39aa057331
--- /dev/null
+++ b/meta/recipes-core/zlib/zlib/CVE-2026-85091.patch
@@ -0,0 +1,31 @@
+From df84af25dc1942490e1d1c899a07619152a46148 Mon Sep 17 00:00:00 2001
+From: Mark Adler <git@madler.net>
+Date: Wed, 16 Sep 2026 16:26:14 -0700
+Subject: [PATCH] Fix buffer overflow bug in non-blocking gzwrite.
+
+This addresses CVE-2026-85091.
+
+CVE: CVE-2026-85091
+Upstream-Status: Backport [https://github.com/madler/zlib/commit/df84af25dc1942490e1d1c899a07619152a46148]
+Signed-off-by: Peter Marko <peter.marko@siemens.com>
+---
+ gzwrite.c | 5 ++++-
+ 1 file changed, 4 insertions(+), 1 deletion(-)
+
+diff --git a/gzwrite.c b/gzwrite.c
+index b217b85..5123292 100644
+--- a/gzwrite.c
++++ b/gzwrite.c
+@@ -242,8 +242,11 @@ local z_size_t gz_write(gz_statep state, voidpc buf, z_size_t len) {
+             n -= state->strm.avail_in;
+             state->x.pos += n;
+             len -= n;
+-            if (ret == -1)
++            if (ret == -1) {
++                state->strm.avail_in = 0;
++                state->strm.next_in = state->in;
+                 return state->again ? put - len : 0;
++            }
+         } while (len);
+     }
+ 
diff --git a/meta/recipes-core/zlib/zlib_1.3.2.bb b/meta/recipes-core/zlib/zlib_1.3.2.bb
index 8a23d98cd3e..c6619f81ccb 100644
--- a/meta/recipes-core/zlib/zlib_1.3.2.bb
+++ b/meta/recipes-core/zlib/zlib_1.3.2.bb
@@ -9,6 +9,7 @@ LIC_FILES_CHKSUM = "file://zlib.h;beginline=6;endline=23;md5=5377232268e952e9ef6
 # The source tarball needs to be .gz as only the .gz ends up in fossils/
 SRC_URI = "https://zlib.net/${BP}.tar.gz \
            file://run-ptest \
+           file://CVE-2026-85091.patch \
            "
 UPSTREAM_CHECK_URI = "http://zlib.net/"
 
