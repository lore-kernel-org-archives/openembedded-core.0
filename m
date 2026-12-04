Received: from mail-pg1-f178.google.com (mail-pg1-f178.google.com [209.85.215.178])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.25.1796411980907981388
 for <openembedded-core@lists.openembedded.org>;
 Fri, 04 Dec 2026 11:19:40 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=Dru5IQdE;
 spf=pass (domain: konsulko.com, ip: 209.85.215.178, mailfrom: tim.orling@konsulko.com)
Received: by mail-pg1-f178.google.com with SMTP id 41be03b00d2f7-cdebab6fdb3so659050a12.2
        for <openembedded-core@lists.openembedded.org>; Fri, 04 Dec 2026 11:19:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1796411980; x=1797016780; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SevHJtK7Am0RtzsrAZteeO8XRvnP/48HdlE8NNizuqY=;
        b=Dru5IQdEnmrxrkuVsreIE6H3Btv8vQctN9bNdZS9++twFfjxb8KpfRpody51zPcvtX
         NJI5Ny84qSJrNEMRZnseLBKAx45NwWiXLuqdKFwcTHcJfG8Zqv+gfI2z+g26TDTCj+f6
         L9i2nrRIblBnknTtacDZaUNMq8VArUY7nLsgk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796411980; x=1797016780;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SevHJtK7Am0RtzsrAZteeO8XRvnP/48HdlE8NNizuqY=;
        b=bPtCQ3bwQVj6IpVLcg+zKjZPut6jIz+m7FtTJacmjY7Ad5Uj3X6r1WY5B0Dna/fdeJ
         ZVR79XLWoybMYD8IgqZRzj/APRIXXYU55eCkdAgGQxMkQF9X6v0QBPxoBs7PULW62pbW
         LhHivE5cDTde9pheJI6mjEa3sL9UdGYE8OXfu+mDEBM1SX0PFQoaNTj5gtfVMjCloYS2
         c449Li4sC8LH9mzOAe+AVRXrM1kS9KRPMUPKKVAMmdPiBiI/JBWuEwBbkKd1x1i2wnfp
         7amXadDoi4drAJlHozTh/7dHbXtDnfx0BdEv5XGjeMK0u2oQ69yZTrzrQdK9AskFRl++
         LsIg==
X-Gm-Message-State: APuU4Z99xayM0u8UVLqzkxnxcAnN5Vl/3hR3qgU694HtsKqeZ5b+QeK0
	N57JaO14zgSQ981O5x1z0W98RMOsoMQNCmCXLuG0gcA3fjxEaQyJsGNt/hm/yniFz6yB+gCrlpt
	oGqfF
X-Gm-Gg: AZFdTZco2ii3O39gRfGt5N2+QlixP3aHx97epCgYl2OY1NrKpgNG5A805uSMFUbmpls
	1h6Y/51N8VerrgRO3oC8AM74rPiQefx76oH7W0aJEs0gwu2PKsnbpxnLxkh2wMBPQ1V9Rqc0urL
	wkaoP9sHpBqCCvMo0GYsRCR249twnkof7QXlJyRH8t4RnNqtJ70wyXKaDWLW1wWxj33pCGAYfGO
	o8f7n3wBO/ozZUNVmz3F6B3jQmyxCZM4gH3yPgYJUB5CUc1muMhdTgNqGO24MR6pi2h01TyA9Zj
	kMb1mvNWS14ctlwwIqr4Yqtf06D9BbQyxGAvWJhrqRFs5kQw+/NRNa7xzLBMiNo5Mc236/WdGM4
	7deFyzFJEGvffAQ9FQ78kRded55BBrT7I5nn39mlgGFmxIPChpc0qZTOpYqnadHBJM+4PFSrrMY
	61uWYlbR/tF4QoUU8weiwKWCMaTqhcXXSpWSXcU/VRoavm5V5EAIpXjQppYTnOTV379keeSGXTW
	lR4zxSxy8FJhVTdSZOEpXUQ8g0UbinYEr+D9wIHOX+rCoZdFlvZwYTbKMkEa4VhGMZ9wd0AOdQP
	qYXyXBEfKSE8Qi+Y+MBpBIOewtd9Wp93kBcu8S7Psm3vRF3yFx+GnPPxoOtKqFaCQqaNi/9ijBQ
	H9Z6ZMa9qAAGYi2Q=
X-Received: by 2002:a05:6a20:ef09:b0:3f2:acd9:132e with SMTP id adf61e73a8af0-415623211aamr2387229637.61.1796411980157;
        Fri, 04 Dec 2026 11:19:40 -0800 (PST)
Return-Path: <tim.orling@konsulko.com>
Received: from localhost ([2606:c800:6024:2000:5eeb:9d70:b81f:8b6])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce123809ea1sm1902049a12.30.2026.12.04.11.19.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 11:19:39 -0800 (PST)
From: Tim Orling <tim.orling@konsulko.com>
To: openembedded-core@lists.openembedded.org
Cc: Tim Orling <tim.orling@konsulko.com>
Subject: [PATCH 7/7] vim: upgrade 9.2.0993 -> 9.2.1470
Date: Fri,  4 Dec 2026 11:17:24 -0800
Message-ID: <20261204191922.676542-7-tim.orling@konsulko.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261204191922.676542-1-tim.orling@konsulko.com>
References: <20261204191922.676542-1-tim.orling@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 04 Dec 2026 19:19:46 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252098
Content-Type: text/plain; charset="utf-8"

Includes security fixes:
0602bcceb patch 9.2.1421: [security]: MS-Windows: jobs can run from current dir
8da4660cf patch 9.2.1352: [security]: 'tagsecure' can be bypassed by escapes
188a790b0 patch 9.2.1346: [security]: possible code execution via powershell ftplugin
cd50664ab patch 9.2.1342: [security]: command execution with CSS omni completion
bdcb63d47 patch 9.2.1309:[security]: heap-buffer-overflow with two SOFO sections
a448e0c6b patch 9.2.1308: [security]: socketserver does not verify permissions
b93c000dd patch 9.2.1201: [security]: code injection via cargo quickfix plugin
7670338d8 patch 9.2.1178: [security]: code injection via rmd syntax pattern
05d704d28 patch 9.2.1177: [security]: possible code injection via rubycomplete
2942c934e patch 9.2.1090: [security]: ex command injection in sign jump
e41756455 patch 9.2.1014: [security]: overflow in undo file entry size check on 32-bit arch
e4f51e505 patch 9.2.1013: [security]: out-of-bounds access in libvterm CSI 8 t resize
331d5d670 patch 9.2.1011: [security]: arbitrary Ex command execution during C omni-completion

For full comparison of changes, see:
https://github.com/vim/vim/compare/v9.2.0993...v9.2.1470

Tested by editing a file with vim and vim.tiny on qemux86-64.

AI-Generated: Uses Claude Code (Claude Opus 5.5)
Signed-off-by: Tim Orling <tim.orling@konsulko.com>
---
Test results:
No ptest. On qemux86-64: vim and vim.tiny report patches 1-1470 and
edit and save a file in batch mode.

 meta/recipes-support/vim/vim.inc | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/meta/recipes-support/vim/vim.inc b/meta/recipes-support/vim/vim.inc
index 29efe6fb0a..f17a0d529f 100644
--- a/meta/recipes-support/vim/vim.inc
+++ b/meta/recipes-support/vim/vim.inc
@@ -18,8 +18,8 @@ SRC_URI = "git://github.com/vim/vim.git;branch=master;protocol=https;tag=v${PV}
            file://no-path-adjust.patch \
            "
 
-PV .= ".0993"
-SRCREV = "ffce1ce58dd3d08110c35c8af61ad2555b344569"
+PV .= ".1470"
+SRCREV = "816b2a05e6b8235a002fff719ea91e0f532a50f6"
 
 # Do not consider .z in x.y.z, as that is updated with every commit
 UPSTREAM_CHECK_GITTAGREGEX = "(?P<pver>\d+\.\d+)\.0"
-- 
2.47.3

