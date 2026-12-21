Received: from mail-qv1-f49.google.com (mail-qv1-f49.google.com [209.85.219.49])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.61511.1797893219699799657
 for <openembedded-core@lists.openembedded.org>;
 Mon, 21 Dec 2026 14:46:59 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=eUp213Lk;
 spf=pass (domain: gmail.com, ip: 209.85.219.49, mailfrom: bruce.ashfield@gmail.com)
Received: by mail-qv1-f49.google.com with SMTP id 6a1803df08f44-921d2f3d65dso1324736d6.2
        for <openembedded-core@lists.openembedded.org>; Mon, 21 Dec 2026 14:46:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797893219; x=1798498019; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=htALL0x2xtDzHwSIV4eDNqy/YAfHLbcf94lubYhyQB8=;
        b=eUp213Lkz26bwwXIiZbvcjauntV+ZdhQxBK/GhxU1nUftfsDPCz1XAaEqYrc2pYa8X
         6fdpDPyHDGFDmDbc9CvHcG1uej1kjC1PHp6NEBMD/IqdBDx9Wu4FmwHr/fZ1s7W5xsVR
         uEY81hqIVVVAZbZFTytNUOy7btQ6eM52joj5Ymbp1k2MYp2027fkfyj0OziYZbaMS0pk
         DnKhcZSYtfbr5kNPBSsRBex20Rd+NTgXoTEiGWU2+Dv0QldqUk8qPKKNMrrlPag3jEDl
         P+D+X0IBcRHegyFad6n+t14v+kMRMJrBZquX/jz47g1SSz6WvD1YjEiWM0kT5K2v3y9z
         qtaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797893219; x=1798498019;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=htALL0x2xtDzHwSIV4eDNqy/YAfHLbcf94lubYhyQB8=;
        b=DHb2rdvNRft0/aTePp3OD/0uNsSzGXT8dqn3wqLBgtwLish5GEnz6PGzlbglSTkB8w
         qK/4dAcnsxEdisy4zVk+2o4Y5pSkG7fwvvRXhbgpCEVhroWfNPmxteWljPinIWf2srYR
         Gs2yQtZ349enOU1O3vKHfBBevk8PLeOBqjrYuiJhCKhCdeioLL5ZlBlEg7Mnc3RIeRPX
         APghAgqzWBazDPr9MJVdFOtyJnjc7UMpFc9nEksemk7QhbDS6LR1dJIIZGjNU7zKTYxQ
         Gtf9JrcSnBDJgtSm3XanWDfuaPT9u/BoCg08q8X1wkb1L8p0oRFxb9O0GRvu8gS7A9lZ
         zXqA==
X-Gm-Message-State: AB4q+uEIITN+P7jtqlQ+5wm9Bddb22m0AFHwHR5fc9wyZyn25UzUJ6gV
	W9XPY5BGBBlyWeG4gIQdKTY9pNXvTgu7JckH53EvS/xGu/H/FpycSv3VWHtFmu6G
X-Gm-Gg: AZFdTZcipTdwBADXEya8Hk1+IkjTgWEbVoK8L2vWCdvMkIznxe1s0s1AgWkksTNS7bs
	gsmDlYlW3oQmZ2c2UV3s6tZDC5SX6Wnxcw2tSS3j+N6sF8itQQz0DoqzrUVNsRn9WKFa9k+j5ir
	uk4i1LgzsUXVGvSa04TemBBELE14RfiDBns1b2HFLyoMHVoWpqqX90X4KDUbKkTRs9e/BiLqqoJ
	Z5pPbrC6R3aHE7GqoG90Lqn/+6Eydzs+EtRjOfR2BK1UQATfxL6wWia6Evb59dxqQyOWrzeA1g5
	4jlHXDHYzbcK9qd9nQMD9OTR+53K+JUgFbP/L/pbXknnc3ObdNQL6TJYqFWBPhrztVcIjwnM5eN
	usPSj43jgHTag2KGPGnpaA2ZuL4MpNblYnHTIxr0Bu4T4eqCuVI0oVX1BkV8FWb+IF5Ke+iDpH8
	pfHUge+sqCnnK1QLY5WIqb31Q/RULIBMjic2AV5XDMszevIaPAgF7VrYqFPpS/wxBckBj90m5Gk
	EqyUIJGgdAQu2h2xIMLAObyvbeK3eE48DGF7rdtYglwGR+6h0dTSy7+DQ0C9xomU6xNQ1Rfj2CE
	nlkGanGhDNYbD6njuUlQRK0yejCT0e9+rCfuH/BAKYejyOPcKk0w3p7oYFKDkRHldwcgEAaoPpo
	/Q52WoVe7NL7lHV9WqWd5KmVUXIzqAX/KqRfN0Wsgf5CGe7lOjhTvLD6VFB5pfY5MWYg0ytXsLF
	vKMkiZvbepXjkCsEztRrXbi7LOOT2BrZV/zIcImkTV3S02A604QQv5/g==
X-Received: by 2002:a05:6214:19cb:b0:921:33fd:c96c with SMTP id 6a1803df08f44-9249fc72118mr6941556d6.9.1797893218638;
        Mon, 21 Dec 2026 14:46:58 -0800 (PST)
Return-Path: <bruce.ashfield@gmail.com>
Received: from build4.localdomain (pool-174-112-34-35.cpe.net.cable.rogers.com. [174.112.34.35])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9248204e122sm49362536d6.20.2026.12.21.14.46.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 14:46:58 -0800 (PST)
From: bruce.ashfield@gmail.com
To: openembedded-core@lists.openembedded.org
Cc: Richard Purdie <richard.purdie@linuxfoundation.org>
Subject: [PATCH] oe/buildcfg: get each layer's revision from one git command
Date: Mon, 21 Dec 2026 22:46:57 +0000
Message-ID: <20261221224657.544401-1-bruce.ashfield@gmail.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 21 Dec 2026 22:47:01 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253497
Content-Type: text/plain; charset="utf-8"

From: Bruce Ashfield <bruce.ashfield@gmail.com>

The build configuration banner is printed once for each multiconfig,
and get_layer_revisions() runs four git commands per layer to fill it
in. At about 40 ms each, with 7 multiconfigs and 12 layers, that is
about 14 seconds before any task runs.

"git status --porcelain=v2 --branch" gives the branch, the revision and
whether tracked files are modified in one command. Add
get_layer_git_status() to run it, and make get_metadata_git_branch(),
get_metadata_git_revision() and is_layer_modified() wrappers around it.

The results are unchanged, except for a path which doesn't exist:
is_layer_modified() raised FileNotFoundError there, and now returns
" -- modified" as it does for a directory which isn't a repository.

Signed-off-by: Bruce Ashfield <bruce.ashfield@gmail.com>
---

I've been sending this to Richard as we work through multiconfig
performance issues. It's standalone, so I'm sending it here while that
work continues.

 meta/lib/oe/buildcfg.py | 59 +++++++++++++++++++++++++++--------------
 1 file changed, 39 insertions(+), 20 deletions(-)

diff --git a/meta/lib/oe/buildcfg.py b/meta/lib/oe/buildcfg.py
index bb7eed14f3..5706191a27 100644
--- a/meta/lib/oe/buildcfg.py
+++ b/meta/lib/oe/buildcfg.py
@@ -1,6 +1,5 @@
 
 import os
-import subprocess
 import bb.process
 
 def detect_revision(d):
@@ -15,18 +14,10 @@ def get_scmbasepath(d):
     return os.path.join(d.getVar('COREBASE'), 'meta')
 
 def get_metadata_git_branch(path):
-    try:
-        rev, _ = bb.process.run(['git', 'rev-parse', '--abbrev-ref', 'HEAD'], cwd=path)
-    except (bb.process.ExecutionError, bb.process.NotFoundError):
-        rev = '<unknown>'
-    return rev.strip()
+    return get_layer_git_status(path)[0]
 
 def get_metadata_git_revision(path):
-    try:
-        rev, _ = bb.process.run(['git', 'rev-parse', 'HEAD'], cwd=path)
-    except (bb.process.ExecutionError, bb.process.NotFoundError):
-        rev = '<unknown>'
-    return rev.strip()
+    return get_layer_git_status(path)[1]
 
 def get_metadata_git_toplevel(path):
     try:
@@ -58,21 +49,49 @@ def get_metadata_git_describe(path):
     return describe.strip()
 
 def is_layer_modified(path):
+    return get_layer_git_status(path)[2]
+
+def get_layer_git_status(path):
+    """
+    Return (branch, revision, modified) for the git repository containing
+    path, from a single git command.
+
+    branch is "HEAD" for a detached HEAD. branch and revision are
+    "<unknown>" when path isn't in a git repository or the repository has
+    no commits. modified is " -- modified" when tracked files have staged
+    or unstaged changes, and also when path isn't in a git repository,
+    otherwise "".
+    """
     env = os.environ.copy()
     env['PSEUDO_UNLOAD'] = '1'
     try:
-        subprocess.check_output(['git', 'diff', '--quiet', '--no-ext-diff'], stderr=subprocess.STDOUT, cwd=path, env=env)
-        subprocess.check_output(['git', 'diff', '--quiet', '--no-ext-diff', '--cached'], stderr=subprocess.STDOUT, cwd=path, env=env)
-        return ""
-    except subprocess.CalledProcessError as ex:
-        # Silently treat errors as "modified", without checking for the
-        # (expected) return code 1 in a modified git repo. For example, we get
-        # output and a 129 return code when a layer isn't a git repo at all.
-        return " -- modified"
+        status, _ = bb.process.run(['git', '--no-optional-locks', 'status', '--porcelain=v2', '--branch',
+                                    '--untracked-files=no'], cwd=path, env=env)
+    except (bb.process.ExecutionError, bb.process.NotFoundError):
+        return '<unknown>', '<unknown>', " -- modified"
+
+    branch = revision = '<unknown>'
+    modified = ""
+    for line in status.splitlines():
+        # "# branch.oid 12d5bd23b1..." or "# branch.oid (initial)"
+        if line.startswith('# branch.oid '):
+            revision = line.split(' ', 2)[2]
+        # "# branch.head master" or "# branch.head (detached)"
+        elif line.startswith('# branch.head '):
+            branch = line.split(' ', 2)[2]
+            if branch == '(detached)':
+                branch = 'HEAD'
+        # Any entry line ("1 .M N... ...") is a staged or unstaged change
+        elif not line.startswith('#'):
+            modified = " -- modified"
+    if revision == '(initial)':
+        branch = revision = '<unknown>'
+    return branch, revision, modified
 
 def get_layer_revisions(d):
     layers = (d.getVar("BBLAYERS") or "").split()
     revisions = []
     for i in layers:
-        revisions.append((i, os.path.basename(i), get_metadata_git_branch(i).strip(), get_metadata_git_revision(i), is_layer_modified(i)))
+        branch, revision, modified = get_layer_git_status(i)
+        revisions.append((i, os.path.basename(i), branch, revision, modified))
     return revisions
-- 
2.43.0

