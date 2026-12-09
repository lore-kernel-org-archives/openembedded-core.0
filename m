Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.8412.1796855596128980805
 for <openembedded-core@lists.openembedded.org>;
 Wed, 09 Dec 2026 14:33:16 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=P4yGtRCl;
 spf=pass (domain: smile.fr, ip: 209.85.128.51, mailfrom: yoann.congal@smile.fr)
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4a214c5c4c0so11552225e9.3
        for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 14:33:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1796855595; x=1797460395; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=r/MINMccUM3iEFIC1RQboKY/4w3TO91ys2EF30FgnZ4=;
        b=P4yGtRClF9rxxUDuRw5ph2IdXKFJQSH6ZBNXOHkWSBn8NpkcFElSDeK8qrUvGlTEOD
         Nv3+KXsylQ/GC6MHvCCtt0fuWMoLU+E6pR24q8yzxQkbDhaPDTFuJFdppQg3KeFDNdNa
         16yBBdMOvwxg/6iyJ73n9cXTRTVmE9/DCJyjt4BNAilwaW3G46KAY6lRLYRIWg53nL/W
         TxvYcW7dl++aQ8HXI5BqmW77thWQVUVvy2WGi4ihiZDxUgGXdzYfM6yO8lqE5iqtGVGW
         oIoify3zQ0rFZ+P1FaNPOhRgtBlvbSZY2kidlzmMRbUWBh86ILzmrSPmsIp6rIZa8S2b
         Gsng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796855595; x=1797460395;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=r/MINMccUM3iEFIC1RQboKY/4w3TO91ys2EF30FgnZ4=;
        b=SBK11tooPmmMw76iSKnuk8r1TBfjp5n0Yfe4pCyKCqGvDFlx4hbHrkfcGkdS3PT/h4
         59zp0ZJJzNHdiMTynBXD6mBEUwih/R1ShRZK++6g+rq7W4ZNCYaikmUNgmpifR3TqG9X
         uzKLXl2SEGJeUamqVEDNnGShhrrFiXoor74NuseX+bgMc9YI4GGQu0DIbcxt+90+HS3B
         Z4RkpZnlt13ABHlzpWT/uQXBgX4+hHHfQO3O0Ug4vbK7ENG/bvqBvYhlDVUiSba4w3+R
         NTKa2YzacUk8fPVICIEZK2Avb2Nwsm3/Jb5hK2SEdMAfOQ0wdYvxfMlgJmwTbFdVUKcH
         mTXA==
X-Gm-Message-State: APuU4Z+3Z8jWqDQvLWz8PTNgZUxcE1Y7JTD2otAsKBYjqf2gwRZKnCFQ
	dx5DnncCxKMLRRgZHMzYnoeNqwwjo06DZJF8UON4a+6VX4gDo12wcL7qYdEyr6ac2EGzhvjhlmA
	zn5YCb+0=
X-Gm-Gg: AZFdTZdBi1C3PomPfbC+iJk46YJWdY3GZ50NYBDpEjLtmd5yukE6iJcqylGv/bShfCh
	SZnDPI1OFtKWCOxrVHwJ/xc3bledorAF+ulEMZ+d6yHUY2W/gcBBy/ZiXdvEy+NULKAQvpxh3+J
	SPVUv+7alYpGQjgy8N7GtsO2j5ssXGuspQbvZl2tnm1ezU4q8/8mD78SVuf9teAK55c9QCk4wjB
	1uqLLUqKhB3McLAY5+ZXyr5T2nGPUL7FTL0HEa+WCpUxfkBy4j6kS5gCzAQE4X7sPe7ne3Y2Jra
	kGvbOK3K1irsPvbgMdJnM1HK9Mkl6J61nJKP72Pyqaiu8wZuqTG+nov41mts1dmWqjxi+R7lmky
	Rlcnq8gG5YrhKYneUKMFR2LEIp+xHZClfoSLFLkHkqVJthTS/rdq+80BmR8pA3TSe7LWY70jR35
	QLQxFX5J4o+0xo1OxgYqiuAojc+me1p1lQYVZY775aDtKIpP/mzuAzYW860GzQIMotU8R3cKm/a
	yF9d5M2qqej4YelXMDDByXCUwt+TXjjD+QN6a4yyLIS4Wxc7tFLgl22SP6Ok+mfoFBZ8Vy/oflR
	nE12RkTOb7gJ79NWecTqGKrpKMmrp+rF3t7CAJSL8jPLQkRxZB0lrCN8aZgXl5s2Zbpt56BKyY6
	YglRMjKuWbFg8ETB6t8a92x/UnOQjww==
X-Received: by 2002:a05:600c:1986:b0:4bb:81b2:c801 with SMTP id 5b1f17b1804b1-4bc0ed26b08mr76726175e9.20.1796855594694;
        Wed, 09 Dec 2026 14:33:14 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from FRSMI25-LASER.home (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1a981011sm6222315e9.1.2026.12.09.14.33.14
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 14:33:14 -0800 (PST)
From: Yoann Congal <yoann.congal@smile.fr>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][blacksail 68/76] image-buildinfo.bbclass: add missing vardeps to buildinfo_target function
Date: Wed,  9 Dec 2026 23:32:09 +0100
Message-ID: <168fab54180d1bd9813c447f1ed36a7615794b61.1796836614.git.yoann.congal@smile.fr>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1796836614.git.yoann.congal@smile.fr>
References: <cover.1796836614.git.yoann.congal@smile.fr>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 22:33:25 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252474
Content-Type: text/plain; charset="utf-8"

From: Rasmus Villemoes <ravi@prevas.dk>

Bitbake does see that buildinfo_target depends on the value of
${IMAGE_BUILDINFO_VARS} itself. So adding an element to that list does
cause do_rootfs to run again.

But bitbake does not know that the value is a list of variable names
whose values are fetched, so changing one of the mentioned variables
does not guarantee that do_rootfs gets re-run.

Fix that by adding all the ${IMAGE_BUILDINFO_VARS} as [vardeps] for
buildinfo_target.

Signed-off-by: Rasmus Villemoes <ravi@prevas.dk>
Signed-off-by: Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
(cherry picked from commit 69543bcbcebef81e2797a0cf5662602876998ca4)
Signed-off-by: Yoann Congal <yoann.congal@smile.fr>
---
 meta/classes/image-buildinfo.bbclass | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/meta/classes/image-buildinfo.bbclass b/meta/classes/image-buildinfo.bbclass
index 01636dac65f..68389d43e0b 100644
--- a/meta/classes/image-buildinfo.bbclass
+++ b/meta/classes/image-buildinfo.bbclass
@@ -41,6 +41,8 @@ def buildinfo_target(d):
         vars = (d.getVar("IMAGE_BUILDINFO_VARS") or "")
         return image_buildinfo_outputvars(vars, d)
 
+buildinfo_target[vardeps] += "${IMAGE_BUILDINFO_VARS}"
+
 python buildinfo() {
     if not d.getVar('IMAGE_BUILDINFO_FILE'):
         return
