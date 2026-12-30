Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.13715.1798630623190764013
 for <openembedded-core@lists.openembedded.org>;
 Wed, 30 Dec 2026 03:37:03 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=i8tIt+hJ;
 spf=pass (domain: gmail.com, ip: 209.85.221.44, mailfrom: alex.kanavin@gmail.com)
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4f1506ad89cso2340940f8f.1
        for <openembedded-core@lists.openembedded.org>; Wed, 30 Dec 2026 03:37:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798630622; x=1799235422; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xENbMr+Mfw/vVzJmimdgl8AQFVHbC99ZHtrzWtmkc7k=;
        b=i8tIt+hJiQxUTmMmLsezHBrtH52eVE48BljxYpiW0M1ZeWU4RXBdaFGbVqBTs9PVCO
         NnCZmIajeMZrLo8/arADyg9PvcQIw4yGng0FF9hMlhBhYZbChRsFDSbG+SWQiXKmOdeK
         FHT0TWuqIiZHbo1UXQLoqL+t36nXGMuBK8CMfS/EOgA56KEezczaTTEdG314h5fdLCwL
         sxZpqmEVaOKmof4lyhzSU/Q0hrOJZL1yPnpoLrmmtnZ9ouWuiJPmwaBWg/rop6uOKSwy
         0bmN9ZsSvy3LX8naBjPURYNGGWopNB19Y/blN08B16M+Z/1y/TrGNAFVbvSRafvtpmE9
         v80A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798630622; x=1799235422;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xENbMr+Mfw/vVzJmimdgl8AQFVHbC99ZHtrzWtmkc7k=;
        b=eK5BqHLKwQHFvQhn3OR/jgooicr8csg6rvdtQALwnF+YKvkSJVX19ZLd/vsv/ScmMO
         auHi+vOeH4HJ2GFYroR/hhtmyihUioifW74eUjk8uXE6cDLfSDfz2NCohbtMROpyLcWa
         LrF+xwTH9SMPykb57FrS4RmKj3vGp3xzMM3yZmhFYFBTv4VpeySLoWvX/qzGooTRkkNf
         ESNzHmE+qUMU1Z6DbfIg48DarjaDAx/Pr8qKLj1xloCNvDCfbL5HCceLO3dHzIMySkRd
         u6X4W9Mbdntv1vOIL2F+cgPhjJkhT3UXEoy4huiQQi4y2DFWJNW9DuY8W402NRKExqcd
         V4zA==
X-Gm-Message-State: AB4q+uHMu9taDY4p4/FKi1kqbkKZnTqVTaijhxyNeHvxsgerxevqDpvk
	xfUfDfWe2Tdu867WgaXlkpqJY+uf1oekykU23SSTjgV8bI5rn9h/bIe26ePt/g==
X-Gm-Gg: AZFdTZcBpOWC3OqR+iJDVekq9QOP4ZKtNrcPm4nV7kYj+vjkedhXx2NjObBgohXLnqD
	7lnXXoHWGI4l2SedhEzjeh9W1sMfmX03L9pPSM0xJ1QKfk43uvrYSROvnjOCfzDGaU1ubkEYijT
	lZRIuSgVA9WTyHEiLEKbq9oyhzKtv41vQhCOmfSXtU1+2O2J9QID9Q4Bl0BQ99gASVvVk5dMxeq
	uIrxls5mC2WDdOh1tJR3qlkJuHOK7tBuQsCfqNh9wf3qNXgbrUsfZ1TknHdRvXoybpaHIiHXj9M
	xp1V3PaeaSe0SdnenYJkIsoK7GIC2o0MkMos/MTjkAhfcs/izyGBffsj9GgLx3ntIqLueoTO9+W
	0OoFUKzNo7KqDtziv45a3N+uY1TPzfdC7afzCUoV53EUxUl2NQHcfHp5nHe00mvthFiEs9XMO5C
	LMBuFU3tm78xFohvWsY6kuGLF1O9AqJ58j+ju28vKviVJuBBPF4cX3T/YITAtcRwSQliDxFoCkw
	HMYuXOsNUtV0wslrxoJ5ie+njXN2+9RCrV2ET3F3zb+nMMwr0Mf209u5YknYiJeBAj8AMcrGzzN
	IaSAUIF9x7WjdtlMqDFHCTx4TDUYqRETgb8MOQdZZmng6aycph81kL/0Ak/MbPYQPe+JIV+Xpee
	06cbpXhNQ0EWopMgpPYix5D4q6P5C8G/1DBkB4C6kN8mQL0I=
X-Received: by 2002:a05:6000:25ca:b0:4f1:5493:5cdd with SMTP id ffacd0b85a97d-4f154936057mr26252696f8f.37.1798630621743;
        Wed, 30 Dec 2026 03:37:01 -0800 (PST)
Return-Path: <alex.kanavin@gmail.com>
Received: from Zen2.lab.linutronix.de. (drugstore.linutronix.de. [80.153.143.164])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4effa7a9f11sm50183215f8f.15.2026.12.30.03.37.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 03:37:01 -0800 (PST)
From: Alexander Kanavin <alex.kanavin@gmail.com>
To: openembedded-core@lists.openembedded.org
Cc: Alexander Kanavin <alex@linutronix.de>
Subject: [PATCH 4/4] oe/recipeutils: stop adding a suffix to the version of commit-tracking recipes
Date: Wed, 30 Dec 2026 12:36:55 +0100
Message-ID: <20261230113655.729625-4-alex.kanavin@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261230113655.729625-1-alex.kanavin@gmail.com>
References: <20261230113655.729625-1-alex.kanavin@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 30 Dec 2026 11:37:17 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253849
Content-Type: text/plain; charset="utf-8"

From: Alexander Kanavin <alex@linutronix.de>

Now that 'tracks_commits' is reported explicitly, there is no need to mark
new commits by appending "-new-commits-available" to the version just so
that comparing versions finds an update. Keep the version as it is and
compare the commits instead.

AI-Generated: Claude Sonnet 5.5
Signed-off-by: Alexander Kanavin <alex@linutronix.de>
---
 meta/lib/oe/recipeutils.py | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/meta/lib/oe/recipeutils.py b/meta/lib/oe/recipeutils.py
index 8f60198b329..0c517c6f0e9 100644
--- a/meta/lib/oe/recipeutils.py
+++ b/meta/lib/oe/recipeutils.py
@@ -1069,8 +1069,6 @@ def get_recipe_upstream_version(rd, stable_upgrade=False):
                 try:
                     revision = ud.method.latest_revision(ud, rd, ud.name)
                     upversion = pv
-                    if revision != ud.revision:
-                        upversion = upversion + "-new-commits-available"
                 except bb.fetch.FetchError as e:
                     bb.warn("Unable to obtain latest revision: {}".format(e))
         else:
@@ -1106,7 +1104,11 @@ def _get_recipe_upgrade_status(data, stable_upgrade):
     if not uv['version']:
         status = "UNKNOWN" if upstream_version_unknown else "UNKNOWN_BROKEN"
     else:
-        cmp = vercmp_string(uv['current_version'], uv['version'])
+        if uv['tracks_commits']:
+            # The version stays the same when there are new commits, so compare the commits
+            cmp = -1 if uv['revision'] and uv['revision'] != uv['current_revision'] else 0
+        else:
+            cmp = vercmp_string(uv['current_version'], uv['version'])
         if cmp == -1:
             status = "UPDATE" if not upstream_version_unknown else "KNOWN_BROKEN"
         elif cmp == 0:
-- 
2.47.3

