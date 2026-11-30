Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.34566.1796052452533815233
 for <openembedded-core@lists.openembedded.org>;
 Mon, 30 Nov 2026 07:27:32 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@linuxfoundation.org header.s=google header.b=TpI+btM8;
 spf=pass (domain: linuxfoundation.org, ip: 209.85.128.44, mailfrom: richard.purdie@linuxfoundation.org)
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bb6adaf0f1so90687715e9.0
        for <openembedded-core@lists.openembedded.org>; Mon, 30 Nov 2026 07:27:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1796052451; x=1796657251; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=E8rxSQlkXLXzyUqqj3pYP/zM0aPsfm60fESyx9RDvJg=;
        b=TpI+btM81ZYSDo+tvNUO+AKy0lDpm6peR12KDQueBNxAVNMqCap9pJX43j6Gwq2HXc
         Ng6+jECQI6LyPLNbG9T9Yxr7uTT/KFW1/ZHHa5T5v4S6mYOF0Nk1bKg4zwHvY7J6+yPj
         4ok1KrvCuhKuxD2PsXA4duv0L9rUoDKxzr8w4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796052451; x=1796657251;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=E8rxSQlkXLXzyUqqj3pYP/zM0aPsfm60fESyx9RDvJg=;
        b=EtHOTM4L9mcr115BvF6TFVBif4h7+6E359zBonnTUIT92aQXWGe1uMW2lNPCH/Ewnv
         hUMR9Vglft/mmWYpNCtCn7ux0odS8UVGNL8o49vOCJwjC83f5DQ00fnz/NbR/qszfNLD
         rzyn7Bi2iTQZxpM2tvBjwpeVaxJMRRbDSr5AyW9OMLXoGv0bPFP3AkdKOPAePNlIkKNK
         TyV1EuQ58X1FTlq12obGM+dZp83f2Mht14P8Ku5PUdHvK3cfYlKn08fJKqQ95dDIjlUp
         G9vG1ivQaCMJgvHOoSQN5u4BNrIPt2yNe5HMaMxOHYAZGYdNy+d4yXmiQ04BDHuzNxJI
         OnRg==
X-Gm-Message-State: APuU4Z8r8zfAmTff++YtvlEqyRg8fWLFXNKkmQ5WWR7LaeP7/fHKZKQG
	HhZ3ySqKHqP/GrNBretU8FBfYftc+Wn7EHM458XKSLTroXDbOaQuk0A7OuNPce3s5mEo+vYTxkJ
	c0Y1+rSc=
X-Gm-Gg: AZFdTZdca3HjbJ1rLiinCbIJNyrgUer8+cko7cZZ/tnq2mD1djeuZkdlzC6AJM2n+M7
	FgtaOF+ppOWUPNqdEIBdUhUlliLagxhAaOxgrzZAhFSGOeHcpjGK3YZtZ8ugI7J5iJMZamR160m
	+/sBi09Lm7Nv5GLxa8t7RG4gLOibJIlc7mnUKX7xTbodHEGWyQIqWqmOdE0O8RGes71dj4+IhuH
	qVsWEGv4il+SMqKbxJdo+e/kp+k7wami2fWd48WfvDnAsbYM9yaegFxDVs4VyoAaqa/l/2MrAXD
	2IQ8ClabW9Y3EEww3bgD2zYmsvFQfKlr8FukiNsQjKAr8vSS4QzER512HV5uVk6eDB7vgPyXE5E
	2viXUA6pbmLMAjHQ9xJC/MA+vQKmJVxGtGwizA8n1KdpSdSep42KAdvhV0myPv7ZU3SSVJUyur4
	jm2IO5EOgTOa2OF5i6vFyWqhNrvkAShN/I2n/UMjPETHpThVbCPqe1VLxSnRYpP7p2aFHjuVRQZ
	7fpsxB/cYhPmY6rGpMyWTgRPR1Kw3B4DmcYiY4FKAY0amk18+JOVH/+rkqPSaRCg0oQSQc0FNnm
	wt8nOSceJsNERhu4QSv1v6WyWH9823XWjnexUXmeFUNzHuP5bX2qXck1t0ErJqd5ffgaosWsKxQ
	KFaQ=
X-Received: by 2002:a05:600c:37c3:b0:4bb:b7a7:8377 with SMTP id 5b1f17b1804b1-4bbb7a7837cmr217259645e9.32.1796052450660;
        Mon, 30 Nov 2026 07:27:30 -0800 (PST)
Return-Path: <richard.purdie@linuxfoundation.org>
Received: from max.int.rpsys.net ([2001:8b0:aba:5f3c:2444:81bb:2aff:8d84])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb8538b09bsm1704014155e9.4.2026.11.30.07.27.29
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 07:27:29 -0800 (PST)
From: Richard Purdie <richard.purdie@linuxfoundation.org>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH 16/16] checklayer: Update for layer format changes and removal of collections
Date: Mon, 30 Nov 2026 15:27:04 +0000
Message-ID: <20261130152704.3471590-16-richard.purdie@linuxfoundation.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261130152704.3471590-1-richard.purdie@linuxfoundation.org>
References: <20261130152704.3471590-1-richard.purdie@linuxfoundation.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 30 Nov 2026 15:27:41 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251625
Content-Type: text/plain; charset="utf-8"

Update to use the new layer format variables and the removal of collection
support.

AI-Generated: Uses Claude Opus 5.5
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
---
 scripts/lib/checklayer/__init__.py     | 91 +++++++++++---------------
 scripts/lib/checklayer/cases/common.py |  9 ++-
 scripts/yocto-check-layer              |  5 +-
 3 files changed, 45 insertions(+), 60 deletions(-)

diff --git a/scripts/lib/checklayer/__init__.py b/scripts/lib/checklayer/__init__.py
index 9d79ae9cd01..5fc2ef7058b 100644
--- a/scripts/lib/checklayer/__init__.py
+++ b/scripts/lib/checklayer/__init__.py
@@ -29,7 +29,11 @@ def _get_configurations(path):
             configs.append(f[:-5]) # strip .conf
     return configs
 
-def _get_layer_collections(layer_path, lconf=None, data=None):
+def _get_layer_info(layer_path, lconf=None, data=None):
+    """
+    Parse a layer's layer.conf and return a dict with its LAYERNAME, the names
+    of the layers it depends upon and the release series it is compatible with.
+    """
     import bb.parse
     import bb.data
 
@@ -49,28 +53,22 @@ def _get_layer_collections(layer_path, lconf=None, data=None):
         raise RuntimeError("Parsing of layer.conf from layer: %s failed" % layer_path)
     ldata.expandVarref('LAYERDIR')
 
-    collections = (ldata.getVar('BBFILE_COLLECTIONS') or '').split()
-    if not collections:
-        name = os.path.basename(layer_path)
-        collections = [name]
-
-    collections = {c: {} for c in collections}
-    for name in collections:
-        priority = ldata.getVar('BBFILE_PRIORITY_%s' % name)
-        pattern = ldata.getVar('BBFILE_PATTERN_%s' % name)
-        depends = ldata.getVar('LAYERDEPENDS_%s' % name)
-        compat = ldata.getVar('LAYERSERIES_COMPAT_%s' % name)
-        try:
-            depDict = bb.utils.explode_dep_versions2(depends or "")
-        except bb.utils.VersionStringException as vse:
-            bb.fatal('Error parsing LAYERDEPENDS_%s: %s' % (name, str(vse)))
+    layername = ldata.getVar('LAYERNAME') or os.path.basename(layer_path)
 
-        collections[name]['priority'] = priority
-        collections[name]['pattern'] = pattern
-        collections[name]['depends'] = ' '.join(depDict.keys())
-        collections[name]['compat'] = compat
+    def getVar(var):
+        return ldata.getVar(var) or ldata.getVar('%s_%s' % (var, layername))
+
+    try:
+        depDict = bb.utils.explode_dep_versions2(getVar('LAYERDEPENDS') or "")
+    except bb.utils.VersionStringException as vse:
+        bb.fatal('Error parsing LAYERDEPENDS for layer %s: %s' % (layername, str(vse)))
 
-    return collections
+    return {
+        'layername': layername,
+        'has_layername': bool(ldata.getVar('LAYERNAME')),
+        'depends': ' '.join(depDict.keys()),
+        'compat': getVar('LAYERSERIES_COMPAT'),
+    }
 
 def _detect_layer(layer_path):
     """
@@ -107,9 +105,9 @@ def _detect_layer(layer_path):
         if distros:
             is_distro = True
 
-    layer['collections'] = _get_layer_collections(layer['path'])
+    layer.update(_get_layer_info(layer['path']))
 
-    if layer_name == "meta" and "core" in layer['collections']:
+    if layer_name == "meta" and layer['layername'] == "oe-core":
         layer['type'] = LayerType.CORE
         layer['conf']['machines'] = machines
         layer['conf']['distros'] = distros
@@ -153,33 +151,28 @@ def detect_layers(layer_directories, no_auto):
 
 def _find_layer(depend, layers):
     for layer in layers:
-        if 'collections' not in layer:
-            continue
-
-        for collection in layer['collections']:
-            if depend == collection:
-                return layer
+        if layer.get('layername') == depend:
+            return layer
     return None
 
 def sanity_check_layers(layers, logger):
     """
-    Check that we didn't find duplicate collection names, as the layer that will
-    be used is non-deterministic. The precise check is duplicate collections
-    with different patterns, as the same pattern being repeated won't cause
-    problems.
+    Check that we didn't find duplicate layer names (LAYERNAME), as the layer
+    that will be used is non-deterministic and bitbake will refuse to use
+    both together.
     """
     import collections
 
     passed = True
     seen = collections.defaultdict(set)
     for layer in layers:
-        for name, data in layer.get("collections", {}).items():
-            seen[name].add(data["pattern"])
+        if 'layername' in layer:
+            seen[layer['layername']].add(layer['path'])
 
-    for name, patterns in seen.items():
-        if len(patterns) > 1:
+    for name, paths in seen.items():
+        if len(paths) > 1:
             passed = False
-            logger.error("Collection %s found multiple times: %s" % (name, ", ".join(patterns)))
+            logger.error("Layer name %s found multiple times: %s" % (name, ", ".join(sorted(paths))))
     return passed
 
 def get_layer_dependencies(layer, layers, logger):
@@ -188,8 +181,8 @@ def get_layer_dependencies(layer, layers, logger):
                     (depends, layer['name']))
 
         for depend in depends.split():
-            # core (oe-core) is suppose to be provided
-            if depend == 'core':
+            # oe-core is supposed to be provided
+            if depend == 'oe-core':
                 continue
 
             layer_depend = _find_layer(depend, layers)
@@ -209,24 +202,14 @@ def get_layer_dependencies(layer, layers, logger):
                 continue
 
             # Recursively process...
-            if 'collections' not in layer_depend:
-                continue
-
-            for collection in layer_depend['collections']:
-                collect_deps = layer_depend['collections'][collection]['depends']
-                if not collect_deps:
-                    continue
-                ret = recurse_dependencies(collect_deps, layer_depend, layers, logger, ret)
+            if layer_depend.get('depends'):
+                ret = recurse_dependencies(layer_depend['depends'], layer_depend, layers, logger, ret)
 
         return ret
 
     layer_depends = []
-    for collection in layer['collections']:
-        depends = layer['collections'][collection]['depends']
-        if not depends:
-            continue
-
-        layer_depends = recurse_dependencies(depends, layer, layers, logger, layer_depends)
+    if layer.get('depends'):
+        layer_depends = recurse_dependencies(layer['depends'], layer, layers, logger, layer_depends)
 
     # Note: [] (empty) is allowed, None is not!
     return layer_depends
diff --git a/scripts/lib/checklayer/cases/common.py b/scripts/lib/checklayer/cases/common.py
index 812bb6e637d..67610fa36ba 100644
--- a/scripts/lib/checklayer/cases/common.py
+++ b/scripts/lib/checklayer/cases/common.py
@@ -146,7 +146,10 @@ class CommonCheckLayer(OECheckLayerTestCase):
         if msg is not None:
             self.fail('Adding layer %s changed signatures.\n%s' % (self.tc.layer['name'], msg))
 
+    def test_layername(self):
+        self.assertTrue(self.tc.layer['has_layername'], "Layer %s does not set LAYERNAME in conf/layer.conf." \
+             % self.tc.layer['name'])
+
     def test_layerseries_compat(self):
-        for collection_name, collection_data in self.tc.layer['collections'].items():
-            self.assertTrue(collection_data['compat'], "Collection %s from layer %s does not set compatible oe-core versions via LAYERSERIES_COMPAT_collection." \
-                 % (collection_name, self.tc.layer['name']))
+        self.assertTrue(self.tc.layer['compat'], "Layer %s (%s) does not set compatible oe-core versions via LAYERSERIES_COMPAT." \
+             % (self.tc.layer['layername'], self.tc.layer['name']))
diff --git a/scripts/yocto-check-layer b/scripts/yocto-check-layer
index 9b00bf5b8f2..d98a14c9f52 100755
--- a/scripts/yocto-check-layer
+++ b/scripts/yocto-check-layer
@@ -44,9 +44,8 @@ def test_layer(td, layer, test_software_layer_signatures, run_tests):
 
 def dump_layer_debug(layer):
     logger.debug("Found layer %s (%s)" % (layer["name"], layer["path"]))
-    collections = layer.get("collections", {})
-    if collections:
-        logger.debug("%s collections: %s" % (layer["name"], ", ".join(collections)))
+    if "layername" in layer:
+        logger.debug("%s layer name: %s" % (layer["name"], layer["layername"]))
 
 def validate_layers(layers):
     valid_layers = []
