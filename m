Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.1505.1797377985498184012
 for <openembedded-core@lists.openembedded.org>;
 Tue, 15 Dec 2026 15:39:45 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=USf8B907;
 spf=pass (domain: smile.fr, ip: 209.85.221.50, mailfrom: yoann.congal@smile.fr)
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4a34ffd3e39so851698f8f.0
        for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 15:39:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1797377984; x=1797982784; darn=lists.openembedded.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AYpcCOGe1MXmNb1JrAcwY5tWdJTBcI72OkM/53qZri8=;
        b=USf8B90736czOZSB9UhRNIqbmvtbPKXcjuw6VJT6MinhhPjlC6gSR9XB6Tt6D4ZH6d
         tbCzqBUdpKOf4nsCeatzG/aJw1eHDtoTnMGpVsBEDHnFqrmssYFy/wx5rHtqLEMpAvPz
         ioIuS0EMxk0caNXRVada1fbxL9ZSEESzY02tIZq4L/urDVWY+MD/cguYsgK/s/Cr8qTI
         +v9Es/UB+1nVG4vqORBCoQBp23gjFVu7wbO9ccOf40jxLxi9MUh/POW0/t/LbuhmfAH+
         googhDcFq5nO/xQkci5tz96GyubHIjL1t9X+0bWycwBSqMO0gMBj+LEtb9AV6SqR/xvF
         HmpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797377984; x=1797982784;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AYpcCOGe1MXmNb1JrAcwY5tWdJTBcI72OkM/53qZri8=;
        b=OLiP4nWztiFgE6/2rJ4Nm3zaSoFeihiBL3CBb81NgZkjHBch2mKwTvSquHaxxbSQhL
         TDwBkreZAT7w4I+liTBf94XxtGz3l4aw+Ydf+UMdabr+JnHNT/ecUAOG2G0+5BKCsvAf
         PwWzKKhZsfQT5Ar9VPjo84ZW6QLmNdq9z9aKQqvfR4Ifldoxi1cKznXS5Q8SGgMCrd6u
         fM+L1cLWpo8XcO9G5Uq0TjJBnj+W+HmhJwNhfwlGSrdvXaA9KslpmPNEQxy3RoGJ9oG3
         mm/S5hKNjPqe9QpxKoXxBPEDcC8kyxqqLOzFK7M8Q/bIkNBxYSrOzgtaPQXLxW/Hg4S4
         beSA==
X-Gm-Message-State: AB4q+uFUaG+n1irBL02O92kE9IpPwBv1cb9Kzo3oCJ5gBvcgcVwsSksu
	5cz+9P0wIWIM4fE6UL47C2sB0pGjPHF/XY6Jy/Ig/jAHw1UHJxjuLSiZawPbHExW3n6WfpDxf3h
	ShnUdK/4=
X-Gm-Gg: AZFdTZfplHWRcaX+2WjReh+M2nIk+fjQBPhlHHWM5d1G4cwnD0G57g8xZehdHtXNZs7
	uQkQ1uj8mEz7FLE+ZU9GiTOxzkQ/bfvXd9YQEbFABGXLFpprvM0ViigR+lkmkttdSDzPnWo2CsB
	CkNvUMt3/KY4hrLLoqSifBvg6WsJNMDzilBtz0MJTIiboQyb5ojvDUqWZsbTn2hAA461sabFZyC
	h97niZQo68ZM6GyO35ejJWYt/DRQ5k1BHegJgKWBadgCvReeKNM/e8puX7XeUsR51LYCn8jZ1Ta
	4mr1Baeps5w/vuljRjpvWcR5/DU52x/ItBhtxxOZF7ejV24G2Aad2aYpkOEt6jjDBmiM/CN8PnG
	RVHlPuhyNwNcwcwrxs+5ff8vqFIpF7hGK/f6bVov3xGAaWLLYudURRKxeswebek1biAPrjCUogB
	ur4cmQ0fSMH5VYin5ykzyKcKaodBDzulpG1oWReH7mGU1XAPUo45SzigZFr7IlZoipqL8YYzIKP
	72W3uvdgj3eDou1KowLjXCBokXWEMhHvj8VmiO4Hb1pFeWiXkN4Q8okTwm95Hn2Hdsb02n4tU0q
	bPKcLmYkVPFWCkVCyd37GWSQ+T/E0rQDPSqf0IKDKneNhBxoQL3AZ45hbGwq42aB88nq9GjB4rS
	8GzxSvQMuYmfp62gix2bFGX0K4Cxg5yuqnEkW8BQWjZPpr/3x34VYtP5DgDhlYzheubFGXOo=
X-Received: by 2002:a05:6000:240c:b0:4a2:edb3:5d45 with SMTP id ffacd0b85a97d-4ea7f94e049mr751958f8f.41.1797377983947;
        Tue, 15 Dec 2026 15:39:43 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from FRSMI25-LASER.home (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5ccbf3b0sm1571071f8f.58.2026.12.15.15.39.43
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:39:43 -0800 (PST)
From: Yoann Congal <yoann.congal@smile.fr>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][wrynose 16/78] qemu: fix CVE-2026-3196
Date: Wed, 16 Dec 2026 00:38:11 +0100
Message-ID: <c3b922e5089fc07627c5d1a52185dc7eaaf7cba6.1797373627.git.yoann.congal@smile.fr>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1797373627.git.yoann.congal@smile.fr>
References: <cover.1797373627.git.yoann.congal@smile.fr>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 23:39:51 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252973
Content-Type: text/plain; charset="utf-8"

From: Devansh Patel <devanshp@cisco.com>

This patch applies the upstream stable-10.2 backport for CVE-2026-3196.
The upstream fix commit is referenced in [1], and the public CVE
advisory is referenced in [2]. The individual backported commit links
are recorded in the embedded patch headers when the fix expands to
multiple commits.

[1] https://github.com/qemu/qemu/commit/d84fbf241d0322f19adfbe466c60bed5f50de262
[2] https://nvd.nist.gov/vuln/detail/CVE-2026-3196

Signed-off-by: Devansh Patel <devanshp@cisco.com>
Signed-off-by: Bastien Jauny <bastien.jauny@smile.fr>
Signed-off-by: Yoann Congal <yoann.congal@smile.fr>
---
 meta/recipes-devtools/qemu/qemu.inc           |  1 +
 .../qemu/qemu/CVE-2026-3196.patch             | 96 +++++++++++++++++++
 2 files changed, 97 insertions(+)
 create mode 100644 meta/recipes-devtools/qemu/qemu/CVE-2026-3196.patch

diff --git a/meta/recipes-devtools/qemu/qemu.inc b/meta/recipes-devtools/qemu/qemu.inc
index f40a14db5c0..3f494e11bb3 100644
--- a/meta/recipes-devtools/qemu/qemu.inc
+++ b/meta/recipes-devtools/qemu/qemu.inc
@@ -45,6 +45,7 @@ SRC_URI = "https://download.qemu.org/${BPN}-${PV}.tar.xz \
            file://CVE-2026-48914.patch \
            file://CVE-2026-3195_p1.patch \
            file://CVE-2026-3195_p2.patch \
+           file://CVE-2026-3196.patch \
            "
 # file index at download.qemu.org isn't reliable: https://gitlab.com/qemu-project/qemu-web/-/issues/9
 UPSTREAM_CHECK_URI = "https://www.qemu.org"
diff --git a/meta/recipes-devtools/qemu/qemu/CVE-2026-3196.patch b/meta/recipes-devtools/qemu/qemu/CVE-2026-3196.patch
new file mode 100644
index 00000000000..0c067c1559d
--- /dev/null
+++ b/meta/recipes-devtools/qemu/qemu/CVE-2026-3196.patch
@@ -0,0 +1,96 @@
+From 7fde9475930e90376791e87c5c99dbb7baf18c36 Mon Sep 17 00:00:00 2001
+From: Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
+Date: Fri, 20 Feb 2026 11:40:14 +0200
+Subject: [PATCH] virtio-snd: handle 5.14.6.2 for PCM_INFO properly
+MIME-Version: 1.0
+Content-Type: text/plain; charset=UTF-8
+Content-Transfer-Encoding: 8bit
+
+The section 5.14.6.2 of the VIRTIO spec says:
+
+  5.14.6.2 Driver Requirements: Item Information Request
+
+  - The driver MUST NOT set start_id and count such that start_id +
+    count is greater than the total number of particular items that is
+    indicated in the device configuration space.
+
+  - The driver MUST provide a buffer of sizeof(struct virtio_snd_hdr) +
+    count * size bytes for the response.
+
+While we performed some check for the second requirement, it failed to
+check for integer overflow.
+
+Add also a check for the first requirement, which should limit exposure
+to any overflow, since realistically the number of streams will be low
+enough in value such that overflow is improbable.
+
+CVE: CVE-2026-3196
+Upstream-Status: Backport [https://github.com/qemu/qemu/commit/d84fbf241d0322f19adfbe466c60bed5f50de262]
+
+Cc: qemu-stable@nongnu.org
+Reported-by: 罗铭源 <myluo24@m.fudan.edu.cn>
+Signed-off-by: Manos Pitsidianakis <manos.pitsidianakis@linaro.org>
+Reviewed-by: Michael S. Tsirkin <mst@redhat.com>
+Signed-off-by: Michael S. Tsirkin <mst@redhat.com>
+Message-Id: <20260220-virtio-snd-series-v1-3-207c4f7200a2@linaro.org>
+(cherry picked from commit 61679d7dcfa2dffc8fb115aa19b09e0e7cf5ea5c)
+Signed-off-by: Michael Tokarev <mjt@tls.msk.ru>
+Signed-off-by: Devansh Patel <devanshp@cisco.com>
+---
+ hw/audio/virtio-snd.c | 31 +++++++++++++++++++++++++++----
+ 1 file changed, 27 insertions(+), 4 deletions(-)
+
+diff --git a/hw/audio/virtio-snd.c b/hw/audio/virtio-snd.c
+index eecf3c3de..ede3cd5b8 100644
+--- a/hw/audio/virtio-snd.c
++++ b/hw/audio/virtio-snd.c
+@@ -156,7 +156,7 @@ static virtio_snd_pcm_set_params *virtio_snd_pcm_get_params(VirtIOSound *s,
+ static void virtio_snd_handle_pcm_info(VirtIOSound *s,
+                                        virtio_snd_ctrl_command *cmd)
+ {
+-    uint32_t stream_id, start_id, count, size;
++    uint32_t stream_id, start_id, count, size, tmp;
+     virtio_snd_pcm_info val;
+     virtio_snd_query_info req;
+     VirtIOSoundPCMStream *stream = NULL;
+@@ -182,14 +182,37 @@ static void virtio_snd_handle_pcm_info(VirtIOSound *s,
+     count = le32_to_cpu(req.count);
+     size = le32_to_cpu(req.size);
+ 
+-    if (iov_size(cmd->elem->in_sg, cmd->elem->in_num) <
+-        sizeof(virtio_snd_hdr) + size * count) {
++    /*
++     * 5.14.6.2 Driver Requirements: Item Information Request
++     * "The driver MUST NOT set start_id and count such that start_id + count
++     * is greater than the total number of particular items that is indicated
++     * in the device configuration space."
++     */
++    if (start_id > s->snd_conf.streams
++        || !g_uint_checked_add(&tmp, start_id, count)
++        || start_id + count > s->snd_conf.streams) {
++        error_report("pcm info: start_id + count is greater than the total "
++                     "number of streams, got: start_id = %u, count = %u",
++                     start_id, count);
++        cmd->resp.code = cpu_to_le32(VIRTIO_SND_S_BAD_MSG);
++        return;
++    }
++
++    /*
++     * 5.14.6.2 Driver Requirements: Item Information Request
++     * "The driver MUST provide a buffer of sizeof(struct virtio_snd_hdr) +
++     * count * size bytes for the response."
++     */
++    if (!g_uint_checked_mul(&tmp, size, count)
++        || !g_uint_checked_add(&tmp, tmp, sizeof(virtio_snd_hdr))
++        || iov_size(cmd->elem->in_sg, cmd->elem->in_num) <
++           sizeof(virtio_snd_hdr) + size * count) {
+         /*
+          * TODO: do we need to set DEVICE_NEEDS_RESET?
+          */
+         error_report("pcm info: buffer too small, got: %zu, needed: %zu",
+                 iov_size(cmd->elem->in_sg, cmd->elem->in_num),
+-                sizeof(virtio_snd_pcm_info));
++                sizeof(virtio_snd_pcm_info) * count);
+         cmd->resp.code = cpu_to_le32(VIRTIO_SND_S_BAD_MSG);
+         return;
+     }
