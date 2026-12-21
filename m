Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.54042.1797871675738229453
 for <openembedded-core@lists.openembedded.org>;
 Mon, 21 Dec 2026 08:47:56 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@linuxfoundation.org header.s=google header.b=SbuEBi/J;
 spf=pass (domain: linuxfoundation.org, ip: 209.85.221.41, mailfrom: richard.purdie@linuxfoundation.org)
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4efcbe2087dso928058f8f.3
        for <openembedded-core@lists.openembedded.org>; Mon, 21 Dec 2026 08:47:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1797871674; x=1798476474; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=9xtl6w35Gw5HznTjRG8I42u+HS8qYdIjXlyVCMVrqK8=;
        b=SbuEBi/J4YUuubILXGVxYwQNHpxc+vPWaYEtVWV68rB5mlY5g9TwnO3hI20BDIpV3h
         xgVSf2K2ztfuuzzl50VCeDFIyh695R212iEygbfn31goDz0iDMehj/zAAZ66+NR66h4c
         RhVfha4RprGoyUbRnuBCrPAfCPbY5881w8gns=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797871674; x=1798476474;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=9xtl6w35Gw5HznTjRG8I42u+HS8qYdIjXlyVCMVrqK8=;
        b=BqenWtULmaj3wZqqW1mcc9/icQwzTmXsw2O2KS0iPdvabENtsDYmCA3fYvgArJaC3p
         hk2QcqKBv2r4XRLlkafJC3qbSneM4zMzXm0stUn3neqGLpbXeskV9vcbZ8NgULbfZMha
         BS+n9dVLmeQKCJg5XClRqtd+Pda+6kodWamTSwnDX1L/RWnZ7vFlqAP/Ak9EEMoszuZA
         RMBMC8DqN921YBExjUvqy2nkaMhuxAYfDhkWeSKKgBkFYHPw9N4rAHzhOEvfEYXB0Xaj
         6gMUHzuMRi1CyoFYAbtx5FrdQFHsA4CRU8QQCngKhYGcJNzdFBnQRgAoxoY8x+mcKIRG
         CHZw==
X-Gm-Message-State: AB4q+uGtdRSAMiS1ROhZf1WMEKQvvcIMtQdFKYQ7i46Ub3w/9eAd9FTm
	UwyI+/gAQONIWdbuZkCUlsxtSzxZ8FHqGSRVXrIMOIYR2Hxf3FtgneQE2GqR2ginqWKSwb2aQ5P
	CDKcAvMA=
X-Gm-Gg: AZFdTZePJrERPF/95tJDXi6HLeiw1R4/v0XCSE3IndaYswsT2X47hfqQx8U/kxN81by
	I01trdZvpkHaVAYfYjViQviVFXYgVpebMhv0uYhqeoS2ECDUbEn12g3DA5TI89KotFqRJM7ezzH
	YKRmieJ98t0CpXg3FpaWNN50FdxY+H5KyAIcWOswWS/8T4HE6iZSpU++XV55Z3WpZBOG370JLwN
	Kdpvryz3TVi7/BFsXEeAQIX0zd0dLuEKgursZi9RaJN4/r6zpFSeMu5rcJdz+zFIpxIQ5qMeE9J
	KAkr/LKa0JQJa3YEC3T+4OUJ3FPKf1UZ9T3TKc1NhpkPOvNn8a9gKbEJb+ScFj3jAyu7MLgRCMu
	l9vxiGIh0vHozwXJjjbeLhreeYQnz9zu38QDc9k6cvCeEXNMHfB+17SmlcIE1imQXbfkvDEJHM/
	pLDKZzHIQpynD1SGkaQsSAtY+bWIeA54HmAbs03nPgO1e/SvGUVS2RcEMP20hl5JsbpxFMLQdgd
	O1RadRObJk/tJ6zaxLmmyc6KP5pUCPI24EckHi6B6vm6gWk+Qq05bGL/TlxfIkM3KHCj7mITK1S
	ignc+i1OAxyUIuFZ/nDWJ8Ub1r6/WjiAOXnpNRDGiLLiFd1M0cwMmI/Z6bo2D42r3FsDQ+G+v3T
	Tzg==
X-Received: by 2002:a05:6000:144e:b0:4e5:1d33:66b7 with SMTP id ffacd0b85a97d-4eef7575f73mr12145720f8f.34.1797871674108;
        Mon, 21 Dec 2026 08:47:54 -0800 (PST)
Return-Path: <richard.purdie@linuxfoundation.org>
Received: from max.int.rpsys.net ([2001:8b0:aba:5f3c:5f8e:b058:c86:3e2f])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eeddd15306sm14675349f8f.3.2026.12.21.08.47.53
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 08:47:53 -0800 (PST)
From: Richard Purdie <richard.purdie@linuxfoundation.org>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH] oeqa/selftest/distrodata: Convert PARSE_ALL_RECIPES to a boolean
Date: Mon, 21 Dec 2026 16:47:52 +0000
Message-ID: <20261221164752.1260891-1-richard.purdie@linuxfoundation.org>
X-Mailer: git-send-email 2.55.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 21 Dec 2026 16:48:03 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253491
Content-Type: text/plain; charset="utf-8"

Convert to a real boolean value.

Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
---
 meta/lib/oeqa/selftest/cases/distrodata.py | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/meta/lib/oeqa/selftest/cases/distrodata.py b/meta/lib/oeqa/selftest/cases/distrodata.py
index 4e65d5a207c..343b75eb5a1 100644
--- a/meta/lib/oeqa/selftest/cases/distrodata.py
+++ b/meta/lib/oeqa/selftest/cases/distrodata.py
@@ -62,7 +62,7 @@ but their recipes claim otherwise by setting UPSTREAM_VERSION_UNKNOWN. Please re
                      return True
             return False
 
-        feature = 'require conf/distro/include/maintainers.inc\nLICENSE_FLAGS_ACCEPTED += " commercial"\nPARSE_ALL_RECIPES = "1"\nPACKAGE_CLASSES = "package_ipk package_deb package_rpm"\n'
+        feature = 'require conf/distro/include/maintainers.inc\nLICENSE_FLAGS_ACCEPTED += " commercial"\nPARSE_ALL_RECIPES = True\nPACKAGE_CLASSES = "package_ipk package_deb package_rpm"\n'
         self.write_config(feature)
 
         with bb.tinfoil.Tinfoil() as tinfoil:
