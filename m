Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.8417.1796855600051597321
 for <openembedded-core@lists.openembedded.org>;
 Wed, 09 Dec 2026 14:33:20 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=jgSiiQZo;
 spf=pass (domain: smile.fr, ip: 209.85.128.44, mailfrom: yoann.congal@smile.fr)
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so331485e9.2
        for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 14:33:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1796855599; x=1797460399; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=at8K+tpyZ52AcBmFW2vJVpqZKwRKQHpWdKTbg2Cpig0=;
        b=jgSiiQZoLegSSBNxczNuGrWM2+de52P9th5fTvVZ9F6DwTnXtvtbl68PlD52Lyey+e
         /qCRlCBFzoxbKIeJSG2uHY2kTKNIsFC826qhLUChIpRhGNdU1XWvPEpKeXWIoF2KrP7P
         s5iZww0xq6BQYHXGVWbMFxs1bzE+CgTAY1C7cU+XHrTV/SkEq2SyvAN6PG6UE7qKZpAP
         +a0KPO6BX/A+Mle82c0nwaZa+wwbQ6LHnTQ3Szxwz//dOK7kTQzzkunVne/5B8kHTkky
         WR5qh24F5KBpgnd+cPX79aX/QpwoOkmW43okJ9UcEBDpn0UVrPbuIwMaFROfCXHDaNMF
         1Gug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796855599; x=1797460399;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=at8K+tpyZ52AcBmFW2vJVpqZKwRKQHpWdKTbg2Cpig0=;
        b=xtiR9OIkZLIQu63dsaPYZrfQQ8OJWb7zWpnhp2+F1ygpTFecAy/F/paL+oeEIccIfc
         E24db7eJVLG6mkRCWpejLyAPGvzf3xw4AwldbboRS8IWvnPFcHHlW75SQJp2GPowccnu
         GNfWwus1Xc9HSrSWSnGsWmWqGSM4zccM6jpVmdnotemIXK6z7e83kEy9+RUqokgCKCkx
         CAVJOJCQ4Vpk0trylttYZ5rKECypJBzMNx4roFHvrbYjBJHNkNRv7M5vsP5yEO0sPgV3
         N5znahzpFEppJcKtnP3gDxQl64f62EVoVmHvXmBYAxeMgcv4aKVueb9e51GnshDHMwKA
         JUlw==
X-Gm-Message-State: APuU4Z/PJqOTelYLhrKkJoeOG+lO25Gc8uBDewkUVLAP632wCyqbe2At
	oMR33DUp4HbQT4Lzbkgs+Cr4FUDvzwwUwBZu3BQxHAFiiZvMgr4DlhxzMRFKEH6Yv9hx7VQT//D
	+QDQJufY=
X-Gm-Gg: AZFdTZdPlfyqvuOZ5je1IrVmMn5bBcYJNuRmCWOg6mr9kNPW9rWPXaCyNMr8pva/6q5
	BgMfoaleQ42yhH0aj0TKfvdX6cGHk9qBBubaEl9bhma/ZBwQsn5aZ0QIHDT7F4tpf0RmEgyciJp
	RLzSHzFCaMLr4K1++DaoxAzUSLaRMIFPq/KSirdTq60CwsbKWYjEye8ZIxsz6ShxsidKeGBv4RZ
	Is49plI4lf4QH+XGtlaxvpHOBdsgH7Dtyds1L9bONyz/wkonoXTo2XwYKvb+PToIUY8GhRnTh+c
	pyiWEUr2Pn6KAa/GBoU/+JIFeeXRs1PQd66YG7uwCluzWF3yxNZARDHAnezGFvTiSDP3U4Ndg9N
	KUNnDSirBgAsn8DAnNwoWKdQulhr3n4uqpfR/fEvokJd7GYjiI8oYPgYWO1/O8HxiWOfIOY3zzp
	es6n+zAV/BL7a9DxMQbczgF6UM+8gPR9xeWd8X8m4otjsbDRoojh3d6jggIUj5KPA/yNtnf2f0O
	QxXF8Pd8/FaKT8wC05yPuAYZFODNoRvY6+VqIWBNucmgr52X++aSODPX1CVxwuGxAaQBNZcP6F+
	Q+w+i5tJA0c/gXTWIerQkM9hlSD7wTs0aQ+4RGOWLWgxcwUF+loO9VPBOQ1GlMcP/H0Q8a8F4Dt
	ZZI+VF2fIHkxPv9X6coYCfUPsumT+WzGQdZW1OI+DHnfQ5JgmHQ==
X-Received: by 2002:a05:600c:3e85:b0:4bb:5de1:e90f with SMTP id 5b1f17b1804b1-4bc0ed52cbdmr69242195e9.31.1796855598614;
        Wed, 09 Dec 2026 14:33:18 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from FRSMI25-LASER.home (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1a981011sm6222315e9.1.2026.12.09.14.33.17
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 14:33:17 -0800 (PST)
From: Yoann Congal <yoann.congal@smile.fr>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][blacksail 75/76] rust-cross-canadian: install target-specific env scripts and fix rustlib lookup
Date: Wed,  9 Dec 2026 23:32:16 +0100
Message-ID: <a2982dda05f749f95fad77a5084bf7e0a5a5749b.1796836614.git.yoann.congal@smile.fr>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1796836614.git.yoann.congal@smile.fr>
References: <cover.1796836614.git.yoann.congal@smile.fr>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 22:33:26 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252481
Content-Type: text/plain; charset="utf-8"

From: Harish Sadineni <Harish.Sadineni@windriver.com>

Fixes [YOCTO #15061]

Fixes 32-bit Cargo build failures when using multilib-enabled SDKs.

Store the generated environment setup script in a target-specific
subdirectory so that sourcing the SDK environment always loads the
matching script for the selected target, avoiding accidental reuse of
the 64-bit configuration when building for a 32-bit target.

Also update CARGO_TARGET_<TRIPLE>_RUSTFLAGS to add an explicit -L
search path to the target rustlib directory inside the sysroot. This
ensures Cargo can locate the correct target-specific Rust libraries
during cross-compilation with the cross-canadian toolchain.

Signed-off-by: Harish Sadineni <Harish.Sadineni@windriver.com>
Signed-off-by: Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
(cherry picked from commit 4ded97c2905d1c4ec7911d904cad3a5fce98255f)
Signed-off-by: Bastien Jauny <bastien.jauny@smile.fr>
Signed-off-by: Yoann Congal <yoann.congal@smile.fr>
---
 meta/recipes-devtools/rust/rust-cross-canadian.inc | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/meta/recipes-devtools/rust/rust-cross-canadian.inc b/meta/recipes-devtools/rust/rust-cross-canadian.inc
index f083bcda823..689ffa7efda 100644
--- a/meta/recipes-devtools/rust/rust-cross-canadian.inc
+++ b/meta/recipes-devtools/rust/rust-cross-canadian.inc
@@ -51,14 +51,15 @@ do_install () {
     chmod +x "$outfile"
     create_sdk_wrapper "${SYS_BINDIR}/target-rust-ccld-wrapper" "CC"
 
-    ENV_SETUP_DIR=${D}${base_prefix}/environment-setup.d
-    mkdir "${ENV_SETUP_DIR}"
-    RUST_ENV_SETUP_SH="${ENV_SETUP_DIR}/${RUST_TARGET_SYS}_rust.sh"
+    ENV_SETUP_DIR=${D}${base_prefix}/environment-setup.d/${TARGET_ARCH}
+    mkdir -p "${ENV_SETUP_DIR}"
+    RUST_ENV_SETUP_SH="${ENV_SETUP_DIR}/rust.sh"
 
     RUST_TARGET_TRIPLE=`echo ${RUST_TARGET_SYS} | tr '[:lower:]' '[:upper:]' | sed 's/-/_/g'`
 
     cat <<- EOF > "${RUST_ENV_SETUP_SH}"
-	export CARGO_TARGET_${RUST_TARGET_TRIPLE}_RUSTFLAGS="--sysroot=\$OECORE_TARGET_SYSROOT/usr -C link-arg=--sysroot=\$OECORE_TARGET_SYSROOT"
+	LIB_PATH="\$OECORE_TARGET_SYSROOT/usr/${baselib}/rustlib/${RUST_TARGET_SYS}/lib"
+	export CARGO_TARGET_${RUST_TARGET_TRIPLE}_RUSTFLAGS="--sysroot=\$OECORE_TARGET_SYSROOT/usr -C link-arg=--sysroot=\$OECORE_TARGET_SYSROOT -L \$LIB_PATH"
 	export CARGO_BUILD_TARGET="${RUST_TARGET_SYS}"
 	export RUST_TARGET_PATH="\$OECORE_NATIVE_SYSROOT/usr/lib/${TARGET_SYS}/rustlib"
 	EOF
