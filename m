Received: from fout-a8-smtp.messagingengine.com (fout-a8-smtp.messagingengine.com [103.168.172.151])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.19002.1796902950294604014
 for <openembedded-core@lists.openembedded.org>;
 Thu, 10 Dec 2026 03:42:30 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@pbarker.dev header.s=fm2 header.b=hpVchxgf;
 dkim=pass header.i=@messagingengine.com header.s=fm1 header.b=PWbz8GUJ;
 spf=pass (domain: pbarker.dev, ip: 103.168.172.151, mailfrom: paul@pbarker.dev)
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfout.phl.internal (Postfix) with ESMTP id 95670EC03FD
	for <openembedded-core@lists.openembedded.org>; Thu, 10 Dec 2026 06:42:29 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-04.internal (MEProxy); Thu, 10 Dec 2026 06:42:29 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pbarker.dev; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm2; t=1796902949;
	 x=1796989349; bh=bJw5LY8lgF/+7CAOTvJGZArPGEW5cWo1gaOFRqKVRn0=; b=
	hpVchxgf3zNaGl8PA067AiP/BBg5VYOO45QT1MP2PD6KF7ru72nuehX9S/AQ76Sv
	EkyfId0zpi9Z3Z6v2GZMAwST6ckK+azXX7lwtUwf6qR/xcnCnC9mkoykIEQk//fa
	mphk/AxkLuLYZToYQyb2tH4tdCuaEqQLhkoyR+XtUYrncW6XGr29h08JD2M513mC
	urcFtFNIV/jfGJfDVOrXBKLCBl8oiXO5GbPDIAhRsEhGYFNldLbZG6JRIrYMN0Ny
	VZxtpDxWwM/Upv1qh1Oq4TfxdX4HRSl34CIkLo3GBEU11yAuI9qgB0ofCl8ZKdOv
	nNQKRLvKOrlFDxeXwp5M3Q==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796902949; x=
	1796989349; bh=bJw5LY8lgF/+7CAOTvJGZArPGEW5cWo1gaOFRqKVRn0=; b=P
	Wbz8GUJdP0wxUcpM5XNB+wTTSLXs6XOnR7+9IHMnADaQIKFla+3x6Mos0E8JWAVe
	KfI1KoMKIP0I9s8SbISnXNsY6mF1xiaDmpw/LZ0RZ5IaNxOidZs/Mo0KsXtgGVAi
	18hcy0YiuxEhe6TkgE434BXWovaJiG7ScNJrWUxN+bzsxSpHHDq4/Ec6I3WnD2Oc
	ZneRWbqbB8GHYrLUpToPiUOMnGrh3gmhFYYO922NeTDB8YPWZO1coGon/o3uBkIc
	az4sQlgck5NjYTbduix19Plo0ccWktEFTnvhVCdM0KkvOzre7ZMiXjirMbtEyBFE
	V/L9BuZx7unLePCqARgAg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pbarker.dev a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796902949; d=pbarker.dev;
	mf=PHBhdWxAcGJhcmtlci5kZXY+;
	rt=PG9wZW5lbWJlZGRlZC1jb3JlQGxpc3RzLm9wZW5lbWJlZGRlZC5vcmc+;
	s=fm2:rsa-sha256:fiOAX5qCNuYcbKkX5cWwwcuflfN9F4E+62ik4hmOOZ7VZvk
	LgOR+iIY3/j5CdPBLsvwdnpOfWtmYYNPumQ50mvzLXuF8jeny2aeY8nrDV00Ljv9
	t3WMslmLC5TAHFf8zlhLtX2F6EPkBEq1PCvubHdjGSRnjJevRk5Eb9loM094dC4C
	K6XnUZtu2tJgsHFlZC6lG/bS4DXPVIAY7e6gFD/yC8aAcwY+UGPqMAaC+qFqVOMK
	vI+7IcMW/qeyfPgswxNqQPQyFdbs9E1MIhaZYLmoQggdgsv5e4ShPgeaAcwQ3a4+
	XAA7RHa1fku7/oY0TYd1Jqa+gHLqJlcc1HgpJ6w==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:qCiAbLtL8vYcA/WSRbXAXCh4gY4sqJGt2xsAVAFJ4cY=:/8O+/a8MpfedS3QS+F3n4u32JYQcDShlTW3yyoZr2Us=;
X-ME-Sender: <xms:JZAaa_hZli9Yp5IubgeD942e6PllSZ03o8DLl5MABg0cBY5raAw6Eg>
    <xme:JZAaayC-DDFFFL6MXK1NqZPiZ2u6PVqYiqj8BVhs-_4ZHhxNA2fPp3-zmhGd5A7mV
    kJLgRNDgOgjQmYEAVG4hww3baP37YV8h5iPVLbA4_k1FWgH_iD_fZqX>
X-ME-Received: <xmr:JZAaa8upBo_36TpB-zJm6IKl84Gp7rKb_YQ3mww0hWFk9gbBQwPkUBj-kfSxt0joMXa6xQOo1YP8iZBwE5G_5zFecsq9OuHE0HkTvHnr>
X-ME-Proxy-Cause: dmFkZTFylfDM/UTXbry3oWmMv9PlYpEWLhEvCnNrBnk9Zt+YlXG6nu0Q7goNQ+tJbs6G41
    eNYmo2ffAlhyB86PFQGeLUAIwB1Ysa1KlJIIQ5WFxpXsLLDXXHuwuZ/bIx8ZVyXksPItSu
    2oHlApl/whril/8SS98KZ6RNrCwH7aVlCFdLxlNMGjRDYWdN7ztxvbO12B7gOCEndD2rth
    ftchE1tuXhtlaf83oLU9uaKlzaL8uCBYjhKLetypkRw0UBygknBUdq+pvtPY4p19sOT7ve
    oGsl0kweBBm5j9lRQmIBK0RTlMUx/OHxxg6BbwNoAaNs2PG5uHa70WBHg+/J7q7J57g3Sq
    JD6zFDEzCVM8oIrQz5ddvGJKhSe6TAasaYW5b9wtLwnDFJW6vZ8rAeWUTtuifx/O6AcpAe
    r8rbMc8VSNKTbGJuqVRLa6XBbkvHravRoRbdjtMC45RdPalYyf3COXUqb36wSGW9c/W+SP
    tV500zaRLG26JpqSd4FeWwiu6NnxuKsclt8306GRMmaoX/euB3orrqyh6ALHnnt460tqHm
    3ILqvD2nPjNi1HoB/AvKxQ+oo4yqYET9ogea7gyMyRpcqhvM2inWw/pmSdSbJKoGSOgqv5
    VdhzCEOXQl4LLQR14a7Q1MoKXv8tqAaWeZwD824R6QS9Pal1IOLrE4aSQYeQ
X-ME-Proxy: <xmx:JZAaa3b2YJugRwouO0cklMJZE7F0g2CG-AM-KIVkbqbF5BeJrVCdlA>
    <xmx:JZAaa_VxRbiev78nATeHwuhErxioyay44bXsqPso3QyLKl0K_Y2d4w>
    <xmx:JZAaa76OZ_vAG3MQtKaKTq6Cy_zzR7iWFS9PfCeLHO575Y8_6VsqXA>
    <xmx:JZAaa6gtE0z4PLRQ-9QBA5F1b5ce2vRbI_iUnWgYGJFrrjavQwieow>
    <xmx:JZAaa8HYzDpCbXIi9i8PZp2MYY7fI-sEGnwlEKxOzJETObW4dpTCmapI>
Feedback-ID: i51494658:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 10 Dec 2026 06:42:29 -0500 (EST)
From: Paul Barker <paul@pbarker.dev>
Date: Thu, 10 Dec 2026 11:42:11 +0000
Subject: [PATCH 07/10] checklayer: Improve initial layer validation
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-checklayer-v1-7-70756034ea55@pbarker.dev>
References: <20261210-checklayer-v1-0-70756034ea55@pbarker.dev>
In-Reply-To: <20261210-checklayer-v1-0-70756034ea55@pbarker.dev>
To: openembedded-core@lists.openembedded.org
Cc: Paul Barker <paul@pbarker.dev>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openssh-sha256; t=1796902943; l=10587;
 i=paul@pbarker.dev; s=id_piv_33200296; h=from:subject:message-id;
 bh=/8O+/a8MpfedS3QS+F3n4u32JYQcDShlTW3yyoZr2Us=;
 b=U1NIU0lHAAAAAQAAAGgAAAATZWNkc2Etc2hhMi1uaXN0cDI1NgAAAAhuaXN0cDI1NgAAAEEEQ
 dOfZ4fCf9WdA7cHWnYqW4P6zifYTwJ18a3l28hvdGt3M0CTKu/FWpwoh+x5E487TvYA9iW0goTM
 GGtdemFzVgAAAAZwYXRhdHQAAAAAAAAABnNoYTUxMgAAAGQAAAATZWNkc2Etc2hhMi1uaXN0cDI
 1NgAAAEkAAAAgO7ZCXqQfzba3vUPIvih0LM+5rmKhia/MvFO8+1JpoFIAAAAhAJ2MNxKmM+ZAVK
 7JF8iFACssj9Es5bCJZqpVvpo+jTbq
X-Developer-Key: i=paul@pbarker.dev; a=openssh;
 fpr=SHA256:IlqExt9TPtGqXrqYg/YPMlsWlOGC6AVubz/PwuYw6KY
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 10 Dec 2026 11:42:36 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252512

Do not drop invalid layers early, instead keep them in the layers list
until we actually start testing. This ensures that running
yocto-check-layer for invalid layers always gives a non-zero exit code.

For layers which have both machines and distros, do not abort the
testing early. Continue to run all the bsp and distro test cases so that
users can see all their problems in one go. Add a new
test_not_bsp_and_distro case which will fail for these layers,
excluding oe-core.

To support this, replace the LayerType enumeration with a few simple
boolean values - is_valid, is_bsp and is_distro.

Signed-off-by: Paul Barker <paul@pbarker.dev>
---
 scripts/lib/checklayer/__init__.py     | 37 ++++++++--------------------------
 scripts/lib/checklayer/cases/bsp.py    |  4 ++--
 scripts/lib/checklayer/cases/common.py | 11 +++++++---
 scripts/lib/checklayer/cases/distro.py |  3 +--
 scripts/yocto-check-layer              | 31 +++++++++-------------------
 5 files changed, 28 insertions(+), 58 deletions(-)

diff --git a/scripts/lib/checklayer/__init__.py b/scripts/lib/checklayer/__init__.py
index 3166593e10db..3b71b0f0689b 100644
--- a/scripts/lib/checklayer/__init__.py
+++ b/scripts/lib/checklayer/__init__.py
@@ -12,14 +12,6 @@ from enum import Enum
 
 import bb.tinfoil
 
-class LayerType(Enum):
-    BSP = 0
-    DISTRO = 1
-    SOFTWARE = 2
-    CORE = 3
-    ERROR_NO_LAYER_CONF = 98
-    ERROR_BSP_DISTRO = 99
-
 def _get_configurations(path):
     configs = []
 
@@ -84,44 +76,31 @@ def _detect_layer(layer_path):
     layer['name'] = layer_name
     layer['path'] = layer_path
     layer['conf'] = {}
+    layer['is_bsp'] = False
+    layer['is_distro'] = False
+    layer['is_valid'] = False
 
     if not os.path.isfile(os.path.join(layer_path, 'conf', 'layer.conf')):
-        layer['type'] = LayerType.ERROR_NO_LAYER_CONF
         return layer
+    layer['is_valid'] = True
 
     machine_conf = os.path.join(layer_path, 'conf', 'machine')
     distro_conf = os.path.join(layer_path, 'conf', 'distro')
 
-    is_bsp = False
-    is_distro = False
-
     if os.path.isdir(machine_conf):
         machines = _get_configurations(machine_conf)
         if machines:
-            is_bsp = True
+            layer['is_bsp'] = True
+            layer['conf']['machines'] = machines
 
     if os.path.isdir(distro_conf):
         distros = _get_configurations(distro_conf)
         if distros:
-            is_distro = True
+            layer['is_distro'] = True
+            layer['conf']['distros'] = distros
 
     layer.update(_get_layer_info(layer['path']))
 
-    if layer_name == "meta" and layer['layername'] == "oe-core":
-        layer['type'] = LayerType.CORE
-        layer['conf']['machines'] = machines
-        layer['conf']['distros'] = distros
-    elif is_bsp and is_distro:
-        layer['type'] = LayerType.ERROR_BSP_DISTRO
-    elif is_bsp:
-        layer['type'] = LayerType.BSP
-        layer['conf']['machines'] = machines
-    elif is_distro:
-        layer['type'] = LayerType.DISTRO
-        layer['conf']['distros'] = distros
-    else:
-        layer['type'] = LayerType.SOFTWARE
-
     return layer
 
 def detect_layers(layer_directories, no_auto):
diff --git a/scripts/lib/checklayer/cases/bsp.py b/scripts/lib/checklayer/cases/bsp.py
index 05a3d89178fc..40822b1788f3 100644
--- a/scripts/lib/checklayer/cases/bsp.py
+++ b/scripts/lib/checklayer/cases/bsp.py
@@ -5,13 +5,13 @@
 
 import unittest
 
-from checklayer import LayerType, get_signatures, check_command, get_depgraph
+from checklayer import get_signatures, check_command, get_depgraph
 from checklayer.case import OECheckLayerTestCase
 
 class BSPCheckLayer(OECheckLayerTestCase):
     @classmethod
     def setUpClass(self):
-        if self.tc.layer['type'] not in (LayerType.BSP, LayerType.CORE):
+        if not self.tc.layer["is_bsp"]:
             raise unittest.SkipTest("BSPCheckLayer: Layer %s isn't BSP one." %\
                 self.tc.layer['name'])
         # test_machine_world and test_machine_signatures share one world
diff --git a/scripts/lib/checklayer/cases/common.py b/scripts/lib/checklayer/cases/common.py
index 37b7c62779d5..39c44fff76db 100644
--- a/scripts/lib/checklayer/cases/common.py
+++ b/scripts/lib/checklayer/cases/common.py
@@ -7,7 +7,7 @@ import glob
 import os
 import unittest
 import re
-from checklayer import get_signatures, LayerType, check_command, compare_signatures, get_git_toplevel
+from checklayer import get_signatures, check_command, compare_signatures, get_git_toplevel
 from checklayer.case import OECheckLayerTestCase
 
 class CommonCheckLayer(OECheckLayerTestCase):
@@ -27,7 +27,7 @@ class CommonCheckLayer(OECheckLayerTestCase):
         5. The README contains at least one email address
         If the README references another README file, steps 3, 4, and 5 are skipped.
         """
-        if self.tc.layer['type'] == LayerType.CORE:
+        if self.tc.layer["layername"] == "oe-core":
             raise unittest.SkipTest("Core layer's README is top level")
 
         # The top-level README file may have a suffix (like README.rst or README.txt).
@@ -82,7 +82,7 @@ class CommonCheckLayer(OECheckLayerTestCase):
         Test that the layer has a SECURITY.md (or similar) file, either in the
         layer itself or at the top of the containing git repository.
         """
-        if self.tc.layer["type"] == LayerType.CORE:
+        if self.tc.layer["layername"] == "oe-core":
             raise unittest.SkipTest("Core layer's SECURITY is top level")
 
         filename = self.find_file_by_name(("SECURITY", "SECURITY.*"))
@@ -151,3 +151,8 @@ class CommonCheckLayer(OECheckLayerTestCase):
     def test_layerseries_compat(self):
         self.assertTrue(self.tc.layer['compat'], "Layer %s (%s) does not set compatible oe-core versions via LAYERSERIES_COMPAT." \
              % (self.tc.layer['layername'], self.tc.layer['name']))
+
+    def test_not_bsp_and_distro(self):
+        if (self.tc.layer["is_bsp"] and self.tc.layer["is_distro"]) \
+                and not self.tc.layer["layername"] == "oe-core":
+            self.fail("Layer %s is both a BSP and a DISTRO layer, this is not valid." % self.tc.layer["name"])
diff --git a/scripts/lib/checklayer/cases/distro.py b/scripts/lib/checklayer/cases/distro.py
index 49ea7167b694..9d05db0b2031 100644
--- a/scripts/lib/checklayer/cases/distro.py
+++ b/scripts/lib/checklayer/cases/distro.py
@@ -5,13 +5,12 @@
 
 import unittest
 
-from checklayer import LayerType
 from checklayer.case import OECheckLayerTestCase
 
 class DistroCheckLayer(OECheckLayerTestCase):
     @classmethod
     def setUpClass(self):
-        if self.tc.layer['type'] not in (LayerType.DISTRO, LayerType.CORE):
+        if not self.tc.layer["is_distro"]:
             raise unittest.SkipTest("DistroCheckLayer: Layer %s isn't Distro one." %\
                 self.tc.layer['name'])
 
diff --git a/scripts/yocto-check-layer b/scripts/yocto-check-layer
index 23a01022562b..5b14e2314adc 100755
--- a/scripts/yocto-check-layer
+++ b/scripts/yocto-check-layer
@@ -24,7 +24,7 @@ import scriptpath
 scriptpath.add_oe_lib_path()
 scriptpath.add_bitbake_lib_path()
 
-from checklayer import LayerType, detect_layers, add_layers, add_layer_dependencies, get_layer_dependencies, get_signatures, check_bblayers, sanity_check_layers
+from checklayer import detect_layers, add_layers, add_layer_dependencies, get_layer_dependencies, get_signatures, check_bblayers, sanity_check_layers
 from oeqa.utils.commands import get_bb_vars
 
 PROGNAME = 'yocto-check-layer'
@@ -47,22 +47,6 @@ def dump_layer_debug(layer):
     if "layername" in layer:
         logger.debug("%s layer name: %s" % (layer["name"], layer["layername"]))
 
-def validate_layers(layers):
-    valid_layers = []
-    for layer in layers:
-        if layer['type'] == LayerType.ERROR_BSP_DISTRO:
-            logger.error("%s: Can't be DISTRO and BSP type at the same time."\
-                     " Both conf/distro and conf/machine folders were found."\
-                     % layer['name'])
-        elif layer['type'] == LayerType.ERROR_NO_LAYER_CONF:
-            logger.info("%s: Doesn't have conf/layer.conf file, so ignoring"\
-                     % layer['name'])
-        else:
-            logger.info("%s: %s, %s" % (layer['name'], layer['type'],
-                layer['path']))
-            valid_layers.append(layer)
-    return valid_layers
-
 def main():
     parser = argparse.ArgumentParser(
             description="Yocto Project layer checking tool",
@@ -136,7 +120,8 @@ def main():
         return 1
 
     logger.info("Detected layers:")
-    layers = validate_layers(layers)
+    for layer in layers:
+        logger.info("%s: %s" % (layer['name'], layer['path']))
     # Keep dep_layers in sync when it previously shared the layers list.
     if not args.dependency:
         dep_layers = layers
@@ -170,13 +155,16 @@ def main():
     results_status = collections.OrderedDict()
 
     for layer in layers:
-        if layer['type'] in (LayerType.ERROR_NO_LAYER_CONF, LayerType.ERROR_BSP_DISTRO):
+        if not layer["is_valid"]:
+            logger.info('Skipping invalid layer %s.' % layer['name'])
+            results[layer['path']] = None
+            results_status[layer['path']] = 'FAIL (Invalid layer)'
             continue
 
         # Reset to a clean backup copy for each run
         shutil.copyfile(bblayersconf + '.backup', bblayersconf)
 
-        if layer['type'] not in (LayerType.CORE, ) and check_bblayers(bblayersconf, layer['path'], logger):
+        if layer['layername'] != "oe-core" and check_bblayers(bblayersconf, layer['path'], logger):
             logger.info("%s already in %s. To capture initial signatures, layer under test should not present "
                "in BBLAYERS. Please remove %s from BBLAYERS." % (layer['name'], bblayersconf, layer['name']))
             results[layer['path']] = None
@@ -184,8 +172,7 @@ def main():
             continue
 
         logger.info('')
-        logger.info("Setting up for %s(%s), %s" % (layer['name'], layer['type'],
-            layer['path']))
+        logger.info("Setting up for %s, %s" % (layer['name'], layer['path']))
 
         missing_dependencies = not add_layer_dependencies(bblayersconf, layer, dep_layers, logger)
         if not missing_dependencies:

-- 
2.56.1

