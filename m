Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.4410.1796933740962498433
 for <openembedded-core@lists.openembedded.org>;
 Thu, 10 Dec 2026 12:15:41 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=ugtQT52c;
 spf=pass (domain: gmail.com, ip: 209.85.128.54, mailfrom: alex.kanavin@gmail.com)
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bc254f61cdso1894185e9.2
        for <openembedded-core@lists.openembedded.org>; Thu, 10 Dec 2026 12:15:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796933739; x=1797538539; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YCxN5d1OdeGBqogI6ewta2bvL3qn+fsPtaS73EOfRyg=;
        b=ugtQT52chCSwaOeXfJOinjyl3b1CjgW/dJD52XRHn1I7unCj0YDqU1qebXBAVp5VLv
         xyb9EQ7Ut1HDaHa+ej7fslX1zrHKEmQbgjL4xEFgU3qyOF8qY3DW+NuEY/kzCWB7MnFJ
         WIU6U92BKSFlbm9UhJVhM7w6ykD5WOXI6/ylEc4Bge2hZ7v5rMWu0YX/ZTgJINB4XceN
         DIjyIdNdZbssyXlOHN9u+sfltIbUtWjhIOiT51rvIG4sok+ozNvfezxRuprwsORtxvGu
         6PPmj/hLnbWKFrPuaPnJdmuiyzBaulP2nvwO06wFf5Hi37Y4P6cnK8d6UZ/bLaBIb3/i
         055Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796933739; x=1797538539;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YCxN5d1OdeGBqogI6ewta2bvL3qn+fsPtaS73EOfRyg=;
        b=qUWlnAVA7yeCY5Abiu/zDGd3aVZi8d/svN6BUyoREph4iAq5SwBlm4U6X9n/FDufi7
         mJ41qJ1yrjN+wTQX+HSX6LyDrQbKquTxEwbjFD0CEN4P/2XZjGr6HsDM2OVvvupj8NdE
         pW7TvZjtQhWKA/+jGDoq2xkuUv2KklvK/+BHVhRpaHCGhFA3eD+EH4Fy1kgdHGLnVJde
         9e8hN1+YLqTIZ//MHdxawizXWmBiOhWRCyt27lspakVkqFD3fbjBTUl5S+YxlE9rI72L
         Te9VQSRa/QBBMluNs5g/CLGnqh65C+TMNPst8KtORSQheTJteNqzWE/eSYjKfTRuY/JF
         niJQ==
X-Gm-Message-State: APuU4Z+s4+ZIR47x5sGlR/hqkdo6piz1T2DP/VahCYmJh1We6XFzKVIg
	/IXNDfeimNKR6AGTAcsLtujQ6CbDMpLWV3Ry5e9czCR0bTK+to3CzAa0QeE9Ew==
X-Gm-Gg: AZFdTZeLcbMNyRYcO8rQFbOxXNSeJkT1OUgMH2O5c5e9m9tREIWZa2FIy78IL8KGwbc
	ZB+v1Z5y9enr7Cwh7gF8Wd7RFkrYxv7aSenvdPRp/qZupmyftJQa4mHzWzEUBfULKZIRKP+gW/A
	iKjCdjVEGQNI46HfSjwuz1DuqyOeAuxlPl9VK2Rru05wHQKidfN6/7svu6G/34YNsFjRNLDrYQe
	J07X0+FaoN+IJQhdpGoKUmHxeHPUFEB7IcnD5PHMQElUwmeL+hYr1PndYrL9Te31qp8TIimWnRM
	ErTfzZrSFzPVZzQnG3Xt0Xh66J8BlTfX22x4URfJ4GGGG8so4Rh4E3nwEM5QWDY2IpRkJhkELBx
	7WY+oe8D3uH2pxZ4a7hvWDkA+/QMNvBnOkg71UmWQwza5Fr4ytF9KWiDkzdSavjrZRzFrOIKAdH
	vxJYGva101yyQV/w9NZIJbDN6+GJUg5cCz/KzSau3od1oFPN8kDFXMBt5XaoQ8HA/rlG7jv+xCb
	G820fUJZGuQh9u/pLOHGike/c1bmCUFy7ETB4Ajtu2fptLaNep4Pv9fFMvq6eBgcpnrMDo4xpBp
	Uwy6dW+Sjz7fefqr9TXdjQZYTDKi68JsdQXU73rZVYQPoRbMOfyf2z0rx0M47vkq0A==
X-Received: by 2002:a05:600c:c104:b0:4a1:e672:5721 with SMTP id 5b1f17b1804b1-4bc27a583f6mr8371785e9.13.1796933739564;
        Thu, 10 Dec 2026 12:15:39 -0800 (PST)
Return-Path: <alex.kanavin@gmail.com>
Received: from Zen2.lab.linutronix.de. (drugstore.linutronix.de. [80.153.143.164])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc27d31477sm8408145e9.1.2026.12.10.12.15.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 12:15:39 -0800 (PST)
From: Alexander Kanavin <alex.kanavin@gmail.com>
To: openembedded-core@lists.openembedded.org
Cc: Alexander Kanavin <alex@linutronix.de>
Subject: [PATCH 23/25] python3-vcs-versioning: upgrade 2.5.0 -> 2.6.0
Date: Thu, 10 Dec 2026 21:15:13 +0100
Message-ID: <20261210201515.809939-23-alex.kanavin@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261210201515.809939-1-alex.kanavin@gmail.com>
References: <20261210201515.809939-1-alex.kanavin@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 10 Dec 2026 20:15:46 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252581
Content-Type: text/plain; charset="utf-8"

From: Alexander Kanavin <alex@linutronix.de>

- Add the `towncrier-fragments-zerover` version scheme: like `towncrier-
  fragments`, but while the last tag is `0.x`, `breaking` and `removal`
  fragments bump the minor version and only a `major` fragment proposes `1.0.0`.
  ([#1556]( ))

Signed-off-by: Alexander Kanavin <alex@linutronix.de>
---
 ...-vcs-versioning_2.5.0.bb => python3-vcs-versioning_2.6.0.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta/recipes-devtools/python/{python3-vcs-versioning_2.5.0.bb => python3-vcs-versioning_2.6.0.bb} (91%)

diff --git a/meta/recipes-devtools/python/python3-vcs-versioning_2.5.0.bb b/meta/recipes-devtools/python/python3-vcs-versioning_2.6.0.bb
similarity index 91%
rename from meta/recipes-devtools/python/python3-vcs-versioning_2.5.0.bb
rename to meta/recipes-devtools/python/python3-vcs-versioning_2.6.0.bb
index a55597dbe42..d21498ca5ff 100644
--- a/meta/recipes-devtools/python/python3-vcs-versioning_2.5.0.bb
+++ b/meta/recipes-devtools/python/python3-vcs-versioning_2.6.0.bb
@@ -5,7 +5,7 @@ library that can be used independently of setuptools."
 LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://LICENSE.txt;md5=c9b06ad2ebd7e2e82d34b3caf353e7d5"
 
-SRC_URI[sha256sum] = "956a796e31f80fe714d219d6d1df15a6bf247d10f6d851bf4b98279d0a42da55"
+SRC_URI[sha256sum] = "22e9159288e2d8bca2fa6f6c31c34c9c66aec157f60e9e526f5d160d2516d60f"
 
 SRC_URI += "\
     file://run-ptest \
-- 
2.47.3

