Received: from mta-65-226.siemens.flowmailer.net (mta-65-226.siemens.flowmailer.net [185.136.65.226])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.3614.1796771342698476673
 for <openembedded-core@lists.openembedded.org>;
 Tue, 08 Dec 2026 15:09:03 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=peter.marko@siemens.com header.s=fm1 header.b=Cso6cwzO;
 spf=pass (domain: rts-flowmailer.siemens.com, ip: 185.136.65.226, mailfrom: fm-256628-20261208230900279267876b00020751-zqteor@rts-flowmailer.siemens.com)
Received: by mta-65-226.siemens.flowmailer.net with ESMTPSA id 20261208230900279267876b00020751
        for <openembedded-core@lists.openembedded.org>;
        Wed, 09 Dec 2026 00:09:00 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm1;
 d=siemens.com; i=peter.marko@siemens.com;
 h=from:from:sender:to:to:cc:cc:subject:subject:content-type:content-transfer-encoding:content-transfer-encoding:Date:Message-ID:MIME-Version;
 bh=x6ue45t8sfZTGW1YBSKgXYHU549rEsmJ/xtpzwoQy/0=;
 b=Cso6cwzOryXnuEb5nXOf41sxfZ1hBczSMgvg+zvphYZOcbn31J0BgTsRP5wqwZtYvzdDQf
 6Vzv577HplwCZx9CT1GphilPDeLXx4AbK6QDqdJUGB2XFakfbp+nQazr3sX7BZVCmw+jHpfK
 Wmgx0QVPpHdYbC3HK9YhLdTlJkzAw3wrUTcHoLtD8tQaKIu3NJ0bvvjFMNq0VxPzlGWVUukK
 ECR2ksqa2mKgebEeaKmFvAz/Xayk/VrKSs8GW6FYdINl3I3H2hFwemQotKiE2TTLv29BaxpT
 e+q1QDX22PiTO1DS3DpiQSr8SDDdofgiZ7tKpP4ZDwpvToc/6dfpXPpA==;
From: Peter Marko <peter.marko@siemens.com>
To: openembedded-core@lists.openembedded.org
Cc: Peter Marko <peter.marko@siemens.com>
Subject: [blacksail][PATCH] go: upgrade 1.27.4 -> 1.27.5
Date: Wed,  9 Dec 2026 00:08:09 +0100
Message-ID: <20261208230809.276629-1-peter.marko@siemens.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Flowmailer-Platform: Siemens
Feedback-ID: 519:519-256628:519-21489:flowmailer
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 08 Dec 2026 23:09:05 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252317
Content-Type: text/plain; charset="utf-8"

From: Peter Marko <peter.marko@siemens.com>

Upgrade to latest 1.27.x release [1]:

$ git --no-pager log --oneline go1.25.4..go1.27.5
f5502b774a (tag: go1.27.5) [release-branch.go1.27] go1.27.5
5c615f1922 [release-branch.go1.27] encoding/json: avoid repeated error allocation with legacy error semantics
745455bd57 [release-branch.go1.27] mime/multipart: don't pin a large content-disposition header
8a8c5db08a [release-branch.go1.27] all: avoid excessive allocations in MIME media type decoding
43b35d771f [release-branch.go1.27] crypto/tls: add tlskex and tlsauth GODEBUG settings
6990a1564e [release-branch.go1.27] cmd/go: require ML-DSA signature alongside Ed25519 for sum.golang.org
7ca1705cc7 [release-branch.go1.27] all: update to x/mod@32bf2f0c693c
4effeb71df [release-branch.go1.27] crypto/tls: send P-384 as the 2nd default key share
bab3014a73 [release-branch.go1.27] cmd/compile: mark the x86 SBB carry-mask ops as clobbering flags
70aa2e61ab [release-branch.go1.27] net/http/internal/http2: avoid O(N^2) in trailer deduplication
024d24088d [release-branch.go1.27] all: update x/net
bd387375b4 [release-branch.go1.27] cmd/compile: don't lift unsafe.Pointer arithmetic out of loops
5338398826 [release-branch.go1.27] cmd/compile: preserve loop-carried booleans in phiopt
7d1fe13ff3 [release-branch.go1.27] cmd/go/internal/work: allow embedded LLVM bitcode sections and honor CGO_LDFLAGS_ALLOW
d1ec018352 [release-branch.go1.27] cmd/compile: don't mark type:.* helper symbols as used in interfaces
aa590a2a20 [release-branch.go1.27] net/http: avoid using HTTP/2 for proxy connections
7c2c79927e [release-branch.go1.27] lib/fips140: re-seal v1.26.0
e6b4b0d25d [release-branch.go1.27] time: use the real year length when extending past the last transition
349bfcba78 [release-branch.go1.27] internal/poll: fix synchronous WSASendMsg byte counts on Windows
5ba25b2833 [release-branch.go1.27] runtime: crash if a Windows exception is dispatched below the goroutine stack
d7bf4a44ab [release-branch.go1.27] runtime: fix g0 check in racecallbackthunk on amd64
ca44beb398 [release-branch.go1.27] net: preserve IPv6 zone in Resolver.LookupNetIP
43abad21ac [release-branch.go1.27] encoding/json: fix UnsupportedValueError.Value for cycles
92cafb7c53 [release-branch.go1.27] encoding/json: fix Indent with a non-space prefix or indent
78eb63f21c [release-branch.go1.27] encoding/json: document `embed` tag option
1239208fcd [release-branch.go1.27] html/template: document safe uses of JS interpolation
a2b694624a [release-branch.go1.27] cmd/internal/fuzztest: limit GOMAXPROCS for 386 subtests

Fixes CVE-2026-97053, CVE-2026-97044, CVE-2026-97050, CVE-2026-97049,
      CVE-2026-97048 and CVE-2026-97047.

Release information: [2]

[1] https://github.com/golang/go/compare/go1.26.11...go1.26.12
[2] https://groups.google.com/g/golang-announce/c/m-SiZ8ZdQyI

Signed-off-by: Peter Marko <peter.marko@siemens.com>
---
 meta/recipes-devtools/go/{go-1.27.4.inc => go-1.27.5.inc}   | 2 +-
 ...o-binary-native_1.27.4.bb => go-binary-native_1.27.5.bb} | 6 +++---
 ...cross-canadian_1.27.4.bb => go-cross-canadian_1.27.5.bb} | 0
 .../go/{go-cross_1.27.4.bb => go-cross_1.27.5.bb}           | 0
 .../go/{go-crosssdk_1.27.4.bb => go-crosssdk_1.27.5.bb}     | 0
 .../go/{go-runtime_1.27.4.bb => go-runtime_1.27.5.bb}       | 0
 meta/recipes-devtools/go/{go_1.27.4.bb => go_1.27.5.bb}     | 0
 7 files changed, 4 insertions(+), 4 deletions(-)
 rename meta/recipes-devtools/go/{go-1.27.4.inc => go-1.27.5.inc} (91%)
 rename meta/recipes-devtools/go/{go-binary-native_1.27.4.bb => go-binary-native_1.27.5.bb} (80%)
 rename meta/recipes-devtools/go/{go-cross-canadian_1.27.4.bb => go-cross-canadian_1.27.5.bb} (100%)
 rename meta/recipes-devtools/go/{go-cross_1.27.4.bb => go-cross_1.27.5.bb} (100%)
 rename meta/recipes-devtools/go/{go-crosssdk_1.27.4.bb => go-crosssdk_1.27.5.bb} (100%)
 rename meta/recipes-devtools/go/{go-runtime_1.27.4.bb => go-runtime_1.27.5.bb} (100%)
 rename meta/recipes-devtools/go/{go_1.27.4.bb => go_1.27.5.bb} (100%)

diff --git a/meta/recipes-devtools/go/go-1.27.4.inc b/meta/recipes-devtools/go/go-1.27.5.inc
similarity index 91%
rename from meta/recipes-devtools/go/go-1.27.4.inc
rename to meta/recipes-devtools/go/go-1.27.5.inc
index 3e987ea0b75..e5cd3e930a3 100644
--- a/meta/recipes-devtools/go/go-1.27.4.inc
+++ b/meta/recipes-devtools/go/go-1.27.5.inc
@@ -17,4 +17,4 @@ SRC_URI += "\
     file://0010-cmd-go-clear-GOROOT-for-func-ldShared-when-trimpath-.patch \
     file://0011-internal-cgrouptest-skip-when-cpu.max-is-not-availab.patch \
 "
-SRC_URI[main.sha256sum] = "73cfb8571aec0c01177687db87163d46aa20e9779672772891aa17654d9a6099"
+SRC_URI[main.sha256sum] = "72b8bac669666b1a72706f0703babf8936f316183afd4cdc479adb2a59b34779"
diff --git a/meta/recipes-devtools/go/go-binary-native_1.27.4.bb b/meta/recipes-devtools/go/go-binary-native_1.27.5.bb
similarity index 80%
rename from meta/recipes-devtools/go/go-binary-native_1.27.4.bb
rename to meta/recipes-devtools/go/go-binary-native_1.27.5.bb
index 699f984b918..2f86e3da5b4 100644
--- a/meta/recipes-devtools/go/go-binary-native_1.27.4.bb
+++ b/meta/recipes-devtools/go/go-binary-native_1.27.5.bb
@@ -9,9 +9,9 @@ PROVIDES = "go-native"
 
 # Checksums available at https://go.dev/dl/
 SRC_URI = "https://dl.google.com/go/go${PV}.${BUILD_GOOS}-${BUILD_GOARCH}.tar.gz;name=go_${BUILD_GOTUPLE}"
-SRC_URI[go_linux_amd64.sha256sum] = "7226736c2339719cda28fbf3a54d71aa63bcefe376e98cef00034268dab24840"
-SRC_URI[go_linux_arm64.sha256sum] = "3392582988a273a87ab5043ee1b2c9c17a2c3c00580bf9326c47a2e0aaaeac92"
-SRC_URI[go_linux_ppc64le.sha256sum] = "f508314644fa6f466d1935f8a34f01e7980092a4730bfb9d7fa3ffde81910d20"
+SRC_URI[go_linux_amd64.sha256sum] = "174b28eaedab04ef98bf14ee72d24122d14f66fcde618c76028b61d9f88fff91"
+SRC_URI[go_linux_arm64.sha256sum] = "6646f0fca41f88090aef3ebbfc2b93a80b33c329f16f8a140302809eea0ebbdb"
+SRC_URI[go_linux_ppc64le.sha256sum] = "2583e61e6f328806a95eada232b016ef845e8ee0623c71d796873a6da2fe4085"
 
 UPSTREAM_CHECK_URI = "https://golang.org/dl/"
 UPSTREAM_CHECK_REGEX = "go(?P<pver>\d+(\.\d+)+)\.linux"
diff --git a/meta/recipes-devtools/go/go-cross-canadian_1.27.4.bb b/meta/recipes-devtools/go/go-cross-canadian_1.27.5.bb
similarity index 100%
rename from meta/recipes-devtools/go/go-cross-canadian_1.27.4.bb
rename to meta/recipes-devtools/go/go-cross-canadian_1.27.5.bb
diff --git a/meta/recipes-devtools/go/go-cross_1.27.4.bb b/meta/recipes-devtools/go/go-cross_1.27.5.bb
similarity index 100%
rename from meta/recipes-devtools/go/go-cross_1.27.4.bb
rename to meta/recipes-devtools/go/go-cross_1.27.5.bb
diff --git a/meta/recipes-devtools/go/go-crosssdk_1.27.4.bb b/meta/recipes-devtools/go/go-crosssdk_1.27.5.bb
similarity index 100%
rename from meta/recipes-devtools/go/go-crosssdk_1.27.4.bb
rename to meta/recipes-devtools/go/go-crosssdk_1.27.5.bb
diff --git a/meta/recipes-devtools/go/go-runtime_1.27.4.bb b/meta/recipes-devtools/go/go-runtime_1.27.5.bb
similarity index 100%
rename from meta/recipes-devtools/go/go-runtime_1.27.4.bb
rename to meta/recipes-devtools/go/go-runtime_1.27.5.bb
diff --git a/meta/recipes-devtools/go/go_1.27.4.bb b/meta/recipes-devtools/go/go_1.27.5.bb
similarity index 100%
rename from meta/recipes-devtools/go/go_1.27.4.bb
rename to meta/recipes-devtools/go/go_1.27.5.bb
