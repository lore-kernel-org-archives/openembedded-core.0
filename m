Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.10359.1798032880694826529
 for <openembedded-core@lists.openembedded.org>;
 Wed, 23 Dec 2026 05:34:41 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@bootlin.com header.s=dkim header.b=qXpSvwUa;
 spf=pass (domain: bootlin.com, ip: 185.246.85.4, mailfrom: antonin.godard@bootlin.com)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 9046F4E41A87
	for <openembedded-core@lists.openembedded.org>; Wed, 23 Dec 2026 13:34:38 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 5D7806088F
	for <openembedded-core@lists.openembedded.org>; Wed, 23 Dec 2026 13:34:38 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 04A4D103C1278;
	Wed, 23 Dec 2026 14:34:36 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798032877; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding; bh=bizi+L7edCiP2a9agsY/6lKWK9dm9UjTovjdzdwZpVs=;
	b=qXpSvwUa2KCRqW8UWW9wzlSrSpFV4D7U2Q/O12lNxrWA7IBnAprb6XqHFqnwQfAESXL0y2
	WvTvi8jf28TW0UL9EOQ3H55Fr+kIu1/+vB3ldrUvR3T4nt2ZWFREUKbftxbaK5TAzXjWjP
	PRmgPmQDUSsEQzaEQi7VZEL8UK67OftKdZJd35nWRC3L45mkK6Rz9PLEtWYOMXkbFtCtzE
	pKcc8uK+Mv17EQVWBupNLascsZyLwu/0JXwtDfeO/oxvqndeaRAW+Bz39Jw8vjh/8mjWYM
	AF2IsnYK1T0ms2YhrAcX/hZOPyfs5OfXtmqIXfqyLkv6oUP16ZAcn9+/FHBCFg==
From: Antonin Godard <antonin.godard@bootlin.com>
Date: Wed, 23 Dec 2026 14:34:09 +0100
Subject: [PATCH] bitbake-config-build: improve list-fragments output
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261223-list-fragments-output-improvements-v1-1-ae2377520062@bootlin.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXNQQ6CMBCF4auQWTsJHRIVr2Jc0DLgGGmbTktMC
 He3yvJ7i/9toJyEFW7NBolXUQm+wpwacM/Bz4wyVgO1dDZEHb5FM05pmBf2WTGUHEtGWWIKKx+
 bNddL147U99ZBDcXEk3z+J/fHYS32xS7/yrDvX+ZTXP6GAAAA
X-Change-ID: 20261223-list-fragments-output-improvements-b18730d299bc
To: openembedded-core@lists.openembedded.org
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 Antonin Godard <antonin.godard@bootlin.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=5959;
 i=antonin.godard@bootlin.com; h=from:subject:message-id;
 bh=LWhCo896/yWvSis+FuDAj96+rLHzwjg2DdklcRzBS+Y=;
 b=owEBbQKS/ZANAwAKAdGAQUApo6g2AcsmYgBrK83aa2wkRtPDB3S7jjBMHYIODiXao4bSUmPcW
 7n1ZspNrgSJAjMEAAEKAB0WIQSGSHJRiN1AG7mg0//RgEFAKaOoNgUCayvN2gAKCRDRgEFAKaOo
 NqpnD/454MLcZMfLSRYAIvl5GWNiENUPFydEGFOmXLHt/70h7h/4AQ4znb89Wa+1OaAlWb8+aCU
 Du0Mo+Zn+SjSBufgYc31dK6tEWSzDaXZT4/aPd50OGuYIXBI36Tn0rEqks12Fu4tQtMDsX2+ye+
 lFdi6AJU6KyYYi0zNUEzPSFBAjBxzUYhwwHPnCft6qRcBGTU71n7CxWOi11QNwEhRThW1ZPZDG9
 NAlREnANIXsn5cQiiH98s2nLFye1mLIiNbYday0qOybBGaOs5TCZIYRzfPtjhvgoHTvR8OOr7zw
 m1hw0Wc3RzPQCcY4gQjRw8KCVB73A8ne2eK7LgEtCRkmPu/bpid+V/Qh4GJcFwekU41HzJWsMzf
 sPtHK7+2q3D03BLQCq/dMDngqZzxNBYTTLJXmM+3HW4yWVrhy19mCDDfkzAQ6Qjec4YHbDKJ9wo
 SmKVAYts9l2cfXKkpIMVm4zXGtp3vpg225w6fZDXJ/GaioS9s+JWtXh864qKhNGXcsDQhdZZ0sm
 3s7bGu5fAbpKbZmNhJwmBa9bYUdspo5dLvc28ymbqGyg1MadfrRbZgJ8GVEzSJPkIXDstHCVgI9
 bkmRv8K6N20t0vau5NAd/HUxGrNWEn2ofvUQVzEkPPU4BAniTxngRpMSyTTdjAMxKb23fJPSUcb
 Hb5FBV5WI0aGoiQ==
X-Developer-Key: i=antonin.godard@bootlin.com; a=openpgp;
 fpr=8648725188DD401BB9A0D3FFD180414029A3A836
X-Last-TLS-Session-Version: TLSv1.3
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 23 Dec 2026 13:34:50 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253602

Improve the output of `bitbake-config-build list-fragments` by:

- Improving indentation.
- Having Enabled/Available sections for both built-in and standard fragments.
- Wrapping text when terminal width is too small to print the fragment
  summaries.

Signed-off-by: Antonin Godard <antonin.godard@bootlin.com>
---
Example output for 'bitbake-config-build list-fragments':
https://paste.ack.tf/142901

Example output for 'bitbake-config-build list-fragments --verbose':
https://paste.ack.tf/405a69
---
 meta/lib/bbconfigbuild/configfragments.py | 71 +++++++++++++++++++++----------
 1 file changed, 49 insertions(+), 22 deletions(-)

diff --git a/meta/lib/bbconfigbuild/configfragments.py b/meta/lib/bbconfigbuild/configfragments.py
index 46fe3588d6..022468d81a 100644
--- a/meta/lib/bbconfigbuild/configfragments.py
+++ b/meta/lib/bbconfigbuild/configfragments.py
@@ -6,8 +6,9 @@
 
 import logging
 import os
+import shutil
 import sys
-import os.path
+import textwrap
 
 import bb.utils
 
@@ -57,23 +58,50 @@ class ConfigFragmentsPlugin(LayerPlugin):
 
     def do_list_fragments(self, args):
         """ List available configuration fragments """
-        def print_fragment(f, verbose, is_enabled):
-            if not verbose:
-                print('{}\t{}'.format(f['name'], f['summary']))
-            else:
-                print('Name: {}\nPath: {}\nEnabled: {}\nSummary: {}\nDescription:\n{}\n'.format(f['name'], f['path'], 'yes' if is_enabled else 'no', f['summary'],''.join(f['description'])))
+
+        def print_fragments(fragments, verbose, padding, is_enabled):
+            for f in fragments:
+                name = f['name']
+                summary = f['summary']
+                if not verbose:
+                    msg = f'    {name:<{padding}}'
+                    remaining_width = shutil.get_terminal_size()[0] - (padding + 6)
+                    if len(summary) > remaining_width:
+                        summary = textwrap.wrap(summary, width=remaining_width)
+                        msg += f"  {summary[0]}\n"
+                        msg += textwrap.indent(" ".join(summary[1:]), prefix=" " * (padding + 6))
+                    else:
+                        msg += f'  {summary}'
+                else:
+                    msg = ('    Name: {}\n'
+                           '    Path: {}\n'
+                           '    Enabled: {}\n'
+                           '    Summary: {}\n'
+                           '    Description: {}\n'.format(
+                               name,
+                               f['path'],
+                               'yes' if is_enabled else 'no',
+                               summary,
+                               textwrap.fill(''.join(f['description']),
+                                             width=shutil.get_terminal_size()[0] - 4,
+                                             subsequent_indent=' ' * 4)
+                           ))
+                print(msg)
 
         def print_builtin_fragments(builtin, enabled):
-            print('Available built-in fragments:')
-            builtin_dict = {i[0]:i[1] for i in [f.split(':') for f in builtin]}
-            for prefix,var in builtin_dict.items():
-                print('{}/...\tSets {} = "..."'.format(prefix, var))
-            print('')
+            print('Built-in fragments:')
+            builtin_dict = {i[0]: i[1] for i in [f.split(':') for f in builtin]}
             enabled_builtin_fragments = [f for f in enabled if self.builtin_fragment_exists(f)]
-            print('Enabled built-in fragments:')
-            for f in enabled_builtin_fragments:
-                 prefix, value = f.split('/', 1)
-                 print('{}\tSets {} = "{}"'.format(f, builtin_dict[prefix], value))
+            padding_frg = max([max([len(f) for f in enabled_builtin_fragments]),
+                               max([len(p) for p in builtin_dict]) + len("/<name>")])
+            print('  Enabled:')
+            for fragment in enabled_builtin_fragments:
+                prefix, value = fragment.split('/')
+                print(f'    {fragment:<{padding_frg}}  (sets {builtin_dict[prefix]} = "{value}")')
+
+            print('  Available:')
+            for prefix, var in builtin_dict.items():
+                print(f'    {prefix + "/<name>":<{padding_frg}}  (sets {var} = "<name>")')
             print('')
 
         allfragments = self.discover_fragments()
@@ -88,16 +116,15 @@ class ConfigFragmentsPlugin(LayerPlugin):
             enabled_fragments = [f for f in fragments if f['name'] in all_enabled_fragments]
             disabled_fragments = [f for f in fragments if f['name'] not in all_enabled_fragments]
 
-            print('Available fragments in {} layer located in {}:\n'.format(layername, layerdir))
+            print('{} fragments ({}):'.format(layername, layerdir))
+            padding = max([len(f['name']) for f in enabled_fragments + disabled_fragments])
             if enabled_fragments:
-                print('Enabled fragments:')
-                for f in enabled_fragments:
-                    print_fragment(f, args.verbose, is_enabled=True)
+                print('  Enabled:')
+                print_fragments(enabled_fragments, args.verbose, padding, is_enabled=True)
                 print('')
             if disabled_fragments:
-                print('Unused fragments:')
-                for f in disabled_fragments:
-                    print_fragment(f, args.verbose, is_enabled=False)
+                print('  Available:')
+                print_fragments(disabled_fragments, args.verbose, padding, is_enabled=False)
             print('')
 
     def get_fragment(self, fragmentname, fragments):

---
base-commit: f7efa524a612f37f63693c9c06767621438768e3
change-id: 20261223-list-fragments-output-improvements-b18730d299bc

