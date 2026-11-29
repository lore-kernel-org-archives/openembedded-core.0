Received: from mail-pg1-f180.google.com (mail-pg1-f180.google.com [209.85.215.180])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.18252.1795980100856121946
 for <openembedded-core@lists.openembedded.org>;
 Sun, 29 Nov 2026 11:21:40 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=AiUU0YUz;
 spf=pass (domain: konsulko.com, ip: 209.85.215.180, mailfrom: tim.orling@konsulko.com)
Received: by mail-pg1-f180.google.com with SMTP id 41be03b00d2f7-cdb628232d2so5319516a12.0
        for <openembedded-core@lists.openembedded.org>; Sun, 29 Nov 2026 11:21:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1795980100; x=1796584900; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zzO6mm/YEdeREAMLfmjP9esh5wNAv6hZfNzQzf75ZHA=;
        b=AiUU0YUz7wK9rN2Q9anGh2lH8xrfeEsPuuPyRZhpgJ8ZLJMQuC1LCjSyC28YVY/pw2
         AL3zUALSJodF5wSN2uQj6p2lmLVIpbWXJ8fgZ2WRQDR4d8Wb5FMVOl1K1G3McWpUIL76
         E+jBfrWCa+skb6u/XMX6b9AFbUgybUqWjTmzo=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795980100; x=1796584900;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zzO6mm/YEdeREAMLfmjP9esh5wNAv6hZfNzQzf75ZHA=;
        b=Z0pHRS2ZYf9uJ93DJZMXyll4xRox0fpqPszNNKpW3DTuKH0THawmqeQyB1GnsTCrbW
         ZfC4LO28HHASOGUlVYPB9F5jbC79N0DbREJ8A18vHCjtCMCwvXM20iuI9o1qwu5GkXbX
         HNjKJTjzlqKu76zCyb/+XbzAtbqcajO+LmZNcHAw1DOL9CLHNlUrft13VkVTjx0kUrDS
         yfhCUMcT49MQ2l1zzZB/KqHsUCBU2S+iqz7fC8bDBk7gq7OcnFOEJMd7UpEV8TMyPNi9
         PBZAq/xSapGyUz08Z3CNFvM/+2I6FJ6WAXSm71zEB+7VlLhZkJUqTRaP05w8DOm+xFRS
         kdVg==
X-Gm-Message-State: APuU4Z+OwzokT14So7l1U2SobqveyiNsFNDbmWiNiansX0uxgP3KB8zU
	/JlGDlycOP1NAcpF2ZU0ScJAVmmlC52X9/RBv3g69BKE1rrsgd7D932QqU7F1ECy5aqN+q+peaf
	EPhXiFJY=
X-Gm-Gg: AZFdTZdhua3G1P1wtm0F3aG/UR1I/8u0nQF8YD+l4wBifiPLjXYk5IVZhaL7vTy8ckC
	v+adQuHDIjFiGShwgLBF0RY4wC34Zg1BKY03VnrQHDtVxd7VEbu324iAYIoaYs53ePvMFk5D/U3
	6dflMHyqCbaFsyHWC3cD1oPJ9WAP50WIM5pBiQQfaGVHJKEZVYprv5TVoQgjFW+bnPYEGfhWIrv
	eJXyasYU8cxDNqlX79vTR96/rHEmWiSO4kEe83rZ/raGgEbQk2UJD7YBmWlDBUyF16hZfbcoBoK
	S6vN19xnjaW052uOa58QOBOivdpj5o/YZ15SGLaVkOWhDH4yra3jfdJYej52vjKhINHKZ4BhpAb
	BAu3OaE6wFD/ddDbxEaOVOvUbPNBRVuVCuslqKZY+LyKZndnd0CoYoWg7NaJZc3d9g2mdngYjCb
	rDENs6aswfGR0eHr0YgpUp/JkAYTsBjOrsO7hEsiIC74Jlv9FPabwXfFFqc2QecDrzS8Cs028Y1
	3iZgVJGTClTNdDN72DpKC9+p5UJH+hdfkUBZHO+vYRww9COTrL5ZVMwDht55gb0/TY+LQ4zv8a6
	n0jRwQIfazCVZelZDBwOLWyCRcrAZIVrkzgqUwhV+KCmRXBG46M0XzaEJO3JRD4qbtf3HVdWkEA
	z/VVBvLrAHlTrIGGrm+6RK/gGCcoFcQLeDcOUwU3nWOeaoNa0h7A1GEBzA6My180okTE=
X-Received: by 2002:a05:6a21:4849:b0:3fa:5900:6e51 with SMTP id adf61e73a8af0-4014d4559e4mr25544822637.31.1795980100240;
        Sun, 29 Nov 2026 11:21:40 -0800 (PST)
Return-Path: <tim.orling@konsulko.com>
Received: from localhost (c-24-20-171-118.hsd1.or.comcast.net. [24.20.171.118])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87077944bsm16429825b3a.2.2026.11.29.11.21.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 11:21:39 -0800 (PST)
From: Tim Orling <tim.orling@konsulko.com>
To: openembedded-core@lists.openembedded.org
Cc: Tim Orling <tim.orling@konsulko.com>
Subject: [PATCH 08/11] python3-unittest-automake-output: allow building with flit_core 4
Date: Sun, 29 Nov 2026 11:21:11 -0800
Message-ID: <20261129192114.12997-9-tim.orling@konsulko.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261129192114.12997-1-tim.orling@konsulko.com>
References: <20261129192114.12997-1-tim.orling@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sun, 29 Nov 2026 19:21:50 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251543
Content-Type: text/plain; charset="utf-8"

Relax the flit_core <4 build requirement to <5. The project already uses
the [project] table, so nothing flit_core 4 removed affects it. There is
no upstream change yet.

Tested by building with flit_core 3.12.0 and 4.2.0.

AI-Generated: Uses Claude Code (Claude Opus 5.5)
Signed-off-by: Tim Orling <tim.orling@konsulko.com>
---
 ...toml-allow-building-with-flit_core-4.patch | 23 +++++++++++++++++++
 .../python3-unittest-automake-output_0.4.bb   |  1 +
 2 files changed, 24 insertions(+)
 create mode 100644 meta/recipes-devtools/python/python3-unittest-automake-output/0002-pyproject.toml-allow-building-with-flit_core-4.patch

diff --git a/meta/recipes-devtools/python/python3-unittest-automake-output/0002-pyproject.toml-allow-building-with-flit_core-4.patch b/meta/recipes-devtools/python/python3-unittest-automake-output/0002-pyproject.toml-allow-building-with-flit_core-4.patch
new file mode 100644
index 0000000000..7afe1bb908
--- /dev/null
+++ b/meta/recipes-devtools/python/python3-unittest-automake-output/0002-pyproject.toml-allow-building-with-flit_core-4.patch
@@ -0,0 +1,23 @@
+From: Tim Orling <tim.orling@konsulko.com>
+Subject: [PATCH] pyproject.toml: allow building with flit_core 4
+
+flit_core 4 only drops features this project does not use (the
+[tool.flit.metadata] table, sdists from VCS and --setup-py), so
+raise the upper bound to <5, as the flit 4.0 release notes suggest:
+https://flit.pypa.io/en/stable/history.html#version-4-0
+
+Upstream-Status: Pending
+AI-Generated: Uses Claude Code (Claude Opus 5.5)
+Signed-off-by: Tim Orling <tim.orling@konsulko.com>
+---
+diff --git a/pyproject.toml b/pyproject.toml
+index a3eebf8..8454a66 100644
+--- a/pyproject.toml
++++ b/pyproject.toml
+@@ -1,5 +1,5 @@
+ [build-system]
+-requires = ["flit_core >=3.2,<4"]
++requires = ["flit_core >=3.2,<5"]
+ build-backend = "flit_core.buildapi"
+ 
+ [project]
diff --git a/meta/recipes-devtools/python/python3-unittest-automake-output_0.4.bb b/meta/recipes-devtools/python/python3-unittest-automake-output_0.4.bb
index 07ce70531d..f16cda97c3 100644
--- a/meta/recipes-devtools/python/python3-unittest-automake-output_0.4.bb
+++ b/meta/recipes-devtools/python/python3-unittest-automake-output_0.4.bb
@@ -5,6 +5,7 @@ LIC_FILES_CHKSUM = "file://LICENSE;md5=f6f16008d9fb7349f06609329f1ab93b"
 
 SRC_URI = "git://gitlab.com/rossburton/python-unittest-automake-output;protocol=https;branch=main;tag=${PV} \
            file://0001-pytest-use-hookimpl-trylast-True-instead-of-mark.try.patch \
+           file://0002-pyproject.toml-allow-building-with-flit_core-4.patch \
            "
 
 SRCREV = "4d64324a8910ad28b3157f902c35f19fcb479bc0"
-- 
2.47.3

