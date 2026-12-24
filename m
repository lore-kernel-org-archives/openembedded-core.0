Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.3573.1798090147710211860
 for <openembedded-core@lists.openembedded.org>;
 Wed, 23 Dec 2026 21:29:07 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@mvista.com header.s=google header.b=MfyvlC2E;
 spf=pass (domain: mvista.com, ip: 74.125.82.175, mailfrom: hprajapati@mvista.com)
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38adbe81e8dso3210818eec.1
        for <openembedded-core@lists.openembedded.org>; Wed, 23 Dec 2026 21:29:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mvista.com; s=google; t=1798090147; x=1798694947; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=OBb0pvLobQ8GXtCfK30Ea/8fycUXfv/j1r18usdPAlM=;
        b=MfyvlC2EhqpEtJuRjl9nC1g+ZciiNnPrLdYjVmJMnKjZx1ukkKczUYZq9tJ/xqwtLR
         +vUuJ9ryyAoSGnwAq3V4ja6lUzZ+mC1FxYOloPW9TrUrXa1zCDA+JTJBZrCGGJD1Lymo
         UJtlqANLu5D9sGqM7HKX6an8vJXfujzHsse9M=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798090147; x=1798694947;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OBb0pvLobQ8GXtCfK30Ea/8fycUXfv/j1r18usdPAlM=;
        b=0cYYxm6T//yMBl64oZJDv0wu3qd5EvYM3OKXk1l4c/j+/5rJk+je+5XDNmuCEjhmD0
         iyjl1hqou+J+KfCKxx8EJebbJjdqkOeiT/GC2Y9IrdLxsQb+WkqOju7r4acdSDGbpD6y
         eZq+JPoa4/2RyhnfnxlHJ5lGt4gE97zRxCm6CGmDN8rNN8fAda6UvWY9r1aQIpDdjtHp
         TRcuJOj0UPzqJCyRnffD5X4yt6iO7K3V5e1veySvi1vyEqnIW812JKfM6DNhLVw60Yrl
         VuUY7UDfrIhXkwlsvXc6YVBWrvDxw+wdtTxzzthfL+TrCXgS5YjfiuoPrukbsAik0lUJ
         J7yw==
X-Gm-Message-State: AB4q+uG/QQzP+tMVWQrcghJMR6nlhe9fXp6XRCNQV+aP4VoGs/6+SDLK
	nDLfEvBptCv4Ddi8liNgo3a9pMlHV/Jc8z/uLtnOJjbAH3rigCEsMdJA82Ik/AXvsBJExScING0
	6Pg2wnj8=
X-Gm-Gg: AZFdTZdrz+G1RnSEwPpcwTdI5bX36WiLWODbLKM0QebMCL5DCgbBBaf8/Y0tvRWdMzU
	eyhizd4iEtxHC4ST+g7xKSf5Nl7azi4ZDZW+1yY/1NA7Uuc3ylD6Prn6OufU7A0U7qlhqlteUhD
	Yha8EUPmmbjBB1WwqTWazhN0/X26e8RMzuI3ndtyNQMC0bWCiHR9dF5r5/iF3unw3K3+ryS19ze
	xqgDrMCfWmQcy3l07kc5LGub9BhShfvEbJePWhWruYtRS+j9DaDygZ8vvpo2BYaklQpeX5HhF5e
	yu8+WMZhinx1YwY4z+FkLrmDKMMeJUEPLjTd+hkQAlwKpDXNjufc9PkkYnJElXylsmeRiY06ZDq
	z3VUAj7eSUXxIauEZfVAlGy6b8K3e4E0r4JyAc5DfkgLaRdH+IEAdOmYYNucVoBEd21DgloVJYt
	JCoxQ7eFlcgC1rWFgXHIZNzsTHK09PWoKyHgwJGsBiHPw0dS4RoYZxSPI9JMPrMDxQD93hwFrOV
	WRjhDbK/Z7zvEtcnCvBjwnN8Eff84Qy0pvNx/e5m0aAV9gkMWqMnMivcakHdT+QW04VDavjbwzR
	juKwHfzagNFVQnl2xy1yhCoPseZq3xXpx+T57UvZGiBAvD0GgN2pbOZX4rC3lgQ=
X-Received: by 2002:a05:7300:6902:b0:38a:4b1b:1b3 with SMTP id 5a478bee46e88-38b278334a5mr11243230eec.20.1798090146834;
        Wed, 23 Dec 2026 21:29:06 -0800 (PST)
Return-Path: <hprajapati@mvista.com>
Received: from MVIN00013.mvista.com ([103.250.136.194])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a300527sm50907112eec.6.2026.12.23.21.29.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 21:29:06 -0800 (PST)
From: Hitendra Prajapati <hprajapati@mvista.com>
To: openembedded-core@lists.openembedded.org
Cc: Hitendra Prajapati <hprajapati@mvista.com>
Subject: [scarthgap][PATCH 1/2] python3-git: fix CVE-2026-67326
Date: Thu, 24 Dec 2026 10:58:40 +0530
Message-ID: <20261224052841.49489-1-hprajapati@mvista.com>
X-Mailer: git-send-email 2.50.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 24 Dec 2026 05:29:09 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253637
Content-Type: text/plain; charset="utf-8"

This patch applies the upstream fix as referenced in [2],
using the commit shown in [1].

[1] https://github.com/gitpython-developers/GitPython/commit/54538428f79b0c91ba52cda5229856a6edf7ac06
[2] https://security-tracker.debian.org/tracker/CVE-2026-67326

Signed-off-by: Hitendra Prajapati <hprajapati@mvista.com>
---
 .../python/python3-git/CVE-2026-67326.patch   | 110 ++++++++++++++++++
 .../python/python3-git_3.1.42.bb              |   1 +
 2 files changed, 111 insertions(+)
 create mode 100644 meta/recipes-devtools/python/python3-git/CVE-2026-67326.patch

diff --git a/meta/recipes-devtools/python/python3-git/CVE-2026-67326.patch b/meta/recipes-devtools/python/python3-git/CVE-2026-67326.patch
new file mode 100644
index 0000000000..5f91f9171e
--- /dev/null
+++ b/meta/recipes-devtools/python/python3-git/CVE-2026-67326.patch
@@ -0,0 +1,110 @@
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
+Signed-off-by: Hitendra Prajapati <hprajapati@mvista.com>
+---
+ git/config.py | 17 ++++++++++++++++-
+ 1 file changed, 16 insertions(+), 1 deletion(-)
+
+diff --git a/git/config.py b/git/config.py
+index 7988f5d..0a37974 100644
+--- a/git/config.py
++++ b/git/config.py
+@@ -70,6 +70,9 @@ CONDITIONAL_INCLUDE_REGEXP = re.compile(r"(?<=includeIf )\"(gitdir|gitdir/i|onbr
+ 
+ See: https://git-scm.com/docs/git-config#_conditional_includes
+ """
++UNSAFE_CONFIG_CHARS_RE = re.compile(r"[\r\n\x00]")
++"""Characters that cannot be safely written in config names or values."""
++
+ 
+ 
+ class MetaParserBuilder(abc.ABCMeta):  # noqa: B024
+@@ -741,6 +744,7 @@ class GitConfigParser(cp.RawConfigParser, metaclass=MetaParserBuilder):
+ 
+     def add_section(self, section: str) -> None:
+         """Assures added options will stay in order"""
++        self._assure_config_name_safe(section, "section")
+         return super().add_section(section)
+ 
+     @property
+@@ -843,9 +847,13 @@ class GitConfigParser(cp.RawConfigParser, metaclass=MetaParserBuilder):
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
+@@ -855,6 +863,8 @@ class GitConfigParser(cp.RawConfigParser, metaclass=MetaParserBuilder):
+         option: str,
+         value: Union[str, bytes, int, float, bool, None] = None,
+     ) -> None:
++        self._assure_config_name_safe(section, "section")
++        self._assure_config_name_safe(option, "option")
+         if value is not None:
+             value = self._value_to_string_safe(value)
+         return super().set(section, option, value)
+@@ -873,6 +883,8 @@ class GitConfigParser(cp.RawConfigParser, metaclass=MetaParserBuilder):
+             a string.
+         :return: This instance
+         """
++        self._assure_config_name_safe(section, "section")
++        self._assure_config_name_safe(option, "option")
+         value_str = self._value_to_string_safe(value)
+         if not self.has_section(section):
+             self.add_section(section)
+@@ -894,6 +906,8 @@ class GitConfigParser(cp.RawConfigParser, metaclass=MetaParserBuilder):
+             to a string
+         :return: This instance
+         """
++        self._assure_config_name_safe(section, "section")
++        self._assure_config_name_safe(option, "option")
+         value_str = self._value_to_string_safe(value)
+         if not self.has_section(section):
+             self.add_section(section)
+@@ -909,6 +923,7 @@ class GitConfigParser(cp.RawConfigParser, metaclass=MetaParserBuilder):
+         """
+         if not self.has_section(section):
+             raise ValueError("Source section '%s' doesn't exist" % section)
++        self._assure_config_name_safe(new_name, "section")
+         if self.has_section(new_name):
+             raise ValueError("Destination section '%s' already exists" % new_name)
+ 
+-- 
+2.50.1
+
diff --git a/meta/recipes-devtools/python/python3-git_3.1.42.bb b/meta/recipes-devtools/python/python3-git_3.1.42.bb
index 38fbd8a078..437773b1b4 100644
--- a/meta/recipes-devtools/python/python3-git_3.1.42.bb
+++ b/meta/recipes-devtools/python/python3-git_3.1.42.bb
@@ -21,6 +21,7 @@ SRC_URI += "file://CVE-2026-42284.patch \
             file://CVE-2026-44244_p2.patch \
             file://CVE-2026-42215_p1.patch \
             file://CVE-2026-42215_p2.patch \
+            file://CVE-2026-67326.patch \
            "
 SRC_URI[sha256sum] = "2d99869e0fef71a73cbd242528105af1d6c1b108c60dfabd994bf292f76c3ceb"
 
-- 
2.50.1

