Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.20722.1797515149655651939
 for <openembedded-core@lists.openembedded.org>;
 Thu, 17 Dec 2026 05:45:50 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@bootlin.com header.s=dkim header.b=MyegZW4v;
 spf=pass (domain: bootlin.com, ip: 185.246.85.4, mailfrom: antonin.godard@bootlin.com)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 0BFB14E41984
	for <openembedded-core@lists.openembedded.org>; Thu, 17 Dec 2026 13:45:48 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id C1F16604ED
	for <openembedded-core@lists.openembedded.org>; Thu, 17 Dec 2026 13:45:47 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id E7727103C1CA6;
	Thu, 17 Dec 2026 14:45:42 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797515143; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding; bh=bnAw7Dp/j61F4WFI39Y3YomMbPjSsIics9CUaU6fhRo=;
	b=MyegZW4vQhf/Y1ZwowY/qVEQTFCY3AZlC8Itk0sQMxkSfm++a3HiMWXlcb6fS8eRoHfntd
	mAg5/kkwI3YDTncMoAOfQOHGtrREQLMQLIBBsjdxyciV0LZfoWZxyiL5Ti+2knmlMijenQ
	Ppxl3wKYAYURKCjI6RtSzK+Z929iTyIWTI2ZB1TpYLRHR4myRsSf1w/8sYEzr7Tk7DIesR
	VWVIjrgEylv5+Pv4cFLSzw/BSu1jiiU35IBkfio7qqvkjUuqtF7F7GuMnXcAsGvwCZJ05R
	FdH9Aet/P2XhjJzBxUzgpjo9ZFPG2xVs+WgSsBNT9yCPgQAPjqRuiH/6hOBeuQ==
From: Antonin Godard <antonin.godard@bootlin.com>
Date: Thu, 17 Dec 2026 14:45:03 +0100
Subject: [PATCH] lib/bblayers: add bitbake-layers show-distros
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-show-distros-v1-1-1bbeb5db5dc5@bootlin.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMywqAIBBA0V+JWSeo9IB+JVqUTjUtNJxeEP57V
 suzuPcGxkDI0GQ3BDyIybsElWdg5t5NKMgmg5a6UlrVgmd/Cku8Bc/CYF8MtRkLLUtIyRpwpOv
 btd1v3ocFzfY+IMYHu3QxIXAAAAA=
X-Change-ID: 20261217-show-distros-cea4b7cf4205
To: openembedded-core@lists.openembedded.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 Antonin Godard <antonin.godard@bootlin.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=4020;
 i=antonin.godard@bootlin.com; h=from:subject:message-id;
 bh=ogNz0gcpI23WhsWc5VgEk0NkacHqdlmTALagtfCOaCI=;
 b=owEBbQKS/ZANAwAKAdGAQUApo6g2AcsmYgBrI+eE7dWgrF4pmbaelu1e+7hmcs3pOSiDBrYQ5
 Ub9LSX+BRiJAjMEAAEKAB0WIQSGSHJRiN1AG7mg0//RgEFAKaOoNgUCayPnhAAKCRDRgEFAKaOo
 NuXSEACmS7mYU4i7d8td7pxjxiCI01Fu5m2bUFfFKS7wAwe0fz6zUKfpH2N398Bn5r9YaKUz16u
 AUzatYVP0Y14G0WTm6z36i7ZsxGMc6DSF3d6/9kKSmXrjanOS/nUooq9gLDuArHcwzeTs8GOZ59
 0udyocVZaj8N+cCEl4OK+oG2jTeMrTmN8c3kRj1QrYixwBfmsKlbvDijJQRwhfr0ujvdblmwTQx
 IqJ7hA0fNduqeBpv+mtXV0quJT02WQuYteRoCMWiXBPILDLp7g8c2TOGzzRoduJypChZsBhwSL6
 XeszkGe1is2Lh82iwc38nBD2BlBfM/TqawT5dbOm4kkwEFTuVY4Jw5fYOdjkFOZm3wAXUTozNU8
 eohBDJru64WcIXMeKRUrW5d4lLGHbF7L2k6u2q9qNmBRiMpbQOQ1WdNKx3q49N84xCkXQLTMrD6
 HQdQXOPdri0FkWK0qLH4bk7PcSO+LYrHilPlOcyOxReWAlWwCCTfqkF53BaZxGD/pZBimVmF1ns
 CScvoksG3txYGEN8ecL9naEhQHtF8F/JoTIOgwVJU6Hgayu+YvaAj3Ba35a7P03XgeJcj6iWGs/
 WLmiH7TQQTJZwaI+vuTvlb+09N8YRzHHTmMS31fY4oF76A8s/JqArrDSDZT4/reqL0BM6NK8YmG
 VSYPL6KhKBERjyg==
X-Developer-Key: i=antonin.godard@bootlin.com; a=openpgp;
 fpr=8648725188DD401BB9A0D3FFD180414029A3A836
X-Last-TLS-Session-Version: TLSv1.3
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 17 Dec 2026 13:45:55 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253200

Add a show-distros subcommand to bitbake-layers. Since the behavior of
this command is highly similar to show-machines, rename the
ShowMachinesPlugin class to ShowConfFilesPlugin, and make it
configurable so that it can return lists of machines or distros. The
logic remains the same.

Signed-off-by: Antonin Godard <antonin.godard@bootlin.com>
---
NOTE: depends on "utils: load_plugins: make it possible for plugins to
return lists" in BitBake.
---
 meta/lib/bblayers/conffiles.py | 46 ++++++++++++++++++++++++++++++++++++++++++
 meta/lib/bblayers/machines.py  | 37 ---------------------------------
 2 files changed, 46 insertions(+), 37 deletions(-)

diff --git a/meta/lib/bblayers/conffiles.py b/meta/lib/bblayers/conffiles.py
new file mode 100644
index 0000000000..d13cfb0259
--- /dev/null
+++ b/meta/lib/bblayers/conffiles.py
@@ -0,0 +1,46 @@
+#
+# Copyright OpenEmbedded Contributors
+#
+# SPDX-License-Identifier: GPL-2.0-only
+#
+
+import logging
+import pathlib
+
+from bblayers.common import LayerPlugin
+
+logger = logging.getLogger('bitbake-layers')
+
+def plugin_init(plugins):
+    return [
+        ShowConfFilesPlugin(conf_type="machine"),
+        ShowConfFilesPlugin(conf_type="distro"),
+    ]
+
+class ShowConfFilesPlugin(LayerPlugin):
+
+    def __init__(self, conf_type):
+        super().__init__()
+        self.conf_type = conf_type
+
+    def register_commands(self, sp):
+
+        def do_show_conf_files(args):
+            for layer_dir in self.bblayers:
+                layer_name = self.get_layer_name(layer_dir)
+
+                if args.layer and args.layer != layer_name:
+                    continue
+
+                for p in sorted(pathlib.Path(layer_dir).glob(f"conf/{self.conf_type}/*.conf")):
+                    if args.bare:
+                        logger.plain("%s" % (p.stem))
+                    else:
+                        logger.plain("%s (%s)" % (p.stem, layer_name))
+
+        do_show_conf_files.__doc__ = f"List the {self.conf_type}s available in the currently configured layers."
+
+        parser = self.add_command(sp, f"show-{self.conf_type}s", do_show_conf_files)
+
+        parser.add_argument('-b', '--bare', help='output just the names, not the source layer', action='store_true')
+        parser.add_argument('-l', '--layer', help='Limit to specified layer', default="")
diff --git a/meta/lib/bblayers/machines.py b/meta/lib/bblayers/machines.py
deleted file mode 100644
index 5fd970af0e..0000000000
--- a/meta/lib/bblayers/machines.py
+++ /dev/null
@@ -1,37 +0,0 @@
-#
-# Copyright OpenEmbedded Contributors
-#
-# SPDX-License-Identifier: GPL-2.0-only
-#
-
-import logging
-import pathlib
-
-from bblayers.common import LayerPlugin
-
-logger = logging.getLogger('bitbake-layers')
-
-def plugin_init(plugins):
-    return ShowMachinesPlugin()
-
-class ShowMachinesPlugin(LayerPlugin):
-    def do_show_machines(self, args):
-        """List the machines available in the currently configured layers."""
-
-        for layer_dir in self.bblayers:
-            layer_name = self.get_layer_name(layer_dir)
-
-            if args.layer and args.layer != layer_name:
-                continue
-
-            for p in sorted(pathlib.Path(layer_dir).glob("conf/machine/*.conf")):
-                if args.bare:
-                    logger.plain("%s" % (p.stem))
-                else:
-                    logger.plain("%s (%s)" % (p.stem, layer_name))
-
-
-    def register_commands(self, sp):
-        parser_show_machines = self.add_command(sp, "show-machines", self.do_show_machines)
-        parser_show_machines.add_argument('-b', '--bare', help='output just the machine names, not the source layer', action='store_true')
-        parser_show_machines.add_argument('-l', '--layer', help='Limit to machines in the specified layer')

---
base-commit: 2351ed5c6d4cfc44f3501a3613f99a195bc13ebe
change-id: 20261217-show-distros-cea4b7cf4205

