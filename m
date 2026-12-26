Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.302.1798307909413463811
 for <openembedded-core@lists.openembedded.org>;
 Sat, 26 Dec 2026 09:58:29 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=PeUTwXV6;
 spf=pass (domain: konsulko.com, ip: 209.85.214.171, mailfrom: tim.orling@konsulko.com)
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f738ca2c22so25591105ad.2
        for <openembedded-core@lists.openembedded.org>; Sat, 26 Dec 2026 09:58:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1798307909; x=1798912709; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=x5nQxtCcMS4hphJvUKHpkazxd9ezZ+yhN0QVW1CGtLQ=;
        b=PeUTwXV64/4SB2pQVA5Et7rRYSiunu5p875qfTzSDGsm26yHbXkohv7c/8Gh7FuDXf
         5eGGZWtgdbWvPtq24xyFuJMMD6WIZHg5MX1QnO1NjtByMjYOT681aEdNrB7N66e5cAfM
         0YfT4KeKEvAx3SqTnHNe92l0Cgm2pnb7BHjCM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798307909; x=1798912709;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=x5nQxtCcMS4hphJvUKHpkazxd9ezZ+yhN0QVW1CGtLQ=;
        b=yJ7IgIcnaIZ4VEWcKVtTkcJXdEmZ5jjg8uEwdqXCYBl2RTM7CrHm0Bybt2qkxDbyqb
         i0pqRPtxLcXlPA0YOR2EgjHtRRyRdlMw72JKbRO7bIMyfbTLqZvciB6SjMxZe1emVuPr
         MraWq3mW6JUZPrkV2kbjmLHDVn0B+VafKdMKtV/78gew4D9LPoLXmsV/yGZb7nZgTMJV
         1CiOVXSRZknMR2aPHI+/fSIK7LqNXvs+hUh2oJCEqne6eU+O3kcU4dNOGzq74zuJrCxz
         gnwXdB4qI7iL5joO4MLC+ws3z3BM51sASHtQPBc4DurdG4DFtmYcyYavUZkHu4HxESV3
         Re2w==
X-Gm-Message-State: AB4q+uGhg6KxPbg+ASFnD+bC3+htuJKt8X+OJ8+mMff6an7Woaz7CaUb
	zrEhrplJZTEYnFxBHW2RFFnOL2avRqzI3GftJgtQlSVdV1J1a5q1d4YOKmKpXr/IW9jn59e/YUw
	oofo2
X-Gm-Gg: AZFdTZdbSCVukpY0Lh/DuGoIDPdjm/dfAn5XNqdiYMmsStmbCtXuEtwasIoiuw4aVKo
	6ygKvnBf4f44lVcFMwuR0NuBKnV0Rath3AElb7g3frSGZVYJNrwcz/zf+8v4w6QW60s6gXl80Pi
	fM+y6xqTxvarZrXLcGl4sEfEfwUnt9ZPkg+SGoTe37fY/yPW9wUROhmbqQY+0622aRmMgX4kAp5
	LW0GkB98jNMUGsxCt432jPEGBEHXI6rvC05rCzgbmJIyWaC/qPIFctY8oFB+rA+6XBIlGsDQZgg
	ufFe4MfmiAPiq2hiMawbz0DUXBHhCEbTmIxL6I+W6Tgl4dRnyRxzWUvne9U2+TdmXaEGDS/1188
	NsUgFZDeB8n6q/KfNTQHdQ92JUnCJKGUteLG1mjqY77M9p4hJCBmPhNbMXal5NA4yd3OQVD9lLQ
	JPsF0U1wb3+2sPNBqXGcaOBFlzwtqzp6tykjE+BM89fDRmI+VxpU4SM4KhDIJBrBRdbmegEmGu7
	oAAsiIZLSWVT98tBhGOJY5l77no41DD70IGNAulP18LauEd7HlnNV4GBokfBxuU3NvSeYjtFIFL
	816JDeBflxJ7kmpvU5DEKqeorYZSfBbPKCUCBMhrB9kW5jEpGPCUrLrCGru5d0xzHDb3Htdcoel
	d/OIRFshsXyH4hVAGN7ot1DtItQLbjzyTyyhBt389l/SPkZEvYHGp3evuMFA=
X-Received: by 2002:a17:903:1905:b0:2f7:e9b2:5b58 with SMTP id d9443c01a7336-2f7e9b262e5mr30709125ad.14.1798307908813;
        Sat, 26 Dec 2026 09:58:28 -0800 (PST)
Return-Path: <tim.orling@konsulko.com>
Received: from localhost ([2606:c800:6024:2000:112d:7d8c:64e5:758d])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f73c617507sm123053495ad.76.2026.12.26.09.58.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 09:58:28 -0800 (PST)
From: Tim Orling <tim.orling@konsulko.com>
To: openembedded-core@lists.openembedded.org
Cc: Tim Orling <tim.orling@konsulko.com>
Subject: [PATCH] python3-urllib3: upgrade 2.8.0 -> 2.8.1
Date: Sat, 26 Dec 2026 09:57:52 -0800
Message-ID: <20261226175756.1203363-3-tim.orling@konsulko.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261226175756.1203363-1-tim.orling@konsulko.com>
References: <20261226175756.1203363-1-tim.orling@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sat, 26 Dec 2026 17:58:30 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253688
Content-Type: text/plain; charset="utf-8"

Security release:
* GHSA-rhw4-jf8v-p749 / CVE-2026-141412: sensitive proxy headers
  disclosed through tunnels in low-level redirects
* GHSA-8qhf-47q9-4g2j / CVE-2026-141413: multi-member gzip streaming
  can repeat data and exhaust memory
* GHSA-3964-798m-7ccq / CVE-2026-141414: denial of service on chunked
  responses with negative chunk sizes
* GHSA-c576-wqhc-7pm8 / CVE-2026-141415: chunked Brotli streaming with
  brotlicffi can loop forever

Also tightens numeric validation of Content-Length and chunk sizes,
and replaces CR, LF and NUL left in header values with a space.

Changelog:
https://github.com/urllib3/urllib3/blob/2.8.1/CHANGES.rst

AI-Generated: Uses Claude Code (Claude Opus 5.5)
Signed-off-by: Tim Orling <tim.orling@konsulko.com>
---
 .../{python3-urllib3_2.8.0.bb => python3-urllib3_2.8.1.bb}      | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta/recipes-devtools/python/{python3-urllib3_2.8.0.bb => python3-urllib3_2.8.1.bb} (91%)

diff --git a/meta/recipes-devtools/python/python3-urllib3_2.8.0.bb b/meta/recipes-devtools/python/python3-urllib3_2.8.1.bb
similarity index 91%
rename from meta/recipes-devtools/python/python3-urllib3_2.8.0.bb
rename to meta/recipes-devtools/python/python3-urllib3_2.8.1.bb
index 4aafe2d63d..8e5a5cd095 100644
--- a/meta/recipes-devtools/python/python3-urllib3_2.8.0.bb
+++ b/meta/recipes-devtools/python/python3-urllib3_2.8.1.bb
@@ -3,7 +3,7 @@ HOMEPAGE = "https://github.com/urllib3/urllib3"
 LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://LICENSE.txt;md5=52d273a3054ced561275d4d15260ecda"
 
-SRC_URI[sha256sum] = "63bf2ead4c879426ebf22ef2a781eeb4aa3b4ae798a0435506f8687fd5bb9b63"
+SRC_URI[sha256sum] = "e7d3300530d62cdca7358781619e2d9ec169098e948ec0a2c5bef45b652f6b95"
 
 inherit pypi python_hatchling
 
-- 
2.47.3

