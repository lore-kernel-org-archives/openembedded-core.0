Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.270.1798307896762956189
 for <openembedded-core@lists.openembedded.org>;
 Sat, 26 Dec 2026 09:58:16 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=TCfvQJ8k;
 spf=pass (domain: konsulko.com, ip: 209.85.216.48, mailfrom: tim.orling@konsulko.com)
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3b9b4c43f12so1793104a91.1
        for <openembedded-core@lists.openembedded.org>; Sat, 26 Dec 2026 09:58:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1798307896; x=1798912696; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=eV84wbzbtLBgRknxND50NIoRgcjkyXYsWD3EN8IHgHY=;
        b=TCfvQJ8kr494xuI8nll8vE760VbhUfNSIozGUvHRBUWYRJT3LAu0Qa13VV03VlmTtS
         HWpjIOJrIpjf6iPNsYDveuOIqOB1tDfriAxlAm3BcoYc5o3xQmMaRN2K9R55B0lOyMQY
         F7yX/3ChJYpRmRn3Fw5giBoHd/BL8xs555VAQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798307896; x=1798912696;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eV84wbzbtLBgRknxND50NIoRgcjkyXYsWD3EN8IHgHY=;
        b=jQZ7LaRA9KcC5Fij+w/zdHyEGE2HzI3kLvWImMh2odJjveXZil+TZP+FHB3NKCJ/xJ
         jeS9HqB2Giy68fUF1Yxu4OiqUlVQulqGyTav7BpzMrUTKh7UmwEFT0PSg25e2qJBLWfA
         bedvSgDSq0M0Eoi+MEHBamLPFhXjEVYeHXi/MoUHrCtBbHLliNrS5ojFV0bnTB48CpZf
         /X+W1CtBDxANEwFxeb1NoXFQdR6GdeOV5XcwS0YWppK3s/2VsttsEApD5wALyAr/Q3jL
         bXgds3ZKJOdd8e36L6YU91OnNBQr+HpTedcuNpnVBPYFW9bIOQybwv1IQitZqpavQpqE
         chEw==
X-Gm-Message-State: AB4q+uHi/Xbe9/b/27QAfP2dDb+ohjJx+I8JCBeaUnALql+D+c5ORvSH
	3gkJ/i5k98aDTI5SwO6jTRe25lvhqoprlFraTLP1FGghzQh8s8nhIoUmAJrr3gwaj7QtSpC9rhS
	8M/DO
X-Gm-Gg: AZFdTZcHecMCZ6DfH1X6emTVKkKmns5OmQV8AWDClJoaPKKPHvjz1u+UWkpHmZ5ugvc
	QOLXpzxL4c6P3q8zYbtubyIMcNaMXOPSreVyWEhV2iwhJ+HrLWd/19anMXUisljfw19UydGX1V1
	kt12VYphoctlJnY5q2o3j6Kzww5xnbupgxRmkCC+E6RqD8U8W4z899x7rAct5yYetEKl5UCuaaB
	Zv3TfI5DgMkQvk3QOI6a75xrt0QW5yOzOB3y7946Bd23fotsgMVVVT+L1UWDPAFJ9HFrnZ3alhl
	L+XXzKmr8IoFGXJtfFhIrp2RUrqZGpQmvF0w0CToTBjCWQnOQieQ55GXJ4T5uMPaEy6okk8yhLK
	BjxMkBnVuqCZ+ODB6uMHvr/OH4qAwoChXbKny6muJYUw80f/azEPd1DyOGHjBBrlMkFciH1ml8H
	DhhTVbxGLCCQrhOCUWJ6iVW/SBoZrefKCAPg5EWYQGCSs42J31vVDwtm8qcScugzZYHbGDM8Kco
	WIPzkD6NkZbUqXKPgRHPkLQABJECcNvMRlhvwBpgFhrIVfrHooJ9Ymj+JBHScSCMzXqWdjUt2JO
	g37m+Y+LdgrJwRrIcC8g0Fr7mtuxfoLX0QSpSZaOV1IL/nrplm+eb6+fofYci2i7rxErErBAsjh
	MASa0pjQ22/9iTV7KFNxPLKmf6caJN/XnPFf+y6X/cXWii/OI8TiCCB/GeIM=
X-Received: by 2002:a17:90b:1f8f:b0:3b9:ba89:f94b with SMTP id 98e67ed59e1d1-3bbbaed360bmr12147580a91.2.1798307896084;
        Sat, 26 Dec 2026 09:58:16 -0800 (PST)
Return-Path: <tim.orling@konsulko.com>
Received: from localhost ([2606:c800:6024:2000:112d:7d8c:64e5:758d])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb971ad0c3sm14058324a91.1.2026.12.26.09.58.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 09:58:15 -0800 (PST)
From: Tim Orling <tim.orling@konsulko.com>
To: openembedded-core@lists.openembedded.org
Cc: Tim Orling <tim.orling@konsulko.com>
Subject: [PATCH] python3-pyyaml: upgrade 6.0.4 -> 6.0.5
Date: Sat, 26 Dec 2026 09:57:50 -0800
Message-ID: <20261226175756.1203363-1-tim.orling@konsulko.com>
X-Mailer: git-send-email 2.47.3
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sat, 26 Dec 2026 17:58:20 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253686
Content-Type: text/plain; charset="utf-8"

Fixes merge key regressions and limits where base60 integers are
constructed.

Changelog:
https://github.com/yaml/pyyaml/blob/6.0.5/CHANGES

Tested with the python3-pyyaml ptest on qemux86-64.

AI-Generated: Uses Claude Code (Claude Opus 5.5)
Signed-off-by: Tim Orling <tim.orling@konsulko.com>
---
 .../python/{python3-pyyaml_6.0.4.bb => python3-pyyaml_6.0.5.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta/recipes-devtools/python/{python3-pyyaml_6.0.4.bb => python3-pyyaml_6.0.5.bb} (88%)

diff --git a/meta/recipes-devtools/python/python3-pyyaml_6.0.4.bb b/meta/recipes-devtools/python/python3-pyyaml_6.0.5.bb
similarity index 88%
rename from meta/recipes-devtools/python/python3-pyyaml_6.0.4.bb
rename to meta/recipes-devtools/python/python3-pyyaml_6.0.5.bb
index a61f8e2279..19b7b09535 100644
--- a/meta/recipes-devtools/python/python3-pyyaml_6.0.4.bb
+++ b/meta/recipes-devtools/python/python3-pyyaml_6.0.5.bb
@@ -4,7 +4,7 @@ HOMEPAGE = "https://pyyaml.org/"
 LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=6d8242660a8371add5fe547adf083079"
 
-SRC_URI[sha256sum] = "e24bf71af8a432d7808fabff134d38dfe16d3cbb41f2873bb4b1e42422de0a1a"
+SRC_URI[sha256sum] = "0a4ff1cc504d5eb9d6b29df2b701379809d9a98a6d30c09a0ae135feb9b3b5f4"
 
 SRC_URI += "\
     https://raw.githubusercontent.com/yaml/pyyaml/a98fd6088e81d7aca571220c966bbfe2ac43c335/tests/test_dump_load.py;name=test \
-- 
2.47.3

