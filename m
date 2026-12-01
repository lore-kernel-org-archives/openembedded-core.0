Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.4078.1796096957301988237
 for <openembedded-core@lists.openembedded.org>;
 Mon, 30 Nov 2026 19:49:17 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@konsulko.com header.s=google header.b=K68iX7D0;
 spf=pass (domain: konsulko.com, ip: 209.85.214.171, mailfrom: tim.orling@konsulko.com)
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f041f88577so60858705ad.1
        for <openembedded-core@lists.openembedded.org>; Mon, 30 Nov 2026 19:49:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=konsulko.com; s=google; t=1796096957; x=1796701757; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MHbmkknTI/DlqLvsyTUwzHWkpjnjRC2avoOOsA53Lmc=;
        b=K68iX7D0W7kbMCqbaOBdVdoUILJNocX2bCF9vwmsDeXuUTesH/T9WXsMJVP0fdZQC5
         NFajOX77SQr2V6wXGFPnvnPnzUpawHcFlCAcx0uQPmc2bw+L7/+Uzjhvue/uHjaBOsHe
         F8stGXQ4wwy9t41v+ww65VQFg0eZrutURNPfQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796096957; x=1796701757;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MHbmkknTI/DlqLvsyTUwzHWkpjnjRC2avoOOsA53Lmc=;
        b=nCtsDF0GD6X+2f//sd/5Uz1VlN++oVSvNIVhHTbTz5TULty/KZyk0RLyDVjGhmOu98
         lxLxpsd67EazFFBzvB/7ROfs1AuS7aJuzQoKPwINek1mqXJLWpVGMXVe7cRKmAxl+ba0
         zGrDAwOuEeRFtnU/QvWTdiQPPCA6RnSst5GmAxPzcQ4MxN3XRBiKZMy3/o1MpLdlSXb2
         TmJ/Jht1bG7oyVcN3RILJHhtxBu2ac+eT/XeuX+kTllZLOCBOCf75QUPKjJXdEuu1g3l
         koNSfMKEBiE/gZHrWzqoyI5wYqLFsw+hdenERk8YnF57MejCZAke6vmD4yGo91XunLQ9
         Lq4w==
X-Gm-Message-State: APuU4Z9XbmrASMIkPgwndanXgo4Q6uNwmd7QuFbu9bPVNABlpnWehXUf
	ZFhHuBo9Nzwr6KPaaHx/ypJFebDXObj9nzZro73OgMBCwgNs4TX+PPH+XpARrZ7tbOD98Y7gQNP
	iBEKvPfM=
X-Gm-Gg: AZFdTZeVADg0mZm1MSlxbQZPq6QPt9HCS+CDb3+4LlV6ajjAVkICaUy6cQCwdDvMwp6
	YAYZe1KinBLmQFd2wHe43rHuTxEUXy7yr5Rwpzg3eqQx+z+QBEiMMMWQlFOs4KUM54feEp3ttfr
	ciUBr8TmhMXBGUnilVFdNJWcB9BcvSToJWvgl6wDPWt4O1ehFvwRi7Tv/DjG/04ZpAa1VeB+zjw
	MwvygmCXKZjTTtUT9vP7uhBmA32ywnOGmOlhB/RuYNNJZHHB1NJyOf+x+eYeKrSkY1ikMMZco42
	cg/s6eXhh9LY5j006DG++N2v3Zjh7OwvnOgl1TjLEGtelaa2B32vukv6c4YChwbaBP47i3MqERj
	1Hn/iin1dscQKTv21PpnQf6GpnlHP7NPC4OE75QfN9YmVZJ7R6qM7mgFsawo6uJhJUYkNXN4RGD
	eGuiQ+bcJO7Ha2h7yq+2XrxELUj2c9netEUmoZOWAB8TB7CEqpgm9k1jsrGbVQOHxPCeALrGpR8
	EytgWvhpkjAMMlVCHol+MMtpgvaX+ehIvZjXB/KawR+uSRxdRKunM3AbOsH0ts4a1PHPFx4p2AX
	+PMf/zPaf0mGalfQE+HOiPkmPy3fwXCSmxjI2lzLOiw2STPFAi5AxxbJcPx/arljD1BPpDH6NDu
	ODjGThPDwxwTGm+E0iOjUzSJ3rpQ8QaHnC2DEz6NXgbLybqgu3gADrlFpUG+iZS1sgAqkH9iC1N
	Gus5LfrTKBFM4=
X-Received: by 2002:a17:903:2c50:b0:2e6:7c6:8d40 with SMTP id d9443c01a7336-2f03f1a466fmr352182375ad.27.1796096956716;
        Mon, 30 Nov 2026 19:49:16 -0800 (PST)
Return-Path: <tim.orling@konsulko.com>
Received: from localhost (c-24-20-171-118.hsd1.or.comcast.net. [24.20.171.118])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03ee84285sm172761605ad.3.2026.11.30.19.49.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 19:49:16 -0800 (PST)
From: Tim Orling <tim.orling@konsulko.com>
To: openembedded-core@lists.openembedded.org
Cc: Tim Orling <tim.orling@konsulko.com>,
	Bruce Ashfield <bruce.ashfield@gmail.com>
Subject: [PATCH 1/7] license_finder: keep all license files of the nearest directory
Date: Mon, 30 Nov 2026 19:49:04 -0800
Message-ID: <20261201034910.25521-2-tim.orling@konsulko.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201034910.25521-1-tim.orling@konsulko.com>
References: <20261201034910.25521-1-tim.orling@konsulko.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 01 Dec 2026 03:49:20 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251657
Content-Type: text/plain; charset="utf-8"

find_license_files() with first_only returned only the first license
file, in name order, of the nearest directory.
github.com/klauspost/pgzip has LICENSE (MIT) and GO_LICENSE
(BSD-3-Clause), so go-mod-update-modules left out MIT.

Return every license file of that directory. The top-down search that
recipetool uses is unchanged.

AI-Generated: Claude Opus 5.5
Signed-off-by: Tim Orling <tim.orling@konsulko.com>
---
 meta/lib/oe/license_finder.py | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/meta/lib/oe/license_finder.py b/meta/lib/oe/license_finder.py
index 9c217cf891..d08d4af5d2 100644
--- a/meta/lib/oe/license_finder.py
+++ b/meta/lib/oe/license_finder.py
@@ -127,7 +127,10 @@ def _crunch_license(licfile):
 def find_license_files(srctree, first_only=False, bottom=""):
     """
     Search srctree for files that look like they could be licenses.
-    If first_only is True, only return the first file found.
+    If first_only is True, only return the first file found. When searching
+    upwards from bottom, return all files from the first directory that has
+    any instead, because a directory can hold several licenses, for example
+    LICENSE for the project and GO_LICENSE for code copied from Go.
     If bottom is not empty, start at bottom and continue upwards to the top.
     """
     licspecs = ['*LICEN[CS]E*', 'COPYING*', '*[Ll]icense*', 'LEGAL*', '[Ll]egal*', '*GPL*', 'README.lic*', 'COPYRIGHT*', '[Cc]opyright*', 'e[dp]l-v10']
@@ -144,11 +147,10 @@ def find_license_files(srctree, first_only=False, bottom=""):
             for name in sorted(files):
                 if name.endswith(skip_extensions):
                     continue
-                for spec in licspecs:
-                    if fnmatch.fnmatch(name, spec):
-                        licfiles.append(os.path.join(srcdir, name))
-                        if first_only:
-                            return licfiles
+                if any(fnmatch.fnmatch(name, spec) for spec in licspecs):
+                    licfiles.append(os.path.join(srcdir, name))
+            if first_only and licfiles:
+                return licfiles
             srcdir = os.path.dirname(srcdir)
         return licfiles
 
-- 
2.56.1

