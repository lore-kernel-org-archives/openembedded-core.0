Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com [209.85.210.177])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.27.1796411971851433067
 for <openembedded-core@lists.openembedded.org>;
 Fri, 04 Dec 2026 11:19:31 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=X5xHhsv6;
 spf=pass (domain: konsulko.com, ip: 209.85.210.177, mailfrom: tim.orling@konsulko.com)
Received: by mail-pf1-f177.google.com with SMTP id d2e1a72fcca58-8b58d6f67a5so763770b3a.2
        for <openembedded-core@lists.openembedded.org>; Fri, 04 Dec 2026 11:19:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1796411971; x=1797016771; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=G+s/j46HVKw1ucNNv96BW3LBT8jfq0xL15lDAevxHOM=;
        b=X5xHhsv6dspNO1JMG7p1pY4jyZg2Fd7MCV3elO0kDBJDwOFuqvlWOfsklJ01yTrwjH
         zKAgdhb1NKROAcxqJpxTWW4HyTHj6LKYo3+V/Zqd3Rl69vebwiBIPUIJaWBgQcrQzdVi
         yAzOIA72ok9cvm1dpHgb8PAf4Ll+u3lSQn8kg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796411971; x=1797016771;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=G+s/j46HVKw1ucNNv96BW3LBT8jfq0xL15lDAevxHOM=;
        b=NLPPLqIY96+md+CBWknFu7PSHgWqmvgA5JL4Q5v5r0k/gbTIqSN2iIcG8Il5cuYI0J
         bXiLSSAITYV+NYKbAqhg9qVn/lSYNDVd8IqQXmRQl2Qzg3vvTfYHVDmI1gqR/9zP8tjx
         Amy2Z9Wt7KODLx689QZNtuyu04nzsPYgJodFuYB7mx3dbSoQxCHaZMvvCrQtEYyJOBzH
         FQzzi/GoLoIWAohbtF5g17xmlLXDgYLiNZ3Wf8rt9nd8ay7BNTbHHdZ+oFcQZgLOCH91
         EoHgo8MCcCe45wVxZLY19WRdtPr/ETRYEeAED6FBqiDBOGG+jcWTiXkpAx9agKnCrlcu
         3GSA==
X-Gm-Message-State: AB4q+uFen2JLrR8x2DglV4cO3i00/nw5fuSvV3JPG5/PcAlxWT1rt94b
	9atYN/chTE1tW9aqFL7+KKuglwSWL27mJ6XW10WNbqT6ZYt16/+5Osozpy4CRZaTZWab/IW+89O
	XuVXl
X-Gm-Gg: AZFdTZeAAEPE2F9/psWXW1un6mHATZ4E6/KhQh1uxr7xpGEEVvtKnEAJiUU6n9Ohhdj
	mB7BEA9Ta9ewsttinwCMdlFweycX0NaNL9/SVv6Bm0ZwJgYShs0QG0AFglwR4KYadPTgUf/O3rY
	RfNDXbwpAqhDSvWfPlvVuu7voZrRQwFmY+FuKGi+HxwxrsvUfThFXWj+ZqI2RAxPNuxsWop7VMz
	BJF1evwKgzOvHrvhYTJGwjykcqKreMXeSpFywDDO8CNxLBjK+t7Dfv1wQOpf5bPDVxRfJN+TxC8
	ISP8cWeYIgN86dj4SID6JiGvNTlGEXtTbUaEP19YkKfMDQ6otVs4xQGWT7SqJK0Fcl53nd83uwY
	KMyQsCGTHM2MMIEkeXGolxXEu+qF+SypZqstzcQnwFiO5QmuGRFZAf6PlsLPZtyYEzrG7rquCeG
	B5wx2BM2kMubOnhLJKd9Ewr4CYhoKYaKMj4+x07yjBSk328lKCOqdfq3MfTprkX9DgMw3fiWe95
	fjFi0sPPUzP7Ushim5A9Ur6Fc+3YVBi7b1MuAHBIm1omlOq4jk6dxHp0F2OqmCgnHRnG+chkZT9
	ejnrP05uVSjUWzgUoFXBQAdGraYJR/QQ1QS4oF4p1sE+T+96Zd6m/zwPGVdEw/D8PfWUsx0CDp7
	RW0qgJ9BcURiVa2Q=
X-Received: by 2002:a17:90b:3c86:b0:3b3:fc1f:a5c4 with SMTP id 98e67ed59e1d1-3b5e06924d6mr2434764a91.20.1796411971085;
        Fri, 04 Dec 2026 11:19:31 -0800 (PST)
Return-Path: <tim.orling@konsulko.com>
Received: from localhost ([2606:c800:6024:2000:5eeb:9d70:b81f:8b6])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c73287eesm10917596a91.0.2026.12.04.11.19.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 11:19:30 -0800 (PST)
From: Tim Orling <tim.orling@konsulko.com>
To: openembedded-core@lists.openembedded.org
Cc: Tim Orling <tim.orling@konsulko.com>
Subject: [PATCH 3/7] python3-snowballstemmer: upgrade 3.1.1 -> 3.2.1
Date: Fri,  4 Dec 2026 11:17:20 -0800
Message-ID: <20261204191922.676542-3-tim.orling@konsulko.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261204191922.676542-1-tim.orling@konsulko.com>
References: <20261204191922.676542-1-tim.orling@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 04 Dec 2026 19:19:35 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252094
Content-Type: text/plain; charset="utf-8"

3.2.0 adds a stemmer for Early Modern English. 3.2.1 fixes code
generation bugs, mostly for languages other than Python.

Changelog: https://github.com/snowballstem/snowball/blob/v3.2.1/NEWS

Tested by stemming words with several algorithms on qemux86-64.

AI-Generated: Uses Claude Code (Claude Opus 5.5)
Signed-off-by: Tim Orling <tim.orling@konsulko.com>
---
Test results:
No ptest. On qemux86-64: english, german and the new earlymodernenglish
stemmers return the expected stems; 38 algorithms available.

 ...nowballstemmer_3.1.1.bb => python3-snowballstemmer_3.2.1.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta/recipes-devtools/python/{python3-snowballstemmer_3.1.1.bb => python3-snowballstemmer_3.2.1.bb} (76%)

diff --git a/meta/recipes-devtools/python/python3-snowballstemmer_3.1.1.bb b/meta/recipes-devtools/python/python3-snowballstemmer_3.2.1.bb
similarity index 76%
rename from meta/recipes-devtools/python/python3-snowballstemmer_3.1.1.bb
rename to meta/recipes-devtools/python/python3-snowballstemmer_3.2.1.bb
index 7ae92deb8e..45f1632dcc 100644
--- a/meta/recipes-devtools/python/python3-snowballstemmer_3.1.1.bb
+++ b/meta/recipes-devtools/python/python3-snowballstemmer_3.2.1.bb
@@ -4,7 +4,7 @@ HOMEPAGE = "https://github.com/snowballstem/snowball"
 LICENSE = "BSD-3-Clause"
 LIC_FILES_CHKSUM = "file://COPYING;md5=07c3b61d971c3df6e19ce439cfe1fb8c"
 
-SRC_URI[sha256sum] = "e07bbc54a0d798fe6010a12398422e62a8bfbba95c394fd0956ef58cb4d3e260"
+SRC_URI[sha256sum] = "9fb598dd17dafe7b3679605b40aa54452dc5fad2fb67c860fffef05f67867fe7"
 
 inherit pypi python_setuptools_build_meta
 
-- 
2.47.3

