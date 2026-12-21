Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.52558.1797867751488179255
 for <openembedded-core@lists.openembedded.org>;
 Mon, 21 Dec 2026 07:42:32 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@linuxfoundation.org header.s=google header.b=ZLwfe3f2;
 spf=pass (domain: linuxfoundation.org, ip: 209.85.221.48, mailfrom: richard.purdie@linuxfoundation.org)
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4efce28383aso826419f8f.1
        for <openembedded-core@lists.openembedded.org>; Mon, 21 Dec 2026 07:42:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1797867750; x=1798472550; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=lSQ0PRa2IqbopV0urzWe13lYKLuvMTKJTZ0K4yb+X90=;
        b=ZLwfe3f2V0ONIvIQygl7qaX7FzKt/SoU9Ift6b3OpuJ0T6ZFfmle9ubyi7dwWIEWnV
         vpLdb17dzTj+1ofivYuEv8ZCBkKRm6JZaBYDmAdwqWN8YoxTJ2Ziv39xSkXYy/xmhiCV
         lOtqcxG/cAyEuEchPj7/uo+Y624da7kjeS7Bw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797867750; x=1798472550;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=lSQ0PRa2IqbopV0urzWe13lYKLuvMTKJTZ0K4yb+X90=;
        b=1esoKziiEiEggTFRLg0g973fUSWXmz87fIsLxuYfU+mu3TdyGGtZE2CMMQlDl/R36t
         YjAmdYg3sItdNNeTCxs2M27/ByTZnwfHHV6ENqnSrsIWOiG13Lfv+koD8LI+9eQSwDyq
         pTKuveYU+YJyZXsMS88GRixSzoo03YYZWJ9g0iAeW2XscVzOt3s2n7v4ghy73xYkEnDd
         jhY4kEZbv6Ush8Uc4TB+m7wO7CDrhMWhJHd3uoezY2W0X0rDuxjtE2q0x/uk7pmtDbdk
         +0kW1xx2x7/WZinEDsZNA1psC3UaWWCEpkANAWWhj9Ez68pEcjjtwrPq8+mvSDkWCxfh
         Yqbw==
X-Gm-Message-State: AB4q+uHNOGw48tsogsBiN6PLQ5y9Xe0Ws+zZxNuSp3TWoQ8hjabfRw+c
	j1GB4l4dBwHbHv4XM0IRaBEPUlvgtVuhbKOs1Lffe03QptPyD7mzykhOcMALzZBELSL9obXxmkp
	UMutwc1M=
X-Gm-Gg: AZFdTZfIT26I17QUJq5Qc9Nui8XsLoJOrdDt5m4+KWFm1KKzCumrsFrLFWEJU5dGvCi
	8uO8/+KQCohXY4KG4mtx5x4lQ+HedQ4PM1scr5B7uWN1jWOoN3FM6g6UTjDCh5VuZ25lX6mkNrl
	ExWRAG2HHOjQMMLSIRRZsje2ZMhHDhmEFhPZtjKp6WvJbD3SGIk/4NVBuFWTNRuRJOJ58YRhN4H
	tUG3MjqW67ZSgOjasVykH6oGifVnIlyVlz9Cozo9wmOZ0R20Sv8EjfZpnnhFWnPu2FajBk6G2kS
	lyr1dSXRm5Wu4VYfLsdm5JOam1lhZ0RrZEQdEI5VHKR5jQhDEYUMhjnpJ7FLHw1wmh60/dSRhvq
	FqPUxWJiZLGycViE2xJpbY2QQtC+je5puzApjmQ1n0DxlynVRCz17IT8aOHZ+PJwf3D9Bk9Pf9s
	Mk657kFLmhJ7/d7BRt04XPswygJgF+H9C938FCcswizToimlGa+EvI2N8DFoqx17KR2KuNagbDJ
	JoYb5Pir5+Kb7BalqI6ehVIXEJ/val0G+GAs1WMnUkh17CJam2EEl4zZnUjDxGQ0XtJP1PA4yH8
	tD3J+Q/Czgnx4+GsZX8Hbo2YrxTsBflwXKL2I9Ie1UJO2O+ViGdlCUZAuDHboGGVQY/ROPCXfsf
	oxGjGnrePMCBLrf9eiiI5Xy4=
X-Received: by 2002:a05:6000:2c01:b0:4ef:dfb5:d638 with SMTP id ffacd0b85a97d-4efdfb5d7b7mr5036841f8f.14.1797867749508;
        Mon, 21 Dec 2026 07:42:29 -0800 (PST)
Return-Path: <richard.purdie@linuxfoundation.org>
Received: from max.int.rpsys.net ([2001:8b0:aba:5f3c:5f8e:b058:c86:3e2f])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efcbdb135asm9731615f8f.7.2026.12.21.07.42.28
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 07:42:28 -0800 (PST)
From: Richard Purdie <richard.purdie@linuxfoundation.org>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH] oe/types: Drop boolean type
Date: Mon, 21 Dec 2026 15:42:27 +0000
Message-ID: <20261221154227.1061886-1-richard.purdie@linuxfoundation.org>
X-Mailer: git-send-email 2.55.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 21 Dec 2026 15:42:40 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253486
Content-Type: text/plain; charset="utf-8"

With a native boolean type in bitbake, drop the oe.types code since it
is now not needed.

oe.types.boolean() usage can be replaced with bb.utils.to_boolean()
(and ultimately, d.getBool()).

Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
---
 meta/lib/oe/patch.py                        |  2 +-
 meta/lib/oe/qemu.py                         |  2 +-
 meta/lib/oe/types.py                        | 51 ++-------------------
 meta/lib/oe/utils.py                        |  4 +-
 meta/lib/oeqa/selftest/cases/fitimage.py    |  4 +-
 meta/lib/oeqa/selftest/cases/oelib/data.py  | 12 +----
 meta/lib/oeqa/selftest/cases/oelib/types.py | 34 --------------
 scripts/lib/devtool/deploy.py               |  2 +-
 8 files changed, 13 insertions(+), 98 deletions(-)

diff --git a/meta/lib/oe/patch.py b/meta/lib/oe/patch.py
index 2dba43f9019..23912f510ac 100644
--- a/meta/lib/oe/patch.py
+++ b/meta/lib/oe/patch.py
@@ -919,7 +919,7 @@ def patch_path(url, fetch, unpackdir, expand=True):
 
     urldata = fetch.ud[url]
     if "apply" in urldata.parm:
-        apply = oe.types.boolean(urldata.parm["apply"])
+        apply = bb.utils.to_boolean(urldata.parm["apply"])
         if not apply:
             return
     elif ext not in (".diff", ".patch"):
diff --git a/meta/lib/oe/qemu.py b/meta/lib/oe/qemu.py
index 5e0ee6087d7..384b97e85fd 100644
--- a/meta/lib/oe/qemu.py
+++ b/meta/lib/oe/qemu.py
@@ -74,7 +74,7 @@ def qemu_use_kvm(kvm, target_arch):
     """
 
     use_kvm = False
-    if kvm and oe.types.boolean(kvm):
+    if kvm and bb.utils.to_boolean(kvm):
         build_arch = os.uname()[4]
         if is_x86(build_arch) and is_x86(target_arch):
             use_kvm = True
diff --git a/meta/lib/oe/types.py b/meta/lib/oe/types.py
index 4b972e2d2eb..03bd5befb2d 100644
--- a/meta/lib/oe/types.py
+++ b/meta/lib/oe/types.py
@@ -131,47 +131,6 @@ def regex(value, regexflags=None):
         raise ValueError("Invalid regex value '%s': %s" %
                          (value, exc.args[0]))
 
-def boolean(value):
-    """
-    OpenEmbedded 'boolean' type.
-
-    To use this type, set a BitBake variable ``type`` flag
-    to ``boolean``, and its value depending on the expected behavior:
-
-    -  To return ``True``: ``yes``, ``y``, ``true``, ``t`` or ``1``.
-    -  To return ``False``: ``no``, ``n``, ``false``, ``f``, ``0`` or ``None``.
-
-    The variable can then be used with :py:func:`oe.data.typed_value`.
-
-    For example::
-
-        FOO = "yes"
-        FOO[type] = "boolean"
-
-    Then:
-
-    .. code-block:: python
-
-       if oe.data.typed_value("FOO", d):
-           # condition is met as FOO = "yes" so becomes "True"
-           ...
-    """
-    if value is None:
-        return False
-
-    if isinstance(value, bool):
-        return value
-
-    if not isinstance(value, str):
-        raise TypeError("boolean accepts a string, not '%s'" % type(value))
-
-    value = value.lower()
-    if value in ('yes', 'y', 'true', 't', '1'):
-        return True
-    elif value in ('no', 'n', 'false', 'f', '0'):
-        return False
-    raise ValueError("Invalid boolean value '%s'" % value)
-
 def integer(value, numberbase=10):
     """
     OpenEmbedded 'integer' type.
@@ -199,7 +158,7 @@ def integer(value, numberbase=10):
     return int(value, int(numberbase))
 
 _float = float
-def float(value, fromhex='false'):
+def float(value, fromhex=False):
     """
     OpenEmbedded 'float' type.
 
@@ -224,12 +183,12 @@ def float(value, fromhex='false'):
            ...
     """
 
-    if boolean(fromhex):
+    if bb.utils.to_boolean(fromhex):
         return _float.fromhex(value)
     else:
         return _float(value)
 
-def path(value, relativeto='', normalize='true', mustexist='false'):
+def path(value, relativeto='', normalize=True, mustexist=False):
     """
     OpenEmbedded 'path' type.
 
@@ -268,10 +227,10 @@ def path(value, relativeto='', normalize='true', mustexist='false'):
     """
     value = os.path.join(relativeto, value)
 
-    if boolean(normalize):
+    if bb.utils.to_boolean(normalize):
         value = os.path.normpath(value)
 
-    if boolean(mustexist):
+    if bb.utils.to_boolean(mustexist):
         try:
             with open(value, 'r'):
                 pass
diff --git a/meta/lib/oe/utils.py b/meta/lib/oe/utils.py
index 90f6e2c7cf5..2ef03d947c9 100644
--- a/meta/lib/oe/utils.py
+++ b/meta/lib/oe/utils.py
@@ -52,11 +52,11 @@ def conditional(variable, checkvalue, truevalue, falsevalue, d):
 def vartrue(var, iftrue, iffalse, d):
     """
     Check if the value of ``var`` (obtained using ``d``, the :term:`datastore`)
-    passed to :py:func:`oe.types.boolean` returns ``True`` and return the value
+    passed to :py:func:`bb.utils.to_boolean` returns ``True`` and return the value
     of ``iftrue`` if it does, otherwise return the value of ``iffalse``.
     """
     import oe.types
-    if oe.types.boolean(d.getVar(var)):
+    if bb.utils.to_boolean(d.getVar(var)):
         return iftrue
     else:
         return iffalse
diff --git a/meta/lib/oeqa/selftest/cases/fitimage.py b/meta/lib/oeqa/selftest/cases/fitimage.py
index 586eb5eff3b..a7a826bf613 100644
--- a/meta/lib/oeqa/selftest/cases/fitimage.py
+++ b/meta/lib/oeqa/selftest/cases/fitimage.py
@@ -1699,12 +1699,12 @@ class FitImagePyTests(KernelFitImageBase):
             bb_vars["FIT_DESC"], bb_vars["FIT_ADDRESS_CELLS"],
             bb_vars['HOST_PREFIX'], bb_vars['UBOOT_ARCH'], bb_vars['FIT_OS'],
             bb_vars["FIT_CONF_PREFIX"],
-            oe.types.boolean(bb_vars['FIT_KERNEL_SIGN_ENABLE']), bb_vars["UBOOT_SIGN_KEYDIR"],
+            bb.utils.to_boolean(bb_vars['FIT_KERNEL_SIGN_ENABLE']), bb_vars["UBOOT_SIGN_KEYDIR"],
             bb_vars["UBOOT_MKIMAGE"], bb_vars["UBOOT_MKIMAGE_DTCOPTS"],
             bb_vars["UBOOT_MKIMAGE_SIGN"], bb_vars["UBOOT_MKIMAGE_SIGN_ARGS"],
             bb_vars['FIT_HASH_ALG'], bb_vars['FIT_SIGN_ALG'], bb_vars['FIT_PAD_ALG'],
             bb_vars['UBOOT_SIGN_KEYNAME'],
-            oe.types.boolean(bb_vars['FIT_SIGN_INDIVIDUAL']), bb_vars['UBOOT_SIGN_IMG_KEYNAME']
+            bb.utils.to_boolean(bb_vars['FIT_SIGN_INDIVIDUAL']), bb_vars['UBOOT_SIGN_IMG_KEYNAME']
         )
 
         root_node.fitimage_emit_section_kernel("kernel-1", "linux.bin", "none",
diff --git a/meta/lib/oeqa/selftest/cases/oelib/data.py b/meta/lib/oeqa/selftest/cases/oelib/data.py
index 6b954343c3e..aa0b2622307 100644
--- a/meta/lib/oeqa/selftest/cases/oelib/data.py
+++ b/meta/lib/oeqa/selftest/cases/oelib/data.py
@@ -12,18 +12,8 @@ from unittest.case import TestCase
 import bb.data
 import oe.data
 
-# Tests for boolean variable handling (AI-generated, Claude Opus 5.5)
-
-class TestTypedValue(TestCase):
-    def test_boolean_values(self):
-        d = bb.data.init()
-        for name, value, expected in (("T", True, True), ("F", False, False),
-                                      ("S", "1", True), ("Z", "0", False)):
-            d.setVar(name, value)
-            d.setVarFlag(name, "type", "boolean")
-            self.assertIs(oe.data.typed_value(name, d), expected)
-
 class TestExport2Json(TestCase):
+    # Test boolean values work in exported json data
     def test_boolean_values(self):
         d = bb.data.init()
         d.setVar("STRVAR", "/some/path")
diff --git a/meta/lib/oeqa/selftest/cases/oelib/types.py b/meta/lib/oeqa/selftest/cases/oelib/types.py
index 73131385b5a..3e136f3fedf 100644
--- a/meta/lib/oeqa/selftest/cases/oelib/types.py
+++ b/meta/lib/oeqa/selftest/cases/oelib/types.py
@@ -7,40 +7,6 @@
 from unittest.case import TestCase
 from oe.maketype import create
 
-class TestBooleanType(TestCase):
-    def test_invalid(self):
-        self.assertRaises(ValueError, create, '', 'boolean')
-        self.assertRaises(ValueError, create, 'foo', 'boolean')
-        self.assertRaises(TypeError, create, object(), 'boolean')
-
-    def test_true(self):
-        self.assertTrue(create('y', 'boolean'))
-        self.assertTrue(create('yes', 'boolean'))
-        self.assertTrue(create('1', 'boolean'))
-        self.assertTrue(create('t', 'boolean'))
-        self.assertTrue(create('true', 'boolean'))
-        self.assertTrue(create('TRUE', 'boolean'))
-        self.assertTrue(create('truE', 'boolean'))
-
-    def test_false(self):
-        self.assertFalse(create('n', 'boolean'))
-        self.assertFalse(create('no', 'boolean'))
-        self.assertFalse(create('0', 'boolean'))
-        self.assertFalse(create('f', 'boolean'))
-        self.assertFalse(create('false', 'boolean'))
-        self.assertFalse(create('FALSE', 'boolean'))
-        self.assertFalse(create('faLse', 'boolean'))
-
-    def test_python_bool(self):
-        self.assertIs(create(True, 'boolean'), True)
-        self.assertIs(create(False, 'boolean'), False)
-
-    def test_bool_equality(self):
-        self.assertEqual(create('n', 'boolean'), False)
-        self.assertNotEqual(create('n', 'boolean'), True)
-        self.assertEqual(create('y', 'boolean'), True)
-        self.assertNotEqual(create('y', 'boolean'), False)
-
 class TestList(TestCase):
     def assertListEqual(self, value, valid, sep=None):
         obj = create(value, 'list', separator=sep)
diff --git a/scripts/lib/devtool/deploy.py b/scripts/lib/devtool/deploy.py
index afa81956256..e5ecd4f3f94 100644
--- a/scripts/lib/devtool/deploy.py
+++ b/scripts/lib/devtool/deploy.py
@@ -706,7 +706,7 @@ def register_commands(subparsers, context):
     strip_opts.add_argument('-S', '--strip',
                                help='Strip executables prior to deploying (default: %(default)s). '
                                     'The default value of this option can be controlled by setting the strip option in the [Deploy] section to True or False.',
-                               default=oe.types.boolean(context.config.get('Deploy', 'strip', default='0')),
+                               default=bb.utils.to_boolean(context.config.get('Deploy', 'strip', default=False)),
                                action='store_true')
     strip_opts.add_argument('--no-strip', help='Do not strip executables prior to deploy', dest='strip', action='store_false')
 
