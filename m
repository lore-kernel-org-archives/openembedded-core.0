Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.8340.1796855593845413179
 for <openembedded-core@lists.openembedded.org>;
 Wed, 09 Dec 2026 14:33:14 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=LQVUl4iH;
 spf=pass (domain: smile.fr, ip: 209.85.221.46, mailfrom: yoann.congal@smile.fr)
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4deb7e5518aso1068332f8f.2
        for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 14:33:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1796855592; x=1797460392; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=PVYsdAsPoy3mmUTofSlok46RsCFsV4HD0BllCohr2Hg=;
        b=LQVUl4iHa+7S7d2F3Pa7bxvJpye9CHYiWvHPbAnEfcg0wD8T7QdQnIrdHYBx3Cg3im
         /eWHNDDrmR1z3vNeNYsi9a0DqmHJjBHBCdoL6lyS/hZGa1gKqrGl7MVV7RUbgsSz2nLs
         2VBYVIPkgafcNwurpnE3AEMt9vIISA27LyZMSdclcS/5q52IznyuPHarrG+JN0KQcIU8
         PtM9J+mL6t81zf9xWStkhddekpKHZxLO0Cr3KxDvjSl+ZqK+mozxKYuSldxPjJnF+aOG
         pUYVM31WBBpcyP3LG3rfWocs9lFQw2ebWIdm+N+72Y6jM5Zdz7yJN2/hsGGjGdhlAGwC
         tk1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796855592; x=1797460392;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=PVYsdAsPoy3mmUTofSlok46RsCFsV4HD0BllCohr2Hg=;
        b=mG2te7iBnDtDqY173lBtQsJ6q4KdaUgyTnDxie4RjS8o/sA7hZ9bIcfJuiAW4yOj6x
         qlWhrGN74Hq10NN5ly3xMslrbAn/jigUV1FkOCklFjKV16EbrJiwQ2VJD7Y84kOXssnV
         zyhV5TSTK00t33g6a9PZ19oPYEJC/drjc44b7EUl1Cd6BCaELBL2F/Sq6SUdL8n2tI5S
         +pABLEi8E4ACyvKmQPkh/u5DBSE39bXMLWoPl+i565o5o3RwzA9ve9JhEGxwQb0SjOVW
         kagzRtEuAmuxyJ/t6sLHclyUtXp063NyOmRM4JNwT0Irc3d+4q5FD1LYL1333Y3y9G//
         EHag==
X-Gm-Message-State: APuU4Z/iThwr532TD5aQNrrW4E5Uf5KeyahJU0Lfttcx6LDY2jLOiefY
	dAHoVUFv8zszx5vLZqPDDBTuQt0gCVTfzmmufNXe6bO6QO6kpWDdOwlJAsGj3XljIz/Y9HF7G5W
	TVEjHnFk=
X-Gm-Gg: AZFdTZfSjt0Su3RRBS//gewIw7tg0PJ52fGDYpd4gkPDnwcQvyNTclPxVWNleD3vguR
	VLP0emhV3cBMnIXocGIXjJJC3cLWnx+0OeiRBRy8PYb0Fts54zNwQD+KW4hCTWB/cTcRJzxrJ/y
	9Jqqh8Or/BISUusHxucvanP3yJlUtMZLfixkgU/8lzK8dum1dDN7Cjy28W7P6HPd03AA4PnPO6u
	kLjeZ1og+tj4W2awHfr1fCvHnehquyrYLy7moN2dkuchUDZ/D2VqLXOPFhvDZPwd4OcrQIEGV1l
	rLsx6rDJvhQeCGCe5g+wGv2LfkVIfJYYXHcH1UzK5g4Unr0iCKLoS/1CgfHd16WPrk4Wy37B4FG
	nvu/yjV72FpqE+Mt8qmAfCp5N7HdcYSj+aUmgpdJJlL6DRZbTV3VhnYatUbTXlRAWTZxncqQbaq
	jnuH/LXIItLPG+WR1e42oZP+AWnVSibUGYUghaza1DXlDNAJ8AA4BOduhmEcT/1wZ+AEwYvPzK7
	6X/Z3mWx6yxJgAQD0MY2P6diA6e9giHEX08CTer97uKBSF6w2QSa4EmvZC8gZnXx/Dcb2goUibI
	JaaYcFgn71GwG4Gl44DaPuO1dEhu/ViQqOOrwFWLLm/0faDwgz4x48T32W6aFCxJBrBIl4tFXT3
	Kl1OmQvUApXH5CmFNhZVIrlDxtRhQZ8RiuDV53fx9NduUGMZ3zw==
X-Received: by 2002:a05:600d:82f1:b0:4a1:6992:f861 with SMTP id 5b1f17b1804b1-4bc0ecc4b03mr88746905e9.1.1796855592450;
        Wed, 09 Dec 2026 14:33:12 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from FRSMI25-LASER.home (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1a981011sm6222315e9.1.2026.12.09.14.33.11
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 14:33:12 -0800 (PST)
From: Yoann Congal <yoann.congal@smile.fr>
To: openembedded-core@lists.openembedded.org
Subject: [OE-core][blacksail 64/76] yocto-check-layer: don't skip entries when dropping invalid layers
Date: Wed,  9 Dec 2026 23:32:05 +0100
Message-ID: <87dfaeeb0b168d77c86a1bc28c153b913fc9e779.1796836614.git.yoann.congal@smile.fr>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1796836614.git.yoann.congal@smile.fr>
References: <cover.1796836614.git.yoann.congal@smile.fr>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 22:33:15 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252470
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
 
