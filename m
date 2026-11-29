Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com [209.85.216.51])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.17990.1795980087484004270
 for <openembedded-core@lists.openembedded.org>;
 Sun, 29 Nov 2026 11:21:27 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=fnrCdGOO;
 spf=pass (domain: konsulko.com, ip: 209.85.216.51, mailfrom: tim.orling@konsulko.com)
Received: by mail-pj1-f51.google.com with SMTP id 98e67ed59e1d1-3b439e37813so4970743a91.3
        for <openembedded-core@lists.openembedded.org>; Sun, 29 Nov 2026 11:21:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1795980087; x=1796584887; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5t1lAqOJsBLai/YxSUj6khl+wbImTsFfXNCg7RKN+m4=;
        b=fnrCdGOOkxLSZ5DkI0uM3XvQv8zDPOJFKt/QmRGCkHreQgPfr5RDiva6HPjImgM0cL
         N5jPwziZJqy3QSSg6JPbJWweZg2iPxtHKqJ9SBvnH+Bvgxf8OJYD7fhxuT38SLlEa+Hf
         4Emr71ShsDfxPBisUi6H4cVSbdtVDjsyzkYSY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795980087; x=1796584887;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5t1lAqOJsBLai/YxSUj6khl+wbImTsFfXNCg7RKN+m4=;
        b=K6Ct3HA0ud+/cp/m+1OWekaqmeRfIbz2uN4+h1pzHjvOV0cuUKdC4ZvTgV7WrRNfsZ
         xGirr0y9kW9G7DEbYxDtcJ9EcPN5UR316CBsFnaVHzjAc96zKuW4g5wOORqL1iLmDQ4b
         sXnE667HN0FKmffu9ZlDUJ4XhIgnEkr29R/TaF/0Jc3iix5+EE1dFzP+OjSvxeg47EGe
         39pvGpgwE68FZsM5Qp23T3yr9a08q2dFUQCFrGfjQgoao44OB9IxsoLbFc25x3EwT2v9
         ec2aYdu15+g7fHcPEYwf6BAKzHljDRGiy5rTn0lj5cHdaS3YhoP17/mBZr2R7r1RaqjC
         TVSg==
X-Gm-Message-State: APuU4Z8S0PhklRYH3vgP0Mhk47OtD0XCNAqWNlQ8coluqwwtqGab+1Ur
	/GoDabhMYM6HRR1Y0odQPNYPMwXmOgf6kVwDhXCN9IT49RGIbUiyYm8zCnZ/mGo4gXUki/JV3RK
	UDZV8AoI=
X-Gm-Gg: AZFdTZdzctTk0g33IOcmvWadEn98OQFnlVVSUWGO4ucqe1e39ErTs5wBJY2ls4b/vbs
	cuXaYfZ5e1veJju9YXzwneFZlO9NCMzXsNWkV0Y2RCcBS1tUb2/g+JagywomaRRge4c5Uts7Chz
	t608CPM8kf4Byu3CLRBAySK79XkFMzJiebZdzFB86wRw3L8jaTrdA27yDsiQO/ZfzuJh/nDV58W
	0iYuaw4Tf6P9+Uq3cPSRWa/AlSFf4XhEfdQ1nGgrn9AQNQVqX4j6SDmqZctgTBu/pM68FPGo7dx
	UXaUs1DDdgw7tk7BGpRSsxHCUXEXlM8XXGcUL6suz91QAPhoCMtrh2uI887zJwPDPF0rMi4UQ/c
	1Xq24jGeoiSLuppJvKqmmPaOHzsyJuz+dpb2nHaBUTlsUHhqQKFqnnTo7RmHo8UuGMUMLPX652a
	QZZmXO1i21YTHExrnzuz1OQsx8Abk7+A+3cobCSAo4BdF7d9xPw+yNx2j/JZfv2xRbLqN1HKu9k
	e2BMMZ9aWnD0et1Ifi09xNFqwRmALaUYJodJdk7UK2TkYCuX7JR2XcbtAXpkTU8q1Im1Y+WQs00
	FU67dhJyMO2qkTwwbHv3S6UzdlbBPFoY0+hs6Bsk8iO+odR412uuDAG9MGEPHjG5r1XN+GV3cve
	GYy+ZuoV8W3VsmW9W2DG1ydO9EIn+AChDiS7daUILykULZJXI//ECbEgSoGQxp/YZYqrpva3QzM
	AWCYyJ6mNuk94=
X-Received: by 2002:a17:90b:1646:b0:3b5:35eb:5ea2 with SMTP id 98e67ed59e1d1-3b535eb6010mr8855937a91.0.1795980086849;
        Sun, 29 Nov 2026 11:21:26 -0800 (PST)
Return-Path: <tim.orling@konsulko.com>
Received: from localhost (c-24-20-171-118.hsd1.or.comcast.net. [24.20.171.118])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b41ad46ef5sm49054057a91.8.2026.11.29.11.21.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 11:21:26 -0800 (PST)
From: Tim Orling <tim.orling@konsulko.com>
To: openembedded-core@lists.openembedded.org
Cc: Tim Orling <tim.orling@konsulko.com>
Subject: [PATCH 02/11] python3-coherent-licensed: allow building with flit_core 4
Date: Sun, 29 Nov 2026 11:21:05 -0800
Message-ID: <20261129192114.12997-3-tim.orling@konsulko.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261129192114.12997-1-tim.orling@konsulko.com>
References: <20261129192114.12997-1-tim.orling@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sun, 29 Nov 2026 19:21:30 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251537
Content-Type: text/plain; charset="utf-8"

Relax the flit_core <4 build requirement to <5. The project already uses
the [project] table, so nothing flit_core 4 removed affects it.
coherent.build writes the pin into the sdist, and has no upstream change
yet.

Tested by building with flit_core 3.12.0 and 4.2.0.

AI-Generated: Uses Claude Code (Claude Opus 5.5)
Signed-off-by: Tim Orling <tim.orling@konsulko.com>
---
 ...toml-allow-building-with-flit_core-4.patch | 23 +++++++++++++++++++
 .../python/python3-coherent-licensed_0.5.2.bb |  1 +
 2 files changed, 24 insertions(+)
 create mode 100644 meta/recipes-devtools/python/python3-coherent-licensed/0001-pyproject.toml-allow-building-with-flit_core-4.patch

diff --git a/meta/recipes-devtools/python/python3-coherent-licensed/0001-pyproject.toml-allow-building-with-flit_core-4.patch b/meta/recipes-devtools/python/python3-coherent-licensed/0001-pyproject.toml-allow-building-with-flit_core-4.patch
new file mode 100644
index 0000000000..c2f6e0bb30
--- /dev/null
+++ b/meta/recipes-devtools/python/python3-coherent-licensed/0001-pyproject.toml-allow-building-with-flit_core-4.patch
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
+index c313bf8..36b1be9 100644
+--- a/pyproject.toml
++++ b/pyproject.toml
+@@ -1,5 +1,5 @@
+ [build-system]
+-requires = ["flit-core >=3.11, <4"]
++requires = ["flit-core >=3.11, <5"]
+ build-backend = "flit_core.buildapi"
+ 
+ [project]
diff --git a/meta/recipes-devtools/python/python3-coherent-licensed_0.5.2.bb b/meta/recipes-devtools/python/python3-coherent-licensed_0.5.2.bb
index 6bb6629a01..761dcd25fb 100644
--- a/meta/recipes-devtools/python/python3-coherent-licensed_0.5.2.bb
+++ b/meta/recipes-devtools/python/python3-coherent-licensed_0.5.2.bb
@@ -6,6 +6,7 @@ HOMEPAGE = "https://github.com/coherent-oss/coherent.licensed"
 LICENSE = "MIT"
 LIC_FILES_CHKSUM = "file://LICENSE;md5=1aeae65f25a15b1e46d4381f2f094e0a"
 
+SRC_URI += "file://0001-pyproject.toml-allow-building-with-flit_core-4.patch"
 SRC_URI[sha256sum] = "d8071403ce742d3ac3592ddc4fb7057a46caffb415b928b4d52802e5f208416d"
 
 inherit pypi python_flit_core
-- 
2.47.3

