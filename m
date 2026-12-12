Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.32556.1797073381825227664
 for <openembedded-core@lists.openembedded.org>;
 Sat, 12 Dec 2026 03:03:01 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@mvista.com header.s=google header.b=Sh9tDF94;
 spf=pass (domain: mvista.com, ip: 74.125.82.44, mailfrom: vanusuri@mvista.com)
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1b5d5f3d5b8so1534005c88.0
        for <openembedded-core@lists.openembedded.org>; Sat, 12 Dec 2026 03:03:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mvista.com; s=google; t=1797073381; x=1797678181; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=EN104grVkiLFwo78DH5xBgqX0UFNBVY4GHANXMcRokQ=;
        b=Sh9tDF94R8GA4MQ+qy3R7zCR/rXgkpqcyeiIt6wGj3BXuYsoxJYm8wqQ5teG/ucuII
         eFPPUt3u1WLHPNgAFICno6lkWjpIfqNWvp3jAPdUSguYnj/r6vs+NNoqmKHnMLKv0VIC
         nXemliDdjnQCHtPWVFygzYUzlLnObk08LMAjU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797073381; x=1797678181;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EN104grVkiLFwo78DH5xBgqX0UFNBVY4GHANXMcRokQ=;
        b=e6WFnOMTf4j84OYrhtH5J8sX9qRqWApWtlA1GbB+/KtgSFqpm+3OpOG4NK1F4UjMac
         j+MKet/+X5IGGfQ0Lfeh/4RtpBP15EoCaHlNY7tl/1qlNYhSSmxp/QbU6xys82EWefoT
         UiX4nqjZVfQWITYlEe/l6LHBaTkTlzJi5qLsei0Zi3a+nnJu3pn26Gu67ontMIVCCf2U
         TB6OEShmiBU9pOS7WZtQ/MSA7yUuLiblsrtDUNPbmnimB4ek6eRP4HSxWDlq9biZ8ODM
         M8+4roCrXNidvl6EeUafdfSCOsGd3uqx/zNRlO6Sawm0XCcZ43V1antoy7lKrZs5hnDu
         /tSA==
X-Gm-Message-State: APuU4Z8E5cQcFfcXU48R7zx0DEkdrjzGwfaWN2+fqiBAMGXnhUB1nyXl
	g/Gp8BCkRzdm6YyXVKkn/VtNhZjtdfcIHQeEEnuYrfGhhJB0Vv22U0veuoFNnCR9S92BcGUWlfh
	tdnbv
X-Gm-Gg: AZFdTZcHpHl03Zy2eGoxOTikCLKueQ0U2wSc40frNlkQtyWQ3L+O1QT9MqC/jYJ6Ott
	vgzOfl4Q2BndoNLy2Vfv60McS/5wHrgPGSb6QvNjC1/2GcbLasa7dIgn8DxBXL0cLQ4QVG37EWM
	cHgx8jL6LDC6dlDyBeHEQLWXN23MAV2XuW6Y2IB0r8Jn2wyZUuvA7qWWsUqvG2OsScKCjf9hUkc
	GheJz8vDXGxfzmglvh0V7Jm9nm4hDkItim3ZBFH6oti4sGu66kuENZz2U41dPGT6VP8UcAv9xPe
	f+Uf6AZKJluyRwJLJXAvODz2foT8gf7MQUMZN8sls3ERwG6ytQNGZFt2IZICRrAbfr50HN6mZPB
	P9OSds+Zv4xcrwWy0eE3dImfIPhpcrJx+2jf2bZilXCjB7lWOP8HmBmle0pTdQtTPldqWTEKBGu
	yGlqxfsAUV7I66AO4WOuE4qos6SRC9D9/vUwupL70coKVAxtSIH0ldAIJEPjlpseQHK+KeA1Wup
	XvDGd9HGxN9f5P/WcZp8fOltPO1XvJTvkpDpfm9V0gHtsIGr7OrMyGFj4zC1F3gPHQAoxlTijJm
	XhGCxo3KmuUdR+edlHq4n7mDkNkyhO1J+iApsFnlPB0SB13OMJCC3g==
X-Received: by 2002:a05:701b:4291:20b0:1b6:2066:f506 with SMTP id a92af1059eb24-1b621b760c1mr1117608c88.32.1797073381062;
        Sat, 12 Dec 2026 03:03:01 -0800 (PST)
Return-Path: <vanusuri@mvista.com>
Received: from atlas.mvista.com ([182.74.28.237])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b6221366c9sm5584668c88.6.2026.12.12.03.02.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 03:03:00 -0800 (PST)
From: Vijay Anusuri <vanusuri@mvista.com>
To: openembedded-core@lists.openembedded.org
Cc: Vijay Anusuri <vanusuri@mvista.com>
Subject: [OE-core][scarthgap][patch 1/2] gstreamer1.0-plugins-base: Fix CVE-2026-18297
Date: Sat, 12 Dec 2026 11:02:50 +0000
Message-Id: <20261212110251.4091116-1-vanusuri@mvista.com>
X-Mailer: git-send-email 2.34.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sat, 12 Dec 2026 11:03:09 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252693
Content-Type: text/plain; charset="utf-8"

Pick patch according to [2]

[1] https://gitlab.freedesktop.org/gstreamer/gstreamer/-/merge_requests/12044
[2] https://security-tracker.debian.org/tracker/CVE-2026-18297

Signed-off-by: Vijay Anusuri <vanusuri@mvista.com>
---
 .../CVE-2026-18297.patch                      | 37 +++++++++++++++++++
 .../gstreamer1.0-plugins-base_1.22.12.bb      |  1 +
 2 files changed, 38 insertions(+)
 create mode 100644 meta/recipes-multimedia/gstreamer/gstreamer1.0-plugins-base/CVE-2026-18297.patch

diff --git a/meta/recipes-multimedia/gstreamer/gstreamer1.0-plugins-base/CVE-2026-18297.patch b/meta/recipes-multimedia/gstreamer/gstreamer1.0-plugins-base/CVE-2026-18297.patch
new file mode 100644
index 0000000000..9e0481d24c
--- /dev/null
+++ b/meta/recipes-multimedia/gstreamer/gstreamer1.0-plugins-base/CVE-2026-18297.patch
@@ -0,0 +1,37 @@
+From fce1e9e1f5aeb96d16b09f05563537e029277d3b Mon Sep 17 00:00:00 2001
+From: =?UTF-8?q?Sebastian=20Dr=C3=B6ge?= <sebastian@centricular.com>
+Date: Fri, 19 Jun 2026 13:48:16 +0300
+Subject: [PATCH] opusdec: Don't use any channel positions for >64
+channels
+
+We don't support this.
+
+Fixes
+https://gitlab.freedesktop.org/gstreamer/gstreamer/-/work_items/5122
+
+Part-of:
+<https://gitlab.freedesktop.org/gstreamer/gstreamer/-/merge_requests/12067>
+
+Upstream-Status: Backport [https://gitlab.freedesktop.org/gstreamer/gstreamer/-/commit/fce1e9e1f5aeb96d16b09f05563537e029277d3b]
+CVE: CVE-2026-18297
+Signed-off-by: Vijay Anusuri <vanusuri@mvista.com>
+---
+ ext/opus/gstopusdec.c | 2 ++
+ 1 file changed, 2 insertions(+)
+
+diff --git a/ext/opus/gstopusdec.c b/ext/opus/gstopusdec.c
+index 03d061a..c3bfe2f 100644
+--- a/ext/opus/gstopusdec.c
++++ b/ext/opus/gstopusdec.c
+@@ -359,6 +359,8 @@ gst_opus_dec_negotiate (GstOpusDec * dec, const GstAudioChannelPosition * pos)
+     GST_DEBUG_OBJECT (dec, "Using a default of 2 channels");
+     dec->n_channels = 2;
+     pos = NULL;
++  } else if (dec->n_channels > 64) {
++    pos = NULL;
+   }
+ 
+   if (dec->sample_rate == 0) {
+-- 
+2.34.1
+
diff --git a/meta/recipes-multimedia/gstreamer/gstreamer1.0-plugins-base_1.22.12.bb b/meta/recipes-multimedia/gstreamer/gstreamer1.0-plugins-base_1.22.12.bb
index 2eff864022..0f60e79b35 100644
--- a/meta/recipes-multimedia/gstreamer/gstreamer1.0-plugins-base_1.22.12.bb
+++ b/meta/recipes-multimedia/gstreamer/gstreamer1.0-plugins-base_1.22.12.bb
@@ -22,6 +22,7 @@ SRC_URI = "https://gstreamer.freedesktop.org/src/gst-plugins-base/gst-plugins-ba
            file://CVE-2025-47808.patch \
            file://CVE-2025-47806.patch \
            file://CVE-2025-47807.patch \
+           file://CVE-2026-18297.patch \
            "
 SRC_URI[sha256sum] = "73cfadc3a6ffe77ed974cfd6fb391c605e4531f48db21dd6b9f42b8cb69bd8c1"
 
-- 
2.34.1

