Received: from mail-qv1-f53.google.com (mail-qv1-f53.google.com [209.85.219.53])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.22599.1797520524860010022
 for <openembedded-core@lists.openembedded.org>;
 Thu, 17 Dec 2026 07:15:25 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@baylibre.com header.s=google header.b=XrsQK4J5;
 spf=pass (domain: baylibre.com, ip: 209.85.219.53, mailfrom: tgamblin@baylibre.com)
Received: by mail-qv1-f53.google.com with SMTP id 6a1803df08f44-921df7e7f36so9344896d6.3
        for <openembedded-core@lists.openembedded.org>; Thu, 17 Dec 2026 07:15:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797520524; x=1798125324; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=pkrgWfL8IWgFNDePGPvjxZied4FpY3owE/q19yhgrd0=;
        b=XrsQK4J5irMzz/hbz0+Vo5UJ5CvIci0QKbarQS3oOQegBZmgeyjmYkxKlp2krZ/zJ4
         NaQaJ9PQir8IjKDHYWo6ArnEKiuII6Toq0NKar7Cvr/xnIHuTEJQCafW27ta409JYKEn
         u6hyHdNXz2xvqrszLJ9vBC4830RTHX9/c6HZQ/g/vAIX5yBXAl9vQa7qNGX2/FI4etF+
         58xY6wyf9GTP6UV2PcnGzrOXB5T7oVQXMeEO4BsMuJ7Fsq0WIjmYQFc8sgzsqIr4zZgp
         cRBtvgUk6oaFoOBPLKD3RXvBhDZMoPJcIoskmZTpBT+7U2MZOP87j3zpZ7KAKejtLBp9
         z4uQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797520524; x=1798125324;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=pkrgWfL8IWgFNDePGPvjxZied4FpY3owE/q19yhgrd0=;
        b=SxOD8+tHxk2GUUexgO7cZeSP3tYmQPxlXReocgC158gza+gOoXf1h+pbMxjPiLXx2C
         ORnY0Ed0buYTHBS5ENCAX0bi6+oGY+QtlrUFkatYbYTDXg/qzeWiU5tEHYUok3t0ptyt
         ATozlWeMyoHzcp8J+rhIoRXdXhOYSkghMJvVENiAVzRyOzdYpBht5WAENcS/sR3U8q54
         pFnUPLDRYiT5SQLpghdOZkMZHGBa3+qlMEVTY6Acv5ZTs/t6cE6a/0oXExR+p/s4J0CV
         FemIBXqkBXKAJ4f+GfH4JJuK11D/d1eJjZzv+M3VfFI7Gww2VO1g3L83ky5EC8/haNb/
         viZg==
X-Gm-Message-State: AB4q+uF61rL4dz16n37HYZip2w20w0dc7Xid5bDTvwyHA58nyf+coF2+
	GPxLHhpwxBKBht73t2PLmK4D7BVaHIqpXFWCIId+nPvM+bbCH/zUO6Dy01ivSKTCnML8vDohDL5
	azxy7bkQ=
X-Gm-Gg: AZFdTZdsWSzdNdQKX/LGcd6ayE41zyFo4g54RmPexnxKxWE0oMEClHLZ5QCIMgh70X+
	/fjbyhCicGs2M7b7IH6nl8c+fRx0XB9Q7FTzZkeDT0xOeRZCPJupECM8zqvFKaU/ImiB5nPtdEC
	B6V26HnJ4vFkzJ/X13LpR50ijS3rAQ7BXbFHBVpihdEd6CkemyeixW0UZzdzIQ/kWCp/0Ei23om
	jXZn8arOSvi8YqaddYKIPVvgpfOhgnzdFUKSGTPJHdpYuw8UQn7N627chxF20w25SS+8Nx4CQtf
	ooDXcL6m2pZyd6gXtrNhzYLpbIF2tVtwxY7Sill8tISh6R0Uk2kVgiOsPi1mXjyWKdJywb9qXyT
	f2W/Al6mX/Hmsz929VYHl39WCXvN3YICkKX5VnSQTOilEURuxxmJOFJfE7JHik8GJa3QilXOno/
	2KDtHizROOPkIokt3I0r57i8R3AkJbOwp0+IH+LVMq2G/fEda9ZrseLcUgnmJkf1YOVhJ8jZK3I
	REOW9H2p1Y1d/BQNjtcdtVPlM9XYM1CE1Ii9Rudn1qZ4gmX+iEjbQA5Cnoy4NekNXC7KX6cYC5R
	KSO23HKgyMEehZnAmH98UuDMH9PmjVZsI2tLMzje2nAbwCcHdmj9nJSKamrbc3nLyAlggAonP96
	zmUvdFyG7+E9chtY1ERn5VruodnHXznQ=
X-Received: by 2002:a05:6214:3f8c:b0:921:dcec:6561 with SMTP id 6a1803df08f44-924533bf263mr40421756d6.34.1797520523773;
        Thu, 17 Dec 2026 07:15:23 -0800 (PST)
Return-Path: <tgamblin@baylibre.com>
Received: from megalith.oryx-coho.ts.net ([2001:1970:3847:e000:e8bd:ca0f:c232:9f10])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924355bea5bsm45688056d6.4.2026.12.17.07.15.22
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 07:15:23 -0800 (PST)
From: Trevor Gamblin <tgamblin@baylibre.com>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][PATCH] busybox-inittab: don't open missing serial consoles from init
Date: Thu, 17 Dec 2026 10:15:21 -0500
Message-ID: <20261217151521.77063-1-tgamblin@baylibre.com>
X-Mailer: git-send-email 2.56.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 17 Dec 2026 15:15:29 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253211
Content-Type: text/plain; charset="utf-8"

getty is run with ttyrun, which sleeps instead of starting the program
when the terminal device doesn't exist, so that init doesn't keep
respawning it. This doesn't work with busybox init, because the device
is also given in the first field of the inittab entry and busybox init
opens it itself before running ttyrun. This means init retries forever
and constantly reports:

|can't open /dev/hvc0: No such file or directory

For example, qemuriscv64 lists hvc0 in SERIAL_CONSOLES, which only
exists when runqemu adds a virtio console, so booting with nographic
hits this issue. Leave the field empty, so that the command runs on
/dev/console, as sysvinit-inittab does. As with sysvinit-inittab, a
terminal appearing after boot no longer gets a getty.

AI-Generated: Uses Claude Code Opus 5.5
Signed-off-by: Trevor Gamblin <tgamblin@baylibre.com>
---
 meta/recipes-core/busybox/busybox-inittab_1.38.0.bb | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/meta/recipes-core/busybox/busybox-inittab_1.38.0.bb b/meta/recipes-core/busybox/busybox-inittab_1.38.0.bb
index 1b0906b36b..26c201c172 100644
--- a/meta/recipes-core/busybox/busybox-inittab_1.38.0.bb
+++ b/meta/recipes-core/busybox/busybox-inittab_1.38.0.bb
@@ -22,7 +22,11 @@ do_install() {
         speed=$(echo $s | cut -d\; -f 1)
         device=$(echo $s | cut -d\; -f 2)
 
-        echo "$device::respawn:${sbindir}/ttyrun $device ${base_sbindir}/getty -L $speed $device" >> ${D}${sysconfdir}/inittab
+        # Leave the terminal field empty: busybox init opens that terminal
+        # itself before running the command, and fails without running
+        # ttyrun if the device doesn't exist, then retries forever.
+        # getty opens the device on its own.
+        echo "::respawn:${sbindir}/ttyrun $device ${base_sbindir}/getty -L $speed $device" >> ${D}${sysconfdir}/inittab
     done
 
 	if [ "${USE_VT}" = "1" ]; then
-- 
2.56.1

