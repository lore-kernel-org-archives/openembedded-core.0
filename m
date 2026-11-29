Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.9620.1795935956799525946
 for <openembedded-core@lists.openembedded.org>;
 Sat, 28 Nov 2026 23:05:56 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=lU6ARuRj;
 spf=pass (domain: gmail.com, ip: 74.125.82.173, mailfrom: raj.khem@gmail.com)
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38190551625so17868692eec.1
        for <openembedded-core@lists.openembedded.org>; Sat, 28 Nov 2026 23:05:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795935956; x=1796540756; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=9tMlpVz20cBUS4z/ZZnjitMY1opLOos8BERyf969ZKc=;
        b=lU6ARuRj/5tOrS0m5EKX+zKVaO9lZYuqhDOACkOLHEsXFvH13AeDRooyKTAmGQUKRy
         X0dWD2kAr0yGfXkQeWy3P3YH+DbUW9M72RDGeJLIEiBSXrJI+pQtZGGREXPPyEE9wtsa
         KRJFVzxvIpW5g3CDiB5I7pTRsj0HFcAzvugELdHEWSlQ+CUpp2Ex1u3Ch4MuzJ3hB2Fe
         at+mEji/DcgA5Ifsz16QL+hXQ22z0FrfC0l9iTuR7xbCvmnrZIKphLI4rCzXqv9kFwyU
         NBok7U1QSlEnWZTPt/Bb1l2TLY+ZQ1u0HoxZ+coX8FPEgEWh+1kVrCIlNHSomo9Q8EUA
         T9cg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795935956; x=1796540756;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9tMlpVz20cBUS4z/ZZnjitMY1opLOos8BERyf969ZKc=;
        b=GadiE3M+bTZbLl5UUYqTmLVY3nk8jQJFxuI2lIwkzKxd1pKACBaCnIgL52IPHJszSk
         guFhiFgsU+gh1QR4UzjjspwnJdRKb2VsfKFBe6+hD1TNQEetTUhhhwffNcHwnaCb7MIt
         wLqd9J/mttwwGkaoIBgx0juXh+ljeRuNozsWOmgwBw8FSJsnOUsfkpO615FVHXEpkcZ6
         R8qzGgh8JAJ1eYR2nM6X4x3jnzJrRQDOyBmqj8N6oQxD4cyuEnAy337M+sBRaOwJRm17
         YXYV1RmSnxN7cgtSoApRBZR9AXrO1CripdZuQ7aZkroGwqXvhixugkjl054YgkPQoksC
         FyIw==
X-Gm-Message-State: APuU4Z/irtPE1vWQOq8aGMsT9iNOk4sglL+F3mCUlMV+9t3944mQw/sD
	lIieRFLaAZ28PZ4yvSDEWXy+hHHCkOI49QMbyBM/x0RmD3nNZPvA6/dbTPZIT6B6
X-Gm-Gg: AZFdTZcFwyCA7riwtrMpzMqQJxifXzeSeClsuR/0APBJtJJ7y5PzSGJ19x6TmJIiE8F
	+GQqJvTpWL2iedOGO2vYqMmiNACXDJ2WCK87fJcTovoWnAo8OFcGNJtxcdyulNE47SeeP1MH63U
	kW/dz45fbK2KQvdY+lgm+g4TW3MUvAmKZqFnnp4q0UQb7KvVAWERW/kUHdQQXHVzfJ8MTYlBbrw
	UWjTgZzES6QBY3nbopSZdrYaYYCfYHzXDvpgrcOxWPRVFm7WPp1j/Q1DS2/I7FRpPQCpXQCG3gw
	d0JRULB9dq5wMxkbIVPywbpPcr67XS0CBL8liTZaDRPOyMHu0P5L+5ePG288Enpph/2MkHzNWeN
	GSKK9N1gPVsE1dOJmvgvEByEuzxoTXJcMORNuliKRmviHobtRmiAYsBu1LZ1z57URyb3eW7/N3I
	VTkSGb+UqPfy0g7I6/GrXAimrzGcG6gIFhDhcqZ/AgPw/XHSEzBdqiLyfYG1QQRFUK+p3qpPTyh
	HJugk0R3Bb5kzS9n5saMYowt763rF81a6VfEw7gKTswcDH0W9cygkt4BM9iF6Ap3ccBgOX5gZwK
	iSIUDSVBHIiK5Y/FAi8H4KSyWtitfWPvjqrW/YS+Rd65NkH2VB88EtkHUJQofKtZSuqyjUGq0a3
	dSnmeWu/5eB+CA22+F5MmpnAlafJ8fgE5mkqoiMDcvLB4E0FcIc42B+5wcOcA4yXBa/uThtT3Lg
	nDU7dxCvShjB0JDkv8Orj7t6JwG0sVJoDF042tIGyRERID8siNMRtMxW6A5+MFcGtyr583PLU/l
	3d2z+qNEQ+mYOwVD4ACgepyRJ8uIUhI4tCrsjhI87eNlIWobJrf7UzShca/JUJgRoNeAYepVaHh
	8mRo
X-Received: by 2002:a05:7301:6192:10b0:386:a7f2:88e2 with SMTP id 5a478bee46e88-386a7f28967mr22182077eec.23.1795935955989;
        Sat, 28 Nov 2026 23:05:55 -0800 (PST)
Return-Path: <raj.khem@gmail.com>
Received: from apollo.tail3ccdd3.ts.net ([147.160.63.35])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385677c371esm87725397eec.23.2026.11.28.23.05.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 23:05:55 -0800 (PST)
From: Khem Raj <raj.khem@gmail.com>
X-Google-Original-From: Khem Raj <khem.raj@oss.qualcomm.com>
To: openembedded-core@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>
Subject: [PATCH] python_flit_core: Drop upper bounds on flit_core in build requires
Date: Sat, 28 Nov 2026 23:05:52 -0800
Message-ID: <20261129070552.3072212-1-khem.raj@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sun, 29 Nov 2026 07:05:59 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251517
Content-Type: text/plain; charset="utf-8"

Most projects pin the flit_core build backend below its next major
version (flit_core <4 or <5) in pyproject.toml. With flit-core 4.2.0,
pyproject-build rejects 35 recipes in oe-core and meta-openembedded,
including python3-typing-extensions, python3-docutils, python3-jinja2
and python3-click, before flit_core is even called.

Remove the upper bound on flit_core from pyproject.toml before
configure, so the flit-core we ship satisfies these requirements.
Projects that still use the [tool.flit.metadata] table, which
flit_core 4 removed, need their own fix.

AI-Generated: Uses Claude Code
Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
---
 meta/classes-recipe/python_flit_core.bbclass | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/meta/classes-recipe/python_flit_core.bbclass b/meta/classes-recipe/python_flit_core.bbclass
index cb40ab0faf..ea37630746 100644
--- a/meta/classes-recipe/python_flit_core.bbclass
+++ b/meta/classes-recipe/python_flit_core.bbclass
@@ -8,6 +8,20 @@ inherit python_pep517
 
 DEPENDS += "python3-flit-core-native"
 
+# Many projects pin flit_core below the next major version in their
+# build-system requires; pyproject-build then rejects the flit-core we
+# ship once it is newer. Drop the upper bound on flit_core there.
+python_flit_core_relax_requires () {
+    if [ -f ${PEP517_SOURCE_PATH}/pyproject.toml ]; then
+        sed -i -E \
+            -e '/flit[_-]core/s/,[[:space:]]*<[[:space:]]*[0-9][0-9.]*//' \
+            -e '/flit[_-]core/s/<[[:space:]]*[0-9][0-9.]*[[:space:]]*,[[:space:]]*//' \
+            -e '/flit[_-]core/s/<[[:space:]]*[0-9][0-9.]*//' \
+            ${PEP517_SOURCE_PATH}/pyproject.toml
+    fi
+}
+do_configure[prefuncs] += "python_flit_core_relax_requires"
+
 python_flit_core_do_manual_build () {
     cd ${PEP517_SOURCE_PATH}
     nativepython3 -m flit_core.wheel --outdir ${PEP517_WHEEL_PATH} .
