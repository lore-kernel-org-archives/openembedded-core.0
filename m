Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.4081.1796096963275891683
 for <openembedded-core@lists.openembedded.org>;
 Mon, 30 Nov 2026 19:49:23 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=J07eAir0;
 spf=pass (domain: konsulko.com, ip: 209.85.210.180, mailfrom: tim.orling@konsulko.com)
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8b3577deeb0so5054273b3a.3
        for <openembedded-core@lists.openembedded.org>; Mon, 30 Nov 2026 19:49:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1796096963; x=1796701763; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HXcMUxovbgkqBQI1x0UnlKV+2O+wpgswJ1q3n80N9+I=;
        b=J07eAir0/ZWoW2pC+oyzHrzpETiS8bsHrPUGRByEHWqXh2+6uqXg8zbu1CRuTSmmJk
         cXGQcIDHRyaImziaksW9kJv3++zd1MMBkN+WB+Td4HeRhncJRuti06rj/ERoFfjNUnqh
         rdVCF+yrnHOeViJdBPbecugDWMNDTsoD1Vd/Q=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796096963; x=1796701763;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HXcMUxovbgkqBQI1x0UnlKV+2O+wpgswJ1q3n80N9+I=;
        b=pZxqO+HFoQuLMiscZEOQA24y+m+OwLIBCFlpee2T4ybLbvJnCjZjnSAbvG7syZNj0+
         GrDAy5In+lDfxncxzsa7pqpVkb90Ms7tLVrRlUU90RSr0A/P47nxuKXwOJ2GBZP7eFUz
         RfvcuGPFtyT356aq9YoeaoZWZPXDKtD1Yaypk40afIuMwaMAlwqRARc3Qrax8Cs0Flo/
         vD0ZbNcUUAwEV5DHxvNjAWLAoJmT3cMugiEAVksElkojy7/mRzKlv46cPA47G88DPl0g
         UmGk8lc0ab9FEjMDgt6pHkdufe9sv69S2fT7WPSH93DUgyB/nO2Kqjsu7CWVVDrJDjxv
         dewg==
X-Gm-Message-State: APuU4Z8YkwaYAaUgCWiZVR2KNFIJDmSspkl9HjZ+QX6SesuetaX3oISy
	sGU5qhxugcTUpTf1eHpEX0dZ0b1iG1QgLkpWITowloXazpx8DLIXD2zv/sVb18UtNdUA9xBBP7n
	mHU6Tyb8=
X-Gm-Gg: AZFdTZcYoIpmVViCYHRR1jCbpoC1IjXo3tNpNACtasMIodyoYTcUrwg8W5qwyE5sRZb
	fGy1wWptf4coJbQSKlegVOiFJv/AzRYdE/CHsee7ewaTVE+juKoqSuUgG591oarNyQuvFLl2ag1
	U+Ppy9GbmWAk08vmnEKsLDsP3tyTy6HE9nwE/jCYy8zh8j7YqT+3HENgmNEsx1C+2+UE/DJM0wH
	ShPdVl6dXR7ONf8j6Zb1VEIjENL1ZN66/+Ec1pkczxKbu6P8ZTETV1uA3IUVKqofVn9Dhi7CAbz
	yBryiJP4b2J1Bq2prEv4PNomxgvuPHJmVuQIo9v6KLDzQxS0vDsDUr6/LF75hRn3arx92WYNyKQ
	T0gvstaUUGmHry54d01TrfPGSksSjZ8Ts4o7JNYLO4xdaq62sMIvyXFjMIwdqNKbbFGOgXdA4ug
	j5WPFQjfEPz8DRed8jY2nc/Fo+Zmc0MSZX1NGVD13XAldZsnsa1kMcbtmPU7EM1Mx82OpWq1Tru
	p2suZFot4u5uBeapN3pSvlag3aCKPO8tOMXLKQMMFT5+i1+pveGNL0nJkNRS8MDyJMuDYvzbBO3
	lFveB7EXNVtU2k6s97HsIuvSx114M2KrywRjFObt7pb+uL7/4mtbnQXOucSmWNXe5UP/lCEA/KB
	Tv7hrnrjXYQ9wN+hJZTom2IIlbGGisioVIMhdaBuXWg/9ipf5il0lSWEuaOzM1+ix+n53TY70iP
	2D36A18g6kwDg=
X-Received: by 2002:a05:6a00:348f:b0:88d:3f61:20e9 with SMTP id d2e1a72fcca58-8c87d124ee2mr28118385b3a.48.1796096962551;
        Mon, 30 Nov 2026 19:49:22 -0800 (PST)
Return-Path: <tim.orling@konsulko.com>
Received: from localhost (c-24-20-171-118.hsd1.or.comcast.net. [24.20.171.118])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c873c1cfafsm19178575b3a.50.2026.11.30.19.49.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 19:49:22 -0800 (PST)
From: Tim Orling <tim.orling@konsulko.com>
To: openembedded-core@lists.openembedded.org
Cc: Tim Orling <tim.orling@konsulko.com>,
	Bruce Ashfield <bruce.ashfield@gmail.com>
Subject: [PATCH 4/7] go-mod-update-modules: identify licenses with licensecheck
Date: Mon, 30 Nov 2026 19:49:07 -0800
Message-ID: <20261201034910.25521-5-tim.orling@konsulko.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201034910.25521-1-tim.orling@konsulko.com>
References: <20261201034910.25521-1-tim.orling@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 01 Dec 2026 03:49:30 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251660
Content-Type: text/plain; charset="utf-8"

A hash finds a license only when the text matches common-licenses, and
only one license per file. Go modules often ship a variant of a license
text, or several licenses in one file, which become spdx=Unknown and
need a line each in license-hashes.csv.

Add GO_MOD_LICENSE_SCANNER. Set to "licensecheck", do_update_modules
scans each license file with licensecheck-native and:

- uses an SPDX-License-Identifier line as it is
- otherwise declares every license found that has a text in
  COMMON_LICENSE_DIR or LICENSE_PATH, with -only or -or-later for the
  GNU licenses
- joins them with OR only when the file offers a choice and they cover
  at least 80% of it, and with AND otherwise
- names a public domain dedication LicenseRef-PD
- warns when it finds less than the hash match
- leaves out files such as COPYRIGHT or NOTICE that add no license to
  the ones that the module's other license files declare

AI-Generated: Claude Opus 5.5
Signed-off-by: Tim Orling <tim.orling@konsulko.com>
---
 .../go-mod-update-modules.bbclass             | 43 +++++++++
 meta/lib/oe/license_finder.py                 | 93 +++++++++++++++++++
 2 files changed, 136 insertions(+)

diff --git a/meta/classes-recipe/go-mod-update-modules.bbclass b/meta/classes-recipe/go-mod-update-modules.bbclass
index fc618dd750..bcb80e130d 100644
--- a/meta/classes-recipe/go-mod-update-modules.bbclass
+++ b/meta/classes-recipe/go-mod-update-modules.bbclass
@@ -12,6 +12,13 @@ do_update_modules[network] = "1"
 #
 # These files are machine-generated and should not be modified.
 
+# Set to "licensecheck" to identify the licenses with licensecheck-native, the
+# license detection that pkg.go.dev uses. It finds every license in a file,
+# also when a file holds several, and texts that differ from the ones in
+# common-licenses.
+GO_MOD_LICENSE_SCANNER ??= ""
+do_update_modules[depends] += "${@'licensecheck-native:do_populate_sysroot' if d.getVar('GO_MOD_LICENSE_SCANNER') == 'licensecheck' else ''}"
+
 python do_update_modules() {
     import subprocess, tempfile, json, re, urllib.parse
     from oe.license_finder import find_licenses_up
@@ -77,6 +84,42 @@ python do_update_modules() {
             for node, file, md5 in find_licenses_up(pkg_dir, mod_dir, d, first_only=True, extra_hashes=extra_hashes):
                 lic_files[os.path.join(path, file)] = (node, md5)
 
+        scanner = d.getVar("GO_MOD_LICENSE_SCANNER")
+        if scanner not in ("", "licensecheck"):
+            bb.fatal(f"GO_MOD_LICENSE_SCANNER: unsupported value {scanner!r}")
+        if scanner:
+            from oe.license_finder import scan_licenses
+            tool = os.path.join(d.getVar("STAGING_BINDIR_NATIVE"), "licensecheck")
+            scanned = scan_licenses([os.path.join(mod_cache_dir, f) for f in lic_files], tool, d)
+            found_ids = {}
+            for lic_file, (node, md5) in list(lic_files.items()):
+                new, ids = scanned[os.path.join(mod_cache_dir, lic_file)]
+                found_ids[lic_file] = ids
+                if new is None:
+                    continue
+                if not isinstance(node, oe.spdx_license.UnknownId):
+                    old = {i.to_string() for i in node.iter() if isinstance(i, oe.spdx_license.LicenseId)}
+                    if not old <= ids:
+                        bb.warn(f"{lic_file}: the hash matches {node.to_string()}, licensecheck finds {new.to_string()}")
+                lic_files[lic_file] = (new, md5)
+
+            # Files such as COPYRIGHT or NOTICE next to the license files often
+            # hold no license text. Leave out a file that is not identified when
+            # the other license files of its module declare every license that
+            # licensecheck finds in it, so that no license is left out.
+            for lic_file, (node, md5) in list(lic_files.items()):
+                if not isinstance(node, oe.spdx_license.UnknownId):
+                    continue
+                licdir = os.path.dirname(lic_file)
+                declared = set()
+                for other, (onode, _) in lic_files.items():
+                    if other != lic_file and os.path.dirname(other) == licdir \
+                            and not isinstance(onode, oe.spdx_license.UnknownId):
+                        declared |= {i.to_string() for i in onode.iter() if isinstance(i, oe.spdx_license.LicenseId)}
+                if declared and found_ids[lic_file] <= declared:
+                    bb.note(f"{lic_file}: no license beyond {' '.join(sorted(declared))}, left out")
+                    del lic_files[lic_file]
+
         licenses = []
         lic_files_chksum = []
         for lic_file in lic_files:
diff --git a/meta/lib/oe/license_finder.py b/meta/lib/oe/license_finder.py
index cd290adf59..e8e44dab4a 100644
--- a/meta/lib/oe/license_finder.py
+++ b/meta/lib/oe/license_finder.py
@@ -218,3 +218,96 @@ def find_licenses(srctree, d, first_only=False, extra_hashes={}):
 def find_licenses_up(srcdir, topdir, d, first_only=False, extra_hashes={}):
     licfiles = find_license_files(topdir, first_only, srcdir)
     return match_licenses(licfiles, topdir, d, extra_hashes)
+
+
+# licensecheck still uses SPDX's deprecated GNU identifiers
+_DEPRECATED_GNU = {'GPL-1.0', 'GPL-2.0', 'GPL-3.0', 'LGPL-2.0', 'LGPL-2.1', 'LGPL-3.0',
+                   'AGPL-1.0', 'AGPL-3.0', 'GFDL-1.1', 'GFDL-1.2', 'GFDL-1.3'}
+_LATER_RE = re.compile(r'(or|\(at\s+your\s+option\))\s+any\s+later\s+version', re.I)
+# A choice between licenses, not GPL's "at your option, any later version"
+_CHOICE_RE = re.compile(r'at\s+your\s+option,?\s+(under\s+)?either|dual[-\s]licen[sc]ed|'
+                        r'licensed\s+under\s+either|you\s+(may|can)\s+choose\s+(either|between)', re.I)
+_PUBLIC_DOMAIN_RE = re.compile(r'(dedicated|released|put|placed)\s+(in)?to\s+the\s+public\s+domain', re.I)
+_SPDX_HEADER_RE = re.compile(r'SPDX-License-Identifier:\s*([^\s`*][^\n`*]*)')
+
+
+def _available_licenses(d):
+    lic_dirs = [d.getVar('COMMON_LICENSE_DIR')] + (d.getVar('LICENSE_PATH') or "").split()
+    return {fn for lic_dir in lic_dirs if os.path.isdir(lic_dir) for fn in os.listdir(lic_dir)}
+
+
+def _licensecheck_expression(result, text, available, min_percent):
+    """Turn one licensecheck result into an SPDX expression, or None."""
+    ids = []
+    for m in result.get('matches', []):
+        if m.get('url'):
+            continue
+        ident = m['id']
+        if ident in _DEPRECATED_GNU:
+            near = text[m['start']:m['end'] + 2000]
+            later = _LATER_RE.search(near) or _LATER_RE.search(text[:2000])
+            ident += '-or-later' if later else '-only'
+        if ident not in ids:
+            ids.append(ident)
+    if not ids or any(i not in available for i in ids):
+        return None, set(ids)
+    # A match is a complete license text, even when other text lowers the
+    # coverage. Offer a choice only when the licenses cover most of the file.
+    choice = result.get('percent', 0) >= min_percent and _CHOICE_RE.search(text)
+    op = ' OR ' if len(ids) > 1 and choice else ' AND '
+    return op.join(sorted(ids)), set(ids)
+
+
+def scan_licenses(paths, licensecheck, d, min_percent=80.0):
+    """
+    Identify the licenses in files with the licensecheck tool.
+
+    Returns a dict that maps each path to (node, ids): node is an
+    oe.spdx_license node, or None when the licenses in the file are not
+    identified with confidence; ids is the set of license identifiers that
+    were found, also when node is None.
+
+    An SPDX-License-Identifier line is used as it is. Otherwise every
+    license that licensecheck finds is used, if each one has a text in
+    COMMON_LICENSE_DIR or LICENSE_PATH. The licenses are joined with OR when
+    they cover at least min_percent of the file and the file offers a choice
+    between them, and with AND otherwise. A file without a license that only
+    dedicates the code to the public domain is LicenseRef-PD.
+    """
+    import json
+    import subprocess
+
+    available = _available_licenses(d)
+    results = {}
+    paths = list(paths)
+    for i in range(0, len(paths), 200):
+        chunk = paths[i:i + 200]
+        output = subprocess.check_output([licensecheck] + chunk, text=True)
+        for line in output.splitlines():
+            r = json.loads(line)
+            results[r['file']] = r
+
+    scanned = {}
+    for path in paths:
+        with open(path, 'r', errors='replace') as f:
+            text = f.read()
+        node = None
+        header = _SPDX_HEADER_RE.search(text)
+        expr = header.group(1).strip() if header else None
+        ids = set(re.findall(r'[A-Za-z0-9.+-]+', expr)) - {'AND', 'OR', 'WITH'} if expr else set()
+        # Use the header only when each license has a text; exceptions have none
+        lics = set(re.findall(r'[A-Za-z0-9.+-]+', re.sub(r'\bWITH\s+\S+', '', expr or ''))) - {'AND', 'OR'}
+        if not expr or any(i not in available for i in lics):
+            expr, ids = _licensecheck_expression(results.get(path, {}), text, available, min_percent)
+            if not ids and _PUBLIC_DOMAIN_RE.search(text):
+                expr, ids = 'LicenseRef-PD', {'LicenseRef-PD'}
+        if expr:
+            try:
+                node = oe.spdx_license.parse(expr)
+            except oe.spdx_license.ParseError:
+                node = None
+            if node is not None and any(
+                    isinstance(n, oe.spdx_license.LicenseId) and n.deprecated for n in node.iter()):
+                node = None
+        scanned[path] = (node, ids)
+    return scanned
-- 
2.56.1

