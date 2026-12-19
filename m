Received: from mail-qv1-f43.google.com (mail-qv1-f43.google.com [209.85.219.43])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.8823.1797647090739747680
 for <openembedded-core@lists.openembedded.org>;
 Fri, 18 Dec 2026 18:24:50 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=XOwVNyzM;
 spf=pass (domain: gmail.com, ip: 209.85.219.43, mailfrom: bruce.ashfield@gmail.com)
Received: by mail-qv1-f43.google.com with SMTP id 6a1803df08f44-92134c4592dso24973066d6.0
        for <openembedded-core@lists.openembedded.org>; Fri, 18 Dec 2026 18:24:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797647090; x=1798251890; darn=lists.openembedded.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=q0szlDaRBCl6tizJxp9oL3eTApaU1zv2LzsHiGsSQcE=;
        b=XOwVNyzM/i6fR4ouV07IjS9IgC/Qpe69LjoEjWmdvbZzl258rLgJKdgfF41KvBoUlY
         I2cgpHo5LE1UWKAtJvgskWhrWV3NpG8y/QbicsQikH7RQF4qxkIIUYzAVudgcYW9qifh
         PDpy+XRQK/6dtoFj3Er61uosdGu0hen+nYuhjZMdDHxaEnrRxHWSX/L/NVtwCXABZwjq
         BGP3GSH24o8iZ4UybipoA+Ve/lDBdejIa8J4pDkqvCE4spTW2i6ArFOVqJMa5l4bUBZb
         sAXg7AEfCiWcMhTpeJLwZSDfYmk3mBpi7KjFbHGQI2f7dnTgz3sAybzR6Lup47Gm+wu+
         R4yA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797647090; x=1798251890;
        h=content-transfer-encoding:mime-version:message-id:date:subject:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=q0szlDaRBCl6tizJxp9oL3eTApaU1zv2LzsHiGsSQcE=;
        b=CTbPeUts8405kFgYh2Fqa/KH0WUW1lZeQb5d/NVGXDUs5bt9sXOWFignDBTmr3GNnK
         mkcjwCtbPabqD9aCcIU8KW2vG5olA7LdJr3v6yRtCUNW4BGWxuzlqe/hvFLxBK1Cb8GV
         mW88Ys2bpwABzvutueCi+fKeczza+dxn6/m4hUmu8d4Hdt1xeaj4eoZyAJ06/o2Bj2pB
         2D2+kK1f3S+ebttbhKDMKxABStVhJhzUokxBCtTR7PHOBEHAWcrS5pNJ12TnsBlb/z9V
         8s6O2iNc4oW737lmN+JpoIINrXqVc6yKPpRQlNS8KbhEnKJlrnN+/OBCCjMeYoL4d3C+
         2Otw==
X-Gm-Message-State: AB4q+uGWZLIpQagotZ+x3iTlZC5gSKvCBSI2gSN7/SyClndb5M+r1UcB
	8UE6lkJ1EZ/hMynl6QzYzyBb2fphRP+U8GUbjh0t2P95Jhdbwl87hrv+8id+ijw7
X-Gm-Gg: AZFdTZdZfrPg+G+6dVRRXsSo/9j8VACXEH2S0WpgtsweU7BkikB8hDq1SCLLulEO7xr
	nHJWGd+7svx+sCHgvb/6W1pvS1Mx+zo084hgl4fH1Tu+umrYKSZKWv/ProkrMDeX/EaBLiqyqW0
	oQLCF5CvRq3UGW8WaBBZ4kDkCuBvOtNIx7eHXwkO9gjModpHjHPpMmWE6k40I3GvHOnQWTa1+MY
	nJPzfhRl3mS0wf8Xne2sfW7bqWx7GHd8UZKpH3hu3y0j3pLoYdzO4mM19coWAreJyckYO29EWir
	0ekF/VnRxNc45XO2RxkRy6St1tE8rr6s7+7JUGmE+fxi3E1JJ7oo+KpJyU0gdWM/JuHK2ZywV0Q
	xlEa3KoBb6V6Yy0/w1yru09hIOqPhyrdT4zok0Id3dV0BZ+ywsRPcW60G8A1WUqypooHSdVxH3A
	J77/dQ7inBF+8VjPu84r2R/k/GDcB6BNWmpT2mQvxA1lZm7EA2QVc9QVVSR7VQuBuqN5WVkuoBa
	HWPaqHzLzrGgiIFTrTrbCSEfCRCyUsnjV8dXs2MKA0ShbbsR6L1xPQWGerqgNzcIJUb+66GXhS3
	mIgQe0tEMMsgiqXRa+0Olo1hOyxspzdlnK9xoGGMGH8Ei65qZhTyNZOk0Tsr8J8fXnn2EqNKtN5
	NfGOx/czMiY6brNIxPQ9ZwM0FdYAPAdUuAVwt1xsg7YRceKWplp7Ju/DMOgIOkDGmYP9QiWV9eG
	Tu24dEA9ZlDcKj04dYR48f5Jj1/8HuC3mpb1v0ZK/hlZYItaNAlliSVuTtO+R9UnrgTA==
X-Received: by 2002:a05:6214:8627:b0:921:7f60:d54f with SMTP id 6a1803df08f44-9246eb9f4a6mr8297636d6.25.1797647089489;
        Fri, 18 Dec 2026 18:24:49 -0800 (PST)
Return-Path: <bruce.ashfield@gmail.com>
Received: from bruce-XPS-8940.localdomain (pool-174-112-34-35.cpe.net.cable.rogers.com. [174.112.34.35])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246ef15f56sm2752126d6.10.2026.12.18.18.24.49
        for <openembedded-core@lists.openembedded.org>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 18:24:49 -0800 (PST)
From: bruce.ashfield@gmail.com
To: openembedded-core@lists.openembedded.org
Subject: [PATCH 0/4] kernel-yocto: kern-tools error reporting
Date: Fri, 18 Dec 2026 21:24:41 -0500
Message-ID: <20261219022445.3045345-1-bruce.ashfield@gmail.com>
X-Mailer: git-send-email 2.43.0
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sat, 19 Dec 2026 02:24:56 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253338
Content-Type: text/plain; charset="utf-8"

From: Bruce Ashfield <bruce.ashfield@gmail.com>

This series picks up the kern-tools error reporting rework, and
updates kernel-yocto.bbclass to match it.

The kern-tools bump moves the tools' errors and run-time messages to
stderr, leaving stdout for the results the class captures, and makes
failures exit non-zero where several used to exit 0. symbol_why.py
now reports errors as a single [ERROR] rather than a traceback, and
kconf_check (unused since 2020) is removed.

On the class side:

 - do_kernel_configme's scc and merge_config.sh error checks were never
   reached, since errexit ends the task first. They are now tested
   directly, so the real error messages (and the merge_config.sh log)
   are shown again.

 - Since we capture stderr from check_output(), the tools' warnings were
   dropped when they succeeded. They are now logged with bb.note().

 - A stale comment about kconf_check is updated.

Bruce

Bruce Ashfield (4):
  kern-tools: bump SRCREV for error reporting and symbol_why fixes
  kernel-yocto: report scc and merge_config.sh failures in
    do_kernel_configme
  kernel-yocto: log kern-tools stderr when the tools succeed
  kernel-yocto: drop a stale kconf_check reference

 meta/classes-recipe/kernel-yocto.bbclass      | 62 ++++++++-----------
 .../kern-tools/kern-tools-native_git.bb       |  2 +-
 2 files changed, 28 insertions(+), 36 deletions(-)

-- 
2.43.0

