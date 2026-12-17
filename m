Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.49.1797524131322801392
 for <openembedded-core@lists.openembedded.org>;
 Thu, 17 Dec 2026 08:15:31 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@snap.com header.s=google header.b=JchQRRK+;
 spf=pass (domain: snapchat.com, ip: 209.85.128.46, mailfrom: ecordonnier@snapchat.com)
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bc37c1b6deso9158725e9.3
        for <openembedded-core@lists.openembedded.org>; Thu, 17 Dec 2026 08:15:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=snap.com; s=google; t=1797524130; x=1798128930; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=pmScGuYTsS38PBF/KYf7IPjLW+2V8OFAVDlUQlcH2Po=;
        b=JchQRRK+0uUHCrdCY6uJwuq6swdMDOvB1mNWKbm7V4ODc8l7VkRih91YFivHDJuvIz
         B0ihRpdX4Gkju0hMaWse0a042nejz5tlmgSRc0Vf2ldxCajeYfYR2Z5WDY2ZOv1+EY7k
         zGOuMbrOFoBiQdJpdK1n/IcXzegTuEu52nYG8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797524130; x=1798128930;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pmScGuYTsS38PBF/KYf7IPjLW+2V8OFAVDlUQlcH2Po=;
        b=BAOHdsqDNbBb7IJOJLxXbE5Q0h1G/E7dRd34+4ygt4zpyrT4az74emnwfwFP+ZwH6p
         Ha2vUtMIyrG2etCBDvVna7ZO1o8pxFgPq2HtpOiqOGCeJdRcRaDplYcN8h19TyT44jvx
         eZYgjzhyHDvJeYY1jlZ9u6aYmcSVQRErNQXCgDIrULT/9DiD+3w3JgntmtcVS19d+XG7
         CQhjszVetcWCPIdcRpPX8v3zORvv7JaFV4JSwA2KGn6gAA4rYvVn1YA6yuFcJl5wS1CC
         LGl3S5Ycxez2YxpBZWHDvdwAIK82f+j5tW2A0qjN01BFejqyKPCB+9f56etoVbT75Rvg
         NnFQ==
X-Gm-Message-State: AB4q+uE8rYcJM8zU/SBtp9YrPdqNjOcBvwnavRgHTynA7hWOwiODQ201
	0LRC9dM3Fu1Qv58luFj/A4J+JQ3jn2YsCG7jTSaD7BeiQlXesZZcdHkq5PoSCMhIXBOqfLlvSG0
	jDkWsuw0=
X-Gm-Gg: AZFdTZeJORsG2HFCc50QFlJ1X3tXUPYnTRxchDTCCztTNQqAj2qb4QB7pZavPhVJdXX
	sayB3l+7GvSCJHPV6SLfeV5jsPcK3O7bl8Z9XArKP7jejRK5nK0wlUUw5XuWWDprLU3B5LgLiY+
	xwR9bKeqM4hOeeM4gJyXN33manuK60bx7ShmfO1SoK1M4UYPnVlA7I99J5cP6KiK9jCxEcFhhfP
	BOkYtI1FhtIT1r5oMZTH6sQ0fELqhIZxbIZCVx40oVOUR9AdEZnDXLM5VLroZ2GfkeU9QHgSEKt
	5npjegMz1uCXWUq49+ROZy2UGgVYB5VBVH3RgDT1u3WSAyx/hEMRjyw+YxHaWi+eEGP6GCX85Iv
	O68ieiXGIZLJYG+AED7vzfmNjrL05+tgzIdjnZOQUcteDd0KKBtqoB+Jw1KzthTiml4zLH6VwdI
	Pe6QV1Sou0eefzIC9zf161PuQM+ZvcK/OgxSBsw5X/VRfUNGqMqk9Nkevjx4KnYMvsrburtgi6s
	MHx2+UzwSkc7MyAshe8qgwT67lxgGarevKybfWntxNH1vQXAkJQjQ20czLwGK7kgdvRoacl8pcp
	ofqyd9NnABH/ZSjS5JR1kxheYz/XoZEUf0JMb+l8AxP3kgHSThRXav6uBuWiMrivT26H/WcGz+2
	aGZV0vMSHpV8htSS0T/8fCvpYat/LcbKf06U6a4P3910OJGR6Rb6BDrOwI+vDtbeECTJ9Xstxyl
	fqELw=
X-Received: by 2002:a05:600c:4e03:b0:4bd:8f32:ac1a with SMTP id 5b1f17b1804b1-4bd9e0ba925mr43443105e9.13.1797524129526;
        Thu, 17 Dec 2026 08:15:29 -0800 (PST)
Return-Path: <ecordonnier@snapchat.com>
Received: from LBM9V6C4 (80-108-196-96.cable.dynamic.surfer.at. [80.108.196.96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ec0681b1f9sm5740774f8f.55.2026.12.17.08.15.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 08:15:29 -0800 (PST)
From: ecordonnier@snap.com
To: openembedded-core@lists.openembedded.org
Cc: Etienne Cordonnier <ecordonnier@snap.com>
Subject: [PATCH] cmake.bbclass: do not let Debug/RelWithDebInfo override CFLAGS
Date: Thu, 17 Dec 2026 17:15:25 +0100
Message-ID: <20261217161525.3813266-1-ecordonnier@snap.com>
X-Mailer: git-send-email 2.53.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 17 Dec 2026 16:15:38 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253218
Content-Type: text/plain; charset="utf-8"

From: Etienne Cordonnier <ecordonnier@snap.com>

CMake appends CMAKE_<LANG>_FLAGS_<CONFIG> after CMAKE_<LANG>_FLAGS, so for
recipes using CMAKE_BUILD_TYPE=RelWithDebInfo or Debug its built-in
"-O2 -g -DNDEBUG" and "-g" override the optimization and debug levels in
CFLAGS: DEBUG_LEVELFLAG, DEBUG_BUILD or a distro's -Os have no effect.

Set these flags from new OECMAKE_*_FLAGS_DEBUG and _RELWITHDEBINFO
variables which, like the existing OECMAKE_*_FLAGS_RELEASE, only keep
-DNDEBUG. With default settings target flags are effectively unchanged as
CFLAGS already contains "-O2 -g". Native RelWithDebInfo/Debug recipes lose
CMake's -g, since BUILD_CFLAGS has none; they now match native recipes
using any other build type. Target recipes keep -g from CFLAGS.

Tested with a core-image-minimal build including libgit2 (RelWithDebInfo)
on qemux86-64: compile lines keep only the -g from CFLAGS plus -DNDEBUG,
and DEBUG_LEVELFLAG=-g1 and DEBUG_BUILD=True now take effect.

AI-Generated: Uses Claude Code with Fable 5.2
Signed-off-by: Etienne Cordonnier <ecordonnier@snap.com>
---
 meta/classes-recipe/cmake.bbclass | 23 +++++++++++++++++++++++
 1 file changed, 23 insertions(+)

diff --git a/meta/classes-recipe/cmake.bbclass b/meta/classes-recipe/cmake.bbclass
index a1eec6b142..12c724de08 100644
--- a/meta/classes-recipe/cmake.bbclass
+++ b/meta/classes-recipe/cmake.bbclass
@@ -35,6 +35,13 @@ OECMAKE_C_FLAGS ?= "${HOST_CC_ARCH} ${TOOLCHAIN_OPTIONS} ${CFLAGS}"
 OECMAKE_CXX_FLAGS ?= "${HOST_CC_ARCH} ${TOOLCHAIN_OPTIONS} ${CXXFLAGS}"
 OECMAKE_C_FLAGS_RELEASE ?= "-DNDEBUG"
 OECMAKE_CXX_FLAGS_RELEASE ?= "-DNDEBUG"
+# CMake appends the per-config flags after OECMAKE_C_FLAGS. As for Release,
+# leave out CMake's default -O and -g flags so that the optimization and debug
+# levels from CFLAGS are not overridden. (AI-generated)
+OECMAKE_C_FLAGS_DEBUG ?= ""
+OECMAKE_CXX_FLAGS_DEBUG ?= ""
+OECMAKE_C_FLAGS_RELWITHDEBINFO ?= "-DNDEBUG"
+OECMAKE_CXX_FLAGS_RELWITHDEBINFO ?= "-DNDEBUG"
 OECMAKE_C_LINK_FLAGS ?= "${HOST_CC_ARCH} ${TOOLCHAIN_OPTIONS} ${CPPFLAGS} ${LDFLAGS}"
 OECMAKE_CXX_LINK_FLAGS ?= "${HOST_CC_ARCH} ${TOOLCHAIN_OPTIONS} ${CXXFLAGS} ${LDFLAGS}"
 
@@ -64,6 +71,10 @@ OECMAKE_NATIVE_C_FLAGS ?= "${BUILD_CC_ARCH} ${BUILD_CFLAGS}"
 OECMAKE_NATIVE_CXX_FLAGS ?= "${BUILD_CC_ARCH} ${BUILD_CXXFLAGS}"
 OECMAKE_NATIVE_C_FLAGS_RELEASE ?= "-DNDEBUG"
 OECMAKE_NATIVE_CXX_FLAGS_RELEASE ?= "-DNDEBUG"
+OECMAKE_NATIVE_C_FLAGS_DEBUG ?= ""
+OECMAKE_NATIVE_CXX_FLAGS_DEBUG ?= ""
+OECMAKE_NATIVE_C_FLAGS_RELWITHDEBINFO ?= "-DNDEBUG"
+OECMAKE_NATIVE_CXX_FLAGS_RELWITHDEBINFO ?= "-DNDEBUG"
 OECMAKE_NATIVE_C_LINK_FLAGS ?= "${BUILD_CC_ARCH} ${BUILD_CPPFLAGS} ${BUILD_LDFLAGS}"
 OECMAKE_NATIVE_CXX_LINK_FLAGS ?= "${BUILD_CC_ARCH} ${BUILD_CXXFLAGS} ${BUILD_LDFLAGS}"
 BUILD_CXXFLAGS += "${BUILD_CC_ARCH}"
@@ -147,6 +158,12 @@ set( CMAKE_ASM_FLAGS "${OECMAKE_C_FLAGS}" CACHE STRING "ASM FLAGS" )
 set( CMAKE_C_FLAGS_RELEASE "${OECMAKE_C_FLAGS_RELEASE}" CACHE STRING "Additional CFLAGS for release" )
 set( CMAKE_CXX_FLAGS_RELEASE "${OECMAKE_CXX_FLAGS_RELEASE}" CACHE STRING "Additional CXXFLAGS for release" )
 set( CMAKE_ASM_FLAGS_RELEASE "${OECMAKE_C_FLAGS_RELEASE}" CACHE STRING "Additional ASM FLAGS for release" )
+set( CMAKE_C_FLAGS_DEBUG "${OECMAKE_C_FLAGS_DEBUG}" CACHE STRING "Additional CFLAGS for debug" )
+set( CMAKE_CXX_FLAGS_DEBUG "${OECMAKE_CXX_FLAGS_DEBUG}" CACHE STRING "Additional CXXFLAGS for debug" )
+set( CMAKE_ASM_FLAGS_DEBUG "${OECMAKE_C_FLAGS_DEBUG}" CACHE STRING "Additional ASM FLAGS for debug" )
+set( CMAKE_C_FLAGS_RELWITHDEBINFO "${OECMAKE_C_FLAGS_RELWITHDEBINFO}" CACHE STRING "Additional CFLAGS for RelWithDebInfo" )
+set( CMAKE_CXX_FLAGS_RELWITHDEBINFO "${OECMAKE_CXX_FLAGS_RELWITHDEBINFO}" CACHE STRING "Additional CXXFLAGS for RelWithDebInfo" )
+set( CMAKE_ASM_FLAGS_RELWITHDEBINFO "${OECMAKE_C_FLAGS_RELWITHDEBINFO}" CACHE STRING "Additional ASM FLAGS for RelWithDebInfo" )
 set( CMAKE_C_LINK_FLAGS "${OECMAKE_C_LINK_FLAGS}" CACHE STRING "LDFLAGS" )
 set( CMAKE_CXX_LINK_FLAGS "${OECMAKE_CXX_LINK_FLAGS}" CACHE STRING "LDFLAGS" )
 
@@ -195,6 +212,12 @@ set( CMAKE_ASM_FLAGS "${OECMAKE_NATIVE_C_FLAGS}" CACHE STRING "ASM FLAGS" )
 set( CMAKE_C_FLAGS_RELEASE "${OECMAKE_NATIVE_C_FLAGS_RELEASE}" CACHE STRING "Additional CFLAGS for release" )
 set( CMAKE_CXX_FLAGS_RELEASE "${OECMAKE_NATIVE_CXX_FLAGS_RELEASE}" CACHE STRING "Additional CXXFLAGS for release" )
 set( CMAKE_ASM_FLAGS_RELEASE "${OECMAKE_NATIVE_C_FLAGS_RELEASE}" CACHE STRING "Additional ASM FLAGS for release" )
+set( CMAKE_C_FLAGS_DEBUG "${OECMAKE_NATIVE_C_FLAGS_DEBUG}" CACHE STRING "Additional CFLAGS for debug" )
+set( CMAKE_CXX_FLAGS_DEBUG "${OECMAKE_NATIVE_CXX_FLAGS_DEBUG}" CACHE STRING "Additional CXXFLAGS for debug" )
+set( CMAKE_ASM_FLAGS_DEBUG "${OECMAKE_NATIVE_C_FLAGS_DEBUG}" CACHE STRING "Additional ASM FLAGS for debug" )
+set( CMAKE_C_FLAGS_RELWITHDEBINFO "${OECMAKE_NATIVE_C_FLAGS_RELWITHDEBINFO}" CACHE STRING "Additional CFLAGS for RelWithDebInfo" )
+set( CMAKE_CXX_FLAGS_RELWITHDEBINFO "${OECMAKE_NATIVE_CXX_FLAGS_RELWITHDEBINFO}" CACHE STRING "Additional CXXFLAGS for RelWithDebInfo" )
+set( CMAKE_ASM_FLAGS_RELWITHDEBINFO "${OECMAKE_NATIVE_C_FLAGS_RELWITHDEBINFO}" CACHE STRING "Additional ASM FLAGS for RelWithDebInfo" )
 set( CMAKE_C_LINK_FLAGS "${OECMAKE_NATIVE_C_LINK_FLAGS}" CACHE STRING "LDFLAGS" )
 set( CMAKE_CXX_LINK_FLAGS "${OECMAKE_NATIVE_CXX_LINK_FLAGS}" CACHE STRING "LDFLAGS" )
 
-- 
2.53.0

