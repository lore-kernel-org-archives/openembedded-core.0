Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.11997.1796995957741198727
 for <openembedded-core@lists.openembedded.org>;
 Fri, 11 Dec 2026 05:32:39 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@bootlin.com header.s=dkim header.b=FpQMc3N+;
 spf=pass (domain: bootlin.com, ip: 185.246.84.56, mailfrom: antonin.godard@bootlin.com)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id BE6631A1A51
	for <openembedded-core@lists.openembedded.org>; Fri, 11 Dec 2026 13:32:35 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 8B5CE60223
	for <openembedded-core@lists.openembedded.org>; Fri, 11 Dec 2026 13:32:35 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 1064411ED07C7;
	Fri, 11 Dec 2026 14:32:30 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796995951; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding; bh=/x6FP9lO4tl9EM4L6nqwVHe3WM8aaBqrim8pnbCCPic=;
	b=FpQMc3N+W6LJd2MBcYb2YSVtmjFZZo0N7HSqxaFpxRDEWyDg0oNZ0LSiSYyz2IeZjuExsq
	ICn0ejSoHp3KJMYis8ADWF7MXp1QKUouba0AQGYGi+/j/62ekf846T/9SpYm0p6MLRK5AG
	kIMdtCMdJVL2vAk2rE21EAYsgNQfqaRcCCLM/RhL/071FJ21YL9mgQasdDLvMZ4dW9Q9cE
	HKxQnJti3tds0+SCkYvmR9kI4f0QhiSBIJLJV1gXditidurIzI6NnyZBfEySeOPNoxPvYt
	0XH+woPIQ+xc5UWPH0WIj9B4z3Rf6Q/kJXz0ZXekLk+2OEUAXjT2oWsDdJts1w==
From: Antonin Godard <antonin.godard@bootlin.com>
Date: Fri, 11 Dec 2026 14:32:06 +0100
Subject: [PATCH] scripts: add opt-in auto-completion for most scripts
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-argcomplete-v1-1-2825dd32cd83@bootlin.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMywqDMBBG4VeRWTfgBBH0VUoXmfhXR7yRqAjiu
 5vW5bc456SIoIhUZycF7Bp1nhL4lZHv3NTCaJNMNrclW2bjQuvncRmwwkgl3EjhxeWgVCwBXz3
 +t/fncdykh19/C7quG8On4LpvAAAA
X-Change-ID: 20261211-argcomplete-b9b1db4cba0e
To: openembedded-core@lists.openembedded.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 Antonin Godard <antonin.godard@bootlin.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=25514;
 i=antonin.godard@bootlin.com; h=from:subject:message-id;
 bh=hZImu1BBFS+khLJvYB0gQhF/+0W64DG6jH4sC+4MI/s=;
 b=owEBbQKS/ZANAwAKAdGAQUApo6g2AcsmYgBrG/tj8kr+Fety4mL0Oh8375LihR+Qk+HXuD+k6
 rB/LPhQxNOJAjMEAAEKAB0WIQSGSHJRiN1AG7mg0//RgEFAKaOoNgUCaxv7YwAKCRDRgEFAKaOo
 NoHKD/4kMmFxj02FMocQW/41IlAWjk9YiyBWt9Huu4riVoUigv4UTsiEJuO3B74yJFEry1PS1ZD
 X6kV4qkft8EqRDIrNIQ3lgw7fWTQUA2VbGcsB2bk60krpzfejeuLzqxvub8NXhSQBpOtNwMt3TQ
 /tMERt8mHSAKyPY+IwaCTouY6VJSz4EZ7ERwnlzIgFP+9Zxe7yeYfwqbdLcstTHZm21b5wwjeVH
 fAZ+AK1OIZpPKyZOeeIwmvqNOoEweLr1vypSFbk6rXeTMHfYdU2ME3QQu4AbNf/nLDJoYixIQIv
 5qYcCeMNXTvWG8aaQbej/MYzdBb6WsbilYSYIGyeRJv+Vy+pzRFeLmiJo3TTZ2foxEuOCuolVMs
 vVjY9Qx+18bYIG8zTOcJhABGUOXldXPMwY+FvKVBypxfVXDoHGrUSpCCpB3kvVNnJ2tOgsCMkDm
 OlNpsej1MzH++Y4hZTN4sCxTNPqKtmDraGIbrhNjmDe7ZX3oGag+vlpgn06lqOtZ+dJslb3hy8v
 H8/bXXiUiT54dPc/MOAevxSGmQoho+YIjBUu7NuLCVH4GruwH9/ShSnUuuIssKBEsM/qLv7EJBu
 V4mc+hy/LTtWCw0dQSYLD1nA69J4/rP1vMRDG6zVXMI+oc2bHMZU/QAOi7B1Lvh4y8sFYCYHE4m
 4qjZw4s/V2Dcipw==
X-Developer-Key: i=antonin.godard@bootlin.com; a=openpgp;
 fpr=8648725188DD401BB9A0D3FFD180414029A3A836
X-Last-TLS-Session-Version: TLSv1.3
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 11 Dec 2026 13:32:43 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252625

After BitBake commit [1], we have a helper function to autocomplete
scripts using argcomplete, an opt-in completion helper for bash/zsh.
Like BitBake programs, add the call to the helper to provide automatic
completion when argcomplete is installed and configured.

[1]: https://git.openembedded.org/bitbake/commit/?id=8f33e52a1a2205c6dfd26368239f1bada868bd6b

Signed-off-by: Antonin Godard <antonin.godard@bootlin.com>
---
 scripts/bblock                     | 5 +++++
 scripts/buildhistory-diff          | 4 ++++
 scripts/buildstats-diff            | 6 ++++++
 scripts/buildstats-summary         | 5 +++++
 scripts/devtool                    | 8 +++++---
 scripts/install-buildtools         | 5 +++++
 scripts/oe-build-perf-report       | 4 ++++
 scripts/oe-build-perf-test         | 4 ++++
 scripts/oe-check-sstate            | 5 +++++
 scripts/oe-debuginfod              | 7 ++++++-
 scripts/oe-depends-dot             | 5 +++++
 scripts/oe-git-archive             | 6 ++++++
 scripts/oe-pkgdata-browser         | 7 ++++++-
 scripts/oe-pkgdata-util            | 4 ++++
 scripts/oe-publish-sdk             | 5 +++++
 scripts/oe-selftest                | 5 +++++
 scripts/oe-setup-build             | 5 +++++
 scripts/oe-setup-layers            | 5 +++++
 scripts/oe-test                    | 5 +++++
 scripts/patchtest-get-branch       | 4 ++++
 scripts/pull-spdx-licenses.py      | 6 ++++++
 scripts/recipetool                 | 4 ++++
 scripts/resulttool                 | 4 ++++
 scripts/send-error-report          | 5 +++++
 scripts/sstate-cache-management.py | 5 +++++
 scripts/verify-bashisms            | 4 ++++
 scripts/yocto-check-layer          | 5 +++++
 scripts/yocto_testresults_query.py | 5 +++++
 28 files changed, 137 insertions(+), 5 deletions(-)

diff --git a/scripts/bblock b/scripts/bblock
index 0082059af8..e1f582e62a 100755
--- a/scripts/bblock
+++ b/scripts/bblock
@@ -1,4 +1,6 @@
 #!/usr/bin/env python3
+# PYTHON_ARGCOMPLETE_OK
+#
 # bblock
 # lock/unlock task to latest signature
 #
@@ -22,6 +24,7 @@ scriptpath.add_bitbake_lib_path()
 
 import bb.tinfoil
 import bb.msg
+import bb.utils
 
 import argparse_oe
 
@@ -126,6 +129,8 @@ def main():
         help="Dump generated bblock.conf file",
     )
 
+    bb.utils.try_autocomplete(parser)
+
     global_args, unparsed_args = parser.parse_known_args()
 
     with bb.tinfoil.Tinfoil() as tinfoil:
diff --git a/scripts/buildhistory-diff b/scripts/buildhistory-diff
index aefe8b9fae..c83cd0063f 100755
--- a/scripts/buildhistory-diff
+++ b/scripts/buildhistory-diff
@@ -1,4 +1,5 @@
 #!/usr/bin/env python3
+# PYTHON_ARGCOMPLETE_OK
 
 # Report significant differences in the buildhistory repository since a specific revision
 #
@@ -12,6 +13,8 @@ import sys
 import os
 import argparse
 
+import bb.utils
+
 # Ensure PythonGit is installed (buildhistory_analysis needs it)
 try:
     import git
@@ -70,6 +73,7 @@ def get_args_parser():
 def main():
 
     parser = get_args_parser()
+    bb.utils.try_autocomplete(parser)
     args = parser.parse_args()
 
     if len(args.revisions) > 2:
diff --git a/scripts/buildstats-diff b/scripts/buildstats-diff
index df1df432f1..0a158e73d1 100755
--- a/scripts/buildstats-diff
+++ b/scripts/buildstats-diff
@@ -1,4 +1,5 @@
 #!/usr/bin/env python3
+# PYTHON_ARGCOMPLETE_OK
 #
 # Script for comparing buildstats from two different builds
 #
@@ -14,6 +15,9 @@ import math
 import os
 import pathlib
 import sys
+
+import bb.utils
+
 from operator import attrgetter
 
 # Import oe libs
@@ -255,6 +259,8 @@ Script for comparing buildstats of two separate builds."""
     parser.add_argument('buildstats1', metavar='BUILDSTATS1', nargs="?", help="'Left' buildstat")
     parser.add_argument('buildstats2', metavar='BUILDSTATS2', nargs="?", help="'Right' buildstat")
 
+    bb.utils.try_autocomplete(parser)
+
     args = parser.parse_args(argv)
 
     if args.buildstats1 and args.buildstats2:
diff --git a/scripts/buildstats-summary b/scripts/buildstats-summary
index cc2a27722a..9de9ed01b2 100755
--- a/scripts/buildstats-summary
+++ b/scripts/buildstats-summary
@@ -1,4 +1,5 @@
 #!/usr/bin/env python3
+# PYTHON_ARGCOMPLETE_OK
 #
 # Dump a summary of the specified buildstats to the terminal, filtering and
 # sorting by walltime.
@@ -13,6 +14,8 @@ import os
 import pathlib
 import sys
 
+import bb.utils
+
 scripts_path = os.path.dirname(os.path.realpath(__file__))
 sys.path.append(os.path.join(scripts_path, "lib"))
 import buildstats
@@ -118,6 +121,8 @@ def main(argv=None) -> int:
         help="Highlight tasks longer than SECS seconds (0 disabled)",
     )
 
+    bb.utils.try_autocomplete(parser)
+
     args = parser.parse_args(argv)
 
     # If a buildstats file wasn't specified, try to find the last one
diff --git a/scripts/devtool b/scripts/devtool
index 208c124081..d24d383fff 100755
--- a/scripts/devtool
+++ b/scripts/devtool
@@ -1,4 +1,5 @@
 #!/usr/bin/env python3
+# PYTHON_ARGCOMPLETE_OK
 
 # OpenEmbedded Development tool
 #
@@ -16,6 +17,8 @@ import re
 import configparser
 import logging
 
+import bb.utils
+
 # This can be removed once our minimum is Python 3.9: https://docs.python.org/3/whatsnew/3.9.html#type-hinting-generics-in-standard-collections
 from typing import List
 
@@ -148,8 +151,6 @@ def create_workspace(args, config, basepath, _workspace):
         _enable_workspace_layer(workspacedir, config, basepath)
 
 def _create_workspace(workspacedir, basepath, layerseries=None):
-    import bb.utils
-
     confdir = os.path.join(workspacedir, 'conf')
     if os.path.exists(os.path.join(confdir, 'layer.conf')):
         logger.info('Specified workspace already set up, leaving as-is')
@@ -199,7 +200,6 @@ def _write_workspace_layerconf(layerconf, layerseries, extralines=None):
 
 def _enable_workspace_layer(workspacedir, config, basepath):
     """Ensure the workspace layer is in bblayers.conf"""
-    import bb.utils
     bblayers_conf = os.path.join(basepath, 'conf', 'bblayers.conf')
     if not os.path.exists(bblayers_conf):
         logger.error('Unable to find bblayers.conf')
@@ -336,6 +336,8 @@ def main():
         if hasattr(plugin, 'register_commands'):
             plugin.register_commands(subparsers, context)
 
+    bb.utils.try_autocomplete(parser)
+
     args = parser.parse_args(unparsed_args, namespace=global_args)
 
     try:
diff --git a/scripts/install-buildtools b/scripts/install-buildtools
index b92c26c456..3187696d9a 100755
--- a/scripts/install-buildtools
+++ b/scripts/install-buildtools
@@ -1,4 +1,5 @@
 #!/usr/bin/env python3
+# PYTHON_ARGCOMPLETE_OK
 
 # Buildtools and buildtools extended installer helper script
 #
@@ -46,6 +47,8 @@ import sys
 import tempfile
 from urllib.parse import quote
 
+import bb.utils
+
 scripts_path = os.path.dirname(os.path.realpath(__file__))
 lib_path = scripts_path + '/lib'
 sys.path = sys.path + [lib_path]
@@ -235,6 +238,8 @@ def main():
                         default=argparse.SUPPRESS,
                         help='show this help message and exit')
 
+    bb.utils.try_autocomplete(parser)
+
     args = parser.parse_args()
 
     if args.make_only:
diff --git a/scripts/oe-build-perf-report b/scripts/oe-build-perf-report
index a36f3c1bca..27e844192d 100755
--- a/scripts/oe-build-perf-report
+++ b/scripts/oe-build-perf-report
@@ -1,4 +1,5 @@
 #!/usr/bin/env python3
+# PYTHON_ARGCOMPLETE_OK
 #
 # Examine build performance test results
 #
@@ -13,6 +14,7 @@ import logging
 import os
 import re
 import sys
+import bb.utils
 from collections import namedtuple, OrderedDict
 from operator import attrgetter
 from xml.etree import ElementTree as ET
@@ -496,6 +498,8 @@ Examine build performance test results from a Git repository"""
     parser.add_argument('--dump-buildstats', nargs='?', const='.',
                         help="Dump buildstats of the tests")
 
+    bb.utils.try_autocomplete(parser)
+
     return parser.parse_args(argv)
 
 
diff --git a/scripts/oe-build-perf-test b/scripts/oe-build-perf-test
index 00e00b4ce9..c8aea60c23 100755
--- a/scripts/oe-build-perf-test
+++ b/scripts/oe-build-perf-test
@@ -1,4 +1,5 @@
 #!/usr/bin/env python3
+# PYTHON_ARGCOMPLETE_OK
 #
 # Build performance test script
 #
@@ -16,6 +17,7 @@ import os
 import re
 import shutil
 import sys
+import bb.utils
 from datetime import datetime
 
 sys.path.insert(0, os.path.dirname(os.path.realpath(__file__)) + '/lib')
@@ -141,6 +143,8 @@ def parse_args(argv):
     parser.add_argument('--run-tests', nargs='+', metavar='TEST',
                         help="List of tests to run")
 
+    bb.utils.try_autocomplete(parser)
+
     return parser.parse_args(argv)
 
 
diff --git a/scripts/oe-check-sstate b/scripts/oe-check-sstate
index 0d171c4463..17349dd51f 100755
--- a/scripts/oe-check-sstate
+++ b/scripts/oe-check-sstate
@@ -1,4 +1,5 @@
 #!/usr/bin/env python3
+# PYTHON_ARGCOMPLETE_OK
 
 # Query which tasks will be restored from sstate
 #
@@ -15,6 +16,8 @@ import tempfile
 import shutil
 import re
 
+import bb.utils
+
 scripts_path = os.path.dirname(os.path.realpath(__file__))
 lib_path = scripts_path + '/lib'
 sys.path = sys.path + [lib_path]
@@ -91,6 +94,8 @@ def main():
 
     parser.set_defaults(func=check)
 
+    bb.utils.try_autocomplete(parser)
+
     args = parser.parse_args()
 
     ret = args.func(args)
diff --git a/scripts/oe-debuginfod b/scripts/oe-debuginfod
index 5e70d37b8b..d357884da9 100755
--- a/scripts/oe-debuginfod
+++ b/scripts/oe-debuginfod
@@ -1,4 +1,5 @@
 #!/usr/bin/env python3
+# PYTHON_ARGCOMPLETE_OK
 #
 # Copyright OpenEmbedded Contributors
 #
@@ -17,11 +18,15 @@ import bb.tinfoil
 import subprocess
 import argparse
 
+import bb.utils
+
 if __name__ == "__main__":
     p = argparse.ArgumentParser()
     p.add_argument("-d", action='store_true', \
                          help="store debuginfod files in project sub-directory")
-    
+
+    bb.utils.try_autocomplete(p)
+
     args = p.parse_args()
     
     with bb.tinfoil.Tinfoil() as tinfoil:
diff --git a/scripts/oe-depends-dot b/scripts/oe-depends-dot
index 92e68e74ae..a41dd89858 100755
--- a/scripts/oe-depends-dot
+++ b/scripts/oe-depends-dot
@@ -1,4 +1,5 @@
 #!/usr/bin/env python3
+# PYTHON_ARGCOMPLETE_OK
 #
 # Copyright (C) 2018 Wind River Systems, Inc.
 #
@@ -11,6 +12,8 @@ import argparse
 import logging
 import re
 
+import bb.utils
+
 class Dot(object):
     def __init__(self):
         parser = argparse.ArgumentParser(
@@ -48,6 +51,8 @@ Reduce the .dot file packages only, no tasks:
     %(prog)s -r ./task-depends.dot
 """
 
+        bb.utils.try_autocomplete(parser)
+
         self.args = parser.parse_args()
 
         if not os.path.exists(self.args.dotfile):
diff --git a/scripts/oe-git-archive b/scripts/oe-git-archive
index 9484fc53c7..70534c9c40 100755
--- a/scripts/oe-git-archive
+++ b/scripts/oe-git-archive
@@ -1,4 +1,5 @@
 #!/usr/bin/env python3
+# PYTHON_ARGCOMPLETE_OK
 #
 # Helper script for committing data to git and pushing upstream
 #
@@ -13,6 +14,8 @@ import os
 import re
 import sys
 
+import bb.utils
+
 # Import oe and bitbake libs
 scripts_path = os.path.dirname(os.path.realpath(__file__))
 sys.path.append(os.path.join(scripts_path, 'lib'))
@@ -79,6 +82,9 @@ def parse_args(argv):
                              "multiple times.")
     parser.add_argument('data_dir', metavar='DATA_DIR',
                         help="Data to commit")
+
+    bb.utils.try_autocomplete(parser)
+
     return parser.parse_args(argv)
 
 def get_nested(d, list_of_keys):
diff --git a/scripts/oe-pkgdata-browser b/scripts/oe-pkgdata-browser
index c152c82b25..552b23715e 100755
--- a/scripts/oe-pkgdata-browser
+++ b/scripts/oe-pkgdata-browser
@@ -1,4 +1,5 @@
-#! /usr/bin/env python3
+#!/usr/bin/env python3
+# PYTHON_ARGCOMPLETE_OK
 #
 # Copyright OpenEmbedded Contributors
 #
@@ -7,6 +8,8 @@
 
 import os, sys, enum, ast
 
+import bb.utils
+
 scripts_path = os.path.dirname(os.path.realpath(__file__))
 lib_path = scripts_path + '/lib'
 sys.path = sys.path + [lib_path]
@@ -253,6 +256,8 @@ if __name__ == "__main__":
     parser = argparse.ArgumentParser(description='pkgdata browser')
     parser.add_argument('-p', '--pkgdata', help="Optional location of pkgdata")
 
+    bb.utils.try_autocomplete(parser)
+
     args = parser.parse_args()
     pkgdata = args.pkgdata if args.pkgdata else find_pkgdata()
     # TODO assert pkgdata is a directory
diff --git a/scripts/oe-pkgdata-util b/scripts/oe-pkgdata-util
index acefae24f3..af09d38766 100755
--- a/scripts/oe-pkgdata-util
+++ b/scripts/oe-pkgdata-util
@@ -1,4 +1,5 @@
 #!/usr/bin/env python3
+# PYTHON_ARGCOMPLETE_OK
 
 # OpenEmbedded pkgdata utility
 #
@@ -18,6 +19,8 @@ import argparse
 import logging
 from collections import defaultdict, OrderedDict
 
+import bb.utils
+
 scripts_path = os.path.dirname(os.path.realpath(__file__))
 lib_path = scripts_path + '/lib'
 sys.path = sys.path + [lib_path]
@@ -617,6 +620,7 @@ def main():
     parser_glob.add_argument('-x', '--exclude', help='Exclude packages matching specified regex from the glob operation')
     parser_glob.set_defaults(func=glob)
 
+    bb.utils.try_autocomplete(parser)
 
     args = parser.parse_args()
 
diff --git a/scripts/oe-publish-sdk b/scripts/oe-publish-sdk
index e24446ce1b..da09fe62e8 100755
--- a/scripts/oe-publish-sdk
+++ b/scripts/oe-publish-sdk
@@ -1,4 +1,5 @@
 #!/usr/bin/env python3
+# PYTHON_ARGCOMPLETE_OK
 #
 # OpenEmbedded SDK publishing tool
 #
@@ -17,6 +18,8 @@ import logging
 import shutil
 import errno
 
+import bb.utils
+
 scripts_path = os.path.dirname(os.path.realpath(__file__))
 lib_path = scripts_path + '/lib'
 sys.path = sys.path + [lib_path]
@@ -129,6 +132,8 @@ def main():
 
     parser.set_defaults(func=publish)
 
+    bb.utils.try_autocomplete(parser)
+
     args = parser.parse_args()
 
     if args.debug:
diff --git a/scripts/oe-selftest b/scripts/oe-selftest
index afc48d9905..4fb170927e 100755
--- a/scripts/oe-selftest
+++ b/scripts/oe-selftest
@@ -1,4 +1,5 @@
 #!/usr/bin/env python3
+# PYTHON_ARGCOMPLETE_OK
 
 # Copyright (c) 2013-2017 Intel Corporation
 #
@@ -19,6 +20,8 @@
 import os
 import sys
 
+import bb.utils
+
 scripts_path = os.path.dirname(os.path.realpath(__file__))
 lib_path = scripts_path + '/lib'
 sys.path = sys.path + [lib_path]
@@ -40,6 +43,8 @@ def main():
     comp_name, comp = load_test_components(logger, 'oe-selftest').popitem()
     comp.register_commands(logger, parser)
 
+    bb.utils.try_autocomplete(parser)
+
     try:
         args = parser.parse_args()
         results = args.func(logger, args)
diff --git a/scripts/oe-setup-build b/scripts/oe-setup-build
index ab54350645..a952b73667 100755
--- a/scripts/oe-setup-build
+++ b/scripts/oe-setup-build
@@ -1,4 +1,5 @@
 #!/usr/bin/env python3
+# PYTHON_ARGCOMPLETE_OK
 #
 # Copyright OpenEmbedded Contributors
 #
@@ -10,6 +11,8 @@ import json
 import os
 import subprocess
 
+import bb.utils
+
 def defaultlayers():
     return os.path.abspath(os.path.join(os.path.dirname(__file__), '.oe-layers.json'))
 
@@ -123,6 +126,8 @@ parser_setup_env.add_argument('--no-shell', action='store_true',
         help='Create a build directory but do not start a shell session with the build environment from it.')
 parser_setup_env.set_defaults(func=setup_build_env)
 
+bb.utils.try_autocomplete(parser)
+
 args = parser.parse_args()
 
 if 'func' in args:
diff --git a/scripts/oe-setup-layers b/scripts/oe-setup-layers
index 2948ee2b48..adf078d3e6 100755
--- a/scripts/oe-setup-layers
+++ b/scripts/oe-setup-layers
@@ -1,4 +1,5 @@
 #!/usr/bin/env python3
+# PYTHON_ARGCOMPLETE_OK
 #
 # Copyright OpenEmbedded Contributors
 #
@@ -19,6 +20,8 @@ import json
 import os
 import subprocess
 
+import bb.utils
+
 def _is_repo_git_repo(repodir):
     try:
         curr_toplevel = subprocess.check_output(['git', '-C', repodir, 'rev-parse', '--show-toplevel'], stderr=subprocess.DEVNULL)
@@ -168,6 +171,8 @@ except subprocess.CalledProcessError as e:
 parser.add_argument('--destdir', default=defaultdest, help='Where to check out the layers (default is {defaultdest}).'.format(defaultdest=defaultdest))
 parser.add_argument('--jsondata', default=__file__+".json", help='File containing the layer data in json format (default is {defaultjson}).'.format(defaultjson=__file__+".json"))
 
+bb.utils.try_autocomplete(parser)
+
 args = parser.parse_args()
 
 with open(args.jsondata) as f:
diff --git a/scripts/oe-test b/scripts/oe-test
index 3a00369e01..81e52f5228 100755
--- a/scripts/oe-test
+++ b/scripts/oe-test
@@ -1,4 +1,5 @@
 #!/usr/bin/env python3
+# PYTHON_ARGCOMPLETE_OK
 
 # OpenEmbedded test tool
 #
@@ -13,6 +14,8 @@ import logging
 import os
 import sys
 
+import bb.utils
+
 scripts_path = os.path.dirname(os.path.realpath(__file__))
 lib_path = os.path.join(scripts_path, 'lib')
 sys.path.append(lib_path)
@@ -62,6 +65,8 @@ def main():
         comp = components[comp_name]
         comp.register_commands(logger, subparsers)
 
+    bb.utils.try_autocomplete(parser)
+
     try:
         args = parser.parse_args(unparsed_args, namespace=global_args)
         results = args.func(logger, args)
diff --git a/scripts/patchtest-get-branch b/scripts/patchtest-get-branch
index c6e242f8b6..db7e9502e4 100755
--- a/scripts/patchtest-get-branch
+++ b/scripts/patchtest-get-branch
@@ -1,4 +1,5 @@
 #!/usr/bin/env python3
+# PYTHON_ARGCOMPLETE_OK
 
 # Get target branch from the corresponding mbox
 #
@@ -16,6 +17,8 @@ import argparse
 import re
 import git
 
+import bb.utils
+
 re_prefix = re.compile(r"(\[.*\])", re.DOTALL)
 
 def get_branch(filepath_repo, filepath_mbox, default_branch):
@@ -74,6 +77,7 @@ if __name__ == '__main__':
     parser.add_argument('mbox', metavar='MBOX', help='mbox filename')
     parser.add_argument('--default-branch', metavar='DEFAULT_BRANCH', default='master', help='Use this branch if no one is found')
     parser.add_argument('--separator', '-s', metavar='SEPARATOR', default=' ', help='Char separator for output data')
+    bb.utils.try_autocomplete(parser)
     args = parser.parse_args()
 
     subject, branch = get_branch(args.repo, args.mbox, args.default_branch)
diff --git a/scripts/pull-spdx-licenses.py b/scripts/pull-spdx-licenses.py
index 7d1715ff24..76ba30a60e 100755
--- a/scripts/pull-spdx-licenses.py
+++ b/scripts/pull-spdx-licenses.py
@@ -1,4 +1,5 @@
 #! /usr/bin/env python3
+# PYTHON_ARGCOMPLETE_OK
 #
 # Copyright OpenEmbedded Contributors
 #
@@ -8,6 +9,9 @@ import argparse
 import json
 import sys
 import urllib.request
+
+import bb.utils
+
 from pathlib import Path
 
 TOP_DIR = Path(__file__).parent.parent
@@ -122,6 +126,8 @@ def main():
         help="Write licenses to directory DEST. Default is %(default)s",
     )
 
+    bb.utils.try_autocomplete(parser)
+
     args = parser.parse_args()
 
     if args.version:
diff --git a/scripts/recipetool b/scripts/recipetool
index e2d585d2c5..ac50972260 100755
--- a/scripts/recipetool
+++ b/scripts/recipetool
@@ -1,4 +1,5 @@
 #!/usr/bin/env python3
+# PYTHON_ARGCOMPLETE_OK
 
 # Recipe creation tool
 #
@@ -13,6 +14,8 @@ import argparse
 import glob
 import logging
 
+import bb.utils
+
 scripts_path = os.path.dirname(os.path.realpath(__file__))
 lib_path = scripts_path + '/lib'
 sys.path = sys.path + [lib_path]
@@ -90,6 +93,7 @@ def main():
             logger.error("No commands registered - missing plugins?")
             sys.exit(1)
 
+        bb.utils.try_autocomplete(parser)
         args = parser.parse_args(unparsed_args, namespace=global_args)
 
         try:
diff --git a/scripts/resulttool b/scripts/resulttool
index 66a6af9959..dcd5023a8f 100755
--- a/scripts/resulttool
+++ b/scripts/resulttool
@@ -1,4 +1,5 @@
 #!/usr/bin/env python3
+# PYTHON_ARGCOMPLETE_OK
 #
 # test results tool - tool for manipulating OEQA test result json files
 # (merge results, summarise results, regression analysis, generate manual test results file)
@@ -35,6 +36,7 @@ import os
 import sys
 import argparse
 import logging
+import bb.utils
 script_path = os.path.dirname(os.path.realpath(__file__))
 lib_path = script_path + '/lib'
 sys.path = sys.path + [lib_path]
@@ -67,6 +69,8 @@ def main():
     resulttool.log.register_commands(subparsers)
     resulttool.junit.register_commands(subparsers)
 
+    bb.utils.try_autocomplete(parser)
+
     args = parser.parse_args()
     if args.debug:
         logger.setLevel(logging.DEBUG)
diff --git a/scripts/send-error-report b/scripts/send-error-report
index cc1bc7c2b1..fbe76dbdb1 100755
--- a/scripts/send-error-report
+++ b/scripts/send-error-report
@@ -1,4 +1,5 @@
 #!/usr/bin/env python3
+# PYTHON_ARGCOMPLETE_OK
 
 # Sends an error report (if the report-error class was enabled) to a
 # remote server.
@@ -19,6 +20,8 @@ import subprocess
 import argparse
 import logging
 
+import bb.utils
+
 scripts_lib_path = os.path.join(os.path.dirname(os.path.realpath(__file__)), 'lib')
 sys.path.insert(0, scripts_lib_path)
 import argparse_oe
@@ -214,6 +217,8 @@ if __name__ == '__main__':
                            help="Enable debug mode to print request/response details",
                            action="store_true")
 
+    bb.utils.try_autocomplete(arg_parse)
+
     args = arg_parse.parse_args()
 
     args.server = validate_server_url(args)
diff --git a/scripts/sstate-cache-management.py b/scripts/sstate-cache-management.py
index e77f0b0efb..5f0759ad02 100755
--- a/scripts/sstate-cache-management.py
+++ b/scripts/sstate-cache-management.py
@@ -1,4 +1,5 @@
 #!/usr/bin/env python3
+# PYTHON_ARGCOMPLETE_OK
 #
 # Copyright OpenEmbedded Contributors
 #
@@ -10,6 +11,8 @@ import os
 import re
 import sys
 
+import bb.utils
+
 from collections import defaultdict
 from concurrent.futures import ThreadPoolExecutor
 from dataclasses import dataclass
@@ -262,6 +265,8 @@ def parse_arguments():
         help="Show debug info, repeat for more debug info.",
     )
 
+    bb.utils.try_autocomplete(parser)
+
     args = parser.parse_args()
     if args.cache_dir is None or (
         not args.remove_duplicated and not args.stamps_dir and not args.remove_orphans
diff --git a/scripts/verify-bashisms b/scripts/verify-bashisms
index fc3677c6ed..3a8d089e33 100755
--- a/scripts/verify-bashisms
+++ b/scripts/verify-bashisms
@@ -1,4 +1,5 @@
 #!/usr/bin/env python3
+# PYTHON_ARGCOMPLETE_OK
 #
 # Copyright OpenEmbedded Contributors
 #
@@ -7,6 +8,8 @@
 
 import sys, os, subprocess, re, shutil
 
+import bb.utils
+
 allowed = (
     # type is supported by dash
     'if type systemctl >/dev/null 2>/dev/null; then',
@@ -99,6 +102,7 @@ if __name__=='__main__':
     parser = argparse.ArgumentParser(description='Bashim detector for shell fragments in recipes.')
     parser.add_argument("recipes", metavar="RECIPE", nargs="*", help="recipes to check (if not specified, all will be checked)")
     parser.add_argument("--verbose", default=False, action="store_true")
+    bb.utils.try_autocomplete(parser)
     args = parser.parse_args()
 
     if shutil.which("checkbashisms.pl") is None:
diff --git a/scripts/yocto-check-layer b/scripts/yocto-check-layer
index d98a14c9f5..1e4f60c873 100755
--- a/scripts/yocto-check-layer
+++ b/scripts/yocto-check-layer
@@ -1,4 +1,5 @@
 #!/usr/bin/env python3
+# PYTHON_ARGCOMPLETE_OK
 
 # Yocto Project layer checking tool
 #
@@ -16,6 +17,8 @@ import signal
 import shutil
 import collections
 
+import bb.utils
+
 scripts_path = os.path.dirname(os.path.realpath(__file__))
 lib_path = scripts_path + '/lib'
 sys.path = sys.path + [lib_path]
@@ -98,6 +101,8 @@ def main():
             default=argparse.SUPPRESS,
             help='show this help message and exit')
 
+    bb.utils.try_autocomplete(parser)
+
     args = parser.parse_args()
 
     if args.output_log:
diff --git a/scripts/yocto_testresults_query.py b/scripts/yocto_testresults_query.py
index 08bd8cbff1..cbd8df7001 100755
--- a/scripts/yocto_testresults_query.py
+++ b/scripts/yocto_testresults_query.py
@@ -1,4 +1,5 @@
 #!/usr/bin/env python3
+# PYTHON_ARGCOMPLETE_OK
 
 # Yocto Project test results management tool
 # This script is an thin layer over resulttool to manage tes results and regression reports.
@@ -17,6 +18,8 @@ import subprocess
 import tempfile
 import lib.scriptutils as scriptutils
 
+import bb.utils
+
 script_path = os.path.dirname(os.path.realpath(__file__))
 poky_path = os.path.abspath(os.path.join(script_path, ".."))
 resulttool = os.path.abspath(os.path.join(script_path, "resulttool"))
@@ -118,6 +121,8 @@ def main():
         help=f"Maximum number of changes to display per test. Can be set to 0 to print all changes")
     parser_regression_report.set_defaults(func=regression)
 
+    bb.utils.try_autocomplete(parser)
+
     args = parser.parse_args()
     args.func(args)
 

---
base-commit: 1e67321f4f1cffca310e4dbddaaa2674f4acc62e
change-id: 20261211-argcomplete-b9b1db4cba0e

