Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.16830.1798147832912079024
 for <openembedded-core@lists.openembedded.org>;
 Thu, 24 Dec 2026 13:30:33 -0800
Authentication-Results: mx.groups.io;
 dkim=none (message not signed); spf=pass (domain: gmail.com, ip: 209.85.128.50, mailfrom: thomas.roos.1983@gmail.com)
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bbd2c5931bso20530805e9.2
        for <openembedded-core@lists.openembedded.org>; Thu, 24 Dec 2026 13:30:32 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798147831; x=1798752631;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JpjghtRyq0+OF84T3Oc0erVdSkWjsiPuo1wGz6etJH4=;
        b=oIOy0hjgeLrABJY3ANiNhctPt17LKkAQz9hsvUf36CR2LsbkNm3M4ii0O02N1QcyEo
         29l3xmRdIYjdeFmCE1wwYH4kd36bcYqzht8xhMfsEf1KeXl0AvUp7dIaEMH/R0hBbcJ6
         2IkYcGAC28R6QX9Gwt6upZye8q8X2ZzgGWtoDVJhNHZpFudnJ1YRnB9y+XsD1JE/yzXV
         Oezlt2xc6ykqwVvBwpwIiQvIOOeqFDVrIoZnK3kkKDptaPyI0P9k7DSSgoI1fDITOWr4
         rUpFVsmyfV28XBurl1ePlU0TGlkJpAAZNVmV0XQaq58PVpUse6C6GkwEq6RF3kCFJvQo
         t/DA==
X-Gm-Message-State: AB4q+uEjB6aA/+ElXEKpe0kIwfB/e7OF3iFvuPJpiG2I6HGL3mnhStU/
	prM+FDvP6ekdv9DlKLUOIgb9SZoWud9s7h7pRZOVEJxLCl7ytPBqpW6T
X-Gm-Gg: AZFdTZc1bMX3X09fqOSI5ju6+zQYRk06zZewlSh+kF9Mm6ugy1GN7vdeoMah/dEJeaf
	YZeli63OabM4giUVQ+3W9PwONS9ttZFe7W4fcd2k8C+8cQjJPPS2YX2JkzF+jzy8NhVFNwwLUUZ
	BOOIjZAJ8MRGmTyTIz1/6lSLBLPWUF5Zr71l7iVLvRRaPlh+u1KYGzRzRQdjWdQxkf7ynxkNqnS
	tf2LbvqoOwyw5/qlpeLKsHWhrENX1WXTD0pmYAd+n538cnVFB1XGHZXl4vUbRw9toD1SRm4nMsV
	dr7dMTmYw4e+VRGEDAJDGr/trlurDdeV6XOHSW1NFpeWES9zxSDEnxfpeOrmGhe4yANJXUzWItP
	5RGB3mY6g1r9/ifXY/JslGxN2MlqnCmRoXFSoi1iX805cgmgDYWgw+tcVbj9w0tp5OL+AYh6pwZ
	1Acmik2tNEwc5zQlN30MQ23KAFZg90UXpeuunQy/RpcF9BuLrQNGK7x0DTSpPjxF0A+UMPQpPoV
	2+ewLqg13+0fhCHD3r8eBjkHNJSa3P/kT9pTGwRedwM+ys28UT4/X3a0fVC0KuJJzTVyne8Qqcy
	rFGQUwWYuy0V1yl+MpT1kn1qYtskhRgsgSshP7ru1wg0IDGroh6tlqxMoi9DjcVvWr3TgamiatJ
	SV9IOeSvl3kt2TygxkSefwgNPr9RsiJbfeABiI1jdzGaxYlm/idMCc02YjN3xfbAOLRVapDXtwI
	GZKO75BYP1cLa6NkXeNul8BjPs809JyXGEJw==
X-Received: by 2002:a05:600c:4e45:b0:4bd:c9a2:a608 with SMTP id 5b1f17b1804b1-4bdcf8e4b2dmr173039795e9.32.1798147831370;
        Thu, 24 Dec 2026 13:30:31 -0800 (PST)
Return-Path: <thomas.roos.1983@gmail.com>
Received: from [192.168.0.22] ([2a02:810d:ae08:d00:49ed:8b87:61b7:5501])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5d3a5f4sm399904655e9.15.2026.12.24.13.30.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 13:30:31 -0800 (PST)
From: Thomas Roos <thomas@roosesweb.de>
Date: Thu, 24 Dec 2026 22:30:30 +0100
Subject: [PATCH 2/2] volatile-binds: order systemd-tpm2-setup after
 /var/lib
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261224-volatile-binds-order-v1-2-51e63c4a97c0@roosesweb.de>
References: <20261224-volatile-binds-order-v1-0-51e63c4a97c0@roosesweb.de>
In-Reply-To: <20261224-volatile-binds-order-v1-0-51e63c4a97c0@roosesweb.de>
To: openembedded-core@lists.openembedded.org
Cc: Thomas Roos <thomas@roosesweb.de>, 
 "Claude Opus 5.6" <noreply@anthropic.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798147829; l=1837;
 i=thomas@roosesweb.de; s=20261222; h=from:subject:message-id;
 bh=E5GMU4lSjM7TW3gZ4EX+HSdZnvFDsbhz5ru32cCCcy4=;
 b=6/Mh6zuCTgWd1xEd8hqXluNCbFCQjx+99dkW0AFy2Ckzm0P0lL7KPYPPwUk2nv2KkRivLtwUu
 C9pK9WBlWQ1BsHrlkIqshNA59ywRbdPJY44+cg+ciEVvxvQF/KYhI/b
X-Developer-Key: i=thomas@roosesweb.de; a=ed25519;
 pk=GZwKL/Qvq2KBmk/P/CZ47Z5bSM9Exb7p633PoRhVb8E=
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 24 Dec 2026 21:30:39 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253660

systemd-tpm2-setup.service writes the public key of the storage root key
to /var/lib/systemd. With a read-only rootfs it starts before the
volatile /var/lib is mounted and fails, as it cannot write there.

It is installed if systemd is built with the PACKAGECONFIG tpm2, and
runs if the system was started from a measured unified kernel image. In
other images the additional entry has no effect.

Co-Authored-By: Claude Opus 5.6 <noreply@anthropic.com>
Signed-off-by: Thomas Roos <thomas@roosesweb.de>
---
 meta/recipes-core/volatile-binds/volatile-binds.bb | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/meta/recipes-core/volatile-binds/volatile-binds.bb b/meta/recipes-core/volatile-binds/volatile-binds.bb
index 212496e014..cb70db4f17 100644
--- a/meta/recipes-core/volatile-binds/volatile-binds.bb
+++ b/meta/recipes-core/volatile-binds/volatile-binds.bb
@@ -57,11 +57,11 @@ ${@d.getVar('VOLATILE_BINDS').replace("\\n", "\n")}
 END
 
     if [ -e "$var_lib_servicefile" ]; then
-        # The random seed, the timesyncd clock file and the state of networkd
-        # are stored under /var/lib, so ensure that those services run after
-        # the volatile /var/lib is mounted.
+        # The random seed, the timesyncd clock file, the state of networkd and
+        # the public key of the TPM are stored under /var/lib, so ensure that
+        # those services run after the volatile /var/lib is mounted.
         for service in systemd-networkd-persistent-storage systemd-random-seed \
-                systemd-timesyncd; do
+                systemd-timesyncd systemd-tpm2-setup; do
             sed -i -e "/^Before=/s/\$/ $service.service/" \
                    -e "/^WantedBy=/s/\$/ $service.service/" \
                    "$var_lib_servicefile"

-- 
2.56.1

