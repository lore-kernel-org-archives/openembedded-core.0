Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.21573.1796912076231649846
 for <openembedded-core@lists.openembedded.org>;
 Thu, 10 Dec 2026 06:14:36 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@kernel.org header.s=k20260515 header.b=BhPP3juV;
 spf=pass (domain: kernel.org, ip: 172.105.4.254, mailfrom: devnull+daniel.turull.ericsson.com@kernel.org)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id C75BC62982;
	Thu, 10 Dec 2026 14:14:34 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796912074;
	b=2bAxwHYI7L+Olaa52J756dl9W8KLOxPbYIKFFU/BRyDMakghvqt5/i/glCAwMcH/RwK2
	 AmSNskJNLJXOY57EglL0YAMOGNyK10c/eYHZbh2RDahq4rLJaNxN0B+Dz64pH/AsTsSCg
	 DS5547hNcHIt6fuuaY6APCs4+gE8ayfaWiqR1JgcmzL81GzKlzGo+8EWq2jCIyHMmKgTt
	 Xv/lJ4LSCvagJS8ASG3eOEYQIhlgqeDqZjfKaua4lGxi11J9v3K4SSIchJ99xUQFXBavj
	 o1a50XHsKhjiXh1xbWMa+DkimSn+9vFjf6VN7vBKmp1ec+K7nd4c6/YRewpPmd/HjRw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796912074;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=E9a1zFD81QxC7PTwhidH4RFemz9aodaQAJQhQ05YWFk=;
	b=0Cw3LLEY8VpUbGyVUugGmxwJYQiW00/TusPum6Sf2UnniylOymex7Lnec67MwjwGjo4E
	 Re19jBwA7m8qfb54BBSmfpHC1Q3GYm5Ek60FzOlfyxUAAabWo54vnqqISS/Davan+EWnR
	 fKeRh3q10/70zuGu8Ymy069ERvAClD8LurdnznpR5pglTPS+qZokCs5wnBy1aOPBpyPT6
	 79IxSrMPc70tt33yZTiJ1AwIEayBR3Qm66LA1lbIVphbIQeCfov65eRhyXNjjQ+gm7/PD
	 cY7kjbhL+iWrBrM1jm6jBM4nM98zlL52OWsK2y7w1j7MNyrySpzTxbQDfV8yDdvkjEQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C81841F00A04;
	Thu, 10 Dec 2026 14:14:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796912074;
	bh=E9a1zFD81QxC7PTwhidH4RFemz9aodaQAJQhQ05YWFk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=BhPP3juVEsV10Fi/zYiry3gz64A2JvaXtF1mbi+xcCmjEjzB0KqfO/g0ZlzIOjosq
	 lEh77q6r9t8HGsJ8S5tY8i6BO7s+GBV7wNSp3dcgoExd0kbL/bzX91f7rBi9a3ozOM
	 iwJiSg4uIdzZkbqTQuWTS3NpqhGGf8KCzC6/bEY2WMoYdrmy8kZRTzfY5KgUAtjtvT
	 CQa8fAJ1u8tFBXmg5BYmM6uSRn67yXabqFItpiO5+VImCr5+YF7NafP7QpjL09wl+u
	 Hz7XN95+JmxKiu5DkCWJZ3hwww0e2+XslOj/Zjn9PusAG1YNtjbZMcYTbE8OdGRUat
	 WLcerOKHK2nSQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 531A552098;
	Thu, 10 Dec 2026 14:14:33 +0000 (UTC)
From: Daniel Turull via B4 Relay <devnull+daniel.turull.ericsson.com@kernel.org>
Date: Thu, 10 Dec 2026 14:14:21 +0000
Subject: [blacksail][PATCH 2/8] busybox: fix CVE-2026-88832
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261210-busybox-cves-v1-2-ad6613d300d8@ericsson.com>
References: <20261210-busybox-cves-v1-0-ad6613d300d8@ericsson.com>
In-Reply-To: <20261210-busybox-cves-v1-0-ad6613d300d8@ericsson.com>
To: openembedded-core@lists.openembedded.org
Cc: Daniel Turull <daniel.turull@ericsson.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796912072; l=3698;
 i=daniel.turull@ericsson.com; s=20261019; h=from:subject:message-id;
 bh=knx9tGVV4grTZfgOihdfM7OMuKUX+Z1WcS/BH3rDZ+4=;
 b=KRxMNN3IW2gqCaYxzepBV1HdZUUkmOLDBGwK0Wl7DpewbnITSPb3MH8tvo3xzF0QZUwPnys8R
 aRKq8M7sYt+AqWKSpmraARH1qfBOBcDnE6djDE2UZtMMdnGOy4+Ennk
X-Developer-Key: i=daniel.turull@ericsson.com; a=ed25519;
 pk=1QF/qsfvjFl7t7iTI/kFZLai0GKLGnc1IqJ5WJopBbY=
X-Endpoint-Received: by B4 Relay for daniel.turull@ericsson.com/20261019
 with auth_id=1240
X-Original-From: Daniel Turull <daniel.turull@ericsson.com>
Reply-To: daniel.turull@ericsson.com
Content-Transfer-Encoding: 7bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 10 Dec 2026 14:14:44 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252523

From: Daniel Turull <daniel.turull@ericsson.com>

Backport patch to fix CVE-2026-88832.

References:
  https://nvd.nist.gov/vuln/detail/CVE-2026-88832

Upstream fix:
  https://github.com/vda-linux/busybox_mirror/commit/9073c1d15c9953c6f1e39145815fc5dccfa6081c

Tested with ptest:
Before: PASSED: 700, FAILED: 0, SKIPPED: 94, ABORTED: 0
After: PASSED: 700, FAILED: 0, SKIPPED: 94, ABORTED: 0

Signed-off-by: Daniel Turull <daniel.turull@ericsson.com>
---
 .../busybox/busybox/CVE-2026-88832.patch           | 52 ++++++++++++++++++++++
 meta/recipes-core/busybox/busybox_1.38.0.bb        |  1 +
 2 files changed, 53 insertions(+)

diff --git a/meta/recipes-core/busybox/busybox/CVE-2026-88832.patch b/meta/recipes-core/busybox/busybox/CVE-2026-88832.patch
new file mode 100644
index 0000000000..4b0dc41ce0
--- /dev/null
+++ b/meta/recipes-core/busybox/busybox/CVE-2026-88832.patch
@@ -0,0 +1,52 @@
+From db6ba3ffc70806adb635c47457699749fab3926d Mon Sep 17 00:00:00 2001
+From: Denys Vlasenko <vda.linux@googlemail.com>
+Date: Mon, 21 Sep 2026 05:34:19 +0200
+Subject: [PATCH] volume_id/romfs: limit the maximum size of label to
+ VOLUME_ID_LABEL_SIZE
+
+function                                             old     new   delta
+volume_id_set_label_string                            71      81     +10
+volume_id_probe_romfs                                 94      97      +3
+------------------------------------------------------------------------------
+(add/remove: 0/0 grow/shrink: 2/0 up/down: 13/0)               Total: 13 bytes
+
+Signed-off-by: Denys Vlasenko <vda.linux@googlemail.com>
+
+CVE: CVE-2026-88832
+Upstream-Status: Backport [https://github.com/vda-linux/busybox_mirror/commit/9073c1d15c9953c6f1e39145815fc5dccfa6081c]
+Signed-off-by: Daniel Turull <daniel.turull@ericsson.com>
+---
+ util-linux/volume_id/romfs.c | 4 ++--
+ util-linux/volume_id/util.c  | 4 ++++
+ 2 files changed, 6 insertions(+), 2 deletions(-)
+
+diff --git a/util-linux/volume_id/romfs.c b/util-linux/volume_id/romfs.c
+index bd74fda8d..475144c43 100644
+--- a/util-linux/volume_id/romfs.c
++++ b/util-linux/volume_id/romfs.c
+@@ -44,8 +44,8 @@ int FAST_FUNC volume_id_probe_romfs(struct volume_id *id /*,uint64_t off*/)
+ 	if (rfs == NULL)
+ 		return -1;
+ 
+-	if (memcmp(rfs->magic, "-rom1fs-", 4) == 0) {
+-		size_t len = strlen((char *)rfs->name);
++	if (memcmp(rfs->magic, "-rom1fs-", 8) == 0) {
++		size_t len = strnlen((char *)rfs->name, VOLUME_ID_LABEL_SIZE);
+ 
+ 		if (len) {
+ //			volume_id_set_label_raw(id, rfs->name, len);
+diff --git a/util-linux/volume_id/util.c b/util-linux/volume_id/util.c
+index b59aa99b2..a2bee28ab 100644
+--- a/util-linux/volume_id/util.c
++++ b/util-linux/volume_id/util.c
+@@ -116,6 +116,10 @@ void volume_id_set_label_string(struct volume_id *id, const uint8_t *buf, size_t
+ {
+ 	unsigned i;
+ 
++	/* Do not overflow label[VOLUME_ID_LABEL_SIZE+1] */
++	if (count > VOLUME_ID_LABEL_SIZE)
++		count = VOLUME_ID_LABEL_SIZE;
++
+ 	memcpy(id->label, buf, count);
+ 
+ 	/* remove trailing whitespace */
diff --git a/meta/recipes-core/busybox/busybox_1.38.0.bb b/meta/recipes-core/busybox/busybox_1.38.0.bb
index bcd7701034..c401a32274 100644
--- a/meta/recipes-core/busybox/busybox_1.38.0.bb
+++ b/meta/recipes-core/busybox/busybox_1.38.0.bb
@@ -62,6 +62,7 @@ SRC_URI = "https://busybox.net/downloads/busybox-${PV}.tar.bz2;name=tarball \
            file://CVE-2026-38754.patch \
            file://CVE-2026-136411.patch \
            file://CVE-2026-88830.patch \
+           file://CVE-2026-88832.patch \
            "
 SRC_URI:append:libc-musl = " file://musl.cfg"
 SRC_URI:append:x86-64 = " file://sha_accel.cfg"

-- 
2.43.0


