Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.1513.1797377981721233051
 for <openembedded-core@lists.openembedded.org>;
 Tue, 15 Dec 2026 15:39:42 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=Zerm9NN0;
 spf=pass (domain: smile.fr, ip: 209.85.221.45, mailfrom: yoann.congal@smile.fr)
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-491f34b4e0fso718074f8f.2
        for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 15:39:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1797377980; x=1797982780; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=jWovFxqY2E67YyKd2OJr+Wuccg9TOoN64Qfo7IKAwB4=;
        b=Zerm9NN0FYYuVVmY394PDOsnvdN6DCY81aB9CgEF8jJg3kzq5rvnPMBTtx7SrvEkkG
         Zs+eIO1aAJuCWA4qAZwmUV5T5VhEQxMfFwMan9LNTJ+HyPeYQ935xBjNzaM+zCZVL8Vi
         J4XZjeklhLAZUL8Cyk2Da6rmhbBLCbcqhw9RTQld+MZC+xCKqnktwShVWgrscwY286lh
         xqTP/zhG0Sb4Trd/kqSw79M7nJ8XxiIFGtckXs9ET6rY4hjJaGv1aNgLW4oDEJzJ0izT
         iRZqxy5HEcCYTYHoI1SsVZZxH0KislHV4Y6/rMXa8OCy6wwKAG1iyCpwCnjzBK4SBRwk
         FJhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797377980; x=1797982780;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=jWovFxqY2E67YyKd2OJr+Wuccg9TOoN64Qfo7IKAwB4=;
        b=N3mP68f3i00GbGp10hSUoYwEIiO4Q3hK9wesvROqXwxanxqzOduinu68iA+YAVq5xs
         vCo2VETovV4BXqk6AC/+1dkl3tupnrfqk9Yz5GlPn9QvVogDmGNgOQ6wAcyKzxWP9+5o
         A2F7FB7HoaATjg9OHds8q/S5BehBcQdu7zS7nOSflp2EVbQac4SfdduH1Ub+KVZiGm0z
         CNls2/O5PsBMOx64e4GSSuqXHTvQBBX/zhPCV+tx5fcvKvNvXgVVmCmPXXqmGLKszMTX
         TzaYK89+2WfPCuxyH+Qf0ujP1xOeONdVUNSZ59JE6MD0XBf/W30rMW0b+EQfnQjOdlOx
         HlWg==
X-Gm-Message-State: AB4q+uEWTTQROt0E+D7QWh5brY1CcBxa9AGSF2+8Sm8VNWudBUcg5oMA
	s3frFypfux65h+RiRIrKi6x/s52hyzofHMEEsSvwZuikXCK5OaqcGPSFaOgovP8BrHXxaMWYoAi
	7sElwChU=
X-Gm-Gg: AZFdTZeiHJnKEmt9CIV0LlaidzjrN+IYXKurskTTLndcxYnifcZ/9QAY1ec6K/VaIiN
	Fa0yZuJTC6H2I0jC6gS3yhM4uBz9OTBDqV+FXRUq03LtQzTyNa1JWOGomQ2xiQF/zgaea2WyZ5e
	mhKSapbqAX5SnsOwec/Need3CPdJZOZXJsMHJwxlB97cd6yHKNtA3bNyTO1Ae5REeqvzfQw5cAP
	Ge3L2d+bWBbQtnU0R/Yn+5dekfSFBhUlRgc5gMwFBWSgKv2+sHwebjqK+TwvbsEU9Kdm5uN70we
	ZqRX3bGWRyxeAuLz9aS56lrcS60XnFPEgFGuRse5c+LikBCtQTeCOC+yd/aj6BWVXbgQpnOhzFe
	8gJTsbixp+Ikm9JhgH56YhANzbpwDjK+t+S1o31MSrAMkxcPe6VWs3EFiBFC/B+xWcXo5akWOQB
	IESqP9OQP/7Eyz9WdfSFEt3AFzi4hBoyId2GUXJXVyy8Lqt7demdBdjlXjAGHuuvqaDkxc2Vsie
	fIu+8zj7Noxe4icLSR+Hk3phUBDy1sBjbRUeWAIL8k9HnkClXd3RKxOL2MRSGxFhOQCHNkLbVl+
	uWI/IsUMmbdaPXBuQ9msnwJlf/6SKssSmxplffq/JzcldimKst8aJAy+s9piiSKHbgmYUkzRdkC
	Gy4t4IKeKlP/IPBQI6YH/ws1DLjPAyf8SkPffjAAYnMEO762r7A==
X-Received: by 2002:a05:6000:184e:b0:4a4:f208:6a46 with SMTP id ffacd0b85a97d-4ea5ccbf6bamr1411753f8f.13.1797377980175;
        Tue, 15 Dec 2026 15:39:40 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from FRSMI25-LASER.home (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5ccbf3b0sm1571071f8f.58.2026.12.15.15.39.39
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:39:39 -0800 (PST)
From: Yoann Congal <yoann.congal@smile.fr>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][wrynose 09/78] python3-git: fix CVE-2026-69097
Date: Wed, 16 Dec 2026 00:38:04 +0100
Message-ID: <bbb690cfd411b25aab78b49ad11875446005d644.1797373627.git.yoann.congal@smile.fr>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1797373627.git.yoann.congal@smile.fr>
References: <cover.1797373627.git.yoann.congal@smile.fr>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 23:39:52 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252966
Content-Type: text/plain; charset="utf-8"

From: Yogita Urade <yurade@cisco.com>

This patch applies the upstream fix as referenced in [2],
using the commit shown in [1].

[1] https://github.com/gitpython-developers/GitPython/commit/1ed1b924f4e2d2ee7bab296df77b978af21853f1
[2] https://security-tracker.debian.org/tracker/CVE-2026-69097

Signed-off-by: Yogita Urade <yurade@cisco.com>
Signed-off-by: Bastien Jauny <bastien.jauny@smile.fr>
Signed-off-by: Yoann Congal <yoann.congal@smile.fr>
---
 .../python/python3-git/CVE-2026-69097.patch   | 60 +++++++++++++++++++
 .../python/python3-git_3.1.43.bb              |  1 +
 2 files changed, 61 insertions(+)
 create mode 100644 meta/recipes-devtools/python/python3-git/CVE-2026-69097.patch

diff --git a/meta/recipes-devtools/python/python3-git/CVE-2026-69097.patch b/meta/recipes-devtools/python/python3-git/CVE-2026-69097.patch
new file mode 100644
index 00000000000..55b76ece40f
--- /dev/null
+++ b/meta/recipes-devtools/python/python3-git/CVE-2026-69097.patch
@@ -0,0 +1,60 @@
+From 1ed1b924f4e2d2ee7bab296df77b978af21853f1 Mon Sep 17 00:00:00 2001
+From: "GPT 5.6" <codex@openai.com>
+Date: Mon, 20 Jul 2026 14:13:22 +0200
+Subject: [PATCH] fix: validate config section delimiters
+
+GHSA-3rp5-jjmw-4wv2 identified that configuration section names could alter the
+structure of serialized config despite the existing control-character checks.
+
+Reject unquoted closing section delimiters across all writer entry points
+while preserving valid delimiters inside quoted subsections and the
+existing option-name behavior. Add regression coverage for unsafe plain and
+quoted-subsection-shaped names as well as a valid quoted subsection.
+
+Git baseline: a23bace963d508bd96983cc637131392d3face18. Git config parsing
+treats an unquoted closing bracket as the end of a basic section header, while
+its extended form permits brackets inside a quoted subsection and requires a
+final bracket after the closing quote.
+
+CVE: CVE-2026-69097
+Upstream-Status: Backport [https://github.com/gitpython-developers/GitPython/commit/1ed1b924f4e2d2ee7bab296df77b978af21853f1]
+
+Backport Changes:
+- Omitted test/test_config.py because the current PyPI
+  source archive does not include the test suite and
+  the python3-git recipe does not run it.
+
+Co-authored-by: Sebastian Thiel <sebastian.thiel@icloud.com>
+(cherry picked from commit 1ed1b924f4e2d2ee7bab296df77b978af21853f1)
+Signed-off-by: Yogita Urade <yurade@cisco.com>
+---
+ git/config.py | 16 ++++++++++++++++
+ 1 file changed, 16 insertions(+)
+
+diff --git a/git/config.py b/git/config.py
+index 236de3a6..21f6e8aa 100644
+--- a/git/config.py
++++ b/git/config.py
+@@ -875,6 +875,22 @@ GitConfigParser._assure_config_name_safe
+     def _assure_config_name_safe(self, name: "cp._SectionName", label: str) -> None:
+         if isinstance(name, str) and UNSAFE_CONFIG_CHARS_RE.search(name):
+             raise ValueError("Git config %s names must not contain CR, LF, or NUL" % label)
++        if label == "section" and isinstance(name, str):
++            in_quotes = False
++            escaped = False
++            for index, char in enumerate(name):
++                if escaped:
++                    escaped = False
++                elif in_quotes and char == "\\":
++                    escaped = True
++                elif char == '"':
++                    if not in_quotes and (index == 0 or name[index - 1] not in " \t"):
++                        raise ValueError("Git config quoted subsection names must begin after whitespace")
++                    in_quotes = not in_quotes
++                elif char == "]" and not in_quotes:
++                    raise ValueError("Git config section names must not contain an unquoted closing bracket")
++            if in_quotes:
++                raise ValueError("Git config section names must not contain an unterminated quote")
+ 
+ 
+     @needs_values
diff --git a/meta/recipes-devtools/python/python3-git_3.1.43.bb b/meta/recipes-devtools/python/python3-git_3.1.43.bb
index 474206d4ed9..0764747e182 100644
--- a/meta/recipes-devtools/python/python3-git_3.1.43.bb
+++ b/meta/recipes-devtools/python/python3-git_3.1.43.bb
@@ -22,6 +22,7 @@ SRC_URI += "file://CVE-2026-42284.patch \
            file://CVE-2026-44244_p1.patch \
            file://CVE-2026-44244_p2.patch \
            file://CVE-2026-67326.patch \
+           file://CVE-2026-69097.patch \
            "
 SRC_URI[sha256sum] = "35f314a9f878467f5453cc1fee295c3e18e52f1b99f10f6cf5b1682e968a9e7c"
 
