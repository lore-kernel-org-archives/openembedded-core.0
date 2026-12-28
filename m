Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.28116.1798453635686265627
 for <openembedded-core@lists.openembedded.org>;
 Mon, 28 Dec 2026 02:27:15 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=mpqjyVS9;
 spf=pass (domain: gmail.com, ip: 74.125.82.179, mailfrom: yamane07ynct@gmail.com)
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38ab58f2d41so12362627eec.0
        for <openembedded-core@lists.openembedded.org>; Mon, 28 Dec 2026 02:27:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798453635; x=1799058435; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GKYlDk2OJvcC3HPHRUoMmPGsLfqJP4lvwAgBEPZswLw=;
        b=mpqjyVS9UDLH9d6QPlZmuuZTgPklNnk2ZnKnU+wnQ4KmgO0QvZC/7EnCAoFzK4cq0Q
         Aoq8eiDZHGCmpn+NKYZEhBiVVtDyb9kCVl2TFvsO98cjtG75ENHkrr2833FwU0Gutz4t
         z1aipT67DLX+aRNvJLvNcFXsVKGFKrTjMBLSYGms4KARmvO5+GxE5VzKP1h4DD6vqvgi
         csmyXsrnTIwDJGakLbZytSpSf4cPsspCeJXlLDB1CKUJnn/rH/wbCMrqontL7VygXLLb
         CcqkPwvVeUqXv40QU8vNmHpHCKvLj6/zEGuhTHOQDKC5zfqQDTheIJtDhIJLAJFsH+pv
         FwOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798453635; x=1799058435;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GKYlDk2OJvcC3HPHRUoMmPGsLfqJP4lvwAgBEPZswLw=;
        b=efws+Io7sJswDAxgGEo+w3jGReVhxN1NgDyNwa2GIzLBtJ+tvp+pgCjzRTZioB8zaE
         +Q9oQGXNsITuMkR0Kp45+kpLLerZ6+1gisNOAXyq06tKrLTuIkmpqRKAvPepWPbU3aQj
         kR66DYKs8M8Pfm1UAtce6VXKtVs+9loj5/CwTkZxR7sLWrlFc56gWfnZ3bmV8fy6P/TQ
         8SA1tchaJnwdQjSL9THppKXBE7JUy6ilIXzo3Ks8CebGLPz7AoGY759/6CS/LrCHr0qm
         0stq9ipWH9RDhZj0srb0nj5kIRWNJM0OaWy/ECqdQ4yIXeaxYIzLww+pw6XV6Pf2EmpL
         RoBA==
X-Gm-Message-State: AB4q+uGQm9WqwdYEM1ovZWB4QJpJVo8OOuRKvVqp12LKCemo4a4nZzmi
	xqFppVUNssPbluJueBYrDsTgqFa5tQsgG70vB0Sn/qZnoZeP9tQ3fCALKkJqWcQO
X-Gm-Gg: AZFdTZeFsercoBTI5Kt4KFRcvWVv+WyjvhBwCTPOWINqS8WasEbO+yIFdcLev4KqdBN
	l+wNEZ1YmzyWgpw0zJxkVUSmeLIqScJkWnszR8gGUgWDu5xBCwwnZhx8CkWg4wOFTwmPksDtCef
	1DTQzioG22q9otEMNxTp3+o5UGkIL4AwAtIaZQFQW3VPjwUtAf6ZwC0tz2NjMmussP48ThooqL4
	O9NNGuPRrOaN2YxFlzkz+5vzSyzAJsnGgGXxMnV/PdjqGeg49xsW6FhUhhBQaMbdGEVvuj7pEvr
	4wr7BCNi/UqnlZoq/IVdjzw3nTNcPqWEnwRT1Q3jCPCGka292XYRFngFulcdxcZ6au9bYeQ1beh
	AVxJ/vgFQYjlu81QjAg6n061L389W+f03J/W0dSYk7xCQQ2Jm3H8v5JPC86+WOnSVrmuNDEZFDc
	ZNmOvdupt8U3OaJMHzP9f47cPUowufYdtQtKkRnm0y3yzHd3qHiYwutG+yMyp+OWP936mMC8QYC
	zdimPcNXLvzP0BRLDicC7+leh7F9lZfUZvSQ2lGwHey8rEi3fEm/6WfsUhGiYmlqIwuVH3XtUnM
	V333HJIsSOmlg40vTtLqk4iJmsghj47dPa6j/NYhAMYZpi5wMhN02BJtWcNYSjr5HPsYtZhS
X-Received: by 2002:a05:7301:5f07:b0:36f:202c:48 with SMTP id 5a478bee46e88-38b278d05d0mr28194971eec.14.1798453635009;
        Mon, 28 Dec 2026 02:27:15 -0800 (PST)
Return-Path: <yamane07ynct@gmail.com>
Received: from ico (softbank060117076056.bbtec.net. [60.117.76.56])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d38c24cecsm25811306eec.10.2026.12.28.02.27.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 02:27:14 -0800 (PST)
From: Daisuke Yamane <yamane07ynct@gmail.com>
To: openembedded-core@lists.openembedded.org
Cc: Daisuke Yamane <yamane07ynct@gmail.com>
Subject: [PATCH 4/8] qemu: add PACKAGECONFIGs for auth-pam, lzfse and mpath
Date: Mon, 28 Dec 2026 19:26:56 +0900
Message-ID: <20261228102700.758394-5-yamane07ynct@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261228102700.758394-1-yamane07ynct@gmail.com>
References: <20261228102700.758394-1-yamane07ynct@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 28 Dec 2026 10:27:22 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253752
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

