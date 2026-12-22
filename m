Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.63133.1797898961590191406
 for <openembedded-core@lists.openembedded.org>;
 Mon, 21 Dec 2026 16:22:41 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=X/r5y+vL;
 spf=pass (domain: smile.fr, ip: 209.85.128.49, mailfrom: yoann.congal@smile.fr)
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bd8154f27bso1997915e9.0
        for <openembedded-core@lists.openembedded.org>; Mon, 21 Dec 2026 16:22:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1797898960; x=1798503760; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=8sUJlNq5VHlqoABHc2VyRbgqnslYoeNlzH2yfCVAJ04=;
        b=X/r5y+vLOn6CzzzfS8gAwAfQLorx9kz/pDAcJeCQGJPz2wrDcHyeQwt7yVxVgqk90i
         66EC1S9Eq9Xp9ZIRDt+SLLoLZMl1c8tLkLymOJ2Mr/RoxC6e5LltuldIUv6Un72PU2/6
         k+ATKijNMBevHq5Uny/9jhIxENLXyJn/Q8RoPo+Zwu8IOt6HTGWSbt5PrAT3IPf7Jiyc
         bIW2Jt9rWibY3KS0DKNSg3DdrmIdyUZl5ws9GsHyM0gigWs8K3+zT6oW8SFoHspqolHF
         luvjWO2Cx0/jV4+rKdIoMDgdeZ7POAwoidnFkNuAPxD+Ral8xbgXCLWpYBhpxRndMJaK
         aRLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797898960; x=1798503760;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=8sUJlNq5VHlqoABHc2VyRbgqnslYoeNlzH2yfCVAJ04=;
        b=uGyx/JmOXS7+nesZxQP6i/LQ6iL0D1rD7dDoU1o1aJpSPnhcqhdoBrpYzTHYfVhwJQ
         HclAK45OhoojsGVaR2ReUTN55DGYcUfpT71L/HP3lsGjI02dSM9KcI6QrBBzsMuVtI05
         Z6UscAfRUlPw1FI1j27cTOg0ff4/nuWivyWZXYXbG7Pfm/+c5aHwv7MorcA4ULm1cgiY
         hn6lzR11PK842/b+ZNETYKaQnupldZl6iie8MTogRX/eL5ylwbZxK4k2aWmmRijpNtqW
         Vb/PJO3MdwIE1Qie6S8Hh6KYiRhV+y/J7mmY/gnNKcJBll+ZxFMOdJ6l5Yu8iKStyUdL
         13cA==
X-Gm-Message-State: AB4q+uHDgLLPuNLc6SUT3QWMKHTOWWSLi2awcwLQvsYe5OMFXSVofDPV
	/YKSZsx9ZA4tQMJPqIovdOmJ0FQ1ZHCMKM9vs4+GYdVfhmq64JwJUHq0mGQZrZYcIwVPXJL+3ek
	ouACR2Xg=
X-Gm-Gg: AZFdTZeg5KMX5SU518mrbnv7At+K7IPaUS5WuB5P8M8UV/jVnhrKAKgy5r2v460B/3t
	i4Y3H52mahycFm6S96Yw2jy2Grz3amFOHkeazR46AyTRKdtkugnkUlxVUXH8GFC/GU52XEZpvAY
	LzcZrwyuT6aBD7mZbJguv5s7LOG692X8AXEZcDP/WVrm9JoK8GMhdLk8uZk/H/2l8iGnkKuegLx
	gc/X0fAMrBQ7J/F+81gepJa6NDTkp38wW2TJ1VKkW1n8ET9V3oOBX1G2EnORH8rGo93lMbe/05U
	ryYBVlBkinfjbp0x7XuYmdkhU1ONfbbjfLfdtLNKh2lbgy0x2Q6Br5z2UQMYqPJwxMQdAvqXjY3
	KSfdn8Rfrq0F08UhEepppQepqN3QUwWGD0bNV8tqJr0U8feIE0P8ABTJVR8NKv2Fxc741oy2e4+
	ESKmEhirQXupBQ5l82oPfXjYn3VpQtfTu3iGPdrAEDeqt7AbseA7+5RvGASeI45wTMHvkF+1B3r
	EZxHuG8X/xwHIX1ww4HIf4+vwvcTaK6gQzeuoOnBFvGq1JhSCJLEjeY/0h6ZT9neXst1Qn6+2NP
	nLcP9YThZOWfnkw41TyBKJpsR2vc1I3pbbDWqbtq2wj+roj4oc8OXbiax5fY6hv7RM96TTnqRww
	+AOFzFBMUWmL1hjKuUSQQaz8ocO6m4zQ1IgcekrtE8LpC4+2QJw==
X-Received: by 2002:a05:600c:4f50:b0:4bd:93ff:caad with SMTP id 5b1f17b1804b1-4bdcf8f01b0mr5428255e9.33.1797898960115;
        Mon, 21 Dec 2026 16:22:40 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from FRSMI25-LASER.home (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda46c0163sm196721285e9.3.2026.12.21.16.22.39
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 16:22:39 -0800 (PST)
From: Yoann Congal <yoann.congal@smile.fr>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][blacksail 26/34] libsndfile1: mark CVE-2022-33064 as disputed
Date: Tue, 22 Dec 2026 01:21:58 +0100
Message-ID: <9e26eba95b5ebfeba4bd1716d4dfc20b59fe6525.1797898656.git.yoann.congal@smile.fr>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1797898656.git.yoann.congal@smile.fr>
References: <cover.1797898656.git.yoann.congal@smile.fr>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 22 Dec 2026 00:22:45 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253531
Content-Type: text/plain; charset="utf-8"

From: Paul Barker <paul@pbarker.dev>

CVE-2022-33064 is a UBSan array-bounds report filed as issue #832
upstream [1]. The discussion there clearly shows that it's an invalid
report. Upstream closed that issue with PR #1168 [2], which we have
anyway as CVE-2026-109828-01.patch, but that just silences the false
UBSan report.

[1]: https://github.com/libsndfile/libsndfile/issues/832
[2]: https://github.com/libsndfile/libsndfile/pull/1168

AI-Generated: Claude Code (Claude Opus 5.5)
Signed-off-by: Paul Barker <paul@pbarker.dev>
Signed-off-by: Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
(cherry picked from commit 8dc2b2ab42666c07bd25d375371aa48a1818f3d5)
Signed-off-by: Yoann Congal <yoann.congal@smile.fr>
---
 meta/recipes-multimedia/libsndfile/libsndfile1_1.2.2.bb | 1 +
 1 file changed, 1 insertion(+)

diff --git a/meta/recipes-multimedia/libsndfile/libsndfile1_1.2.2.bb b/meta/recipes-multimedia/libsndfile/libsndfile1_1.2.2.bb
index 593a949c715..d90e4cc2f0b 100644
--- a/meta/recipes-multimedia/libsndfile/libsndfile1_1.2.2.bb
+++ b/meta/recipes-multimedia/libsndfile/libsndfile1_1.2.2.bb
@@ -40,6 +40,7 @@ SRC_URI[sha256sum] = "3799ca9924d3125038880367bf1468e53a1b7e3686a934f098b7e1d286
 LIC_FILES_CHKSUM = "file://COPYING;md5=e77fe93202736b47c07035910f47974a"
 
 CVE_PRODUCT = "libsndfile"
+CVE_STATUS[CVE-2022-33064] = "disputed: UBSan false positive, cue accesses stay within the psf_cues_alloc() allocation, see https://github.com/libsndfile/libsndfile/issues/832"
 
 S = "${UNPACKDIR}/libsndfile-${PV}"
 
