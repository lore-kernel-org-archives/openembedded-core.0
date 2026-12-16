Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.6508.1797410602289126127
 for <openembedded-core@lists.openembedded.org>;
 Wed, 16 Dec 2026 00:43:22 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=uhxxzb1X;
 spf=pass (domain: gmail.com, ip: 209.85.218.50, mailfrom: michalwsieron@gmail.com)
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c516a574bffso318839866b.3
        for <openembedded-core@lists.openembedded.org>; Wed, 16 Dec 2026 00:43:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797410601; x=1798015401; darn=lists.openembedded.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qx3lVsA75C77vNHnTABwdckL6SaH4wCede+8pn/9o/E=;
        b=uhxxzb1XZv5kmfexn4n5sRkeVvdRI9eWyMqfpleCBGFWNmHU+MEYrmcHFV52wQL/IZ
         6ybTx2EEOxy+trWPcR1BCT2Cao/4hXlNyNBo0YKmEzfirDCTKnbEHkh8dmII05JL1FDb
         EayYjnlt3o8/jCzYkT19faZ+gLsfB+TE7rQ4IAIeS79v3drOcSoZvip4JQTT5T8huRnu
         yB72oVONkpGrfBobi/fHk+tXIc5sYE1y3MElje7khcvqOLE2ZrxwRL2SSUPG/H/ifUuQ
         2tHpV7N3i5NEZqw6XFN2OtRRNeylppMOjBi7/txcSdoqm8CrM1KfWa/KJMgJGrPoBt6n
         vSAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797410601; x=1798015401;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qx3lVsA75C77vNHnTABwdckL6SaH4wCede+8pn/9o/E=;
        b=habKbAReNK9698Sbmu/i0JRwr0xO4FNZ97uQ9aSmHmB84n9lo9w0jS6/LccHGWo3SZ
         C49wfNnaHyJybl15+1zZBf/nfdqx5carXc2qfvyU5iXzu3+3yu7OYjyzwx5bqJ+PQIN9
         0pJAWiG9Ey8fIPp7puxMSYNeLi3K0SiDW7zedeVNG7O9V1+3ICnbtdM9S3IybLaesws1
         AX3/j5RUb4XOPf02UYQ2qiwtD5FBOXcxKSKrE3iXr+h44VKEydXf70xd7gWxl9LRg4YD
         3mfCGC8mCRDOPW8p92plG1TGQ8wcG4j0H786hpL+6zyvijXNVMneeIEzJOlDtr6IWkfa
         LWiw==
X-Gm-Message-State: AB4q+uH3LmgsOUXtoh8olGp6bqgPq9I8r1vI8yFi95FbllpiHGWMyJcO
	EGdMgj2UDwtsSWfa9nNveIBVBDXMBXIKA/CE7KBy/PIWgcAn/n3PO/pa
X-Gm-Gg: AZFdTZeBmLQYLyfF/pBSKPQIddenwWoasT1oJY/kkzZFlfNFms1trgLNaga0jSMptgF
	rBXzlUqxrm5QI36CmmxMqOKp0jt867/Qe7Zm3rXJzKpMD+6G991W87ocl8PPNBGfH9p1YYWFXDo
	lfYto8vcUPToghX3BAWCLxSrjk3aVP91iZmtyS2mb7tjUVdJqZzCiP/p7C5szsTPv83kOthx7FT
	mmTzO7WxVZe5qv+A6em0FEeYlsWzOFW/8E1lR7rgDTYs9U7gdJRZm3h505j68Fc2m8AgeMkj1rR
	x3Vy0thNFj6/J7A3EUTntC4HKYo4fWeZlcjpJv9AtLFKSVw6uHRc8gTZ7Va/5OhfUm5mCcAsD3k
	aBSrEprluSrVpg2ajyT9j91/wK2kM56V2aeXSyE5u3XPtulFtTWIC72ozJ+hR+xpr2S/U/2BiNL
	Mx2abJL+wp7egZePcI+ftv5Ac3RMWxLRrZ10y7TYqqEcHBvBd/nnyxkFQvrgs7s6EuoF8gKKnkf
	iFIkEMyuMQGxylAlybmvzZqMevtvh885tPKtoAKR3oPaGb3w35wo2+Y6WsRLIbrhz0grhed4LaP
	Rnh/du0x1SO+WvM3T+L1p/61lnecHy5/tiUKw7P40xHD4w6RqeFs+g==
X-Received: by 2002:a17:907:1c98:b0:c42:3a77:80e5 with SMTP id a640c23a62f3a-c5675160dd7mr105500266b.29.1797410600473;
        Wed, 16 Dec 2026 00:43:20 -0800 (PST)
Return-Path: <michalwsieron@gmail.com>
Received: from [127.0.1.1] ([193.28.84.166])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670eb121bsm58877866b.35.2026.12.16.00.43.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 00:43:20 -0800 (PST)
From: Michal Sieron <michalwsieron@gmail.com>
X-Google-Original-From: Michal Sieron <michal.sieron@nokia.com>
Date: Wed, 16 Dec 2026 09:42:17 +0100
Subject: [PATCH v2 3/3] llvm-project-source.inc: Record ORIG_TARGET_VENDOR
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-allarch-case-v2-3-3f66fbbf79d9@nokia.com>
References: <20261216-allarch-case-v2-0-3f66fbbf79d9@nokia.com>
In-Reply-To: <20261216-allarch-case-v2-0-3f66fbbf79d9@nokia.com>
To: openembedded-core@lists.openembedded.org
Cc: Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
X-Mailer: b4 0.15.2
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 16 Dec 2026 08:43:30 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253070

After clearing TARGET_VENDOR in oe.utils.make_arch_independent,
multiconfig libcxx build started failing.

Turns out llvm-project-source (an allarch recipe) wasn't generating
enough vendor/triple cases in do_preconfigure, because of the cleared
TARGET_VENDOR.

Recording ORIG_TARGET_VENDOR, preserves CLANG_EXTRA_OE_VENDORS content,
which fixes the build.
---
 meta/recipes-devtools/clang/llvm-project-source.inc | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/meta/recipes-devtools/clang/llvm-project-source.inc b/meta/recipes-devtools/clang/llvm-project-source.inc
index 370fbc493d..a922956478 100644
--- a/meta/recipes-devtools/clang/llvm-project-source.inc
+++ b/meta/recipes-devtools/clang/llvm-project-source.inc
@@ -21,9 +21,11 @@ PACKAGE_ARCH = "all"
 
 B = "${WORKDIR}/build"
 
+# record original vendor before it gets cleared by oe.utils.make_arch_independent()
+ORIG_TARGET_VENDOR := "${TARGET_VENDOR}"
 # space separated list of additional distro vendor values we want to support e.g.
 # "yoe webos" or "-yoe -webos" '-' is optional
-CLANG_EXTRA_OE_VENDORS ?= "${TARGET_VENDOR} ${SDK_VENDOR}"
+CLANG_EXTRA_OE_VENDORS ?= "${ORIG_TARGET_VENDOR} ${SDK_VENDOR}"
 # Extra OE DISTRO that want to support as build host. space separated list of additional distro.
 # ":" separated the ID in "/etc/os-release" and the triple for finding gcc on this OE DISTRO.
 # eg: "poky:poky wrlinux:wrs"

-- 
2.43.0

