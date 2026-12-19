Received: from mail-qk1-f175.google.com (mail-qk1-f175.google.com [209.85.222.175])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.8838.1797647092795670655
 for <openembedded-core@lists.openembedded.org>;
 Fri, 18 Dec 2026 18:24:52 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=CMFs670r;
 spf=pass (domain: gmail.com, ip: 209.85.222.175, mailfrom: bruce.ashfield@gmail.com)
Received: by mail-qk1-f175.google.com with SMTP id af79cd13be357-93f3c616c84so225018585a.1
        for <openembedded-core@lists.openembedded.org>; Fri, 18 Dec 2026 18:24:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797647092; x=1798251892; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=b+CqDTGiBFGiLggjtHVIVdGfee2gMPbMJRQ/oGOD3TY=;
        b=CMFs670rGWP7X5uZ+qbaYgyxSb0e9sp+PRQUWrf929r5Jq76dLrf0gGtqIuNOAhGo2
         07m19G0GDNs3m/7sJVm436O8zjqEnZSEJ/4uHJJ3w1suyomceIBjKeUIriOlkJZl5FH0
         dZ9vPub3tlpN0+PV0nMeduUIsbquzocSxwKnoNVWJL0mmdMY5XUwUK9Uaz9ziTLzbapH
         xovUrUrLzhVNh2vVd2zH6Uxyf1lI/t371DnAy6vQYpXAi6sTMubSCMjD+istk14W2Bj0
         6jntRR7vZpAm9u2TEJMQ1AVybopNsdrQLJUVww8OBJCE6W4FucfOmQzfKAQCv3AT1lu2
         zKug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797647092; x=1798251892;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=b+CqDTGiBFGiLggjtHVIVdGfee2gMPbMJRQ/oGOD3TY=;
        b=CWdoBmCUEhCuXHMXVixQ46o7gw7oQEASYRZbMm8n2LV9cbllW0AJpP7gl9iZyKAekp
         JIKCE2JgZvBwQ9a3Sw6FEcgyuBdM0joWYnab4zcyIhzpYxPqmEbhKO4pmVrtJGDBU5QL
         Z+X2VnxHfdTp2HEnw8C+VscUsp8t+zKWc+VmsVtNzYJXBk4qu/nG7baS8R9jAFjvgg4M
         HGa9gLkh8ZDz5qr2QlppCQlzK7bWXGBFQOtl1lF/hLUOY7ZJ7tcswiN7xbklEBx/THqN
         R2pUFZ1pOyirwEkJsNr8R/fSzc6dU4JoNW6KJRb7Dgtw94qLi/xxvmtvNXl2XHviqPdW
         3LVw==
X-Gm-Message-State: AB4q+uGyC6YuDEmrtTpZJcrFwZ7oTNA5GZVG6Q8y/C+aOlEf/X6Vyc6D
	4j/RejqeGLL7k1hzKS66ISjtdyA4iB3vqSGkf7PAddZ2hHyobiSaBlrJ19noCsd6
X-Gm-Gg: AZFdTZeAtUFNAiP7NBbemSH00DfN68h9UUIObVf2TTDllwnKmINyXxHevElZacLZJ/O
	uerxFvE8RYobqntLteHtEpgDBBH572j9Ouxu378BTecVd8jfN/KSGNHues43PiXGaXrHFUFKOa9
	+cIM2KlJb4eHMGC++q+osNB1X3LZJQZF/TkfNaJepPy4rW9jGydRI78GlLphWqrCwLSqew+hM2k
	fuyQ9uyQdlNL39niPYXLF8LjU58baAhPVldOnWSfLeILqIdxMTMi7cWvCc4GdrRfnLZOJdMH/dk
	ALrwKdTE1tQWEzBq3d5Wy3M8sN1H3qSqEuHP4BYMVNdV5viZk/p6vKasgDhKiHqicmuMvuEaUC1
	aRymi6KzogdlUfUrNAJqDlLJfPvbd+COQM+9GWijMS2t6/EadjGwUOeVG1tm/J7wX2OR+wkNfbW
	BAeVR6cDweXcC0JO5cCF4b/8I0Cek48AA4FkXjBZvHTt1wwRP1tsiMqv278y2b7U+PxkT4ZhcgW
	nXnOqxYUmrWvN1y0CVuO6LMowK+dmcMAinirIRRaaP8dCMFV5L+c50MCDhQ+iqKP7Ehk82SeSj7
	Z0BoiVD3HVJe92UINuTxnkUubCgpG7BtgTYDm4D8kWUGbBHrtNt6Gu6vdg8RJ12OYVqEWKVsUpz
	3rbon4Tx4JgIg1/1svhdGVmlGsOLENXfUAvZDJ3XjLFiJAWqVKD+HupJOJZUGAtVcxnzT24GIxs
	7W96pRFg9wyjc5NQUzun4hJZbr/n/xcFYzPC1/bjBd8WpPGRkRBFsU4pWYoleHDFqT
X-Received: by 2002:a05:620a:410f:b0:950:a0b:878e with SMTP id af79cd13be357-951da0ba350mr90270885a.11.1797647091661;
        Fri, 18 Dec 2026 18:24:51 -0800 (PST)
Return-Path: <bruce.ashfield@gmail.com>
Received: from bruce-XPS-8940.localdomain (pool-174-112-34-35.cpe.net.cable.rogers.com. [174.112.34.35])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246ef15f56sm2752126d6.10.2026.12.18.18.24.51
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 18:24:51 -0800 (PST)
From: bruce.ashfield@gmail.com
To: openembedded-core@lists.openembedded.org
Subject: [PATCH 4/4] kernel-yocto: drop a stale kconf_check reference
Date: Fri, 18 Dec 2026 21:24:45 -0500
Message-ID: <20261219022445.3045345-5-bruce.ashfield@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261219022445.3045345-1-bruce.ashfield@gmail.com>
References: <20261219022445.3045345-1-bruce.ashfield@gmail.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sat, 19 Dec 2026 02:25:26 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253342
Content-Type: text/plain; charset="utf-8"

From: Bruce Ashfield <bruce.ashfield@gmail.com>

do_kernel_configcheck stopped running kconf_check in 2020 (cbc896def4
"kernel-yocto: enhance configuration queue analysis capabilities"),
and kconf_check is being removed from kern-tools, but the comment on
finding the meta directory still says it is needed for kconf_check.

The meta directory is now where the audit results (cfg/mismatch.txt,
cfg/invalid.txt, cfg/redefinition.txt) are written, so say that.

Signed-off-by: Bruce Ashfield <bruce.ashfield@gmail.com>
---
 meta/classes-recipe/kernel-yocto.bbclass | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/meta/classes-recipe/kernel-yocto.bbclass b/meta/classes-recipe/kernel-yocto.bbclass
index 6dc4c281ac..44500a595a 100644
--- a/meta/classes-recipe/kernel-yocto.bbclass
+++ b/meta/classes-recipe/kernel-yocto.bbclass
@@ -596,8 +596,8 @@ python do_kernel_configcheck() {
     s = d.getVar('S')
 
     # if KMETA isn't set globally by a recipe using this routine, use kgit to
-    # locate or create the meta directory. Otherwise, kconf_check is not
-    # passed a valid meta-series for processing
+    # locate or create the meta directory. The audit results are written to
+    # its cfg/ directory.
     kmeta = d.getVar("KMETA")
     if not kmeta or not os.path.exists('{}/{}'.format(s,kmeta)):
         kmeta = kernel_tools_output(['kgit', '--meta'], "configcheck failed", cwd=d.getVar('S')).rstrip()
-- 
2.43.0

