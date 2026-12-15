Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.1518.1797377987972106827
 for <openembedded-core@lists.openembedded.org>;
 Tue, 15 Dec 2026 15:39:48 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=XU745SwU;
 spf=pass (domain: smile.fr, ip: 209.85.221.50, mailfrom: yoann.congal@smile.fr)
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4a7b8abe209so1095056f8f.0
        for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 15:39:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1797377986; x=1797982786; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=jfJfzm+M6Nob8O/UhNQlFsfRg04ku4BeXHkz2RZBjVs=;
        b=XU745SwUVy1F4+xuU7jaZaLOWgmqNxg8ks4qllSYNgX0S3eEcoZV0Fru7NjIWWMyL4
         x4KZh1Xmv876p1PFN34cIOG6fH0niJ7iNm+dQaH8awDDu3cqqsCzSB4bHKqN/jh0N0j7
         pK5+Rzkh/5TuU0p2hI20J6qedQn+jWzOcqCezxGhRORVVqNt1Mro+APhBIHKDjspxDvL
         0LQ90BrzwgpGo1x/zI0lb+3HWa5482ShhwoNtpz598jnPR9o+jPFfYWknJDi24X/WoCm
         aQUK+pbSM9NyscD3AocNDei1u8eYe1wnLwg3jCbepTG14tN9VhngnEGj1guWQFbVLf6/
         BC/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797377986; x=1797982786;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=jfJfzm+M6Nob8O/UhNQlFsfRg04ku4BeXHkz2RZBjVs=;
        b=DeXXkq7aO+mMQ02NhnkhqfjFPL1Xt1fXZ7Yjcj5CKzE+Ii2tU0/O1tTdthB75esVPf
         HMjAVU0/t7EJgHWd7PUX8MBvvkbkISydpwAyUUozHvaDui2yXFC/SyeJ1tS+7rqY5C5A
         OWJegGx8mYgSOaLkhbLQSfO7LVYTfbsWmSEZV+I3vBM6QrtxnAmYDQvOniI2OZCoi5UC
         EPgUpIXLfyJM8A2CSKIHf/GQBfOswnLEeomf/ixpiVRIEWuP6fu7I/Seb7cdsZFAOZr3
         8Lyfnx7Je9sV0QqRBvokbnR7OU4f4M3kSk/rr01XcpTfj/AdJtG1nKNhsg2LwjM89YUZ
         nmCg==
X-Gm-Message-State: AB4q+uHjW+kvzWfWi4/6GUV0iuhnYvS2EbLUzNMtaj+N1EBQAzxKkx2i
	WunNV9EFvJtyjX7N4eYiMfwHn0gADxssu4jIQWaer49abf3hmB6Y+GO/UOLzzbJpr7yBDqJu14L
	1/s8DZsk=
X-Gm-Gg: AZFdTZegc4YPP1BRMEZlyXgPxl9wf+yKQxV3wdbeJxEWk3YM4pvipp8guWcxBLdG7mS
	YmRk6z3kg2ZdJpv+DXn9VzrZjvWK19P4xU613Z2OxRDE94gSBdBzq58EZi5VaUazBT0T0AX076X
	0mIa6kWn1n6RabjOmJ8uGygqV+iikjKNNTw/dC21/ORz1ar7XynvZsfT9sXh+pME4L7zK8nmpC5
	uWHViI50Qyi+/TcS3IQYOHAyhgTjs2cXlZbMliMjuCY8/MPHba11Jqe/kqqGaGwJ6chv7TGBXrs
	no/dFb77pSNzyuDUdXVTQRLxNbMm+Brf775/2a5LzQ1XRHxOZHP8OKkEZ2HgaawCVbwZIUiuSLU
	13YgydFruHyzakT4PteFzOC88p7mn1W4rh3xgb8kfQ+VaIgduhQ40Th1ASWRpHw8G1SxBA3iVNI
	RRACH4+Xk4MAES17s1nliWvKeG5zk/DV5uchGZiDOsae03WT/4zHM/41sIREuRJ4Hw4WigAFgUL
	c1RpSiz6gx32rJjTdzVqXwYBTuPIGofj8/F/o8JCzRQHTLMntXJ2J6zA+OFa5NI+foPJOcszQma
	Cagk2rtebcBwUbb4/QQdWvF4eskfY4cO3iwm7VfgS3bw5lcByesCZKXrRIvY1jbVyGPTZXsVoa/
	NkxwmEUtGZXIbBF8ZeGRP5P7nHhbPyyziQ4lP78Z9cw4VMYUjiDA=
X-Received: by 2002:a05:6000:29c3:b0:493:8c32:94 with SMTP id ffacd0b85a97d-4ea5c41decdmr1055631f8f.38.1797377986504;
        Tue, 15 Dec 2026 15:39:46 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from FRSMI25-LASER.home (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5ccbf3b0sm1571071f8f.58.2026.12.15.15.39.46
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:39:46 -0800 (PST)
From: Yoann Congal <yoann.congal@smile.fr>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][wrynose 21/78] python3-mako: Ignore CVE-2026-102991
Date: Wed, 16 Dec 2026 00:38:16 +0100
Message-ID: <42761b8aff494901663f216bb18077b28ed0c1b6.1797373627.git.yoann.congal@smile.fr>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1797373627.git.yoann.congal@smile.fr>
References: <cover.1797373627.git.yoann.congal@smile.fr>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 23:39:52 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252978
Content-Type: text/plain; charset="utf-8"

From: Devansh Patel <devanshp@cisco.com>

Analysis:
- The advisory describes drive-designator traversal on Windows in
  versions before 1.4.2. [1]
- The fix switches the Template URI check from os.path to posixpath.
  Linux already uses posixpath for os.path. [2]
- Wrynose provides Mako 1.3.12. [3]
- Yocto documents not-applicable-platform for Windows-only CVEs. [4]
- Hence ignoring the CVE for standard Wrynose Linux builds.

Reference:
[1] https://github.com/sqlalchemy/mako/security/advisories/GHSA-5639-2j2p-m4mx
[2] https://github.com/sqlalchemy/mako/commit/000ed85e4e48771eff460bf4fc721fb43de80e08
[3] https://layers.openembedded.org/layerindex/branch/wrynose/layer/openembedded-core/
[4] https://docs.yoctoproject.org/6.0/ref-manual/variables.html#term-CVE_STATUS

Signed-off-by: Devansh Patel <devanshp@cisco.com>
Signed-off-by: Bastien Jauny <bastien.jauny@smile.fr>
Signed-off-by: Yoann Congal <yoann.congal@smile.fr>
---
 meta/recipes-devtools/python/python3-mako_1.3.12.bb | 1 +
 1 file changed, 1 insertion(+)

diff --git a/meta/recipes-devtools/python/python3-mako_1.3.12.bb b/meta/recipes-devtools/python/python3-mako_1.3.12.bb
index 48f660870e7..e76d7c98c95 100644
--- a/meta/recipes-devtools/python/python3-mako_1.3.12.bb
+++ b/meta/recipes-devtools/python/python3-mako_1.3.12.bb
@@ -11,6 +11,7 @@ inherit pypi python_setuptools_build_meta ptest-python-pytest
 SRC_URI[sha256sum] = "9f778e93289bd410bb35daadeb4fc66d95a746f0b75777b942088b7fd7af550a"
 
 CVE_PRODUCT = "makotemplates:mako sqlalchemy:mako"
+CVE_STATUS[CVE-2026-102991] = "not-applicable-platform: Issue only applies on Windows"
 
 RDEPENDS:${PN} = "python3-html \
                   python3-markupsafe \
