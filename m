Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.6602.1796809645369175149
 for <openembedded-core@lists.openembedded.org>;
 Wed, 09 Dec 2026 01:47:26 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@bootlin.com header.s=dkim header.b=KYDV5Sxo;
 spf=pass (domain: bootlin.com, ip: 185.246.84.56, mailfrom: mathieu.dubois-briand@bootlin.com)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 1F5F81A19DF
	for <openembedded-core@lists.openembedded.org>; Wed,  9 Dec 2026 09:47:23 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id E12D2601DE
	for <openembedded-core@lists.openembedded.org>; Wed,  9 Dec 2026 09:47:22 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 8328B11ED0891;
	Wed, 09 Dec 2026 10:47:21 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796809642; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding; bh=rKHb+Za/rvlqSCyraDdHXVqV080RURsz0vomXpSswto=;
	b=KYDV5SxowVaRilv/29mqAfMQsSeDmILuTFuX95MV/gq3qzT1CtHD4JRtyeVW9LR2cyc+e3
	MKXc6FiOReV1O70FjXmz6ixtpn8dQOqK8fAU5j8mzMq9+j25lmpaCbAYkOZXLQxMRgMofQ
	vP/aJIXl2QsHwMZgVbuH3VVMDZ3q8FfrmcDUapeTZTQFmRsDKsDWefoOIGlontO1NtjhNd
	I8qXqdc1Wj8adQJmqHXieiXZXCyo3TQc1UiWIQqalFpVNEbVYmbKyTKeRiT3Fbgj0Uxl89
	Tb8DPIuc1ppWKRJFSAvJwKu4Qb5JZhi1hiXjUZuSKDKyJltdkNEchZibZU7Zmw==
From: Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
Date: Wed, 09 Dec 2026 10:47:07 +0100
Subject: [PATCH] Revert "python3: ptest: skip flaky
 test_shutdown_no_wait_max_tasks_gh119592"
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261209-mathieu-bug-16466-v1-1-e6a5fe275c5f@bootlin.com>
X-B4-Tracking: v=1; b=H4sIAJojGWsC/x3MPQqAMAxA4atIZgO22KBeRRyiRs3gD60VQby7x
 fEb3nsgiFcJ0GQPeLk06L4lmDyDYeFtFtQxGWxhydiixpXPRSViH2c0VBIhk+XSuMlVjiF1h5d
 J7//Zdu/7Aeq/tSFjAAAA
X-Change-ID: 20261209-mathieu-bug-16466-a62a415f585a
To: openembedded-core@lists.openembedded.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796809641; l=1636;
 i=mathieu.dubois-briand@bootlin.com; s=20241219; h=from:subject:message-id;
 bh=Lso2adBAqrsiOV3PcIPj7eqoCCVD2MOXDzylrlNPitc=;
 b=ezeVaboHYYhnZoEI8HE4wOGgn/e36g4mbMZVSesBfrTWvFa8n0eIQWSagNHyaEzvvFG0vatko
 nPnmoKrD3l2AcUSl9DwhzfIF4Ghko+GFHWkBmHQwHutjKhvohh6U3of
X-Developer-Key: i=mathieu.dubois-briand@bootlin.com; a=ed25519;
 pk=1PVTmzPXfKvDwcPUzG0aqdGoKZJA3b9s+3DqRlm0Lww=
X-Last-TLS-Session-Version: TLSv1.3
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 09:47:33 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252353

This reverts commit e00e7b070ad5649e382ba9160b2994edf48a02c1.

A fix for the test was merged in python 3.15.

[YOCTO #16466]

Signed-off-by: Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
---
 meta/recipes-devtools/python/python3_3.15.2.bb | 11 -----------
 1 file changed, 11 deletions(-)

diff --git a/meta/recipes-devtools/python/python3_3.15.2.bb b/meta/recipes-devtools/python/python3_3.15.2.bb
index 6eb7416375e8..bc273ea0ed5b 100644
--- a/meta/recipes-devtools/python/python3_3.15.2.bb
+++ b/meta/recipes-devtools/python/python3_3.15.2.bb
@@ -273,17 +273,6 @@ SKIPPED_TESTS += " \
     --ignore test.test_asyncio.test_taskgroups.TestTaskGroup.test_taskgroup_23 \
 "
 
-# Intermittent failure under load - this concurrent.futures ProcessPool test
-# starts a worker and expects it to be stranded within a 30s thread-join
-# timeout. On loaded autobuilder hosts under QEMU emulation (seen on
-# qemuriscv64) the worker process is slow to start, the managed queue get()
-# times out and the join exceeds 30s. Upstream test is timing-sensitive
-# (CPython gh-119592).
-# Bugzilla YP 16466
-SKIPPED_TESTS += " \
-    --ignore test_shutdown_no_wait_max_tasks_gh119592 \
-"
-
 # Intermittent failure under load - these are all timer tests.
 # test_timerfd_TFD_TIMER_ABSTIME was observed failing in Bugzilla YP 15743.
 # test_timerfd_ns_TFS_TIMER_ABSTIME was observed failing in Bugzilla YP 16470.

---
base-commit: da52530003a2467399bf7e15951692d2cf2c1206
change-id: 20261209-mathieu-bug-16466-a62a415f585a

Best regards,
-- 
Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>

