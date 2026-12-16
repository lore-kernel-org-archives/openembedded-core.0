Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.6636.1797455838452212364
 for <openembedded-core@lists.openembedded.org>;
 Wed, 16 Dec 2026 13:17:19 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@linuxfoundation.org header.s=google header.b=KaZ8n98y;
 spf=pass (domain: linuxfoundation.org, ip: 209.85.128.53, mailfrom: richard.purdie@linuxfoundation.org)
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bcb9d0f8c0so4484285e9.0
        for <openembedded-core@lists.openembedded.org>; Wed, 16 Dec 2026 13:17:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1797455837; x=1798060637; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=x4xEfKMwx+AoYBXc9BTlvH4hb9NJICeVG1aJtp8m25Y=;
        b=KaZ8n98ylPVDbxe/1JwHHjxxRRPksyTmzAbakFjGgsrsJeHI2QNE5TmfTk4nQc5aYp
         hZjRoMwQN/1thETcXe45c3BICOhREf8Cok/9YIEc2zoZkw6b1Mk9Yg8FZ28CqMu6mJlk
         FhracQPdWZEBjTJEYya3vNDwQsIY0tufRCsqs=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797455837; x=1798060637;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=x4xEfKMwx+AoYBXc9BTlvH4hb9NJICeVG1aJtp8m25Y=;
        b=FeSVFL7Z3qNITcv+e+jL9sPYwAzLXj18RJoCFIHWYr9c39O9vthSHQvZTg6glSVGWu
         5R9HrlZVypT+XaQFir/oEAyiyOfkYwc9kQThFOg5oUlZZJNMon1ilUUGaCcRuOw6KfH7
         1qQyPuC2GS1dEAnXD3R84jVtcYQkEPHfrTG4EPPQdPxhuPMH2067Wch2CfIgUmtyvgr4
         BUGz2V+waSgnByJKwBbFhfXEg5SlsLHkHMwIXkOs+tNa/nXQ5vYAig9HU0f21V8NAoZb
         YeUIqdVzIw+hUsjDD4W73+CJBz8tYqJBLW7LWWvftc8jcyHgcnfImAh9OoyLS04g28aP
         2XFA==
X-Gm-Message-State: AB4q+uEE9OTGXe/vxkGCS+8HX8O1bjs8373Srb7gJK0W7qCs0XZUoCR4
	fwp73jHI8HtWbsieKQOnAAqyr00IRopZeuaYm+UCc0TrKOamswSYM2SB60KIlCMMLdV/OAKgaXO
	Cu6XS+5w=
X-Gm-Gg: AZFdTZehwdn613gnLXBXRgeLj0geFP0GAkw4hCf/sC+PBD5rci5JocLIafc1L0Tk6BD
	ah2B6OKy7mOMU+oLj3jn4g/oBXZuM+oFhFRCIquoNuI2ASo1eSA20we5l0WObga2g0EtG7CUQO6
	63+bBi3b0Cbn1kbVtvoifqZryZuSMeaB13667/6aETyKjmMU3QRFlh9nwWCZvCi5zjEqqWWRVFY
	F969KVxpAPuOkvtSaS+pMoPbOHaYSQ1KchUYSAufDskyc/gnJpuscozAVuGG4IJE9de8cheAclR
	pYGUNGz0NRnaZbgmz1L78eCSb17OYA6AGmLXXl8El+jhM14knSMT8xWLzWNKxmEMXQGCI0oMcEg
	/FAMU8vJ24qiON/BG6DluIz5rTY4z27fEqWnHlSTaPJIgLvSbJ0UtHGid43mTrEdV1WGFpai5nF
	/oH9UHAM3abXeJ9IpeiW2IktrNo2VMOMPmdZ5UCf8hOGRHgdMm768ReDPjP4VQ0QgCrpBwnBpDb
	2iO9Vj9kN8h+xVudDVpcHwcXzRLGMZYGdhzMLRIL4Tu4JWIO1l8t2Ro/0sJ24lPfX6WuGG3u2og
	Iay0g1KPVQyZIqAaHt11qo9havqv246rHnIu1RhXO3RbD1/5q3HGnr6h4yvCWFt5pEZU75sUO0y
	qHxMfGJHzvoSYUWw8wVztUqDr
X-Received: by 2002:a05:600c:848c:b0:4bd:9905:f065 with SMTP id 5b1f17b1804b1-4bd9905f0b6mr25183885e9.0.1797455836637;
        Wed, 16 Dec 2026 13:17:16 -0800 (PST)
Return-Path: <richard.purdie@linuxfoundation.org>
Received: from max.int.rpsys.net ([2001:8b0:aba:5f3c:5e11:811e:ed6a:deef])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eb41f07ccdsm3698696f8f.3.2026.12.16.13.17.15
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 13:17:15 -0800 (PST)
From: Richard Purdie <richard.purdie@linuxfoundation.org>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH] multilib: Move ALL_MULTILIB_PACKAGE_ARCHS to BaseConfig event
Date: Wed, 16 Dec 2026 21:17:14 +0000
Message-ID: <20261216211714.1372082-1-richard.purdie@linuxfoundation.org>
X-Mailer: git-send-email 2.55.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 16 Dec 2026 21:17:21 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253120
Content-Type: text/plain; charset="utf-8"

Mark Hatle reported performance issues with large numbers of multilibs which were
traced to the ALL_MULTILIB_PACKAGE_ARCHS setting, which has some horrible data store
manipulations.

The value here is set to one value which should be valid for all mutlilibs so we
only need to do this once. It has to be done before the tune changing but it can be
done once in the BaseConfig event.

Mark reports a parse time change of 17m11s -> 3m23s with his configs, so this is a
significant improvement and this is likely the scaling problem we've known we had but
had struggled to track down.

Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
---
 meta/classes/multilib.bbclass        | 3 ---
 meta/classes/multilib_global.bbclass | 4 ++++
 2 files changed, 4 insertions(+), 3 deletions(-)

diff --git a/meta/classes/multilib.bbclass b/meta/classes/multilib.bbclass
index b2017b7f3d3..ee276837f3c 100644
--- a/meta/classes/multilib.bbclass
+++ b/meta/classes/multilib.bbclass
@@ -93,9 +93,6 @@ python multilib_virtclass_handler () {
             if not re.match(need_host, this_host):
                 raise bb.parse.SkipRecipe("incompatible with host %s (not in COMPATIBLE_HOST)" % this_host)
 
-    # Expand this since this won't work correctly once we set a multilib into place
-    d.setVar("ALL_MULTILIB_PACKAGE_ARCHS", d.getVar("ALL_MULTILIB_PACKAGE_ARCHS"))
-
     override = ":virtclass-multilib-" + variant
 
     skip_msg = d.getVarFlag('SKIP_RECIPE', d.getVar('PN'))
diff --git a/meta/classes/multilib_global.bbclass b/meta/classes/multilib_global.bbclass
index d936dfe7878..068262469bb 100644
--- a/meta/classes/multilib_global.bbclass
+++ b/meta/classes/multilib_global.bbclass
@@ -176,6 +176,10 @@ def preferred_ml_updates(d):
             extras.append(translate_provide(p, a1) + "->" + translate_provide(p, a2))
     d.appendVar("SIGGEN_EXCLUDE_SAFE_RECIPE_DEPS", " " + " ".join(extras))
 
+    # Expand this since this won't work correctly once we set a multilib into place
+    d.setVar("ALL_MULTILIB_PACKAGE_ARCHS", d.getVar("ALL_MULTILIB_PACKAGE_ARCHS"))
+
+
 python multilib_virtclass_handler_vendor () {
     for v in d.getVar("MULTILIB_VARIANTS").split():
         if d.getVar("TARGET_VENDOR:virtclass-multilib-" + v, False) is None:
