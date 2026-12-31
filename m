Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.2523.1798747735402304575
 for <openembedded-core@lists.openembedded.org>;
 Thu, 31 Dec 2026 12:08:55 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=lp9yjnf+;
 spf=pass (domain: gmail.com, ip: 74.125.82.180, mailfrom: otavio.salvador@gmail.com)
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38d03109f4cso1243991eec.0
        for <openembedded-core@lists.openembedded.org>; Thu, 31 Dec 2026 12:08:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798747735; x=1799352535; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:sender:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=y8o7d19PoEuOCdukSLYGjUtVnP8PWgZGiapzfu1YaiU=;
        b=lp9yjnf+rZlkITMLj6/GjgY5AoQhOhwagEVhrfXBP0QmI0MWlmKmXOydMl9LR9RDQz
         yzMnQSjR/NVOs9oUAkB+aUXD+RpoLxamP4ESlFmIZI16X+/hhD19c1Q3YVgSVxZOGK9l
         7sms5rINuNYiDSOOwCOhM6X/mTXlNj9c9L1ODPIkHwj+/5bB7sYeUnJ1EBkx936J0+qO
         gw51mqz791daI/eilCGCu5aQZdWmlmULRdyITh01kYnhPdkAzHv5tnfrSw/g0i6Vqc3d
         dj7Ok/Lzb6XF8e8FoML8gu1Rrae21dk8iv1R0lA8yJUVGHjcW4lkutEX4MBDW1j5JoyN
         djxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798747735; x=1799352535;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=y8o7d19PoEuOCdukSLYGjUtVnP8PWgZGiapzfu1YaiU=;
        b=x8KDLlG6FYggcO1sj4FoyBo7dNW3cREZgNBnVjp8VKkEWyJRPAHMU9oA9ef4AeJhhW
         k9Yldtx3m4ERffDL14AR7yV+rkgRHHtdHl52bAEbI8Q5eLip8SayDJcv2/m6xSxuJHmO
         8c9/JB8+UtJLlIjAbNRoz2gqOQaWthvJCVAKiq0abbaQUKd0qGyFp52Cwa2qKievXXhS
         nC1XSDWwK0Vqwr+wx7gbYM/yIrCDcQ8uHCG8+lju/mM2XgJjh0Xxdu51ILFnVSK8rwbz
         Vw/Q3jHavmkB7hR4mcCL9V+4rUpOP6c3rfPGAAymdvenHa1tP3+PK9pCZI7hpPi+mbkO
         0FKQ==
X-Gm-Message-State: AB4q+uFgJRNtXsd/HPCJ+/NCFdZ51Fc56RrygAU4i36ba/1COjCWqQNW
	pkDdwB9dr+IA1IMglPPGrYOBK4NBKmYKaUa8roWC8dubeHxxdKvKUU/cOeq8Kxz/
X-Gm-Gg: AZFdTZcdsKGqn6rWSGFgKLRBo9mvr5ZNQ4v56slmONRfLKWXwWv0UsoH9pTjlW1Fpk1
	kmwKtinjffzqOgT1iRwelTH9FeRJjYttwrxXtGZReJLsR7E7S6RFlrxKsPns7J2OONmAJmd3N8o
	gBg9h+nAf9zMOHeSlTSY4wlGM0///+/rtJLON2zZqu7wnI3XshqABSSxqIcoUcy7zabYzApNr0r
	hh5VyF6zWBYmCUNqa9GjAzXFAMF+Enz2aG5FaArkftC4fS0surYkRKdkfHD25KTSl9YWOGER0CK
	1BqZJgnVGgdll9SR02afxG9krwi1fZVoJJY7h06lR9WYY0f8M3gZsTpKsyJ1Kjsqmi88epObx3Y
	vSeAyQBl+Xib4QAl0kUmUMt6tZFLUttAA3D0Sz2NZFLOIXPyXB6lyUohVDyF3B45TfAoA9ydblp
	QsULy85t16i4wCNtJdkox6OiQFNLmZFn/KhGXL1AVTWAosEjYtjOiM6e2FssVj4akF98kNf7nqL
	dCcOLL8lGH64bDe5gueHwSfMgHYrHkgFc7i0uAYKvhr3u8+7cPB7YBuuXRuqZFnfLefw7icZt3T
	7ORMVyhTpax3ZpQN3ORBriLhRlLtmmzV3A3vzYVC9t4bFWsQ1Z1A1ZJcFFaW9Qgqx8DZ5d2EnIr
	3W0QZFdH1t6uI/l/LPOfFYIarkIuOozHdAlR81SoV9SDu6zJJKYSgHB4l7X0uzNETxpRgd2J+0v
	Obkc2BV0zu120Grp1r3/mWktHoYgluM4XAmtuCWDW4HpJLhxY2lus7cECQAbcICAgDI5LKXl3py
	Hd9cJbGmBYfogyF1Xo=
X-Received: by 2002:a05:7300:80d6:b0:386:8d2:929b with SMTP id 5a478bee46e88-38b1fc8a879mr41389583eec.23.1798747734676;
        Thu, 31 Dec 2026 12:08:54 -0800 (PST)
Return-Path: <otavio.salvador@gmail.com>
Received: from localhost (200-163-147-15.user3p.v-tal.net.br. [200.163.147.15])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb472absm122204443c88.8.2026.12.31.12.08.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 12:08:53 -0800 (PST)
Sender: Otavio Salvador <otavio.salvador@gmail.com>
From: Otavio Salvador <otavio.salvador@ossystems.tech>
X-Google-Original-From: Otavio Salvador <otavio@ossystems.tech>
To: openembedded-core@lists.openembedded.org
Cc: Luciano Dittgen <luciano.dittgen@ossystems.com.br>,
	Richard Purdie <richard.purdie@linuxfoundation.org>,
	Otavio Salvador <otavio@ossystems.tech>
Subject: [wrynose][PATCH 3/4] packagegroup-core-tools-testapps: Drop Go tools on powerpc64
Date: Thu, 31 Dec 2026 17:08:40 -0300
Message-ID: <20261231200841.2851840-4-otavio@ossystems.tech>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261231200841.2851840-1-otavio@ossystems.tech>
References: <20261231200841.2851840-1-otavio@ossystems.tech>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 31 Dec 2026 20:08:59 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253887
Content-Type: text/plain; charset="utf-8"

From: Luciano Dittgen <luciano.dittgen@ossystems.com.br>

goarch.bbclass sets COMPATIBLE_HOST:powerpc64 = "null", so go-helloworld
and cgo-helloworld are skipped on big-endian ppc64 and world has no
provider for them there (e.g. e6500 machines and their lib64 multilib).
Empty GOTOOLS as for powerpc. Checked with bitbake -S none world for
t4240rdb, t2080rdb-64b and p5040ds.

Signed-off-by: Luciano Dittgen <luciano.dittgen@ossystems.com.br>
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
(cherry picked from commit aa56d5fb055f3ad82b0dd3c9b40c41744802b480)
Signed-off-by: Otavio Salvador <otavio@ossystems.tech>
---
 .../packagegroups/packagegroup-core-tools-testapps.bb          | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/meta/recipes-core/packagegroups/packagegroup-core-tools-testapps.bb b/meta/recipes-core/packagegroups/packagegroup-core-tools-testapps.bb
index 25561f6878..d293bb70f0 100644
--- a/meta/recipes-core/packagegroups/packagegroup-core-tools-testapps.bb
+++ b/meta/recipes-core/packagegroups/packagegroup-core-tools-testapps.bb
@@ -18,11 +18,12 @@ KEXECTOOLS:riscv64 ?= ""
 KEXECTOOLS:riscv32 ?= ""
 KEXECTOOLS:loongarch64 ?= ""
 
-# go does not support ppc32, only ppc64
+# go does not support ppc32 and, in goarch.bbclass, only little-endian ppc64
 # https://github.com/golang/go/issues/22885
 # gccgo may do better
 GOTOOLS ?= "go-helloworld"
 GOTOOLS:powerpc ?= ""
+GOTOOLS:powerpc64 ?= ""
 GOTOOLS:riscv32 ?= ""
 
 GSTEXAMPLES ?= "gst-examples"
-- 
2.54.0

