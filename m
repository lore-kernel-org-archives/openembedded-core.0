Received: from pdx-out-007.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-007.esa.us-west-2.outbound.mail-perimeter.amazon.com [52.34.181.151])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.2413.1797558434908738984
 for <openembedded-core@lists.openembedded.org>;
 Thu, 17 Dec 2026 17:47:15 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@amazon.com header.s=amazoncorp2 header.b=sB4doeV2;
 spf=pass (domain: amazon.com, ip: 52.34.181.151, mailfrom: prvs=805a53c3c=mengcc@amazon.com)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1797558434; x=1829094434;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=7YlFGUU16k94eQ+OlblVeFFWT6eLXgbV5jiB2xHdtCI=;
  b=sB4doeV27CJDoF9fSfh6aDUBwDSkkafEfoa57epwcBjdc7U2HpemgRZI
   0D8oVHECplOMZj9bTgsf2VCQiNOeHD+j0Q8WWnRwDj/gXxl8fJ3mpxO10
   bo1tYDL19AD5P3Fp3JCZAaszG37mEPCzP6qBaC/al6yjqWy9gYrofoq7w
   /6nriBzKaRZkDVNpWh8tBwX+M9uppIZ3Y0ApvteqwXxHBauStEBxSxQzP
   qAhrzAt2bavlTm44VX0x32hcH4kNWeotMXlsvYSVJ/Hkwf+pvbxweDa9A
   UfUIZVITygC4VJNiwGdZI1Sx/dVczVi4khvzT+A7RIikuKJOe928LUHFe
   w==;
X-CSE-ConnectionGUID: H1uuKAxBSu+PxqrGikowWQ==
X-CSE-MsgGUID: jlQe+RKVRueME05L0nYwow==
X-IronPort-AV: E=Sophos;i="6.29,107,1794873600"; 
   d="scan'208";a="37327250"
Received: from ip-10-5-9-48.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.9.48])
  by internal-pdx-out-007.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 01:47:14 +0000
Received: from EX19MTAUWB001.ant.amazon.com [205.251.233.104:1273]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.47.108:2525] with esmtp (Farcaster)
 id 21cf5240-2b8d-425d-932d-fe9fdbd777a3; Fri, 18 Dec 2026 01:47:13 +0000 (UTC)
X-Farcaster-Flow-ID: 21cf5240-2b8d-425d-932d-fe9fdbd777a3
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWB001.ant.amazon.com (10.250.64.248) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Fri, 18 Dec 2026 01:47:13 +0000
Received: from u3e8e27f4765f5f.ant.amazon.com (10.187.170.42) by
 EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Fri, 18 Dec 2026 01:47:13 +0000
From: Mengchi Cheng <mengcc@amazon.com>
To: <bruce.ashfield@gmail.com>
CC: <olofj@amazon.com>, <openembedded-core@lists.openembedded.org>,
	<raj.khem@gmail.com>
Subject: Re: [PATCH] kernel: pass the kernel's AR and NM when building with clang
Date: Thu, 17 Dec 2026 17:46:40 -0800
Message-ID: <20261218014640.2909776-1-mengcc@amazon.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <6b242c85.bfbe2361.387c4a.9d33@mx.google.com>
References: <6b242c85.bfbe2361.387c4a.9d33@mx.google.com>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Return-Path: mengcc@amazon.com
X-Originating-IP: [10.187.170.42]
X-ClientProxiedBy: EX19D031UWC002.ant.amazon.com (10.13.139.212) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 18 Dec 2026 01:47:16 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253245
Content-Type: text/plain; charset="utf-8"

On Thu, 2026-12-17 18:40:05 +0000, Bruce Ashfield wrote:
> If you'd like, I can send it as a PoC/RFC, and your clang/LTO change
> becomes either nothing more than that, or a small follow-on for
> anything I've missed.

Thanks Bruce. Please go ahead with the RFC and I'll drop my v2.

> The merge_config.sh part still needs the kern-tools change and the
> SRCREV bump, as you said, and I'll send the bump.

Two more findings:
- merge_config.sh also drops OBJCOPY. Kconfig only checks it for
  X86_X32_ABI (non-LLVM objcopy required), so it only matters for x86
  clang builds. I can update the kern-tools change to include it.
- kernel-devsrc's auto.conf.cmd normalisation only matches GNU tool
  names, so llvm-ar/llvm-nm stay as-is (already the case for
  ld.lld/llvm-objcopy).

Best,
Mengchi
