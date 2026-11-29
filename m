Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.18251.1795980096853053285
 for <openembedded-core@lists.openembedded.org>;
 Sun, 29 Nov 2026 11:21:36 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=eOBDI9Qi;
 spf=pass (domain: konsulko.com, ip: 209.85.210.174, mailfrom: tim.orling@konsulko.com)
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8b5e5e64494so5053206b3a.1
        for <openembedded-core@lists.openembedded.org>; Sun, 29 Nov 2026 11:21:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1795980096; x=1796584896; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oHZOvZr2DX7fCk9wFi0Ry+hqgHE1vEgIwG+7xwAlalY=;
        b=eOBDI9Qi6TxQdW5IMGo5OXf/NeGiDn1PhR1uNQaXuPTLp76hxDkCDJ2CwnhbHHYB+f
         yHaajDK5coYeIpOi9o1blg3aT3Rn0gvdQRUCVFYpzjGbcVAzX/Y/OvgfgQadNxr9M4vk
         +gKO27eWd/+NUd9NEzb7BdnVf0lo4H/vc0Yn8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795980096; x=1796584896;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=oHZOvZr2DX7fCk9wFi0Ry+hqgHE1vEgIwG+7xwAlalY=;
        b=WIccImfOLEke6n0FI/zO/7+qGcrSteu3uCGZ3SxKQfu0U5Hqb+iyRGPJvQI7sAS8ag
         YF2knBrBBlbJUH+xH/e9hZI7l2MAURLVRxbKCQFpT6peht2VcJwP4DjPjNw/rOz7zVj/
         nXOf7MJhIklwUPHc5QAZI6l8pWJZdgDMYvYM0rdybvSIIf3IH2YQA4SVo3o14ZUzgVKS
         aXABsUJujLeopUx14OFNIH5HaH+3y0DQ1pA6WJhWli/+11q6pfOldx6hxfmevwj1qubp
         bU0exp7rY2CAzoZxq2Hxis5drcF0Qw6B120wLVS9UaidFNmUAaVjLynT2lM5AnkRBjoZ
         dShQ==
X-Gm-Message-State: APuU4Z8QYij7HDasL6iIEibzgGCyUDndgyO05ScC9kTnmZcpfp2od17z
	jWAZX2q/eeWplaUc63BinYNjR9j625+RtQaTNHX16MEBDJh4AWPmsb4vVPQiZzHCu2K48SxTeHl
	lxKo8W14=
X-Gm-Gg: AZFdTZe9DqmypTLcksheNdarTq49H1IWepQHF90sAw+LHt7NCU7/wUYWEmFGSlbhOlM
	N9tjKyfnfIUWrautejSlxLIXgnYVHXh9QMXqDS6YYvpk5HZQvAsOGy0kelItcaciKiyafiNctnB
	vB0xzhR4xvabvTTO02UB+zZnK//sC0lhS4bNZW6g6VjC1vtcf7P2vUL1/IOz6+6OGKEau5lrIMj
	iKPgaZPvwyN5cxTAQ+8fSMvH2fjFXlWeyP5pjtUunT90vIKNNAqmWliUQGVt9EM4MDL5xr3kq5x
	aFbEHhbUBhE6p9kKNYFWT/b7y5Y3oGZ8Pe6m30qPRTQMprRURkfWUVWJS9zBAh47xkiENfiMRSk
	I1LRJeVGcVmpA/MpDg1A1dmEH9lp3niQzxWH3aSsm1vzqwr+ZdNcfcjIXjjLGYmC/VeBP8yfs3T
	yeBXEVLDRqiSqIwGSNh8AbU5MbjQASZbN4DAAxeNb8vJrbCR+Mb9UxWClCvczmoJO0cTj4qUfTU
	wFmw9h1iff8CqqYdBpgQyoJT5QCtm5LC4z8/dhIPNStzKNtH2dvoshxw0d/zx4tVBW9PrzlgaOX
	zqNgPS9j0Wl1T9L2mjcgnX/s97Gv1j9ESt4YsWMQcJwsS137NkvxXpFg1DPICRUyHI+XgzNuj2V
	LVf1qQA8dXdY0dMWixmjK+g3vlCLnFU6zFbaaGkrDAjJMRNQ/OFyqU7qFFEZzdGId6b8=
X-Received: by 2002:a17:902:d2cf:b0:2ef:d79b:680f with SMTP id d9443c01a7336-2f03f1767e8mr350805285ad.15.1795980096243;
        Sun, 29 Nov 2026 11:21:36 -0800 (PST)
Return-Path: <tim.orling@konsulko.com>
Received: from localhost (c-24-20-171-118.hsd1.or.comcast.net. [24.20.171.118])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f0667679d8sm135222345ad.48.2026.11.29.11.21.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 11:21:35 -0800 (PST)
From: Tim Orling <tim.orling@konsulko.com>
To: openembedded-core@lists.openembedded.org
Cc: Tim Orling <tim.orling@konsulko.com>
Subject: [PATCH 06/11] python3-sphinx-argparse: allow building with flit_core 4
Date: Sun, 29 Nov 2026 11:21:09 -0800
Message-ID: <20261129192114.12997-7-tim.orling@konsulko.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261129192114.12997-1-tim.orling@konsulko.com>
References: <20261129192114.12997-1-tim.orling@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sun, 29 Nov 2026 19:21:40 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251541
Content-Type: text/plain; charset="utf-8"

Relax the flit_core <4 build requirement to <5. The project already uses
the [project] table, so nothing flit_core 4 removed affects it. The same
change is proposed upstream.

Tested by building with flit_core 3.12.0 and 4.2.0.

AI-Generated: Uses Claude Code (Claude Opus 5.5)
Signed-off-by: Tim Orling <tim.orling@konsulko.com>
---
 ...toml-allow-building-with-flit_core-4.patch | 23 +++++++++++++++++++
 .../python/python3-sphinx-argparse_0.6.1.bb   |  1 +
 2 files changed, 24 insertions(+)
 create mode 100644 meta/recipes-devtools/python/python3-sphinx-argparse/0001-pyproject.toml-allow-building-with-flit_core-4.patch

diff --git a/meta/recipes-devtools/python/python3-sphinx-argparse/0001-pyproject.toml-allow-building-with-flit_core-4.patch b/meta/recipes-devtools/python/python3-sphinx-argparse/0001-pyproject.toml-allow-building-with-flit_core-4.patch
new file mode 100644
index 0000000000..f2240c6a58
--- /dev/null
+++ b/meta/recipes-devtools/python/python3-sphinx-argparse/0001-pyproject.toml-allow-building-with-flit_core-4.patch
@@ -0,0 +1,23 @@
+From: Tim Orling <tim.orling@konsulko.com>
+Subject: [PATCH] pyproject.toml: allow building with flit_core 4
+
+flit_core 4 only drops features this project does not use (the
+[tool.flit.metadata] table, sdists from VCS and --setup-py), so
+raise the upper bound to <5, as the flit 4.0 release notes suggest:
+https://flit.pypa.io/en/stable/history.html#version-4-0
+
+Upstream-Status: Submitted [https://github.com/sphinx-doc/sphinx-argparse/pull/102]
+AI-Generated: Uses Claude Code (Claude Opus 5.5)
+Signed-off-by: Tim Orling <tim.orling@konsulko.com>
+---
+diff --git a/pyproject.toml b/pyproject.toml
+index bf368bd..3a1c9ad 100644
+--- a/pyproject.toml
++++ b/pyproject.toml
+@@ -1,5 +1,5 @@
+ [build-system]
+-requires = ["flit_core >= 3.10, <4"]
++requires = ["flit_core >= 3.10, <5"]
+ build-backend = "flit_core.buildapi"
+ 
+ # project metadata
diff --git a/meta/recipes-devtools/python/python3-sphinx-argparse_0.6.1.bb b/meta/recipes-devtools/python/python3-sphinx-argparse_0.6.1.bb
index c3af27584b..f61b94229b 100644
--- a/meta/recipes-devtools/python/python3-sphinx-argparse_0.6.1.bb
+++ b/meta/recipes-devtools/python/python3-sphinx-argparse_0.6.1.bb
@@ -3,6 +3,7 @@ HOMEPAGE = "https://sphinx-argparse.readthedocs.io/"
 LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://LICENSE.rst;md5=5c1cd8f13774629fee215681e66a1056"
 
+SRC_URI += "file://0001-pyproject.toml-allow-building-with-flit_core-4.patch"
 SRC_URI[sha256sum] = "f8be167aedf5670bd7c812ef515968ff4717c63cfc9cb4df5f34b54fd5649c37"
 
 inherit pypi python_flit_core
-- 
2.47.3

