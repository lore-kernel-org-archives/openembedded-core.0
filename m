Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.1512.1797377981030033748
 for <openembedded-core@lists.openembedded.org>;
 Tue, 15 Dec 2026 15:39:41 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=On2BiZhU;
 spf=pass (domain: smile.fr, ip: 209.85.128.52, mailfrom: yoann.congal@smile.fr)
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4a2000d5fb1so8258295e9.1
        for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 15:39:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1797377979; x=1797982779; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=qfcT6SalI/Bi3HTTBd8RApc85N728IrRtjMM4b6R/fQ=;
        b=On2BiZhU0RVoidIniswxRCHWj8f2iHeFzduDM2pBjpEM2hsZXUeMjaSJ++dUPjhHTe
         TzZhxqr1x4OxgBjxkFsvMH9DJt1A241KLWYIxlIdGpEARTtNxbRv1xLniVqtS2AIyLFg
         It4VPLNvomAcnZnQIKWTUflkWYZKgQlA2GEGNAjairjdZZ2DzOskuZ0hL+7ABs4kGR29
         Cg0SMVXZNl9jkJUpeCDf9IujR1SJWqPop9dHF4v8CPOkWDniBZTvzEeIjbq9SX4uTZ2A
         L2Hgy6mrqSPhNHfI1fTtaZJS2y5cM679sJqomobJWgcDfjuXVuCaeL0WeTLRAhnvxUTI
         ciPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797377979; x=1797982779;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=qfcT6SalI/Bi3HTTBd8RApc85N728IrRtjMM4b6R/fQ=;
        b=oi7O06NxVUqOYeOQEK9UZcCY8Zsne6NGeqhJXuPqUxca7zRuVEKTwVB0PUww6DIXut
         4FygSlIepP4jtocNSCWmJMoQ8Od8lzK7HTa8LSZthJLY6mAptO1asGFvngicGWV0PREK
         lCEFOd7MLbsrznlCkUCY4dfA5ns2nYWI5TaN7o3uAqNI2XpoZz/cIrh6xuBS+NQrc3RS
         8XYDydR6pQ6LNByfBy0V9YhrEpP/itEV842AiEx8wMDZpCN6HcwBkjunV9pImGVwBjci
         FC1VFfxSwcZQNBGciUtiMy4cNAYYFC5wNj8B08lwAvPHuPsnvWyaqIMq4ji/bfIScorE
         fvEQ==
X-Gm-Message-State: AB4q+uETjt+ahENAOcKDC4y8oyc+0fip9h7wqLv/GenFiWbMhLqFd0Fv
	fBo1vwRhKxjcNl2geucBoW01+9mNEkmE/ErVGtfbLfokR84wCeZvO1e/+IQYmxn3l6hbKAIowCc
	XdqLySR8=
X-Gm-Gg: AZFdTZeS5bVR5sG3y4t+mrbzffwXGt/NfSdF+PNNT44NjCIRvnAWpx/2N542YjzK0S8
	IbwDq7YxG/fGkiWsXfUJhO81ehKl09dTQSjxf52k6hkJSi1q0ve6AK6n6mv+fLLPQQpuHcNvLex
	DpJsisBVMeypUMJ88cMjA3516DMSk4DVEUrjNXI2UIT+RIj5nRIIrLOzaPq1kTkn3J/UGrpyzeD
	i52SfBFMmP24telNjA7BSvdC9R1DJeMnDO+6GM8crB6WUcNUebokUYw9Mnf28q0Eq4RTmYx/0eJ
	wnBSCOQwY10HGq5IFXAgm4kaieMDr4eCyhDpj2m5VxlBOjF4EpHTTH20RISpSGy1wjXxEOoG9xR
	KDNedguc2Imxr1Hp8m3m19ZKK3QpAav0RfVY2WbRXHxtNU8H2FTZYOpdlFAEOtcgNCkNZ+W2VxD
	eTuY9J11XqZ+x7P4agDpJocwRz6oAboaSB1Ptt53KS74Zf9DOHSdLymvY4MDrPZKW8TP3mPqqHI
	DfhiwctUbpQh6uXxfmahzIgPh5UXE6YadeCSPzTEReDrzQoxa9mFz2wU3GDh3xl0ZDSuhOn/BBx
	S4F6nYJ/NS6PWofg3R/fRaSw2joQh2k632pgTqIZc0At86x4nH3t/ITsehCrg2zGEILkSDl9hNH
	ATerU7rOO+rn9Xxyvd5CC1qp/8At5ioRuYiy9VfZpjoA5mnnrMg==
X-Received: by 2002:a05:600c:3509:b0:4bc:32f0:8102 with SMTP id 5b1f17b1804b1-4bd936aa1cdmr9930485e9.17.1797377979459;
        Tue, 15 Dec 2026 15:39:39 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from FRSMI25-LASER.home (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5ccbf3b0sm1571071f8f.58.2026.12.15.15.39.39
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:39:39 -0800 (PST)
From: Yoann Congal <yoann.congal@smile.fr>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][wrynose 08/78] python3-git: fix CVE-2026-67326
Date: Wed, 16 Dec 2026 00:38:03 +0100
Message-ID: <a9c028b52a102da62968340303db155a451e9729.1797373627.git.yoann.congal@smile.fr>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1797373627.git.yoann.congal@smile.fr>
References: <cover.1797373627.git.yoann.congal@smile.fr>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 23:39:52 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252965
Content-Type: text/plain; charset="utf-8"

From: Yogita Urade <yurade@cisco.com>

This patch applies the upstream fix as referenced in [2],
using the commit shown in [1].

[1] https://github.com/gitpython-developers/GitPython/commit/54538428f79b0c91ba52cda5229856a6edf7ac06
[2] https://security-tracker.debian.org/tracker/CVE-2026-67326

Signed-off-by: Yogita Urade <yurade@cisco.com>
Signed-off-by: Bastien Jauny <bastien.jauny@smile.fr>
Signed-off-by: Yoann Congal <yoann.congal@smile.fr>
---
 .../python/python3-git/CVE-2026-67326.patch   | 107 ++++++++++++++++++
 .../python/python3-git_3.1.43.bb              |   1 +
 2 files changed, 108 insertions(+)
 create mode 100644 meta/recipes-devtools/python/python3-git/CVE-2026-67326.patch

diff --git a/meta/recipes-devtools/python/python3-git/CVE-2026-67326.patch b/meta/recipes-devtools/python/python3-git/CVE-2026-67326.patch
new file mode 100644
index 00000000000..82fc987fccf
--- /dev/null
+++ b/meta/recipes-devtools/python/python3-git/CVE-2026-67326.patch
@@ -0,0 +1,107 @@
+From 89d7d33485f67d5f25777079797ae6d1a4538f86 Mon Sep 17 00:00:00 2001
+From: "GPT 5.5" <codex@openai.com>
+Date: Tue, 5 May 2026 21:34:42 +0800
+Subject: [PATCH] Validate config key section names before writing
+
+GitConfigParser already rejected CR, LF, and NUL in config values before
+writing, but section and option names could still reach configparser. Because
+GitPython writes section headers itself, a newline-bearing section name could
+split the output into additional headers.
+
+Reject CR, LF, and NUL in section and option names on write paths that create
+or set config keys: add_section(), set(), set_value(), add_value(), and
+rename_section() destinations. This matches Git config key validation behavior;
+Git source commit 94f057755b7941b321fd11fec1b2e3ca5313a4e0 reports invalid keys
+containing newlines from config.c, and local git 2.50.1 rejects newline-bearing
+config keys.
+
+Add a regression test covering unsafe section and option names while preserving
+safe writes.
+
+CVE: CVE-2026-67326
+Upstream-Status: Backport [https://github.com/gitpython-developers/GitPython/commit/54538428f79b0c91ba52cda5229856a6edf7ac06]
+
+Backport Changes:
+- Omitted test/test_config.py because the current PyPI source
+  archive does not include the test suite and the python3-git
+  recipe does not run it.
+
+Co-authored-by: Sebastian Thiel <sebastian.thiel@icloud.com>
+(cherry picked from commit 54538428f79b0c91ba52cda5229856a6edf7ac06)
+Signed-off-by: Yogita Urade <yurade@cisco.com>
+---
+ git/config.py | 17 ++++++++++++++++-
+ 1 file changed, 16 insertions(+), 1 deletion(-)
+
+diff --git a/git/config.py b/git/config.py
+index 1595d51f..236de3a6 100644
+--- a/git/config.py
++++ b/git/config.py
+@@ -71,6 +71,9 @@ class MetaParserBuilder:
+ 
+ See: https://git-scm.com/docs/git-config#_conditional_includes
+ """
++UNSAFE_CONFIG_CHARS_RE = re.compile(r"[\r\n\x00]")
++"""Characters that cannot be safely written in config names or values."""
++
+ 
+ 
+ class MetaParserBuilder(abc.ABCMeta):  # noqa: B024
+@@ -759,6 +762,7 @@ GitConfigParser.add_section
+ 
+     def add_section(self, section: str) -> None:
+         """Assures added options will stay in order."""
++        self._assure_config_name_safe(section, "section")
+         return super().add_section(section)
+ 
+     @property
+@@ -865,9 +869,13 @@ GitConfigParser._value_to_string_safe
+ 
+     def _value_to_string_safe(self, value: Union[str, bytes, int, float, bool]) -> str:
+         value_str = self._value_to_string(value)
+-        if re.search(r"[\r\n\x00]", value_str):
++        if UNSAFE_CONFIG_CHARS_RE.search(value_str):
+             raise ValueError("Git config values must not contain CR, LF, or NUL")
+         return value_str
++    def _assure_config_name_safe(self, name: "cp._SectionName", label: str) -> None:
++        if isinstance(name, str) and UNSAFE_CONFIG_CHARS_RE.search(name):
++            raise ValueError("Git config %s names must not contain CR, LF, or NUL" % label)
++
+ 
+     @needs_values
+     @set_dirty_and_flush_changes
+@@ -877,6 +885,8 @@ GitConfigParser.set
+         option: str,
+         value: Union[str, bytes, int, float, bool, None] = None,
+     ) -> None:
++        self._assure_config_name_safe(section, "section")
++        self._assure_config_name_safe(option, "option")
+         if value is not None:
+             value = self._value_to_string_safe(value)
+         return super().set(section, option, value)
+@@ -901,6 +911,8 @@ GitConfigParser.set_value
+         :return:
+             This instance
+         """
++        self._assure_config_name_safe(section, "section")
++        self._assure_config_name_safe(option, "option")
+         value_str = self._value_to_string_safe(value)
+         if not self.has_section(section):
+             self.add_section(section)
+@@ -929,6 +941,8 @@ GitConfigParser.add_value
+         :return:
+             This instance
+         """
++        self._assure_config_name_safe(section, "section")
++        self._assure_config_name_safe(option, "option")
+         value_str = self._value_to_string_safe(value)
+         if not self.has_section(section):
+             self.add_section(section)
+@@ -949,6 +963,7 @@ GitConfigParser.rename_section
+         """
+         if not self.has_section(section):
+             raise ValueError("Source section '%s' doesn't exist" % section)
++        self._assure_config_name_safe(new_name, "section")
+         if self.has_section(new_name):
+             raise ValueError("Destination section '%s' already exists" % new_name)
+ 
diff --git a/meta/recipes-devtools/python/python3-git_3.1.43.bb b/meta/recipes-devtools/python/python3-git_3.1.43.bb
index ebb5e4b442a..474206d4ed9 100644
--- a/meta/recipes-devtools/python/python3-git_3.1.43.bb
+++ b/meta/recipes-devtools/python/python3-git_3.1.43.bb
@@ -21,6 +21,7 @@ SRC_URI += "file://CVE-2026-42284.patch \
            file://CVE-2026-44243_p2.patch \
            file://CVE-2026-44244_p1.patch \
            file://CVE-2026-44244_p2.patch \
+           file://CVE-2026-67326.patch \
            "
 SRC_URI[sha256sum] = "35f314a9f878467f5453cc1fee295c3e18e52f1b99f10f6cf5b1682e968a9e7c"
 
