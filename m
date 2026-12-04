Received: from mail-ua1-f43.google.com (mail-ua1-f43.google.com [209.85.222.43])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.2607.1796406075215563072
 for <openembedded-core@lists.openembedded.org>;
 Fri, 04 Dec 2026 09:41:15 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@baylibre.com header.s=google header.b=jVDa/+VK;
 spf=pass (domain: baylibre.com, ip: 209.85.222.43, mailfrom: tgamblin@baylibre.com)
Received: by mail-ua1-f43.google.com with SMTP id a1e0cc1a2514c-98c7798ce74so280634241.1
        for <openembedded-core@lists.openembedded.org>; Fri, 04 Dec 2026 09:41:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796406074; x=1797010874; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=M7MzheD5WPbhzXzryKfVs6SZChpiMtLd5Fqu4OzBX6U=;
        b=jVDa/+VKBMahanGN3ZSehGVjVd7LLBn+e5bUzn2bWd/u52VglqTn9ni89tHBh0dgtZ
         nxV/w0OJk/6IGxU2/HOXp3MvmZPRHCFZQgqbsPcJqd+sCiIXEqimX6S00Pkcj79pD4AO
         pIi2y5mBMMR2/z6TZ8fSEFOiYUZgVJUqodWqyqaeQeCbS8siV9B/n8XcMkM9Ko+tlg8A
         8rSLdvNiVGMRUEXrmpdjRv2GEzBgqDhdZW02BSxVDxWOlUFKgQZrBE1Os6xLQwrLXDv4
         efsACe45Q2IYOM56efjPPme7GQBkebORtkDdxa67m9f2ZEcS9/3zxYPE8YY+LIWnepRj
         dvRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796406074; x=1797010874;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=M7MzheD5WPbhzXzryKfVs6SZChpiMtLd5Fqu4OzBX6U=;
        b=gToq0P0HnshphoFouQZl1Pkmi/TLiv/1fiAT+pbTNVY6wfz3C/zwKbH3LBtBRJOFS3
         5TEZXW52qmjJaAHkS5rMyhiCZ4uVgS58aHlj1ak9jhfKy5OHU3cV53grGyIZy/D1ZmPW
         Z/YvKiiT4qXIoZq6PtlWiLpoQta300qTh4bVjXxsdtSvEMlSMUje3mi7GJ0+H9AaLQQS
         TdxlCiatltXTdw2Alt9xVHir2dY4koNQttdHePlmhkiZ+XmEniKUITFc/w7tPrmfGu2g
         sTdHuGL+bLBhmaRfHE1OiU5VyqPOZQJ5+ZznSAldhEqR3uIXp//nDVnTPefzk4VBL11M
         AGXQ==
X-Gm-Message-State: AB4q+uHJrRLIMVJ1yAlY4s4QTy8f/fZhrxWPfyRG4GJa9qhP5GOrc4rd
	IWID92tg2k136My0yp9DCygEW+XHHvNeEQSFVrMW2t5Cf56reMBGhot7F6c2IeiGKG/1LFsm0Qr
	XoDmTgkc=
X-Gm-Gg: AZFdTZffflOkpBz2uISAlRaA4wsxz130hESykEGbQu18Pz2Vro0OYrMcuWxsBQmRrZb
	dIsE08An0ZzBQ1jOA6+LHpCOKXmpYkNh4LM27zH23t/gN8qqhITvBOkLNklATgfltolAf5UrEi9
	hUJqrahzGKsLFyAQIaP2nvdD+1v/7XvCa/7dXNN8a+qWhu/+AkyJBYUQysGRc/tQawAfH9mRXLV
	T4GFETxDN/c0D2sCF80otFmEigu2jrazrx0Obvx2h2OPTgC7IDV/q/uNAa47TcVgRrsGGVdL3VR
	gyxTRw9zhmioDzuonTWe8h2st76U0YvugCQjD5TmdE05LshGs7h49dAFeNYTTLr+pJ+WoE8MI9H
	RJVJk1CGyWcallM134bXyPrAoPvj/6Mf6fe7LHSDmhAYl7NCbRbFxeGPgUy/0wkxWXxzX5R4psK
	8iQgEQrg0cXXim0vA72upQIoFPFpLwMa9OuLcZWoCqHYokbBW+/7hbKLd2SvX4PfCEFUgi9eZl/
	8qXbtykHxeMBO3vRe6uQzjS8VUO+v93cvxAZNQk6+caRPdaPhE661RWEcwl6NygCulCrs94W0rK
	P4YOc4CDhjyxqy0wdd2wWB/O9mjMcdzlud+bctmLPx06Q5wbTVaFxQZYh7kQJbx9I61AntIT5TX
	MHbkefq4kmEGxXYI8Tv4RuPFsaz5uM+s=
X-Received: by 2002:a05:6122:1821:b0:5c9:a60b:e5c0 with SMTP id 71dfb90a1353d-5f01d0c8281mr2589040e0c.16.1796406074198;
        Fri, 04 Dec 2026 09:41:14 -0800 (PST)
Return-Path: <tgamblin@baylibre.com>
Received: from megalith.oryx-coho.ts.net ([2001:1970:3847:e000:e8bd:ca0f:c232:9f10])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f01d3bf4d6sm1398046e0c.10.2026.12.04.09.41.12
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 09:41:13 -0800 (PST)
From: Trevor Gamblin <tgamblin@baylibre.com>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][PATCH 2/6] scripts/patchtest: don't stop at an empty patch in a directory
Date: Fri,  4 Dec 2026 12:41:03 -0500
Message-ID: <20261204174107.1295971-3-tgamblin@baylibre.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204174107.1295971-1-tgamblin@baylibre.com>
References: <20261204174107.1295971-1-tgamblin@baylibre.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 04 Dec 2026 17:41:19 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252010
Content-Type: text/plain; charset="utf-8"

When given a directory, patchtest returned as soon as it found an empty
file, so none of the patches after it were tested. Report the empty
patch and carry on with the rest, still returning a failure at the end.

AI-Generated: Uses Claude Code Opus 5.5

Signed-off-by: Trevor Gamblin <tgamblin@baylibre.com>
---
 scripts/patchtest | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/scripts/patchtest b/scripts/patchtest
index 86271a40c1..4bed3c6d88 100755
--- a/scripts/patchtest
+++ b/scripts/patchtest
@@ -209,9 +209,9 @@ def main():
             break
 
         if os.path.getsize(patch) == 0:
-            logger.error('patchtest: patch is empty')
-            signal.signal(signal.SIGINT, previous_sigint)
-            return 1
+            logger.error('patchtest: patch %s is empty' % patch)
+            ret = 1
+            continue
 
         logger.info('Testing patch %s' % patch)
 
-- 
2.56.1

