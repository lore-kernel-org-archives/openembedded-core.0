Received: from mail-qk1-f171.google.com (mail-qk1-f171.google.com [209.85.222.171])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.8865.1797647170398096333
 for <openembedded-core@lists.openembedded.org>;
 Fri, 18 Dec 2026 18:26:10 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=nEBMQRXC;
 spf=pass (domain: gmail.com, ip: 209.85.222.171, mailfrom: bruce.ashfield@gmail.com)
Received: by mail-qk1-f171.google.com with SMTP id af79cd13be357-95157d59e0cso72758885a.2
        for <openembedded-core@lists.openembedded.org>; Fri, 18 Dec 2026 18:26:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797647169; x=1798251969; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/BdIATtp6JhGhICwAAIL0nQQOXJsGOrO8Lqz59Vc8XE=;
        b=nEBMQRXCtA263TVcS4xZxKMcChcPaXxPS71MirTZVDM4JRhlUK0jSDEHIut+TxCkgH
         EF3Fy4zs7NfIODYqI0Sjv3lKzaEreetBLCjeoF6ENNf7/4bnveFmto8bvh1AAksPvjjo
         Z+jRPp0pvPlCJeqxdkmOgL7HqMV1s/bpXM8tSntL/8M8Ad0Df1/ORtqP4sA3JBokTYqU
         uDQMiS9I6t3wmjbZFeYCwIAwHXkTeEkEJu4Y+Gxe3rXtNeyK9/Mx9mKHlIJUyTB5tgwG
         B5yB2NVpE+bbBzWvkL/DMKjIB+c7UH/4ewYC7JxRw2E5h37KMy86mUxwFjHnHdpFMSrn
         zUtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797647169; x=1798251969;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/BdIATtp6JhGhICwAAIL0nQQOXJsGOrO8Lqz59Vc8XE=;
        b=1wg1VyDYHqOqbnUi/cEgkysCVqIVNRc8XqxEpvpkidkFLFY6yrw3OotlMkjW8uBC8F
         VcxmDz+UsyswtIBLmTcomMtEYn5lDOf98Gu3ZfwJ8LWMz0nZhKsJNBuRxtNEDlXQ2CSE
         gCAaFzpDhpjH3RCqF4xww+Nu4dppNstLX/XMAjOoI4Vi4oCv4aJpvCBop00cY0SggdP/
         6+0rhq4Rk6gb3/upsCiX6H9XfZ7C1N0+5qC0vwyO4ZIOjIJF5wpMK4xZizj/ijh+UJlS
         QOrCe6tLyqBdg+erB/nDSkgZmYfym+frc0b+Dc9LLXmKWQCVYHLNxb58zjyGLEeibw4P
         NqIA==
X-Gm-Message-State: AB4q+uG7hAyX3OrrWtwnJwjQ7MnelJQhd47YlVTtLAaHS6ouUPa7h/6K
	lXmAHiGuVrJpb/QzoytwPZLTnM+PtR2dW4RVthFwMHbC5qraMepBudgoSu880nYk
X-Gm-Gg: AZFdTZe8OotnRrVyxq5fKR7Bb85fn334MJEc2kyzpks87kRJq4Qfd3MGs+mg00FWsb0
	qWlsL0zDQW+p2+fUJEp4MLcFP48TVQV0xKYnJEw1ZKxeB5XXZT6ZoO1L2c7EeaddDwAE/d2dNJN
	/w5Tl0LTK+XBP/sM99mgD/SHl/oBz+m36FKdv8HbN9OU+GUMVLoySJrqpLmJpK8cDpgX/osyOh7
	3357ziwrEx3NO+HgpKVFax7R4skoZjLIeTQA2wviHqW/hhKcSvI13ZktzrTeg8Kkny1TMb1nWIP
	dhPX8p1a5gA5g1uoV6NaHCk2rVHFdHfBjQxTF43Af+xSA5JktBhgdZqUJObVNNeWT+fk/YaBoTP
	qxPWNPs9V0w7ElSlmDM6t3n39mwwVyhkgxuCDJelEIO8DQKaUn/AW87dCNHF3gXNbBp8SGxmj9Y
	BKE0V3x1E8FYXZ3fHSxzvNe3t6aHjVdrrvxFM9vbBlpOAhABknkyGuZp8DmQEMAPs/r3A6cPIUR
	Iq8zAiWk8jS+1PXi2zpaiXfcmFXxl9SZGwWFm7sqDvbsMkQTYvl/VOXVzHl0ftHUopVNKLwv7Ff
	UyT8rC67NjIjPnLADKDDeOUdCyRATXHxf8GyYOVF4YgTHRCfBJjHSW+/gd9n8lN/S0xbDMmX4dd
	UiMPYY50BTthIH00aqffZS41r/GMDbN71xSTZr6Eg2JIbF+4dKcD44dR4etOwcmvWxRbG/quxVl
	pYDOnuYsvbJEH6puKAT2BrB4t5l9dAvnXN7003jMG/ixYDKW9Af8Ia8tPVK7Ou9zCtoe4m9zUhh
	z+uE8O2mVIQJA==
X-Received: by 2002:ac8:59c1:0:b0:560:24a8:e14a with SMTP id d75a77b69052e-5606c4568femr2048971cf.27.1797647169307;
        Fri, 18 Dec 2026 18:26:09 -0800 (PST)
Return-Path: <bruce.ashfield@gmail.com>
Received: from bruce-XPS-8940.localdomain (pool-174-112-34-35.cpe.net.cable.rogers.com. [174.112.34.35])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5606a653c03sm3988571cf.12.2026.12.18.18.26.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 18:26:09 -0800 (PST)
From: bruce.ashfield@gmail.com
To: openembedded-core@lists.openembedded.org
Cc: mengcc@amazon.com,
	raj.khem@gmail.com
Subject: [RFC PATCH 1/3] kern-tools: bump SRCREV for merge_config.sh AR, NM and OBJCOPY
Date: Fri, 18 Dec 2026 21:26:05 -0500
Message-ID: <20261219022607.3045537-2-bruce.ashfield@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261219022607.3045537-1-bruce.ashfield@gmail.com>
References: <20261219022607.3045537-1-bruce.ashfield@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sat, 19 Dec 2026 02:26:17 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253348
Content-Type: text/plain; charset="utf-8"

From: Bruce Ashfield <bruce.ashfield@gmail.com>

The kernel's top level Makefile assigns AR, NM and OBJCOPY itself and
ignores them from the environment, so merge_config.sh must pass them to
make, as it already does for CC and LD. Kconfig tests all three:
HAS_LTO_CLANG needs the LLVM ar and nm, and X86_X32_ABI needs a
non-LLVM objcopy. Without them, a clang kernel's do_kernel_configme
drops CONFIG_LTO_CLANG_* from the fragments.

The tools are only passed when set, so other merge_config.sh callers
keep the kernel defaults.

The update comprises the following commit:

    5acdef9a76ac merge_config.sh: pass AR and NM to make when they are set

Signed-off-by: Bruce Ashfield <bruce.ashfield@gmail.com>
---
 meta/recipes-kernel/kern-tools/kern-tools-native_git.bb | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/meta/recipes-kernel/kern-tools/kern-tools-native_git.bb b/meta/recipes-kernel/kern-tools/kern-tools-native_git.bb
index b5a697adbe..ce70825771 100644
--- a/meta/recipes-kernel/kern-tools/kern-tools-native_git.bb
+++ b/meta/recipes-kernel/kern-tools/kern-tools-native_git.bb
@@ -11,7 +11,7 @@ LIC_FILES_CHKSUM = "\
 
 DEPENDS += "git-replacement-native"
 
-SRCREV = "f014472539e4f0499328de5143761414b80da1af"
+SRCREV = "5acdef9a76ac1a9502d59c8f0d0e06d5c5e1cb4e"
 PV = "0.3+git"
 
 inherit native
-- 
2.43.0

