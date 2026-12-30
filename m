Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.16084.1798641402276891825
 for <openembedded-core@lists.openembedded.org>;
 Wed, 30 Dec 2026 06:36:42 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=SuMO7pd/;
 spf=pass (domain: gmail.com, ip: 209.85.218.42, mailfrom: t.f.g.geelen@gmail.com)
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c5235be7be9so829114166b.2
        for <openembedded-core@lists.openembedded.org>; Wed, 30 Dec 2026 06:36:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798641401; x=1799246201; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ybz4LmGag9Gmli/FhYny5w+0QV2lfC0f0lRkPUXyn0s=;
        b=SuMO7pd//BXP1oLmbVs5AmyV3PTSHqjpxGjAR6CpVMpjvYvmTnEUxpOwKUE8n4DzBn
         zPVncSodP3SzkDtCTaZh4TC/taVltgu4h2vQD4I0oIS2axY+cr1mK8Ds+2GotMrfNnyT
         2ALRAIYgPthaJ4aEWJGE/0hLmWolpe1vrDzJYa2KPsBJsrInImE/50l1YDUode1hI46d
         q1hwMgI5r7AUnCLcktz0YGuu+LvlLIfEz25GdrUYC9awoVkwkqHG5dbVaYcmwgXrywfZ
         vYpIBLIR0IUURAWPf4ODimP72sxgEkCf2nmoQd8m9JK34KEVYorHsaNVSZcslWRDUksW
         p0Dg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798641401; x=1799246201;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ybz4LmGag9Gmli/FhYny5w+0QV2lfC0f0lRkPUXyn0s=;
        b=IMr4a++wg3OPvRNd4PDIWaj2rNbtvK02USYHi0itCgw2vhFgj4FwxcaA5HYmoINUF7
         VyYGHPwfqdwL46vNqHi0anBMLyv3MkF2NzWQnYk/Sz7CBedHJrQLzrpCrI3GEd28Pq4t
         jWVvNgbga8Dtn/BhMQ0VXGqSs1VdHquKuNNiKohSKz+1t9f1uJiLk6iVfrkHDA++37Xk
         cvHt5IBOCrt61uLs/1q6TJ/QoHP7+AC2eMkUDVFZK9LSh1wgTBEKPQ6RAJ6g8x9oqa9M
         aFd44Spo0T7K4m6y46wnkob71oPWgAbiZpCdRNFW+QSh2/XXHCfeux2ian1xhXEMp1Jg
         C5vg==
X-Gm-Message-State: AB4q+uGemrIdMR0jWDrVExgzS0vHPilxYI0fyxfDYqumqmE09eJgNVS7
	P+UNDztVl/Rs1+royjcxjGm+l08DcFkxK5h0E6upfWnXnfcjauX8Z23I5P922g==
X-Gm-Gg: AZFdTZdhWsbZGr+K+DZXrn3NjJ2cAfMK71iNE2Ij8C/zsuzIYpx0Hw5K0bRXKthrbI8
	TEhDYAcdld6esSfHcORzWhcKmo3OiHnhCuQpt9GeT3ka2qmvKhL53iE7Fms/bidkOimH0mxRJsJ
	f8suHvb0vQTfzL5uwVlwwiyLF6zpMijjub4gSTPzoCgy4scDW0Io0Nu47gsZdihpNLK80xdRq3T
	95ON1DMebTvto1FPifVzgmqhp01s7RKFEpxrLqlc5qpcS3mVV0toTOjEj6oQtF9NDBxi6pHdyu0
	cdcPiSGbVFhWxiQ3BfoSu7iTykCng2LMWnbTW588rf6LiAXa3CBn9ndeuL2RK35cYeJn/cMMuau
	52PHDJVMIDSQTq9WxYimeeS7ObJG9xshd8ImY1/+SGuvtRguFs8GVMESq8bZuYPhS6Zs0Sp6ini
	swzEb8hsNIs83GWJA13mxFUUIK2GwgkHPq1o95fW7IgSWXd6IVVm30jRcprLBRqB1WbH6m/eG1M
	aB6WrMW3bg2ILPRqUGr9+1I+TXuayC4XbNHKJsFLK+9I9L6ktlwOkw0ZBcVzfYri5in0JCat7PY
	BcSJCPKfB6qPM7sUo8SqUz72nMvGj5FA+NqR6lW077pKhkTrueuDysSX33NL26AQbVeLZmv80Pc
	Lc3ycgGqfYUZ3mj//ak59l+O68iCHiJVhj/eWcCrKMdOcXL0=
X-Received: by 2002:a17:907:3f8d:b0:c55:f01a:d12 with SMTP id a640c23a62f3a-c59ea829f2bmr1728462766b.30.1798641400551;
        Wed, 30 Dec 2026 06:36:40 -0800 (PST)
Return-Path: <t.f.g.geelen@gmail.com>
Received: from control-center (21-174-98-95.ftth.glasoperator.nl. [95.98.174.21])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a637574sm956892066b.60.2026.12.30.06.36.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 06:36:40 -0800 (PST)
From: Tom Geelen <t.f.g.geelen@gmail.com>
To: openembedded-core@lists.openembedded.org
Cc: Tom Geelen <t.f.g.geelen@gmail.com>
Subject: [PATCH] cargo-update-recipe-crates: remove unnecessary space
Date: Wed, 30 Dec 2026 15:36:12 +0100
Message-ID: <20261230143611.3456785-2-t.f.g.geelen@gmail.com>
X-Mailer: git-send-email 2.53.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 30 Dec 2026 14:36:49 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253853
Content-Type: text/plain; charset="utf-8"

This space triggers linters like oelint-adv as generally after a += assignment you don't add the space.
Remove it from the bbclass.

Signed-off-by: Tom Geelen <t.f.g.geelen@gmail.com>
---
 meta/classes-recipe/cargo-update-recipe-crates.bbclass | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/meta/classes-recipe/cargo-update-recipe-crates.bbclass b/meta/classes-recipe/cargo-update-recipe-crates.bbclass
index 7a3b02b311..9d5fc021f4 100644
--- a/meta/classes-recipe/cargo-update-recipe-crates.bbclass
+++ b/meta/classes-recipe/cargo-update-recipe-crates.bbclass
@@ -32,7 +32,7 @@ python do_update_crates() {
             import bb._vendor.tomli as tomllib
 
         c_list = '# from %s' % os.path.relpath(filename, cargo_lock_src_dir)
-        c_list += '\nSRC_URI += " \\'
+        c_list += '\nSRC_URI += "\\'
         with open(filename, 'rb') as fp:
             crates = tomllib.load(fp)
 
-- 
2.53.0

