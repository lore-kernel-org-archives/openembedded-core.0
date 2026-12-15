Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.1515.1797377985057055519
 for <openembedded-core@lists.openembedded.org>;
 Tue, 15 Dec 2026 15:39:45 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=TtxDzlb+;
 spf=pass (domain: smile.fr, ip: 209.85.221.47, mailfrom: yoann.congal@smile.fr)
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-498f5fa4f70so1044084f8f.0
        for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 15:39:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1797377983; x=1797982783; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=aTkfxxXlysl+cEHGW+cL1Vkwq9anaJwVMR7g8B6V3fk=;
        b=TtxDzlb+kyvFWuiOxigdXoJ66GtMfEvT9M0T4KX2+4UihmE0Nfyc/GvstwMkTIsqt+
         c5upaIY8Vjt4bt7zUwOXlCequ7TnmdoDX9oRIjPfQG4lTpwHn5J0uK1w8mx7grtcMpVK
         n66iq2ClME4YFTTCU5wyh05POtCm9eNWRp7XC36v6PsJRy0LhURIzAy/Af1B2PXicgjL
         U+prb+Nv2rmBRnFkugRSIzoHhXqKXO+a3K+QodqHFO2735RSruub3Ao2eYi9CX1/susE
         /ZENixL3DEum64zYEYn32iu6RVyW7rZijWICYMpiBwOoy4gYCgJip+0vrGW/TsxBn7K0
         xfAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797377983; x=1797982783;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=aTkfxxXlysl+cEHGW+cL1Vkwq9anaJwVMR7g8B6V3fk=;
        b=O1UZAaLV6AOEhCC8WLL0cEP+uCjizUhx96pHno/Eq2r+2R6D/oRx0j45uqGQGf2bDY
         g91/kOX+UY9LU9X5nCgIBL7RXp5pgokv+DCE33jibuGzvyztySDFJmQQSFnCr0TA3ygj
         ogTQ0QelU8Jwn4WaWd7PZPTZNvX1yDKfP7y+N/l1wkD45ISJ8rgedeaNPZqkWZS529U6
         HHCsKObhsPb53B/Zk5E+dMjByqKhYhF3PSlY5o9PVfL8At5c8gRmO943feOfxo0y6S29
         l9M5X756XEG8qs+umA0uzMB1XQ2RpIsp4+DSmnOb3zf85J5axuaHgQeqcwYwfzvYZwWP
         a5hA==
X-Gm-Message-State: AB4q+uHrx8P+Wsk/YD4G83pbzx2icCEylEYvm82X2swS9ioUGSc/aFQ6
	lQU/5dzPiEZ90CCWwsYLZ5kRRUo0UaCVc69BSdndfMNB7R2Vxk5qvvRznWFo8ghdPgsXzAZNRFL
	0EqGrYu8=
X-Gm-Gg: AZFdTZfz1MmujV2UEsOHttFZNeeOnrCB1490m5I52NrDMSq4aEHG4hBTwJQqgN4uLWx
	xUmYQFkXzLMqBrLxylGxOJfi3Du7/apR+AASKUkch0BO7tey/UywJjE1Q5k6ip27NQML/amLUEw
	ebwb5ZgRpdpJ8ZquT4/m/mceF6MGyigopIAGRo57VKr8Dw1fD+UMashH6UGYpvS1x6QJ9YCzwCd
	9om7R6rU7IoS1va8S7kwV4kL0apsJjozNcI7zHbGiptTDisFjZAPM2PK2T3mgXmX03pdGMeqZ5g
	k9pddHJdmNA0eOur+sPgZUsm3aUffeGAwUrKpk1PJS2dYL8IuoswkI5kgDyTJvWaIF1yIPigN+x
	tVORVo2P+83Gd7JbcAJx/XXphd426EFlzgOFiasRKM38xbU4EnqlXs7aTBwFjcw9BnjzrLXv7aP
	TUHPebGSQIBrnfBMg2QNa2XlwwF1B4HSqUy2vJeXuYAvyosuhasINJyMTsoPxU8QN7/XUIEym8w
	4sAPA3AupNpmdAlMiAT023ZIie8PGoh2B1r1ZTurbrALi7Eac/KUwXpSxhafia/TodB31QJvyme
	6qhQNgf564OTDzKBvBsyIihGauXUYKAyvmNIOVAmK2efRqzkiBJO0vyOixi5sa5w6X+wuKsdZeC
	inMfqcRBALmLlm6KmrnEAE56G+FBoDAY6dX8zrP62DHU+dNgpMA==
X-Received: by 2002:a5d:6f0b:0:b0:4e4:64f9:46d6 with SMTP id ffacd0b85a97d-4ea7fc2c8a1mr717605f8f.49.1797377983466;
        Tue, 15 Dec 2026 15:39:43 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from FRSMI25-LASER.home (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5ccbf3b0sm1571071f8f.58.2026.12.15.15.39.43
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:39:43 -0800 (PST)
From: Yoann Congal <yoann.congal@smile.fr>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][wrynose 15/78] qemu: fix CVE-2026-3195
Date: Wed, 16 Dec 2026 00:38:10 +0100
Message-ID: <2127f1343d3c42d9ee1d6aa5193322a4c8ed2a07.1797373627.git.yoann.congal@smile.fr>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1797373627.git.yoann.congal@smile.fr>
References: <cover.1797373627.git.yoann.congal@smile.fr>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 23:39:51 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252972
Content-Type: text/plain; charset="utf-8"

From: Devansh Patel <devanshp@cisco.com>

This patch applies the upstream stable-10.2 backport for CVE-2026-3195.
The upstream fix commit is referenced in [1], and the public CVE
advisory is referenced in [2]. The individual backported commit links
are recorded in the embedded patch headers when the fix expands to
multiple commits.

[1] https://github.com/qemu/qemu/commit/a730f98a7a199706c44dd86a39d961e80e2ad18f
[2] https://nvd.nist.gov/vuln/detail/CVE-2026-3195

Signed-off-by: Devansh Patel <devanshp@cisco.com>
Signed-off-by: Bastien Jauny <bastien.jauny@smile.fr>
Signed-off-by: Yoann Congal <yoann.congal@smile.fr>
---
 meta/recipes-devtools/qemu/qemu.inc           |  2 +
 .../qemu/qemu/CVE-2026-3195_p1.patch          | 48 ++++++++++++++++
 .../qemu/qemu/CVE-2026-3195_p2.patch          | 55 +++++++++++++++++++
 3 files changed, 105 insertions(+)
 create mode 100644 meta/recipes-devtools/qemu/qemu/CVE-2026-3195_p1.patch
 create mode 100644 meta/recipes-devtools/qemu/qemu/CVE-2026-3195_p2.patch

diff --git a/meta/recipes-devtools/qemu/qemu.inc b/meta/recipes-devtools/qemu/qemu.inc
index 6a217cdaeba..f40a14db5c0 100644
--- a/meta/recipes-devtools/qemu/qemu.inc
+++ b/meta/recipes-devtools/qemu/qemu.inc
@@ -43,6 +43,8 @@ SRC_URI = "https://download.qemu.org/${BPN}-${PV}.tar.xz \
            file://CVE-2025-14876_p2.patch \
            file://0012-linux-user-Check-if-RESOLVE_CACHED-flag-is-defined-b.patch \
            file://CVE-2026-48914.patch \
+           file://CVE-2026-3195_p1.patch \
+           file://CVE-2026-3195_p2.patch \
            "
 # file index at download.qemu.org isn't reliable: https://gitlab.com/qemu-project/qemu-web/-/issues/9
 UPSTREAM_CHECK_URI = "https://www.qemu.org"
diff --git a/meta/recipes-devtools/qemu/qemu/CVE-2026-3195_p1.patch b/meta/recipes-devtools/qemu/qemu/CVE-2026-3195_p1.patch
new file mode 100644
index 00000000000..e4037a3a389
--- /dev/null
+++ b/meta/recipes-devtools/qemu/qemu/CVE-2026-3195_p1.patch
@@ -0,0 +1,48 @@
+From 3e37ca953a3da622e96f85912e162d22a7b11c1d Mon Sep 17 00:00:00 2001
+From: Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
+Date: Fri, 20 Feb 2026 11:40:15 +0200
+Subject: [PATCH] virtio-snd: fix max_size bounds check in input cb
+
+In 98e77e3d we calculated the max size and checked that each buffer is smaller than it.
+
+We neglected to subtract the size of the virtio_snd_pcm_status header
+from the max size, and max_size was thus larger than the correct value,
+leading to potential OOB writes.
+
+If the buffer cannot fit the header or can fit only the header, return
+the buffer immediately.
+
+CVE: CVE-2026-3195
+Upstream-Status: Backport [https://github.com/qemu/qemu/commit/a730f98a7a199706c44dd86a39d961e80e2ad18f]
+
+Cc: qemu-stable@nongnu.org
+Fixes: 98e77e3dd8dd6e7aa9a7dffa60f49c8c8a49d4e3 ("virtio-snd: add max size bounds check in input cb")
+Reported-by: DARKNAVY <vr@darknavy.com>
+Signed-off-by: Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
+Reviewed-by: Michael S. Tsirkin <mst@redhat.com>
+Signed-off-by: Michael S. Tsirkin <mst@redhat.com>
+Message-Id: <20260220-virtio-snd-series-v1-4-207c4f7200a2@linaro.org>
+(cherry picked from commit bcb53328aa70023f1405fade4e253e7f77567261)
+Signed-off-by: Michael Tokarev <mjt@tls.msk.ru>
+Signed-off-by: Devansh Patel <devanshp@cisco.com>
+---
+ hw/audio/virtio-snd.c | 6 ++++++
+ 1 file changed, 6 insertions(+)
+
+diff --git a/hw/audio/virtio-snd.c b/hw/audio/virtio-snd.c
+index 9101560f3..d07b2614d 100644
+--- a/hw/audio/virtio-snd.c
++++ b/hw/audio/virtio-snd.c
+@@ -1253,6 +1253,12 @@ static void virtio_snd_pcm_in_cb(void *data, int available)
+             }
+ 
+             max_size = iov_size(buffer->elem->in_sg, buffer->elem->in_num);
++            if (max_size <= sizeof(virtio_snd_pcm_status)) {
++                return_rx_buffer(stream, buffer);
++                continue;
++            }
++            max_size -= sizeof(virtio_snd_pcm_status);
++
+             for (;;) {
+                 if (buffer->size >= max_size) {
+                     return_rx_buffer(stream, buffer);
diff --git a/meta/recipes-devtools/qemu/qemu/CVE-2026-3195_p2.patch b/meta/recipes-devtools/qemu/qemu/CVE-2026-3195_p2.patch
new file mode 100644
index 00000000000..b17803387d5
--- /dev/null
+++ b/meta/recipes-devtools/qemu/qemu/CVE-2026-3195_p2.patch
@@ -0,0 +1,55 @@
+From ee0153e8c5bfd59afade37cad98e84d4d7d547a0 Mon Sep 17 00:00:00 2001
+From: Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
+Date: Fri, 20 Feb 2026 11:40:16 +0200
+Subject: [PATCH] virtio-snd: tighten read amount in in_cb
+
+The amount of bytes to read passed to AUD_read() should never surpass
+the maximum available buffer length. Tighten the current amount by
+MIN(<amount>, max_size - <existing size>).
+
+CVE: CVE-2026-3195
+Upstream-Status: Backport [https://github.com/qemu/qemu/commit/298986525140149bd749c236c17cfbb507c69e23]
+
+Cc: qemu-stable@nongnu.org
+Fixes: 98e77e3dd8dd6e7aa9a7dffa60f49c8c8a49d4e3 ("virtio-snd: add max size bounds check in input cb")
+Reported-by: DARKNAVY <vr@darknavy.com>
+Signed-off-by: Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
+Reviewed-by: Michael S. Tsirkin <mst@redhat.com>
+Signed-off-by: Michael S. Tsirkin <mst@redhat.com>
+Message-Id: <20260220-virtio-snd-series-v1-5-207c4f7200a2@linaro.org>
+(cherry picked from commit 7994203bb1b83a6604f3ab00fe9598909bb66164)
+Signed-off-by: Michael Tokarev <mjt@tls.msk.ru>
+Signed-off-by: Devansh Patel <devanshp@cisco.com>
+---
+ hw/audio/virtio-snd.c | 10 ++++++----
+ 1 file changed, 6 insertions(+), 4 deletions(-)
+
+diff --git a/hw/audio/virtio-snd.c b/hw/audio/virtio-snd.c
+index d07b2614d..eecf3c3de 100644
+--- a/hw/audio/virtio-snd.c
++++ b/hw/audio/virtio-snd.c
+@@ -1238,7 +1238,7 @@ static void virtio_snd_pcm_in_cb(void *data, int available)
+ {
+     VirtIOSoundPCMStream *stream = data;
+     VirtIOSoundPCMBuffer *buffer;
+-    size_t size, max_size;
++    size_t size, max_size, to_read;
+ 
+     WITH_QEMU_LOCK_GUARD(&stream->queue_mutex) {
+         while (!QSIMPLEQ_EMPTY(&stream->queue)) {
+@@ -1264,10 +1264,12 @@ static void virtio_snd_pcm_in_cb(void *data, int available)
+                     return_rx_buffer(stream, buffer);
+                     break;
+                 }
++                to_read = stream->params.period_bytes - buffer->size;
++                to_read = MIN(to_read, available);
++                to_read = MIN(to_read, max_size - buffer->size);
+                 size = AUD_read(stream->voice.in,
+-                        buffer->data + buffer->size,
+-                        MIN(available, (stream->params.period_bytes -
+-                                        buffer->size)));
++                                buffer->data + buffer->size,
++                                to_read);
+                 if (!size) {
+                     available = 0;
+                     break;
