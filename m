Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.77548.1797261731545156012
 for <openembedded-core@lists.openembedded.org>;
 Mon, 14 Dec 2026 07:22:11 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@linuxfoundation.org header.s=google header.b=ZUZiTM5I;
 spf=pass (domain: linuxfoundation.org, ip: 209.85.221.41, mailfrom: richard.purdie@linuxfoundation.org)
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4c4b8e58cfeso2669633f8f.3
        for <openembedded-core@lists.openembedded.org>; Mon, 14 Dec 2026 07:22:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1797261730; x=1797866530; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=T0cYfYPKCwGiKT74E2vvotX6QdwDigu87ICOcvmfrSU=;
        b=ZUZiTM5I4uF9yoFz/Yl7nhRqfpF4pIvyZET49sclDB/Ns9577OyuQn1MY9NSe0M304
         26tlZcmF3K557iMk1P+WkVYB60l7RkndpwKZxGOYZOWNqNS+7KZcTvf9fD3Z/rxIUYNy
         wjQmTXyhswycNreMaBUKaFJgIfGXT7YeLJdds=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797261730; x=1797866530;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=T0cYfYPKCwGiKT74E2vvotX6QdwDigu87ICOcvmfrSU=;
        b=TXeRZwcI+0Fkob27hijDDI3yJNc8yENeP6lJw7AYQ4u5UYJizXBiMMdH6ok/4JbVIT
         5eimYTLKaXhzAYNjrSc5513K5h7LZvsOAk4NnWNXbRzV8RcdQcDFRP4NXNWhWD7O14+o
         zRS+/XSa27K6oc04XsKCHRUZmkti0mHmotwTmywW7D8HSuAjzOvM8jcYf+bySfoGZIP/
         xMRE2Z1fwfcUqz480w/zpieesWg2LMd2d5RpSxOU2h8/qWqR5Cb/Tkom0eWXUD97/D8K
         P16/yCmvVf0sidLHGm0ZpD3D54gMVA+kcwpTIwZutxJFLOR9LLasBotf5WSRwVlEbgAW
         Y62w==
X-Gm-Message-State: APuU4Z9UcCR63PmEr8wiscLdxE1xsflQImhmobbPjfK/VhwU65YmYaDo
	9pj8ayd3wfo/MhBrZd9bs/frpXZY/qpXTX3djCLRLzFLhyxqgEw2QauCkSOVd0C3QQa+/gdRwgn
	6k7U+NEo=
X-Gm-Gg: AZFdTZdCoJr8y1t0baXSaiAHqwShdIrXxO/+vIYzZiob5ADTcwZCwjv4fHxQ/p2i9to
	uLpZ/VFfID5uJw2vbrkCIoQXuAHFudTNN611vG7oGfWx5+kG6eqKWmf6T/VZYQBTK2AJjJDRQtC
	CbTCGHfUUAi6FTGewPJFB3ojlZcPJ7lJDZZwY04VEPQt02ZlKsyydtbaNUjMzccsMa6Hb7xRmE8
	jc9aiK6vVUjfZ5yahybvynOS7bUYZ+mv5PdDB0R5nukoBbwYLx7fbEbWGIMPsAPezJ1N/7B+w5x
	Ow/J5I7U1YZ35GzXD6ncqJTRXbBYHQx0KWDP2ZH1WwZ3w/QmFqgOCNzGIYCu6g78+T2JLlgA/Ik
	+aD/P4D0DNMkKgLvtG1q5rewuNtO1W+jd8foYTp8TU61P4bfF+Ij5Jeq0qG9xrB9HqpUdeTNEWF
	R3vkLvAdW6nRtwAsQyw4pD3ugbkwziXwhqrGKiHsenPWrJlN1s01a0TFcjURtv8nmmg5XKGmzc5
	lMhFoVJWQDM1NiiYjSnhEPapT6mMXDJGK36YzoH6OE/iW4tDQE41zdqkKJmd2qhykxWP4VhIWtm
	lwBiuNA1OuSYHBLkW4G53YV59xS4VqqmxZsW6vpi/rwcF6gevd+AWf7yyvQGnnOvdV8oL9JWRcN
	KrQ==
X-Received: by 2002:a05:600c:b8d:b0:4a1:6992:f861 with SMTP id 5b1f17b1804b1-4bc368171bdmr131392425e9.1.1797261729823;
        Mon, 14 Dec 2026 07:22:09 -0800 (PST)
Return-Path: <richard.purdie@linuxfoundation.org>
Received: from max.int.rpsys.net ([2001:8b0:aba:5f3c:3156:10ef:b35:2278])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd88439372sm16577845e9.1.2026.12.14.07.22.08
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:22:08 -0800 (PST)
From: Richard Purdie <richard.purdie@linuxfoundation.org>
To: openembedded-core@lists.openembedded.org
Subject: [PATCH 09/26] cml1: Use getBool() for KCONFIG_CONFIG_ENABLE_MENUCONFIG
Date: Mon, 14 Dec 2026 15:21:40 +0000
Message-ID: <20261214152157.592491-9-richard.purdie@linuxfoundation.org>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261214152157.592491-1-richard.purdie@linuxfoundation.org>
References: <20261214152157.592491-1-richard.purdie@linuxfoundation.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 14 Dec 2026 15:22:13 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252821
Content-Type: text/plain; charset="utf-8"

Convert to use a boolean value and getBool as the access mechanism. The
printed references remain as strings but in the standard form.

AI-Generated: Uses Claude Opus 5.5
Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
---
 meta/classes-recipe/cml1.bbclass         | 4 ++--
 meta/classes-recipe/uboot-config.bbclass | 2 +-
 meta/lib/oeqa/selftest/cases/uboot.py    | 4 ++--
 scripts/lib/devtool/standard.py          | 2 +-
 4 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/meta/classes-recipe/cml1.bbclass b/meta/classes-recipe/cml1.bbclass
index d8bac57b774..d952dda251c 100644
--- a/meta/classes-recipe/cml1.bbclass
+++ b/meta/classes-recipe/cml1.bbclass
@@ -32,12 +32,12 @@ CROSS_CURSES_INC = '-DCURSES_LOC="<curses.h>"'
 TERMINFO = "${STAGING_DATADIR_NATIVE}/terminfo"
 
 KCONFIG_CONFIG_COMMAND ??= "menuconfig ${EXTRA_OEMAKE}"
-KCONFIG_CONFIG_ENABLE_MENUCONFIG ??= "true"
+KCONFIG_CONFIG_ENABLE_MENUCONFIG ??= True
 KCONFIG_CONFIG_ROOTDIR ??= "${B}"
 python do_menuconfig() {
     import shutil
 
-    if not bb.utils.to_boolean(d.getVar("KCONFIG_CONFIG_ENABLE_MENUCONFIG")):
+    if not d.getBool("KCONFIG_CONFIG_ENABLE_MENUCONFIG"):
         bb.fatal("do_menuconfig is disabled, please check KCONFIG_CONFIG_ENABLE_MENUCONFIG variable.")
         return
 
diff --git a/meta/classes-recipe/uboot-config.bbclass b/meta/classes-recipe/uboot-config.bbclass
index 6af3d9ba444..1ba5c18a2c1 100644
--- a/meta/classes-recipe/uboot-config.bbclass
+++ b/meta/classes-recipe/uboot-config.bbclass
@@ -244,7 +244,7 @@ python () {
                 d.setVar('KCONFIG_CONFIG_ROOTDIR', os.path.join("${B}", builddir))
             else:
                 # Disable menuconfig for multiple configs
-                d.setVar('KCONFIG_CONFIG_ENABLE_MENUCONFIG', "false")
+                d.setVar('KCONFIG_CONFIG_ENABLE_MENUCONFIG', False)
 }
 
 uboot_config_get_indexed_value () {
diff --git a/meta/lib/oeqa/selftest/cases/uboot.py b/meta/lib/oeqa/selftest/cases/uboot.py
index cea76eab90b..4813c6f487b 100644
--- a/meta/lib/oeqa/selftest/cases/uboot.py
+++ b/meta/lib/oeqa/selftest/cases/uboot.py
@@ -229,7 +229,7 @@ class UBootConfigTest(OESelftestTestCase):
         self.assertEqual(bb_vars["UBOOT_CONFIG_BINARY"], "defBinary ? defBinary ? binary3 ? ")
         self.assertEqual(bb_vars["UBOOT_CONFIG_MAKE_OPTS"], "OPT=1 ?  ? OPT=3 FOO=2 ? ")
         self.assertEqual(bb_vars["UBOOT_CONFIG_FRAGMENTS"], "fragment1a fragment1b ? fragment2 ?  ? ")
-        self.assertEqual(bb_vars["KCONFIG_CONFIG_ENABLE_MENUCONFIG"], "false")
+        self.assertEqual(bb_vars["KCONFIG_CONFIG_ENABLE_MENUCONFIG"], "False")
 
     def test_uboot_config_extract_single_config(self):
         """
@@ -288,7 +288,7 @@ class UBootConfigTest(OESelftestTestCase):
         self.assertEqual(bb_vars["UBOOT_CONFIG_BINARY"], "defBinary ? defBinary ? binary3 ? ")
         self.assertEqual(bb_vars["UBOOT_CONFIG_MAKE_OPTS"], " ?  ?  ? ")
         self.assertEqual(bb_vars["UBOOT_CONFIG_FRAGMENTS"], " ?  ?  ? ")
-        self.assertEqual(bb_vars["KCONFIG_CONFIG_ENABLE_MENUCONFIG"], "false")
+        self.assertEqual(bb_vars["KCONFIG_CONFIG_ENABLE_MENUCONFIG"], "False")
 
     def test_uboot_config_extract_error_missing_config(self):
         """
diff --git a/scripts/lib/devtool/standard.py b/scripts/lib/devtool/standard.py
index 9fb8937a272..2d06c4b9bd6 100644
--- a/scripts/lib/devtool/standard.py
+++ b/scripts/lib/devtool/standard.py
@@ -920,7 +920,7 @@ def modify(args, config, basepath, workspace):
                         '}\n')
             if rd.getVarFlag('do_menuconfig', 'task'):
                 f.write('\ndo_configure:append() {\n'
-                '    if [ ${@oe.types.boolean(d.getVar("KCONFIG_CONFIG_ENABLE_MENUCONFIG"))} = True ]; then\n'
+                '    if [ ${@d.getBool("KCONFIG_CONFIG_ENABLE_MENUCONFIG")} = True ]; then\n'
                 '        cp ${KCONFIG_CONFIG_ROOTDIR}/.config ${S}/.config.baseline\n'
                 '        ln -sfT ${KCONFIG_CONFIG_ROOTDIR}/.config ${S}/.config.new\n'
                 '    fi\n'
