Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.1550.1797378015275947101
 for <openembedded-core@lists.openembedded.org>;
 Tue, 15 Dec 2026 15:40:15 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=Zp4kcQVV;
 spf=pass (domain: smile.fr, ip: 209.85.128.50, mailfrom: yoann.congal@smile.fr)
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bd8494ac86so12207865e9.1
        for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 15:40:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1797378014; x=1797982814; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ZBhXGH+nwWp1MXBZwu0M3j3mkLqM5H/LesoeEU0r1So=;
        b=Zp4kcQVVhe6l50KLALvG0SHluypZq2ydohQwnbaj7iPIngkg7OBx83VsLozgX15uAP
         oMZkOOvwVNFRvsfZ4rPbKvMFVwyqletnch7U+U4dpwVpUr9nin4H+Hv3oR1CKbLPXire
         J4gfc0OSPFvZWFyPRjyaLMhztvLl2iUjw8B/IgC6NEWy4wGyPnW5xEAyXYpehlTTJUAx
         dyOETthPfqESYav8HwTuMHkmABl6B/hINZ6PZ9Eaeug9Q2IpUEUDpYwINYaO1aAoBCTv
         tLYN5hX2VeQGOQp3wuz/MLGvzJZAssZEDxL28jnA0LHnKsk1qviVUvGY9ym9b0F05dkp
         XD/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797378014; x=1797982814;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=ZBhXGH+nwWp1MXBZwu0M3j3mkLqM5H/LesoeEU0r1So=;
        b=RsPR4XbHhAHbWUC6YDtx2m95ak0W3pGith0MGyHVPqiGjXamYQEyNMkCUGLWwEkLTL
         Dp1vbvrd+DblclcbBSxtdhvWoPYx/VIfI7IeRzS9SMsQLji8uu5WbByjumqVVyeLWOyH
         mcNxFA/uw0Vkn97GDgnoebnZxz9SZNAeu+g2uHKxB+k54p6pNcHVhvPICI5RLVOGyDyp
         wBpMdeLBdXeQ4CzOSwwhH0p9Ype10jGGmSW3viepJOPIbsOtlL9mg/MYpMigV2xCd14M
         zaWDlVHLwDFzL5y72NZj+nsLpFJSlERmDTp1RDdPMdQDlwkuUo3upEHO4GCPb2XNMxH0
         BMtA==
X-Gm-Message-State: AB4q+uEvwIHI95fLFbrHX2KpzoOnxQQlMNB+pl0eliwRvPG8jhqZpdNh
	jVMEOceFusu+P5oVSx2Lqw8wST3l02LG9GgKkiOsQw+I+esmbQGexp9ypQZBOQq4c7RqsSD0+p6
	3e7wpzgg=
X-Gm-Gg: AZFdTZeykoc6AdHvNPujdy6gG1RN7i1mR/T7qkeIo9WOKhkRuoxP8mCLLgBXv5Xje+M
	BAdOVAR4tcuf7aTt3kgWESGKoXCQE+R0vcNQPoVjJ6jDf6q3hemlLUGqTQQxpU1MRYyQyPiOm63
	7YiH8SpTUVstpdyn6GrRe6q4C+sjYtaoOQhRYL1n+rFuH+nyF/G7xrZniW2BfHcKNeuKVzhFllk
	ouZUpKOGqaWTgIFRcV9x8rNg4u/I8KUq+JKKNrY4AmWOPq+PkcQfKI1ASAlEh+a1BTVAAc+ombj
	xpoQbrzDIymtNz3r0ofhz3fAN/qHBNI8e6/6kz2Cq1guKUpgkoIVNP+NTC2S6fywju72zKQNRSY
	NMr7IwWm6kQsnqllTTa97WOKBhtBD9VVG4TmQnTeyC1S+YCsTJivn9qurSK2aJo2xBc2vvRWoA4
	0MUfudpMMKLncXNocbItOk6t1KJrucVUE3fZphlzYhlh1iPS3o0gX4ekXNDD7eIWhvikvFmqFFP
	M+eSajoBvKBvfu/Hz0hV0QDNz4xobnksa/V8c4a2deGlvkXLk/xzx2Mpn1nI0AfSCxgeVvD/8A/
	t+Z1J5ke93LwlpNIqP7Vn5MHRRERJPkbJGd16vwDVywCg0eICLQA2apsxH8VDtQiFvZrjDPLehW
	Bmt+2a2a/cNXSlOs7NGIuCPBw47ciuscvmoQaqvaJEFZ2hkTxag==
X-Received: by 2002:a05:600c:c168:b0:4bd:8d60:42e7 with SMTP id 5b1f17b1804b1-4bd93a17689mr8555615e9.10.1797378013957;
        Tue, 15 Dec 2026 15:40:13 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from FRSMI25-LASER.home (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5ccbf3b0sm1571071f8f.58.2026.12.15.15.40.13
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:40:13 -0800 (PST)
From: Yoann Congal <yoann.congal@smile.fr>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][wrynose 72/78] python3: set status of CVE-2026-19672
Date: Wed, 16 Dec 2026 00:39:07 +0100
Message-ID: <fec7efee3e00c741b988f9becb767ca3ea2b740b.1797373627.git.yoann.congal@smile.fr>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1797373627.git.yoann.congal@smile.fr>
References: <cover.1797373627.git.yoann.congal@smile.fr>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 23:40:18 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253029
Content-Type: text/plain; charset="utf-8"

From: Peter Marko <peter.marko@siemens.com>

CVE DB has this CVE as fixed in 3.16, backports to older releases is not
recognized.
Exact commits and their tags can be found in [1].
For 3.14 branch it's v3.14.8.

[1] https://security-tracker.debian.org/tracker/CVE-2026-19672

Signed-off-by: Peter Marko <peter.marko@siemens.com>
Signed-off-by: Yoann Congal <yoann.congal@smile.fr>
[YC: fixed a 3.15 -> 3.14 typo]
---
 meta/recipes-devtools/python/python3_3.14.11.bb | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/meta/recipes-devtools/python/python3_3.14.11.bb b/meta/recipes-devtools/python/python3_3.14.11.bb
index 1875304b9bb..d02dde9ec06 100644
--- a/meta/recipes-devtools/python/python3_3.14.11.bb
+++ b/meta/recipes-devtools/python/python3_3.14.11.bb
@@ -51,6 +51,8 @@ inherit upstream-stable-release-point
 
 CVE_PRODUCT = "python:python python_software_foundation:python cpython"
 
+CVE_STATUS[CVE-2026-19672] = "cpe-stable-backport: Fixed from version 3.14.8"
+
 PYTHON_MAJMIN = "3.14"
 
 S = "${UNPACKDIR}/Python-${PV}"
