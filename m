Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.1508.1797377978962651806
 for <openembedded-core@lists.openembedded.org>;
 Tue, 15 Dec 2026 15:39:39 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=pvimR0hp;
 spf=pass (domain: smile.fr, ip: 209.85.221.54, mailfrom: yoann.congal@smile.fr)
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-48e09aa5264so883256f8f.2
        for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 15:39:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1797377977; x=1797982777; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=gDz8i0bOiurhnQ6NkBqZwk4oGUe9LY5HPH7UTi+8nx8=;
        b=pvimR0hp15lJ/1yxq1BTgDRvrfhaHtsHlUMvGQibXfkkdSqR8NWkCxtCFLTZ5FoYdn
         2WPAxj7RZy+PBBCsQ8fZJCjQsjXB/vO5TZZWVqnu8UXQtaRiX6bhQOqyKPxG1FtC6IDm
         URUOhbj1ONwOQnH/yZpU7dT9LgWsajvx5HUy5YI2NOdLjVm7rJfL9mw5Y7d39MdkbVir
         iILiHu7w6oXrxkSmVas58ZfOCQ9JFKQa9nVun7NyDiilWMnj+CG7gwCuLCury49TZNEW
         aQF5MCNtt+iwvyMFiY0K9rIyJykAj5sPyTkRVf+FcewssGZzmJ+AhHQ8v3I9pB1O8miD
         60hw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797377977; x=1797982777;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=gDz8i0bOiurhnQ6NkBqZwk4oGUe9LY5HPH7UTi+8nx8=;
        b=KmM378LB7zEV4JARzSEabbof/eo2msaA/5NJaO88UY9Z84EYIbVoAI0ruW2oFN7Hrd
         zy+ry6m5dzsbOLNJGKC4ZEHgOWt/e0BsGOEcQaO5lvaoCJv3kBK05qy8z5taYK2o4FWL
         2XBKlNM6Qn6Fa9FkYLTTWrUZ1fDwihllylHZgzq2Eea9Xaic29YsdLf/yo64/95kcFtB
         8KJtTTE1EuFwftJEn6JrKC0KFM2jFdQFMZTYfrCuDDN9hrEe+x9GQmPra0MQuFx5nv0+
         0/7Wzs7LYxZXHJypjCeCPrNx9GDa7psxvv3it4lPgWbq08fD1mh+JMD7G/kRTY6/asQf
         hMDg==
X-Gm-Message-State: AB4q+uFZUIekXFoogmcrL0qeVI6svRanI6xCwiBQ83isTV3cMbM41XEb
	KPI/wcVqRz5Omcd2+s/XU7Y6t8VtiKwdRdiaLfnGKGPACcPsGbOfIdk3bcl7YntmkBc4D9yKu8u
	jEynhCiU=
X-Gm-Gg: AZFdTZcY83F7eqrTiZ8ItP04I+i95p0z5EBWCy4E9X8zCBc5ogCk0vrfkLWk31p+Vcv
	qNIQtRSNczslHGKKmA/iKLKawHXZTu5D+CbbRyJjKKxFB53QQaLglEywht4NYwa6jyiLc0w3dlS
	KrQS60scuNsMMSatlaikkfqLUYPi5lUs8FflwaNtW/HQGP6XPtE3szuOvtkZ5f09VQ2LoCGyLWP
	pSY7Vpxy1nfKSOXxWS9ESVIjFXpHXzbsb3VBtexF0mMG1l9iODq317lBjsuBLfRhlalAK3FjnTX
	UJGIQ8sr9fBbvBZvnMwyW0RChXuZxr1t0ua7nsSjkc5bao3ibKNl+caLvhVJVRKwz9vZXGLDane
	OHfDvtmqUnlQM6S+p6rKGPKltiH49fm38+DT/Rgw/fxBoTWX3KUZrAHCKs7n5aaUGdw6/sJkxgZ
	NldELVWP2nzxpFDe4zI7XfAilbDC0x5rGFbhu0Cpw8OuGvycJqikePCu/R3D2MqL9epJ9ua3Muq
	4KKcHeIzEn2dBsKm8LHh3gw/AYACMRyhBPPvFua4XWP03+eM9I932i5f29zLOZAFssNar3/f4HT
	ch1Pgu6aQnC3VlfsNkDetVNCsQLWHZSXblLr6lSHcXNo7w9gBve3GSKw0UKSqqCD+87G8MFFFTo
	UfYvePoXyszgEzBsyqLUcimnCn33cGefj604X8us60iISzKOsmUPM9dx8SzbIMHPXZlszrm4=
X-Received: by 2002:a5d:64c4:0:b0:4e9:d807:601b with SMTP id ffacd0b85a97d-4ea7f0a794dmr710262f8f.25.1797377977430;
        Tue, 15 Dec 2026 15:39:37 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from FRSMI25-LASER.home (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5ccbf3b0sm1571071f8f.58.2026.12.15.15.39.37
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:39:37 -0800 (PST)
From: Yoann Congal <yoann.congal@smile.fr>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][wrynose 05/78] cups: Fix CVE-2026-107888
Date: Wed, 16 Dec 2026 00:38:00 +0100
Message-ID: <c8ae886a6109b7ea403acddfe3d71f24527ae3c0.1797373627.git.yoann.congal@smile.fr>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1797373627.git.yoann.congal@smile.fr>
References: <cover.1797373627.git.yoann.congal@smile.fr>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 23:39:39 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252962
Content-Type: text/plain; charset="utf-8"

From: Ashishkumar Parmar <asparmar@cisco.com>

This patch applies the upstream fix referenced in [2], using the commit
shown in [1].

[1] https://github.com/OpenPrinting/cups/commit/c5fc041ca0a211f8e69854907be7b55f56955659
[2] https://github.com/OpenPrinting/cups/security/advisories/GHSA-qqm8-4q5h-jg55

Signed-off-by: Ashishkumar Parmar <asparmar@cisco.com>
Signed-off-by: Bastien Jauny <bastien.jauny@smile.fr>
Signed-off-by: Yoann Congal <yoann.congal@smile.fr>
---
 meta/recipes-extended/cups/cups.inc           |  1 +
 .../cups/cups/CVE-2026-107888.patch           | 64 +++++++++++++++++++
 2 files changed, 65 insertions(+)
 create mode 100644 meta/recipes-extended/cups/cups/CVE-2026-107888.patch

diff --git a/meta/recipes-extended/cups/cups.inc b/meta/recipes-extended/cups/cups.inc
index dad2ce88baf..2b63c448c69 100644
--- a/meta/recipes-extended/cups/cups.inc
+++ b/meta/recipes-extended/cups/cups.inc
@@ -29,6 +29,7 @@ SRC_URI = "${GITHUB_BASE_URI}/download/v${PV}/cups-${PV}-source.tar.gz \
            file://CVE-2026-55467.patch \
            file://CVE-2026-55480.patch \
            file://CVE-2026-61702.patch \
+           file://CVE-2026-107888.patch \
            "
 
 GITHUB_BASE_URI = "https://github.com/OpenPrinting/cups/releases"
diff --git a/meta/recipes-extended/cups/cups/CVE-2026-107888.patch b/meta/recipes-extended/cups/cups/CVE-2026-107888.patch
new file mode 100644
index 00000000000..226839fdc92
--- /dev/null
+++ b/meta/recipes-extended/cups/cups/CVE-2026-107888.patch
@@ -0,0 +1,64 @@
+From 6cb1f8abb2b46285db7b4c2cf683ac05fb35ec0c Mon Sep 17 00:00:00 2001
+From: Michael R Sweet <msweet@msweet.org>
+Date: Thu, 1 Oct 2026 17:05:55 -0400
+Subject: [PATCH] Abort held jobs if the destination has gone away
+ (GHSA-qqm8-4q5h-jg55)
+
+CVE: CVE-2026-107888
+Upstream-Status: Backport [https://github.com/OpenPrinting/cups/commit/c5fc041ca0a211f8e69854907be7b55f56955659]
+
+Signed-off-by: Ashishkumar Parmar <asparmar@cisco.com>
+---
+ CHANGES.md      |  2 ++
+ scheduler/job.c | 20 ++++++++++++++++----
+ 2 files changed, 18 insertions(+), 4 deletions(-)
+
+diff --git a/CHANGES.md b/CHANGES.md
+index 47b394be..cbea543e 100644
+--- a/CHANGES.md
++++ b/CHANGES.md
+@@ -5,6 +5,8 @@ CHANGES - OpenPrinting CUPS
+ Changes in CUPS v2.4.16 (2025-12-04)
+ ------------------------------------
+ 
++- SECURITY-4.1: Held jobs for temporary print queues could crash the scheduler
++  (GHSA-qqm8-4q5h-jg55)
+ - CVE-2026-27447: The scheduler treated local user and group names as case-
+   insensitive.
+ - Fixed cupsd crash if user does not exist (Issue #1555)
+diff --git a/scheduler/job.c b/scheduler/job.c
+index 183c76fa..b688c342 100644
+--- a/scheduler/job.c
++++ b/scheduler/job.c
+@@ -328,12 +328,24 @@ cupsdCheckJobs(void)
+       * Check whether the printer is still holding new jobs...
+       */
+ 
+-      printer = cupsdFindDest(job->dest);
++      if ((printer = cupsdFindDest(job->dest)) == NULL)
++      {
++       /*
++        * Whoa, the printer and/or class for this destination went away;
++	* cancel the job...
++	*/
+ 
+-      if (printer->holding_new_jobs)
++        cupsdSetJobState(job, IPP_JSTATE_ABORTED, CUPSD_JOB_PURGE, "Job aborted because the destination printer/class has gone away.");
+         continue;
+-
+-      ippSetString(job->attrs, &job->reasons, 0, "none");
++      }
++      else if (printer->holding_new_jobs)
++      {
++        continue;
++      }
++      else
++      {
++        ippSetString(job->attrs, &job->reasons, 0, "none");
++      }
+     }
+ 
+    /*
+-- 
+2.35.6
+
