Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.22381.1798176758252276133
 for <openembedded-core@lists.openembedded.org>;
 Thu, 24 Dec 2026 21:32:38 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=Lyx1ddko;
 spf=pass (domain: gmail.com, ip: 74.125.82.178, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso4767774eec.0
        for <openembedded-core@lists.openembedded.org>; Thu, 24 Dec 2026 21:32:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798176758; x=1798781558; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=rjDm8RPY8HmT+kKc9ccIbRXtoWB1kYl5z78wbh0kzHg=;
        b=Lyx1ddkobZaYPOhWnKRN8x2j40ZQbJLmjQtmZR7xESKCyziBOkzdScKl0iNOaAQdGC
         9P0ulfxKi4sZ146CnCCPg3hsBSxza2VI+8UHpEyBZ/HLHCtcxx/dpdDQLpfm6nEZJYZh
         ktOQ20AiTiE75q4cV9z107lpKc08ymganz+DqMYVZARgSCXwU+/yksn0LBbpTFNzLRbk
         6XjGQpDrlM6uNn8CNln65lEnKILtWYjyc6S0tD4T3Pkx92lPffYfF51loC4uDRC6Fr4f
         xlWTKa0LWHriUkcd8pLgMgolNbtphaopoeR95c/LrQErxtPS0wnLpsn9g7/QubPQm1+R
         6vug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798176758; x=1798781558;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rjDm8RPY8HmT+kKc9ccIbRXtoWB1kYl5z78wbh0kzHg=;
        b=mhtsgKBmqWn1qCRcEG7qe2lujZpynMuB5dtGgTaXeddmvFlBOukgB5vtkf0pOAmi+2
         yfZIK97vy7sPX3ITdv3fHpauQhjrl8jwDPkZ9cONVzN74ANtdyfn41Bf8cxv7QA384nN
         JZTjAq6aezKbw/0okrFYiDGpA0eeLJzOO2QkvCvNoLJeppu7Hd2LnE3ipS7/Jp5DqkvG
         4Nxwp2qOmhc//6iTQxrzZqYIp18ZfsoxouYBRIzndo0Mt0nykVvX1+ZFhYs8SeanmU26
         dLMJrrFxeviTOVvoct3lZcyACkCjpgrtLBWZ3F0HoDep2DU0jAtWVD0CXOirDTCg+pMn
         8D9g==
X-Gm-Message-State: AB4q+uE/TY6q88AiOHrzTzGor+xgqapbEvfbUNaQUyBptwHQZbXU2VN0
	Pp/RRb1ciyVMqzvcLiCIZOQDljw3CFVt35UkgnaoCUir1wwjufOPzisIACp09IkEv2Frwg==
X-Gm-Gg: AZFdTZfFprxAHQJVpMfleNtGp82cWSohaqJs0SPrrr7CZEv7w4qcC+Ydckpk6uDVJ/K
	YKEE9L/hup3yklrCkXrJPqt0QsXZHkgQhbK3nErSks19U46E7HUPiv2B/jI9eWpjOp/Re92QDOq
	OoOfBL6ZSYzaLRgQlV/fH1n95po7vrlsFaWVs/NP7M3bINB3lWEFrRSxEFlZhNZ1Ff9ConYq/x3
	ZKlNa5EOUIaNEfPjUmiC4/8cA26vg9wUQ1IbZNvZ5ve2uAsvBMRvHsoEsc4WxcsDtlSkEIGb2Je
	Jj6eBG6X6VdajCLegJwo1scn6ekfsBRko6l5AfpaDkovjycJA0dVntTDthCaQ2Qy95Qh2JDVegJ
	wiDgU+Xg35FQ84uTyqCquEmQPNA9or2O/nU+Dtkuyub+txSr58BIHOXx/7nT0ZaEgvIvdnrelgZ
	xGofJTPUNMasB2kKVlHnliy8wkuLrV+vqpxQgzlu4/UlMGTJBA0PXq8Q047KYLDfBIWLoWUMFfL
	R61cp3rf+Ld9iDTa+cPY/vfmKD+heYsxdBxh1ZQgqU7snbW2TX6frpgSim/KSWSHpucOr3iPjbu
	2PYxtvn4I5dii//raZzWuGX3p9B0X1mSvaKXhEXX0HxE70UZVp43ZWfIE2UPFeGzh5wlZpcRY2u
	uvVShJ39q4YpApSnrpKnJhf9Tdp65WUQgolF+e0FpTeXGDSi+LKJqX02WC9IRyQyMpSu+L4czYC
	WeOpux91bfxn3a1oEgymxhFDL6Lu4QGjpKuHvZm10BjfmPHuKYKv+YVDq/GxuBllFfwJgyj5qld
	+j83EuV7uNDOMl5N2rzUUQBQIOxNfbfnPWxJ+gOrspkeUnw2p1ll9a9D6H9k1YQYxo155TDASIm
	BjTK3CNwsfjrg+CErbb2DVBZhA==
X-Received: by 2002:a05:7300:7309:b0:386:c4f1:bbdb with SMTP id 5a478bee46e88-38b278cfd7emr15598532eec.21.1798176757490;
        Thu, 24 Dec 2026 21:32:37 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d2b40ce42sm5920863eec.14.2026.12.24.21.32.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 21:32:36 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-core@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [PATCH 1/2] libsoup: Fix hsts-test failing at the start of a second
Date: Thu, 24 Dec 2026 21:32:31 -0800
Message-ID: <20261225053232.3173836-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.98.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 25 Dec 2026 05:32:42 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253662
Content-Type: text/plain; charset="utf-8"

/hsts/expire failed on qemuarm64 with "Unexpected status 200 OK
(expected 301 Moved Permanently)". libsoup sets the expiry of an HSTS
policy from the precise clock but checks it with time(), which can lag by
one kernel tick, so an expired policy can look valid. Use the precise
clock for the check too.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 ...he-same-clock-to-set-and-check-expir.patch | 42 +++++++++++++++++++
 meta/recipes-support/libsoup/libsoup_3.8.1.bb |  1 +
 2 files changed, 43 insertions(+)
 create mode 100644 meta/recipes-support/libsoup/libsoup/0002-date-utils-Use-the-same-clock-to-set-and-check-expir.patch

diff --git a/meta/recipes-support/libsoup/libsoup/0002-date-utils-Use-the-same-clock-to-set-and-check-expir.patch b/meta/recipes-support/libsoup/libsoup/0002-date-utils-Use-the-same-clock-to-set-and-check-expir.patch
new file mode 100644
index 0000000000..8b5ebb973f
--- /dev/null
+++ b/meta/recipes-support/libsoup/libsoup/0002-date-utils-Use-the-same-clock-to-set-and-check-expir.patch
@@ -0,0 +1,42 @@
+From 677e6318ee7a6d15b151c5ac96192e3722b99ef3 Mon Sep 17 00:00:00 2001
+From: Khem Raj <raj.khem@gmail.com>
+Date: Thu, 24 Dec 2026 14:49:13 -0800
+Subject: [PATCH] date-utils: Use the same clock to set and check expiry
+
+HSTS policies set their expiry from g_date_time_new_now_utc(), which
+reads the precise realtime clock.  soup_date_time_is_past() compares it
+with time(), which in glibc reads the coarse clock and can lag by up to
+one kernel tick.  Right after a second starts, time() can still return
+the previous second, so an expired policy looks valid.
+
+/hsts/expire sets a policy with a max-age of 2 seconds and checks it
+after 3 seconds.  Both times are truncated to seconds, so if the policy
+is set within the first tick of a second the test can fail:
+
+  hsts-test.c:134:session_get_uri: Unexpected status 200 OK (expected
+  301 Moved Permanently)
+
+Use g_get_real_time() for the check.  With the policy set at the start of
+a second and time() lagging by 4 ms (HZ=250), the test fails 10 times out
+of 10 without this change and passes 10 times out of 10 with it.
+
+Upstream-Status: Submitted [https://gitlab.gnome.org/GNOME/libsoup/-/merge_requests/599]
+
+Signed-off-by: Khem Raj <raj.khem@gmail.com>
+---
+ libsoup/soup-date-utils.c | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/libsoup/soup-date-utils.c b/libsoup/soup-date-utils.c
+index 71160e7..df3251f 100644
+--- a/libsoup/soup-date-utils.c
++++ b/libsoup/soup-date-utils.c
+@@ -43,7 +43,7 @@ soup_date_time_is_past (GDateTime *date)
+ 	if (g_date_time_get_year (date) < 2025)
+ 		return TRUE;
+ 
+-	return g_date_time_to_unix (date) < time (NULL);
++	return g_date_time_to_unix (date) < g_get_real_time () / G_USEC_PER_SEC;
+ }
+ 
+ /**
diff --git a/meta/recipes-support/libsoup/libsoup_3.8.1.bb b/meta/recipes-support/libsoup/libsoup_3.8.1.bb
index 089864a028..0d652ff8ad 100644
--- a/meta/recipes-support/libsoup/libsoup_3.8.1.bb
+++ b/meta/recipes-support/libsoup/libsoup_3.8.1.bb
@@ -15,6 +15,7 @@ SRC_URI[archive.sha256sum] = "5013dcef9136f6f861e6529fca578af50c1f52a39219027fb5
 
 SRC_URI += "file://run-ptest \
             file://0001-tests-ssl-test-Accept-partial-input-when-the-client-.patch \
+            file://0002-date-utils-Use-the-same-clock-to-set-and-check-expir.patch \
             "
 
 PROVIDES = "libsoup-3.0"
