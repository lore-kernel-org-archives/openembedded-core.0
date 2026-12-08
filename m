Received: from mta-64-226.siemens.flowmailer.net (mta-64-226.siemens.flowmailer.net [185.136.64.226])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.3618.1796771352518247420
 for <openembedded-core@lists.openembedded.org>;
 Tue, 08 Dec 2026 15:09:12 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=peter.marko@siemens.com header.s=fm1 header.b=PPsJ7AFX;
 spf=pass (domain: rts-flowmailer.siemens.com, ip: 185.136.64.226, mailfrom: fm-256628-20261208230910460f813235000207d8-czihus@rts-flowmailer.siemens.com)
Received: by mta-64-226.siemens.flowmailer.net with ESMTPSA id 20261208230910460f813235000207d8
        for <openembedded-core@lists.openembedded.org>;
        Wed, 09 Dec 2026 00:09:10 +0100
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; s=fm1;
 d=siemens.com; i=peter.marko@siemens.com;
 h=from:from:sender:to:to:cc:cc:subject:subject:content-type:content-transfer-encoding:content-transfer-encoding:Date:Message-ID:MIME-Version;
 bh=+h/FqF0pySglbxpwzPquEjiWdbyjJqzb6cP/WXrzxvQ=;
 b=PPsJ7AFX60VAZiyDXb9XYmhFRVD8inD7KEfBfNC+e0U/kWz/EE1X4EHD5ztNzGt6yRKhf3
 wnaFOpCT0SLJyEmH8Z9AEypOVvcHmdo3WtpsoZlVDB3MNDm8TsOSAIS3Xuky04cYDVCW3bw4
 k5cBJ85QM7zv01tlShALTMqk99LQUGaisGPy88ecSOt4GFrAKqr92hG6/BP+7EuIHkp6OAGF
 AhzdGN2jppANioU+fJhGKhrUqKJyKx2HdPz9EoQlgPo+Aal3kpgqEwQwwWf8mPSmfX/0pD4B
 HDWQFc0Xk9bOK2JeqSQCi7Ro1VI6hqCHQ0gDHboWMj/IRzWVuUAAfUOA==;
From: Peter Marko <peter.marko@siemens.com>
To: openembedded-core@lists.openembedded.org
Cc: Peter Marko <peter.marko@siemens.com>
Subject: [wrynose][PATCH] go: upgrade 1.26.11 -> 1.26.12
Date: Wed,  9 Dec 2026 00:08:17 +0100
Message-ID: <20261208230817.305327-1-peter.marko@siemens.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Flowmailer-Platform: Siemens
Feedback-ID: 519:519-256628:519-21489:flowmailer
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 08 Dec 2026 23:09:15 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252318
Content-Type: text/plain; charset="utf-8"

From: Peter Marko <peter.marko@siemens.com>

Upgrade to latest 1.26.x release [1]:

$ git --no-pager log --oneline go1.26.11..go1.26.12
2bab7dd732 (tag: go1.26.12) [release-branch.go1.26] go1.26.12
51a5d9a5b9 [release-branch.go1.26] mime/multipart: don't pin a large content-disposition header
96d7537b57 [release-branch.go1.26] all: avoid excessive allocations in MIME media type decoding
324647e6fd [release-branch.go1.26] crypto/tls: add tlskex and tlsauth GODEBUG settings
540fc00cf9 [release-branch.go1.26] cmd/go: require ML-DSA signature alongside Ed25519 for sum.golang.org
d6847a3f04 [release-branch.go1.26] crypto/tls: send P-384 as the 2nd default key share
71d07114da [release-branch.go1.26] cmd/compile: mark the x86 SBB carry-mask ops as clobbering flags
41833847e6 [release-branch.go1.26] all: update x/net
f7c0b1ac90 [release-branch.go1.26] cmd/go/internal/work: allow embedded LLVM bitcode sections and honor CGO_LDFLAGS_ALLOW
892ebcec7f [release-branch.go1.26] cmd/compile: preserve loop-carried booleans in phiopt
aedafce575 [release-branch.go1.26] cmd/compile: don't mark type:.* helper symbols as used in interfaces
39b50052f3 [release-branch.go1.26] net/http: avoid using HTTP/2 for proxy connections
c5f3870a10 [release-branch.go1.26] lib/fips140: re-seal v1.26.0
c55cfe990d [release-branch.go1.26] crypto/internal/fips140/aes/gcm: fix ctxt load/store for short tags
297a22e53e [release-branch.go1.26] time: use the real year length when extending past the last transition
549a286fdf [release-branch.go1.26] internal/poll: fix synchronous WSASendMsg byte counts on Windows
c51f95634b [release-branch.go1.26] internal/fuzz: fix race between context deadline and error suppression
75585ec78c [release-branch.go1.26] runtime: crash if a Windows exception is dispatched below the goroutine stack
2e1162c4b1 [release-branch.go1.26] net: preserve IPv6 zone in Resolver.LookupNetIP
b5afa5a78e [release-branch.go1.26] runtime: fix g0 check in racecallbackthunk on amd64
96ba26f6eb [release-branch.go1.26] internal/runtime/gc/scan: require popcnt for x86
491637b0a4 [release-branch.go1.26] html/template: document safe uses of JS interpolation
8d361cdc59 [release-branch.go1.26] cmd/internal/fuzztest: limit GOMAXPROCS for 386 subtests

Fixes CVE-2026-97053, CVE-2026-97044, CVE-2026-97050, CVE-2026-97049,
      CVE-2026-97048 and CVE-2026-97047.

Release information: [2]

[1] https://github.com/golang/go/compare/go1.26.11...go1.26.12
[2] https://groups.google.com/g/golang-announce/c/m-SiZ8ZdQyI

Signed-off-by: Peter Marko <peter.marko@siemens.com>
---
 meta/recipes-devtools/go/{go-1.26.11.inc => go-1.26.12.inc} | 2 +-
 ...binary-native_1.26.11.bb => go-binary-native_1.26.12.bb} | 6 +++---
 ...oss-canadian_1.26.11.bb => go-cross-canadian_1.26.12.bb} | 0
 .../go/{go-cross_1.26.11.bb => go-cross_1.26.12.bb}         | 0
 .../go/{go-crosssdk_1.26.11.bb => go-crosssdk_1.26.12.bb}   | 0
 .../go/{go-runtime_1.26.11.bb => go-runtime_1.26.12.bb}     | 0
 ...09-go-Filter-build-paths-on-staticly-linked-arches.patch | 6 +++---
 meta/recipes-devtools/go/{go_1.26.11.bb => go_1.26.12.bb}   | 0
 8 files changed, 7 insertions(+), 7 deletions(-)
 rename meta/recipes-devtools/go/{go-1.26.11.inc => go-1.26.12.inc} (90%)
 rename meta/recipes-devtools/go/{go-binary-native_1.26.11.bb => go-binary-native_1.26.12.bb} (80%)
 rename meta/recipes-devtools/go/{go-cross-canadian_1.26.11.bb => go-cross-canadian_1.26.12.bb} (100%)
 rename meta/recipes-devtools/go/{go-cross_1.26.11.bb => go-cross_1.26.12.bb} (100%)
 rename meta/recipes-devtools/go/{go-crosssdk_1.26.11.bb => go-crosssdk_1.26.12.bb} (100%)
 rename meta/recipes-devtools/go/{go-runtime_1.26.11.bb => go-runtime_1.26.12.bb} (100%)
 rename meta/recipes-devtools/go/{go_1.26.11.bb => go_1.26.12.bb} (100%)

diff --git a/meta/recipes-devtools/go/go-1.26.11.inc b/meta/recipes-devtools/go/go-1.26.12.inc
similarity index 90%
rename from meta/recipes-devtools/go/go-1.26.11.inc
rename to meta/recipes-devtools/go/go-1.26.12.inc
index 5d47387487c..64ba58f2d4a 100644
--- a/meta/recipes-devtools/go/go-1.26.11.inc
+++ b/meta/recipes-devtools/go/go-1.26.12.inc
@@ -16,4 +16,4 @@ SRC_URI += "\
     file://0009-go-Filter-build-paths-on-staticly-linked-arches.patch \
     file://0010-cmd-go-clear-GOROOT-for-func-ldShared-when-trimpath-.patch \
 "
-SRC_URI[main.sha256sum] = "d44101b0ff27ed2a4c75ad46c17b9c74359209e2eb2ca7c9df6cb4fdb68e1969"
+SRC_URI[main.sha256sum] = "7ba849c2d7d0c485c79be44670a3693106e6c16adb373d8d50f92f5bd1003c01"
diff --git a/meta/recipes-devtools/go/go-binary-native_1.26.11.bb b/meta/recipes-devtools/go/go-binary-native_1.26.12.bb
similarity index 80%
rename from meta/recipes-devtools/go/go-binary-native_1.26.11.bb
rename to meta/recipes-devtools/go/go-binary-native_1.26.12.bb
index 7c02d98b696..9631c657069 100644
--- a/meta/recipes-devtools/go/go-binary-native_1.26.11.bb
+++ b/meta/recipes-devtools/go/go-binary-native_1.26.12.bb
@@ -9,9 +9,9 @@ PROVIDES = "go-native"
 
 # Checksums available at https://go.dev/dl/
 SRC_URI = "https://dl.google.com/go/go${PV}.${BUILD_GOOS}-${BUILD_GOARCH}.tar.gz;name=go_${BUILD_GOTUPLE}"
-SRC_URI[go_linux_amd64.sha256sum] = "9849f4e04ee35303714e34fbc3ac8ab44ea3e448a95aa182f91e3b9b79c710ec"
-SRC_URI[go_linux_arm64.sha256sum] = "6c2f29b458b5add0835f18b776f69c8881a6d88428f1484a6da55755e620757e"
-SRC_URI[go_linux_ppc64le.sha256sum] = "d0e8ef5248235b37c8eeac5af51b6cf114db3640226ed82b44d4af0d6341a490"
+SRC_URI[go_linux_amd64.sha256sum] = "625e6b3f7170876645a980a9c5813c1bba8b3182ba2d06f002b8dcbb599b9f1f"
+SRC_URI[go_linux_arm64.sha256sum] = "f9d17b1a3568a74cf5ff519f43de64dd6b90460fb0fc875324b3df8aba991428"
+SRC_URI[go_linux_ppc64le.sha256sum] = "8e4067a1923b4410b7b988850276c150d35305bc771bbab49328c53723f8b304"
 
 UPSTREAM_CHECK_URI = "https://golang.org/dl/"
 UPSTREAM_CHECK_REGEX = "go(?P<pver>\d+(\.\d+)+)\.linux"
diff --git a/meta/recipes-devtools/go/go-cross-canadian_1.26.11.bb b/meta/recipes-devtools/go/go-cross-canadian_1.26.12.bb
similarity index 100%
rename from meta/recipes-devtools/go/go-cross-canadian_1.26.11.bb
rename to meta/recipes-devtools/go/go-cross-canadian_1.26.12.bb
diff --git a/meta/recipes-devtools/go/go-cross_1.26.11.bb b/meta/recipes-devtools/go/go-cross_1.26.12.bb
similarity index 100%
rename from meta/recipes-devtools/go/go-cross_1.26.11.bb
rename to meta/recipes-devtools/go/go-cross_1.26.12.bb
diff --git a/meta/recipes-devtools/go/go-crosssdk_1.26.11.bb b/meta/recipes-devtools/go/go-crosssdk_1.26.12.bb
similarity index 100%
rename from meta/recipes-devtools/go/go-crosssdk_1.26.11.bb
rename to meta/recipes-devtools/go/go-crosssdk_1.26.12.bb
diff --git a/meta/recipes-devtools/go/go-runtime_1.26.11.bb b/meta/recipes-devtools/go/go-runtime_1.26.12.bb
similarity index 100%
rename from meta/recipes-devtools/go/go-runtime_1.26.11.bb
rename to meta/recipes-devtools/go/go-runtime_1.26.12.bb
diff --git a/meta/recipes-devtools/go/go/0009-go-Filter-build-paths-on-staticly-linked-arches.patch b/meta/recipes-devtools/go/go/0009-go-Filter-build-paths-on-staticly-linked-arches.patch
index 140923fb9a7..fe2bd6d77d6 100644
--- a/meta/recipes-devtools/go/go/0009-go-Filter-build-paths-on-staticly-linked-arches.patch
+++ b/meta/recipes-devtools/go/go/0009-go-Filter-build-paths-on-staticly-linked-arches.patch
@@ -20,7 +20,7 @@ diff --git a/src/cmd/go/internal/load/pkg.go b/src/cmd/go/internal/load/pkg.go
 index 15f6b2e87b..47c5b865a1 100644
 --- a/src/cmd/go/internal/load/pkg.go
 +++ b/src/cmd/go/internal/load/pkg.go
-@@ -2314,6 +2314,17 @@ func appendBuildSetting(info *debug.BuildInfo, key, value string) {
+@@ -2321,6 +2321,17 @@ func appendBuildSetting(info *debug.BuildInfo, key, value string) {
  	info.Settings = append(info.Settings, debug.BuildSetting{Key: key, Value: value})
  }
  
@@ -38,7 +38,7 @@ index 15f6b2e87b..47c5b865a1 100644
  // setBuildInfo gathers build information and sets it into
  // p.Internal.BuildInfo, which will later be formatted as a string and embedded
  // in the binary. setBuildInfo should only be called on a main package with no
-@@ -2421,7 +2432,7 @@ func (p *Package) setBuildInfo(ctx context.Context, f *modfetch.Fetcher, autoVCS
+@@ -2428,7 +2439,7 @@ func (p *Package) setBuildInfo(ctx context.Context, f *modfetch.Fetcher, autoVCS
  	if gcflags := BuildGcflags.String(); gcflags != "" && cfg.BuildContext.Compiler == "gc" {
  		appendSetting("-gcflags", gcflags)
  	}
@@ -47,7 +47,7 @@ index 15f6b2e87b..47c5b865a1 100644
  		// https://go.dev/issue/52372: only include ldflags if -trimpath is not set,
  		// since it can include system paths through various linker flags (notably
  		// -extar, -extld, and -extldflags).
-@@ -2467,7 +2478,7 @@ func (p *Package) setBuildInfo(ctx context.Context, f *modfetch.Fetcher, autoVCS
+@@ -2474,7 +2485,7 @@ func (p *Package) setBuildInfo(ctx context.Context, f *modfetch.Fetcher, autoVCS
  	// subset of flags that are known not to be paths?
  	if cfg.BuildContext.CgoEnabled && !cfg.BuildTrimpath {
  		for _, name := range []string{"CGO_CFLAGS", "CGO_CPPFLAGS", "CGO_CXXFLAGS", "CGO_LDFLAGS"} {
diff --git a/meta/recipes-devtools/go/go_1.26.11.bb b/meta/recipes-devtools/go/go_1.26.12.bb
similarity index 100%
rename from meta/recipes-devtools/go/go_1.26.11.bb
rename to meta/recipes-devtools/go/go_1.26.12.bb
