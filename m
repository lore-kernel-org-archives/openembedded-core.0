Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.4399.1796933729364393580
 for <openembedded-core@lists.openembedded.org>;
 Thu, 10 Dec 2026 12:15:29 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=wEiZLhf1;
 spf=pass (domain: gmail.com, ip: 209.85.128.45, mailfrom: alex.kanavin@gmail.com)
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bc287e4799so577775e9.3
        for <openembedded-core@lists.openembedded.org>; Thu, 10 Dec 2026 12:15:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796933728; x=1797538528; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tbynQ1h6WQYKCSXBWmd5AIdMdAxIEmy96+2hmU3//xU=;
        b=wEiZLhf19bzJT+rZEfHzv62QFFXbrsqGeJeW+pNYWA9SsZmN2TMxjXgu8UICY5MI1v
         1dilgcWXGTtx1gJNGxpK/FZndXABr/jTVoDv9E9iJQrMSWCSQl0ioiKkjsHQswKyPTvU
         9WvV/+RbHOC/FQ/xy+YFAYaN/1tbCNhJvDeMD2KdXUEXsuTCh2C5C4X4EMxXVzJ6ycUy
         jvk0LxsplnAPZo8SMS77DFQJ2yuLnEzQSCt8LgyUX4fM2bjUVZmpDrl2CkZHRmATVFNN
         QNo6LpOumvX1HoYh8110hVtWFnp2a7hjf0LdAkOei7outoSIacfsRxxDkP6S/waA6QKh
         iUjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796933728; x=1797538528;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=tbynQ1h6WQYKCSXBWmd5AIdMdAxIEmy96+2hmU3//xU=;
        b=BzOUIafUC7vuOVW/qyNjYDXCc2//le9AkLhW6a5qOfTrYLNKsq0xfL3cIgZxpNl8U/
         HqzgpfPXGi4EMlDbWwKWTr5dIKxMydIdbXLbgvQKU2joic1Qp/PshYID066orDZ2OtQS
         NN2/CyD/zbmFCjmV0sMipx8t3Q22uCSA26clq2GOL8RhCp+unTDIalf7klZmjUAX9Bb6
         yHstGgSBp2JlYebuStiwoaDHrLH1j2WKDBVpRfmlnfeUvvs5ora10y+rknCgq5ZsghZk
         arw9NQpzt6pja7053gQwj9H6tG6IWxsB44Qr7Jeq+W+WolfLsVfoV9BdBdw7y2cypoqw
         xLBQ==
X-Gm-Message-State: APuU4Z8Kenk7ggLSxOsQT4iN4C78UoMJZgdFDGLr6Ou3c7LF9d93EsTR
	Cxhk9rhA+cFmWrzDYDR3bQpzHpvMy4yud5Afj5WHCVR7iZAbclPAWaLWeoz62A==
X-Gm-Gg: AZFdTZc9dH/wWmyFuH2qvlBZD4QZSc82VCuJFpMi5y0mPsXNWogJPbKyWfsvxJ9iN0w
	7U0bYXRxMECRHm3RgtwePYXQJl1ZC6Gbmweolh59iq87exD8RzR/RdyyzCLXV6+RAunUALRuo7o
	JxnZZxcSASaMYSbVf6hGlxJ5wmU1TxT4IQ/oum76YOKzVLGT/1xED7HX2lWggaHkgEvYrj9I9No
	Xv/nofkHNtXqhn9Jwkx8GUoZ4QGq9AHZlzfUTIkrfrQYw9ciqO3LMdOlW1WGIBUgL6osYjlZr2G
	xZ9Iq642iNJJha5R2V5sCEc0+SFjfAflZsyo/I04lRPBXiAkH1RBb+8gQ7UGxO6mXrStnVtrY/D
	HSPjdzOvkilGb6LjLenNb8kzH1ZqIhEwIhX/7XMSfxYPI2VoqAo3ZcJC4j60vcfAOuM7fEeQanG
	knwNAfzI20YcSaHZHHYi3tXjBX6YpaPljAQCqoJHeNlu/Bi7y5+i+eimGvtpFcmip5tnN++VS8U
	0BHVMcJ1Legv/OqCn7kboS+sDl2StshfKZ9VlQycjmi7B02WU/in+vFAzAzoyTi9KzQuc5zL4S6
	0giJ85Yth05ZULx9WSn1x3mFmhnxXvEQU9ZTce4vphTO15JuPGAhYr85JIlpNfG7yw==
X-Received: by 2002:a05:600c:6995:b0:4bb:d46d:a400 with SMTP id 5b1f17b1804b1-4bc27a47310mr8402895e9.25.1796933727890;
        Thu, 10 Dec 2026 12:15:27 -0800 (PST)
Return-Path: <alex.kanavin@gmail.com>
Received: from Zen2.lab.linutronix.de. (drugstore.linutronix.de. [80.153.143.164])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc27d31477sm8408145e9.1.2026.12.10.12.15.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 12:15:27 -0800 (PST)
From: Alexander Kanavin <alex.kanavin@gmail.com>
To: openembedded-core@lists.openembedded.org
Cc: Alexander Kanavin <alex@linutronix.de>
Subject: [PATCH 11/25] python3-jsonpointer: upgrade 3.8 -> 3.12
Date: Thu, 10 Dec 2026 21:15:01 +0100
Message-ID: <20261210201515.809939-11-alex.kanavin@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261210201515.809939-1-alex.kanavin@gmail.com>
References: <20261210201515.809939-1-alex.kanavin@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 10 Dec 2026 20:15:34 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252569
Content-Type: text/plain; charset="utf-8"

From: Alexander Kanavin <alex@linutronix.de>

Signed-off-by: Alexander Kanavin <alex@linutronix.de>
---
 ...python3-jsonpointer_3.8.bb => python3-jsonpointer_3.12.bb} | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)
 rename meta/recipes-devtools/python/{python3-jsonpointer_3.8.bb => python3-jsonpointer_3.12.bb} (83%)

diff --git a/meta/recipes-devtools/python/python3-jsonpointer_3.8.bb b/meta/recipes-devtools/python/python3-jsonpointer_3.12.bb
similarity index 83%
rename from meta/recipes-devtools/python/python3-jsonpointer_3.8.bb
rename to meta/recipes-devtools/python/python3-jsonpointer_3.12.bb
index b9fdf6347e3..9731ddb5570 100644
--- a/meta/recipes-devtools/python/python3-jsonpointer_3.8.bb
+++ b/meta/recipes-devtools/python/python3-jsonpointer_3.12.bb
@@ -3,9 +3,9 @@ HOMEPAGE = "https://github.com/stefankoegl/python-json-pointer"
 LICENSE = "BSD-3-Clause"
 LIC_FILES_CHKSUM = "file://LICENSE.txt;md5=32b15c843b7a329130f4e266a281ebb3"
 
-inherit pypi ptest setuptools3
+inherit pypi ptest python_setuptools_build_meta
 
-SRC_URI[sha256sum] = "a627a255641390bfb4d51d4cfbb90648078ae855b45804ef7e19ea13a4cca355"
+SRC_URI[sha256sum] = "7a3dcc11b64053eaa9c549e85e413f8d40a075215f793a331bed9182a14251ae"
 
 SRC_URI += " \
 	file://run-ptest \
-- 
2.47.3

