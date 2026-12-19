Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.19396.1797702977865282341
 for <openembedded-core@lists.openembedded.org>;
 Sat, 19 Dec 2026 09:56:18 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=lqowHPc3;
 spf=pass (domain: smile.fr, ip: 209.85.128.46, mailfrom: yoann.congal@smile.fr)
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bd85564de9so23883045e9.2
        for <openembedded-core@lists.openembedded.org>; Sat, 19 Dec 2026 09:56:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1797702976; x=1798307776; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=b1eEeA0rkSNRKlupd/tPu1daXFizTCrcIrDXBJmHDcI=;
        b=lqowHPc389MRvDmRU3BUoNia0m6BDiTAYX0QoeXK+LueIQ+IAqhZQ0SRD17iHnT4qU
         izOMX85MTL5mHPmVY7KYKoUn4BXxIvqhfZHiPd0a0rJvOZRvKDfn+AMyu+RZjp6T/q/N
         yD0mt4pGdtFj3euzwJHo+7l4hHKs2VQZj1lvqOpLLA/FzXiPk1p2iKuIBllbInJfTYnB
         7KZ3dDpoMD8reilPuzv+k2wKPphRLYkVQfGyQm3k2W0vYBMgn9+iM4teMNQlF6xaoRZD
         bxwODhdKS/LlCILuZleOyNpJj3JFw+FBDvAxhiUVU2IxUjdLEp5MSMDqt22i+uAEfQC2
         5rvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797702976; x=1798307776;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=b1eEeA0rkSNRKlupd/tPu1daXFizTCrcIrDXBJmHDcI=;
        b=QohFqhJLF9ZYm5IpFH2xVF5nkLUlp6P8R1ilR8EyEHMZAdALTyOehcvdduu0zsok0Q
         TDRihPoXpTs7bDdyw/MjkOwZrg92CHX2gNElBTVoJ5CtCKG96RqNbX89BMmb18QV6fmH
         Z3Z2KAsteW0vUy3kMIyUK1KdJWZilQdFucjmRnuHSO9lNxWcMD+f3/OEdC05lTd9NC0C
         yljPO/Aee7GeRO7Aqi7tm7swnuj2OAUQLtaYFcmrM3u1Gx+x/XKbrPOFmzKffzAQSFW1
         JoDW4NHkRAEJXuIds7AMzWpQR1RXrx0Nb6O2ytjJ5BR7mHOY9WNp1mzG3+jC4qvN7cBi
         hunw==
X-Gm-Message-State: AB4q+uHf3Tpbx4fL+RZhuDphLZUIbwZSFU5VscEex+DFkapcBsgagTDt
	01WJhCR+cm2AJRnKeBQy8LsGiIRwt77MHZtcIYUHBKjsOQelQoiy0smUXQUuRBo9bom/KZDqYsP
	b+gI4sI4=
X-Gm-Gg: AZFdTZeh6Urwuya8dAS5A2f1XzOp1xv2qHKnjh637fiLpEQGzcSdiVmvC7VXVnHtfWO
	l6yiCdu9Hiu8FK8jVQBWH7K6t66GZ4azIx7lQZPA2O0I0Yk4xLMqsWxQViFJkC4iVO9c0wfpNFN
	Krv1i+ZPVXOQsBUgLGwRPO7lO2o4AU+avD5iDi3MxuxSp+zqcJRxjLkXgl4+hTFx1zsR6MKx6Vs
	P8i4Qz4EKVOSEVI4MqHpURIMfYlVEQD+uRBX9bKW6lBCp+NG7nBc3WXTDVNLajBjFsYiV7sdlp1
	GZMfxWDbziVVklCiz3PfsdGlzK+lAlfbjRJazbwv3hBDkrBHD41NzWLQ4LFI/9hSumOodCzDud+
	LnPnuxrEnAR0ur4oI65st4nJGNo/RXzlJZxfDPuzjBHT9w8mEQ2eCCJIEtlLrgBSiFkgwbsq6/3
	MOsx81EIXbqe/YpYcPEtPvso1p2fOBn76Od6b5ITqBrU1po195X5FgGi2qzffu7R+zSeWQqmBcl
	r4Na9xJCBq6/G/Etzfq8oPKT/lfBgUHJTj8R7l2QE4T34n9qh2eG+cYrIeDnie9HZijl+/vnsII
	YugpsmHMvtGx3QR56QjG5QlzCxteRnchAeQVJt1ClHWyatyXKXgHf9TyL1R1kVu7MsRSmL7pMYT
	8P6Gm1qF+7v0KOeI1TU/R/BhcSPpSaGNgjYUSuY36FLatkKJ1xQ==
X-Received: by 2002:a05:600c:198c:b0:4bd:828c:22f3 with SMTP id 5b1f17b1804b1-4bdb2568cd6mr42393525e9.22.1797702976365;
        Sat, 19 Dec 2026 09:56:16 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from FRSMI25-LASER.home (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4fe89esm79451005e9.15.2026.12.19.09.56.16
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 09:56:16 -0800 (PST)
From: Yoann Congal <yoann.congal@smile.fr>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][wrynose 18/25] spdx30: Enrich gitsm source downloads like git ones
Date: Sat, 19 Dec 2026 18:54:21 +0100
Message-ID: <944a9bd6f159de89f401fb31273e4a05706e176c.1797702304.git.yoann.congal@smile.fr>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1797702304.git.yoann.congal@smile.fr>
References: <cover.1797702304.git.yoann.congal@smile.fr>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sat, 19 Dec 2026 17:56:21 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253400
Content-Type: text/plain; charset="utf-8"

From: Stefano Tondo <stefano.tondo.ext@siemens.com>

The source download enrichment only handled fd.type "git", so gitsm
downloads got the VCS external reference but neither the SRCREV as
version nor the PURL. The gitsm fetcher is a git fetcher with
submodule support and carries the same revision, so treat it the same.

Signed-off-by: Stefano Tondo <stefano.tondo.ext@siemens.com>
Signed-off-by: Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
(cherry picked from commit 1e5146d8f9111416c3fc9247b152d1d70b55c7fe)
Signed-off-by: Stefano Tondo <stefano.tondo.ext@siemens.com>
Signed-off-by: Yoann Congal <yoann.congal@smile.fr>
---
 meta/lib/oe/spdx30_tasks.py | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/meta/lib/oe/spdx30_tasks.py b/meta/lib/oe/spdx30_tasks.py
index aac0afbd383..1175cdc8e48 100644
--- a/meta/lib/oe/spdx30_tasks.py
+++ b/meta/lib/oe/spdx30_tasks.py
@@ -449,7 +449,7 @@ def enrich_source_package(d, dl, fd, file_name, primary_purpose):
     version = None
     purl = None
 
-    if fd.type == "git":
+    if fd.type in ("git", "gitsm"):
         # Use full SHA-1 from fd.revision
         srcrev = getattr(fd, 'revision', None)
         if srcrev and srcrev not in {'${AUTOREV}', 'AUTOINC', 'INVALID'}:
