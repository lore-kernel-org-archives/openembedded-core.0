Received: from mail-vk1-f173.google.com (mail-vk1-f173.google.com [209.85.221.173])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.2722.1796406079407300696
 for <openembedded-core@lists.openembedded.org>;
 Fri, 04 Dec 2026 09:41:19 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@baylibre.com header.s=google header.b=mXUGYfgl;
 spf=pass (domain: baylibre.com, ip: 209.85.221.173, mailfrom: tgamblin@baylibre.com)
Received: by mail-vk1-f173.google.com with SMTP id 71dfb90a1353d-5f0166fe304so335509e0c.0
        for <openembedded-core@lists.openembedded.org>; Fri, 04 Dec 2026 09:41:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796406078; x=1797010878; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=mBO6vkwEomngf3AUTnqcNatEU0kLUzblJkRm2CxqlZM=;
        b=mXUGYfgl+kCr/BxvsF8DxJGpzi+IIsp6pPPsY+RzK9oXXTLyOlMncTb/UnOFkyOkD+
         ELgucCijKlYbXYptY9JFvf2QHYXFITkMBDHdpb7oJb02P8u9kVoohYyI/IDZgdT7MRyW
         zHQsiYeceDdygy6KYY3Q1gKIGvxLv45a3AK50qXioXaNXHHH56LpPUcP+9nkrd1qgfeT
         VKf9hKdxhSQg3leqqJwLS3Bi6yrOCki109142alUFxJObPM95FDFfTDct8RwFezyZcyk
         u0ER4YkFOJhwYvEuZEio3ME45N0WYM/lP/RgzmhB9VdNH4bU8yiXymvwUJQ+1Mg3Rp6U
         owpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796406078; x=1797010878;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=mBO6vkwEomngf3AUTnqcNatEU0kLUzblJkRm2CxqlZM=;
        b=ruQwkPdQkVKOsv6w9rFYY9JJTIidxyikTRItZf3YXgV09WdHVlr2x4D2zbX2+NWGcw
         I0GUT0QmSYU8TZ/5yEhYE8hYlyQi2KrigqJKigaKUuc29zD7R8vCTMUaC+xig+n97oEa
         1/wbwyDny2m+ttNmEFrGFzpX15g1dfw2/SFYPfKjNKtdxFixZRttivQC8StdixkgC+fU
         vf5o5XswT/XFW99hEgAYpiLE3TEYDC2XJf0nUGMGLZVs3GqhrMl5LkFY3/JwS4sbjepR
         2dcUISttaAjYSlf4Q5kFd1aZEwIxWcX5lHNeXghUUkyC7hqodwp6rjfFwzaZQinSPfd8
         s5lw==
X-Gm-Message-State: APuU4Z/6TQzLk906wI3CSRb1zxTHiKQKDwf4E5GK1IyrDS7igH1t9CNC
	2qlpyRwzCs+KjO811nHX0R4fZRqg3Zt0dDgufRxfexDwm6Sq/nYWbkr447e116KF9kaysRsrcsQ
	pBn+iark=
X-Gm-Gg: AZFdTZfoMKcbmAEuXy7UY4FZ/RC0vOpV1x8xCQAfwxgbquee1UNeUoQZtVIN8ZIlKh0
	k5quoJZNBOZhqiR9HYTip6TaPy9/VgAa7fQFObT5o64AYA+BHyBtyx5VmuIbhIbQ3tWwLKlmoPL
	fHynIbCVMOlT6E2tey2ikRuPvdnrOuX8mQlwDh81QYCgr2DBtVbKdUdhMmXGSfFs89Ns2Qv5opd
	o6qoqPUhLEp+Mk9DG6KW8jA5K5lCIr5LpbYSnqUJaLMWhZwc+6srW06WxPDS+b8AlmG3auHdcCj
	S7ddoWWtDE9Fih0drxtATNqXbuEp8TGu8ohfYUAK5e+XZcSbYSZjqFED8N1uvEhbiuISRmt7IKD
	YTtDbd+SeRg8qRtsgkvIIZizHYOyuqedK8CO5BqugBaM0YaPiDOiSlYn1BgEu5dPNbGMqLdcP1Z
	DB47fCiMTdg/CquUNuAOiew3EB6WCGHFSAD4CBMfvcd5vpgf0DZET7NAS1SYMdlUgh8S1ExQxY5
	JqWvQ2Nl2UROLL6HEDJ++kzDQ6hR1381s8Ooac7wFkQ3aNmwPArDGprbTe+fHGmh9JZBDTOZQEp
	sS6r0ICyiGf3cDksqJuJtfCklEHSN2/GSFSYP0Qar5rJ2gk2zbAvih5MhNsx05Oqo2qMu6jgxLS
	tZF10xL5R+6EUlrPF/phpeAMZcCPZFU0=
X-Received: by 2002:a05:6122:1d4f:b0:5ee:4003:6b93 with SMTP id 71dfb90a1353d-5f01cfc229emr2736976e0c.13.1796406078493;
        Fri, 04 Dec 2026 09:41:18 -0800 (PST)
Return-Path: <tgamblin@baylibre.com>
Received: from megalith.oryx-coho.ts.net ([2001:1970:3847:e000:e8bd:ca0f:c232:9f10])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f01d3bf4d6sm1398046e0c.10.2026.12.04.09.41.17
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 09:41:17 -0800 (PST)
From: Trevor Gamblin <tgamblin@baylibre.com>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][PATCH 4/6] scripts/patchtest: overwrite existing .testresult files
Date: Fri,  4 Dec 2026 12:41:05 -0500
Message-ID: <20261204174107.1295971-5-tgamblin@baylibre.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204174107.1295971-1-tgamblin@baylibre.com>
References: <20261204174107.1295971-1-tgamblin@baylibre.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 04 Dec 2026 17:41:29 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252012
Content-Type: text/plain; charset="utf-8"

With --log-results, the results for each patch were appended to
<patch>.testresult, so testing a patch again left the earlier results
in the file as well. Start a new file for each run instead.

AI-Generated: Uses Claude Code Opus 5.5

Signed-off-by: Trevor Gamblin <tgamblin@baylibre.com>
---
 scripts/patchtest | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/scripts/patchtest b/scripts/patchtest
index 4c74056065..74184f107a 100755
--- a/scripts/patchtest
+++ b/scripts/patchtest
@@ -221,7 +221,8 @@ def main():
         log_path = None
         if PatchtestParser.log_results:
             log_path = patch + ".testresult"
-            with open(log_path, "a") as f:
+            # Start a new file, so that results from an earlier run aren't kept
+            with open(log_path, "w") as f:
                 f.write("Patchtest results for patch '%s':\n\n" % patch)
 
         try:
-- 
2.56.1

