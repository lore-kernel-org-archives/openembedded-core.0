Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.8320.1796855577363663531
 for <openembedded-core@lists.openembedded.org>;
 Wed, 09 Dec 2026 14:32:57 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=pOTlbIn9;
 spf=pass (domain: smile.fr, ip: 209.85.128.51, mailfrom: yoann.congal@smile.fr)
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bb72b44a97so10770935e9.0
        for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 14:32:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1796855576; x=1797460376; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=SRA2z7AJxzSRSrlOEekyTQBP/fS19bVkb2LCRiSV1Mg=;
        b=pOTlbIn9sNCBVkghbIatC20abTXK5fW7DeXX2UZGpe2rKPXZ8qKF/7uze6OQOeqm+V
         VRNI/PkQJPc+LC2T+g/WTUr7qf+BNJD7LSJ+ux+Xuu5oBZLSXzIcWGPSeBEQaxXWC50+
         jrPJ6QAERE9FGVsD+oY6pOTVpBz+Bjs5whAGTUvdV0phaNn5rpw6PpjqtbR9bS/aAPNR
         b8F5xBLNqvlQbLV2gpJqAROBUJZKTyQonnaMLKRmC/8dzRTJ1TDuTrhODMaEXF9rpECk
         k2Kk97MovO2kmO9OTo0q1S6aNjQpBMDI01d1r068kwWqqw1ATp8tbCOnTrn+GgArZU8R
         fTDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796855576; x=1797460376;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=SRA2z7AJxzSRSrlOEekyTQBP/fS19bVkb2LCRiSV1Mg=;
        b=26DP1rXiPUsuTj8cO5pSB/ZY/FmCiaNEepFTSngez179rNjxhtO9qvEHr47dWiS+iG
         OY2RdKEWf9t6RzSgP2Pa1fO0Kz8z603hZZhyyXLLrrqDyhf+9sZ+VEZGBfPmZzPjEIZ5
         McNcE6c+gK/Sexrgiel/DhL/nVjRv2Z0seTPA2xBsTw6DTtJVy2UBY7xNLPuFD1LUgjg
         UUUn1uTT0SZ0c/ZQVfo6Nl6YMPc98IpIzRn6AURdoFOnA2fjjY/DsCzclIKTbwY1sRcX
         oXchLWUW7/7cSHhrL6iem6auHkL1LkqI0auJPfs51e/Qo8UI1kolJLeCS21oj3QkY2Cd
         /QCA==
X-Gm-Message-State: APuU4Z8XmakwgX7fPF0MsAynbyGLjjl/E3SJCxmRGygND/sVekHxZ/Nc
	1R+hQBcnhVAqKrEFCwCpyvr8g0BgHS5yhBfgskI4Ip9TBZc0TkmWMC1IQEMqXPNMy8kj5H0Wkx5
	6lAYWOKI=
X-Gm-Gg: AZFdTZc33lzKkCu2RmIOT9PylQru07oMBO4fe3pk73NuXDo2cxSQHhB+//S25JRBa34
	X4XNiHdmO5Zyu+cjgM5lmB7GLkWxKMxIfnvCX7cs3ZPY73SMWHcFATD2YbXsEcw9b0JAdTq5+vO
	VjtpmzGHeGwQS960DTgukSRTOJoIs27wK4jMHeZdveW9b1DZlIapcnp+VlKXyoESILW51ePQLb2
	eHUMPO10Ul593/IxKV0Gp8DwE/M+x4RXAffTo2TFtrbLa1H/S5NdpvUUQ6BTSun4KIidoXdO/kA
	cIAxgy4ryV41eA3DMzo7dfAxfF1SpUqIz8gKJg0xX7ps928s3mKYlx3ZI0t+rD4HI2bqKju25rL
	UIOJx9sNrf4YfpQmIraVrrYBL1M66qE1jaAyDGCyHK45Gggz9QEZWXFaHFHKXjNssReqn15YkOw
	VdPrsNV8MSjBKy1aTLkWnJUZ8BoZTTxSI7Yq0X37+yrFqQ1We39xo3R0dJA1OnZZYViCdeyQrO0
	QtR9/O2XIJf733feCrGy5h1RtSvGM1jL2d7NffetxwxvPMuj3QauFd57I+ojxu4ZKJ4sFMhcRNB
	86rphpQPXweV5FSuq6u4QSS3yjzg7wgwvjyUgyH7nVhx5iG49XGmpwmkCk6gTw8EHrq4ZSM2p6h
	SUAwGC/X0xTQC4imd8AItICvRF3p3
X-Received: by 2002:a05:600c:8b4c:b0:4bc:1a45:73ed with SMTP id 5b1f17b1804b1-4bc1a4574ccmr10198145e9.35.1796855575887;
        Wed, 09 Dec 2026 14:32:55 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from FRSMI25-LASER.home (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1a981011sm6222315e9.1.2026.12.09.14.32.55
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 14:32:55 -0800 (PST)
From: Yoann Congal <yoann.congal@smile.fr>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][blacksail 35/76] binutils: Patch for CVE-2026-90828
Date: Wed,  9 Dec 2026 23:31:36 +0100
Message-ID: <84dfb577815be8c8ead088ab1752472f81a6798c.1796836614.git.yoann.congal@smile.fr>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1796836614.git.yoann.congal@smile.fr>
References: <cover.1796836614.git.yoann.congal@smile.fr>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 22:33:00 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252441
Content-Type: text/plain; charset="utf-8"

From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>

backport [3] fix mentioned in [2] for CVE [1]

References:
[1] https://nvd.nist.gov/vuln/detail/cve-2026-90828
[2] https://sourceware.org/bugzilla/show_bug.cgi?id=34450
[3] https://sourceware.org/git/gitweb.cgi?p=binutils-gdb.git;h=123e4a5eab2db300b44288dcc1a29c903f9622f9

Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
Signed-off-by: Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
(cherry picked from commit 057105d757e2079c7bc602c113f15d0b396f764b)
Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
Signed-off-by: Yoann Congal <yoann.congal@smile.fr>
---
 .../binutils/binutils-2.47.inc                |  1 +
 .../binutils/binutils/CVE-2026-90828.patch    | 29 +++++++++++++++++++
 2 files changed, 30 insertions(+)
 create mode 100644 meta/recipes-devtools/binutils/binutils/CVE-2026-90828.patch

diff --git a/meta/recipes-devtools/binutils/binutils-2.47.inc b/meta/recipes-devtools/binutils/binutils-2.47.inc
index 5b57380a48a..2807ab84e8b 100644
--- a/meta/recipes-devtools/binutils/binutils-2.47.inc
+++ b/meta/recipes-devtools/binutils/binutils-2.47.inc
@@ -39,4 +39,5 @@ SRC_URI = "\
      file://0013-Define-alignof-using-_Alignof-when-using-C11-or-newe.patch \
      file://0014-Remove-duplicate-pe-dll.o-entry-deom-targ_extra_ofil.patch \
      file://CVE-2026-91781.patch \
+     file://CVE-2026-90828.patch \
 "
diff --git a/meta/recipes-devtools/binutils/binutils/CVE-2026-90828.patch b/meta/recipes-devtools/binutils/binutils/CVE-2026-90828.patch
new file mode 100644
index 00000000000..a84e1fb8472
--- /dev/null
+++ b/meta/recipes-devtools/binutils/binutils/CVE-2026-90828.patch
@@ -0,0 +1,29 @@
+From a8d25ed8b1ac9d8e47fcce90cb901bacf863074c Mon Sep 17 00:00:00 2001
+From: Alan Modra <amodra@gmail.com>
+Date: Tue, 22 Sep 2026 21:27:03 +0930
+Subject: [PATCH] PR 34450 SEGV in elf_orphan_compatible
+
+Don't trust that SHF_LINK_ORDER set means linked_to is non-NULL.
+
+	* ldelf.c (elf_orphan_compatible): Sanity check linked_to before
+	dereferencing.
+
+CVE: CVE-2026-90828
+Upstream-Status: Backport [https://sourceware.org/git/gitweb.cgi?p=binutils-gdb.git;h=123e4a5eab2db300b44288dcc1a29c903f9622f9]
+Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
+---
+ ld/ldelf.c | 1 +
+ 1 file changed, 1 insertion(+)
+
+diff --git a/ld/ldelf.c b/ld/ldelf.c
+index 3d36e033b0c..50eb8d18799 100644
+--- a/ld/ldelf.c
++++ b/ld/ldelf.c
+@@ -2087,6 +2087,7 @@ elf_orphan_compatible (asection *in, asection *out)
+ 	  || ((elf_section_flags (in) & SHF_LINK_ORDER) != 0
+ 	      && (elf_section_flags (out) & SHF_LINK_ORDER) != 0
+ 	      && elf_linked_to_section (in) != NULL
++	      && elf_linked_to_section (out) != NULL
+ 	      && (elf_linked_to_section (in)->output_section
+ 		  != elf_linked_to_section (out)->output_section))
+ 	  || ((elf_section_flags (out) ^ elf_section_flags (in))
