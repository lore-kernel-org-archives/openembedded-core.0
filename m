Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.8377.1796855568418051670
 for <openembedded-core@lists.openembedded.org>;
 Wed, 09 Dec 2026 14:32:48 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=fWwpzlyP;
 spf=pass (domain: smile.fr, ip: 209.85.128.46, mailfrom: yoann.congal@smile.fr)
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bb69f5b161so9838715e9.0
        for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 14:32:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1796855567; x=1797460367; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=KsB3FjRmG3TkMi2k6eelIs/hnBE56irkZjyk/udbyx8=;
        b=fWwpzlyPUnrrjOdLoPLofOMSND29ETmnWyigOqe6bh4K2vKmP4NagBmXuPAWkajbO+
         Ce9vZAEAdMn0bJBd+6gplZqc/rXcuvhEjXz9+UCSnqoj0l3ju17OaaRU89d+xgw0h6ca
         XdZfdM8ncJlzeRDkHoMx3nP+U7+EH+Yc5V3CFQTnlyvBvAUexkycPX7vUsg6lKMlv9SX
         F68vORILONSdgMT2KdURCMAXbTJpdeyEvzvZVeiAxvk+EMAhtd3a6X5/9IjIYoZlwIgl
         DkmzCUtFQE5c270kUgjX5B5oeypRvPBM2DM2MTDpsp73PzolX1xOjsCJmNEitycQ3OPO
         ny9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796855567; x=1797460367;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=KsB3FjRmG3TkMi2k6eelIs/hnBE56irkZjyk/udbyx8=;
        b=SiGDc5ch+Fck7EFv8bdivplj6XNw1tp/NbnoX996VjVDnwBvUfSY4yW6VnzELULu0V
         Fy2sdV4qZCjbp0Xc0Wmc+2Akwt3x7o2HKGEPptz87W9IRwdZIy0jk0PgzwNVUuPUQpDX
         WHVEiIP5o6ouC0+x9ftV6m04slsY5wQMt/yi7bYWi3bAjDW42k2rZESztv4Ge3IExgpI
         udwzzIlYjLGrF2YusR8LCs+49jDN/hLRhqen19evAxAJPEnOvm9PkvNXmNcaPz7Q0w0O
         Ti81wiTgGotKKikxOUN4qoy+H7PEBhA+pQUPVL+CAHZw5hDHIv+Qlsu/wZxODqBB37YT
         FBIQ==
X-Gm-Message-State: APuU4Z9K3/HEvrj6Er/vWCOpX0wHzsKFHqcnwyrl4+XmzFRXlCmcdQ8s
	A3uhSSPYgI+DJ2XJPCvmRzwPyvG4hRUjorBCn7euk929MTSEUrGymK7LXdMT4IGVPxX3F5vQaC8
	sNfaPax8=
X-Gm-Gg: AZFdTZewBIXY3cs/wGfCnW2FCLBt6cJEFd8kdQjC9MWUI/qLeHvWEkSF1tmAxFZbagu
	L742oiz4LrpN6esd92PPFn+9+IzAs0fApaZy+2yEaQ4xDu/MILIVxUbis1tiH4VqVvv+Bq5s8Xn
	tx/Fy6w4WPb7LXnavBN3ZfiG8f8LRQl2DIULu1A7jQtFmCQ54zv3RXUjxX5IvA/NKiAaGTDKBS2
	c8j6kLlKC8Yb2UguDwzk98035+qkOo9pPnlhNMWNdh7lmrHbSInZEriHkcb+T2PF3jGJJGrwT1J
	ap/XVEu7MDqBK6KSL+F5PSQa2Od0VJvswVWeqdTuCK8CGfJDzQhkSzYV7XJMWYtXLFZfSiAO0sI
	TLBvexs7Eya7XBbip9HirJ9tq/+wvlsb3co0SFO+Dcrks/+Y6G32R/nN/cOrYVYiqmWkYFbqYy1
	P7wOj7nKrYDfhetkiDL9FBUVaAVPRs1xaXWh8eeTJWRYXi6OBKOAn9GsJfzqv8L9p9lWFqHX8l5
	h7ndvd8+cy1wL89TVk0pVIHY7Wh9Yf25rWAKRqH7jTIiq/p6UtNc6pC9xuESLd0MalymU9TyaXa
	jI2WUCmpVE7kXcGKEfJ+HxtvA82IHWxEoB+UwxR1jB1qRytnYhTgHZwWmC5mdFJG0+rojlVHTI+
	Hwwqh7AIMXUChRtnUOCfQ3pPxqkCP
X-Received: by 2002:a05:600c:314a:b0:4a1:e00b:a10b with SMTP id 5b1f17b1804b1-4bc0ed14c47mr73159525e9.7.1796855566952;
        Wed, 09 Dec 2026 14:32:46 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from FRSMI25-LASER.home (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1a981011sm6222315e9.1.2026.12.09.14.32.46
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 14:32:46 -0800 (PST)
From: Yoann Congal <yoann.congal@smile.fr>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][blacksail 18/76] apt: upgrade 3.0.3 -> 3.0.4
Date: Wed,  9 Dec 2026 23:31:19 +0100
Message-ID: <d7f71de851e51a03538b3a6af43ab0430df19fb7.1796836614.git.yoann.congal@smile.fr>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1796836614.git.yoann.congal@smile.fr>
References: <cover.1796836614.git.yoann.congal@smile.fr>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 22:32:58 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252424
Content-Type: text/plain; charset="utf-8"

From: Ankur Tyagi <ankur.tyagi85@gmail.com>

Changelog:
https://metadata.ftp-master.debian.org/changelogs/main/a/apt/apt_3.0.4_changelog

Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
Signed-off-by: Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
(From OE-Core rev: 203c161188764e57677758e4d0cc7951428a208a)
Fixes CVE-2026-109518.
Signed-off-by: Peter Marko <peter.marko@siemens.com>
Signed-off-by: Bastien Jauny <bastien.jauny@smile.fr>
Signed-off-by: Yoann Congal <yoann.congal@smile.fr>
---
 meta/recipes-devtools/apt/{apt_3.0.3.bb => apt_3.0.4.bb} | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
 rename meta/recipes-devtools/apt/{apt_3.0.3.bb => apt_3.0.4.bb} (98%)

diff --git a/meta/recipes-devtools/apt/apt_3.0.3.bb b/meta/recipes-devtools/apt/apt_3.0.4.bb
similarity index 98%
rename from meta/recipes-devtools/apt/apt_3.0.3.bb
rename to meta/recipes-devtools/apt/apt_3.0.4.bb
index 393008f05e5..c56819f0990 100644
--- a/meta/recipes-devtools/apt/apt_3.0.3.bb
+++ b/meta/recipes-devtools/apt/apt_3.0.4.bb
@@ -23,7 +23,7 @@ SRC_URI:append:class-nativesdk = " \
            file://0001-Revert-always-run-dpkg-configure-a-at-the-end-of-our.patch \
            "
 
-SRC_URI[sha256sum] = "5b5f6f6d26121742a83aa80d4ed0eb0c6ce9bea259518db412edefd95760e4ef"
+SRC_URI[sha256sum] = "e853aec49afbe520ebcd4dbcbc98e1c55262c6bf1c119cf43e6aec69752443c6"
 LIC_FILES_CHKSUM = "file://COPYING.GPL;md5=b234ee4d69f5fce4486a80fdaf4a4263"
 
 # the package is taken from snapshots.debian.org; that source is static and goes stale
