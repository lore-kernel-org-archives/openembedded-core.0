Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.1521.1797377990358012983
 for <openembedded-core@lists.openembedded.org>;
 Tue, 15 Dec 2026 15:39:50 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=iJTQzmhV;
 spf=pass (domain: smile.fr, ip: 209.85.221.46, mailfrom: yoann.congal@smile.fr)
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4ac08f4a0b2so937071f8f.3
        for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 15:39:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1797377989; x=1797982789; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=PVYsdAsPoy3mmUTofSlok46RsCFsV4HD0BllCohr2Hg=;
        b=iJTQzmhVx6lR79Geo0CJQfyMvDgUvQAMrJoy4mAkpXtkk8qJu1E7i+yQrASW44g7xW
         K8GQmoFPeJOrm3EKF4OKlPm19+RdegFPVcKTxJZwncwJMzZL8NWjk1QBtVhCGuTtQb23
         oQNSYp7PD+SKezxeQPzFAvJRelD/O+2KqP8rEx27DIdNphbW9MJ/mSI1zX6hoaFwe91W
         epQACGdbet4spugLtc210Q4HiRqUwBOefQnQprp90FCuoDdNBcnlM/IJDvm/aga4LqL7
         Ili6itByEBWkuKa9oC0KMD3q6+Cua0xEFIyZ9vugc1zIs+9QHMcyczfRumj2golzpg/e
         i+FA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797377989; x=1797982789;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=PVYsdAsPoy3mmUTofSlok46RsCFsV4HD0BllCohr2Hg=;
        b=s2iP9TgoZ3aAcHbpGCrfBuJzq/dvcrujEL4QQbF0060oGs1iVz7d1L6V2MmeLgHx1n
         0+seaGS3bPPEX5Don9uaGs7/TQNtYMAQ60NCBxcjwEG84QZpYw1rZCFgjsvzQPc6ZQ0q
         lA76fNXAQSdKZzaZTCjwg422YjWv+znyhHJjhw/9Ot8pOr3PQatDU+RVAWkrjKld2o/Y
         l/RQh7vQJ0gMxNcYJanOhvWI39Ho9Kqrn4JhJcwLpSWVRl6QFckzaMi8jzJ1EARoamJ+
         K9XDVx9E+cKaKBFkscvBm4KGrlToLkfj8lAfVDj4zW7O5JcwjGrWe1i/Vd7Dl8dG20KO
         ebog==
X-Gm-Message-State: AB4q+uGudb00pRc/vkl5a3LboY4azDc1EdBweyfMYNaJASOG8L/Mp2iX
	bmF5G1TihBwNxj7dg0wJKtV7PpWHQynfZ0MWdNpQYBVyXMPP9vZ4SBOi+9K/G1IXFUhocjlTHAD
	FrEOS9DY=
X-Gm-Gg: AZFdTZeNvpuNQk7eppBeK9KqIPgl/oK6+x22H0EQ6uzVNjBDriAghyqWO4XuhJ8+Nnb
	k9i2iD2jY0r6+uCivc1a94dx3irqwpJ5rFXs3kK6RaYovXuX5kJ5aKncP/TVp4bIWlpytjmgr8R
	TL4czz61h/KdQ3IQlvw4xri46xhm/zX8eUUsLtKSI21NIe0/Dqmy9ipzXqi7UNfOOBUYEVsVGqR
	WlNH7Yl3582bRnwIX1JWtP/At/wmb1J3Liycg0gU1w5d2wMHX0uBDolGcGRDLwDbgPJzqM7UlEf
	cGBd0x+mspYtxnrYzj3VZoH7fhREGqGu2TasjxWQEIS+dwm5Qk9ejoMizEaPbJI1aepClH1+A3u
	u8G52uTCvupIKtCy0sdKW6dG0+o7414CFywgATUr4vh1J+aBvwxH7p6ZEr1PyTg41/BOqa+0g2n
	e8jLfMDgu/jcO10fp7Xie+QmIO21AppoGc+IS40U9wZVDbG/XbuArANZu5EfDIKFuPqnjWC2hH8
	EdyjUyo3hsN4bpFbAGdn5vgJPgFVi7y7yQaRifjmGwujMoDDPLTZlgYWe1qpDdUurH1jpg4ChrE
	z9EdKbZoZbwT3dxDCwFaHelwGxeC2Z4BJiLh3Yv7wsKNL1U2R17ThchOeZMQEl3NCeoNat+KvX2
	JHDKQi3k7PBPNXHXRxwjUx7PvCwcmMr3jndmqbvEvEqpRElWAlQ==
X-Received: by 2002:a05:6000:1868:b0:4bc:ae6f:3b64 with SMTP id ffacd0b85a97d-4ea7ecd25b4mr717430f8f.13.1797377988833;
        Tue, 15 Dec 2026 15:39:48 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from FRSMI25-LASER.home (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5ccbf3b0sm1571071f8f.58.2026.12.15.15.39.48
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:39:48 -0800 (PST)
From: Yoann Congal <yoann.congal@smile.fr>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][wrynose 25/78] yocto-check-layer: don't skip entries when dropping invalid layers
Date: Wed, 16 Dec 2026 00:38:20 +0100
Message-ID: <8589962b154bf302ff9915af2c10e036a8ab192c.1797373627.git.yoann.congal@smile.fr>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1797373627.git.yoann.congal@smile.fr>
References: <cover.1797373627.git.yoann.congal@smile.fr>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 23:39:53 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252982
Content-Type: text/plain; charset="utf-8"

From: Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>

The "Detected layers" loop removes invalid entries from the list it's
iterating over. When two invalid layers are adjacent, removing the
first skips the second, leaving it in the list.

A skipped entry without conf/layer.conf makes the dependency pass fail
with KeyError: 'collections'. A skipped BSP+DISTRO entry isn't
reported. If no other layer is left to test, the script exits 0.

Move the filtering into validate_layers(), which builds a new list
containing only valid layers. Keep validation at its original position
and update dep_layers when it previously shared the same list, without
changing the existing dependency handling.

Signed-off-by: Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>
Signed-off-by: Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
(cherry picked from commit 6050ce9f129ad20ad395c35380855bafb79c530f)
Signed-off-by: Jose Quaresma <jose.quaresma@oss.qualcomm.com>
Signed-off-by: Yoann Congal <yoann.congal@smile.fr>
---
 scripts/yocto-check-layer | 33 ++++++++++++++++++++-------------
 1 file changed, 20 insertions(+), 13 deletions(-)

diff --git a/scripts/yocto-check-layer b/scripts/yocto-check-layer
index 8c8b4dbcad9..ca4ada0f35e 100755
--- a/scripts/yocto-check-layer
+++ b/scripts/yocto-check-layer
@@ -48,6 +48,22 @@ def dump_layer_debug(layer):
     if collections:
         logger.debug("%s collections: %s" % (layer["name"], ", ".join(collections)))
 
+def validate_layers(layers):
+    valid_layers = []
+    for layer in layers:
+        if layer['type'] == LayerType.ERROR_BSP_DISTRO:
+            logger.error("%s: Can't be DISTRO and BSP type at the same time."\
+                     " Both conf/distro and conf/machine folders were found."\
+                     % layer['name'])
+        elif layer['type'] == LayerType.ERROR_NO_LAYER_CONF:
+            logger.info("%s: Doesn't have conf/layer.conf file, so ignoring"\
+                     % layer['name'])
+        else:
+            logger.info("%s: %s, %s" % (layer['name'], layer['type'],
+                layer['path']))
+            valid_layers.append(layer)
+    return valid_layers
+
 def main():
     parser = argparse.ArgumentParser(
             description="Yocto Project layer checking tool",
@@ -125,19 +141,10 @@ def main():
         return 1
 
     logger.info("Detected layers:")
-    for layer in layers:
-        if layer['type'] == LayerType.ERROR_BSP_DISTRO:
-            logger.error("%s: Can't be DISTRO and BSP type at the same time."\
-                     " Both conf/distro and conf/machine folders were found."\
-                     % layer['name'])
-            layers.remove(layer)
-        elif layer['type'] == LayerType.ERROR_NO_LAYER_CONF:
-            logger.info("%s: Doesn't have conf/layer.conf file, so ignoring"\
-                     % layer['name'])
-            layers.remove(layer)
-        else:
-            logger.info("%s: %s, %s" % (layer['name'], layer['type'],
-                layer['path']))
+    layers = validate_layers(layers)
+    # Keep dep_layers in sync when it previously shared the layers list.
+    if not args.dependency:
+        dep_layers = layers
     if not layers:
         return 1
 
