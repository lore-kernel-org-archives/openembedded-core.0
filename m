Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.856.1798506510759684554
 for <openembedded-core@lists.openembedded.org>;
 Mon, 28 Dec 2026 17:08:30 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=MoBbZaCB;
 spf=pass (domain: konsulko.com, ip: 209.85.214.180, mailfrom: tim.orling@konsulko.com)
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f47a86637fso29582995ad.1
        for <openembedded-core@lists.openembedded.org>; Mon, 28 Dec 2026 17:08:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1798506510; x=1799111310; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZtoIVCt3K1RZirgGLCEjxr8TAicdwTPUT/Y2RYPNaVQ=;
        b=MoBbZaCBD6WVAqtelyUaNVdZVXfj7DiaUBZ6iJUFKrcYFiUrBFZQJES+n+PhVdtulL
         5SN4HBj+298NfHy0w7eLRDgMfWmu3cCEE4NVP7FvpU2UTf65ow6v+meNOddgmMNUK1Fx
         gpxSHHSso0KTBZmOQD997CQBM3MoRpIlu1a7g=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798506510; x=1799111310;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZtoIVCt3K1RZirgGLCEjxr8TAicdwTPUT/Y2RYPNaVQ=;
        b=msubfEITaHv3SGjyWVkBO3DU6rSMT1Pbf2q3Uh+Xw/0Aog+lLpvhOX/P2s9gSiEQju
         wOy+ZAYw8849CLYFSkeznNWKkhO+H/jej5lwUEkKwOZOVi9bQ1xmMujFFxF4Lwb5KLFg
         NfCb9Ta0/9WMSWctocHE5EuWddDoneFnSzIzsDuSfmSUn4gua6TBRlkSarcMt7JaiJJN
         zXe9dQdlI4fzeJekDIin96lJtZVp6Sevo1M8pJqRL+XbLkR+eeso62PYS7qo/KElar9r
         g2UnxiN6xyqWJ/NAd16USNnmuvPWX5LVljUmPPPFXZPZ3mjgMyxPGtI6EQ9gxfXbcXZG
         C+gw==
X-Gm-Message-State: AB4q+uF+E/8isxk/kAzvc6jMKV94LDXhquVMIsi/sYioSAtUI6vyHucG
	oWawBvOt4yOFGaFiPL1a7dbNTVpNxepdP8W2KiaU8a/2zcMN5xe4xfzkqFy8tWeXbk1Mc7EVkRn
	KeTlO
X-Gm-Gg: AZFdTZdkCgBqb4psOtM680mz/jK3VejL2bBf9arxVSvReUwlhuBvgr0qKCqxVnaBVIU
	eYGKyfz4is5HKdHo3RePvWYA+oaDMi7LmaaMW+aF9cd9c36wD7pDrYQYjE9FyooXsV9X20GAsm7
	NnPQGtNV5HQ+ttpJAS6EI0+gMhHeZ0x4r4aBMd0GlIvxTeK5eQpTB9fbK4qRCY2k6SoXsYvweXt
	wZHpy+A1/0laOCjJoAZyfwAGDxem11mrknu/YWsMVGafVSGHk3PuRqmP03elslB1n3rQ1v3nEpB
	wLP2R4/df4en4DTiIqv7KMeWvYbitBkrMNMudKVwGTzs3IfiTe8aFHudUvrTfxEwrZRC8yaRNBb
	i8EFF7IqCSuj5cSZ2nAXUVqe7Q+DLSZ3IjHU71wV5b/T1i7EmAvj+fJ5NCk/ZOLaFcPuaxeKDfD
	Ej2nHZqjwpLJkSeAFLGgnmuqjeFpGqcR6RpHzf6VoiXRlbLZ6jR7VULjWk3nBeuhcvjGzw8HhYO
	R6UMONphKRuePgH0jvIW/3jc410T5WETWZSfgcNQ6DDjrKs3fL2KBmH6Q5ZHpUQT1s6ToDt7+xd
	7MD5nfgbQ5KC2Yt9dgl3LEyaDsqoSI2R8CV5zdVF6Q4nj174nhAqE3pVsKPHXLNwutkqzZX4DiM
	EDwofwywXKWWx9tXDODZX53Gf2e2uhLNAMjg=
X-Received: by 2002:a17:903:234e:b0:2f7:6566:619c with SMTP id d9443c01a7336-2f772371672mr170721565ad.47.1798506509963;
        Mon, 28 Dec 2026 17:08:29 -0800 (PST)
Return-Path: <tim.orling@konsulko.com>
Received: from localhost ([2606:c800:6024:2000:8aa:ec1c:f08:6f97])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a21246asm192114895ad.21.2026.12.28.17.08.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 17:08:29 -0800 (PST)
From: Tim Orling <tim.orling@konsulko.com>
To: openembedded-core@lists.openembedded.org
Cc: Tim Orling <tim.orling@konsulko.com>
Subject: [PATCH 2/7] vim: upgrade 9.2.1563 -> 9.2.1617
Date: Mon, 28 Dec 2026 17:08:10 -0800
Message-ID: <20261229010820.1002351-2-tim.orling@konsulko.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261229010820.1002351-1-tim.orling@konsulko.com>
References: <20261229010820.1002351-1-tim.orling@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 29 Dec 2026 01:08:39 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253768
Content-Type: text/plain; charset="utf-8"

CVEs fixed:
  CVE-2026-160589
  CVE-2026-160590
  CVE-2026-160591
  CVE-2026-160592
  CVE-2026-160593
  CVE-2026-160641

Tested with vim-tiny on qemuarm64, using tests based on the upstream ones
for CVE-2026-160591 and CVE-2026-160592, which fail with 9.2.1563. Build
tested with vim on qemuarm64 and vim-tiny on qemux86-64.

AI-Generated: Uses Claude Code (Claude Opus 5.6)
Signed-off-by: Tim Orling <tim.orling@konsulko.com>
---
 meta/recipes-support/vim/vim.inc | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/meta/recipes-support/vim/vim.inc b/meta/recipes-support/vim/vim.inc
index 8862a4c4e6..6670ea2da3 100644
--- a/meta/recipes-support/vim/vim.inc
+++ b/meta/recipes-support/vim/vim.inc
@@ -18,8 +18,8 @@ SRC_URI = "git://github.com/vim/vim.git;branch=master;protocol=https;tag=v${PV}
            file://no-path-adjust.patch \
            "
 
-PV .= ".1563"
-SRCREV = "4828f9294bc654b5c274ec3cfbf1ca5e087910f9"
+PV .= ".1617"
+SRCREV = "4b44ea34f2a5cbd4df36c2f125d9a1936c2e086c"
 
 # Do not consider .z in x.y.z, as that is updated with every commit
 UPSTREAM_CHECK_GITTAGREGEX = "(?P<pver>\d+\.\d+)\.0"
-- 
2.47.3

