Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.1546.1797378014321672113
 for <openembedded-core@lists.openembedded.org>;
 Tue, 15 Dec 2026 15:40:14 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=h84d47KI;
 spf=pass (domain: smile.fr, ip: 209.85.221.50, mailfrom: yoann.congal@smile.fr)
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4c84abcb549so1068400f8f.1
        for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 15:40:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1797378013; x=1797982813; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=DMGZ/ghb8lFCDs2PnKNuU7YJ9NrYODWwCXsXsfsB4TQ=;
        b=h84d47KIJqV3jU3aPLQs45HVTaxfVHC4yM+IcJCr4K2MSkEwmaaVTLg17P8iihGD7K
         e38Bs0hOvJjjf5UEXPAOMbPOy7Otv1hZo4ZygOxY6mg7qblyKxNMHH2e7aqZvpDEwScI
         yNUTA4214DBA6msz3C/vF7Q4+JgqRMeyDAJd2xLfTu7ld9UPGLJ1u4rXvu4CQikpO21N
         xRH+pyHih9DSf38GpViI9pBScrSaTRROgAJK/0e4Aa8H6dwD7ijs3POfArLjZj/yE7mV
         Pj1Omnm06BL4HLJHWNShKoHXqdcP2NnZ2/ByR5l34kDmiw5zHhVdoTqF8W5crooGxxM0
         4VzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797378013; x=1797982813;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=DMGZ/ghb8lFCDs2PnKNuU7YJ9NrYODWwCXsXsfsB4TQ=;
        b=gf4nG7Gxlu8Ge9xey/eVEpaWad7JH3kr3httbnXQpS9qeGQfJS+Oop//LdspoR++E3
         9i/08DtHGst/dOzkfhpBHvaRn3IBvYpjWkFvKmNVd6R0DGaH06VmZ1tOAV90jZ0RZ30p
         S1uDWWyDsvQgoMReenCbE7j2sXfQuqYW0D6KBVC3it79Xvy/+zygbgj7bOWRua3Hysrb
         JA2db9PLEBAaIeqcq+BnW1jwsI17sPdt54boDJvE8c21efYyXJRF3x3FXnMlCmyX/ywj
         40M75U0qKJvsUzBqbh1Q88Rnw9uvQIn4RGy7Izu4Kbuxd6NTDjcYDOQcbtRke25A133g
         +JGA==
X-Gm-Message-State: AB4q+uGlGMaEHam0VkeCJlH0vLWUMX1L3vScBXVAWSurbiUzg4YLHtTh
	pRpBmll3Rek3TBS+7f8MicGetS9J5aOVNTfW+NXwi3L0FIhEyLq1/ImE+2P/CMVRBIWgVsOKlwj
	KbLgsAZs=
X-Gm-Gg: AZFdTZedxencQcuMe+EgFylTJwOVgvI4pgm3gCoyHc5aYnlkzbPwxLuCSxjfYhRVNhy
	CzwijSnjHaXIjXMor7JubrbO1yata594GWDlTFX/8ASNom1HzjUehMcTUig5JNKtQlRBS4o11a7
	ulja7vBCjpG61M17h3/FHsnGA72gkupczAk8XU1eqiTVsE98AMaAmRwaAdfdAnzdBLrqITy9NJd
	i8d521RPtLm+2/BdxYeihjPo6/NRbFQ2cd6j1XCeuWCKxvMLhWkiJAoJFtkq0Y/oJXmTBkXSV8Y
	COoEvUkbYiWtcOlxID5Mwk07vJFi//TtUJjh1/PjPbpe9917dV3VYfZEWcd98v2s6iukvVdGhnA
	8VArZaD+5UXd1XXzcCAuHV3ke9NMbVTFatMVXCWVYolQoXIoA2HfnY2+6HcaPNRt2JoehDJsI7h
	TWWGRatKCTSJ3phNg76E5H5U4v0+w6ryJRv+IxFXQdZO1DinAPPJguRpUOfp6MYbjuaftG5yNIa
	Lsi7fut8+uVCAy2iKx7yuXj5j03AaQZTVnDtvQ88b/OdstOfCefWRhPbq0UjJU8UirKbO3Efb4J
	jNAIUAYZDrrCXrwfQXBsHFj586R/pzUjDAUNqd6KzWd86JjgmBUKkvr7LbPNk51t0fF6opG93Bx
	4NN22+HGwWQMoZeZGD0muPe8T1xEJ/7Y1KH3roADGVbNjcTFFBQ==
X-Received: by 2002:a05:6000:18a5:b0:4c3:5e14:c4 with SMTP id ffacd0b85a97d-4ea5bc73449mr1646124f8f.11.1797378012808;
        Tue, 15 Dec 2026 15:40:12 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from FRSMI25-LASER.home (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5ccbf3b0sm1571071f8f.58.2026.12.15.15.40.12
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:40:12 -0800 (PST)
From: Yoann Congal <yoann.congal@smile.fr>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][wrynose 70/78] alsa-lib: patch CVE-2026-96674 and CVE-2026-96675
Date: Wed, 16 Dec 2026 00:39:05 +0100
Message-ID: <bdd14d6a7164c1e81f5ac8e91297d85135820f6f.1797373627.git.yoann.congal@smile.fr>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1797373627.git.yoann.congal@smile.fr>
References: <cover.1797373627.git.yoann.congal@smile.fr>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 23:40:20 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253027
Content-Type: text/plain; charset="utf-8"

From: Peter Marko <peter.marko@siemens.com>

Pick same patches as done in master commit
fbe75cba76c36924d7569bafc5f2d4f037c429c4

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
 .../alsa/alsa-lib_1.2.15.3.bb                 |  2 +
 3 files changed, 115 insertions(+)
 create mode 100644 meta/recipes-multimedia/alsa/alsa-lib/CVE-2026-96674.patch
 create mode 100644 meta/recipes-multimedia/alsa/alsa-lib/CVE-2026-96675.patch

diff --git a/meta/recipes-multimedia/alsa/alsa-lib/CVE-2026-96674.patch b/meta/recipes-multimedia/alsa/alsa-lib/CVE-2026-96674.patch
new file mode 100644
index 00000000000..49d00d38450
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
+Signed-off-by: Peter Marko <peter.marko@siemens.com>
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
index 00000000000..bd8c35a1c32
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
+Signed-off-by: Peter Marko <peter.marko@siemens.com>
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
diff --git a/meta/recipes-multimedia/alsa/alsa-lib_1.2.15.3.bb b/meta/recipes-multimedia/alsa/alsa-lib_1.2.15.3.bb
index 3081a522cba..288777b83f3 100644
--- a/meta/recipes-multimedia/alsa/alsa-lib_1.2.15.3.bb
+++ b/meta/recipes-multimedia/alsa/alsa-lib_1.2.15.3.bb
@@ -13,6 +13,8 @@ SRC_URI = "https://www.alsa-project.org/files/pub/lib/${BP}.tar.bz2"
 SRC_URI += "file://CVE-2026-25068.patch"
 SRC_URI += "file://CVE-2026-56109.patch"
 SRC_URI += "file://CVE-2026-90781.patch"
+SRC_URI += "file://CVE-2026-96674.patch"
+SRC_URI += "file://CVE-2026-96675.patch"
 SRC_URI[sha256sum] = "7b079d614d582cade7ab8db2364e65271d0877a37df8757ac4ac0c8970be861e"
 
 inherit autotools pkgconfig
