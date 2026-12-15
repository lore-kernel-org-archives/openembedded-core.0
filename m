Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.1494.1797377977647197740
 for <openembedded-core@lists.openembedded.org>;
 Tue, 15 Dec 2026 15:39:38 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=bh01Bmau;
 spf=pass (domain: smile.fr, ip: 209.85.128.53, mailfrom: yoann.congal@smile.fr)
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bc1c346855so13576725e9.1
        for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 15:39:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1797377976; x=1797982776; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=FoelSVdON7TwJEKfLMWKK5EHe5Zq/ZFFee1TUXd2crE=;
        b=bh01BmauOQsFNYH9TVjD25JSdCVzbIJgKsAtwFFBBNPhcuBlg5h4gFIoijxDmKsuAE
         TLH92Sdl+OkPM80bamwQVJlEQbHq8Xakd56MMIE1a2J3TdxTWUAOibJRRZ9WeLrMWZF+
         adJRYzyuhFp9O8stv6/T2uAbsDF/5KxH1AN08OF6f6Tvo8JYiyhMoqBxp4cpB8uZNnzv
         kCpvj3xNu6xKMlGUms+knbMXCnLsqUUVnpH4M+IzMq95JcJF0u6kyjsOtRIxc8bojeW+
         Fqe9CBbNy/2CYxC1uTGpPeFhTAZlO70V7YLj5sD2hXGNM5Zq4hdV4Akh2/Fwn3DpgEl1
         sKZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797377976; x=1797982776;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=FoelSVdON7TwJEKfLMWKK5EHe5Zq/ZFFee1TUXd2crE=;
        b=Gj2FBcnKHtnI+ibvxkAecdQnnHO0OWO1lv/07v3dlmYNGaVCQG4EThJ58kqfiIEWgE
         mEm8PVaT5sfdXzpldy77zauQm8A3nyxPB2w+O8KDbnLFPlHWViccBF2tErGwGqx6np2u
         g281vtNNTf3kuGN2toBmgkRVIOuT8eoa6FFPqNHxdSFSdXU5Ot27j77JxNbgdSd352o9
         nL2WITt/RLOBa5peKOp7+wYZHvmNMS/NaPAb9n8c3bBRZkggD/eFO77QcBmcoZBFvd+z
         Bh9oTPF/KoXANlHEYP7kjBPUVRyMFax73H2NauqsVu75qgF0leIJL3eoFiv01+/w5l19
         fhxg==
X-Gm-Message-State: AB4q+uGiTJYChb6wRoDkCEkutke6IVz9BWxXi0+B1QcNMp/ydaPZyb2z
	GIqI+SYnUy28848bVeZIZ44XRdZemg+s5OVYXGNedoHrGAPnxab3dR+tC3gE8U5TkVT26sHugmm
	dw7Gx2s8=
X-Gm-Gg: AZFdTZdTbJk1fhyfOfbsZrxtffw+TCXGfWtCbino0WbrQy37QTfFdimZ0pLPDVZ7e9o
	wWE4of7xWf9NI9YwEjFETwXguUkJvQ4IpLcn6TM3LpX9qFtGMGYh/mvY9WBgAhxuTxiNnOEOyoX
	x+ysfH6RjxzCiRAxsxqCQxXF5VfQqHWjKjOti8g3ZeooX+6KHA82+NBBgwEhIv6mAMzPXAMffM3
	otxo/qrSM1+ZkpWlPV07rWfTEp1BgpzjOYLmF4bY4ZQYLvm/Lz/d2s17JIQg0EaNinZ9M6cXYsS
	UczMZ2feKk2s5G7VLXL2/+B66lSwHBew+LuqMrK6SBfC0oqOYznqn2D6G00fjvYNfeqRjrXaW8f
	I0XxMKokETli+cLjrvsVSL6HfV5LUGK0trr+NWpsg140RT137QjuvBMkwzgeCPBUF+TgCRLsaX9
	EBX50xHWNFIep75mMOpa8zwtJ+6QK3jE6EHniUP4wskF2f+zbXvr9fug4xYhP8ZW/ILqLRBx7GC
	DZ5FM9x6k4heGA6lHSwt9JOp7EGyJkPoLg1sQaoaZCYgHLw+10mMF/rPTyoy7NS8bTK1NORp9TL
	OZJLa9RvcOgjK7VVI6JoabE58B+wrNgETSZSj5ZQ4wr95h1Z3XToLWcZ/nBPIS665lxRBxwFwEk
	sxrBZLpv3O8kxmHiTkpRDB/TuG1SdJ5oRyJLOT9+Dz1GfhDEy6uI=
X-Received: by 2002:a05:600c:5250:b0:4bc:3509:a3b8 with SMTP id 5b1f17b1804b1-4bd936bde90mr9101885e9.22.1797377976146;
        Tue, 15 Dec 2026 15:39:36 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from FRSMI25-LASER.home (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5ccbf3b0sm1571071f8f.58.2026.12.15.15.39.35
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:39:35 -0800 (PST)
From: Yoann Congal <yoann.congal@smile.fr>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][wrynose 02/78] cups: Fix CVE-2026-55467
Date: Wed, 16 Dec 2026 00:37:57 +0100
Message-ID: <55d8851a3dfe74d8cf6f0003c309afac093e17eb.1797373627.git.yoann.congal@smile.fr>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1797373627.git.yoann.congal@smile.fr>
References: <cover.1797373627.git.yoann.congal@smile.fr>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 23:39:39 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252959
Content-Type: text/plain; charset="utf-8"

From: Ashishkumar Parmar <asparmar@cisco.com>

This patch applies the upstream fix referenced in [2], using the commit
shown in [1].

[1] https://github.com/OpenPrinting/cups/commit/0cf4e7814d6810ed3c454222bce3aa342d541681
[2] https://github.com/OpenPrinting/cups/security/advisories/GHSA-69qc-prxg-h2c7

Signed-off-by: Ashishkumar Parmar <asparmar@cisco.com>
Signed-off-by: Bastien Jauny <bastien.jauny@smile.fr>
Signed-off-by: Yoann Congal <yoann.congal@smile.fr>
---
 meta/recipes-extended/cups/cups.inc           |  1 +
 .../cups/cups/CVE-2026-55467.patch            | 63 +++++++++++++++++++
 2 files changed, 64 insertions(+)
 create mode 100644 meta/recipes-extended/cups/cups/CVE-2026-55467.patch

diff --git a/meta/recipes-extended/cups/cups.inc b/meta/recipes-extended/cups/cups.inc
index c635e950151..65db905563d 100644
--- a/meta/recipes-extended/cups/cups.inc
+++ b/meta/recipes-extended/cups/cups.inc
@@ -26,6 +26,7 @@ SRC_URI = "${GITHUB_BASE_URI}/download/v${PV}/cups-${PV}-source.tar.gz \
            file://CVE-2026-27447-regression_p2.patch \
            file://CVE-2026-41079.patch \
            file://CVE-2026-55453.patch \
+           file://CVE-2026-55467.patch \
            "
 
 GITHUB_BASE_URI = "https://github.com/OpenPrinting/cups/releases"
diff --git a/meta/recipes-extended/cups/cups/CVE-2026-55467.patch b/meta/recipes-extended/cups/cups/CVE-2026-55467.patch
new file mode 100644
index 00000000000..834a910c2b8
--- /dev/null
+++ b/meta/recipes-extended/cups/cups/CVE-2026-55467.patch
@@ -0,0 +1,63 @@
+From ae60aee636ef12192e42a22d6ba44330a3aa5120 Mon Sep 17 00:00:00 2001
+From: Michael R Sweet <msweet@msweet.org>
+Date: Fri, 12 Jun 2026 15:43:22 -0400
+Subject: [PATCH] Sanitizer destination-uri and pre-dial-string values.
+
+CVE: CVE-2026-55467
+Upstream-Status: Backport [https://github.com/OpenPrinting/cups/commit/0cf4e7814d6810ed3c454222bce3aa342d541681]
+
+Backport Changes:
+- Omit the CHANGES.md release-note hunk for the newer upstream release.
+
+Signed-off-by: Ashishkumar Parmar <asparmar@cisco.com>
+---
+ scheduler/job.c | 29 +++++++++++++++++++++++++++--
+ 1 file changed, 27 insertions(+), 2 deletions(-)
+
+diff --git a/scheduler/job.c b/scheduler/job.c
+index 2ef56c41..183c76fa 100644
+--- a/scheduler/job.c
++++ b/scheduler/job.c
+@@ -3901,12 +3901,37 @@ get_options(cupsd_job_t *job,		/* I - Job */
+     ipp_t *ipp = ippGetCollection(attr, 0);	// Collection value
+     const char *destination_uri = ippGetString(ippFindAttribute(ipp, "destination-uri", IPP_TAG_URI), 0, NULL);
+     const char *pre_dial_string = ippGetString(ippFindAttribute(ipp, "pre-dial-string", IPP_TAG_TEXT), 0, NULL);
++    char buffer[256], *bufptr;		// Sanitized value
+ 
+     if (destination_uri && !strncmp(destination_uri, "tel:", 4))
+-      num_pwgppds = cupsAddOption("phone", destination_uri + 4, num_pwgppds, &pwgppds);
++    {
++      for (destination_uri += 4, bufptr = buffer; *destination_uri && bufptr < (buffer + sizeof(buffer) - 1); destination_uri ++)
++      {
++        if ((*destination_uri & 255) < ' ' || *destination_uri == 127)
++          *bufptr++ = ' ';
++	else
++	  *bufptr++ = *destination_uri;
++      }
++
++      *bufptr = '\0';
++
++      num_pwgppds = cupsAddOption("phone", buffer, num_pwgppds, &pwgppds);
++    }
+ 
+     if (pre_dial_string)
+-      num_pwgppds = cupsAddOption("faxPrefix", pre_dial_string, num_pwgppds, &pwgppds);
++    {
++      for (bufptr = buffer; *pre_dial_string && bufptr < (buffer + sizeof(buffer) - 1); pre_dial_string ++)
++      {
++        if ((*pre_dial_string & 255) < ' ' || *pre_dial_string == 127)
++          *bufptr++ = ' ';
++	else
++	  *bufptr++ = *pre_dial_string;
++      }
++
++      *bufptr = '\0';
++
++      num_pwgppds = cupsAddOption("faxPrefix", buffer, num_pwgppds, &pwgppds);
++    }
+   }
+ 
+  /*
+-- 
+2.35.6
+
