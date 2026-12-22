Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.62565.1797898951025291069
 for <openembedded-core@lists.openembedded.org>;
 Mon, 21 Dec 2026 16:22:31 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=MjDQjx/E;
 spf=pass (domain: smile.fr, ip: 209.85.128.45, mailfrom: yoann.congal@smile.fr)
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so2362315e9.1
        for <openembedded-core@lists.openembedded.org>; Mon, 21 Dec 2026 16:22:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1797898949; x=1798503749; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=cwLFKj898k6Kjg+GnPW5X7L9mxM5QCJN7Ii+0Y1Z2kA=;
        b=MjDQjx/EIKQMZSrdl2TliTw1JTcVEeH/eLJdmgw29gf1zY1lYy38os9hAcrqyiuilv
         H1V+y/X83K2LTpS9NUUoN+K5Rtb15S7oZ6ALM9YswEto7ZtZnGIrhVdvPO5NE4VSsOQB
         dFXUXmN0UPKKiFTlgyIo9CUw6KlWU+eqfy+9j+XXdwvTI7m/ndrI8iiijXJMJuQ4KJMR
         i1n3/0NPIK3JQq2H0cwcxIlvF4KR24oWkEPCgnJ7LTTvAMAudfP0GGbHJxgr0RG/S5YJ
         wg7FkM7nmh4P9L1eFZi/RH5pDPr/qJFnX0oUEQpNVZnlPyzXHboTtPnmqvORxfAgplfI
         TdVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797898949; x=1798503749;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=cwLFKj898k6Kjg+GnPW5X7L9mxM5QCJN7Ii+0Y1Z2kA=;
        b=wZWPsi6F3hcJLN9URdQZY4B+L6PNotbhdSlXyZxDexRdRlqF4rYI/dtj2A7dSAD95z
         hTSpb4mNRFN/gltXcvHQ1slTlz//nRekOoCnoB9BycG00eWwfOxJn3vKLkuDFwXn1RoW
         QeWdRIs51mnrduAlEcQi/d0HNSDp428fidJNszIjuXKlWN2Q1L1OYLAvwAuJHSMYiWxv
         rRAgMvIb9Tqd8WfDKYwTL/QXH0o6A7EcV00/hgViUf49SydzTETvg70DK1dOoNGCBV/L
         pgoTuSfNIPyacyXvP/oeukF1smAjL/dkw6z1FZ6edvp+zzqFuuhsarHO0PbpqDnE98HJ
         /ruw==
X-Gm-Message-State: AB4q+uGURZHE8rcoBB1IuuAv4+MlRFdMswoUpy1C+61VtsVAJybRp9lG
	rMBqsYwJZtyfLnK/UNLw3dZdOmHdPPTtjw20Y0IaeDnTPPzZyMofw21NpFBbK0bBpdMGYhHOMAC
	jKfZSx64=
X-Gm-Gg: AZFdTZemMyirD+N4rBRFBwML++VGUJR3tjrwM7PsWM4QKrK+W1DcF/h6OzcZFLsPb/7
	x2JDuq89P8SHx6mV18WlFcOAZJaZcgkAfDaLf77RcJkmGhhTUVgIFhSHhYg6oCVyqngA5lOfNC/
	7HZEPfyEWVBtao7RGQRqj5ZKV9E/iUWE9FcwsmM7NMZ/7PyNNS8j3MnVGxttb3BGbJENCPUqWR0
	QGw8e8TCBbx5uhOuCQqulpQcYB2FaR4MtdLg+uFszowAUzQ42Yhk0V6R7Bh4ghts1RA2w5K2nuD
	hbKi2/QcbRYUjYgwZiaaJMajEjNDUneur53LErtv2TsfV7+z3nitLWuzVkhLdPMpJiAlVt4LRZv
	Uvtg0wznfgm0bd1Pa8G2O9cGqRq1tVaYnCb46FCAaE4jPM3secT8CrnIsMYLvGPYkKXXXRt9TMD
	6LLpuIz8bmraSFPk8Rtnjo4ciJyxfPKgvs71otxHx8B/x/wXLfH9UJndCkDFuE99modYmH8IZ+L
	iJEx2hUfQ3hrqQIS4hjfiIE1uH6SjKCepJV0sC/fAYn+q3vZfY+psBMa8PyBq4BdHeBJQNZAc3+
	5bysY30xbyfqERIJ6/W2PUSx9jShWuR729qy6xNoywAuadht1WzFJ6vbN4d/VUSqbUjPg5FmblB
	4GQ+Db92ux21X4YpAl+fsx4ihtgG4dm81Udj/VRFqQ349pT6uXg==
X-Received: by 2002:a05:600c:e546:b0:4bd:ad09:abff with SMTP id 5b1f17b1804b1-4bdcf8b0943mr4310245e9.19.1797898949511;
        Mon, 21 Dec 2026 16:22:29 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from FRSMI25-LASER.home (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda46c0163sm196721285e9.3.2026.12.21.16.22.28
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 16:22:28 -0800 (PST)
From: Yoann Congal <yoann.congal@smile.fr>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][blacksail 08/34] go: upgrade 1.27.4 -> 1.27.5
Date: Tue, 22 Dec 2026 01:21:40 +0100
Message-ID: <e1e0b224f8056af59e77deb64a80058fe2886eec.1797898656.git.yoann.congal@smile.fr>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1797898656.git.yoann.congal@smile.fr>
References: <cover.1797898656.git.yoann.congal@smile.fr>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 22 Dec 2026 00:22:33 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253513
Content-Type: text/plain; charset="utf-8"

From: Peter Marko <peter.marko@siemens.com>

Upgrade to latest 1.27.x release [1]:

$ git --no-pager log --oneline go1.27.4..go1.27.5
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

[1] https://github.com/golang/go/compare/go1.27.4..go1.27.5
[2] https://groups.google.com/g/golang-announce/c/m-SiZ8ZdQyI

Signed-off-by: Peter Marko <peter.marko@siemens.com>
Signed-off-by: Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
(cherry picked from commit 7ba3c937d2bec3b7be20f6aaa1775fa2909e471f)
Signed-off-by: Yoann Congal <yoann.congal@smile.fr>
[YC: fixed typos in git tags/URL]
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
