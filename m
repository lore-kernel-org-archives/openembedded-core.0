Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.63120.1797898952694765425
 for <openembedded-core@lists.openembedded.org>;
 Mon, 21 Dec 2026 16:22:33 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=R7qVVMOH;
 spf=pass (domain: smile.fr, ip: 209.85.128.52, mailfrom: yoann.congal@smile.fr)
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so2354155e9.2
        for <openembedded-core@lists.openembedded.org>; Mon, 21 Dec 2026 16:22:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1797898951; x=1798503751; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=4nsa3Eccq2NvdxijXsgVA1l1sepYVtgSgoFgxbsA4tI=;
        b=R7qVVMOHnEX+jkeY/D3Xe23ix3Mc0DsqaC5JPf/q/21/kqHk8LUBi6+y+capDpXfgs
         FbO7+1fF5Dtmqqk6wFl07403EIuSWpaX+rmxAax1vrEAuMG4WKAu8XB4NYX0XjnVBoIT
         AOy7EKD2eMgVzMJCCrle6wsuPCWmjJT1qYK/Qcl7+74EfkhoCibWmiWs4Q8XNaxJGHNC
         z+4nyppg6G49VGBaqB00zX+07ZcFJ/DBkJ38w/piXZVTueDR3UGUQ3lahTWTh/ncMMID
         hWXrN39GWRgFpEWvas7aM6AXLvBwk8j08Sd7bWgkv0/JQo7yOIwXnxPQJU0w1nPf+RVc
         aF7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797898951; x=1798503751;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=4nsa3Eccq2NvdxijXsgVA1l1sepYVtgSgoFgxbsA4tI=;
        b=0w97QxS2M3Ldr6fCbmxZgfT3SCiLc7PBJXqv9ho0gZs38rYmb9hpY3Sc5JqynuHNV9
         Vty0whVyDtn9R/2HSkUMKxzTITws+Kl/pPJUm0wqdfdD0zk0Ckqh3veZYx3l+fnS0xMa
         c97HD1T3eMAEKq/ZftqXJOq9OdYgCjLe8p/lg+CXfGC5mfhFa4su4nSBUIdylXBJ2iiR
         TdqAWk5WDZ+IVhonzn3zzxg6gMbzycFO5Q3hv6RGOksypN45A7Fkk4E0cGGhNL0BkE6P
         /UzVBIJwD8FYKmVWTF2dN1Gm/XxE5kormcEDL8tiyPWUAp3bb1K0I3N84Kx7aOBMMgRi
         cVGw==
X-Gm-Message-State: AB4q+uE/ai4aKEsujHqhqtZnYtaOlhyMyZ3lXv2r4M6s7CCKwX+3xWA4
	GFRNpV/hJ+E0+MSCiDnNgmi5a6aqDiMXAzo8Rp6VmDI6KD3VmC6KkMWzJ1/IHt81y656u0Pt6VA
	2WFR5NK0=
X-Gm-Gg: AZFdTZfD25skAQnMVp0hxD7hRxQSPSh2YJMWSZflMRbqB20KT6rUDvny+j6zJD1qlzp
	RHz9/FRIlJR+2QXenVpYrh2bGBr2GhQs/M1Ee0lc7k6sVcicXJrsPmEW7d6a8WaZtRRYNIGqdIm
	+o1n/IknyAbhXCbepckaJpdIOldqigb+Ge5dsqCQsioo3E+pEQqMUGQesXqLv0fMBa6FOQFW4Do
	k25EvrVe+/3nXglRBaPIHtewCj8n7GSBGq0nfXLDKaN2d/DoAPwcGV2NjzOwO/UpR7QSGhr7xM5
	gSzxevhxCxfhWe8Kp+QsvTIeDets6yupyqN8VlrERtrNmGPpA+4Tb8tm6x0ah8MYaQ9l9GfrPig
	T1h/4XK26TAFomvqqYMOJyFsVRfjJ3VOvEcGg8LMilZaIXXxs0nqIDWo9C1HPMLVDKdkCmpsrlU
	PnHqVWpeVDN8yIAKI1r8DrDeS/4dhCM+cRjOTG2xA5fyQOt1y1q5NG8Upl2ZTBDwVuDBJKqnQka
	A1YgbmKVRcyHgSBfjdGpcKlzrymf+/qb7nME4VPWT7l8tPv2JsZ/izESYAXxUNiE/cM94sTWV9N
	++EVgykkPMRdxIGBdIObAAAefDRmedPg6tn9kkET7L+sc52kl6jcse9pn3EywCU6Ghr4hnhFLtu
	i+yudLfclNZ27NrVbFQxKao3KMDwbRLw7GfQJfwXVn36UJAEcqA==
X-Received: by 2002:a05:600c:8b74:b0:4bd:8c0a:3193 with SMTP id 5b1f17b1804b1-4bdcf891579mr6492085e9.9.1797898951210;
        Mon, 21 Dec 2026 16:22:31 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from FRSMI25-LASER.home (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda46c0163sm196721285e9.3.2026.12.21.16.22.30
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 16:22:30 -0800 (PST)
From: Yoann Congal <yoann.congal@smile.fr>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][blacksail 10/34] bluez5: Fix use-after-free in connection_lost
Date: Tue, 22 Dec 2026 01:21:42 +0100
Message-ID: <ec7905e69b83de2cf0295c029b46c373510a82d0.1797898656.git.yoann.congal@smile.fr>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1797898656.git.yoann.congal@smile.fr>
References: <cover.1797898656.git.yoann.congal@smile.fr>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 22 Dec 2026 00:22:34 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253515
Content-Type: text/plain; charset="utf-8"

From: Jinwang Li <jinwang.li@oss.qualcomm.com>

Backport a bug fix for a bluetoothd crash that occurs if the devices
disconnect before the discovery response is received.

Signed-off-by: Jinwang Li <jinwang.li@oss.qualcomm.com>
Signed-off-by: Yoann Congal <yoann.congal@smile.fr>
[YC: upstream commit 7ba11107098869f141890305e88d95559c424bd2]
---
 meta/recipes-connectivity/bluez5/bluez5.inc   |  1 +
 ...ix-use-after-free-in-connection_lost.patch | 43 +++++++++++++++++++
 2 files changed, 44 insertions(+)
 create mode 100644 meta/recipes-connectivity/bluez5/bluez5/0001-avdtp-Fix-use-after-free-in-connection_lost.patch

diff --git a/meta/recipes-connectivity/bluez5/bluez5.inc b/meta/recipes-connectivity/bluez5/bluez5.inc
index 22d50bc23f9..a4dfb3fb696 100644
--- a/meta/recipes-connectivity/bluez5/bluez5.inc
+++ b/meta/recipes-connectivity/bluez5/bluez5.inc
@@ -69,6 +69,7 @@ SRC_URI = "${KERNELORG_MIRROR}/linux/bluetooth/bluez-${PV}.tar.xz \
            file://0001-adapter-restrict-delta-0-RSSI-to-proximity-filters.patch \
            file://0001-gobex-Fix-ABORT-response-being-discarded.patch \
            file://0001-obexd-pbap-Fix-u128_to_string-skipping-data-4.patch \
+           file://0001-avdtp-Fix-use-after-free-in-connection_lost.patch \
            "
 S = "${UNPACKDIR}/bluez-${PV}"
 
diff --git a/meta/recipes-connectivity/bluez5/bluez5/0001-avdtp-Fix-use-after-free-in-connection_lost.patch b/meta/recipes-connectivity/bluez5/bluez5/0001-avdtp-Fix-use-after-free-in-connection_lost.patch
new file mode 100644
index 00000000000..4ef4728722b
--- /dev/null
+++ b/meta/recipes-connectivity/bluez5/bluez5/0001-avdtp-Fix-use-after-free-in-connection_lost.patch
@@ -0,0 +1,43 @@
+From 04fbd4a4e4987f811f733d7602a6697634577161 Mon Sep 17 00:00:00 2001
+From: Jinwang Li <jinwang.li@oss.qualcomm.com>
+Date: Mon, 16 Nov 2026 17:07:19 +0800
+Subject: [PATCH] avdtp: Fix use-after-free in connection_lost
+
+A sink may start reverse discovery when processing a remote stream
+configuration. If the signaling channel disconnects after the stream is
+configured and discovery holds the last setup reference, stream cleanup
+frees that setup before the pending discovery callback runs, causing a
+use-after-free.
+
+Complete discovery with the disconnect error before releasing streams
+so the callback runs while its setup is still valid.
+
+Fixes: 02877c5e98b8 ("a2dp: Add reverse discovery")
+Assisted-by: Claude:claude-sonnet-5
+Upstream-Status: Backport [https://github.com/bluez/bluez/commit/43de1efcb453ec401c2f2ae09682486b4f3e1ff3]
+Signed-off-by: Jinwang Li <jinwang.li@oss.qualcomm.com>
+---
+ profiles/audio/avdtp.c | 4 ++--
+ 1 file changed, 2 insertions(+), 2 deletions(-)
+
+diff --git a/profiles/audio/avdtp.c b/profiles/audio/avdtp.c
+index 56d27b973..b8d9b8e94 100644
+--- a/profiles/audio/avdtp.c
++++ b/profiles/audio/avdtp.c
+@@ -1158,11 +1158,11 @@ static void connection_lost(struct avdtp *session, int err)
+ 	ba2str(device_get_address(session->device), address);
+ 	DBG("Disconnected from %s", address);
+ 
++	finalize_discovery(session, err);
++
+ 	g_slist_foreach(session->streams, (GFunc) release_stream, session);
+ 	session->streams = NULL;
+ 
+-	finalize_discovery(session, err);
+-
+ 	avdtp_set_state(session, AVDTP_SESSION_STATE_DISCONNECTED);
+ 
+ 	avdtp_unref(session);
+-- 
+2.34.1
+
