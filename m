Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.1526.1797378000890206229
 for <openembedded-core@lists.openembedded.org>;
 Tue, 15 Dec 2026 15:40:01 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=XrVmToGg;
 spf=pass (domain: smile.fr, ip: 209.85.221.47, mailfrom: yoann.congal@smile.fr)
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-490d59c3f0aso740221f8f.1
        for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 15:40:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1797377999; x=1797982799; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=62RVsFetkq2oNvfdH2tP2khasdrz1FslnxYPCZgP19Y=;
        b=XrVmToGg7xgcQCKzF88sPJArHLeDkbQr2Csskcf89/ry5eoMAGhNaIY48zAEK3TfPY
         YzQrZVDJH+y3u5az7z7zssZTD7i4Hp+MRL9mrsK6FOA3aJkc6BIW2OJQABuVIHBxAddc
         efrR6v3wQUbhEBVCeaxNuiSp+wRFvnWe0HFKIkl5nRx5duIAdCIk217qMZbarB+zTaYg
         xKcbh9GbH1agqPSEETCOLX5QCV10onGcJ2O5P0plLMd7c/Ql6XCcy7yuQQuxmSUV9hq0
         zBdcILrVvhL1NuLGUKVY97hBICEnzgu6dyaLspdOaWmGAtZ1RcdrXfwnd420dmYR/Soc
         H2+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797377999; x=1797982799;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=62RVsFetkq2oNvfdH2tP2khasdrz1FslnxYPCZgP19Y=;
        b=p3YRv+uNmJlJKBvu/Xje9HQmM452cyb5EHGkrY417oOE82AMJf1MUJbPHPqQc+cvRb
         O0DV/ddcDalmqZfkWsf4jp0KUYRIqtdXzdj3hL6ZVD+sffdbJizB9mqBelkBQuH2LnPX
         b1535AqLXk5dKSrdQzBtK1P+kCPiBNu/GrH8+BaMkAIOlF0zYoQQ5DQtkiREywv68dQV
         hyFNDk+jq9/nvJfBcvVro5RiKxHeL8A4DOVmjnxbCQMCI4v1dK3nHmBLagZKZZlPN89A
         SK75m2Zhh9QkS/mxGLFBMHmlRUJk3tl63fqHQ+mFYei6lANenMc//oz063QfdUfT7PA+
         7v/Q==
X-Gm-Message-State: AB4q+uGayn53PZgwRek8yPOB1Te059RgiLjIB8o6qc5jUiH+kdR+YR/W
	ZMwlq60fucjfag8wEtwrRpsF3Shsksf4Llpkbjs48cTT2Jl9dDAWjN83St7cgup97JdVc8kQlIB
	djBmzvdc=
X-Gm-Gg: AZFdTZdPV8VQFoUEXAtP4nxIbU7Jf6V+u1AJxZOuLpADL6czlTj9hVnV8VulT+jy3lI
	1XUJwED3HZYk6yu3gLaXwnbLuxZ98aAkON9x4wBjdM7m1QK86wBeH+owE3uWWMgVfB5ZzrJAU+o
	CEhyw1/ajMTYvi/l6ySZYO+d2TJ88ErZhs4hjYlzdORkC/hPnk5Rg4pdAxw2mLgz9LpeygSltSe
	E2kK8wVn652wcpGKm8cGi7YYFMcvlicjkSzmlT+pzn4WX1BMK561/F9iHwV/Xtm5ULQt9vFfWVX
	5XRA86ZwyHqwej/TusrCDN7OZM1ddBfrQ/uRGcbK8VNq/rqFA5GGH552ygCwQnzxA99bXD5AS22
	05Un9Amj9ski0W7Mqn6tqy1JBAcA0W5TNYyWTlLLM1TWK7d53xb/WZLc8AMCOpy5ez7Gf4Hm/v7
	Ac9SxyTOlOR8gmFBX/K20KM+YKIvmCaH1dng5zKVoo08Z6ZH03pjmwb10rHid1gl3TqAG0Npf85
	QFPZqilOIMY3ghyToL4SbgbdV6SNt1Fc8rVuQw+Urn0GnRHpKCJY+GOaFWJesThVqr8uPrkGHP1
	TRXL0s30z3aehRTtG+lg2+OByFHT0IaV/kum388Avv7DKYgYPZ7DfjMsxi1LYu7xIP7xfDfMxe9
	txRoZdM8LkKsAp1b9qSeCb08YKCb86OVa0Ma7SybDFdde3nsWaw==
X-Received: by 2002:a05:6000:184b:b0:488:7787:469d with SMTP id ffacd0b85a97d-4ea5c13c651mr1741213f8f.25.1797377999439;
        Tue, 15 Dec 2026 15:39:59 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from FRSMI25-LASER.home (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5ccbf3b0sm1571071f8f.58.2026.12.15.15.39.59
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:39:59 -0800 (PST)
From: Yoann Congal <yoann.congal@smile.fr>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][wrynose 44/78] insane: fix unimplemented-ptest error handling
Date: Wed, 16 Dec 2026 00:38:39 +0100
Message-ID: <3a8e420baac114d045372ac63c87770fa664a4df.1797373627.git.yoann.congal@smile.fr>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1797373627.git.yoann.congal@smile.fr>
References: <cover.1797373627.git.yoann.congal@smile.fr>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 23:40:05 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253000
Content-Type: text/plain; charset="utf-8"

From: Maxin John <maxin.john@gehealthcare.com>

Avoid TypeError when the unimplemented-ptest check encounters
a FileNotFoundError.

Signed-off-by: Maxin John <maxin.john@gehealthcare.com>
Signed-off-by: Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
(cherry picked from commit b62d5e681741394ad90501a83a1c66b0e3ab7ce3)
Signed-off-by: Karsten Meinecke <kmeinecke@triplebit-solutions.de>
Signed-off-by: Yoann Congal <yoann.congal@smile.fr>
---
 meta/classes-global/insane.bbclass | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/meta/classes-global/insane.bbclass b/meta/classes-global/insane.bbclass
index feddfe03359..8626d781b9e 100644
--- a/meta/classes-global/insane.bbclass
+++ b/meta/classes-global/insane.bbclass
@@ -1300,7 +1300,7 @@ python do_qa_patch() {
         except FileNotFoundError:
             # pathlib.Path.glob() might throw this when file/directory
             # disappear while scanning.
-            bb.note("unimplemented-ptest: FileNotFoundError exception while scanning (disappearing file while scanning?). Check was ignored." % d.getVar('PN'))
+            bb.note("Recipe %s QA: unimplemented-ptest: FileNotFoundError exception while scanning (disappearing file while scanning?). Check was ignored." % d.getVar('PN'))
             pass
         return False
 
