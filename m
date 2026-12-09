Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.8791.1796819508732489295
 for <openembedded-core@lists.openembedded.org>;
 Wed, 09 Dec 2026 04:31:48 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=HqkIlM5E;
 spf=pass (domain: gmail.com, ip: 74.125.82.47, mailfrom: raj.khem@gmail.com)
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1a2af4c8d00so1633652c88.0
        for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 04:31:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796819508; x=1797424308; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=iVHO/14ktwnglukvMdXCEJuNIUvOn9aK8SfIY35bvsU=;
        b=HqkIlM5EQLlGnOWb5UdxptWotx5VWXCkldURxaA6v/kdcEfbgTboBm94seXzInO+/I
         w8xM08Rc8h8X14PIv1vv+xuCmXbaPzQzMTiXYkd7YmRcaoDOPHzqBPeaPA5S8oJ18xAn
         c9ETST4LFJmk53ypkdEEG/5zUjVYSHKouBVIcvccK45h2jHt4Kyd8byL3fe+KmQQ5cov
         c+1I4xbBa3SjOn2U2y/H4DuZ+mF8rsr6lgwGyV+K0QGF8o975CH9rAx9vZmMQE0+eRhl
         1zq4YDadXlOH6yMT6YiwGbzHD86LLrxRKOxxBcn9ahOgN+6KyjyhyZ7daeFVE1aZ+R25
         X57g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796819508; x=1797424308;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iVHO/14ktwnglukvMdXCEJuNIUvOn9aK8SfIY35bvsU=;
        b=vY1zcly0gjYmFuhyGDVFZ081zWm8sr8hIG826A+5J9oezJyFIA3ZANHhRMt3c2rLO5
         o+xKdnebSUpLPcMFe3xE8OWF0xevNOs9PmMbeUwWsIu1wqqDG56LXiI0D4JbHYBgBZpZ
         9b5F6YD6eVJ7Aufh+mLdStJL0tEEQddSK0dHxW28OfkXk6e8AmZuAMrq086sNfhGlLgN
         Sf3E8ZQUXEBydeFOcTUjl+tg/xbOZ5g7SzBkXtStDfQaHjU2eMzfSqGw07V/K1kHFqdR
         vcBMZsJ3b60DGVe+UGA1JkoG696nVwbYdFyrfs7FOY12bSzhGYzjVs91TT75tSkbcweQ
         KnNQ==
X-Gm-Message-State: APuU4Z9nnZtK8HhizQPjYhXYlGPVZdCToKNLL/jKd2HM/3asaV2eFWlO
	vvCRaHbNEPkKP2KdPGZ1PnRrcrW4HInvWKZlfMfoBK4sk7HinIugmzLmf4lw6psDyoolaQ==
X-Gm-Gg: AZFdTZdyv5Bu0zdNz651wj7/jIwOGC8r4o4drw8nw66K8PZKRfxlOHWDFXwVrxw9lFt
	vfl9i6uK1tkTHXCoAF4+4pIgmk3ywwPcEMGbzzyTdX5Ykf7CJs4QK/c90vV47Psy1poWn1SMukg
	Gj+DTbUhD4NiyNiyOtdTLEDRhpK9SMG3AffsKDgjMwI4KSZf/hMbngk8sMANRob1gYnOwg3eMbv
	Xt2IaNLTTpfCl5sThXIvQrDW23o5e9UaWIuGRtxFKoSv746LuIO+NHsD1eLFKE2NZy+NPB1XlBl
	ZmFTeHlxHBw++YOt267e6OO8OiI/ErykS575+jzpH6K9smZA1x9zCD00B/nBQ2nWdq9xVS7tm+U
	O3W1jbzxKZYos1+ALW9jdy+hli7MKkyOWQzq3y3KUWVvnrvj9E87hWryryPREzZp1He2b/4Eozn
	1SGgIpq6h8rGXMqj6G9ecijMGyrHbr++jeoKWrqsoGdWJegm8JZpnOzQXJVWVxZ9jA+iK8g0y0p
	umQG+ijx55DlCrYI2/zAL5o2yQxKDFZXVKgcip7KJatsZWM9YqqkdVZFF/PXx0TyBx/0DuREBlw
	Va5u73UvHrvQjwqQZDfk57P4diU48mM6N9t9v3cdzkxGHL3oYGxzMe4YZVVXHhslWoljDYTa9r3
	JbGFGdH6YcogR5zq/7zVbt0BqN1J9bfRYrkMeiJ18K4eEqAifJoGVq7j6F9fFEO2kTEgJuNLHgN
	sW8L4HwV/CmRDD/jRU4//hI1PHZ+Fe6C1sZOB5NsiHopj0a6zZuOqd5Csid8hSJNJZzmQhzcTHl
	J8hsymfnknRRuz2qvzMRqkz0eLAuxbTnt4aqbHUq6mGlJjHOE627pOoe9yRWy+boYX2GAFtBxex
	4HeQNgQTQdsJEDDEIByP0N7YEA==
X-Received: by 2002:a05:7023:e57:10b0:184:5f2e:aa52 with SMTP id a92af1059eb24-1b5fe82baedmr2033071c88.16.1796819507832;
        Wed, 09 Dec 2026 04:31:47 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef24cbcsm8872665eec.5.2026.12.09.04.31.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 04:31:47 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-core@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [PATCH] webkitgtk: Fix a race on GeneratedSerializers.h
Date: Wed,  9 Dec 2026 04:31:45 -0800
Message-ID: <20261209123145.1038767-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 12:31:50 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252379
Content-Type: text/plain; charset="utf-8"

With clang, the WebKit UIProcess, WebProcess, GPUProcess and
NetworkProcess sources are built as OBJECT library subtargets with their
own precompiled prefix header. These only wait for the generated headers
in WebKit_HEADERS, and GeneratedSerializers.h is not one of them, so a
parallel build can compile the prefix header before it exists:

  FAILED: Source/WebKit/CMakeFiles/WebKitUIProcess.dir/cmake_pch.hxx.pch
  Source/WebKit/Platform/IPC/ArgumentCoders.h:31:10: fatal error:
  'GeneratedSerializers.h' file not found

Seen on musl qemuarm64. Add GeneratedSerializers.h and
GeneratedWebKitSecureCoding.h to WebKit_HEADERS. WebKit main has the
same gap.

Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 ...it-process-subtargets-after-generate.patch | 49 +++++++++++++++++++
 meta/recipes-sato/webkit/webkitgtk_2.54.4.bb  |  1 +
 2 files changed, 50 insertions(+)
 create mode 100644 meta/recipes-sato/webkit/webkitgtk/0001-CMake-Order-WebKit-process-subtargets-after-generate.patch

diff --git a/meta/recipes-sato/webkit/webkitgtk/0001-CMake-Order-WebKit-process-subtargets-after-generate.patch b/meta/recipes-sato/webkit/webkitgtk/0001-CMake-Order-WebKit-process-subtargets-after-generate.patch
new file mode 100644
index 0000000000..1eab0fc531
--- /dev/null
+++ b/meta/recipes-sato/webkit/webkitgtk/0001-CMake-Order-WebKit-process-subtargets-after-generate.patch
@@ -0,0 +1,49 @@
+From bf9ae5a7ea3414d900d19391fcf03675980fe3bb Mon Sep 17 00:00:00 2001
+From: Khem Raj <khem.raj@oss.qualcomm.com>
+Date: Tue, 8 Dec 2026 23:56:49 -0800
+Subject: [PATCH] [CMake] Order WebKit process subtargets after generated
+ serializers
+
+With clang, WEBKIT_DEFINE_SUBTARGET_WITH_PREFIX moves the UIProcess,
+WebProcess, GPUProcess and NetworkProcess sources into OBJECT library
+subtargets with their own precompiled prefix header. A subtarget gets
+the parent's WebKit_HEADERS as sources, so Ninja orders its compiles
+after every generated header listed there.
+
+GeneratedSerializers.h and GeneratedWebKitSecureCoding.h are only
+listed as outputs of the generate-serializers.py custom command, which
+belongs to the WebKit target. The prefix headers include
+ArgumentCoders.h, which includes GeneratedSerializers.h, so with enough
+parallelism the PCH compiles start before the header exists:
+
+  FAILED: Source/WebKit/CMakeFiles/WebKitUIProcess.dir/cmake_pch.hxx.pch
+  Source/WebKit/Platform/IPC/ArgumentCoders.h:31:10: fatal error:
+  'GeneratedSerializers.h' file not found
+
+Add both generated headers to WebKit_HEADERS.
+
+Upstream-Status: Submitted [https://github.com/WebKit/WebKit/pull/84023]
+Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
+---
+ Source/WebKit/CMakeLists.txt | 8 ++++++++
+ 1 file changed, 8 insertions(+)
+
+diff --git a/Source/WebKit/CMakeLists.txt b/Source/WebKit/CMakeLists.txt
+index fd21e35..8b1ea6d 100644
+--- a/Source/WebKit/CMakeLists.txt
++++ b/Source/WebKit/CMakeLists.txt
+@@ -1228,6 +1228,14 @@ add_custom_command(
+     VERBATIM
+ )
+ 
++# The WebKit*Process subtargets only order their compiles after the generated
++# files listed in WebKit_HEADERS. Their prefix headers include
++# ArgumentCoders.h, which includes GeneratedSerializers.h.
++list(APPEND WebKit_HEADERS
++    ${WebKit_DERIVED_SOURCES_DIR}/GeneratedSerializers.h
++    ${WebKit_DERIVED_SOURCES_DIR}/GeneratedWebKitSecureCoding.h
++)
++
+ # These files are very large and exhaust virtual memory on 32-bit ARM.
+ if (WTF_CPU_ARM AND NOT CMAKE_CROSSCOMPILING)
+     set(GeneratedSerializers_COMPILE_OPTIONS -O0 -DRELEASE_WITHOUT_OPTIMIZATIONS=ON)
diff --git a/meta/recipes-sato/webkit/webkitgtk_2.54.4.bb b/meta/recipes-sato/webkit/webkitgtk_2.54.4.bb
index 66cd1f4ec9..505b58aa59 100644
--- a/meta/recipes-sato/webkit/webkitgtk_2.54.4.bb
+++ b/meta/recipes-sato/webkit/webkitgtk_2.54.4.bb
@@ -18,6 +18,7 @@ SRC_URI = "https://www.webkitgtk.org/releases/${BPN}-${PV}.tar.xz \
            file://fix-ftbfs-riscv64.patch \
            file://0001-Source-cmake-FindGLib.cmake-do-not-set-include-dirs-.patch \
            file://0001-libpas-Do-not-include-stdatomic.h-from-C-translation.patch \
+           file://0001-CMake-Order-WebKit-process-subtargets-after-generate.patch \
            "
 SRC_URI[sha256sum] = "de57254e61b024d60f2a17455c7bcee50722a118f2b623afa0ad42ad1d2c0b6d"
 
