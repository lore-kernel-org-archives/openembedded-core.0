Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.1540.1797378006899317561
 for <openembedded-core@lists.openembedded.org>;
 Tue, 15 Dec 2026 15:40:07 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=Tmx+AONG;
 spf=pass (domain: smile.fr, ip: 209.85.221.50, mailfrom: yoann.congal@smile.fr)
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-490d59c3f0aso740247f8f.1
        for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 15:40:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1797378005; x=1797982805; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=yft0ooKtk41gqkc8vqtg7SJB9eo10maXq41kB3SYd9E=;
        b=Tmx+AONGGwfuoUG8MceRKP4Wk9jpi+YuTshswhJ+VyI/bPTjoIs0ov2qJna5Ai36oy
         IlAUQb/RVsbb8NwcnTGXh26N9WoTlovyUZmwAaavoF3PTdWACP8NZiGvoGkgbN86epEU
         oGk0vgbKAtvX00gyq6xAE8EKeFt+B6KXdCSmfGaSpcoSRzPcnvpypnzxGtnuWxHXpMCM
         ols1Ft+ZChVFSd4pEyjst0GMnA4Ay84N6pC/16Urmaj19ozJ1B7b+63t693Ipb+B/umL
         4QFQRJfKinewvfbfZ/MnNvZ6Ia86f5PAt44p0iB8DtJfhAjq1poYVX5vN3ZwtkzjuhGZ
         QpJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797378005; x=1797982805;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=yft0ooKtk41gqkc8vqtg7SJB9eo10maXq41kB3SYd9E=;
        b=B45XBcu7jcmUEEx2sSsCtGF9BrGelUmD++brRlsNmYwzZe0vGR8X1TgNR+RHiZVViH
         8TMSeBi/FV/ICOTW0AVPVJd/pDGbpOatDqJUvQNe6sj3UNtzCUIYJ9MS+aW1+Fc/nlIq
         mj53cUMQS6ofxI+0X4BM88aQ0uYQT7z99JUPOy8zUbBQpl5TfHb1O4F85jhIyIpitC32
         Rzf6AdRp9DXf/ZwM37Sh7cRwFz83eHNRROUug7wLzoTELIohYHPHUxNBDPDAWIg0fLCt
         ThHKtzaaE/qFOLVhc2rOWS5UI//d2BSdyHTe3X0kzHXuNieem4l2my2l2oWtcOhko0hf
         UVNw==
X-Gm-Message-State: AB4q+uGySqmewmX9BSDolau/0CUy4Y1LE+cQuU6neBEvmxAkue1NfrU2
	3fHb5967vtHpZ+KxkzouXYxMVHRO+v2RsQzBbZvHyTzc5ri1+tw9RTHUnBmSZJZwDonUpCJrKvr
	nG2huYhs=
X-Gm-Gg: AZFdTZc/T7iYY32BHwPZWlFO/Vu1SsnYfdy/aQeMkfUXPhkx1Cvb7s3yd0vR90YkJB3
	tGXykXSKzCFPrlij/DCUkOw40uFCgXAgVITfI6ZEISAJb/Kup1Pc5d+/E087xdTNkpTW7dV9St7
	NhEWF4Pa4fa9bv+kkmENS/lmPcAv9nyPmVejlu+mwtxvvWd4KQTqcY+li6g6G+8Sr1u89/ViTBZ
	5uqD4VdVMIKWGi88u6gfJWQGFuHqR9QkB370iVDv+/MEYhrZ91OBR9Mk9BcnS3M9r6eKKmapMya
	Vy8NApJfYUc6oUTFVMkJSOPApjBsSWdnVyHE38S9EQEF0ks+YqZ1aA58ZDJyiIXFPxmOxxKIizx
	usY+94o+WqN+sdcRZeEdZIReGAKoE1qbvPMzJJ2sIIF86JnRNgkvtd4LwepDgGyW3UwrOWPg90O
	g+OG20n+iO5u4oippW3ceQqp9D3df1WP0Gc+aeN8aV70XuoSffhBo76ymWEszxTqjtP2QP75NZR
	5gdLCLHCu3Tku8jwLQK+9BYjy4e4humJMLvdwGAUe3/z/Nm6Yl87u2Nn0W7lwTls4HTVc+CZnoq
	AJRPom+yHxWffKemLJ22DzCSLgFvt95dcEvVhp4CDXF1G3CwcqYFOgx8TsC30kKRdvPnQVHS/8G
	BNc42fqmC8wgu0I37y7Bn2V+v9GKJiRY82+rn9GSTOxrzrL0+ow==
X-Received: by 2002:a05:600c:4454:b0:4b7:6a8b:9df2 with SMTP id 5b1f17b1804b1-4bd92e614d6mr15458885e9.25.1797378005467;
        Tue, 15 Dec 2026 15:40:05 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from FRSMI25-LASER.home (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5ccbf3b0sm1571071f8f.58.2026.12.15.15.40.05
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:40:05 -0800 (PST)
From: Yoann Congal <yoann.congal@smile.fr>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][wrynose 56/78] rust-cross-canadian: install target-specific env scripts and fix rustlib lookup
Date: Wed, 16 Dec 2026 00:38:51 +0100
Message-ID: <dbcf62eea182da335a44f49832d1ce55fdb755c0.1797373627.git.yoann.congal@smile.fr>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1797373627.git.yoann.congal@smile.fr>
References: <cover.1797373627.git.yoann.congal@smile.fr>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 23:40:08 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253013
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
