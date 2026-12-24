Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.3575.1798090155424357684
 for <openembedded-core@lists.openembedded.org>;
 Wed, 23 Dec 2026 21:29:15 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@mvista.com header.s=google header.b=WE2aeVpw;
 spf=pass (domain: mvista.com, ip: 74.125.82.171, mailfrom: hprajapati@mvista.com)
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-33fb4680717so1841986eec.1
        for <openembedded-core@lists.openembedded.org>; Wed, 23 Dec 2026 21:29:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mvista.com; s=google; t=1798090155; x=1798694955; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RSAh39diZluVomcE8s/O83PQmVxh2e7fEttjToQH9ig=;
        b=WE2aeVpwx0d8l7ZWnjzgSB8flpl2mVHLcMzw7JTdheyCJtvMUgZoMwT/VoyIxtXZfE
         kCNRkWU4sQGBZZE6Hvl48czUxRCGxfeBMQZJ5d5py2o3KfJlBvLozMQvez6FYuMutPFi
         1k6Fsjy43RDNK0/B6ccjEX+RG5YmNMnzAUrYQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798090155; x=1798694955;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RSAh39diZluVomcE8s/O83PQmVxh2e7fEttjToQH9ig=;
        b=IbZsX3PARfT1ExW8bfJnUHSfSnV5w/7qFugqYGd1ORY4o5Mp3xtf7S1fSQYUJmsRbF
         XpQa3ttNNkzjiCLtW25EhkunW3Efw94cnNoj3KZ98v/GHR6LIpaA3iCf+gEF7/OJy77z
         4zeZ1sN0xoicHBO5l6rJIa7Z6En2dh7sB4yXQm1ztMqRV0UB/AlfgxBuEZJqcouDLesP
         3Oh+MRa7rvQbCMul63WiCbG3sRRuR9AmRJvvTWpT1QV05ItbZxEJvFSbzavM/VS6dIf1
         P9qfubZgGOTGIFVeR6R7EvP5QaxEXdxZ2j9yGtDaEbYLC7ZkzaZrJiMaG7ifvyo2VLQx
         IRug==
X-Gm-Message-State: AB4q+uE5DT2u0KLBnaS11vc2LngUOxB2WhnTLhwQuKIcR9tGmLpXhi4S
	MvvnlLXIz0vJo8a3B+esC0h2lSRfpUlTlmjQQuC/oRp6aDCJaNionoF48rlIUlociiHoAlgvtOx
	/qBQdEPA=
X-Gm-Gg: AZFdTZesvpOo4UIQxzws41wyObYqWE9TYspXtLFfOHkD3zZsPxiaDIjtdrTWk00hN50
	3D1OYUgO5P1LBcnGo6H/NmgDigEIwqbWId9zpBYS+xc7Z6dbZu6z2lwyec3RyTo47sl9d1rRCAb
	ty6c9xN0gTF+RC6BIwkjNnAhPItI6l3lezwW6RlQIcvUQyew8w2X4cSIuuw4c6nJaRKepugzOjp
	a5eZqJKXqodo6Ywxj+Xerii007W021/orBb+ZFzfU6ln6Yi4XP2VaQKaupnWMk48DvYMhzs1u5d
	ITdwH1Bs/WZbEaIiIqlK8PKPmFLyO2dJ3TnJ3PExrLBS1foSeq2fqpibIVbTFLZJwDRoQiCZ+3F
	kTNW27g3TEZnch/hvYw40azJNJmGuGjc91X2lFSPv6Z/Nkk0zYlPAk24T2hn3mBNVcIP6G+zIQ6
	FvUhxwPETap7bPVhw+h/iEtOPF713MTE2Bh94eLvpcjwUe97Ed0yBviZX4AilIGCpakb4TVDWxy
	J2vfCsH7lwBV78wTuQhQvxTkFsdhhQUzuM1f6IsOhlKdvVvtyDio6KfJtNWA0ifII2Bl0EEkarO
	Cr7iloZEhlqvMhV/j+JBLpU6kFX/yLxP4Ano6nnlrZiwNOHcUL2cUgcOto+/DNQ=
X-Received: by 2002:a05:7301:3c0c:b0:38a:c31b:a06d with SMTP id 5a478bee46e88-38b278d0a86mr10270378eec.7.1798090154799;
        Wed, 23 Dec 2026 21:29:14 -0800 (PST)
Return-Path: <hprajapati@mvista.com>
Received: from MVIN00013.mvista.com ([103.250.136.194])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a300527sm50907112eec.6.2026.12.23.21.29.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 21:29:14 -0800 (PST)
From: Hitendra Prajapati <hprajapati@mvista.com>
To: openembedded-core@lists.openembedded.org
Cc: Hitendra Prajapati <hprajapati@mvista.com>
Subject: [scarthgap][PATCH 2/2] python3-git: fix CVE-2026-69097
Date: Thu, 24 Dec 2026 10:58:41 +0530
Message-ID: <20261224052841.49489-2-hprajapati@mvista.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261224052841.49489-1-hprajapati@mvista.com>
References: <20261224052841.49489-1-hprajapati@mvista.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 24 Dec 2026 05:29:18 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253638
Content-Type: text/plain; charset="utf-8"

This patch applies the upstream fix as referenced in [2],
using the commit shown in [1].

[1] https://github.com/gitpython-developers/GitPython/commit/1ed1b924f4e2d2ee7bab296df77b978af21853f1
[2] https://security-tracker.debian.org/tracker/CVE-2026-69097

Signed-off-by: Hitendra Prajapati <hprajapati@mvista.com>
---
 .../python/python3-git/CVE-2026-69097.patch   | 63 +++++++++++++++++++
 .../python/python3-git_3.1.42.bb              |  1 +
 2 files changed, 64 insertions(+)
 create mode 100644 meta/recipes-devtools/python/python3-git/CVE-2026-69097.patch

diff --git a/meta/recipes-devtools/python/python3-git/CVE-2026-69097.patch b/meta/recipes-devtools/python/python3-git/CVE-2026-69097.patch
new file mode 100644
index 0000000000..effa5771f6
--- /dev/null
+++ b/meta/recipes-devtools/python/python3-git/CVE-2026-69097.patch
@@ -0,0 +1,63 @@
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
+Signed-off-by: Hitendra Prajapati <hprajapati@mvista.com>
+---
+ git/config.py | 16 ++++++++++++++++
+ 1 file changed, 16 insertions(+)
+
+diff --git a/git/config.py b/git/config.py
+index 0a37974..65b4458 100644
+--- a/git/config.py
++++ b/git/config.py
+@@ -853,6 +853,22 @@ class GitConfigParser(cp.RawConfigParser, metaclass=MetaParserBuilder):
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
+-- 
+2.50.1
+
diff --git a/meta/recipes-devtools/python/python3-git_3.1.42.bb b/meta/recipes-devtools/python/python3-git_3.1.42.bb
index 437773b1b4..de1463d4c0 100644
--- a/meta/recipes-devtools/python/python3-git_3.1.42.bb
+++ b/meta/recipes-devtools/python/python3-git_3.1.42.bb
@@ -22,6 +22,7 @@ SRC_URI += "file://CVE-2026-42284.patch \
             file://CVE-2026-42215_p1.patch \
             file://CVE-2026-42215_p2.patch \
             file://CVE-2026-67326.patch \
+            file://CVE-2026-69097.patch \
            "
 SRC_URI[sha256sum] = "2d99869e0fef71a73cbd242528105af1d6c1b108c60dfabd994bf292f76c3ceb"
 
-- 
2.50.1

