Received: from mail-qv1-f52.google.com (mail-qv1-f52.google.com [209.85.219.52])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.8864.1797647169937268778
 for <openembedded-core@lists.openembedded.org>;
 Fri, 18 Dec 2026 18:26:10 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=C6qTL6Qq;
 spf=pass (domain: gmail.com, ip: 209.85.219.52, mailfrom: bruce.ashfield@gmail.com)
Received: by mail-qv1-f52.google.com with SMTP id 6a1803df08f44-9243e459b1aso16791326d6.1
        for <openembedded-core@lists.openembedded.org>; Fri, 18 Dec 2026 18:26:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797647169; x=1798251969; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=qMgXm7r0uOA02oG7P6oaLwPa2gR/oiVMSCEJifWUfhk=;
        b=C6qTL6QqV3sY506JrI6sFeLHwbUDwnzxOA+lpo+hdYYRK2eZ/Xsm4j3N1z/d/zPTDg
         2N8vTymeiVIE9+NdnesdnRuNFmXSNl5cnIR1wabUZO37P5RfTgQRdl1nTYq9R/0+Trjs
         pSM6FErMl0voVhK0EOs7U6cHeS2uHXpDLzqicVIlq7KhViEphp/JF4+CBusD7jsnOvnn
         LbaWJeE93JElWarl6VfwK2eL1OXst0PeBdVxXwBz4KO6WlJGTEMuXSqKiLUA17DqxnpW
         31LyO0raANXaC2bymoCyslX8AXYdgxtJb6JuT7d7KeY7/6u9XbZWprH2UtSk+kVH3Hex
         wpRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797647169; x=1798251969;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qMgXm7r0uOA02oG7P6oaLwPa2gR/oiVMSCEJifWUfhk=;
        b=v3RJ+3vKpJ/SNdpPrs0Wg7D6xWxbqtaDfxoykkLU1J8yIaAsRsutS65l5nkPrjXzdz
         oqd0Bunnv9GobW4eMmG8ogBdIsVf2kti6Wfbh3BnyvwCA8N9pallcJCw6E4d3xzgWoIV
         tYQaYRwe/EKmlU6GIEkZb93CeR2BG/VlEfha/VNBK0tSg5lxtZfDyksAZSnmghuU0KpF
         FX8KdXYwFCrgcfqv1QOW/5pRx62Y2nrABGI3xN3oV80ld6cle+WYbKEZAuPNPtZOTDwq
         VNFCtQIrv7+3ErRAixd2VURpPfCA67FHGK3hOMVypAT1UCBWKSeMY0NY+lCd5qu5d0S5
         aztA==
X-Gm-Message-State: AB4q+uF75YNXkUCAGJT5h6KmMMoVI+kNlNMsKpNDKTgSe0oYuXRiE+tc
	gMzGWVy5E0wQrnUZqkKY4qBAvdCMqaIr8iSauCv5Se9ugImAQqwrVb0etR8ASWTC
X-Gm-Gg: AZFdTZeklSGN3E4BX8qdXi9DsrsaHipaOjaI4dZ0EmC86bJC6s4B4u2a252w3Txd9Nn
	aP6ORqe0rmS8Im2YqJ8HYYW3XjVtU65Ca1MLHfINmbe4dB4d9OEqX1zNo9iT2OMOyTaM9qn07x9
	oKosGPM6bh+duMJEDx5vN3c52y+s5hOl8vnADT8ilL2HxyAudIzZe57kfrz+SgGpbAZSgy0gGt7
	zd0ZFps6q6qXEMn05ZljLSF03wOQkpG9QckAG5ZrZaG0CaOPPEOGsHWIgMOY9lK0Q8NG3QkLpf3
	Soi9mUnIedlOqut/aI2A+nl3kDZNcpmDNq/pA7attIPBw6gO9BDVDcaNn3/yxdmPAoJ7eWQwsOX
	mDiPBfdGbRFLuh9eJRuqlJ/VOGXiGkCRzOPapCO2tQLyPilz3pGKXP865+yC+bxjhqGdNf45ux3
	A4JaSyGtrlscCVZpZNiC2W4IyDcSRf+JlrFhz+2jzyWTskS60f5Nuq81uTPfhcH3RwQfHrHuLpx
	anOMb9kD/bt74JYF1r+uAl/IeWEp6CIsl4HUFzOnZVLTvUzDp6jgDF5F80Ni7HxlWFeJZSKJMeQ
	EfsRjRnL9tPQqXi8iGZ4tqgQcTBhp3bAuFT4tcs2kX3HAX9kByiJ/GVebaP8wrgGiXF8QNpOknq
	5+tAEYSGXJYMz/uDaIUlhP2OiqhDBV8GkH59Y5dteHIpkT+cT4V5L65qS0UBmJhc3HeVY7Y6LX0
	hgnliSho0ye6BLiMFbGU0jgNMN7msS4jWFeivAiWlX8gleKroHiVTt8swHI8SOKbQe
X-Received: by 2002:a05:622a:120a:b0:55d:360c:a4ba with SMTP id d75a77b69052e-5606a4bf46amr8273641cf.2.1797647168670;
        Fri, 18 Dec 2026 18:26:08 -0800 (PST)
Return-Path: <bruce.ashfield@gmail.com>
Received: from bruce-XPS-8940.localdomain (pool-174-112-34-35.cpe.net.cable.rogers.com. [174.112.34.35])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5606a653c03sm3988571cf.12.2026.12.18.18.26.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 18:26:08 -0800 (PST)
From: bruce.ashfield@gmail.com
To: openembedded-core@lists.openembedded.org
Cc: mengcc@amazon.com,
	raj.khem@gmail.com
Subject: [RFC PATCH 0/3] kernel: define the kernel toolchain assignments once
Date: Fri, 18 Dec 2026 21:26:04 -0500
Message-ID: <20261219022607.3045537-1-bruce.ashfield@gmail.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sat, 19 Dec 2026 02:26:16 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253347
Content-Type: text/plain; charset="utf-8"

From: Bruce Ashfield <bruce.ashfield@gmail.com>

This is the RFC I promised in the "[PATCH] kernel: pass the kernel's
AR and NM when building with clang" thread.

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

Patch 3 normalizes the LLVM tools that kernel-devsrc records in
auto.conf.cmd, so on-target 'make LLVM=1' doesn't re-run syncconfig.

Passing the tools explicitly changes the signatures of every kernel
and module task. With gcc, the tools are the same ones kbuild picks
itself.

This applies on top of the "kernel-yocto: kern-tools error reporting"
series. So the kern-tools part of it can't merge before it.

If anyone knows of a callsite that needs these, but doesn't inherit
kernel-arch, let me know. Or if there's a value I've gotten
wrong, or a callsite doesn't need the consistent set of options
(I'd definitely like to discuss that further if there is one!) ..


Bruce

Bruce Ashfield (3):
  kern-tools: bump SRCREV for merge_config.sh AR, NM and OBJCOPY
  kernel-arch: define the kernel tool assignments once
  kernel-devsrc: normalize the LLVM tools in auto.conf.cmd

 meta/classes-recipe/kernel-arch.bbclass         |  9 +++++++++
 meta/classes-recipe/kernel-devicetree.bbclass   |  2 +-
 meta/classes-recipe/kernel-yocto.bbclass        | 17 ++++++++---------
 meta/classes-recipe/kernel.bbclass              |  2 +-
 meta/classes-recipe/module.bbclass              |  7 ++-----
 meta/lib/oe/kernel_module.py                    | 11 ++++++-----
 .../kern-tools/kern-tools-native_git.bb         |  2 +-
 meta/recipes-kernel/linux/kernel-devsrc.bb      |  6 ++++++
 .../make-mod-scripts/make-mod-scripts_1.0.bb    |  4 +---
 9 files changed, 35 insertions(+), 25 deletions(-)

-- 
2.43.0

