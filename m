Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.5304.1796803175401107184
 for <openembedded-core@lists.openembedded.org>;
 Tue, 08 Dec 2026 23:59:35 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=GEKE4/4o;
 spf=pass (domain: smile.fr, ip: 209.85.221.45, mailfrom: yoann.congal@smile.fr)
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4a32576da88so233659f8f.3
        for <openembedded-core@lists.openembedded.org>; Tue, 08 Dec 2026 23:59:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1796803174; x=1797407974; darn=lists.openembedded.org;
        h=in-reply-to:references:subject:to:from:message-id:date:content-type
         :content-transfer-encoding:mime-version:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1k+V+n8oSq/8Ted+uIm5Z9qJMtGaq6vrRqXTJdvBuFY=;
        b=GEKE4/4o0K43Xlz/Df0gcfTVVx19PGzub4FTrL4zxCX4xchS1pFcApEPHlzwuWJQNe
         C5RDDs7zIBUe55mkMzC2duLN0XuE4BmgzijEy8p+4qzgffyCQ2kJsPDzNSEGVdhxYcCM
         4zQDExL2/VU0j1eQsvk5hoRvPx36h+crvyKRCNXE6MuOowe9ZFBEA99kELeymFDj6+UR
         ixZQvvwndn77dk7sco+mMk/KZuFp8hT+UsCfpc0t2UmTv6qS8iM5Eg7l9UUbqUUG5mCL
         T6VByAsxvSsjoe6X3KNIUh7sHJ9GRidFwX6H4q8HMrDd5xY8gAauD1lpRloR041JNdsJ
         QQIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796803174; x=1797407974;
        h=in-reply-to:references:subject:to:from:message-id:date:content-type
         :content-transfer-encoding:mime-version:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=1k+V+n8oSq/8Ted+uIm5Z9qJMtGaq6vrRqXTJdvBuFY=;
        b=Lfs+S4dJVPnFqO8KIVVJARHfgxH8LCptyOWgSpQidLUIrZirpwG999ygz0KSZT1Ykn
         hgFePEcmQk4nmaMdRUnmSeuZHlitu19LBZ9tIXfradNvaLsCmk5S/RFOK8RvNHpGgXkl
         25CM72cJuF30vHVxWCXqqUs2oAzBoK0O4V9ASVK/0hMG3bOQHntQvBO1hwok85QLSxuC
         wLIpi9mrJitMJlEL7HGcBPOnudBCY4AGC3IgNrivbjVr/P2e5HhHj3Y/4VTkgvaS1Xa5
         EKrdXTMNWbKLENRzGbeN7QnS37nT5YE7G8aTfw9CKV1DFYNQmwD21EBWY/ADKG369bSP
         Nimg==
X-Forwarded-Encrypted: i=1; AL+hErGTnmriDwIffY765I46gHfbFjZZS23g5wofCNPHVJrW0Oo9gp3YfUMc6wDNx06sQmOY13pWCCdfCp7OL27M8zWinQ==@lists.openembedded.org
X-Gm-Message-State: AB4q+uHRHlpme+EorfFQ7Zbs96SPeeI70Iv1g+2gtMmw7/+qx/xV1kd9
	1UtE+TYfdmRIBJ6r00rHvXw69vZnwHqobodGHmESrMqskep9y/m/OyBHHkrdL6ZhQrw=
X-Gm-Gg: AZFdTZfpnMRZGd1DslbspmD0w9WY8spsigNVHt9VPCkAojrtDFdyBJ2E7R7aZnCctxb
	u+ual2ovNAaTdS9G8qkUmhykQdUpsC6wuzGO8ngFlOiN2s/rXRKGOt3QDxd/Q1bTPPGHLsgj5Mw
	m9QBWZJKX89KkEoG9DBEWRIYpL0k6XBosJzQUtlm4f2926vusjWV2GtY9sB7HOgF0xHKF5bYgGB
	8ssRXcDIO4BWGZsi3yPKusKLNwijlLkL6NZwQgT9qiqv3eciPB5NTzaJAU6B+XQ5ouwF8/fc/Xt
	UWoiDiuPED0cRYFKjlcrhIps0tp7MNw9WWsmdaE/CelwmMg46PuN8YYMdNKbUvxUNWeW7FvOzEL
	nKnFNSTdmvhx667ay6n1Jwp9LVsnovHw1Wx3vf9VjpqhsAuJRcfA9TzHnrmh7CfYz6IwsIkC9CC
	aN8zckq9X0mP/KQHQTBTzRxiFL6DG7zhYTi22aJRN4L1AaB3kImfYI4pW2nbd0wDPECMc6TCSWJ
	K1wwJCuKRbnFYzi8m3YGetwp16teQrbNoA/dCY0HbqIU2UDe0NNlZpA1KsOTXQYZjaDWGb72jYS
	FmW3nKvPthzfjsnjY4iqBz8YEMtSjF1Ymirhf+9DzAzQK8G/NLoZbm2ElQbj6dZOrwLoj7KO+Zd
	NNkZClh8KsDPUqO8=
X-Received: by 2002:a05:6000:2b89:b0:490:2033:1477 with SMTP id ffacd0b85a97d-4e049d9f346mr2239161f8f.56.1796803173608;
        Tue, 08 Dec 2026 23:59:33 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from localhost (static-css-ccs-204145.business.bouyguestelecom.com. [176.157.204.145])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e023ca6c2bsm4600906f8f.5.2026.12.08.23.59.33
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 23:59:33 -0800 (PST)
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Wed, 09 Dec 2026 08:59:32 +0100
Message-Id: <DNG1KE2W4RB9.3FBWHJJXEZ38Y@smile.fr>
From: "Yoann Congal" <yoann.congal@smile.fr>
To: <dkelaiya@cisco.com>, <openembedded-core@lists.openembedded.org>
Subject: Re: [OE-core][blacksail][PATCH] rsync: fix CVE-2026-119741
X-Mailer: aerc 0.20.0
References: <20261206181925.3321541-1-dkelaiya@cisco.com>
In-Reply-To: <20261206181925.3321541-1-dkelaiya@cisco.com>
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 07:59:41 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252343

On Sun Dec 6, 2026 at 7:19 PM CET, Darsh Kelaiya -X (dkelaiya - E INFOCHIPS=
 PRIVATE LIMITED at Cisco) via openembedded-core wrote:
> From: Darsh Kelaiya <dkelaiya@cisco.com>
>
> Backport the upstream hash_search() collision-work fix [1] to rsync
> 3.5.1. A malicious receiver can exhaust sender CPU by supplying weak
> checksum collisions with non-matching strong checksums [2].
>
> Bound consecutive failed rolling-offset checks and remove redundant
> entries from collision chains while preserving --inplace protections.
> Include both upstream regression tests and their locale correction
> [3] so period-separated statistics are parsed correctly. Limit the
> follow-up to those two tests.
>
> [1] https://github.com/RsyncProject/rsync/commit/a7404a9a633cff28ee1602f3=
28b9c3fa69cdbd04
> [2] https://nvd.nist.gov/vuln/detail/CVE-2026-119741
> [3] https://github.com/RsyncProject/rsync/commit/8718cd28c542985129aa6f53=
75d970f3b9c86bb1
>
> Signed-off-by: Darsh Kelaiya <dkelaiya@cisco.com>
> ---
>  .../rsync/files/CVE-2026-119741_p1.patch           | 659 +++++++++++++++=
++++++
>  .../rsync/files/CVE-2026-119741_p2.patch           |  72 +++
>  meta/recipes-devtools/rsync/rsync_3.5.1.bb         |   2 +
>  3 files changed, 733 insertions(+)
>  create mode 100644 meta/recipes-devtools/rsync/files/CVE-2026-119741_p1.=
patch
>  create mode 100644 meta/recipes-devtools/rsync/files/CVE-2026-119741_p2.=
patch
>
> diff --git a/meta/recipes-devtools/rsync/files/CVE-2026-119741_p1.patch b=
/meta/recipes-devtools/rsync/files/CVE-2026-119741_p1.patch
> new file mode 100644
> index 0000000000..81f19a8d6a
> --- /dev/null
> +++ b/meta/recipes-devtools/rsync/files/CVE-2026-119741_p1.patch
> @@ -0,0 +1,659 @@
> +From a7404a9a633cff28ee1602f328b9c3fa69cdbd04 Mon Sep 17 00:00:00 2001
> +From: Omar Elsayed <omarelsayed161@gmail.com>
> +Date: Tue, 20 Oct 2026 10:28:03 +0300
> +Subject: [PATCH] match: bound hash_search collision work (#1132)
> +
> +* Fix hash_search() duplicate-chain regression (#1115) and collision flo=
od
> +
> +When a hash chain contains > MAX_CHAIN_LEN identical colliding blocks
> +(such as 0x00 sparse regions colliding with 0xFF blocks at 64K/128K
> +block sizes), walking every duplicate entry exhausts MAX_CHAIN_LEN befor=
e
> +reaching valid matching blocks further down the chain (#1115).
> +
> +Track the strong checksum of the last failed chain entry (last_false_sum=
2)
> +and unlink subsequent duplicate entries sharing the same strong checksum
> +(unless protected by SUMFLG_SAME_OFFSET in --inplace mode) so duplicates
> +are neither re-walked nor counted repeatedly against MAX_CHAIN_LEN.
> +
> +Additionally, if 4 consecutive 1-byte rolling offsets experience a
> +weak-checksum collision where the entire chain fails to match, advance
> +offset by a full block rather than computing a full strong checksum on
> +every single byte.
> +
> +* Split hash_search() collision tests and add boundary/--inplace coverag=
e
> +
> +Split testsuite/collision_test.py into two dedicated regression suites:
> +
> +1. testsuite/hashsearch-dup-chain_test.py:
> +  - Verifies forward chains (> MAX_CHAIN_LEN duplicates),
> +     multi-group interleaved duplicate chains, and --inplace
> +     SUMFLG_SAME_OFFSET preservation when mutating the chain after a
> +     subsequent duplicate is overwritten on disk.
> +
> +2. testsuite/hashsearch-collision-skip_test.py:
> +- Asserts explicit O(N/B) hash_hits CPU bounds and exact literal/matched
> +     bandwidth bounds across skip boundaries (3, BLOCK, BLOCK+3, BLOCK+4=
,
> +     2*BLOCK+3, 2*BLOCK+6, and 10*BLOCK+137) in both standard and
> +     --inplace modes, and documents the bunched-perturbation hazard case=
.
> +
> +* Unlink redundant SUMFLG_SAME_OFFSET duplicates in hash_search()
> +
> +In --inplace mode, when > MAX_CHAIN_LEN identical basis blocks match
> +at their aligned offsets (such as 0x00 sparse runs), every matching
> +entry acquires SUMFLG_SAME_OFFSET. Skipping deduplication for all
> +SUMFLG_SAME_OFFSET entries left all pinned duplicates in the chain,
> +exhausting MAX_CHAIN_LEN, inflating false_alarms, and hiding valid
> +basis blocks behind them.
> +
> +Track the flags of the entry that set last_false_sum2 (last_false_flags)=
.
> +Once a SUMFLG_SAME_OFFSET entry has been retained as last_false_sum2,
> +unlink subsequent duplicate entries carrying SUMFLG_SAME_OFFSET as well,
> +while still preventing unpinned entries from unlinking a pinned entry.
> +
> +Add Case 4 to testsuite/hashsearch-dup-chain_test.py to verify that
> +> MAX_CHAIN_LEN pinned duplicate blocks are unlinked and trailing valid
> +blocks behind them are matched with 0 extra literal bytes.
> +
> +CVE: CVE-2026-119741
> +Upstream-Status: Backport [https://github.com/RsyncProject/rsync/commit/=
a7404a9a633cff28ee1602f328b9c3fa69cdbd04]
> +
> +Signed-off-by: Darsh Kelaiya <dkelaiya@cisco.com>
> +---
> + match.c                                     |  54 ++++-
> + testsuite/hashsearch-collision-skip_test.py | 234 ++++++++++++++++++++
> + testsuite/hashsearch-dup-chain_test.py      | 225 +++++++++++++++++++
> + 3 files changed, 504 insertions(+), 9 deletions(-)
> + create mode 100644 testsuite/hashsearch-collision-skip_test.py
> + create mode 100644 testsuite/hashsearch-dup-chain_test.py
> +
> +diff --git a/match.c b/match.c

Hello,

The 50 lines hunks on match.c is the gist of the fix. The remainder of your=
 patch
(~500 lines of p1 and whole p2) are only testsuite patches, but the
current recipe does not inherit ptest:
* Did you test those? Outside of the expected ptest/oe-selftest, the
  test tricks should be explained IMHO.
* How would you feel about downsizing the patch to only the fix parts
  (excluding tests)?

Regards,
--=20
Yoann Congal
Smile ECS
