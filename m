Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.994.1798571023069136981
 for <openembedded-core@lists.openembedded.org>;
 Tue, 29 Dec 2026 11:03:43 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=Nymd0ymK;
 spf=pass (domain: konsulko.com, ip: 209.85.210.181, mailfrom: tim.orling@konsulko.com)
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-89d6bd67045so3502507b3a.0
        for <openembedded-core@lists.openembedded.org>; Tue, 29 Dec 2026 11:03:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1798571022; x=1799175822; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=W+kjsnk9iHwPwjbigxHasG/cfoxjo0anVuPA4zYciC0=;
        b=Nymd0ymK2g+hgaxclx4YYOjgfG434h94AI4WYelz5aNIbRPkFiw4g2zXwIwDwE1diu
         Gvxq/W4mXafOT/R6GG+se5dJwZlB/gspydAuu2TXheEyCH2IgsjzchluFLSpkByfCv3Y
         QaaAUc91gJAVbJzPAcS6B4aGJxOf95+IgYPJg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798571022; x=1799175822;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=W+kjsnk9iHwPwjbigxHasG/cfoxjo0anVuPA4zYciC0=;
        b=vVFi+T5ANqpXhRAGLaHhFpeVRJLqUdmG+4FmSqvaEbw0V3yrqSl3BoiT9CHCMrhwzR
         JDzJJapaW4S5xJIvkW9SLADnPKGDCC7f1JdJ5Z5jTaXwa0sU1/I7tM9xLUlDykyQZQhc
         tYIlQZJs2vtJfFc69mjdw/G2qDtHO9YhRq2BOBvohUE9IBUH80/ENnEaeSIxKtj35Bh/
         A82nhtQDU/JA5E0DT7i9KHYGO/yJkxRrzeIFUkLlXM+6sH5uc0rIloV3HcRe3qZ6higJ
         O4chZzbjFfS/A70pUbfdHCcMk3ok8Ns8SAZgFd2aqLaWO+Ga9N2HYc2SJYeVzRS/GPNF
         fCAg==
X-Gm-Message-State: AB4q+uGl8n06G7R+mjzcYNoKIzqDi+2MpfLpws41QjYNyBkIN3Oijc5w
	5S0B2oSTJdCZI9Ui3cdQ43psvvyV558642KQCA0VNvFsOW0FA5OtyqIqcSovK/jokNjIZrLInVQ
	z+tCL
X-Gm-Gg: AZFdTZfsl3q4qFzaS+bXp8AE4KcJFojX9ncJTwqXZnHuxFNXgibsBGNm0E0MXwArOSH
	YILVe0kfHyV5Du2o5lLYRGWnQwKZChOA5fkeWDIIAQi7dzXDb3Xnh4Jl/6CovKv3muXGt4rUBhX
	qBh9G/hf4XIZOZ4gj9+ud8+xEHgKNO61hRalGGAmberKAWO6SHpaqKC0vOmCe/5+bofBwLFwViv
	4ez8kYkbpffBlwEm76HmhKqOjZl1KmSX1hqIXQGXh+0BQvmUD2zPsEejmfV5LdOSHXavA+I51YW
	tbE4OBOacF3vpXAW8BttgcS3pDgd0Njt0KZtiKeVI/GaIZ9gEdVxXSBi/6E8Ooxc1sY6NGXFsIK
	/43/NuDdzBMA1U4ruLNaZLKAknKjkbl38Ii0/VELxxn9NoDw9879DZe97JElY9MQYf4qi+G7RXQ
	8/2o6WDFb4BJ6ULX+gvp6FEZrB3foFQBaLs/MJN4BcuHcw/ECxus+/tH02eRS6cfNlEs0QmVl3x
	qD3QVyWLFmaAVMR8SYNKRQ+Hn3nqH08t+Igs0OrwYav8FfUXUZdSRn7DyNsiodRh9fyEGUT8vJ0
	S9S9V108Ha1fmD/gED2Fs9tl+6/bMrCN5PFLqikv7f9QHoSt1qteGYu48SlXggQCFWI2D1PcNEZ
	z/lXEJGFkFy/pAQJtryClyPGEF0GaRW6Yg0J0eA==
X-Received: by 2002:a05:6a00:aa8d:b0:8e1:29fe:15f5 with SMTP id d2e1a72fcca58-8f26fc01da5mr14895711b3a.13.1798571022319;
        Tue, 29 Dec 2026 11:03:42 -0800 (PST)
Return-Path: <tim.orling@konsulko.com>
Received: from localhost ([2606:c800:6024:2000:48d0:fe14:ce8d:b53c])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f245d9c3a2sm22976310b3a.0.2026.12.29.11.03.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 11:03:41 -0800 (PST)
From: Tim Orling <tim.orling@konsulko.com>
To: openembedded-core@lists.openembedded.org
Cc: Tim Orling <tim.orling@konsulko.com>
Subject: [PATCH] python3-maturin: upgrade 1.17.1 -> 1.17.3
Date: Tue, 29 Dec 2026 11:03:34 -0800
Message-ID: <20261229190334.3855816-1-tim.orling@konsulko.com>
X-Mailer: git-send-email 2.47.3
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 29 Dec 2026 19:03:50 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253804
Content-Type: text/plain; charset="utf-8"

1.17.3
* Fix cross builds with PYO3_CROSS_LIB_DIR

1.17.2
* Stop recommending orjson
* Suggest migrating to uv publish
* Fix manylinux default for PPC64LE with Zig
* Fix Python initializer exports for dotted module names with Zig on
  Windows GNU
* Scope the Windows GNU Zig .def linker argument to the extension

Cargo.lock only changes the maturin version, so crates.inc is unchanged.

Changelog:
https://github.com/PyO3/maturin/blob/v1.17.3/Changelog.md

Tested with core-image-ptest-python3-cryptography, -hypothesis, -rpds-py
and oe-selftest:
recipetool.RecipetoolCreateTests.test_recipetool_create_python3_pep517_maturin
and devtool.DevtoolUpgradeTests.test_devtool_upgrade_recipe_upgrade_extra_tasks.

AI-Generated: Uses Claude Code (Claude Opus 5.5)
Signed-off-by: Tim Orling <tim.orling@konsulko.com>
---
 .../{python3-maturin_1.17.1.bb => python3-maturin_1.17.3.bb}    | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta/recipes-devtools/python/{python3-maturin_1.17.1.bb => python3-maturin_1.17.3.bb} (91%)

diff --git a/meta/recipes-devtools/python/python3-maturin_1.17.1.bb b/meta/recipes-devtools/python/python3-maturin_1.17.3.bb
similarity index 91%
rename from meta/recipes-devtools/python/python3-maturin_1.17.1.bb
rename to meta/recipes-devtools/python/python3-maturin_1.17.3.bb
index a950f5bee4..4a4a19d690 100644
--- a/meta/recipes-devtools/python/python3-maturin_1.17.1.bb
+++ b/meta/recipes-devtools/python/python3-maturin_1.17.3.bb
@@ -4,7 +4,7 @@ LICENSE = "Apache-2.0 OR MIT"
 LIC_FILES_CHKSUM = "file://license-apache;md5=1836efb2eb779966696f473ee8540542 \
                     file://license-mit;md5=85fd3b67069cff784d98ebfc7d5c0797"
 
-SRC_URI[sha256sum] = "329324a2607b5d17a45c10642e8df224e0ba1821f55d3aa4f5cc4cd596a64c51"
+SRC_URI[sha256sum] = "0c3eb43b2bdabbb9b2038730b7c0a6ceb1f476c396a9321aa96efa5e41067669"
 
 CFLAGS += "-ffile-prefix-map=${CARGO_HOME}=${TARGET_DBGSRC_DIR}/cargo_home"
 
-- 
2.47.3

