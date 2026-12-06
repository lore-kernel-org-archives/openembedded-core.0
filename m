Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.2534.1796589257000429762
 for <openembedded-core@lists.openembedded.org>;
 Sun, 06 Dec 2026 12:34:17 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=brC8OAxT;
 spf=pass (domain: konsulko.com, ip: 209.85.214.177, mailfrom: tim.orling@konsulko.com)
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f02ee04378so24230275ad.1
        for <openembedded-core@lists.openembedded.org>; Sun, 06 Dec 2026 12:34:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1796589256; x=1797194056; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=vToVhg0xJpF6Y2U0La8kyPUaOdMdl7Z+tcl8gtkD6C8=;
        b=brC8OAxTnvE1XhfUNbs6o9ii1awII5FyVK4ibNRCDCtgOY6uQCZ7h3s1l2kzV5sSzK
         yMyDLENH97B5zHndyb7iYlgGL5xAdW+yyx0nhrLivQc78R0+HwfulegONRbAhy7GRl+/
         bfWmr3VSldkxVBE6mSv9fUDviB9d0srQyAF+Q=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796589256; x=1797194056;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vToVhg0xJpF6Y2U0La8kyPUaOdMdl7Z+tcl8gtkD6C8=;
        b=S2lzjujbo8+1J1unOZk+v0n7zaJiw8EwPN0KoqUChPDnCBPlyiDycOdm1xk/Qw1QyV
         NtkRJENUTsW/b/KdC6WcnkvkYsOInnqipZeP2N6VkIf115+GTjqdC2E0PDxOw0WEDiHW
         lKv34aQOH7TzOSjciCrgpnywWUDrRRzwyq/3X7jkfRW5DyzA7h7Cx+FtAZoauA6qIqIL
         Cq1najwJTjiLAjUKSH7LQDvuPIatM48V40ZJ0svnHzDG887gcZYH+VL37Jq7TOgEMbd8
         Rp8vUJw77eIKRIhOYXPsK2PRCc2dZFst1yM/3qFBcXbO1nKAVI8ZzQa4RjXid82aAbM3
         1Odw==
X-Gm-Message-State: AB4q+uHaovdAsfvPLF/k8PZyz2oiabFTxJM7a7HhN557fFqs9J1HwD50
	0QXQMG5UINLJsUekShwtuHv5pibOSILLrom5w9O3Qsk+BOV29OGpOrrPJaYN1M5yHnv9x2FYdQN
	hbe9a
X-Gm-Gg: AZFdTZc7rUtM4Wqd6xRlPn4FVWHeIlRUT8kyIuaRjIdnKnD7bj3An9H+gXUocOUXoYA
	NEEog+XtHEARGXkQJztPf+kSspLLVBJ+V8h1D1Cjni4iT46Yrdj1amc+Cqqlqslca2Qts5P2v7d
	jl2+qbQGjz4AIvFYO+LKXZ/83InAoOsmUSEBpBGwUxjmMVu6CLbqAHTVoCDYH/TsAoDgwpziPCg
	oCVnT228wKqVpajO8XRUtoF+Dps9q2cdN9CtF+r0Zaqrpnzns7F0j0T8QUB0vgW5DmWP+r7YitL
	cvtychn7BRzV5dVo4fcBgFVQ9WBSa8l23A6qFkJoztD8tL2lbkKlhipgVyWcsV14psr1lv+rI9/
	OfcOzNLzHb1LMWKlmhdPXQ8+hUslLl0yCfPOhDKPGFEckXz9S9kjwh3sRN8Zed/nBv57fyyqj8h
	AELBxg5856MmI+Ap3nfDjgXgm/1L2qe7ABQLEzA1ZKBcN4xcW/ezumQ6eGbo6rO1fPHThCDzYOM
	MWHwsp8xdeQ74L5egcHZ7TZ6FVdQ3jfI1t4gJThQyPeGgv9e+RCvFORjkPI7ahjw39ZIlkrJ6Yw
	TztRhmO7AN4ZmrR1TKgDQhraPyOTpb9blS156gta4SHXLqzhPjqPus0usOyS4fTEYJq/APSpqJ4
	8Mg1hwJqfQrBoAWuk
X-Received: by 2002:a17:90b:4ac3:b0:3b3:bd07:6646 with SMTP id 98e67ed59e1d1-3b5e06a46b0mr8235438a91.52.1796589256138;
        Sun, 06 Dec 2026 12:34:16 -0800 (PST)
Return-Path: <tim.orling@konsulko.com>
Received: from localhost ([2606:c800:6024:2000:f15b:d45f:b3e2:d8b4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b616632796sm5279767a91.1.2026.12.06.12.34.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 12:34:15 -0800 (PST)
From: Tim Orling <tim.orling@konsulko.com>
To: openembedded-core@lists.openembedded.org
Cc: Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>,
	Tim Orling <tim.orling@konsulko.com>
Subject: [PATCH] autoconf: PR bump due to reproducibility issues
Date: Sun,  6 Dec 2026 12:33:22 -0800
Message-ID: <20261206203411.1364493-1-tim.orling@konsulko.com>
X-Mailer: git-send-email 2.47.3
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sun, 06 Dec 2026 20:34:19 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252137
Content-Type: text/plain; charset="utf-8"

The shared sstate holds an autoconf rpm from before "classes/package_rpm:
disable rpmbuild's perllib provides generator", with duplicate perl
Provides, and hash equivalence maps the fixed recipe to it. Change the
output and invalidate hash equivalence so the rpm is rebuilt.

AI-Generated: Uses Claude Code (Claude Opus 5.5)
Signed-off-by: Tim Orling <tim.orling@konsulko.com>
---
For "perl: generate module dependencies with perl.req" v2, whose
reproducible selftest failed on autoconf's rpm [1]. AB build 5512, the
5509 branch plus this patch, testing autoconf and automake only,
passes [2]; 5509 without it failed [3].

[1] https://lore.kernel.org/openembedded-core/DNCN9K6K4Z50.2OQNDIWY4YBX0@bootlin.com/
[2] https://autobuilder.yoctoproject.org/valkyrie/#/builders/37/builds/5512
[3] https://autobuilder.yoctoproject.org/valkyrie/#/builders/37/builds/5509

 meta/recipes-devtools/autoconf/autoconf_2.73.bb | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/meta/recipes-devtools/autoconf/autoconf_2.73.bb b/meta/recipes-devtools/autoconf/autoconf_2.73.bb
index 227fd043cc..2d8100a42f 100644
--- a/meta/recipes-devtools/autoconf/autoconf_2.73.bb
+++ b/meta/recipes-devtools/autoconf/autoconf_2.73.bb
@@ -55,6 +55,10 @@ RDEPENDS:${PN} = "m4 \
 		 "
 RDEPENDS:${PN}:class-native = "m4-native gnu-config-native hostperl-runtime-native"
 
+# remove at next version upgrade or when output changes
+PR = "r1"
+HASHEQUIV_HASH_VERSION .= ".1"
+
 inherit autotools texinfo
 
 PERL = "${USRBINPATH}/perl"

base-commit: 752f65ac2a0dace2466feed9e55b919f9addfc46
-- 
2.47.3

