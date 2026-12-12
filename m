Received: from mail-pg1-f181.google.com (mail-pg1-f181.google.com [209.85.215.181])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.28995.1797053310806642620
 for <openembedded-core@lists.openembedded.org>;
 Fri, 11 Dec 2026 21:28:30 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=YowMoX7A;
 spf=pass (domain: gmail.com, ip: 209.85.215.181, mailfrom: bbnpreetsingh@gmail.com)
Received: by mail-pg1-f181.google.com with SMTP id 41be03b00d2f7-cded3aee68bso704995a12.0
        for <openembedded-core@lists.openembedded.org>; Fri, 11 Dec 2026 21:28:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797053310; x=1797658110; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=lWCy5l2JstIy8NCKx7ULK0LgMpLfj32Cp1/ZN1YCWx8=;
        b=YowMoX7A7LXVg/ALO6rBlinBtL62a/3Uf6WoYTOpvmcff1V2GTJQRrPKPna9ZU2V1Q
         jQfUtnTnQdfj+Zx2L0Jh53S3fX8rcIbq/iUqhDy/EQmE9NKQvIuF/BpSOBIDXDMU4ilk
         7GTUSi4yXGaM1B0yseI30h9bN5t81kSeHlWbAuvSxgnE++RE4JNEOAqY1Jp7ohITsy4Q
         C2Uf2bMM6i2reMwwa9AeQyPY4XsOOeUGC8jyW3QK9Z1Y4SZMcKF8r4Gz8KOfeYuBRR2d
         /yPtGmsspib34mYmHnJrTQIPC6eJYa14GwfAGkPL24whaD4rb77ljSwWNDfF3YDA9bCJ
         9nwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797053310; x=1797658110;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lWCy5l2JstIy8NCKx7ULK0LgMpLfj32Cp1/ZN1YCWx8=;
        b=N/I9lLHodgUgj9oIKpwXTZSSrJvtazJvA+YN9JY8UdAszlp7XEw4E+4v2Xj9R1QZGO
         7tFadJwWcDWZeiU/ziR07eTPESuhWIaZF5ww4P3soemVUbig0XBlSXfcMqqHPOPs/HkS
         7QU7LgfJ6mCGqWQwk8afCDXkF77sEFTh/jaKz3kPtoQaiEqmE3XYI7RksB4eAaXptm+S
         6MfyVwqUTR3MYJD91OZEX9v0FSadzWR5ovPaAxVvP3fd2ULSaByP4jbXGwxm0Gh7oqSL
         0hk2i/AFfH4/EquIZP/+pmIRzsMRB/6Qznh4q9OQgHWXxbwsafurHTfiL+9E9VTGbqay
         gKPA==
X-Gm-Message-State: AB4q+uE+wk3vLB/EZw3bW7DRb7BrZQKeLVoC29Y9whUvdDCb1Dium28m
	Hqy+m09RtyRu55g71oukeW60RyjIWYNfvy4F2/od7yV6bohum9NzpFnFmAFkaA==
X-Gm-Gg: AZFdTZeFFroBWEW2Dad5FhKGePx+VbVbxuugAFs8Ov/A3HoVc3A9GhuK9prIIWVu66i
	PUhjX0nOFxgGh3TRz5NrVUaGNadNRZPk0JFPywUsWLO5U0vM7DAq2yPU4Sz0M8+qwXBT89Dotqh
	W2ofaLV9wvcAvTSJUeJYPS77leWTveBfvz6l2r/fCCyvyJW5d8OIl+QJdCbl0RCl8DdwXWCyu1Z
	lb9TgFFqTurIXYQlcZEA7HS13X3CLC+fLTU7VP8xd48J9QcvNTFSmsWEgzwzzaoeSUr1N/yNhlm
	20yk4oBRZNHY3Ig9GrXNFWvyvodL/3fUhsWEXS8Mk4+yk8UnVomNkkCABbkaBNDFkWb5Jl4742X
	7WhoBPfvD2mV0Jz1TY9sUFzy/nxZXzmI3JCG5xi7Cc+fJVn0q82y34624QgGys4UxKFFo64TccR
	eHcw/+wrAh2Fp/ZETr7GsO8PC0CAaRig5EVPpdHNFg0fGjBv6im4av0u+YP9rdb4ayZGjzkULOM
	i9/oDf9+T22RVOQ0JSCbTd8Jef3hFEuz0cFO1emE18dRrB3ntbAGLiWV5zINBNkOdzxskVJ2QTR
	0ol7H23VxBd27rwes28wyRqWTE0nBs42ssb7mCOvQy76cRNnl9hEQkfGtuJa+tzrO/Gxhw54ky5
	sqWeR2APf
X-Received: by 2002:a17:90b:5910:b0:3b0:9310:b255 with SMTP id 98e67ed59e1d1-3b8dd7af8eemr536865a91.36.1797053310038;
        Fri, 11 Dec 2026 21:28:30 -0800 (PST)
Return-Path: <bbnpreetsingh@gmail.com>
Received: from localhost.localdomain ([108.180.159.198])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8b926ca34sm4081937a91.1.2026.12.11.21.28.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 21:28:29 -0800 (PST)
From: Babanpreet Singh <bbnpreetsingh@gmail.com>
To: openembedded-core@lists.openembedded.org
Cc: =?UTF-8?q?Juhandr=C3=A9=20Knoetze?= <juhandre.knoetze@windriver.com>,
	Babanpreet Singh <bbnpreetsingh@gmail.com>
Subject: [PATCH] libsdl2: add alsa-lib to PACKAGECONFIG rdepends
Date: Sat, 12 Dec 2026 05:28:28 +0000
Message-ID: <20261212052828.7-1-bbnpreetsingh@gmail.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sat, 12 Dec 2026 05:28:40 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252684
Content-Type: text/plain; charset="utf-8"

The runtime dependency on alsa-lib is not added automatically and SDL audio fails to start if
alsa-lib is not in the image:

  Failed loading libasound.so.2: libasound.so.2: cannot open shared object file: No such file or directory

Add it to the alsa PACKAGECONFIG rdepends.

Signed-off-by: Babanpreet Singh <bbnpreetsingh@gmail.com>
---
 meta/recipes-graphics/libsdl2/libsdl2_2.32.10.bb | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/meta/recipes-graphics/libsdl2/libsdl2_2.32.10.bb b/meta/recipes-graphics/libsdl2/libsdl2_2.32.10.bb
index 6038d3eb1d..aec9509f32 100644
--- a/meta/recipes-graphics/libsdl2/libsdl2_2.32.10.bb
+++ b/meta/recipes-graphics/libsdl2/libsdl2_2.32.10.bb
@@ -65,7 +65,7 @@ PACKAGECONFIG ??= " \
     ${@bb.utils.contains('DISTRO_FEATURES', 'wayland', 'wayland gles2', '', d)} \
     ${@bb.utils.contains("TUNE_FEATURES", "neon","arm-neon","",d)} \
 "
-PACKAGECONFIG[alsa]       = "-DSDL_ALSA=ON,-DSDL_ALSA=OFF,alsa-lib,"
+PACKAGECONFIG[alsa]       = "-DSDL_ALSA=ON,-DSDL_ALSA=OFF,alsa-lib,alsa-lib"
 PACKAGECONFIG[arm-neon]   = "-DSDL_ARMNEON=ON,-DSDL_ARMNEON=OFF"
 PACKAGECONFIG[directfb]   = "-DSDL_DIRECTFB=ON,-DSDL_DIRECTFB=OFF,directfb,directfb"
 PACKAGECONFIG[gles2]      = "-DSDL_OPENGLES=ON,-DSDL_OPENGLES=OFF,virtual/libgles2"
-- 
2.43.0

