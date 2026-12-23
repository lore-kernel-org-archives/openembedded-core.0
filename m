Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.10797.1798034224755478168
 for <openembedded-core@lists.openembedded.org>;
 Wed, 23 Dec 2026 05:57:05 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=mRokxIrf;
 spf=pass (domain: gmail.com, ip: 209.85.128.45, mailfrom: stondo@gmail.com)
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bc2a925194so15473925e9.3
        for <openembedded-core@lists.openembedded.org>; Wed, 23 Dec 2026 05:57:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798034223; x=1798639023; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hK/D3PAmqI52so6ChNSav4yeZdUpQOo0jdgnF4AyBJ8=;
        b=mRokxIrfjBiwSL0wbpSsgQkiNLutWfIb9IyDhknfxxD+3hzw1zdHJBqpgxDiUhDXPu
         xSp0OJ9CFV6ifyNC7z6IM4ntNJxJbVucN50Pzi8MZLloYvpqv/1g6EjNgQ+FVbkrOTEx
         z6vq4vddjs8gAS/Q7WuEjFl9CX4Swlqu3gsMfY5hLZNjJJ6hrXNxOK8xjDu+/zvaHr0y
         DlF4YtYbWwnWFk5csEaio82eVzwsfpHhf6UGa4eL5xiKGB7Sqfg6S3HVA9cgdHluPYb3
         +u2eQ27UVA2/DNMwvae+Z7MxSvqJ9YrDGlqNQY1uNCv2/eF+6Xedrt6zimoXU7m0U+o/
         +axA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798034223; x=1798639023;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hK/D3PAmqI52so6ChNSav4yeZdUpQOo0jdgnF4AyBJ8=;
        b=xpUaFu0Smz7Ceh/GvFWpneesBAGyjExkoYGetikILNQD/BpU2v7l1b+gQGWDhG/iz+
         cvJkkS0hvrOiuVzZo6nUafyJzK3T8yPuHtTKFwWe3vCXV0f4cLIpjZUnLPlJlFDrQlWt
         T7GzUEny1HYaXB8xiba86HFVGlqGjyf7MSl0q/0u2fvp0yH5RE0B2BIY/MmVOjqjFSbd
         ra4/xM8vggbWOAVYh9PBluTL2gtYlNU6AbcNIDc9nF0lxfyGdb+l7Hfb9ZKX1qNXMXix
         6cykc4UXEJts1Q2bkpJC82p6sM38KF+ScQZtayizRfp3LjS1cSizDYE4UYVlxzQIiX3i
         KMfA==
X-Gm-Message-State: AB4q+uG+KwL0//0k9ioLSkGI9b08CqrXLjxk5+GjlTCiJvBl+1Y40yUb
	hJZnnbMM7Lx6XFNSkeFP4QverTrsxIQ6Z69I2JfPN1nAEhASQGe8MiRLsBFeOg==
X-Gm-Gg: AZFdTZf2RVxRWi8lQ09CFBG6AmGuVj8QZH5uyDatun0J/JZM6MFsVwqO9T3QNpk38kT
	jfWNNNu8KFx9cDrdzcAaBVuxeNWzdCFraD1AF0IiVRSbijR28E4TZUhof5ciMgPk8u5e+sMZsmy
	XkDDlAbzP9DWRtp86IazOGOKUKBkWdFfzm2JuTtyV/yGYEL0lZjjPGT1PdA7Q4PyUMHgqZ8I7Uj
	hah1S3BfHRyrZH/EVmYlNPPuo6SD1ERsgMy4aFmJIsQO9Vyuoubn31kQsGp/om84Xs084nUiDad
	esMm5pA2Y0gsO/vSmhfEK5oEEcZi4/AfLDbuPuOBa7qDER6fBgkbKj4H70GXAggYflakuckEe1k
	TrRVwEcQuk32vk7B62LDHsgfjILnLEQdO4WLbRKRDYUfVPrLC4ELGSocqadvhNGHvRax8Om6wq3
	OM+VfVgWOzIaHLyVk1f5tZ9Ev2pxiIRDzGfUcCL0m6YmLeisZ8N50VgJkdZt4WeKvJoSXSX2VAA
	97BTTi4kTBk5bLaY88eBK4Yc7o2dPSo96shMcI4KoZWDqme7MZjw1jmGVZ0nME0sU5tXGCWgqHE
	u1ixHNLwwa4KouF7HwDs+dDEFdNJqDJs
X-Received: by 2002:a05:600c:8287:b0:4bd:813f:5587 with SMTP id 5b1f17b1804b1-4bdcf8b5828mr103257865e9.21.1798034223196;
        Wed, 23 Dec 2026 05:57:03 -0800 (PST)
Return-Path: <stondo@gmail.com>
Received: from fedora ([165.225.94.221])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f71f3sm374219275e9.12.2026.12.23.05.57.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 05:57:02 -0800 (PST)
From: Stefano Tondo <stondo@gmail.com>
To: openembedded-core@lists.openembedded.org
Cc: Alexander Kanavin <alex.kanavin@gmail.com>,
	Richard Purdie <richard.purdie@linuxfoundation.org>,
	Thomas Perrot <thomas.perrot@bootlin.com>,
	Stefan Herbrechtsmeier <stefan.herbrechtsmeier@weidmueller.com>,
	Peter Marko <peter.marko@siemens.com>,
	stefano.tondo.ext@siemens.com
Subject: [PATCH v2 1/2] base.bbclass: drop nodejs-native from do_fetch depends for npm://
Date: Wed, 23 Dec 2026 14:57:00 +0100
Message-ID: <20261223135701.1282937-2-stondo@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261223135701.1282937-1-stondo@gmail.com>
References: <20261223132946.1179778-1-stondo@gmail.com>
 <20261223135701.1282937-1-stondo@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 23 Dec 2026 13:57:11 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253607
Content-Type: text/plain; charset="utf-8"

From: Stefano Tondo <stefano.tondo.ext@siemens.com>

BitBake's npm fetcher now derives the tarball URL directly from the
SRC_URI parameters instead of running 'npm view', so do_fetch for npm://
URLs no longer requires nodejs-native.

Drop nodejs-native:do_populate_sysroot from do_fetch[depends] in
base.bbclass. Recipes inheriting npm.bbclass still depend on
nodejs-native for compilation and installation.

Signed-off-by: Stefano Tondo <stefano.tondo.ext@siemens.com>
---
v2: unchanged.
 meta/classes-global/base.bbclass | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/meta/classes-global/base.bbclass b/meta/classes-global/base.bbclass
index c2867e0fe1..85308f41ce 100644
--- a/meta/classes-global/base.bbclass
+++ b/meta/classes-global/base.bbclass
@@ -688,9 +688,6 @@ python () {
         elif uri.scheme == "osc":
             d.appendVarFlag('do_fetch', 'depends', ' osc-native:do_populate_sysroot')
 
-        elif uri.scheme == "npm":
-            d.appendVarFlag('do_fetch', 'depends', ' nodejs-native:do_populate_sysroot')
-
         elif uri.scheme == "repo":
             d.appendVarFlag('do_fetch', 'depends', ' repo-native:do_populate_sysroot')
 
