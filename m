Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.12276.1798621864223151467
 for <openembedded-core@lists.openembedded.org>;
 Wed, 30 Dec 2026 01:11:04 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=huLaVnMf;
 spf=pass (domain: gmail.com, ip: 209.85.214.181, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f723cd65f8so30257585ad.0
        for <openembedded-core@lists.openembedded.org>; Wed, 30 Dec 2026 01:11:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798621864; x=1799226664; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NDLMl5mnU4BAqXIerfxYfBds+nxxEZvbX/Yyd2SAWsQ=;
        b=huLaVnMfJxBeP+gsaZd7MohatQzAu3aW8nbnh1O/8w6jQ35plt0caRTnB40n5Xo5V2
         hz7XQ5r/AbrRALlzKPXwBTWA3NQOsbG0Riy+a2hOGAFcVRXvSiodz7c/96/OaacC2WW2
         YL9yjCbdRehofzzC/adIdFMGsWoKmvN5uLxM2WmCSPgqeiEtTp2H6O3Rky12Jyu7KxVL
         CTUyhIx7O6jJQmu+wKAJ9q1Ek1wg29RUuUQuT8bM0Un5469fX2XbnBLW8tRusb2u6CQc
         QS0DcMsHz5vOB19hRszd3kIdhYEfmQKuhY/1J0b6lXRGn1igoa1bHkrRlvrQnFc2h9xQ
         Smag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798621864; x=1799226664;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NDLMl5mnU4BAqXIerfxYfBds+nxxEZvbX/Yyd2SAWsQ=;
        b=Dz2dTLnXJiMgf0fL1fW97Tqg12DR5mlUP0vT7Q3m17X3k7C8xxXhuOpU358nMnx/nE
         FG1bvZhVzPATPZ2ayWu8zA2o+tRVpwLsubxRxC4s2WGPSmZlIyzUIol4Kth8C7PYGx8q
         z/aRQ36nMJdYV5zESHvlT+d/S9dnxwOXcZnUQg6lyYQuk7Zyb4JImIAgTb6sF5ekF8MI
         ou4wQy+hCmjyYtNYHWdpQqiGRm1n4JwAXIm/AfYeLcFuU4tpCxj3E5dkdCEtaOOCq/0g
         KAAeoy+8/JXzFPHuq81kXn78NAzXXHYjcnzGspwffNqj0jDycq5u+HpEoKt9GSc0Q7Wf
         0UDw==
X-Gm-Message-State: AB4q+uH4VdYibic0A6aQmw8LNaldG1cgWbtmPuoU3SKtWmjkgHJhP24D
	8hQvpqlYD3yawCX5Mk5PcNAHL3zA4FhBXkAXBOJdTiNJXa/2ZMQEqXA/VAjf8g==
X-Gm-Gg: AZFdTZe4pdqYoPhJGkcbA3Eb19gg2dHWuIiyzb1pBovNneqS+a7+nmwnlVNHVgiwQ6D
	qztQ5J1MuunTJyt5Qjp4SQIICAbq+5VVWQuO8fJtmHx2nrlFotXu8E6N0X0KHZEth2ISU7JYVQ4
	nUzRSDFEiePOwEtA3q2TVoWzCwqR9IRlEZKuMup8ZnAr+JYuL6nljeeauBfqfFHmmjhmk4Gr9G1
	vH1GNXyRA80Q0ZDe/Li1PrM5DHX0NbEnW7S8Dv6PfcB7AcZJnCRvDHCS3e2kVSUqQADghDW6U7o
	+1YXek4PPBbGqs4xcGWqhToICp9qetPHiCjXdhNHHnTcQewsg2d1WqYQOEUqprgm64lNRFmz7Lp
	9SWpcRHeoarYKQsCpXZhxwGCf7ue7/wdcrgypOonJT/Zms19q0jNaOoF/VCOreAG8qxeFITPadp
	auwBnz/8XoEfotMxxCN1qnJ87RyaSisMQVTeYX2SmWDX0twVXf2gEZns+xzfWog+u0cJkNgw2M3
	KVMz07G4woTRdwL8Nwu+PBZyFYdJGlOSXzvOWSKJXwOqMS9/MK4Jsal9Or59RtshqlF/berBH0K
	bwVe7n6mPtCEhm1p9BRLTQI0zL88QdcwNPWqQ0usBpVi4OsllC/8QfsVtbEJ+5kKpwroRb+0vxb
	YLoaIME4JpELYlb7zKSTBxPnh1R5jT0Ot6qIIZk/4ql8s7ngoKj7x16qVXVbgXpVhmg==
X-Received: by 2002:a17:90b:4f42:b0:3bc:25c:4ef5 with SMTP id 98e67ed59e1d1-3bc026b923cmr12572906a91.42.1798621863552;
        Wed, 30 Dec 2026 01:11:03 -0800 (PST)
Return-Path: <ankur.tyagi85@gmail.com>
Received: from NVAPF55DW0D-IPD.. ([147.161.217.9])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bae938e379sm29914113a91.4.2026.12.30.01.11.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 01:11:03 -0800 (PST)
From: ankur.tyagi85@gmail.com
To: openembedded-core@lists.openembedded.org
Cc: Ankur Tyagi <ankur.tyagi85@gmail.com>
Subject: [OE-core][PATCH 13/14] wireplumber: upgrade 0.5.20 -> 0.5.21
Date: Wed, 30 Dec 2026 22:10:12 +1300
Message-ID: <20261230091013.1040055-13-ankur.tyagi85@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261230091013.1040055-1-ankur.tyagi85@gmail.com>
References: <20261230091013.1040055-1-ankur.tyagi85@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 30 Dec 2026 09:11:08 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253843
Content-Type: text/plain; charset="utf-8"

From: Ankur Tyagi <ankur.tyagi85@gmail.com>

* Reverted naming NVIDIA, AMD and Intel sound cards "Graphics Card", as it
  also matched sound cards that are not graphics cards.

PTEST PASS:
/usr/lib/wireplumber/ptest
DURATION: 33
END: /usr/lib/wireplumber/ptest
2026-12-30T09:00
STOP: ptest-runner
TOTAL: 1 FAIL: 0

Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
---
 .../{wireplumber_0.5.20.bb => wireplumber_0.5.21.bb}            | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta/recipes-multimedia/wireplumber/{wireplumber_0.5.20.bb => wireplumber_0.5.21.bb} (99%)

diff --git a/meta/recipes-multimedia/wireplumber/wireplumber_0.5.20.bb b/meta/recipes-multimedia/wireplumber/wireplumber_0.5.21.bb
similarity index 99%
rename from meta/recipes-multimedia/wireplumber/wireplumber_0.5.20.bb
rename to meta/recipes-multimedia/wireplumber/wireplumber_0.5.21.bb
index ea5f1066a4a..ae823f27c05 100644
--- a/meta/recipes-multimedia/wireplumber/wireplumber_0.5.20.bb
+++ b/meta/recipes-multimedia/wireplumber/wireplumber_0.5.21.bb
@@ -10,7 +10,7 @@ DEPENDS = "glib-2.0 glib-2.0-native lua pipewire \
     ${@bb.utils.contains("DISTRO_FEATURES", "gobject-introspection-data", "python3-native python3-lxml-native doxygen-native", "", d)} \
 "
 
-SRCREV = "98b35b54a20b601b8861c1d780a9de008dadfbf0"
+SRCREV = "e1517228aba0b604bfdc410e4ae58a5faee1deba"
 SRC_URI = "git://gitlab.freedesktop.org/pipewire/wireplumber.git;branch=0.5;protocol=https;tag=${PV} \
            file://run-ptest \
            file://90-OE-disable-session-dbus-dependent-features.lua \
