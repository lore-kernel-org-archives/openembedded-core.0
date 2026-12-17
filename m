Received: from mail-yw1-f174.google.com (mail-yw1-f174.google.com [209.85.128.174])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.11963.1797473434372669447
 for <openembedded-core@lists.openembedded.org>;
 Wed, 16 Dec 2026 18:10:34 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@underview.tech header.s=google header.b=IMwM6HWV;
 spf=pass (domain: underview.tech, ip: 209.85.128.174, mailfrom: vince@underview.tech)
Received: by mail-yw1-f174.google.com with SMTP id 00721157ae682-8b4e2fcc300so1836647b3.2
        for <openembedded-core@lists.openembedded.org>; Wed, 16 Dec 2026 18:10:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=underview.tech; s=google; t=1797473433; x=1798078233; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=LrBvGewAiccvbWkQFiRTFdfw9StJz7QY5oIEly/vRLs=;
        b=IMwM6HWV1kEYxGNLYMLFuWt6SK28BQpcf1VqG41nmKf/zGKNyAXJ+cwLoprvJlRGpm
         oBGKlgEjL+kDfAMlJxxBKpcYQdf1z6bkB/B0anyfKMF1L1vjeQ51ijNmaOAq8D4i8Xxg
         w0lOknpKDxPGnYNPCMeEIM42yk569mUI80nEelRZG0MNTm2ZZgYfe+waV8GgeIWDm3Hq
         QvevBGTGc13LG0VDfKdmRjXZHPLvgllX07/EwdxE4r9mruR1qtKLLs2D3UOH1w3LXIF7
         N6moBAL4DaFlajAVKSpjQhU8gT0alZc17jo3jewPvCxjS/89wwj2W4sCmvYr8Pag154v
         wwgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797473433; x=1798078233;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LrBvGewAiccvbWkQFiRTFdfw9StJz7QY5oIEly/vRLs=;
        b=BOjxSihDwdE/2X58iSTAFdV315A8bNXvBhK2S1IiZdYThsh51wignvnv1/n9RxJzEY
         WqnpUp5JeRF+vP8gxCUV9zzQEjvp2+hjZ0lGxk2f7E/RcMy0kPY4TB7qWcDCcNfpmU2Y
         e1aW8807Oe57TLofcje8sX17Jln37QlpDL+0EPC/VzRmph96oRIxFsb36mpR38tCMzdN
         eknpTz8DzxDTMi4KMrLWN5BJwDcnhJUhWWULqL/5NZd3A2Wyc7XRaK846DahlhJjxD/4
         z19lv5Jk9iOwnN955TCJdlxAiTFBp0HvhPkkYjlDT05sh416B5L8fNCsFlnN6P1jtehB
         GLEQ==
X-Gm-Message-State: AB4q+uGv2acOjWy2/hTbkoGM7fbFUVXs9L+LEODTZF7lblQN6GdnJ3yZ
	coaopH4vbMtBb9+sZ+L9TeE8ZF+Ha8zUKgLDkLQ7qq23Swz+eYfDy02XEeYJroWfslAsHdRbiaX
	AR1iPoK0=
X-Gm-Gg: AZFdTZdphfLtzwEreUvBg0VjwO9kdpxYsJhxMIZ/xL1PWdvBzmadOmGxx6LunmmxzAA
	qwa2utvaurQbWQunAScsNVbr93IrrEv/52Qdwm4vSqQ4CQgG4y642Kn+o6X7/dwCVCgdERNtukY
	ARBWM1/32QhllLbSsCfFq6kkQuEKFYYLTLEt15zeiHfRDUkmH8zkXZ9p2mDDUdWcj3FEYPut/9F
	RYyZoM8/KqT9ov9ub5u7DV7TQYpC8CJSEL9flx/scFiQaLKDATxzYjozC70pX9rnpLHf1OxiqKB
	To/qMlFGzbicVUaY7rKfjL3s3XQcl0CiHicQ9h0e0DU5OoBaTcHHBa3QmV9BzhvMT4mflFG4MMX
	b8BXbIlmMTlVnWkIUMn1StDvsE2chomfoZH/Wjwv8w5NQmhbU7j42watzh/VbvmGlFMVMzGerBU
	dHa/nX2LuOKXOlayGu8/+t745nIeFSrmC2aQTgYdGtPisS5iDvv2tw73O/6OvIWDcX2mXRabn2z
	wET1Fd18nO/8u7/k/NFBRKXCB+PVwdg6+bmbxd1HVZXMVzRumSQnQyGy/Q5mxehgTNTNCw5Whqk
	BA71S0dcrojEgBjgFdXbNwKvIZ7GjT4yf383mQ==
X-Received: by 2002:a05:690c:60c1:b0:8b3:56bc:497b with SMTP id 00721157ae682-8b7d88d2674mr608837b3.16.1797473433503;
        Wed, 16 Dec 2026 18:10:33 -0800 (PST)
Return-Path: <vince@underview.tech>
Received: from davisv-server ([2600:1700:b540:3af0::25])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7a84492e4sm33125557b3.16.2026.12.16.18.10.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 18:10:32 -0800 (PST)
From: "Vincent Davis Jr." <vince@underview.tech>
To: openembedded-core@lists.openembedded.org
Cc: "Vincent Davis Jr." <vince@underview.tech>
Subject: [PATCH] bmaptool: add missing python3 runtime modules
Date: Wed, 16 Dec 2026 21:10:29 -0500
Message-ID: <20261217021029.35930-1-vince@underview.tech>
X-Mailer: git-send-email 2.55.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 17 Dec 2026 02:10:43 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253129
Content-Type: text/plain; charset="utf-8"

Issue:

File "/bin/bmaptool", line 5, in <module>
	from bmaptool.CLI import main
File "/usr/lib64/python3.15/site-packages/bmaptool/CLI.py", line 46, in <module>
	from . import BmapCreate, BmapCopy, BmapHelpers, TransRead
File "/usr/lib64/python3.15/site-packages/bmaptool/BmapCreate.py", line 50, in <module>
	import hashlib
ModuleNotFoundError: Standard library module 'hashlib' was not found

File "/bin/bmaptool", line 5, in <module>
	from bmaptool.CLI import main
File "/usr/lib64/python3.15/site-packages/bmaptool/CLI.py", line 46, in <module>
	from . import BmapCreate, BmapCopy, BmapHelpers, TransRead
File "/usr/lib64/python3.15/site-packages/bmaptool/TransRead.py", line 35, in <module>
	import netrc
ModuleNotFoundError: Standard library module 'netrc' was not found

python3-crypt runtime provides module hashlib.
python3-netclient runtime provides module netrc.

Signed-off-by: Vincent Davis Jr. <vince@underview.tech>
---
 meta/recipes-support/bmaptool/bmaptool_3.9.0.bb | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/meta/recipes-support/bmaptool/bmaptool_3.9.0.bb b/meta/recipes-support/bmaptool/bmaptool_3.9.0.bb
index d82ce5ded4..1b59f8bdd0 100644
--- a/meta/recipes-support/bmaptool/bmaptool_3.9.0.bb
+++ b/meta/recipes-support/bmaptool/bmaptool_3.9.0.bb
@@ -18,7 +18,7 @@ PV .= "+git"
 UPSTREAM_CHECK_GITTAGREGEX = "v(?P<pver>\d+(\.\d+)+)"
 
 # Need df from coreutils
-RDEPENDS:${PN} = "python3-core python3-compression python3-misc python3-mmap python3-setuptools python3-fcntl coreutils"
+RDEPENDS:${PN} = "python3-core python3-compression python3-misc python3-mmap python3-setuptools python3-fcntl python3-crypt python3-netclient coreutils"
 
 inherit python_hatchling
 
-- 
2.55.0

