Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.53609.1797871534558370014
 for <openembedded-core@lists.openembedded.org>;
 Mon, 21 Dec 2026 08:45:34 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@linuxfoundation.org header.s=google header.b=Gv1aG2yU;
 spf=pass (domain: linuxfoundation.org, ip: 209.85.221.42, mailfrom: richard.purdie@linuxfoundation.org)
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4eff4679153so390177f8f.2
        for <openembedded-core@lists.openembedded.org>; Mon, 21 Dec 2026 08:45:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1797871533; x=1798476333; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=khj9u339TiSgICNh2JoOA7+R5pn3J+X4dhz+ufxV6ok=;
        b=Gv1aG2yUJPXxBqLdGB9oxjgk2I7FgmdLSS+hvx1j7aWEdJyOI8Kka1636SMSLJda6w
         cHKkba9QWrAuSH8+EG13Rs00u1HVaCbC0ggnt8E/tbcbwBZuLXaVVhkxCPCWwmBgnuEf
         Qd9yu40OcgkrWJsgoIhQcMdhLBBpgl8Tj/XTc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797871533; x=1798476333;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=khj9u339TiSgICNh2JoOA7+R5pn3J+X4dhz+ufxV6ok=;
        b=XCyx88yD5Iv1Kse5zcdowzezra/MzgssnpXQ5oedjar36ygv4Sg+qnjHC9OvSdX74M
         bzjqNmMwZlroogFBk4xpmFfObQbNJ6fYMVqaI6BWciWjdPjaskHZsJ2e46q+PGODms7e
         /U0OLe9Rt5l32RWU5oJiyXI6tFrLnQq3cBG0XZTMV2GD/8PZ+3YYclelTaXFcqHvp3fc
         kc5YWEWS8VbumeDGIZsmh/KA3Hfc1yPac0Eicvw1/swpfLRsvy6HXawad8paUHKqYTxl
         YZJM5iS28B+ywYbPpzIel8HXJndxWDYAihehOxPa722BCpYjfbRCP1OgGcVMjrhTPoU0
         3chw==
X-Gm-Message-State: AB4q+uFn0WNkQgRpBtArwxi72n0+0bxfxgU5gkGlU4Bv7DoawaQUnPx8
	iZJDGSOgsq/GCTClbuGFJq3iEwI+TzyLyBlR3nxN8Ncu3C6ukF3Y2Vg6VotkKQ863hJO3TH61ws
	YSpIy7AA=
X-Gm-Gg: AZFdTZeET7AhgEpdtbNJi7qFQUxasowFh937DXzwgca7EnnqH+hBDvgr6WjB0FgHo3T
	NjSEYdmnYPLHhdZxKIdOH0bOzUi/4jAB1293zmRg2PJP/lFVpkFTdzVJ7tYbI8xVw0VADpRJbMS
	rVLnN2ZETD8VdfrgcA/Apfz4FbdLnG+eDRYJ5XkHFhweqr+OU51801n8xZeaRKa55f/1dLcTmvg
	7l4yH6J4vXJHPmiDe8/LXm5OMQD6JK+NUjE0qyf4Xc6FOP7SeWh01ua7zP1OfZ4l4ye1XGR6jlT
	zAUoc8S7jjcn9ABNUBhiy4g7NO9A1bv+eF04V3I52vMJ51WSK4U0X21Cdsi3AxnsJcQrxdd6xzZ
	kPoAqVwRpwrY6VwxAz+SejogUiMpuFALYTrqbxhpmxSmeSuDyaqBEp/0LTlS7WlTZ4kx1NpMxIy
	HPshyRxL4aI3w9z0odxJ3cfooShfZa/KdWfmtsilhH1CuFD+qdcqjOAJ10//BMoNGWv8I+fUxSW
	tmhW65T4+128l1hSToIKZh4SHBuh8aGq0O+zYNoqLsQE/sYkpsBYkS9NjWfrR7v/7Ozzq+bc+ae
	+mT5J2/QH0bELLgUp6M6BKvkJkyMg/s6ydJonHdNwrk5s6hxPsersUwHYf7V7sZQ8n1xm5Ex3F7
	FiQ==
X-Received: by 2002:a5d:4f07:0:b0:492:9630:6a7f with SMTP id ffacd0b85a97d-4eee4ceabeamr11541955f8f.55.1797871533087;
        Mon, 21 Dec 2026 08:45:33 -0800 (PST)
Return-Path: <richard.purdie@linuxfoundation.org>
Received: from max.int.rpsys.net ([2001:8b0:aba:5f3c:5f8e:b058:c86:3e2f])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee1cceeb6sm17470712f8f.49.2026.12.21.08.45.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 08:45:32 -0800 (PST)
From: Richard Purdie <richard.purdie@linuxfoundation.org>
To: openembedded-core@lists.openembedded.org
Cc: Antonin Godard <antonin.godard@bootlin.com>
Subject: [PATCH 2/2] scripts/contrib/convert-boolean-variables: Tewak to match overrides and empty values
Date: Mon, 21 Dec 2026 16:45:30 +0000
Message-ID: <20261221164530.1260325-2-richard.purdie@linuxfoundation.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261221164530.1260325-1-richard.purdie@linuxfoundation.org>
References: <20261221164530.1260325-1-richard.purdie@linuxfoundation.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 21 Dec 2026 16:45:43 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253490
Content-Type: text/plain; charset="utf-8"

The script was not highlighting some common occurances. Match variables
with overrides (e.g. ALLOW_EMPTY:${PN} = "1"), assignments without spaces
around the operator, single quoted values and empty values.

AI-Generated: Uses Claude Opus 5.5
CC: Antonin Godard <antonin.godard@bootlin.com>
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
---
 scripts/contrib/convert-boolean-variables | 17 ++++++++++-------
 1 file changed, 10 insertions(+), 7 deletions(-)

diff --git a/scripts/contrib/convert-boolean-variables b/scripts/contrib/convert-boolean-variables
index 3f98946d757..3f79313e4af 100755
--- a/scripts/contrib/convert-boolean-variables
+++ b/scripts/contrib/convert-boolean-variables
@@ -146,17 +146,20 @@ FLAGS_GENERIC = (
     "[unexport]",
 )
 
-_COMMON_RE = (r"\s+"
-              r"(?P<op>[^\s]*=)"
-              r"\s+"
-              r"(\"|')(?P<val>[^\"]+)\"")
+_COMMON_RE = (r"\s*"
+              r"(?P<op>(?:\?\?|\?|:|\+|\.)?=)"
+              r"\s*"
+              r"(?P<quote>[\"'])(?P<val>[^\"']*)(?P=quote)")
 
+# Variables may have overrides, e.g. ALLOW_EMPTY:${PN} = "1"
 OLD_SYNTAX_EXACT_RE = re.compile(
-    rf"(?P<expr>{'|'.join([re.escape(expr) for expr in VARIABLES + FLAGS_SPECIFIC])})" + _COMMON_RE
+    r"\s*(?:export\s+)?"
+    rf"(?P<expr>(?:{'|'.join([re.escape(expr) for expr in VARIABLES])})(?::[^\s\[=?:+.]+)*"
+    rf"|{'|'.join([re.escape(expr) for expr in FLAGS_SPECIFIC])})" + _COMMON_RE
 )
 
 OLD_SYNTAX_FLAGS_RE = re.compile(
-    rf"(?P<expr>{'|'.join([r'[^\s]+' + re.escape(expr) for expr in FLAGS_GENERIC])})" + _COMMON_RE
+    rf"\s*(?P<expr>{'|'.join([r'[^\s]+' + re.escape(expr) for expr in FLAGS_GENERIC])})" + _COMMON_RE
 )
 
 
@@ -199,7 +202,7 @@ def old_syntax(line: str):
 def try_guess_newval(val: str):
     if val in ("y", "yes", "1", "true"):
         return "True"
-    elif val in ("n", "no", "0", "false"):
+    elif val in ("", "n", "no", "0", "false"):
         return "False"
 
     return None
