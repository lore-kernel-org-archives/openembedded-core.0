Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.16769.1798147832347905858
 for <openembedded-core@lists.openembedded.org>;
 Thu, 24 Dec 2026 13:30:32 -0800
Authentication-Results: mx.groups.io;
 dkim=none (message not signed); spf=pass (domain: gmail.com, ip: 209.85.128.50, mailfrom: thomas.roos.1983@gmail.com)
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so27108475e9.2
        for <openembedded-core@lists.openembedded.org>; Thu, 24 Dec 2026 13:30:32 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798147831; x=1798752631;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mmFzWLEvx3Pctd7R5PdaLi9mIyM3qkYIr0aCW7PZUFw=;
        b=TPIVfJynZBHqQIxrCzQxwbO0Hz5uscls1LMD5UsagyDqw9rr6RgnEbgY/2iWh8MCpk
         RehtpMF5zIEI/JOlXWP+MESmgxgNTbHY5jYkY/oy+02fq9qy/tRzCjco/6cqAEK8qkgv
         RPRIXy9dMajlKmKw/8+q7d/LujV2lSlIEv1J6D9X0cR43NSIg6yZDxBTfxxJImnIDHD6
         0kZLftSOzKtyUv3EkBKenmhsGCtKDQPhN13ILepBq4KAR5ORxeVLvDLJG3v0658FMGRz
         K+rKWL37rmJzlkMyFegI5VdsoBvYOkTlll2ggN5SqAlQe6WGK5Bk+brcRX6OC7HoyoiL
         ypvg==
X-Gm-Message-State: AB4q+uEK+qFDRAAtbzY0/VkMytT48GOSDeexWAFnK1ovIvRUZ6TNtN8v
	G/FEePUDBIsG+k/JiH9/09DZrSVrPLWcVni9Rdc9ZYeeyQVusM3oxVpt93aMMAQjvpM=
X-Gm-Gg: AZFdTZfUclJNmeED8NPNsP3/rQX6U2w5RwfQSC24pwqTM8MsvNORbVdKqS4TKOmPNRj
	hrdGQVhoijc4g8jsdSCLiGHxBnIUaETQmZZK5KCRyN+7gG/7vR4dAdulcnhpPmb4gegKt2NcthF
	OlxnQdyX4xsVFa6I5lQB2LW9qZFwZ2bEbkxsZbODAAA9dRVJNpan5G6uFE3lE1HHcOEpEo0BfEh
	N5rBn2+Rvs3Qy+wgNf8MMo02j+w8pGBAZiUZ9Glbdt+ie/bNzkchQPaeDJGdCzcMpNPxLuGvw7d
	kRjLKPycgJBcTguUCXF10Bx0E9iBLyc7Fj3J4RV3/929Xg0MQDGL9sdmb5clrM6pytkvlBaNIwk
	Dbaolqxd+oxaVo9tiLhTnnl/gOOBUSWISllUxBi+6j8FcnFydNJTQPuXlMjwOY+2GucL+7lFQHJ
	li538KmN0nPiDLXA3LX/cCLQ/I2VHAeddoWdYXzjcmBdzgSRgFASLaDYdJ83dagR9Gl9aXRbf5B
	E23QAdBrJS9eJIULiPVb8X/4GPZejB2sKg2m4Qt0lA6U6ky/l6UJ7mrgcC/ihLdG9Fn064f+cx/
	ks+zeKm0Ch/puq8EOrre3RoApb23Xrxk6CHDX+VztpxJ8xqpkNZVgVz/LRCKsNMPny7fu94Lw+f
	TqznjszAbpjhEqd8e3jggimWF220oM9v4PIHu0hBBC5LGERUa/uc/+kntKhLgQbrLDKzSqAJ34x
	kNCEDYt8Fzh2E9gMAVVTjZLS/9TLfo1UuRbpPxPt50FKT+sl0RassjL2c=
X-Received: by 2002:a05:600c:a46:b0:4bb:8711:fcb9 with SMTP id 5b1f17b1804b1-4bdcf8bff3bmr166594935e9.33.1798147830782;
        Thu, 24 Dec 2026 13:30:30 -0800 (PST)
Return-Path: <thomas.roos.1983@gmail.com>
Received: from [192.168.0.22] ([2a02:810d:ae08:d00:49ed:8b87:61b7:5501])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5d3a5f4sm399904655e9.15.2026.12.24.13.30.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 13:30:30 -0800 (PST)
From: Thomas Roos <thomas@roosesweb.de>
Date: Thu, 24 Dec 2026 22:30:29 +0100
Subject: [PATCH 1/2] volatile-binds: order networkd storage after /var/lib
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261224-volatile-binds-order-v1-1-51e63c4a97c0@roosesweb.de>
References: <20261224-volatile-binds-order-v1-0-51e63c4a97c0@roosesweb.de>
In-Reply-To: <20261224-volatile-binds-order-v1-0-51e63c4a97c0@roosesweb.de>
To: openembedded-core@lists.openembedded.org
Cc: Thomas Roos <thomas@roosesweb.de>, 
 "Claude Opus 5.6" <noreply@anthropic.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798147829; l=2238;
 i=thomas@roosesweb.de; s=20261222; h=from:subject:message-id;
 bh=fdlWs1V/q0uZdeuEITQUgU+VHyN+upL5cQhsSt/beD4=;
 b=FaqH6Z+kEgEnnsLtBtOLciQyKKBi1F7EvPs2fk7i8Hpr36z5wjSJKAUUAhhw/l0dpRNLo6HOB
 ICUGEDqW430D6KKfeWsBg6QOBzycYkOfDO1Wzselq0hZiOKm4SZgoCq
X-Developer-Key: i=thomas@roosesweb.de; a=ed25519;
 pk=GZwKL/Qvq2KBmk/P/CZ47Z5bSM9Exb7p633PoRhVb8E=
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 24 Dec 2026 21:30:39 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253659

systemd-networkd-persistent-storage.service has a state directory in
/var/lib/systemd/network. With a read-only rootfs it starts before the
volatile /var/lib is mounted and fails:

  systemd-networkd-persistent-storage.service: Failed to set up special
  execution directory in /var/lib: Read-only file system

The system state is then "degraded", for example in core-image-minimal
with INIT_MANAGER = "systemd" and the image feature read-only-rootfs.

Add the service to the Before= and WantedBy= entries that are already
used for systemd-random-seed and systemd-timesyncd. Use a loop, so that
each service is listed only once.

Co-Authored-By: Claude Opus 5.6 <noreply@anthropic.com>
Signed-off-by: Thomas Roos <thomas@roosesweb.de>
---
 meta/recipes-core/volatile-binds/volatile-binds.bb | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

diff --git a/meta/recipes-core/volatile-binds/volatile-binds.bb b/meta/recipes-core/volatile-binds/volatile-binds.bb
index 613e750c17..212496e014 100644
--- a/meta/recipes-core/volatile-binds/volatile-binds.bb
+++ b/meta/recipes-core/volatile-binds/volatile-binds.bb
@@ -57,12 +57,15 @@ ${@d.getVar('VOLATILE_BINDS').replace("\\n", "\n")}
 END
 
     if [ -e "$var_lib_servicefile" ]; then
-        # The random seed and the timesyncd clock file are stored under
-        # /var/lib, so ensure that those services run after the volatile
-        # /var/lib is mounted.
-        sed -i -e "/^Before=/s/\$/ systemd-random-seed.service systemd-timesyncd.service/" \
-               -e "/^WantedBy=/s/\$/ systemd-random-seed.service systemd-timesyncd.service/" \
-               "$var_lib_servicefile"
+        # The random seed, the timesyncd clock file and the state of networkd
+        # are stored under /var/lib, so ensure that those services run after
+        # the volatile /var/lib is mounted.
+        for service in systemd-networkd-persistent-storage systemd-random-seed \
+                systemd-timesyncd; do
+            sed -i -e "/^Before=/s/\$/ $service.service/" \
+                   -e "/^WantedBy=/s/\$/ $service.service/" \
+                   "$var_lib_servicefile"
+        done
     fi
 }
 

-- 
2.56.1

