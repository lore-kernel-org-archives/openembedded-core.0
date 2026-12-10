Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.4407.1796933737984056883
 for <openembedded-core@lists.openembedded.org>;
 Thu, 10 Dec 2026 12:15:38 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=MjXBclI5;
 spf=pass (domain: gmail.com, ip: 209.85.128.46, mailfrom: alex.kanavin@gmail.com)
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bc1b6e4ef0so1994125e9.3
        for <openembedded-core@lists.openembedded.org>; Thu, 10 Dec 2026 12:15:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796933736; x=1797538536; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TSUtLBll2Znv/eJnmyDMVH3fh11G2B9hgRcg8pdWOvs=;
        b=MjXBclI5wYGzAVJW3RbnozgNvLfFb6SLar4Fak8A9/bY06re8JsP8U+K4T2dDjQUkt
         kV++GgRGnO5Ijh5ZrMbWu5Prr1Wjv4Q7E5D/BAtmfxo++BXPTAnJKwVYjTj4pitEEW8h
         yz25tlK6rxWGEe3aIxxj6hAN1J94BMqr+K1ZAk/klm4h+c7Ndcd1NS8qWkQiIWOoy6pU
         s8+NVpdP3O1ldDCElPvzDJ5Z6ja3hafsUlrgcApiuBzukZcoCL44xWnl6dw9sJgucRGa
         Ch4Oj89SoORmiXxowjh0IS0wKu10Gp5DM3yS1kJ7yxudklqcho6sLtCAHMefayDCFG1A
         1glw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796933736; x=1797538536;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TSUtLBll2Znv/eJnmyDMVH3fh11G2B9hgRcg8pdWOvs=;
        b=FALdj6RatQlVyv8pF16g5Bou3jbwhCtF3grkcxKVkzWoS8ZejBXxapITQHlOh7wxSc
         MLvIiUtGBqMDDQOYgHMBK3gmwRNmqzWGuPtVqOcRdnW+8oVdy6JtMg6+KqNpcW4wta8W
         dRW80GKb8W09tdkaT1c7qV2CnWcxgBt+UY8HTHWcVoNZQgNQn/g4XKjyhxtCzklNvKMg
         iLD13Fu4hOSN9qUuiuW+zXmPmxM1vu1yL3xUxPHBwM801LdR0u003aw6gOphn67uvOHU
         Mmd/9UIz+XqIVniCko70pH1f1op+oLvKSWRdubeJcz0gYbVIsPeCAxiMg9v0fmRcYMP9
         DQQA==
X-Gm-Message-State: APuU4Z95MKepzpA7HeR1tcgSBMdxfpGvdR0ETe3MCzTbWib06Ktc/r92
	rNdK7/ToQ0UGtAdDUUwvirCyBPeqYXpTbzAiMlBdpm6Y2XzDffNrB5Xp7BX+Tg==
X-Gm-Gg: AZFdTZc3ps9nSTurIdw+HdInsd+AUhQHFRxHiah2NP5pIoTj48q1TXK+Erw7jTbG38z
	fUbqyTMbjJ3vjo1TqHf/qQBSzqyA/09i1Ixpn/I7Lkzw7BqypQGwnJYoSrNVGTZ3GCM0xx4Yq1r
	htaDohD/v1OfQ9cvN51+w9qdEN4qK55pGhoEje0rebJfL4ZvMGEI9wmXVparCotVdhkZkAoA0r9
	EtWB/FLXceIBahOyXM0z+rJPtkrrarE/gQibFYUdbFf7t17/vbowC1JkK3vQBjBpnEu/anQnQaa
	TPiMxOPXqwDKBtrsK3WAmPWAGXEH1j8riaAZMv3jNdXNcLXpZ7tSCDc9Jeybj2ltlqhrcw4iRPM
	f2MnTN8oPIHzfhO9amuvnTf4TQIxDIMaZuRsYd1qRchSuoPvP+mWvpbdLB69WbOq5pwGJYbW5Kz
	wq5gECcOCtlFYzWvI3lmIS11eHciBc2+SeVhiiyZrK4Gxl+fERY3aoAxx7xIGK3b7zYewBjKu2p
	ankiaFVD9yHVfwrMkke586SwGMG4vRNngc2WxOXamVwCcokit58VgrzYKgujl8z1OBjCL5zytfX
	mphVp3YvkWqKHE2uvANvdlzAC+hLKjZ6poaehE2x6Ffn49+E9+Gp8snXz7QVFRJQ8eJVl/f5wxF
	ssnldJH9LTjkb
X-Received: by 2002:a05:600c:c045:b0:4bb:aa4f:c022 with SMTP id 5b1f17b1804b1-4bc279a1c0amr5965585e9.2.1796933736557;
        Thu, 10 Dec 2026 12:15:36 -0800 (PST)
Return-Path: <alex.kanavin@gmail.com>
Received: from Zen2.lab.linutronix.de. (drugstore.linutronix.de. [80.153.143.164])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc27d31477sm8408145e9.1.2026.12.10.12.15.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 12:15:36 -0800 (PST)
From: Alexander Kanavin <alex.kanavin@gmail.com>
To: openembedded-core@lists.openembedded.org
Cc: Alexander Kanavin <alex@linutronix.de>
Subject: [PATCH 19/25] python3-spdx-tools: upgrade 0.8.3 -> 0.8.5
Date: Thu, 10 Dec 2026 21:15:09 +0100
Message-ID: <20261210201515.809939-19-alex.kanavin@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261210201515.809939-1-alex.kanavin@gmail.com>
References: <20261210201515.809939-1-alex.kanavin@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 10 Dec 2026 20:15:45 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252577
Content-Type: text/plain; charset="utf-8"

From: Alexander Kanavin <alex@linutronix.de>

Signed-off-by: Alexander Kanavin <alex@linutronix.de>
---
 ...ython3-spdx-tools_0.8.3.bb => python3-spdx-tools_0.8.5.bb} | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)
 rename meta/recipes-devtools/python/{python3-spdx-tools_0.8.3.bb => python3-spdx-tools_0.8.5.bb} (86%)

diff --git a/meta/recipes-devtools/python/python3-spdx-tools_0.8.3.bb b/meta/recipes-devtools/python/python3-spdx-tools_0.8.5.bb
similarity index 86%
rename from meta/recipes-devtools/python/python3-spdx-tools_0.8.3.bb
rename to meta/recipes-devtools/python/python3-spdx-tools_0.8.5.bb
index d58225f8baa..be6951fa0f2 100644
--- a/meta/recipes-devtools/python/python3-spdx-tools_0.8.3.bb
+++ b/meta/recipes-devtools/python/python3-spdx-tools_0.8.5.bb
@@ -4,14 +4,12 @@ HOMEPAGE = "https://github.com/spdx/tools-python"
 LICENSE = "Apache-2.0"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=dc7f21ccff0f672f2a7cd6f412ae627d"
 
-SRC_URI[sha256sum] = "68b8f9ce2893b5216bd90b2e63f1c821c2884e4ebc4fd295ebbf1fa8b8a94b93"
+SRC_URI[sha256sum] = "be600beb2f762f0116025e05490d399e724f668bef84025a7c421bb266688bdb"
 
 BBCLASSEXTEND = "native nativesdk"
 
 inherit pypi python_setuptools_build_meta
 
-PYPI_PACKAGE_SDIST = "spdx-tools"
-
 DEPENDS += "python3-setuptools-scm-native"
 
 # Dependency required for pyspdxtools : python3-click
-- 
2.47.3

