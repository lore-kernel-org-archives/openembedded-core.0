Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.1514.1797377992325963221
 for <openembedded-core@lists.openembedded.org>;
 Tue, 15 Dec 2026 15:39:52 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=Rckq+c36;
 spf=pass (domain: smile.fr, ip: 209.85.221.54, mailfrom: yoann.congal@smile.fr)
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-492fcbfaa88so889710f8f.3
        for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 15:39:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1797377991; x=1797982791; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=4GfySUKzoLB5tLBt03uFhvP5SeAtCs1/acl8o9vYvY8=;
        b=Rckq+c36C7fTKjHchgfLBnvbdzkHoU+Vldh8xTWrZp7NALGS0LhdxGGfqbR8VnHV4/
         1fPSInWDRgESvlYzLdXFGu+uSUtSH1ofceqfKmMjxGrix/GB7BeHmzEUPXe6AShGHJBR
         o5YKkripPQVL4cJM5NjKp+JI4U1DafJu+MOoh6E3u+5kxlJNUXVeqcvndFbzr07YYQoA
         jrhfUkE2iO+PfHqgGwGHeOcLez+sGHoNnqjqkxT/JE8tNZ9XVQzWI/vEB/opXOQeknY0
         5TN9ypEH6u3krI6qfQCtRYs7O+Is1tyBeZb0VEgP8vj5aNai/rkOL5MusMBTrB/ifEMG
         yAhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797377991; x=1797982791;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=4GfySUKzoLB5tLBt03uFhvP5SeAtCs1/acl8o9vYvY8=;
        b=yT0n+CNHAdpXo02FX7kRzv6pMnsq2we4cx86jI7SHlOEqrE21jR1L+Fmij22TwqFqv
         so5mrTpJfrxMRzuWEUENq3HwRSSQVSH7o6rHlKVWXlAEUKUpcEUePb2PcpjJavxk0xsZ
         qpJ6u+nqPDXFhKkgVLJexx6v99lDwZW/q9JLuP10AdjR9L/UNwelmLeyz58XurHrpm5Q
         7eNgvFTxvysi6O5Z//f1Gz4CIFUKA5xJujdMfGvX2x/m3PsVW1gQ3t92RhvcG3ahzFv2
         QU3i+XIfIFZO89+FOzLj204c6lF+gT6AMGsb2Osjq0KfjGlkVMPs59J/nQd2N6DaEo7e
         TPww==
X-Gm-Message-State: AB4q+uHGyGVVo6i2vcB7XY6c2YfASj8oNhyCZPDJ8ccaIc/qXY0BI8ls
	5XlcSWqQRq6V2IUmQ2yXurUrnzQtQ2mShzIYF+Pv9d6MfVRVv2+nzA7kzt3LbafGP1G2yN+3uwN
	bdpRp9ew=
X-Gm-Gg: AZFdTZdvx1donY/3URF7uq3YmEHq7yNUl0UtYEpG6dW9liiymS9yYwXlftfewu2O1hF
	mfVb8GxpYIMnr67ISuUIYPv9uVRVLWX875R+NFrlN669mQ+4LeLPpXEjnLP71ZNJNh0mLmMzvS6
	cr3224To/mz12/ztnQzSEn+olXbYE1JEX6WTfA+1bMcXgz25YB6iMudJtWIDOuV/17l7AtL7tJ1
	veCbiOr7iknBCh0pP2ygN5N0+EaK9K/RapwlHLx1ujBkkn1d0NL9Dr7ar0+fpigd2xuWG9d3uVw
	cB5TvHQI6ai2Z1nXdnRJ9E0pCzHLCJYIsid3D3CSOwYGbHHMR3sPN1Foh4oCMs7m3kMPSPY7o+G
	C/+3Wgz6TjTj6fwc56gjO1Ipt077UrFmIjABXpfC5FV/MkENqIr/oPM++izpWb1wamisYJ6q9AM
	bgs0uYgmuX4MvyKersTETtXkjBRHtKEgV1N34WLd13KPl+JHxUGrjm2eakqkIPD1cql/r7Qc4u0
	IHQLxMZGiQap4QZgw6JBTbP1FQ1l8C5HrDUF1Xf0N4LQ4GssRziCM9CWKyhfAHrJBoVwUKcsFG3
	1/Mk2k5tcg13f01a6IP8RxxUPePxShENc2XEHIlNvYxKk33j7pbEWU9TU7jd6pgF/fIK783Y9ir
	8cbghO+3oJXxxi8Jlyo8e/u55ppybTi9+oZKmk9ow8Hov2DXskQ4IHVV87oa2pCKZUgo7Kds=
X-Received: by 2002:a05:6000:144d:b0:492:820d:1e with SMTP id ffacd0b85a97d-4ea7ebdc916mr678387f8f.11.1797377990852;
        Tue, 15 Dec 2026 15:39:50 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from FRSMI25-LASER.home (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5ccbf3b0sm1571071f8f.58.2026.12.15.15.39.50
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:39:50 -0800 (PST)
From: Yoann Congal <yoann.congal@smile.fr>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][wrynose 29/78] ffmpeg: fix CVE-2026-75143
Date: Wed, 16 Dec 2026 00:38:24 +0100
Message-ID: <a123355fe810bf6368b4d040198dcf11cdd122e2.1797373627.git.yoann.congal@smile.fr>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1797373627.git.yoann.congal@smile.fr>
References: <cover.1797373627.git.yoann.congal@smile.fr>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 23:39:53 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252986
Content-Type: text/plain; charset="utf-8"

From: Abhishek Bachiphale <Abhishek.Bachiphale@windriver.com>

Heap buffer overflow vulnerability in the RIST protocol reader
(libavformat/librist.c) of FFmpeg.
This issue affects FFmpeg: before commit 1c10bcc.

Backport patch to fix CVE-2026-75143.

References:
[https://nvd.nist.gov/vuln/detail/CVE-2026-75143]

Upstream fix:
[https://github.com/FFmpeg/FFmpeg/commit/1c10bcc2e17255dacb717a25ab3db142ce390602]

Signed-off-by: Abhishek Bachiphale <Abhishek.Bachiphale@windriver.com>
Signed-off-by: Yoann Congal <yoann.congal@smile.fr>
---
 .../ffmpeg/ffmpeg/CVE-2026-75143.patch        | 33 +++++++++++++++++++
 .../recipes-multimedia/ffmpeg/ffmpeg_8.0.3.bb |  1 +
 2 files changed, 34 insertions(+)
 create mode 100644 meta/recipes-multimedia/ffmpeg/ffmpeg/CVE-2026-75143.patch

diff --git a/meta/recipes-multimedia/ffmpeg/ffmpeg/CVE-2026-75143.patch b/meta/recipes-multimedia/ffmpeg/ffmpeg/CVE-2026-75143.patch
new file mode 100644
index 00000000000..93021c1b6a3
--- /dev/null
+++ b/meta/recipes-multimedia/ffmpeg/ffmpeg/CVE-2026-75143.patch
@@ -0,0 +1,33 @@
+From 1c10bcc2e17255dacb717a25ab3db142ce390602 Mon Sep 17 00:00:00 2001
+From: Joshua Rogers <MegaManSec@users.noreply.github.com>
+Date: Tue, 4 Aug 2026 12:11:55 +0000
+Subject: [PATCH] avformat/librist: honor the caller buffer size in
+ librist_read
+
+librist_read() ignored its size argument and copied the full payload_len,
+overflowing a smaller destination (e.g. via the async: wrapper). Clamp the
+copy to the caller-provided buffer size.
+
+Fixes: out of array access
+
+CVE: CVE-2026-75143
+Upstream-Status: Backport [https://github.com/FFmpeg/FFmpeg/commit/1c10bcc2e17255dacb717a25ab3db142ce390602]
+
+Signed-off-by: Abhishek Bachiphale <Abhishek.Bachiphale@windriver.com>
+---
+ libavformat/librist.c | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/libavformat/librist.c b/libavformat/librist.c
+index 9669d5b5df5a5..3c4b5e3e5b96f 100644
+--- a/libavformat/librist.c
++++ b/libavformat/librist.c
+@@ -226,7 +226,7 @@ static int librist_read(URLContext *h, uint8_t *buf, int size)
+         }
+     }
+ 
+-    size = data_block->payload_len;
++    size = FFMIN(data_block->payload_len, size);
+     memcpy(buf, data_block->payload, size);
+ out_free:
+     rist_receiver_data_block_free2(&data_block);
diff --git a/meta/recipes-multimedia/ffmpeg/ffmpeg_8.0.3.bb b/meta/recipes-multimedia/ffmpeg/ffmpeg_8.0.3.bb
index b92676d4dbb..fe6286f7dcc 100644
--- a/meta/recipes-multimedia/ffmpeg/ffmpeg_8.0.3.bb
+++ b/meta/recipes-multimedia/ffmpeg/ffmpeg_8.0.3.bb
@@ -43,6 +43,7 @@ SRC_URI = "https://www.ffmpeg.org/releases/${BP}.tar.xz \
            file://CVE-2026-66036_p1.patch \
            file://CVE-2026-66036_p2.patch \
            file://CVE-2026-66041.patch \
+           file://CVE-2026-75143.patch \
            "
 
 SRC_URI[sha256sum] = "6136812ea6d4e68bdba27e33c2a94382711cdf4f8602ffef056ff792bd6f9818"
