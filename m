Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.275.1798307916345440297
 for <openembedded-core@lists.openembedded.org>;
 Sat, 26 Dec 2026 09:58:36 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=Spftd/zL;
 spf=pass (domain: konsulko.com, ip: 209.85.216.49, mailfrom: tim.orling@konsulko.com)
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3bc1dd0b316so798606a91.1
        for <openembedded-core@lists.openembedded.org>; Sat, 26 Dec 2026 09:58:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1798307916; x=1798912716; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ov2ERU2hJhPiegHAeIFQYSed334n4iNX1w0l6l02MrQ=;
        b=Spftd/zLU2B06olVmyRXNyRH5KGJFI5PThghuQs+ZD9Osmk7ogJSheevrtIvIYUia9
         fqqs+UdLvZGrf44Ztqc7eiVCKhoTNNLJqCyxhUUu8sossNo4pf1CixgpY5PfDikx00pe
         U8eIIkjihW9VvXncOy5Gj1db0G6sXAQ9LngxQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798307916; x=1798912716;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ov2ERU2hJhPiegHAeIFQYSed334n4iNX1w0l6l02MrQ=;
        b=GM6jOS/AHoZtmowomHBMPxCRcN6F/7x1x2+PcRWFKyfJAsz7bJkbzb9+aO8cCMY+A6
         y4cbsSlmmsuoNSytIKRfoaYs/w7kgE7+/4wCR1B2bXokjbcO2Ivgm4U6i68eQ3Z69bFr
         3XWg3NonHde4xhQU2+Da2XCdMYmNctVOu2UjBs0hzQnMpi4ybUK3R9YGUdqMJtJMi4TK
         eWmpDAqePLF1BYe6m/Ij5j/7JsI4aov2MiuS77cTgmfbCp2BKeh4qyh0cwONRG5uAPta
         JoGYRtRgVRa5K5nYR+m6U8cb5iQbsj+WO1hPyiS2TGhpaa46eEjFFCXgAVO7jx4wfXZB
         h1YQ==
X-Gm-Message-State: AB4q+uH0r7QcMnHl7vQup6DXDoHdRmWbfAGHDl6Mr9Acmka85n9sufQH
	jBqqtLgC8h/rYTTPQ0/p1WweCgE+t8yIni1banh87zFF3iv/aoV584IBfyv7+FXh8JSEQ/7IqTL
	lKLpb
X-Gm-Gg: AZFdTZdr6zif1rJPGpZ8Co8XqB+ZIoXFMG8PKZlpgHCiuJBN8iPP/Uxuq8uUVIgeDnv
	5X86sb4gQjmwE0IwAEj10qKh2/fGlBZiDYMj2gUW2gwoKtrLk3WVjHmtqXOa+fqW1psWovsPlKH
	XtrRnZ83gnYoSAAU5qSIDIeIDagNElzibIhrF9pT4TXx1+dftErWJfuvGu/l6Gg8cyJFA2EaNr7
	4RGNM5/m6yj0UOMKxrLyeYhCucrynBfTAy8CUtxxy/sS/IgSsObvGCCaTPYT8k4u6UqFk4/vLW/
	B/ruQr2BjpNgE7rbwazYTSdnInmjl4L5zynwVhDWGW6E+IVf/eMSl416C6p411OD2rqW3jtnSgz
	kb7hQU7CLZzFDgRRPbsPp1nFqAxL3tJyA+xDD7XJopqS37tuUpaUBBPVmKXWo1QrgIqGSxuBfLb
	iqklT0QNd/TKRjeMjk/eGVjg7IQs1v8iV2SOqaKpkDqU57icpYPP+nkZJ/8w98vk6fqPkN5B76e
	jondSvBVzCblAwUC58jejMxQawvQWnQX6+0/C1HCqtJovWdcxIw85Bs0qF2jLGkFbRVe8jG+M+C
	WjlD6jmnUnjNhmGZFRIW3nrJN2uaFoq0/Ri+Ankc4d7mAZMYXbqZbCuQWSBdjYcqSMy5GN03XeN
	JT3vMwdqshN00CyBjJVt99C00eEL/fqSZxUCb2w==
X-Received: by 2002:a17:90b:2812:b0:3b9:b78b:d10b with SMTP id 98e67ed59e1d1-3bbbadf383fmr12083502a91.0.1798307915699;
        Sat, 26 Dec 2026 09:58:35 -0800 (PST)
Return-Path: <tim.orling@konsulko.com>
Received: from localhost ([2606:c800:6024:2000:112d:7d8c:64e5:758d])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6fb3441asm33902984a91.5.2026.12.26.09.58.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 09:58:35 -0800 (PST)
From: Tim Orling <tim.orling@konsulko.com>
To: openembedded-core@lists.openembedded.org
Cc: Tim Orling <tim.orling@konsulko.com>
Subject: [PATCH] python3-rpds-py: upgrade 2026.9.1 -> 2026.12.2
Date: Sat, 26 Dec 2026 09:57:54 -0800
Message-ID: <20261226175756.1203363-5-tim.orling@konsulko.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261226175756.1203363-1-tim.orling@konsulko.com>
References: <20261226175756.1203363-1-tim.orling@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sat, 26 Dec 2026 17:58:40 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253690
Content-Type: text/plain; charset="utf-8"

Fixes equality and inequality comparisons of HashTrieMap, HashTrieSet,
List, Stack, Queue and the map views, propagates Python exceptions from
key comparison instead of panicking, and drops support for Python 3.11.

Changelog:
https://github.com/crate-py/rpds/compare/v2026.9.1...v2026.12.2

Tested with the python3-rpds-py ptest on qemux86-64.

AI-Generated: Uses Claude Code (Claude Opus 5.5)
Signed-off-by: Tim Orling <tim.orling@konsulko.com>
---
 .../python/python3-rpds-py-crates.inc         | 24 +++++++++----------
 ...26.9.1.bb => python3-rpds-py_2026.12.2.bb} |  2 +-
 2 files changed, 13 insertions(+), 13 deletions(-)
 rename meta/recipes-devtools/python/{python3-rpds-py_2026.9.1.bb => python3-rpds-py_2026.12.2.bb} (84%)

diff --git a/meta/recipes-devtools/python/python3-rpds-py-crates.inc b/meta/recipes-devtools/python/python3-rpds-py-crates.inc
index a5ec5a993a..330afed16a 100644
--- a/meta/recipes-devtools/python/python3-rpds-py-crates.inc
+++ b/meta/recipes-devtools/python/python3-rpds-py-crates.inc
@@ -8,15 +8,15 @@ SRC_URI += " \
     crate://crates.io/once_cell/1.21.3 \
     crate://crates.io/portable-atomic/1.11.1 \
     crate://crates.io/proc-macro2/1.0.103 \
-    crate://crates.io/pyo3/0.29.3 \
-    crate://crates.io/pyo3-build-config/0.29.3 \
-    crate://crates.io/pyo3-ffi/0.29.3 \
-    crate://crates.io/pyo3-macros/0.29.3 \
-    crate://crates.io/pyo3-macros-backend/0.29.3 \
+    crate://crates.io/pyo3/0.30.1 \
+    crate://crates.io/pyo3-build-config/0.30.1 \
+    crate://crates.io/pyo3-ffi/0.30.1 \
+    crate://crates.io/pyo3-macros/0.30.1 \
+    crate://crates.io/pyo3-macros-backend/0.30.1 \
     crate://crates.io/quote/1.0.42 \
     crate://crates.io/rpds/1.2.1 \
     crate://crates.io/smallvec/1.15.1 \
-    crate://crates.io/syn/2.0.111 \
+    crate://crates.io/syn/3.0.9 \
     crate://crates.io/target-lexicon/0.13.3 \
     crate://crates.io/triomphe/0.1.16 \
     crate://crates.io/unicode-ident/1.0.22 \
@@ -28,15 +28,15 @@ SRC_URI[libc-0.2.177.sha256sum] = "2874a2af47a2325c2001a6e6fad9b16a53b802102b528
 SRC_URI[once_cell-1.21.3.sha256sum] = "42f5e15c9953c5e4ccceeb2e7382a716482c34515315f7b03532b8b4e8393d2d"
 SRC_URI[portable-atomic-1.11.1.sha256sum] = "f84267b20a16ea918e43c6a88433c2d54fa145c92a811b5b047ccbe153674483"
 SRC_URI[proc-macro2-1.0.103.sha256sum] = "5ee95bc4ef87b8d5ba32e8b7714ccc834865276eab0aed5c9958d00ec45f49e8"
-SRC_URI[pyo3-0.29.3.sha256sum] = "700d18fa267b73b9b521fd7e13580e2f446916f176cacee1ab63fcc8191f1655"
-SRC_URI[pyo3-build-config-0.29.3.sha256sum] = "7b3fc0c4d08f6bb10e71fe39dfb9e2f59c6eb6854e22ec8092f50c69a4499adb"
-SRC_URI[pyo3-ffi-0.29.3.sha256sum] = "dfc0b8e19df29aad7086cf977bb0c2a2f143e30567eb113e9cf72b62ca698330"
-SRC_URI[pyo3-macros-0.29.3.sha256sum] = "6100e8a4b5eba53afaa5ed078364851a0b2499c553a44c31026b929049b49dc6"
-SRC_URI[pyo3-macros-backend-0.29.3.sha256sum] = "6143877a16e82b5a727b7127ff4cd86858a24a28d745d72f43e6f227c7b1bdb3"
+SRC_URI[pyo3-0.30.1.sha256sum] = "229ca13b8a15bb0d1487b81ab975bfcd97513416499a8312011b6036e42e0de4"
+SRC_URI[pyo3-build-config-0.30.1.sha256sum] = "70130e2b6dd1ee589a8788026a429561ca5c40fa7a2fa7914c2282eddae24700"
+SRC_URI[pyo3-ffi-0.30.1.sha256sum] = "5e7ff73c555c286d212d4ce7e5fbda845a973c4f61bd5f160f5f2c3c2a04d1c4"
+SRC_URI[pyo3-macros-0.30.1.sha256sum] = "c46d2e5862c7bb8207e3b639f713dda3c499933444784154c11d013c5a691b60"
+SRC_URI[pyo3-macros-backend-0.30.1.sha256sum] = "38b89f066f2ae72a2aef52d1537ca2fcd104440ebfadee06e97aa90738a25b9b"
 SRC_URI[quote-1.0.42.sha256sum] = "a338cc41d27e6cc6dce6cefc13a0729dfbb81c262b1f519331575dd80ef3067f"
 SRC_URI[rpds-1.2.1.sha256sum] = "e025feb26210bc196b908e72deb063b1b4000754304341cbc168a1e72c857ebc"
 SRC_URI[smallvec-1.15.1.sha256sum] = "67b1b7a3b5fe4f1376887184045fcf45c69e92af734b7aaddc05fb777b6fbd03"
-SRC_URI[syn-2.0.111.sha256sum] = "390cc9a294ab71bdb1aa2e99d13be9c753cd2d7bd6560c77118597410c4d2e87"
+SRC_URI[syn-3.0.9.sha256sum] = "d78c8dee4c7bf0e14673097256fed6142ce9d3b85a408189d07482442145823b"
 SRC_URI[target-lexicon-0.13.3.sha256sum] = "df7f62577c25e07834649fc3b39fafdc597c0a3527dc1c60129201ccfcbaa50c"
 SRC_URI[triomphe-0.1.16.sha256sum] = "b40688ea6389c8171614b25491f71d4a27946e0c7ce2da1c6de27e25abf1a0ae"
 SRC_URI[unicode-ident-1.0.22.sha256sum] = "9312f7c4f6ff9069b165498234ce8be658059c6728633667c526e27dc2cf1df5"
diff --git a/meta/recipes-devtools/python/python3-rpds-py_2026.9.1.bb b/meta/recipes-devtools/python/python3-rpds-py_2026.12.2.bb
similarity index 84%
rename from meta/recipes-devtools/python/python3-rpds-py_2026.9.1.bb
rename to meta/recipes-devtools/python/python3-rpds-py_2026.12.2.bb
index d896e28042..1ee9800a7a 100644
--- a/meta/recipes-devtools/python/python3-rpds-py_2026.9.1.bb
+++ b/meta/recipes-devtools/python/python3-rpds-py_2026.12.2.bb
@@ -4,7 +4,7 @@ HOMEPAGE = "https://pypi.org/project/rpds-py/"
 LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=7767fa537c4596c54141f32882c4a984"
 
-SRC_URI[sha256sum] = "4793ef7f78268b124b73fa933440f01d258bbae01de9fa53e9080c9ab0425a12"
+SRC_URI[sha256sum] = "25ef24f80492d603a231817ccbbb31c89807cc871b4cc092f326eb16d2682f81"
 
 require ${BPN}-crates.inc
 
-- 
2.47.3

