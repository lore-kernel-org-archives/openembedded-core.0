Received: from mail-pg1-f172.google.com (mail-pg1-f172.google.com [209.85.215.172])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.17991.1795980092149210626
 for <openembedded-core@lists.openembedded.org>;
 Sun, 29 Nov 2026 11:21:32 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=g1WcqtS/;
 spf=pass (domain: konsulko.com, ip: 209.85.215.172, mailfrom: tim.orling@konsulko.com)
Received: by mail-pg1-f172.google.com with SMTP id 41be03b00d2f7-cde1479f76fso5090128a12.0
        for <openembedded-core@lists.openembedded.org>; Sun, 29 Nov 2026 11:21:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1795980091; x=1796584891; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=y4qM4eVLJR6V9phsC4hXXVDk4ERPWAp+NyjaS7uKE8o=;
        b=g1WcqtS/yZp/MB5swL8ror08GcLlteBBb0vrS7rgYC1UswfeC2/8koAzxBILj/vHNc
         jWOodggKJ3C+3tVWphJrVNNLqHcXPC45wSz41IAjzux6QClwPz3ciImGQr8gBQcCN733
         cy8p7G+lDLP0WmtOlA6RO1+FfcXYNUfJCvP1U=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795980091; x=1796584891;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=y4qM4eVLJR6V9phsC4hXXVDk4ERPWAp+NyjaS7uKE8o=;
        b=AwE+1yS56BD4VZyc5LmLDuAYyBrXkVN7FId6YQ6yydM5C1XstdE6IJzHhD452pZ44f
         bUoPbJQM3JGk7qZ70D5KASVdsTvQ4xbRwPkjnrsJP+5IvKnMajgotXOMedcVhAACBGgf
         dGYUKjRLmUVyKLn4DHqLPdhKz/LiJnRQoE2dZlQxbnBOLtlKi2ezsrl8u+IqmQXTq0iP
         V22qLxcQA1jCm3AN2DpeZPMsVcXKQ1ePou1JHZDDKjwp0+OlGoFw6i3t4EyEUEWy0J39
         DRd+9cnnWGOx2o8BLQSSYVoUST6NrLxBJt7/F5++Z8CooOVEePJjzz3znhhn10GxytkB
         wEew==
X-Gm-Message-State: APuU4Z9M7j9vkHmjMOzT4jhdBgVKXqs92Hrc227wa+eNo5l7Aagu8A31
	t/N+9o6XQ8p4Av5YJpWLZVDht+eN1qZlHeYoAR855ivkBuuWspFohjL2pFWsuNZUorzQb4KxpsK
	FChlD
X-Gm-Gg: AZFdTZeW7jTZM2NZ5oqyLB4RHNtcLnXVsElkmwzn07dF7kdvmFNo1dbjUl0S1JMxpCX
	r0uLwTh53jsvT1Llx2rbvkbjYsQM+vKjCFg4J73TnD6pMxCvVkzM9b+ED7Ame0zeVQyaWWeiXKG
	AAKf4ZBo5ocQI4f/03bNfI/1BwDhHvFW9Ixp+ewKPee13iiD6q5vqEd0A/sMsFHBO0dtV6LH8eM
	FWEwxJS4wA7qzDIAV+3hYYhLm5Y1alrU8eJaZwzCaoprVeIfE6MAvzbyCB/jHi7PaCVBgAOfFVQ
	aFoXYJHHbldNqWxDTgv1wSRHGsxGUC3GbXtXd1JFkPM94tNd/crXjAY4mY/XAUFWVMzUozHCUne
	lNPLhoWPfgTIcO4pd7InzklBt/K5Evr1Nu6rAfmdkeNZUp988mxLYv+z8nzIxGu7vEWL2W5Ga3a
	9CZumRsBpTi0xzJfJ4V9nswjOyjPOzkzod2c4MKbcQvGY24rS2U6bg8I4KE3iMO8VtaCHZ1GmOj
	CFc6vHiqQ122+WzNmPRlek8hCb1oc086AawwFxSlUPPCTbl3Z5ddUAGtnfMd7IevsAEoIgCPY4s
	DhrckntEkA/2HyYEPdyOPOG8crLP4OABUczP+FkLxkn6gtGpx1bcXxyZ3mOG+Q/814hQ6NwM47L
	Bx/CUsiyy8NiR5yc1GXYYoZ1QdnCvJ38Nu1NxsFDYCGY1TPRVF6XhJpJf85MJEJVXz/TGBhFY29
	ynotlq2rxvf9w=
X-Received: by 2002:a17:90b:380e:b0:3a6:e99b:bbdb with SMTP id 98e67ed59e1d1-3b41c9493ccmr31206893a91.50.1795980091567;
        Sun, 29 Nov 2026 11:21:31 -0800 (PST)
Return-Path: <tim.orling@konsulko.com>
Received: from localhost (c-24-20-171-118.hsd1.or.comcast.net. [24.20.171.118])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde6d028a54sm15284063a12.18.2026.11.29.11.21.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 11:21:31 -0800 (PST)
From: Tim Orling <tim.orling@konsulko.com>
To: openembedded-core@lists.openembedded.org
Cc: Tim Orling <tim.orling@konsulko.com>
Subject: [PATCH 04/11] python3-jinja2: allow building with flit_core 4
Date: Sun, 29 Nov 2026 11:21:07 -0800
Message-ID: <20261129192114.12997-5-tim.orling@konsulko.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261129192114.12997-1-tim.orling@konsulko.com>
References: <20261129192114.12997-1-tim.orling@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sun, 29 Nov 2026 19:21:40 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251539
Content-Type: text/plain; charset="utf-8"

Relax the flit_core <4 build requirement to <5. The project already uses
the [project] table, so nothing flit_core 4 removed affects it. Upstream
declined the same change, as for the other pallets projects.

Tested by building with flit_core 3.12.0 and 4.2.0.

AI-Generated: Uses Claude Code (Claude Opus 5.5)
Signed-off-by: Tim Orling <tim.orling@konsulko.com>
---
 ...toml-allow-building-with-flit_core-4.patch | 25 +++++++++++++++++++
 .../python/python3-jinja2_3.1.6.bb            |  1 +
 2 files changed, 26 insertions(+)
 create mode 100644 meta/recipes-devtools/python/python3-jinja2/0001-pyproject.toml-allow-building-with-flit_core-4.patch

diff --git a/meta/recipes-devtools/python/python3-jinja2/0001-pyproject.toml-allow-building-with-flit_core-4.patch b/meta/recipes-devtools/python/python3-jinja2/0001-pyproject.toml-allow-building-with-flit_core-4.patch
new file mode 100644
index 0000000000..1edb526ae1
--- /dev/null
+++ b/meta/recipes-devtools/python/python3-jinja2/0001-pyproject.toml-allow-building-with-flit_core-4.patch
@@ -0,0 +1,25 @@
+From: Tim Orling <tim.orling@konsulko.com>
+Subject: [PATCH] pyproject.toml: allow building with flit_core 4
+
+flit_core 4 only drops features this project does not use (the
+[tool.flit.metadata] table, sdists from VCS and --setup-py), so
+raise the upper bound to <5, as the flit 4.0 release notes suggest:
+https://flit.pypa.io/en/stable/history.html#version-4-0
+
+Upstream-Status: Denied [https://github.com/pallets/jinja/issues/2232]
+AI-Generated: Uses Claude Code (Claude Opus 5.5)
+Signed-off-by: Tim Orling <tim.orling@konsulko.com>
+---
+diff --git a/pyproject.toml b/pyproject.toml
+index a7cfa7f..8a29a8a 100644
+--- a/pyproject.toml
++++ b/pyproject.toml
+@@ -33,7 +33,7 @@ i18n = ["Babel>=2.7"]
+ jinja2 = "jinja2.ext:babel_extract[i18n]"
+ 
+ [build-system]
+-requires = ["flit_core<4"]
++requires = ["flit_core<5"]
+ build-backend = "flit_core.buildapi"
+ 
+ [tool.flit.module]
diff --git a/meta/recipes-devtools/python/python3-jinja2_3.1.6.bb b/meta/recipes-devtools/python/python3-jinja2_3.1.6.bb
index 0d06b962a1..3d586843a2 100644
--- a/meta/recipes-devtools/python/python3-jinja2_3.1.6.bb
+++ b/meta/recipes-devtools/python/python3-jinja2_3.1.6.bb
@@ -4,6 +4,7 @@ HOMEPAGE = "https://pypi.org/project/Jinja2/"
 LICENSE = "BSD-3-Clause"
 LIC_FILES_CHKSUM = "file://LICENSE.txt;md5=5dc88300786f1c214c1e9827a5229462"
 
+SRC_URI += "file://0001-pyproject.toml-allow-building-with-flit_core-4.patch"
 SRC_URI[sha256sum] = "0137fb05990d35f1275a587e9aee6d56da821fc83491a0fb838183be43f66d6d"
 
 CVE_PRODUCT = "jinja2 jinja"
-- 
2.47.3

