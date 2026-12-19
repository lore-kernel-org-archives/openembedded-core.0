Received: from mail-qk1-f177.google.com (mail-qk1-f177.google.com [209.85.222.177])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.8850.1797647129279127854
 for <openembedded-core@lists.openembedded.org>;
 Fri, 18 Dec 2026 18:25:29 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=rXACnrZ/;
 spf=pass (domain: gmail.com, ip: 209.85.222.177, mailfrom: bruce.ashfield@gmail.com)
Received: by mail-qk1-f177.google.com with SMTP id af79cd13be357-94c3441515fso146433485a.0
        for <openembedded-core@lists.openembedded.org>; Fri, 18 Dec 2026 18:25:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797647128; x=1798251928; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=hQOAQOU9xwmItZN0WFzDY9ftV80UmnJqE5b3/46T0YI=;
        b=rXACnrZ/ly+vrZKbbxaYDdqarXIGkobwF+sZWyaBMsmOQScQzfB0wUJMACkzZN4TRa
         RtfvBz23CwHw3XbNw8Bk4fHwkC9jh8l5pKPPZiYMH1rCn8P2kHXCyVEN8F9ouSRkQxQn
         qCY3U3nwim5Z3tEGlR8JOceAdOZgYWWOfADIt49gRtJ2cMHYUmKLDCb3I4zclnHMI7EM
         cT0eMvTpbu+SywpVUInvKb9Hf+ftywfI6hYxS87EVLqwpqFa/itg1V7+sIwNsdP6f5As
         0NQgrWYNZb+lXeH2vKDc7TK6wbrdkE/MHpWp3tH3dT70btplFsO5s1rRIU3zQkDsAZPu
         SiIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797647128; x=1798251928;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=hQOAQOU9xwmItZN0WFzDY9ftV80UmnJqE5b3/46T0YI=;
        b=Yrwl9TaJjHPZiOH1AtojBtv+VuwMjghJj0X5wrCjv4agF1kAHmp+Oq8+9Q8B/ee+kV
         m41RBwVAmIgYktESbWx1pgUdsUwNmdaSeqaw2Y4Ka/zerUrH4p6hKV+SBFgW+hQolf/m
         +Flsf5lZ8FzeNQjeBOhAnP3zhhdSnwUni/5cYDLNai60b9DlHPCYq+BXX2sWmPYVjQc7
         CGjckvZ87qIH6eiWExgzioA/9Oii4sxa2TE+b9LWvLyUvXFnOLLg643AtzmMUVBnr3Mo
         g9hmU1m+LrlV/CSFeBQENCCfV65kw4HxhpGsoF6xZ1dY8/CHWTlrW7baXt2I0dzNaiBk
         ZwOw==
X-Gm-Message-State: AB4q+uE9mtQkThrvQ6tKNHIEmzNWhSFhHTjfO/pqfo39Wkj5RbnG+ZMl
	CmKU55BmAtfyW9EMOne8BW1oF/zoxEQ2C9pyPLs8eRJiFlqSczm0GvVOG9qO17ly
X-Gm-Gg: AZFdTZd81BcKeDSvwXkSZ+mj8Aja/Jn+S+Zb38i+F9jyoISVdlzP7X0hgGcSWsbcG8U
	hu3PJYfmOclt0NH7z4b8iSGcjCEV8RTkY2Qmo3avzUMaopgiC23aQ3wNM3QeGRExD7Yfw+kfnRe
	MiU/xsH9ye68mRxkEhgxVqXvZW/hnyctDnVybBmFxLTLBRJraH+TJtueAvQVUDWRCP67mvOtcn3
	5oNaDpxzzH+YFzFXyFnhU02lN81FDhiXOaOCDQfEv74ynAB+ULgdliBDU9T3f4EgQ9XUfIpwPp2
	gaBQ8gITaF7jN/dacrfsmtYyWS5PA93MJff30eEoXEBvlM67UkmofvZAX+Zk479bXdwKScu6P6v
	MUJy0RFIbYtwLPC6YPFRcyvKZmGYojnTNwgrdmTMi0m0WWiHvHKzNjgGeGvmgYUppblpNxlHFpl
	0V1XSRvWqCKaoVl1hfXHBSRJPvRN5admqx9GqKUh3z+yzXGdXjFvFKmFAH3CSVbzBy0QiYQWFZT
	lTxoasNJMq4WLSNYTiStQ7NvcxdVT19dHkDMzQzpnaU2Fix8u2jj0ncxKEkWsfkGD1gJVUyW/Jc
	YnCphVnCMSoX3n00u1EJC7AkWeb7rXL7CA1ooI8oZf0QeB0IUtMbcF9ZghMpn/f9MUkPuzcuPoD
	W4uk+2i71iQFVNwoaInQ1hxkiNKuOZzet00CvPIezoDSwTG0BphGiy9Fx7W6bUXKZ/S45S1f7VC
	vVQNciNDvVlK9RjnBb6CJ91TZs8TImLL69/aQIokws/H9D07cD3zaAWm9V4QG+ycRuMA==
X-Received: by 2002:a05:620a:4728:b0:943:fe60:3748 with SMTP id af79cd13be357-951def4cfefmr81681885a.25.1797647128073;
        Fri, 18 Dec 2026 18:25:28 -0800 (PST)
Return-Path: <bruce.ashfield@gmail.com>
Received: from bruce-XPS-8940.localdomain (pool-174-112-34-35.cpe.net.cable.rogers.com. [174.112.34.35])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951dc350e64sm31687285a.5.2026.12.18.18.25.27
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 18:25:27 -0800 (PST)
From: bruce.ashfield@gmail.com
To: openembedded-core@lists.openembedded.org
Subject: [PATCH 3/3] kernel-devsrc: don't package python __pycache__ directories
Date: Fri, 18 Dec 2026 21:25:24 -0500
Message-ID: <20261219022524.3045420-4-bruce.ashfield@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261219022524.3045420-1-bruce.ashfield@gmail.com>
References: <20261219022524.3045420-1-bruce.ashfield@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sat, 19 Dec 2026 02:25:37 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253346
Content-Type: text/plain; charset="utf-8"

From: Bruce Ashfield <bruce.ashfield@gmail.com>

Since v6.19 (778b8ebe5192 "docs: Move the python libraries to
tools/lib/python"), scripts/jobserver-exec imports
tools/lib/python/jobserver.py. The kernel build runs it, for example to
gzip the x86 vmlinux.bin with pigz, so python leaves a __pycache__ in
the shared kernel source.

On architectures with objtool, the build level copies all of
tools/lib/*, so the .pyc ends up in kernel-devsrc. It embeds the TMPDIR
path of the source and fails the buildpaths QA check:

  File .../build/tools/lib/python/__pycache__/jobserver.cpython-312.pyc
  in package kernel-devsrc contains reference to TMPDIR [buildpaths]

The bytecode is a build-host cache and is regenerated on target if
needed, so remove __pycache__ from the installed build tree, and skip it
in the full and tarball copies of the source.

Signed-off-by: Bruce Ashfield <bruce.ashfield@gmail.com>
---
 meta/recipes-kernel/linux/kernel-devsrc.bb | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/meta/recipes-kernel/linux/kernel-devsrc.bb b/meta/recipes-kernel/linux/kernel-devsrc.bb
index 107aceea26..b5c1e2edc2 100644
--- a/meta/recipes-kernel/linux/kernel-devsrc.bb
+++ b/meta/recipes-kernel/linux/kernel-devsrc.bb
@@ -481,6 +481,13 @@ kernel_devsrc_install_build() {
         sed -i 's,/usr/bin/env python2,/usr/bin/env python3,' "$ss"
         sed -i 's,/usr/bin/python$,/usr/bin/env python3,' "$ss"
     done
+
+    # v6.19+ kernels can run scripts/jobserver-exec during the build (e.g.
+    # gzip via pigz, clang LTO). It imports
+    # tools/lib/python and leaves a __pycache__ in the shared source. The
+    # .pyc files embed TMPDIR paths (buildpaths QA) and are regenerated on
+    # target, so don't ship them.
+    find $kerneldir/build -type d -name __pycache__ -prune -exec rm -rf {} +
 }
 
 # The 'source' level: the curated spine plus the files the kernel build read,
@@ -504,7 +511,8 @@ kernel_devsrc_install_source() {
 # The files of the whole source tree, NUL separated, for 'full' and
 # 'tarball'. Run from ${S}. The git metadata and kernel-meta are left out.
 kernel_devsrc_tree_files() {
-    find . -type d -name '.git*' -prune -o -type d -name '.kernel-meta' -prune -o -type f -print0
+    find . -type d -name '.git*' -prune -o -type d -name '.kernel-meta' -prune \
+        -o -type d -name __pycache__ -prune -o -type f -print0
 }
 
 # The 'full' level: the whole source tree, without the git metadata.
-- 
2.43.0

