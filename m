Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.39940.1797808579071368799
 for <openembedded-core@lists.openembedded.org>;
 Sun, 20 Dec 2026 15:16:19 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gherzan.com header.s=google header.b=ismEbzDK;
 spf=pass (domain: gherzan.ro, ip: 209.85.221.48, mailfrom: andrei@gherzan.ro)
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4ed62c3bb67so1542796f8f.3
        for <openembedded-core@lists.openembedded.org>; Sun, 20 Dec 2026 15:16:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gherzan.com; s=google; t=1797808577; x=1798413377; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=TO3hBbzHCzMGKOlhC3uiuzmE7Bvmg4z4cNAvYLk5c24=;
        b=ismEbzDKjsHi3A3kkvQst9E+p4xQLWDi4G2VeCoiekU/2H1yCLt7qe3Wfse9Og6Y+v
         rWU6Fkf3G/3jq0aCPJ6YuuuhNcGYnQMoez0l74got+OlpMWMPiFiudvnkxVN2cpsJ9PN
         Ey/XGUYHSV721r33jxPfmGHCR8B9U2DTOvsWyND5NfleLoBWgdY2PB7sP5JIZwXHfbOd
         W/tdSRVHkDwO4+d3AvkRDhSRZfii6QMFx8CQYYfeZ+05xaEMSSahl0VtKzeFQbCpit07
         WYLEQHBU8YBVL1iqmxBfprq0XaUqyNGUyRwe2rLN02uV/XR6gXnthtGX/SoYbabwgPxx
         0a5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797808577; x=1798413377;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TO3hBbzHCzMGKOlhC3uiuzmE7Bvmg4z4cNAvYLk5c24=;
        b=jiWeUTE44+hj1UvciBgQ8rYYwBXc0ZIuSRjS3loC88bNlahtmeqfZ0kuJgF3OfEpAz
         pUWBzUiJ9uu2yfTNG9ATSzYSPNNai0jYnRuRWTM8py0fQKjgWOmMglpS5GMLzrIhVjUk
         SBaikW3AttKdazGVLy5MYD33a2tS/sUkmRJ7M4kyyoXwqdm5zmNXVHYd0vIENf7Y/itS
         HrHTt064pvl8cn0JkRlyFNSgM4JX97CBfs05V2gzhur2Mnj4O4IvAXTnjUNNVDyQfeYg
         ORWkbYsPHp3oD0YXQYIiogyc3vNVc1PRP9rrWLcQnllkR8F9H94tMYhkpmS89KUhmP+Y
         VZig==
X-Gm-Message-State: AB4q+uFdbK6xO0C08HMprSWnYBsedKx+ovYfki9sHFYNBZWmqy/aPkak
	A7tFnoFIETp8F7FWZRstjwoztCFyQDKl9SkAgjXw0pV+K9XTfs1LWuiOJDtJoD6mkrfZzlJgvVx
	btpDzL9GCnw==
X-Gm-Gg: AZFdTZdVZkmpAY1/evy6ytEVXjhgIoPr/g8+dFbMQqQ3V4XJeT/mpjaDLZ+YSaQkQsp
	GshRfpCMOhDg7OblNi53nsxyJwP8OjmE/qt81Hju5oYyhS9VRRfx3g67l+cDedy5AHVPk8Bsvja
	Y55zvtPWoJnrrSP64fwWJZjUwtaXE/yrNHhzZNS38orI+6wS6L0cLtZSF2qELFbAcu6IPnmEOch
	aWFQvBLfQuHvO4wHq+2HM5CSFaF7Bgf6YWwRzNM/nhRCk9mr1E12zmjAkR7RQN0BY+L15LA+mBv
	vbq+4yWrowouBsiKEnU65iZxo+q16tUa4PRKx5RaIpiMwzW+ad6BMhICUttv17pyWZ4ItvlJ176
	Q+r4pdJgCBGoU/N7OJOrVfXaAEhoINJ2o4DME6SgxFOU/t14PEodi7V2p3mdFu9O86AcX+MM83B
	DMg4fvXE3fnemHPAFptU50/vyuxuZ6gkogZ5R8pi9xZiJrEntKh34+LR5qsNM4yYR4Euinsh77u
	F2AEW+xnakcsoKS6AiN9rJZAdNlmZrXxqK12YAEi+XkxMMWd3c+3TrDgWvEEWb2XpLBJ7aOTm0B
	6g+iV29GYbZLZzrUgqfx0n32k6EnP048YgazSIjuCLk4GLfCMknWT9MrAsgoFGPdCQ==
X-Received: by 2002:a05:6000:260a:b0:4ef:129f:c10b with SMTP id ffacd0b85a97d-4ef129fc3d1mr10742703f8f.39.1797808577397;
        Sun, 20 Dec 2026 15:16:17 -0800 (PST)
Return-Path: <andrei@gherzan.ro>
Received: from qwirkle.cinnamon-drum.ts.net ([82.76.233.4])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef902c4529sm9215496f8f.28.2026.12.20.15.16.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 15:16:16 -0800 (PST)
From: Andrei Gherzan <andrei@gherzan.com>
To: openembedded-core@lists.openembedded.org
Cc: Andrei Gherzan <andrei@gherzan.com>
Subject: [PATCH] kernel: keep alternate kernel paths as lazy variable references
Date: Mon, 21 Dec 2026 01:15:50 +0200
Message-ID: <20261220231550.2114904-1-andrei@gherzan.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sun, 20 Dec 2026 23:16:23 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253421
Content-Type: text/plain; charset="utf-8"

For alternate kernel packages (KERNEL_PACKAGE_NAME != "kernel"),
kernel.bbclass expanded WORKDIR eagerly with os.path.join() and stored
absolute paths in STAGING_KERNEL_DIR and STAGING_KERNEL_BUILDDIR.

Those literal paths contain TMPDIR, but TMPDIR/WORKDIR are otherwise
excluded from the task base hash. Builds using different TMPDIRs against
the same sstate cache therefore get different task hashes for alternate
kernel recipes and can never reuse their sstate artifacts.

Signed-off-by: Andrei Gherzan <andrei@gherzan.com>
---
 meta/classes-recipe/kernel.bbclass | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/meta/classes-recipe/kernel.bbclass b/meta/classes-recipe/kernel.bbclass
index ba7f8c54e5a..8082585b357 100644
--- a/meta/classes-recipe/kernel.bbclass
+++ b/meta/classes-recipe/kernel.bbclass
@@ -76,11 +76,8 @@ python __anonymous () {
     # kernel recipes (I.e. where KERNEL_PACKAGE_NAME != kernel) so that they
     # may build in parallel with the default kernel without clobbering.
     if kpn != "kernel":
-        workdir = d.getVar("WORKDIR")
-        sourceDir = os.path.join(workdir, 'kernel-source')
-        artifactsDir = os.path.join(workdir, 'kernel-build-artifacts')
-        d.setVar("STAGING_KERNEL_DIR", sourceDir)
-        d.setVar("STAGING_KERNEL_BUILDDIR", artifactsDir)
+        d.setVar("STAGING_KERNEL_DIR", "${WORKDIR}/kernel-source")
+        d.setVar("STAGING_KERNEL_BUILDDIR", "${WORKDIR}/kernel-build-artifacts")
 
     # Merge KERNEL_IMAGETYPE and KERNEL_ALT_IMAGETYPE into KERNEL_IMAGETYPES
     type = d.getVar('KERNEL_IMAGETYPE') or ""
-- 
2.43.0

