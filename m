Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.16766.1798643737327041283
 for <openembedded-core@lists.openembedded.org>;
 Wed, 30 Dec 2026 07:15:37 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=MgG2Zapz;
 spf=pass (domain: gmail.com, ip: 74.125.82.175, mailfrom: yamane07ynct@gmail.com)
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38431138772so8662236eec.1
        for <openembedded-core@lists.openembedded.org>; Wed, 30 Dec 2026 07:15:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798643737; x=1799248537; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GKYlDk2OJvcC3HPHRUoMmPGsLfqJP4lvwAgBEPZswLw=;
        b=MgG2ZapzdlgZNTdA3Y2CcsXluVnQKE510MkTdDnVY+HtvMsvo2v8CWs+dNwK7i6ZZ8
         U0aikJPLbSZUvwIJJtS1ZCxeT1Ewxkszfi4uUBYUsoeO4VoYt3HlmBfJqpb5hJLUVx82
         DVYiGLmaHfGHHV8DS8PWzlxg6kGF8xX2BBjaORUKbncBVzKqgZ9nTICX35B4Vy3B9Z0x
         gWZFagiN7Vb8QfHIQZ+LrXhmscmP5PQR9GmkFZ1GuRdMUKh+ED1sShIPDQSavRNtsbJb
         8Hhx7fV56i+HVM+uH1mfBmrKiUw9yc1yfGEKvk9BZXKprhG9f7sdXC0+zRMoycdsb3T0
         3evw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798643737; x=1799248537;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GKYlDk2OJvcC3HPHRUoMmPGsLfqJP4lvwAgBEPZswLw=;
        b=Y6HYf7Dr1u73gqCqq9hsmGXKoBtI6W8qafaESs69cTA3c16BDAL3rUKeld+wdT9CaH
         oaR/ubJ3hZmp038+Szwo5bxkMBjITl46umd6bCD8OUAk0QO1POq/SAbrDDJqSXJhhHPd
         YWcqLH6L9GnitQqRhzq2Gina9K8Ho4uvkQEns+iJRo5XsHY4p2LZLuSMAl0UhzB6TzOR
         pTMGCxPzwtxo/g5njnAob3OgEKwerhhq+iAliGZHCXwk7NUHTiP0ibTb7CQRDWgtmw26
         01jUQ7QUVeqqzJ0FxUfEz/m0VWQYsQxm3LIJ5g1yAmHXIooN0xrQTLEeSIXC8xrCnrpc
         3KxQ==
X-Gm-Message-State: AB4q+uHXosWzaQ6KFaVrRFX8I9PerbOO95SRyetL+EZZ0+UlNwA1ON6J
	QBn3bOUlQE1UJPC6MXr+jl0C+Pun/m80p6OCpOOPoamQLDtzYQdJIGO8jJHIVZUX
X-Gm-Gg: AZFdTZdqpp0BGKsqsTrNrG1eV8joqKnuQEqex1xqL+Kj6cRwIrnm0ubQtzd+xL5W29Z
	PSJLlRB6B1UKrFhoEEhe/DxgfkAs4hHOgv9aAg5sr2CTaFE9Z+D9LcIqGLEqv3wrGbtEWyWXsZE
	kDmzNJgn7KK8p6DHJyOtPk/0hLDAGp4bBX2FRWful3Abei5zVnfNAP9GfeDWJC/gWyGCldXx/Lk
	Ij9dE+hStoC5Bun6bypBRVpYYIcEhnnBrNCT5ae0kV1FzPyVF309ihVZoeIrybFgmBF84wYS3di
	bMzwS2HLr0tQ3qCBQa6Z6DDAbS0kzEn32Iw8jrlwalOarfDWYa70YQ5oaFliTsQP5fEKNuFdDCn
	b/WRvLXfWCBOR00M2lj4YJwo2cz1SG6+RJ8uWXxuqrblVaxqp4/44CZ0x2HM2B1YN8v/+Pw6jW7
	iQ/yERicz3AXkn4wskGR+LdQjp/LIXru1Sb3cE4GJNAYB2ofalmxEcYMMyfGjsU4lvFu7LNb49+
	qBObIco44U+F99DgXjACFn5CW6fH6haF2/SmaUXM8t4WMO8yY/us1kLDuPlz7LBateT2ZQvKyls
	PnFivVLDbS/QuYVPTBkIZB/JcXO3qHDEIg39bVZtVtVxlGYusMGrtw8Rv1bjToDmg1W0GgXi
X-Received: by 2002:a05:7300:dc05:b0:385:5b47:8aad with SMTP id 5a478bee46e88-38b2790945emr30908993eec.19.1798643736433;
        Wed, 30 Dec 2026 07:15:36 -0800 (PST)
Return-Path: <yamane07ynct@gmail.com>
Received: from ico (softbank060117076056.bbtec.net. [60.117.76.56])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3c3397f5sm48484177eec.6.2026.12.30.07.15.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 07:15:36 -0800 (PST)
From: Daisuke Yamane <yamane07ynct@gmail.com>
To: openembedded-core@lists.openembedded.org
Cc: Daisuke Yamane <yamane07ynct@gmail.com>
Subject: [PATCH v2 4/8] qemu: add PACKAGECONFIGs for auth-pam, lzfse and mpath
Date: Thu, 31 Dec 2026 00:15:23 +0900
Message-ID: <20261230151527.1135568-5-yamane07ynct@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261230151527.1135568-1-yamane07ynct@gmail.com>
References: <20261230151527.1135568-1-yamane07ynct@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 30 Dec 2026 15:15:40 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253858
Content-Type: text/plain; charset="utf-8"

These options were left at auto, and meson looks for their libraries with
the compiler rather than with pkg-config, so it can find those of the build
host. With libpam there, most qemu-system-native binaries, such as qemu-img
and qemu-system-*, needed libpam.so.0 from the host. Such binaries fail to
start when the sstate is reused on a host without that library, or with an
incompatible one.

mpath needs libudev, so it is only detected when that is enabled too. The
other options left at auto need no library or use pkg-config, which only
searches the sysroot.

[YOCTO #14986]

AI-Generated: Uses Claude Code (Claude Opus 5.6)
Signed-off-by: Daisuke Yamane <yamane07ynct@gmail.com>
---
 meta/recipes-devtools/qemu/qemu.inc | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/meta/recipes-devtools/qemu/qemu.inc b/meta/recipes-devtools/qemu/qemu.inc
index 552b0d2d01..03c832391b 100644
--- a/meta/recipes-devtools/qemu/qemu.inc
+++ b/meta/recipes-devtools/qemu/qemu.inc
@@ -180,6 +180,9 @@ PACKAGECONFIG:remove:mingw32 = "kvm virglrenderer epoxy gtk+ pie"
 PACKAGECONFIG[sdl] = "--enable-sdl,--disable-sdl,virtual/libsdl2"
 PACKAGECONFIG[sdl-image] = "--enable-sdl-image,--disable-sdl-image,libsdl2-image"
 PACKAGECONFIG[png] = "--enable-png,--disable-png,libpng"
+PACKAGECONFIG[auth-pam] = "--enable-auth-pam,--disable-auth-pam,libpam"
+PACKAGECONFIG[lzfse] = "--enable-lzfse,--disable-lzfse,lzfse"
+PACKAGECONFIG[mpath] = "--enable-mpath --enable-libudev,--disable-mpath,multipath-tools udev"
 PACKAGECONFIG[virtfs] = "--enable-virtfs --enable-attr --enable-cap-ng,--disable-virtfs,libcap-ng attr,"
 PACKAGECONFIG[aio] = "--enable-linux-aio,--disable-linux-aio,libaio,"
 PACKAGECONFIG[uring] = "--enable-linux-io-uring,--disable-linux-io-uring,liburing"
-- 
2.43.0

