Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.6507.1797410601666680615
 for <openembedded-core@lists.openembedded.org>;
 Wed, 16 Dec 2026 00:43:21 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=Y5qTCZyS;
 spf=pass (domain: gmail.com, ip: 209.85.218.52, mailfrom: michalwsieron@gmail.com)
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c5336a723adso97978666b.2
        for <openembedded-core@lists.openembedded.org>; Wed, 16 Dec 2026 00:43:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797410600; x=1798015400; darn=lists.openembedded.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pdmc1my0hrv1vxwqlhF7zTHFvItCDrYtpBKATp3h9/0=;
        b=Y5qTCZySy779I1oEVZhtOIRgNvYMLAHpv9EvE5i78oRFks5xwaKr4WlhzX//D59hEb
         wYpdDwdz/Dz1QEenM/gQ5ZWE3s28AJCiIcUjysCnbBvaD0bZVX6vZixvP9Jut6SNXFHg
         4tx6iGnbT1lC6GTKCJ/VkBSXyqpuXUvIdgci2DvbOUPQlki6OCqr3NBMML5qBOO35GXH
         cnqUn/rLJ2V0AKlad+22LphZtoUcPEKquQ4s9mOOfsMHUvgymAN+A9ssA0W9Sh13C6CF
         PtoFZIO3+HpgPJcDdnRitPVt8CbarOAoMEt3L3oKt609QJFhDWaP+Ql5Zx/j7LeX9Jcc
         UtBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797410600; x=1798015400;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pdmc1my0hrv1vxwqlhF7zTHFvItCDrYtpBKATp3h9/0=;
        b=KGnzZF89dQN9vAnnOyb9fSK9EnKBaJ0XAYf41kOADn9T8O20b0RsM9BqgabB/6r0z0
         nL6dtZk1OLxHXe2qefTGRMa3k/HHu7Xw7BIFEM3auAHunXLEY5Vvmc7OEhhZy5fnufwY
         ss2LkQGUBAAzLUWWAqlphVbVr8bWfbX6iBZC54M/x3eRpNX94EI+TdU62ZuwXVWK3Tb5
         Ym+lVob6wdsgauOAVFKiilFkVdAG/e3M4JAG5yHjb9HwlX4OlYWrwB5hHSK+eF88zvrf
         rg1U+e01BzhluasG6qgeQFN5qfWKIsVjZ/ctfHIqSHdzD0EVtbqhABaFYKq6QuC9M5wz
         +cNA==
X-Gm-Message-State: AB4q+uGWhgYPxqd5iTUtHXu3ZurtxjFIlBzF1wJtXm3xlHqYDU4RhsXK
	sdXWcs4QE9gTGw6TdXmZQnnB0hnGO5V+IRsRa3O60i5ynyg8L5OOeeSA
X-Gm-Gg: AZFdTZfKN9zJ5Z/EO1OR9USqEgu61i9OjHFAgflTcRm9A/kGyq8MKk3je7b/8rdbYVq
	1JJiiCBxUx2ir9tVzMdK5CKhUCuTB+3dIyJ8WOB3yDVZHpEr5q21IAltG2UrWoLXZRc4Igp1Q3B
	YcW/+hIhCV5/UPJWUJXJ21dHigvkH190eOHod9JfUdGd2SUtZmUZFBgXcCkvBP2sCEpVxWJiae4
	L+Tp6LABcRyIL2q77/ClFo2ianhrHR7JglUtsjxqfwS4o+RIlsPOShV9qka7InoHyB30rXDabpo
	nifta0byb246VOOCVjW7kNz0g+fmTLbsACXK8yTmOD6F6hLg3FVfrDrSBIYE2/vyLvw0ena6vNK
	0pqGLq/+13lNRBMDkYf16zVvOBmmTVFMHwzCWNQrB/yKrau+OqE2UmmHzUhWlUBo+V4vYrr1bVL
	o24r43VhgVYvObxd8j/6/3czP+06oamjLzd+YuKhCorFUYHcDh4Zu+3AiHNE36WR5eDrAeD9+Hv
	449w/51R65GXauI6R+8Rj8ryTKOpbdss+ieHWWLSdpmuas75CJg8JMtJSXKe1VzyPql+dn/+E+5
	Spe91aaGdFqUbHiCqZqQBHrTE9n3ZXxzHT6fKGOTpkym+v1CEFQjyA==
X-Received: by 2002:a17:907:9412:b0:c56:6a18:1f25 with SMTP id a640c23a62f3a-c566e5229a2mr167026666b.21.1797410599943;
        Wed, 16 Dec 2026 00:43:19 -0800 (PST)
Return-Path: <michalwsieron@gmail.com>
Received: from [127.0.1.1] ([193.28.84.166])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670eb121bsm58877866b.35.2026.12.16.00.43.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 00:43:19 -0800 (PST)
From: Michal Sieron <michalwsieron@gmail.com>
X-Google-Original-From: Michal Sieron <michal.sieron@nokia.com>
Date: Wed, 16 Dec 2026 09:42:16 +0100
Subject: [PATCH v2 2/3] oe/utils: Clear TARGET_VENDOR in
 make_arch_independent
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-allarch-case-v2-2-3f66fbbf79d9@nokia.com>
References: <20261216-allarch-case-v2-0-3f66fbbf79d9@nokia.com>
In-Reply-To: <20261216-allarch-case-v2-0-3f66fbbf79d9@nokia.com>
To: openembedded-core@lists.openembedded.org
Cc: Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>, 
 Michal Sieron <michal.sieron@nokia.com>
X-Mailer: b4 0.15.2
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 16 Dec 2026 08:43:30 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253069

With this stamp dirs for allarch recipes are vendor independent,
the same way ${TMPDIR}/sysroots-components/all is.

Fixes [YOCTO #16556]

Signed-off-by: Michal Sieron <michal.sieron@nokia.com>
---
 meta/lib/oe/utils.py | 1 +
 1 file changed, 1 insertion(+)

diff --git a/meta/lib/oe/utils.py b/meta/lib/oe/utils.py
index 90f6e2c7cf..b78bf7b8d1 100644
--- a/meta/lib/oe/utils.py
+++ b/meta/lib/oe/utils.py
@@ -629,6 +629,7 @@ def make_arch_independent(d):
     d.setVar("TARGET_AS_ARCH", "none")
     d.setVar("TARGET_FPU", "")
     d.setVar("TARGET_PREFIX", "")
+    d.setVar("TARGET_VENDOR", "")
     # Expand PACKAGE_EXTRA_ARCHS since the staging code needs this
     # (this removes any dependencies from the hash perspective)
     d.setVar("PACKAGE_EXTRA_ARCHS", d.getVar("PACKAGE_EXTRA_ARCHS"))

-- 
2.43.0

