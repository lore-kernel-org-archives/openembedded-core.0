Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.1515.1797377992734525143
 for <openembedded-core@lists.openembedded.org>;
 Tue, 15 Dec 2026 15:39:53 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=kcAP0FLA;
 spf=pass (domain: smile.fr, ip: 209.85.221.52, mailfrom: yoann.congal@smile.fr)
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4a5024b3c28so1189668f8f.0
        for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 15:39:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1797377991; x=1797982791; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=C1hPHo6F288LaFgBQ89FULD2US9QHojoddSFK5SjD+I=;
        b=kcAP0FLAM8zukcwQV7HHViQu9t10WzM+uNA3gNrcI/SB1NLGPCTTYHPifhKQ00IGl9
         Bs/r5wXjQODpUCkrsQG8yNDhjieX5Uo9F8QN3DJZJcZndAFCWhyvZs9kDgF0Eige/IsT
         lARuK6ugcGOSIXMKdpg1X7lQQy57P0wZNlvliTtOs+RqYWwXbxTnspmk58AFyFDzdEw/
         bcacFnchjcSrH9Xq2Rt7oYcCDAvuaGs0hmowmNJOCUP2Pf3AZt1cKIc3AB1oUAGtwhf9
         3fD4WK4JIEwNU8wMt0CpcOjBNH7rkL/7idFOWkvr9qGNm55Qgcymw4jVdhD8i4GOKBHi
         oBDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797377991; x=1797982791;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=C1hPHo6F288LaFgBQ89FULD2US9QHojoddSFK5SjD+I=;
        b=j+kTq2kwaCCIZXr+EAxts7N+sAMixLutPujEtLlr2Wmu7aNCsd024kn7G2dyN6Jwn0
         hgVULyMQxTV+QiQoqJjE4wxQzgO3dEKUOZhH7vLlTO+/gznqWs7XKyG2FQTRtC+vjzJ+
         axV15vt7zaEa2eQ7jQuIez9seYeZp0F57krVqbyMubswWRa47Rbg4q5BbVQQ6t6xflTh
         DUhPmB8/81i4mI9BsNIm6OIRmQT8BK0OPivN6HWSVHW2DsD/VY+hSkb+luPT+zLAGdiu
         ksXsKUdjBUFCsNOWRM91sdQYDZr5/uKhi3ZssO9SOj4+x0CBFyPX1wCsNx1BKk2a8kEM
         +m8w==
X-Gm-Message-State: AB4q+uFGzVggnuysb/ysVHk5R1OqJmY2myYW1ao6CcpBrukF+aKCTpMV
	zuhUJil8QNA3Zba7vGWM+9AprZrOA3JGtK0TImHlZD/eOnPCstV6gVEmBovxe5Al6oRUjGohxJw
	navGVBzA=
X-Gm-Gg: AZFdTZdOfHo85QMOSztZKferF77HGAaycPGAKG1oefSWGmSGKxD6xx7UoGqjV4cmlta
	ysAX/dy18gfL8TZHUWEwQqHGC0zb9HnurfxJnTP1nmpMrqWmigR3nN1//WzaMFnpYg9sZGLSiDA
	mVXKXbZJ6eGi26XGC95uP5YE1vIDi3FZrAMyywnam5k9uCCq20rFMnZk2/dOOdmwKN6NHR/ZUUi
	N2OggANLGqJKRkJounrDXvku76OdO0LKOPUPGzY1kOI1LL02hXkiTagYn+CqLypSx/zD+pSM0HK
	dhU2PXtIEdwmABMpZrSoWhPJ2VeFMJH82eCLCHcIL6Lh5GQiYKcwj7JtWs3RNc2aILlKs+MiVoo
	Mdwh0RnQxgBixq/fR55qULWXfmMYHhz5wCRe2quyp7Ji0HY2lbFJUjrmVRa1+QUUYKxK7D2xSuc
	Ufv4kK8TDAX1LJbZQ/qGOBPuY7h0JKfFlGIfCS1wLNw041bGicyxnQUU9vvT2kD6HgQLr90ktLn
	Io/eVQnqyhL0cDnvv65Xti+K6hwP6g4H8Z+0+mHMrQpDgYfwKGN01/Xz5GviKHzBbJUO5s6bo/E
	rsu/ZbzE+RJcVlgJ7el8ZM5+j7e8jTnQZPPxwH3UeL9I7MZADRjmt/dwGnnpIHaluxKRiL7SMvK
	3qZ09z4LBaXq1sU/MPOf1X6V3yj1LKC+B1bEkjaI97DSfDI6D9A==
X-Received: by 2002:a05:6000:1ac5:b0:4a4:da59:aa60 with SMTP id ffacd0b85a97d-4ea801f2e28mr788295f8f.3.1797377991278;
        Tue, 15 Dec 2026 15:39:51 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from FRSMI25-LASER.home (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5ccbf3b0sm1571071f8f.58.2026.12.15.15.39.50
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:39:51 -0800 (PST)
From: Yoann Congal <yoann.congal@smile.fr>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][wrynose 30/78] multilib: make preferred_provider mirroring deterministic
Date: Wed, 16 Dec 2026 00:38:25 +0100
Message-ID: <3fe70a593039715e91c3bce8fd6575ba982464ea.1797373627.git.yoann.congal@smile.fr>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1797373627.git.yoann.congal@smile.fr>
References: <cover.1797373627.git.yoann.congal@smile.fr>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 23:39:53 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252987
Content-Type: text/plain; charset="utf-8"

From: Efe Can Icoz <efecanicoz@gmail.com>

Sort PREFERRED_PROVIDER_ and PREFERRED_RPROVIDER_ lists before iterating over
them to make multilib mirroring deterministic. Otherwise ordering becomes
random and if base version comes after overriden version, new created
multilib-base version is wiping previously created multilib-overriden versions
in setVar function.

Sorting providers and rproviders makes sure that base versions of any variable
comes before any of it's override definitions.

Signed-off-by: Efe Can Icoz <efe.canicoz@atlascopco.com>
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
(cherry picked from commit 0b41c42c0258c005194ca8322a9b373e2f2e063d)
Signed-off-by: Otavio Salvador <otavio@ossystems.tech>
Signed-off-by: Yoann Congal <yoann.congal@smile.fr>
---
 meta/classes/multilib_global.bbclass | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/meta/classes/multilib_global.bbclass b/meta/classes/multilib_global.bbclass
index d9372d9ed1a..d936dfe7878 100644
--- a/meta/classes/multilib_global.bbclass
+++ b/meta/classes/multilib_global.bbclass
@@ -67,7 +67,7 @@ def preferred_ml_updates(d):
     sort_versions(required_versions, "REQUIRED")
     sort_versions(preferred_versions, "PREFERRED")
 
-    for prov in providers:
+    for prov in sorted(providers):
         val = d.getVar(prov, False)
         pkg = prov.replace("PREFERRED_PROVIDER_", "")
         if pkg.endswith("-native") or "-crosssdk-" in pkg or pkg.startswith(("nativesdk-", "virtual/nativesdk-")):
@@ -112,7 +112,7 @@ def preferred_ml_updates(d):
         if prov != provexp and d.getVar(prov, False):
             d.renameVar(prov, provexp)
 
-    for prov in rproviders:
+    for prov in sorted(rproviders):
         val = d.getVar(prov, False)
         pkg = prov.replace("PREFERRED_RPROVIDER_", "")
         for p in prefixes:
