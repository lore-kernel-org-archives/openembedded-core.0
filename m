Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.2491.1798747748304925078
 for <openembedded-core@lists.openembedded.org>;
 Thu, 31 Dec 2026 12:09:08 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=mdy1qAiq;
 spf=pass (domain: gmail.com, ip: 74.125.82.43, mailfrom: otavio.salvador@gmail.com)
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-1b546061d58so4149916c88.1
        for <openembedded-core@lists.openembedded.org>; Thu, 31 Dec 2026 12:09:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798747748; x=1799352548; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:sender:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=n18hFbUfZjCg+InHhCFbuHskpvDb8cfttdk4cSgd7zI=;
        b=mdy1qAiqJO9rkS9tWf4M/D+uH7asFOkKfVXCk8SFWhBKpA8b8MOo30Ha/eAFPoJu3g
         IYWZayhOXe5mtIXwBz+qSe8KIokklX1D74wX31d0lWbSqxHFQTsX4N34dpR2EbEIvXWs
         zPI5EYuHxxcx6aUbyk9tPWfhkT39qWtrkZjg0sBx4s6s3eI5tmTFCFoJE3eng6YRiDJm
         xCFEF8FYVDW3cnOSCSCwM16tV9wJ9cqEdg6f5wb7KM+SuzZLHzoKmRB7k7TtaF0vk8FS
         ktExnEm4ZJbZQDfS50GYgtVb3/YDkXwFPitqzoT/rTfXJj9n2VFvQFLTxYMlySliaqt6
         u4CQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798747748; x=1799352548;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=n18hFbUfZjCg+InHhCFbuHskpvDb8cfttdk4cSgd7zI=;
        b=cpmfONjonqJNbycegqOr/OMofilt8gOaX216kVT1vnoW6AEHCZLDkCm5cFo2kp2NZY
         e3FihXxVye+eRN4TpqGnML6Z34pXgaXypUkk5/dgDUCGLO1mX4b/PnFJM6m2+4XATVlU
         CzVymYCQOxh4RjOBNEQS9k9Kpcw1RhBRptrXMnDm0X8jT5dInmASDVnfpPJSlOzw2pHr
         FhBeL51YfpJjVkVHHlxMsOWsPTc7My8y6E/oIjN5pedvWVLFqIe1kMzjSvkFNpHgeTUn
         7RBgtdv1v6yBkbjwrVV1uC1eUDkkyR3z0QYq7srucbXuLS1ssEUe3OgXnEYTC52+6eJ7
         gcdw==
X-Gm-Message-State: AB4q+uFJPlHuKvDgjKUTQ2EwjjJ060Hy2S9SUceD5bDftNxaG22qkdF/
	ZPiJ60v01+6RxjtIzcOll+92ks+SkBDuGO9FEgHgfsVZtjAkmt1zCMR1veS2YbRD
X-Gm-Gg: AZFdTZfgxsjRdL8s3/TrAW9xlwH2RJN4unTndmx214okzFIcsGJFemBUB/ru+g4mSSU
	bqn6mzHgaCEwzIpGZk4lVT4obKn6GXJsF0A5ng4R7sMMMOf6KkSzJlifnmbIemTbbM1j0ew8j3t
	yHGqbzpSMliK6mS6AOmkZZdBcs2mha69fFmbtPHWmG9bM/kwAFug8n14fVWUw8Byxz7mFQPPbim
	qA07dYjI+XSR8GVLjHH357Rdx1VLwnYueIE6xD7LxPJsXWXot+W+3EhD1velHFrYPTd8tRsmnYW
	nxRufhKWDAZz9Z31UogooLe4Bd3l0mSgKxBJdksOTp3w31ggKTKGiX2woymBVmyJknkn5dqXSoz
	ygC5KHO/CL8ImXrBIWyk5DihymCUSndcwePWULV+QU2ssCLfP1tplteagEAJDFNTxAmYAd71m9h
	HzI5Fa7MdY41I2eYM/kAzaRXS2EWOKpG7a+KJ7qBoRrTSsGKs3DJJy16A7sAn5s4gGroPR29CFD
	nyyxusIIXRWLlPYs6pJxdjFb5Iw+zDpYvtHgmJYLyuCN07ecOocTly+BbeFLo2iN7QOM1XIPH7v
	TXPP4aG2ugNUn72IYkj6EzcwWQitLiXE5ULuxFDH8sgYPkPgssqqJjxJm3VHJatxgZJ8kDUVBEE
	AMBGlipBesaIEzxm3I7PG1P2e5F9mJFmwR4Kfj8YNl/hEC5eKmJIaomF0bJVv0fuNxPw5+Zqm90
	Kx4Q9nZ/26wQVi1znUtSd3CmJrj0hEM1nOdeyrbgoswoOIvsfNnbpn3H3qEfbkcdaAGfWQ657Ai
	2lbvFX7vgazTN8CZIShoR1X4I2r6ll5R2EI2QAp
X-Received: by 2002:a05:7022:b158:20b0:1bc:4eba:e2a6 with SMTP id a92af1059eb24-1c9b89493a1mr28167203c88.25.1798747747680;
        Thu, 31 Dec 2026 12:09:07 -0800 (PST)
Return-Path: <otavio.salvador@gmail.com>
Received: from localhost (200-163-147-15.user3p.v-tal.net.br. [200.163.147.15])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15e18c351sm106215174c88.3.2026.12.31.12.09.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 12:09:07 -0800 (PST)
Sender: Otavio Salvador <otavio.salvador@gmail.com>
From: Otavio Salvador <otavio.salvador@ossystems.tech>
X-Google-Original-From: Otavio Salvador <otavio@ossystems.tech>
To: openembedded-core@lists.openembedded.org
Cc: Luciano Dittgen <luciano.dittgen@ossystems.com.br>,
	Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>,
	Richard Purdie <richard.purdie@linuxfoundation.org>,
	Otavio Salvador <otavio@ossystems.tech>
Subject: [blacksail][PATCH 2/4] blueprint-compiler: Skip on target when GI data is not available
Date: Thu, 31 Dec 2026 17:08:56 -0300
Message-ID: <20261231200858.2854040-3-otavio@ossystems.tech>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261231200858.2854040-1-otavio@ossystems.tech>
References: <20261231200858.2854040-1-otavio@ossystems.tech>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 31 Dec 2026 20:09:10 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253891
Content-Type: text/plain; charset="utf-8"

From: Luciano Dittgen <luciano.dittgen@ossystems.com.br>

The compiler needs python3-pygobject, which skips itself on target unless
GI_DATA_ENABLED, which also needs qemu-usermode in MACHINE_FEATURES, so on
e5500/e6500 machines world has no provider for it. Skip on the same
condition; blueprint-compiler-native is unaffected. Checked with
bitbake -S none world for p5040ds, t4240rdb and t2080rdb-64b.

Signed-off-by: Luciano Dittgen <luciano.dittgen@ossystems.com.br>
Signed-off-by: Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
(cherry picked from commit 3400665cca4a52400676d761f4a662ac6f656eb7)
Signed-off-by: Otavio Salvador <otavio@ossystems.tech>
---
 .../blueprint-compiler/blueprint-compiler_0.20.4.bb      | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/meta/recipes-gnome/blueprint-compiler/blueprint-compiler_0.20.4.bb b/meta/recipes-gnome/blueprint-compiler/blueprint-compiler_0.20.4.bb
index 5bd3a5439c..199a9b0f55 100644
--- a/meta/recipes-gnome/blueprint-compiler/blueprint-compiler_0.20.4.bb
+++ b/meta/recipes-gnome/blueprint-compiler/blueprint-compiler_0.20.4.bb
@@ -6,7 +6,14 @@ LIC_FILES_CHKSUM = "file://COPYING;md5=3000208d539ec061b899bce1d9ce9404"
 SRC_URI = "git://gitlab.gnome.org/GNOME/blueprint-compiler;protocol=https;branch=blueprint-0-20;tag=v${PV}"
 SRCREV = "31b62c24a72c1670d2d93dcdf2d130f1ae12778e"
 
-inherit meson pkgconfig python3-dir
+inherit meson pkgconfig python3-dir gobject-introspection-data
+
+# The compiler needs python3-pygobject on target, which is skipped without
+# GI data (which also depends on qemu-usermode), so skip along with it.
+python() {
+    if d.getVar('CLASSOVERRIDE') == "class-target" and not bb.utils.to_boolean(d.getVar("GI_DATA_ENABLED")):
+        raise bb.parse.SkipRecipe("GI not available")
+}
 
 PACKAGES += "${PN}-python"
 
-- 
2.54.0

