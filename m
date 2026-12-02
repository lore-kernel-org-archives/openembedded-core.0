Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.1571.1796235373921244019
 for <openembedded-core@lists.openembedded.org>;
 Wed, 02 Dec 2026 10:16:14 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=wtp/4q5K;
 spf=pass (domain: gmail.com, ip: 209.85.128.43, mailfrom: martin.jansa@gmail.com)
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so123846375e9.1
        for <openembedded-core@lists.openembedded.org>; Wed, 02 Dec 2026 10:16:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796235372; x=1796840172; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=58yQGTDSPm5VfLmkluq/wG4xYLOrX+pjQNeygawhJTo=;
        b=wtp/4q5Ko2hETQ/5Rov/1GY6ezafDiSb9RjLbszLq0XSeA5pDRS8fmyDc6mwn9noNm
         /moNmamR7DQFoepSPy4+IYNmDXnlxQ9X3MwkrmsrWpIZO/vghlQI9M72VdAv4+Hsa9cv
         wG2mxdBd/tW8XwMdz7POnYQ6KYlidR6XgR8aUOsvVnDOU6+uzY2Z/bZKDjayYrYdjkMu
         bfpxkUBIPkVfDG32ior+pTPt+4mJZfMNPMCF9PhE1gs6OGlXRvz/FQfAX2YafiYxH1aA
         tConCdmQyP13iPG61+CG9sPTX19g22SOv9KHhGObHPCKOv8ZojOiOQt5sYJAxDRjPWgf
         dP1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796235372; x=1796840172;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=58yQGTDSPm5VfLmkluq/wG4xYLOrX+pjQNeygawhJTo=;
        b=dmjpP+Lhe51HM3qz50U1yNN2EYOlc8rIjOb/Z9QiPB1dzU981gM3JoyIOvdVnwaYEU
         BlzN2UEGohxmVARxl3NRZJMBdZmZs7Noth0yfJErLWqLDF2ce6HlBEN9mzlbiRxiWkhA
         jCHi1Ku5LY+VfUVZdcKARbLU25rD348RKnaye0+6Jvg3Vvnj/b5R4VDv1sUYM+adJ9BK
         zBI6gLqrZcjHYjR3kMzeYpIFf/IbLw6PxQoHGZelSU9YhRCmQTQirz9j37PbBz4MePvM
         Mj14N4OA4x+D+3D1kk4IfD+bnzBe+VErOEWNw9es6Rgq5gmVP/wXleCbhpSZbELJD/4V
         wZow==
X-Gm-Message-State: APuU4Z+SYIFezs1hpSbk4vxrrMsR14H4e/YHUe6w0SPVxJy4ZYL5TL6U
	8ZjdSVUDBtL7PxSemMDsRmAtnbfBtFLg5xVWm8Uv8N6sOOML9Lq5BR2ErYtF6XmJ
X-Gm-Gg: AZFdTZeTpzWxm0HUxu7i5IN/fvWlKocVsxqOB75CqGKvKE5XfrOikQ84kf8j632z/R0
	uv44MHQ1At64QhzUo6DrKiGP5p64tsUjd6PetNx7pL2DPLYZzM12SR0WyYVNhseg3ydSy2DIvFN
	2IV5J1DkvgALHXfO9z2nPPHugjMNa5/dxYgT4bzqs690t2nt4Q4SGF8gESq8P0WO41gimC5KuW0
	MxsbQr7AUIshPCvN4nClD1uRUKDblibUkM9ocdylM9ZMEh7CQC2rfUASZxQzLkud4p09NQ7vHkG
	OtbUDbVdL2SppTcCBHcuPJXhkEwvFUjTFhtIRyHhfr6SZHGl4DZbS1wc4UWqbiyDWK229/wwuTR
	iibgy6U4uP5z5/+1IusQTD+D/gElSWUBoZNUdDpj9Vb4TR5e12LZo9naYPOsSsSngPNdM4TXll5
	+3e5z6/7/BxVB/rJChMK8M31jufUZ+22i7TevrPrW5/oq3894iYm0zK9ptuOILFYjU06IZ8L2dq
	n+GHp8e9TQsUqGcAXVxRYtaaW5XLtdMivotJTEotFgt9XxjuZLW9a9bPr5//ppf2VLWsf7TTK0y
	Ids0IaN8fCp1Lmsq1Df7M2+pkXCerjCSSOUvGiS4oDPem7He901TNzQVsXcwLZl+PyKjVgpunbl
	MI0p+1B4Y6/Fq3HU5aRW/YxCzwSd2BAo=
X-Received: by 2002:a05:600c:45d4:b0:4bb:5df4:685b with SMTP id 5b1f17b1804b1-4bb88926da4mr830728165e9.23.1796235372256;
        Wed, 02 Dec 2026 10:16:12 -0800 (PST)
Return-Path: <martin.jansa@gmail.com>
Received: from localhost ([109.238.212.54])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00dafdfsm4693825e9.12.2026.12.02.10.16.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 10:16:11 -0800 (PST)
From: martin.jansa@gmail.com
To: openembedded-core@lists.openembedded.org
Cc: Richard Purdie <richard.purdie@linuxfoundation.org>
Subject: [scarthgap][PATCH 2/2] oeqa/selftest/sstatetests: Work around the removal of i686 uninative
Date: Wed,  2 Dec 2026 19:16:02 +0100
Message-ID: <20261202181602.3345296-2-martin.jansa@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202181602.3345296-1-martin.jansa@gmail.com>
References: <20261202181602.3345296-1-martin.jansa@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 02 Dec 2026 18:16:24 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251852
Content-Type: text/plain; charset="utf-8"

From: Richard Purdie <richard.purdie@linuxfoundation.org>

Uninative 5.2 is the first version with no i686 support. The tests comparing different
kinds of sstate are still useful and we really want uninative in those tests too, so
work around the issue by having i686 refer to the last release for the test.

Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
---
 meta/lib/oeqa/selftest/cases/sstatetests.py | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/meta/lib/oeqa/selftest/cases/sstatetests.py b/meta/lib/oeqa/selftest/cases/sstatetests.py
index 02fd45fe0d9..5da8caf1c39 100644
--- a/meta/lib/oeqa/selftest/cases/sstatetests.py
+++ b/meta/lib/oeqa/selftest/cases/sstatetests.py
@@ -375,6 +375,9 @@ TMPDIR = "${TOPDIR}/tmp-sstatesamehash2"
 BUILD_ARCH = "i686"
 BUILD_OS = "linux"
 SDKMACHINE = "%s"
+# We dropped i686 build host support but the test is still useful, work around it
+UNINATIVE_VERSION:forcevariable = "5.1"
+UNINATIVE_CHECKSUM[i686] = "761502cc9aef4d54d0c6fe9418beb9fdd2c6220da6f2b04128c89f47902ab9ae"
 PACKAGE_CLASSES = "package_rpm package_ipk package_deb"
 BB_SIGNATURE_HANDLER = "OEBasicHash"
 """ % sdkmachine)
