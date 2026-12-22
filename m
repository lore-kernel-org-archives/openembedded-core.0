Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.63125.1797898956575027796
 for <openembedded-core@lists.openembedded.org>;
 Mon, 21 Dec 2026 16:22:36 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=YQJUUPCg;
 spf=pass (domain: smile.fr, ip: 209.85.128.54, mailfrom: yoann.congal@smile.fr)
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bd97590eb2so2110635e9.2
        for <openembedded-core@lists.openembedded.org>; Mon, 21 Dec 2026 16:22:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1797898955; x=1798503755; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=yRUd54ejB89MTfyQcrzZNI+Dm8ofUYysFwCpoy20J0U=;
        b=YQJUUPCgYg6AXynPYB32fLhItGn8BrBMntNMtVrfqcCZOWVHbH2XFa0+o4QaeaG6fO
         4YbTq3ZdxAdILbIuD75vfoztOh9yB5dDUvZI1HAZMSefSI6wQ5pVrKj1c4NmVxH2umDW
         amYPz6io50Zxn2Z6F52LuCRwDll7zG1SAUB7rhBNXuUzCxHHEVVNpYUpyvdwouV+gvOr
         uOZl2pklYBzJ21ZFLgq6rl8o3G2tMIS+wua2xWIXm7HSwfOUvB3FMb6T5chi4v0LT4Os
         zEraf4rSbYpyAksm3iEQXRMq6cuVfrS1Jt5Yl8jBPLJHqE9hyAcNUu3N7OvkH7wbm6oD
         QVIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797898955; x=1798503755;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=yRUd54ejB89MTfyQcrzZNI+Dm8ofUYysFwCpoy20J0U=;
        b=bpZGTaJUPUqzQkzzRsqBGgQEfLlhsgOQQ1HJRPlyNIphQ80q1UmqS+2oPQ0Hk9ospL
         7P1YtkiHWwuElrNHVQEf6FngHFYYYQvmP5VDhqBa/VBKGfFI1kkaf+eIvCutf5A3CaQw
         Rp7Tg18RqQdXho9LZD1u0OGV9fypa++guBII3qCj26rheW49wgv2/fwjO4JnyUMC4qdw
         RUlR5Kj8d64AQm3atBUSKJaoJZiSCsHBSQzjf4cHtf1XcbXoGuH6ynFXQviB8qgvuxOs
         4sCI56KJVxP7NoiDJsBlROZ4g24u8AImPMfrPgiQhGAcpMhHrkuHcCWAU54NJYIyKHQ7
         aYTQ==
X-Gm-Message-State: AB4q+uH0D/U5pM5fgAqkkHtDZP1D5jSax76BFMsEwDtWNmTSsIeLrgdU
	fo6W8/x8Dceafi10jD640QmyapgPo+tAlZ9JSVdqMobWujbv4cR0HHY5ifqIU/gnvd3GTMAuCaT
	I3RXhpkQ=
X-Gm-Gg: AZFdTZfOO7yk+yiI5+KtUuSpwdKlT/iqMOIeHwYH08WpdIiLuBpYyZXASPEYgb4ZC9+
	PPnmtOn+XBHH/8AWzDAiAK8enX5Hv3EMh6oicsv8bPToS1r1z9gL7hizUNQnqBnZbqN5Y1B/f3E
	BGCX43MawzvvJrRvNVU2e4UKwWNZblPcIR7ZM2zkg4tUXRpW6BQLDTIDelVApv34aDDznuCBx38
	gdv7GrP629T+lco7TVqSRwjDfkQWd5b+mOwSBXsLsk//lb5P+lyufT6XM7uzSEsll3rSNbU9QcS
	J8oXj8v/nBbjhdQv3qVfxYlGqe/AsVloAPUVc6H8w5/6CxHIKVrBfbBZ2kxnFa2g3Qxw9CQhsIu
	tu1Spt0BJXrRLH6xGXqS5MvyvhlVR83OkrW6UO/HUylgWSWwNnXZ0hMxTu8c09NPAs2TmFwj5cA
	NIr7jHuO68D69Tz84zcM0t512uiU4pq2YxN7Iq/WGrPwqpzctMMyWVZIJYYAGPuE8Q642x0hhjN
	/nfOU/FhGQnwQstmFfhwx3gj1mI77vRZ9cW6UGosy4u1FFsEnZD7n+4ZPWj2jSB1opVwI3OHa1q
	ljhVYTgKAbFQXrn18H8VJQq1XdovXc2nQUaWkD8zWM+qmtyNbjg+w394dJaUgT0wtr1KOMQuwOV
	+t9OFHHh0uigEFk5spinw/Cy32haGKpQH6Y9DKTYM2trS2Rs+7A==
X-Received: by 2002:a05:600d:82d1:b0:4bd:bcf1:8f7f with SMTP id 5b1f17b1804b1-4bdcf8d60cbmr6234955e9.19.1797898955209;
        Mon, 21 Dec 2026 16:22:35 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from FRSMI25-LASER.home (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda46c0163sm196721285e9.3.2026.12.21.16.22.34
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 16:22:34 -0800 (PST)
From: Yoann Congal <yoann.congal@smile.fr>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][blacksail 17/34] binutils: fix fall-through in poison system directories patch
Date: Tue, 22 Dec 2026 01:21:49 +0100
Message-ID: <861df829a6f2c5ea739bee20727ea719176d579e.1797898656.git.yoann.congal@smile.fr>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1797898656.git.yoann.congal@smile.fr>
References: <cover.1797898656.git.yoann.congal@smile.fr>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 22 Dec 2026 00:22:46 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253522
Content-Type: text/plain; charset="utf-8"

From: Paul Barker <paul@pbarker.dev>

When the patch was refreshed in commit c19fd803220f ("binutils: Upgrade
to 2.41 release"), the new option cases were inserted before a break
statement instead of after it, causing the OPTION_PRINT_MAP_LOCALS case
to fallthrough to the OPTION_NO_POISON_SYSTEM_DIRECTORIES case.

AI-Generated: Claude Code (Claude Opus 5.5)
Fixes: c19fd803220f ("binutils: Upgrade to 2.41 release")
Signed-off-by: Paul Barker <paul@pbarker.dev>
Signed-off-by: Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
(cherry picked from commit a4de99c910baf0103b508a10ec86c3892e497194)
Signed-off-by: Yoann Congal <yoann.congal@smile.fr>
---
 ...n-for-uses-of-system-directories-when-cross-linki.patch | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/meta/recipes-devtools/binutils/binutils/0006-warn-for-uses-of-system-directories-when-cross-linki.patch b/meta/recipes-devtools/binutils/binutils/0006-warn-for-uses-of-system-directories-when-cross-linki.patch
index 356d153eb52..35bbbe2e28f 100644
--- a/meta/recipes-devtools/binutils/binutils/0006-warn-for-uses-of-system-directories-when-cross-linki.patch
+++ b/meta/recipes-devtools/binutils/binutils/0006-warn-for-uses-of-system-directories-when-cross-linki.patch
@@ -271,10 +271,10 @@ index 158abb6dd8f..7ac3c0d9340 100644
  };
  
  #define OPTION_COUNT ARRAY_SIZE (ld_options)
-@@ -1838,6 +1846,13 @@ parse_args (unsigned argc, char **argv)
- 
+@@ -1839,6 +1847,14 @@ parse_args (unsigned argc, char **argv)
  	case OPTION_PRINT_MAP_LOCALS:
  	  config.print_map_locals = true;
+ 	  break;
 +
 +	case OPTION_NO_POISON_SYSTEM_DIRECTORIES:
 +	  command_line.poison_system_directories = false;
@@ -282,8 +282,9 @@ index 158abb6dd8f..7ac3c0d9340 100644
 +
 +	case OPTION_ERROR_POISON_SYSTEM_DIRECTORIES:
 +	  command_line.error_poison_system_directories = true;
- 	  break;
++	  break;
  
  	case OPTION_DEPENDENCY_FILE:
+ 	  config.dependency_file = optarg;
 --
 2.49.0
