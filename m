Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.8407.1796855592791537805
 for <openembedded-core@lists.openembedded.org>;
 Wed, 09 Dec 2026 14:33:13 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=Ev9/hc8+;
 spf=pass (domain: smile.fr, ip: 209.85.128.47, mailfrom: yoann.congal@smile.fr)
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4a9a8d6cea8so3040625e9.1
        for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 14:33:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1796855591; x=1797460391; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=6qc/0cp/tEPdtukplrsiTH76ZM9nEqvGRGj6GjDtMR0=;
        b=Ev9/hc8+/h22gX5Lh6NkW8U3cJiYBeQkkY7xZ3MbiF6uTwPhYWzHMtdV0OdLvTlQXy
         Ojqk/hbw3RyBdbHP2f3GbJTdKR6lyNBSApYV6x8E+fCQlOOpyWiZ+I9xrBJEj+i/5ZM4
         eZEiNi0WzOhjNygjHhO4ogDNN85AU53SCsN9JepjGiVAPjnLP9g8x+jJsWS5ZUcy4Jp8
         Jfut4qSNRtwQJH4kHcNl01WOiFsexpS9J0Eqias4G8K80E+njVIHhPvencizjhin6fPs
         qJ4e8eWHKCX9Um5IVKQPYuQ+UYbkWw2skz2g+K1hIX5NUQcNn2jFCvPLOYLBPLDGi6BE
         2TNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796855591; x=1797460391;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=6qc/0cp/tEPdtukplrsiTH76ZM9nEqvGRGj6GjDtMR0=;
        b=ysfvCU6IW7UKw0AF4MSWamgrZSB9piwDRmzeS39aQDQgUxfUnAUxPqWqOWcl18UmVS
         hGCVqovXzauThWhWLCxfn4CPw64S4g7WBXbr5YmC4dy7CXJ3Yx0h8aHWMoD44DK9l5mR
         +4crufW+w/Jfh5/iXcR/py4mwoV2CM42yIXzLrbmYZG8M0I3v+MWokxUCqLOrXStGdyU
         lExGkX21TTLvSJBrdmUwtU78eCFzHlKq/Q6rqQZFecwhJ0JXjnb8UWZOFopTUrASzh0H
         IlXuDbwm+t/JUT0LoPon9MEkSbGZ9yhKJRe9H3L+hUycAyoZB7w8vLyJeGeupyvcLYAS
         ITNw==
X-Gm-Message-State: APuU4Z/ouz95JmkFikHqn34mrHV+SENah2XsaLOFn3UxaFvg4+vUS+R2
	SCKMFgzq7Fz+nicHA7iiaA9Td5pvdnygeueT1MOXAmIdp9jqXDrYLACBvb9Sokr8gTMDruugOJN
	Xlgqb6hY=
X-Gm-Gg: AZFdTZdJJGR+RXXfoP3R8Z9NDQkAE83paYEeA2hCUzKFh795IhLILYN5PtmcrFVjZpS
	ZdUxPo582mgJecWf7CyDyePzbmeXYzL/qPtHiMerxAgfObdDLLkX4rUFE0RsMmqsVHP/275j3AM
	YU7B1Art3PGZdhO/lb51wjUnMBKbjcyTds42UcGe6vlqnqCIm+rOW3SOPJmEUJ9L9lMehUBHzMu
	D7DumLwMtho3TxlSsDjEJBGADO5LvBw/8ajhb1o2xLGi8RqE5iRGS5dvgVKWMmIlfPqghNgAjD8
	IoyxM5zMlcHSuaPwjXf5ogetzx+1QrroqmRK1TxxYack35yWfv6mDyo4YOzapHj38FYqr3XR86a
	6Zeq4cpXGI9+th8Fjso7cVDNZm+nIs3ch7gNMrHMThDFB6mcdemwwNhtzBDxp2nzsbF8e0Zbnoq
	xhufYgDnct0a+75F27SfQ5yCSaca3Y1J3GpfHgHT54FZcRbVBmGJGetNEknj2GdVk6SiYt+OuGF
	YH+d7L/fpFjQ010ZaMCYE76DFXeMT1dKk0SLOyiQmvumrPWgLA/8lEvrlRMNHHirq7LgiBOszs2
	ij9wHU8bEYtrGKaAHXNFDIzTHboruvmKshCnlazIn24L4qIBFt5ACneFaWmMBQITfqTjPXWruWB
	6xE86zI5xxziElyXF+jXt+cb4JiB9Gi8oZNpAgXihvxBXQZ8x6g==
X-Received: by 2002:a05:600c:4f81:b0:4bc:1be9:99bc with SMTP id 5b1f17b1804b1-4bc1be99a47mr2104995e9.12.1796855591318;
        Wed, 09 Dec 2026 14:33:11 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from FRSMI25-LASER.home (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1a981011sm6222315e9.1.2026.12.09.14.33.10
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 14:33:10 -0800 (PST)
From: Yoann Congal <yoann.congal@smile.fr>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][blacksail 62/76] alsa-lib: patch CVE-2026-96674 and CVE-2026-96675
Date: Wed,  9 Dec 2026 23:32:03 +0100
Message-ID: <6da0417a3d0bbbd99846b8861e0031836356d2dc.1796836614.git.yoann.congal@smile.fr>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1796836614.git.yoann.congal@smile.fr>
References: <cover.1796836614.git.yoann.congal@smile.fr>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 22:33:15 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252468
Content-Type: text/plain; charset="utf-8"

From: Prasanth R <ragaprasanth@gmail.com>

Backport the two upstream fixes:
- CVE-2026-96674 & CVE-2026-96675

Signed-off-by: Prasanth R <prasanth.r@lineo.co.jp>
Signed-off-by: Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
(From OE-Core rev: fbe75cba76c36924d7569bafc5f2d4f037c429c4)
Signed-off-by: Peter Marko <peter.marko@siemens.com>
Signed-off-by: Yoann Congal <yoann.congal@smile.fr>
[YC: Added info from Peter (Thanks!), reworded from [0]:
  The MR referenced by NVD was handling 5 different topics, but only two
  of them got a CVE assignment. Looking at git history, 9 commits are
  relevant:
  https://github.com/alsa-project/alsa-lib/compare/f84cd4ced7b36fddb8e4ee24404cf7c091d27020...f44e0abd5382f519cc6fa69850c34e6e9c09d5f5

  The first 5 are contributions from MR author.
  Last 4 commits are from maintainer reverting 2 of them and fixing them
  differently.  Those handled by maintainer were for path handling, so not
  related to our two CVEs.
  The remaining 3 commits (from MR author) are each for a different
  component. The commits are correctly assigned (topology and
  multi-pcm-plugin) to given CVEs.
  The remaining commit is for route-pcm-plugin so not related to the
  CVEs.

  [0]: https://lore.kernel.org/all/AS8PR10MB5073B9CD172AECC8FD52419BFD482@AS8PR10MB5073.EURPRD10.PROD.OUTLOOK.COM/T/#u
]
---
 .../alsa/alsa-lib/CVE-2026-96674.patch        | 68 +++++++++++++++++++
 .../alsa/alsa-lib/CVE-2026-96675.patch        | 45 ++++++++++++
 .../alsa/alsa-lib_1.2.16.1.bb                 |  2 +
 3 files changed, 115 insertions(+)
 create mode 100644 meta/recipes-multimedia/alsa/alsa-lib/CVE-2026-96674.patch
 create mode 100644 meta/recipes-multimedia/alsa/alsa-lib/CVE-2026-96675.patch

diff --git a/meta/recipes-multimedia/alsa/alsa-lib/CVE-2026-96674.patch b/meta/recipes-multimedia/alsa/alsa-lib/CVE-2026-96674.patch
new file mode 100644
index 00000000000..1060723bf98
--- /dev/null
+++ b/meta/recipes-multimedia/alsa/alsa-lib/CVE-2026-96674.patch
@@ -0,0 +1,68 @@
+From f8253a68baf9a5f57cdff1cd178920d13e5beb2b Mon Sep 17 00:00:00 2001
+From: Harsh Raj Singhania <raj.harshraut@gmail.com>
+Date: Thu, 1 Oct 2026 00:28:15 +0530
+Subject: [PATCH] topology: fix uint32_t overflow in control decoder size
+ checks
+
+size2 = x->size + x->priv.size was computed in 32-bit arithmetic and could
+wrap on a 64-bit host, bypassing the subsequent bounds check. Pre-check
+for overflow then cast to size_t. Affects tplg_decode_control_mixer,
+tplg_decode_control_enum, and tplg_decode_control_bytes.
+
+Closes: https://github.com/alsa-project/alsa-lib/pull/527
+Signed-off-by: Harsh Raj Singhania <raj.harshraut@gmail.com>
+Signed-off-by: Takashi Iwai <tiwai@suse.de>
+
+CVE: CVE-2026-96674
+Upstream-Status: Backport [https://github.com/alsa-project/alsa-lib/commit/f8253a68baf9a5f57cdff1cd178920d13e5beb2b]
+Signed-off-by: Prasanth R <prasanth.r@lineo.co.jp>
+---
+ src/topology/ctl.c | 21 ++++++++++++++++++---
+ 1 file changed, 18 insertions(+), 3 deletions(-)
+
+diff --git a/src/topology/ctl.c b/src/topology/ctl.c
+index 322c461c..93a09f1e 100644
+--- a/src/topology/ctl.c
++++ b/src/topology/ctl.c
+@@ -1315,7 +1315,12 @@ next:
+ 	}
+ 	INIT_LIST_HEAD(&heap);
+ 	mc = bin;
+-	size2 = mc->size + mc->priv.size;
++	if (mc->priv.size > size || mc->size > size - mc->priv.size) {
++		snd_error(TOPOLOGY, "mixer: element sizes overflow (%d, priv %d)",
++				    mc->size, mc->priv.size);
++		return -EINVAL;
++	}
++	size2 = (size_t)mc->size + (size_t)mc->priv.size;
+ 	if (size2 > size) {
+ 		snd_error(TOPOLOGY, "mixer: wrong element size (%d, priv %d)",
+ 				    mc->size, mc->priv.size);
+@@ -1419,7 +1424,12 @@ next:
+ 	}
+ 	INIT_LIST_HEAD(&heap);
+ 	ec = bin;
+-	size2 = ec->size + ec->priv.size;
++	if (ec->priv.size > size || ec->size > size - ec->priv.size) {
++		snd_error(TOPOLOGY, "enum: element sizes overflow (%d, priv %d)",
++				    ec->size, ec->priv.size);
++		return -EINVAL;
++	}
++	size2 = (size_t)ec->size + (size_t)ec->priv.size;
+ 	if (size2 > size) {
+ 		snd_error(TOPOLOGY, "enum: wrong element size (%d, priv %d)",
+ 				    ec->size, ec->priv.size);
+@@ -1510,7 +1520,12 @@ next:
+ 		return -EINVAL;
+ 	}
+ 	bc = bin;
+-	size2 = bc->size + bc->priv.size;
++	if (bc->priv.size > size || bc->size > size - bc->priv.size) {
++		snd_error(TOPOLOGY, "bytes: element sizes overflow (%d, priv %d)",
++				    bc->size, bc->priv.size);
++		return -EINVAL;
++	}
++	size2 = (size_t)bc->size + (size_t)bc->priv.size;
+ 	if (size2 > size) {
+ 		snd_error(TOPOLOGY, "bytes: wrong element size (%d, priv %d)",
+ 				    bc->size, bc->priv.size);
diff --git a/meta/recipes-multimedia/alsa/alsa-lib/CVE-2026-96675.patch b/meta/recipes-multimedia/alsa/alsa-lib/CVE-2026-96675.patch
new file mode 100644
index 00000000000..6cce1393245
--- /dev/null
+++ b/meta/recipes-multimedia/alsa/alsa-lib/CVE-2026-96675.patch
@@ -0,0 +1,45 @@
+From 81c4a89eb445f8e991ca80ab55b5649530c0aacd Mon Sep 17 00:00:00 2001
+From: Harsh Raj Singhania <raj.harshraut@gmail.com>
+Date: Thu, 1 Oct 2026 00:28:53 +0530
+Subject: [PATCH] pcm: replace multi plugin binding asserts with -EINVAL checks
+
+Sparse binding maps leave sidxs[i] == -1 for gap indices. The previous
+assert() calls caused SIGABRT in debug builds and OOB reads under NDEBUG.
+Return -EINVAL with explicit bounds and sign checks instead.
+
+[ fixed coding style -- tiwai ]
+
+Closes: https://github.com/alsa-project/alsa-lib/pull/527
+Signed-off-by: Harsh Raj Singhania <raj.harshraut@gmail.com>
+Signed-off-by: Takashi Iwai <tiwai@suse.de>
+
+CVE: CVE-2026-96675
+Upstream-Status: Backport [https://github.com/alsa-project/alsa-lib/commit/81c4a89eb445f8e991ca80ab55b5649530c0aacd]
+Signed-off-by: Prasanth R <prasanth.r@lineo.co.jp>
+---
+ src/pcm/pcm_multi.c | 12 ++++++++++--
+ 1 file changed, 10 insertions(+), 2 deletions(-)
+
+diff --git a/src/pcm/pcm_multi.c b/src/pcm/pcm_multi.c
+index 121c4c20..c7c67e73 100644
+--- a/src/pcm/pcm_multi.c
++++ b/src/pcm/pcm_multi.c
+@@ -1121,8 +1121,16 @@ int snd_pcm_multi_open(snd_pcm_t **pcmp, const char *name,
+ 	}
+ 	for (i = 0; i < channels_count; ++i) {
+ 		snd_pcm_multi_channel_t *bind = &multi->channels[i];
+-		assert(sidxs[i] < (int)slaves_count);
+-		assert(schannels[i] < schannels_count[sidxs[i]]);
++		if (sidxs[i] < 0 || sidxs[i] >= (int)slaves_count) {
++			SNDERR("multi: ch %d invalid slave idx %d",
++			       i, sidxs[i]);
++			return -EINVAL;
++		}
++		if (schannels[i] >= schannels_count[sidxs[i]]) {
++			SNDERR("multi: ch %d channel %d out of range",
++			       i, schannels[i]);
++			return -EINVAL;
++		}
+ 		bind->slave_idx = sidxs[i];
+ 		bind->slave_channel = schannels[i];
+ 		if (sidxs[i] < 0)
diff --git a/meta/recipes-multimedia/alsa/alsa-lib_1.2.16.1.bb b/meta/recipes-multimedia/alsa/alsa-lib_1.2.16.1.bb
index 685f06c7268..30a5d3bb57d 100644
--- a/meta/recipes-multimedia/alsa/alsa-lib_1.2.16.1.bb
+++ b/meta/recipes-multimedia/alsa/alsa-lib_1.2.16.1.bb
@@ -11,6 +11,8 @@ LIC_FILES_CHKSUM = "file://COPYING;md5=a916467b91076e631dd8edb7424769c7 \
 
 SRC_URI = "https://www.alsa-project.org/files/pub/lib/${BP}.tar.bz2 \
            file://CVE-2026-90781.patch \
+           file://CVE-2026-96674.patch \
+           file://CVE-2026-96675.patch \
            "
 SRC_URI[sha256sum] = "f740db7f488255944ffd4428416ee3390a96742856916433df468c281436480e"
 
