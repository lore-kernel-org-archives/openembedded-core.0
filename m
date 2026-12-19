Received: from mail-qt1-f182.google.com (mail-qt1-f182.google.com [209.85.160.182])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.8845.1797647171768514921
 for <openembedded-core@lists.openembedded.org>;
 Fri, 18 Dec 2026 18:26:11 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=ocJLeiMv;
 spf=pass (domain: gmail.com, ip: 209.85.160.182, mailfrom: bruce.ashfield@gmail.com)
Received: by mail-qt1-f182.google.com with SMTP id d75a77b69052e-55ade1de0b4so23519431cf.3
        for <openembedded-core@lists.openembedded.org>; Fri, 18 Dec 2026 18:26:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797647171; x=1798251971; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=C3KLa6+bK0jrYS57/dwcPdkuWa+83jwjqbDm/jMdoaA=;
        b=ocJLeiMvS0f9OeMhDFgKuLqDTeYvN5yZCYZXnWSjahhfF5Vu14m/O34u18Jvju7D2z
         MQvniG1wRK8aQd1TsgWShievrjQ34UwAWjtQJiuMoefilxHFYUPnB1P5GpCKWvpun75+
         IdrWfvr+dVQY7V2pccZWh1jnDzwH8Ho3D4sc9J9zfjnkGCBZFzS+L6FwZbsqheMrnMUY
         tsGpPdeuB9Ilc83PnjJUbkB7zhhMCK6ven5YN7yf0rjYTkPRRJ4iLGrud4v+Vzc84Dnw
         nyyf9LNeXxY/8Ib7i2NpxVvPuku4uY3OG5fguLIRUmR+/19PNs3jrFCYscd99CguTF2Q
         KA1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797647171; x=1798251971;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=C3KLa6+bK0jrYS57/dwcPdkuWa+83jwjqbDm/jMdoaA=;
        b=d/fKl8wYZ60v082zKNb6ExG/eciOpEnPothHQ6PDSj178x/KOy23C48fMGGPOiad29
         AQss0ZVOxxim86wVtKzLwtn2YtsQbQVH6HplwFrYBkfJqb7fQztxx9+6YS63V9UK9cBv
         DwaN/vADssfDE3duyo/redYZXS5lPP+Ygb4zCGOOnXiJdZWLGlDmtG9noH9Qg/ZUCg64
         yHiN3ZLzlxxlFhT0sYwcjPNS046wMWz+MgtCOsGMVsLQJMop5nVx7ymzv8bJ/nAzlnQw
         tz8Nwx5sYBgf/I3SijWAyfpUNaCqXJwE7ZDblFB0IZiDeCudAO5GED5QrckF8tu5SUE8
         DCSA==
X-Gm-Message-State: AB4q+uH/DVPDuQcgq9lFJUFcmzenuTE9WftJxMBTgCFoCgJsL+T3pseb
	d07y4bPaRlulG4IfR5eliAfGGU0aVFDZNhr+DyzMS7845Nx3ykAFwePaiaMnatX0
X-Gm-Gg: AZFdTZcZ0A8nxlMwnaVeWuCAJ51XM+PFWeZTz64JduYM8XfLPf5rEQUixBmINYVBTSV
	kqjM1f9ri8YW/ryeJzh0nqjuz3uchKvd6TEUUh7L1Z/cHjPQiJC5pEiYWaR8IjmtRKTSeehyRSr
	fQvhbdvWJ7+DIuH4VF2D7oEexbfDWhH8FJPlqtODbBZmclKY4yn+/Eci4QpyKOohCXRp7Ev23MR
	7gIec8aotrC1ELSKbsbVjcS7p8TI5x314SQdO1S00MzFHrHOKS70xWEPAFpbMV9uI5ZzT2O/8pv
	t9ktKK/N/gimXgX/dEfzhVQapvvzVbYeBvdz3Ld1oiGiTnKzU6bP4WVvjYaYpEDmwRio+alfFiO
	kLb3nGs2NsebzTlsgZQDJibpd3d1VNsoVbpuK0bEU8DvgVf5fNyjiAIOLNGZmTcMiHGxf33Q62i
	CTCFTnHIm7l8aSrm/SfA0h3cOJvE14GeusY8C43pfz0S6crJULJ8IXtstLiMlkM16uEh9N4DyLO
	0amWPY3MXMTtkHhTv9ULAR/q2SHTlVynkZLyAqmaHhQqqEWwMcnLLJZurYiDzfISZSvRc4Y9nag
	HPKs7rVvponrcETcc10q6rrS1AXot2U6xjqYytlcnDBSb5rjGRYag8kCH/qKgTOLthNFqqK4kzX
	Q1E/OqnBAdK5V+YaRcHL4huedMGiKU41LzvHjqQ7vXKNZL7WDWT6mYO15aszy5i0LyBQiHRV7ih
	JTCmzepHTthiKrZg7EwFM7rH7+uADihEEyM+YlMgIFBS0D463oJzBtwt07ta79OVp+
X-Received: by 2002:a05:622a:411:b0:55e:af7e:8ea1 with SMTP id d75a77b69052e-5606a639e5fmr7893341cf.69.1797647170651;
        Fri, 18 Dec 2026 18:26:10 -0800 (PST)
Return-Path: <bruce.ashfield@gmail.com>
Received: from bruce-XPS-8940.localdomain (pool-174-112-34-35.cpe.net.cable.rogers.com. [174.112.34.35])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5606a653c03sm3988571cf.12.2026.12.18.18.26.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 18:26:10 -0800 (PST)
From: bruce.ashfield@gmail.com
To: openembedded-core@lists.openembedded.org
Cc: mengcc@amazon.com,
	raj.khem@gmail.com
Subject: [RFC PATCH 3/3] kernel-devsrc: normalize the LLVM tools in auto.conf.cmd
Date: Fri, 18 Dec 2026 21:26:07 -0500
Message-ID: <20261219022607.3045537-4-bruce.ashfield@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261219022607.3045537-1-bruce.ashfield@gmail.com>
References: <20261219022607.3045537-1-bruce.ashfield@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sat, 19 Dec 2026 02:26:17 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253350
Content-Type: text/plain; charset="utf-8"

From: Bruce Ashfield <bruce.ashfield@gmail.com>

auto.conf.cmd records the CC/LD/AR/NM/OBJCOPY values the kernel was
configured with, and kbuild re-runs syncconfig on target if they don't
match. The GNU tools are rewritten to the bare names the on-target make
uses, and clang's CC to "clang", but ld.lld, llvm-ar, llvm-nm and
llvm-objcopy are left as recorded, including any arguments from
TARGET_*_KERNEL_ARCH.

Rewrite them to the bare names that 'make LLVM=1' uses, so a clang
kernel's devsrc matches an on-target LLVM=1 build.

Reported-by: Mengchi Cheng <mengcc@amazon.com>
Signed-off-by: Bruce Ashfield <bruce.ashfield@gmail.com>
---
 meta/recipes-kernel/linux/kernel-devsrc.bb | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/meta/recipes-kernel/linux/kernel-devsrc.bb b/meta/recipes-kernel/linux/kernel-devsrc.bb
index b5c1e2edc2..5059a0b3f3 100644
--- a/meta/recipes-kernel/linux/kernel-devsrc.bb
+++ b/meta/recipes-kernel/linux/kernel-devsrc.bb
@@ -465,6 +465,12 @@ kernel_devsrc_install_build() {
         else
             sed -i 's/ifneq "$(NM)" ".*-linux-.*nm.*$/ifneq "$(NM)" "nm"/' "$kerneldir/build/include/config/auto.conf.cmd"
         fi
+        # clang: record the bare LLVM tool names that 'make LLVM=1' uses on
+        # target, dropping any trailing arguments or whitespace
+        sed -i 's/ifneq "$(LD)" "ld.lld.*$/ifneq "$(LD)" "ld.lld"/' "$kerneldir/build/include/config/auto.conf.cmd"
+        sed -i 's/ifneq "$(AR)" "llvm-ar.*$/ifneq "$(AR)" "llvm-ar"/' "$kerneldir/build/include/config/auto.conf.cmd"
+        sed -i 's/ifneq "$(NM)" "llvm-nm.*$/ifneq "$(NM)" "llvm-nm"/' "$kerneldir/build/include/config/auto.conf.cmd"
+        sed -i 's/ifneq "$(OBJCOPY)" "llvm-objcopy.*$/ifneq "$(OBJCOPY)" "llvm-objcopy"/' "$kerneldir/build/include/config/auto.conf.cmd"
         sed -i 's/ifneq "$(HOSTCXX)" ".*$/ifneq "$(HOSTCXX)" "g++"/' "$kerneldir/build/include/config/auto.conf.cmd"
         sed -i 's/ifneq "$(HOSTCC)" ".*$/ifneq "$(HOSTCC)" "gcc"/' "$kerneldir/build/include/config/auto.conf.cmd"
         sed -i 's/ifneq "$(CC_VERSION_TEXT)".*\(gcc.*\)"/ifneq "$(CC_VERSION_TEXT)" "\1"/' "$kerneldir/build/include/config/auto.conf.cmd"
-- 
2.43.0

