Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.1509.1797377979329685146
 for <openembedded-core@lists.openembedded.org>;
 Tue, 15 Dec 2026 15:39:39 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=CQkMtr8m;
 spf=pass (domain: smile.fr, ip: 209.85.221.41, mailfrom: yoann.congal@smile.fr)
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-48e09aa5264so883258f8f.2
        for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 15:39:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1797377978; x=1797982778; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=QrDYWmkh5GvaVl/TVxS8n0UN9kdP7t974wqi1/ImWWQ=;
        b=CQkMtr8mpSG8Dvn7hBx48Jr4Q4dLUR7zxbfEqnasAzHF7r5AdNL72sZr1aa3pLo/e4
         O8Va6QiKb2BuCZFgM1zqdu2GmwKCHurd1nxO9KFBpX9+tu5d6jGLjOidMJlPbUwRCphK
         iqNpaEc5EQirRWJi0pjAgNyndjEVhA3KDdySwJ5YxJWH94Bvn0xgY8DxDCAjFDZJ+laz
         SwSiJX9xaDXEmsuiYcpBF1ZUpSQs0yWVnoOcHh145exfeXiFw4gpIxIxqAlYfHjzIM7l
         X/DAuHhlDMiAdsiMPIfJ9PzeqZGIdRW0byFrxJhNi4APO5zOxO1OdejO8mVXPB4Ur5nG
         phDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797377978; x=1797982778;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=QrDYWmkh5GvaVl/TVxS8n0UN9kdP7t974wqi1/ImWWQ=;
        b=l6orspS3QgVfPDjRIvgYFHgyW9J+cCVQfYZLkbn+A4yBZJ7p7uW9NUWi/ISgIRZu4c
         bTv0HOlmy8eItIW0cEbQwhXq/lTezDdiaymoZjMua07Ckodd6jO4hMQckVptmWddV8+p
         +AEl+lxlKgMynaCAO6i+ney8m936PQG0nmIrHMHAYuNEDgJGRXX5YbNK8fsrei/66tnT
         sLIU2bi7qFZk2+YpkqXoQssfPJxtMPv5IzaRMYTPCs4sVqxPfWwJZScmkjNGiKeOcAdN
         K2OiTBo3Vy/FZmLGhYMrml43uBFCiOtoRRQPqTBg1ahzU+KQvhiulKbgURpyKKUD4MT0
         9dVw==
X-Gm-Message-State: AB4q+uGDaTzjY+/vxF67afoMs+Puji6tXX3uuPvQWTEmesi+7Rq17rFJ
	jWy64LKR9QYp3/bWyt568LVFxpWPC9ACz5+mhsz/uIeK4v0BueuC7DoCbnkSKVMffJI/CqtqjYt
	FIXOL6VI=
X-Gm-Gg: AZFdTZeK6XCmqEF+3I27+ZuPf5rSNWFcgpaqQviahCvPdFpE/cULIFDRK7fDtUkIe+Y
	ZWfAMwX5ABC8H/ACnXU6+1kowkX+tfPENIuJIy9LUfjjgXLmn1kNnfRv68I6njKHVnITm3kX1M1
	HEtnMnooU+XJzFlU4paZ7ZMSkeV7hWVNwJtlAW9xh4yIT9TmYgJBa1pYmwacHZG3dJpul3wR569
	0zUpoG9U74rdQIGE2FRQblMN9p2Xknwgz3qdyieWR3Che+gre7du3v4a4LVGsMOEBBdOZM0/sYK
	TaHEX+InFV1HzGEhfKTfcR3PFoOGGG8aN8dMVfW30NWYVFswMhomYTkpv+MkCsHKNzq0kZd8xab
	BS7ML5c6x4UnF1K7Ar/FcoR7/m1EPNpCja+4PUac0dgYu30f+hA72GMREJ/T+wD97CmzMjsHVPz
	JN8tBpNAYXRrdFzWNdWL0CbCs/WNz0BLCVLQh90r5oWSLqAuYDerHrObpJpAQurPLnseg3Uchcj
	aSvKXPHuWTlXaQfVlkzxXZ6AuD1uHDdQj0Dlfp+I/AxPMY5+C7UUyWRTjZeS2AeIBR2xrKOozYC
	optpSyZ/0mvJVn5ECvljS0gJCtLcK8URldvE4rK5SG8tf2RqmpiX7J28p8ff73+n4dPLLmH0wru
	YLJEVkkV1walhmhwcl8ommtDSynPkNT5M3R77GwR23hWJ1LwJnw==
X-Received: by 2002:a05:6000:1789:b0:48a:f404:695e with SMTP id ffacd0b85a97d-4ea80005fdfmr768614f8f.50.1797377977860;
        Tue, 15 Dec 2026 15:39:37 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from FRSMI25-LASER.home (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5ccbf3b0sm1571071f8f.58.2026.12.15.15.39.37
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:39:37 -0800 (PST)
From: Yoann Congal <yoann.congal@smile.fr>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][wrynose 06/78] cups: Fix CVE-2026-107890
Date: Wed, 16 Dec 2026 00:38:01 +0100
Message-ID: <7f5df21a3ef78c8f7718890f82f1935f9d92688c.1797373627.git.yoann.congal@smile.fr>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1797373627.git.yoann.congal@smile.fr>
References: <cover.1797373627.git.yoann.congal@smile.fr>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 23:39:40 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252963
Content-Type: text/plain; charset="utf-8"

From: Ashishkumar Parmar <asparmar@cisco.com>

This patch applies the upstream fix referenced in [2], using the commit
shown in [1].

[1] https://github.com/OpenPrinting/cups/commit/f3fb41912e4e29dbbbe7c4afd4fe48508af21bc0
[2] https://github.com/OpenPrinting/cups/security/advisories/GHSA-wjc4-qhjr-5m5x

Signed-off-by: Ashishkumar Parmar <asparmar@cisco.com>
Signed-off-by: Bastien Jauny <bastien.jauny@smile.fr>
Signed-off-by: Yoann Congal <yoann.congal@smile.fr>
---
 meta/recipes-extended/cups/cups.inc           |  1 +
 .../cups/cups/CVE-2026-107890.patch           | 44 +++++++++++++++++++
 2 files changed, 45 insertions(+)
 create mode 100644 meta/recipes-extended/cups/cups/CVE-2026-107890.patch

diff --git a/meta/recipes-extended/cups/cups.inc b/meta/recipes-extended/cups/cups.inc
index 2b63c448c69..66052360490 100644
--- a/meta/recipes-extended/cups/cups.inc
+++ b/meta/recipes-extended/cups/cups.inc
@@ -30,6 +30,7 @@ SRC_URI = "${GITHUB_BASE_URI}/download/v${PV}/cups-${PV}-source.tar.gz \
            file://CVE-2026-55480.patch \
            file://CVE-2026-61702.patch \
            file://CVE-2026-107888.patch \
+           file://CVE-2026-107890.patch \
            "
 
 GITHUB_BASE_URI = "https://github.com/OpenPrinting/cups/releases"
diff --git a/meta/recipes-extended/cups/cups/CVE-2026-107890.patch b/meta/recipes-extended/cups/cups/CVE-2026-107890.patch
new file mode 100644
index 00000000000..df6d8b227aa
--- /dev/null
+++ b/meta/recipes-extended/cups/cups/CVE-2026-107890.patch
@@ -0,0 +1,44 @@
+From 0179c09faa71c08e355352d3024ce021fc6f1803 Mon Sep 17 00:00:00 2001
+From: Michael R Sweet <msweet@msweet.org>
+Date: Thu, 1 Oct 2026 17:19:28 -0400
+Subject: [PATCH] Filter out group separators in job creation requests
+ (GHSA-wjc4-qhjr-5m5x)
+
+CVE: CVE-2026-107890
+Upstream-Status: Backport [https://github.com/OpenPrinting/cups/commit/f3fb41912e4e29dbbbe7c4afd4fe48508af21bc0]
+
+Signed-off-by: Ashishkumar Parmar <asparmar@cisco.com>
+---
+ CHANGES.md      | 2 ++
+ scheduler/ipp.c | 2 +-
+ 2 files changed, 3 insertions(+), 1 deletion(-)
+
+diff --git a/CHANGES.md b/CHANGES.md
+index cbea543e..cbeaf841 100644
+--- a/CHANGES.md
++++ b/CHANGES.md
+@@ -7,6 +7,8 @@ Changes in CUPS v2.4.16 (2025-12-04)
+ 
+ - SECURITY-4.1: Held jobs for temporary print queues could crash the scheduler
+   (GHSA-qqm8-4q5h-jg55)
++- SECURITY-3.3: The scheduler did not filter out group separators from job
++  submissions (GHSA-wjc4-qhjr-5m5x)
+ - CVE-2026-27447: The scheduler treated local user and group names as case-
+   insensitive.
+ - Fixed cupsd crash if user does not exist (Issue #1555)
+diff --git a/scheduler/ipp.c b/scheduler/ipp.c
+index 0e44ec46..8ea32d4b 100644
+--- a/scheduler/ipp.c
++++ b/scheduler/ipp.c
+@@ -2124,7 +2124,7 @@ add_job_subscriptions(
+   {
+     next = attr->next;
+ 
+-    if (attr->group_tag == IPP_TAG_SUBSCRIPTION ||
++    if (!attr->name || attr->group_tag == IPP_TAG_SUBSCRIPTION ||
+         attr->group_tag == IPP_TAG_ZERO)
+     {
+      /*
+-- 
+2.35.6
+
