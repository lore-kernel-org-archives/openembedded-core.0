Received: from mail-qv1-f43.google.com (mail-qv1-f43.google.com [209.85.219.43])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.61644.1797893666122378403
 for <openembedded-core@lists.openembedded.org>;
 Mon, 21 Dec 2026 14:54:26 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=QTEcMcq2;
 spf=pass (domain: gmail.com, ip: 209.85.219.43, mailfrom: bruce.ashfield@gmail.com)
Received: by mail-qv1-f43.google.com with SMTP id 6a1803df08f44-9243e459b1aso7786566d6.1
        for <openembedded-core@lists.openembedded.org>; Mon, 21 Dec 2026 14:54:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797893665; x=1798498465; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=3NeTC7GYA0s/k2V2fdzErWdk23hlaxSa+/3h5+3ERU0=;
        b=QTEcMcq2egW2VZymhUuuDfvuPgD1LOJCcuU6ZF/EQrKHKXmoNGCRyAwfFrI8I6OQnE
         Wqv1qdkYY25m5A775aN532l2ldHJfwP4rSE3xkvz9cMgLUrWolKeltLC5ocDF8+3tYya
         L89uT4jGNT4UuXRQwrX6XMJsQESljMD8e8fYakzm76pj2B5TkZXFcC1HTXSmzAk6swNs
         OeckhnAzdeuWaHtjKW4S5iRSVluS99mTJyfL9Jzajjq8ONDkuxJgcV3LFCEs8vrNNCLN
         /xQ5TpearLDpVxV+4CaM7GZH2VnYj5QHANzel2VAPJlnVAeun0KNcoKpvM1WvxMBb0oG
         u3fw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797893665; x=1798498465;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3NeTC7GYA0s/k2V2fdzErWdk23hlaxSa+/3h5+3ERU0=;
        b=feYATOi3+wBF3zDjTlemoO9Pw7lCP8c//t5WFIjvlFl5llc5l50Qk9/MUT9r5zZlQf
         m0wzK840wschwilbsXTdiYoKwt24cDfj3RkSgd7OwFzsteBvyhcUXoNA+qiqe2RCbCjX
         ZjLs5fTK4ATmHVk98mmOrb4UQpoRPn/zmKBEkAt58IzegwJmU4t0tuDSzcNTL4sTe1Bj
         oma329f8G0ZXEaA973jN6m+YCMk6vh27DQzdvVdhybowSVYu0j6zUmkTz2Lej8I3W/4b
         GFaohvQRNg3W/L2m5XkQqpBr3OyrsvvKseQOhBA5yFEzx3xJuTWWx2UbkTAYGlghyEfX
         0+Rg==
X-Gm-Message-State: AB4q+uHVgq45pfZXDuE9I6olvqGMFOTAjdQ+8/elrTU44LFQ93ZJdO53
	34THXYUraWbTrlt+8Whe8J+m6ARR0eapxXWEhCy+QDlulOJhH22kGt5i3c4xk2pN
X-Gm-Gg: AZFdTZenzPHt5P9HlWALUaVgWCotxIhzA9qqYqWrRldLIE6vkje9cEh/H3+fclxmzG8
	yzxPxyQxiFBdNCV8oTQux8ePwGMZAeDxnRTNuqBZpLLr00jmiS0rETjYqVxwxkvqk+C9DrJPiBM
	EVQCSXVy45IXPcZAomccBoZu43g0vI4TVxfZM5QmpJQUOPVq0xeXrp43W8gQsr5kxn3lYJNkHfd
	lCX7SvoKwWpbnyPz4KpQuUB0qJoUSmFStUoUg8ON62mijs4mfZELebQvSXJBpzGHnTISar9qZon
	baQVEZ5dD1z5HyZkSNsSQ45Oim4oAQJxz5UyGJ/Hu8sHdpT4xzJ3h1UUrzZyToJK7LA/7Z2voBz
	N7sCgJShSc+kXcQTkgo0mWgPv86rzdHQCMcAkMVRndwzD8HJXtwUZ0ezwMHZcm2kCjBcFZcTd5z
	x2d08iQuxsTMAnZOUTDm3eFv1hKTm/h6qg9QP/1NQvoZ1po3zwuzrIftr3E4GW0twPU5AyP5afm
	T5m9KC7DWDse44Galu0Yq0gIjmZ8rLSDJ5S8ugbgzI633u3iWut0zrMq060/kfG08c1oEH8FsVM
	o5BKktT0xSCxpOgM2CqUtUb8XV46OyRVbCOA8ML/M/YBlWtetyJ7UI3Dj9m3cjR1l65qFpvvZVJ
	Fukg7W3zTltr+WVGO8HOrsn6ewbxsXue9SpH020ENSdtx1wyS6tF3+nQf4yUSgFn/JBhXsTD2XN
	ryVqtA0tv7wtNEQo5a/qhvDuHlYhwuNnjz27wmRMs+mp1NAiU1arNDXws/BCO/VzUb
X-Received: by 2002:a05:622a:34a:b0:54f:50e7:6d69 with SMTP id d75a77b69052e-5608c7bbf16mr21501801cf.1.1797893664992;
        Mon, 21 Dec 2026 14:54:24 -0800 (PST)
Return-Path: <bruce.ashfield@gmail.com>
Received: from bruce-XPS-8940.localdomain (pool-174-112-34-35.cpe.net.cable.rogers.com. [174.112.34.35])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9247e60325dsm53632896d6.28.2026.12.21.14.54.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 14:54:24 -0800 (PST)
From: bruce.ashfield@gmail.com
To: openembedded-core@lists.openembedded.org
Cc: mengcc@amazon.com,
	raj.khem@gmail.com,
	richard.purdie@linuxfoundation.org
Subject: [RFC PATCH v2 0/2] kernel: define the kernel toolchain assignments once
Date: Mon, 21 Dec 2026 17:54:21 -0500
Message-ID: <20261221225423.3863921-1-bruce.ashfield@gmail.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 21 Dec 2026 22:54:31 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253499
Content-Type: text/plain; charset="utf-8"

From: Bruce Ashfield <bruce.ashfield@gmail.com>

v2 of the RFC from the "[PATCH] kernel: pass the kernel's AR and NM
when building with clang" thread.

We pass CC/LD/AR/OBJCOPY/STRIP to kbuild by hand at every place we
call it: the kernel's EXTRA_OEMAKE, module.bbclass, make-mod-scripts,
kernel-devicetree, merge_config.sh, do_config_analysis,
do_kernel_configcheck and oe.kernel_module. The copies have drifted,
and adding NM for clang LTO meant finding all of them again.

Patch 2 defines KERNEL_TOOLCHAIN_ARGS once in kernel-arch.bbclass
(inherited by the kernel, module-base and make-mod-scripts) and uses it
everywhere, with a kernel_toolchain_env() helper for the python
callers. It includes KERNEL_NM, so a clang kernel uses llvm-ar and
llvm-nm throughout. Adding a tool later is a one-line change.

Patch 1 bumps kern-tools for merge_config.sh passing AR, NM and
OBJCOPY to make (Mengchi's patch, plus OBJCOPY, which X86_X32_ABI
checks). Without it, kbuild's own assignments win and clang LTO is
dropped at configme time.

The rest of the "kernel-yocto: kern-tools error reporting" series has
merged. This applies on top of the one patch from it that didn't,
"[PATCH RESEND] kernel-yocto: report scc and merge_config.sh failures
in do_kernel_configme", since both change the merge_config.sh line.

v2:

 - Pass --synthetic in KERNEL_NM for gcc on powerpc, which
   arch/powerpc/Makefile adds and a command line NM overrides (Khem).

 - Drop the vardeps on do_config_analysis and do_kernel_configcheck.
   oe.kernel_module is in BBIMPORTS, so bitbake already sees it (Khem).

 - Drop kernel-devicetree's leftover CC="${KERNEL_CC} $cc_extra "
   override. Nothing has set $cc_extra since get_cc_option() was
   removed, so the DTB make now just uses the list (Richard).

 - Drop the kernel-devsrc LLVM normalization patch. Making devsrc
   match an on-target LLVM=1 build needs more than that (HOSTCC,
   HOSTCXX, ld.bfd vs ld.lld), and I'll leave it for someone who
   builds with clang.

The do_kernel_configme merge_config.sh line is still long. It has
been over 300 characters for years, this series doesn't make it
longer (it ends up 55 shorter), and I don't want to reformat it in
the same patch that changes it, since that hides the change. It can
be split in a separate cleanup, which I can do after this merges.
I'd like to stay completely focused on technical issues.

kernel_toolchain_env() is still there: the python callers need the
tools as a dict, and deriving it from KERNEL_TOOLCHAIN_ARGS keeps one
list. A similar variable for the HOST* tools makes sense as a
follow-up.

Bruce

Bruce Ashfield (2):
  kern-tools: bump SRCREV for merge_config.sh AR, NM and OBJCOPY
  kernel-arch: define the kernel tool assignments once

 meta/classes-recipe/kernel-arch.bbclass              | 11 +++++++++++
 meta/classes-recipe/kernel-devicetree.bbclass        |  2 +-
 meta/classes-recipe/kernel-yocto.bbclass             | 12 +++---------
 meta/classes-recipe/kernel.bbclass                   |  2 +-
 meta/classes-recipe/module.bbclass                   |  7 ++-----
 meta/lib/oe/kernel_module.py                         | 11 ++++++-----
 .../kern-tools/kern-tools-native_git.bb              |  2 +-
 .../make-mod-scripts/make-mod-scripts_1.0.bb         |  4 +---
 8 files changed, 26 insertions(+), 25 deletions(-)

-- 
2.43.0

