Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.19121.1797702974523832821
 for <openembedded-core@lists.openembedded.org>;
 Sat, 19 Dec 2026 09:56:14 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=ctLRZIEt;
 spf=pass (domain: smile.fr, ip: 209.85.221.47, mailfrom: yoann.congal@smile.fr)
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4ed8035aad4so924450f8f.2
        for <openembedded-core@lists.openembedded.org>; Sat, 19 Dec 2026 09:56:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1797702973; x=1798307773; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=RUxskL1pHxWxTJ0laAjZahVx2AODhWktSY6rectrXeE=;
        b=ctLRZIEt+LKrFyVM4oOrkHk14p+0mMNH/G3hGFYWH4yQeg0Lp4kTICQPw/adZaN3K5
         OI+Y/eW5ognDx2lE05/zXkvOO1FaR/q3MvGR/tiLqz0TB8xT45WKrm5T6Mwr2KbmNben
         e5liiJFPieuX59NOj/WJP5LStt4h4Uprbl+hpaozPvtIY+mKOUnA+zCxM1UmOGC4VBxp
         g6y91avBvFabFNdtquq7Yq5bxJ/I6fxpkXPGEbau7arLdicCNG3HUz3twbqG3eEa0xYU
         nxPNjwDcZ0Bf1NOhHP3Kjzg2GFmGTUzUKkcek8EdQNqIFmbf2e8AeHO2XiWo8PMrVmHf
         dhSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797702973; x=1798307773;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=RUxskL1pHxWxTJ0laAjZahVx2AODhWktSY6rectrXeE=;
        b=z0aWjNFjlTye2sdPPPTQW5i84QRqyB2b/hxXn4louauQ+zkut9iG3EtTrKObgaKF6y
         LV9k3obWm7UDIdGo3DOD1SyMylRxjrvgn+HGVXmgZrrKMOvLLsZlo/J4vIHDOb1++V9Q
         FCGJecg+Ojd8v5u3y5WHW5Chv4AF82qToZ2I20vp4Moc4K8FRW9Cl4oO+ZSHU8GIl+Ty
         4vb0V1ompbtm+rAmgysDfSh4nleilIHRVXdLCaQB1RY5RHzSDQ3x5gx4l/Xfkj7H4KW9
         tmROeu82HZeA22cUiuqGgOnj62ceoZjZnZRChbbwT85DhkHNQZ3M440DRnd+qBT3zSuV
         w1dw==
X-Gm-Message-State: AB4q+uHWiW30YZC/bQqe9w1rllb4ea3zBjlwAaUcf6kLEuwavjiqkx9Z
	RVQWX99cPO4ied0btQf17uvoJVqrFju3vTohPWgQtRwjMEoxrDV2RflkmkmXWFmnE+cILYtYt/6
	DKLXdzBU=
X-Gm-Gg: AZFdTZd1msxic9+FlbHqiDWArrlVeELAW2KmYyFFrNm2jVaLZcrA9E5VhI/Js45u/ab
	w3xLeNE7XF9u+GoJJArrAqjXGUpTagi/CTSsyJrbWXvp9UcdU5ZmnIGvo+1CwYjMhQLdIxaFD7j
	QhMT57fJ1qu5H5NVTiqZ1i/CyQu2igL4rTevizKeQ+AsDV1BY+cQGCUCw/v2MEH/NVWcYODZoTh
	yhCDi2ebxoP8Ho/rLE74LYcjSYnHaxJ5f0n/fm3uMnN+Ow56kMa7vMwStlAqNar8EMShDys9SZt
	Ha3ela9aSg9pTH6ZBTy2mK50DPPj2YxG/PCJtT2bZtqOXtSslNf+MQiI6P+LfgdV3oBLlJYJtof
	/+lzmwtVerCTJWKUfF8wBqJXuLgFLzy99wTKMySCLyludaFrk2Yfm4flI5QFI7qVpdlMzOr44eB
	+eHa+KEbGmU8gKGjBCzFaC0wg90cPNPsPXmjDAdIg1jcZ+wgDMFRC39rL3bJkbOKEmel0Mcm17q
	YbQT6724/Bx2MipToNVPfu1fADpwhYJQd/0bB/huWdXa6wO73Yt/eQEBiEt1jqFsLgeBoeKpNpr
	cG5EeTu2EqzsGK6LXEq5xNMQrXcSom70USn3WWT3rHWpvCc1MPwqJhFNkIJaBJDpPnZctKWyu2G
	k1h6YbXWc7cvdkRFwUwYY0OMd+iAVZwh2aRj04nJeGgTBjPDOXQ==
X-Received: by 2002:a05:600c:8519:b0:4bb:6b6b:fbaa with SMTP id 5b1f17b1804b1-4bdb28b7e3cmr36978635e9.16.1797702973016;
        Sat, 19 Dec 2026 09:56:13 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from FRSMI25-LASER.home (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4fe89esm79451005e9.15.2026.12.19.09.56.12
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 09:56:12 -0800 (PST)
From: Yoann Congal <yoann.congal@smile.fr>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][wrynose 12/25] binutils: Patch CVE-2026-91781
Date: Sat, 19 Dec 2026 18:54:15 +0100
Message-ID: <73d492164bff8e3d46cff92c519efd389c51cfb8.1797702304.git.yoann.congal@smile.fr>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1797702304.git.yoann.congal@smile.fr>
References: <cover.1797702304.git.yoann.congal@smile.fr>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sat, 19 Dec 2026 17:56:18 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253394
Content-Type: text/plain; charset="utf-8"

From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>

NVD[1] lists only 2.47, but PoC ([3], attachment 16881) reproduces the SEGV on 2.42 and 2.46 too.
So, backported fix from [2] to 2.46

References:
[1] https://nvd.nist.gov/vuln/detail/cve-2026-91781
[2] https://sourceware.org/git/gitweb.cgi?p=binutils-gdb.git;h=7322e9bc30cb282575a701c307851fd3d66fee68
[3] https://sourceware.org/bugzilla/show_bug.cgi?id=34449

Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
Signed-off-by: Yoann Congal <yoann.congal@smile.fr>
[YC: upstream commit 67974995c69f5502c423ae3c1b0c2ae3cd29d7ea]
---
 .../binutils/binutils-2.46.inc                |  1 +
 .../binutils/binutils/CVE-2026-91781.patch    | 36 +++++++++++++++++++
 2 files changed, 37 insertions(+)
 create mode 100644 meta/recipes-devtools/binutils/binutils/CVE-2026-91781.patch

diff --git a/meta/recipes-devtools/binutils/binutils-2.46.inc b/meta/recipes-devtools/binutils/binutils-2.46.inc
index f798d6f1a00..10a15f564a8 100644
--- a/meta/recipes-devtools/binutils/binutils-2.46.inc
+++ b/meta/recipes-devtools/binutils/binutils-2.46.inc
@@ -43,4 +43,5 @@ SRC_URI = "\
      file://CVE-2026-15003.patch \
      file://CVE-2026-18220.patch \
      file://CVE-2026-3441_CVE-2026-3442.patch \
+     file://CVE-2026-91781.patch \
 "
diff --git a/meta/recipes-devtools/binutils/binutils/CVE-2026-91781.patch b/meta/recipes-devtools/binutils/binutils/CVE-2026-91781.patch
new file mode 100644
index 00000000000..ff14147097c
--- /dev/null
+++ b/meta/recipes-devtools/binutils/binutils/CVE-2026-91781.patch
@@ -0,0 +1,36 @@
+From 03e5dab2f6f1b3ccc151722f189642614fa09f13 Mon Sep 17 00:00:00 2001
+From: "H.J. Lu" <hjl.tools@gmail.com>
+Date: Thu, 30 Jul 2026 15:47:05 +0800
+Subject: [PATCH] x86-64: Return SHN_COMMON on non-ELF input
+
+elf_x86_64_common_definition segfaults on PE/x86-64 input.  Return
+SHN_COMMON on non-ELF input.  Linker now gets assertion fail at
+bfd/coffgen.c:575, instead of getting segfault.
+
+	PR ld/34449
+	* elf64-x86-64.c (elf_x86_64_common_definition): Return
+	SHN_COMMON on non-ELF input.
+
+Signed-off-by: H.J. Lu <hjl.tools@gmail.com>
+
+CVE: CVE-2026-91781
+Upstream-Status: Backport [https://sourceware.org/git/gitweb.cgi?p=binutils-gdb.git;h=7322e9bc30cb282575a701c307851fd3d66fee68]
+Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
+---
+ bfd/elf64-x86-64.c | 3 ++-
+ 1 file changed, 2 insertions(+), 1 deletion(-)
+
+diff --git a/bfd/elf64-x86-64.c b/bfd/elf64-x86-64.c
+index abf97b2dde5..0d1ef1d38bc 100644
+--- a/bfd/elf64-x86-64.c
++++ b/bfd/elf64-x86-64.c
+@@ -5518,7 +5518,8 @@ elf_x86_64_common_definition (Elf_Internal_Sym *sym)
+ static unsigned int
+ elf_x86_64_common_section_index (asection *sec)
+ {
+-  if ((elf_section_flags (sec) & SHF_X86_64_LARGE) == 0)
++  if (bfd_get_flavour (sec->owner) != bfd_target_elf_flavour
++      || (elf_section_flags (sec) & SHF_X86_64_LARGE) == 0)
+     return SHN_COMMON;
+   else
+     return SHN_X86_64_LCOMMON;
