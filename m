Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.1501.1796235372653979760
 for <openembedded-core@lists.openembedded.org>;
 Wed, 02 Dec 2026 10:16:12 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=vFA6JNZ7;
 spf=pass (domain: gmail.com, ip: 209.85.128.54, mailfrom: martin.jansa@gmail.com)
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bb9d8e8e90so103076355e9.3
        for <openembedded-core@lists.openembedded.org>; Wed, 02 Dec 2026 10:16:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796235371; x=1796840171; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=lbMm/saWSMvg389eu1qOKQ+AWZfBi4+ttylrt8c7vLE=;
        b=vFA6JNZ7/2/3mF5PQ/3aDhe5z2lZXPMG+gxNONwjNLC7d6vx8631SC2Pq32EhMheRN
         wJqzZR+aK5Mtmt+3WSwZE2o2I48L2QiWzk3Kxlbv8nME6TiZ48d1sYnwbUzbqask8fG2
         aNCIIAW/ouVKgW7r+5Ygc2tj8/u9muuVmPCTtIYlMKDsu7UrwvX457U08Uw4TUESUQUW
         vTu6monaPEbUi2iJXV8Y3HVK3SZvxYLK/Ooo7P0V3DaqGS2Z8ZZVaKT5noXhtBqUjSRT
         z4TPz8JAF6OdjF2S2PEAbZeA5gNa3Svsm3GfqszBSGoUCWPGizO/NT4qYqaq4svZZnKa
         DGFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796235371; x=1796840171;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lbMm/saWSMvg389eu1qOKQ+AWZfBi4+ttylrt8c7vLE=;
        b=r9k8YAj+vMtpYZ0PCO1v+WNTIlcYm5nMJ7HCDj2bhjKt+O1fK5Q7V3VQBPbQY1zZ+t
         qDt3DVpLce9eGrgSL/Ebdpksef0qO6i5O/gO5pNoupe+cCU6vymjTHs0b0Ur3S4GwLvp
         Tc2cbPphTJMQ1jiF5nz1nJb3sVOyC5d9+tSOleLUPxdr8Ax/xYq7fREpSXDpZudmRwuI
         kZ8aP+nX+wHet2clWpAd5RcKrlTK0VJw+JGSw3tkyinWnZ24rYZQOZjx7z8K/pBCgGqV
         FXAUz9HDjSlvELz5jix9Qh3pr3HMXyeIOf+tVDQp1o2NDVgslPtJpknE6PL/RY4gk3Or
         7AiQ==
X-Gm-Message-State: APuU4Z+PNxcp4+gVEdNDxYtmDdOFneQcQy6P7+wH7KhfqotwrlxYVlXq
	zEzNrg87PTh/ot5a2/90M9u/iwCqjQUkt21Qny3IzDrODXFHIuZdg7L+A0Hbdaks
X-Gm-Gg: AZFdTZdednMJkrCkUWXCN8wzEQY0d8T1T45vs5hLawJL3xHblIwOiPNqWd0C0kkkKLq
	SR/YkdyBSAH5sT/bg0cjLuD7UA0j1l6gskWCFHwhgsy+FvZNeWqPJiy/vKg02NxKzlpflIsNogE
	BecuVDtmT9tETm0+v9qAc7lQ5oEA3d+R1DA8BUTo+7/klZpVyJ5RDEkSkF7RdZg0mmBzdxvhyT+
	vXtZt+Q1EtI2vvxNpTeZls1RYgsaZMX0tquP/aiufo88FdNyRu5QoL3sNB1iiipsck51N2R0NEX
	XXPRa+vn3bE+uu/gxJLC7ulLAHmQaJK51XcVUuj7mbEQHjeqDszc0i3FDQQ7rh69mCZ3dQEPhgB
	WZKO2VdDV6dW0+UvW2BBZcjO9dyiBJD9TbXNLP4SWkHwVHbzNaUN8RtK/vXFA0MTlmk1YqvNUHb
	u/SvKGrYQf1TOeS3V7PGYfTzWRc6c2Cyg5ZlUHbyOT0L+l1GbtI2sbXZzlDSWMLJvtaxJnqekgA
	YRE3Om2RJB9o4PxbGwvgmrERR9KygHNoqamNFWjIkJger8x3rKvLM1UjpOAwY98fJMZ1EDXylGQ
	RCDPq32QIUxrfQPVXBFNqw8s+uSWfsx6AG94sV82fUAekAdwR1BVXyKvwe1j2SxzqJXYZ22T/eb
	RntSBm3KQFg==
X-Received: by 2002:a05:600c:4753:b0:4a1:cfa7:e968 with SMTP id 5b1f17b1804b1-4bb8880c73emr836751665e9.21.1796235370962;
        Wed, 02 Dec 2026 10:16:10 -0800 (PST)
Return-Path: <martin.jansa@gmail.com>
Received: from localhost ([109.238.212.54])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6bb989e3sm80974201f8f.52.2026.12.02.10.16.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 10:16:10 -0800 (PST)
From: martin.jansa@gmail.com
To: openembedded-core@lists.openembedded.org
Cc: Michael Halstead <halstead@happypunch.com>,
	Michael Halstead <mhalstead@linuxfoundation.org>,
	Richard Purdie <richard.purdie@linuxfoundation.org>,
	Martin Jansa <martin.jansa@gmail.com>
Subject: [scarthgap][PATCH 1/2] yocto-uninative: Update to 5.2 for glibc 2.44
Date: Wed,  2 Dec 2026 19:16:01 +0100
Message-ID: <20261202181602.3345296-1-martin.jansa@gmail.com>
X-Mailer: git-send-email 2.56.1
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 02 Dec 2026 18:16:14 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251851
Content-Type: text/plain; charset="utf-8"

From: Michael Halstead <halstead@happypunch.com>

MJ: Please notice that i686 support was removed with this release.
    We're not aware of anyone still building on i686 BUILD_ARCH.
    If you're using i686, you need to configure it to use 5.1 version as in:
    https://git.openembedded.org/openembedded-core/commit/?id=3ff9dac5f8f001e33cfb1bdf0037882a2a20e4a8
    just in your distro layer (and you can use UNINATIVE_VERSION:i686
    override instead of forcevariable to use 5.1 only for i686 and default
    5.2 for other builders).

Signed-off-by: Michael Halstead <mhalstead@linuxfoundation.org>
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
Signed-off-by: Martin Jansa <martin.jansa@gmail.com>
---
 meta/conf/distro/include/yocto-uninative.inc | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/meta/conf/distro/include/yocto-uninative.inc b/meta/conf/distro/include/yocto-uninative.inc
index d97c96f631f..d3beb081955 100644
--- a/meta/conf/distro/include/yocto-uninative.inc
+++ b/meta/conf/distro/include/yocto-uninative.inc
@@ -6,10 +6,9 @@
 # to the distro running on the build machine.
 #
 
-UNINATIVE_MAXGLIBCVERSION = "2.43"
-UNINATIVE_VERSION = "5.1"
+UNINATIVE_MAXGLIBCVERSION = "2.44"
+UNINATIVE_VERSION = "5.2"
 
 UNINATIVE_URL ?= "http://downloads.yoctoproject.org/releases/uninative/${UNINATIVE_VERSION}/"
-UNINATIVE_CHECKSUM[aarch64] ?= "4166237a9dabd222dcb9627a9435dffd756764fabf76ed7ef2e93dc2964567ad"
-UNINATIVE_CHECKSUM[i686] ?= "761502cc9aef4d54d0c6fe9418beb9fdd2c6220da6f2b04128c89f47902ab9ae"
-UNINATIVE_CHECKSUM[x86_64] ?= "2b63a078c26535e0786e87f81ae69509df30f4dce40693004c527bd5e4ab2b85"
+UNINATIVE_CHECKSUM[aarch64] ?= "8cf46c7ba75ebb1863fd6b74cf7d7ab910a3e99de4f01b1e9490babf8e6b9e05"
+UNINATIVE_CHECKSUM[x86_64] ?= "1a2749c1379fd9f60ea3c82f1bf4844924d5a99117b74a70c57036e94e2379d4"
