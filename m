Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.17550.1796896625254455724
 for <openembedded-core@lists.openembedded.org>;
 Thu, 10 Dec 2026 01:57:05 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=MF6Xkhvm;
 spf=pass (domain: smile.fr, ip: 209.85.221.41, mailfrom: yoann.congal@smile.fr)
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4a5024b3c28so445091f8f.0
        for <openembedded-core@lists.openembedded.org>; Thu, 10 Dec 2026 01:57:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1796896623; x=1797501423; darn=lists.openembedded.org;
        h=in-reply-to:references:to:from:subject:message-id:date:content-type
         :content-transfer-encoding:mime-version:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=W4I2TMSPWYU369UWAypWNy5RwZ9nr0oequ5J+4tt3wM=;
        b=MF6Xkhvma9szxrBPqb3MhuaTt9qqnw7KmxomVS3dszlJMcnHySmSUHYF+H9MfvdGWC
         QOAf/HwngQX73g+/V2tYM0ZYtGbsbfH/e7HZYB/Foox9Xnt1H12cXULSzKlQo57vuJoj
         qjRSQOFkEwoqQDkQcvESE66CrflgGnBrvD3o425VhnANL0vp+N58ghm52BfpYAP47BM/
         DLPEc7GO/E77h0cv9A/4l3966MrRijtOGgnHysowqWb8R1icv75y7G+XIvmRj6+MetTf
         DANa3rAKpp2FJ6keBfMBCj/i6tMVlnf3kx5t8wmmjVRTeswngtM8Tcz3ORJhf1vBOXHR
         53GA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796896623; x=1797501423;
        h=in-reply-to:references:to:from:subject:message-id:date:content-type
         :content-transfer-encoding:mime-version:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=W4I2TMSPWYU369UWAypWNy5RwZ9nr0oequ5J+4tt3wM=;
        b=scidFEafd1MncrtXCiGKwo5HJ6bivEeZM8aPUnUbXT8qUSyTPygg6MuHiILMY46ACc
         4vXKNA2cJhHp7ES8emv+UgZqBiz9bYekVrVHLfFMy9DmXU1QAxgOySJqp2fj7eUDKtow
         hbtu7UqO9RDEtawySepWfh+L56G+EYM85yRH1B+CtywTDUs2L0youGvfAnoqEPlaGC3T
         LWPRnB5A63PmzVX4cdljpvD+H/WT3wo0OmQFh2qx1LslsdU79RQP97I3ks7Cy7lXFxot
         xfI8AWr8yfIzMq/jVtNYfys6P6qn6q+CbD9qkXl+b8DOkcPaGZcP3xQTOamdkbo+OefD
         Oswg==
X-Forwarded-Encrypted: i=1; AL+hErHTBBiN3qd8fWhaon3m3Y2F2GRiJ8Dyjh7IEkLjeXcauHMDDgK0QpXFJW9zdhjl5isSX+03lB6ANul6n4OAzh2tVQ==@lists.openembedded.org
X-Gm-Message-State: AB4q+uEN2XDjeC+dlta4u1A+RmA+2BUGjTEOFXjZcxRNatRk3cfSn76L
	adFzvU0HnJOTeZQ1R1sqi5efH6XdUnHSRzptkCfnAErSyGea3ZinJJaDOlzv8kHqGpY=
X-Gm-Gg: AZFdTZeizFPcgd3OG6sG1RLa/W2f/nW4o2grseFZrlcu0EmepB0XATwMH63dsgm/hpn
	W2aay6i7sp2vkMlhCpesXQJ28AFV1snrzTGRSZmv0qnvtaqBiz7nONMAS1B7DiIWCqwu5pt5eJK
	0p+KP0yuf+p+mt9OCQDkqG23ezRYd7Stv8GXbha4AK8xVRAjEgjQaRMQj+JTAgimPw18WEES7yg
	WOVpLi80Q9PDPPYS5a9aZwqSl0BFZHEUaaviR4vtoGpPdgH9Zkm5OrA+Sckeopil0/gX1z7tq0z
	X9iIxPch6tEo/B9uGda50s+lO74OfKZhZYvu+9H9MyxYnGrSFycFaECsjqmaJfZT4uQlRC29uWo
	Jh2MMmbe7njN8rPOyQ/dXNuB9KAmKtuglT5Jdczx/AuhHcaxfHEdWfk76rDAfQY3Xv56iWQG3Jq
	0hgDjr/nK77d/4/tX9/4w2tAq80217RR5c62ZijZCCh4P5cIqjQNMKulF2teajX5fK23Mf09teU
	KDj1C+92YSb4y+wKaXZV4SQN/9kassj3nHOiLWwwB/gwbYWzOg7cncPJ0oALElIIaL38IMMI4+j
	/UsQZtwdcmhTZgV/q9BaFXJZHR5SXrWwcdB47Aeg3Y/Y2aFxibX3eOn66UpfT5ohdyAQVH2dxbu
	FEjwD/foQWSiVZ9gw
X-Received: by 2002:a5d:594a:0:b0:4cd:bb56:3cad with SMTP id ffacd0b85a97d-4e1b9abfd66mr2234488f8f.11.1796896623314;
        Thu, 10 Dec 2026 01:57:03 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from localhost (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02885b26bsm11644532f8f.28.2026.12.10.01.57.02
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 01:57:02 -0800 (PST)
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Thu, 10 Dec 2026 10:57:02 +0100
Message-Id: <DNGYOWHDHEBJ.296ZTKEBHZPM@smile.fr>
Subject: Re: [OE-core] [blacksail][PATCH] rsync: fix CVE-2026-119741
From: "Yoann Congal" <yoann.congal@smile.fr>
To: <dkelaiya@cisco.com>, <openembedded-core@lists.openembedded.org>
X-Mailer: aerc 0.20.0
References: <20261206181925.3321541-1-dkelaiya@cisco.com>
 <DNG1KE2W4RB9.3FBWHJJXEZ38Y@smile.fr>
 <218985.1796893097095847899@lists.openembedded.org>
In-Reply-To: <218985.1796893097095847899@lists.openembedded.org>
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 10 Dec 2026 09:57:10 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252496

On Thu Dec 10, 2026 at 9:58 AM CET, Darsh Kelaiya -X (dkelaiya - E INFOCHIP=
S PRIVATE LIMITED at Cisco) via openembedded-core wrote:
> Hi Yoann,
>
> The rsync recipe does not enable ptest. These are upstream source-tree
> regression tests, so the successful BitBake build did not run them. I
> built the patched 3.5.1 source natively and ran:
>
> python3.11 runtests.py hashsearch-dup-chain hashsearch-collision-skip
>
> Both tests passed.
>
> The tests deliberately create blocks with matching weak checksums but
> different strong checksums. They check that long duplicate chains and
> --inplace entries still find valid matches, and that collision runs do
> not cause excessive hash-search work or skip valid blocks. The second
> patch only adjusts the tests to parse locale-formatted statistics.
>
> I prefer to retain the tests with the fix. They are part of the
> upstream regression coverage.

Ok, but as I said: Outside of the expected ptest/oe-selftest, the
test "tricks" like this one should be explained: please send a new
version with how to run those tests in the commit message.

Thanks!

> Regards,
> Darsh
>
> On Wed, Dec 9, 2026 at 01:29 PM, Yoann Congal wrote:
>
>>=20
>> On Sun Dec 6, 2026 at 7:19 PM CET, Darsh Kelaiya -X (dkelaiya - E
>> INFOCHIPS PRIVATE LIMITED at Cisco) via openembedded-core wrote:
>>=20
>>> From: Darsh Kelaiya <dkelaiya@cisco.com>
>>>=20
>>> Backport the upstream hash_search() collision-work fix [1] to rsync
>>> 3.5.1. A malicious receiver can exhaust sender CPU by supplying weak
>>> checksum collisions with non-matching strong checksums [2].
>>>=20
>>> Bound consecutive failed rolling-offset checks and remove redundant
>>> entries from collision chains while preserving --inplace protections.
>>> Include both upstream regression tests and their locale correction
>>> [3] so period-separated statistics are parsed correctly. Limit the
>>> follow-up to those two tests.
>>>=20
>>> [1] https://github.com/RsyncProject/rsync/commit/a7404a9a633cff28ee1602=
f328b9c3fa69cdbd04
>>>=20
>>> [2] https://nvd.nist.gov/vuln/detail/CVE-2026-119741
>>> [3] https://github.com/RsyncProject/rsync/commit/8718cd28c542985129aa6f=
5375d970f3b9c86bb1
>>>=20
>>>=20
>>> Signed-off-by: Darsh Kelaiya <dkelaiya@cisco.com>
>>> ---
>>> .../rsync/files/CVE-2026-119741_p1.patch | 659 +++++++++++++++++++++
>>> .../rsync/files/CVE-2026-119741_p2.patch | 72 +++
>>> meta/recipes-devtools/rsync/rsync_3.5.1.bb | 2 +
>>> 3 files changed, 733 insertions(+)
>>> create mode 100644
>>> meta/recipes-devtools/rsync/files/CVE-2026-119741_p1.patch
>>> create mode 100644
>>> meta/recipes-devtools/rsync/files/CVE-2026-119741_p2.patch
>>>=20
>>> diff --git a/meta/recipes-devtools/rsync/files/CVE-2026-119741_p1.patch
>>> b/meta/recipes-devtools/rsync/files/CVE-2026-119741_p1.patch
>>> new file mode 100644
>>> index 0000000000..81f19a8d6a
>>> --- /dev/null
>>> +++ b/meta/recipes-devtools/rsync/files/CVE-2026-119741_p1.patch
>>> @@ -0,0 +1,659 @@
>>> +From a7404a9a633cff28ee1602f328b9c3fa69cdbd04 Mon Sep 17 00:00:00 2001
>>> +From: Omar Elsayed <omarelsayed161@gmail.com>
>>> +Date: Tue, 20 Oct 2026 10:28:03 +0300
>>> +Subject: [PATCH] match: bound hash_search collision work (#1132)
>>> +
>>> +* Fix hash_search() duplicate-chain regression (#1115) and collision
>>> flood
>>> +
>>> +When a hash chain contains > MAX_CHAIN_LEN identical colliding blocks
>>> +(such as 0x00 sparse regions colliding with 0xFF blocks at 64K/128K
>>> +block sizes), walking every duplicate entry exhausts MAX_CHAIN_LEN bef=
ore
>>>=20
>>> +reaching valid matching blocks further down the chain (#1115).
>>> +
>>> +Track the strong checksum of the last failed chain entry
>>> (last_false_sum2)
>>> +and unlink subsequent duplicate entries sharing the same strong checks=
um
>>> +(unless protected by SUMFLG_SAME_OFFSET in --inplace mode) so duplicat=
es
>>> +are neither re-walked nor counted repeatedly against MAX_CHAIN_LEN.
>>> +
>>> +Additionally, if 4 consecutive 1-byte rolling offsets experience a
>>> +weak-checksum collision where the entire chain fails to match, advance
>>> +offset by a full block rather than computing a full strong checksum on
>>> +every single byte.
>>> +
>>> +* Split hash_search() collision tests and add boundary/--inplace cover=
age
>>>=20
>>> +
>>> +Split testsuite/collision_test.py into two dedicated regression suites=
:
>>> +
>>> +1. testsuite/hashsearch-dup-chain_test.py:
>>> + - Verifies forward chains (> MAX_CHAIN_LEN duplicates),
>>> + multi-group interleaved duplicate chains, and --inplace
>>> + SUMFLG_SAME_OFFSET preservation when mutating the chain after a
>>> + subsequent duplicate is overwritten on disk.
>>> +
>>> +2. testsuite/hashsearch-collision-skip_test.py:
>>> +- Asserts explicit O(N/B) hash_hits CPU bounds and exact literal/match=
ed
>>> + bandwidth bounds across skip boundaries (3, BLOCK, BLOCK+3, BLOCK+4,
>>> + 2*BLOCK+3, 2*BLOCK+6, and 10*BLOCK+137) in both standard and
>>> + --inplace modes, and documents the bunched-perturbation hazard case.
>>> +
>>> +* Unlink redundant SUMFLG_SAME_OFFSET duplicates in hash_search()
>>> +
>>> +In --inplace mode, when > MAX_CHAIN_LEN identical basis blocks match
>>> +at their aligned offsets (such as 0x00 sparse runs), every matching
>>> +entry acquires SUMFLG_SAME_OFFSET. Skipping deduplication for all
>>> +SUMFLG_SAME_OFFSET entries left all pinned duplicates in the chain,
>>> +exhausting MAX_CHAIN_LEN, inflating false_alarms, and hiding valid
>>> +basis blocks behind them.
>>> +
>>> +Track the flags of the entry that set last_false_sum2 (last_false_flag=
s).
>>>=20
>>> +Once a SUMFLG_SAME_OFFSET entry has been retained as last_false_sum2,
>>> +unlink subsequent duplicate entries carrying SUMFLG_SAME_OFFSET as wel=
l,
>>> +while still preventing unpinned entries from unlinking a pinned entry.
>>> +
>>> +Add Case 4 to testsuite/hashsearch-dup-chain_test.py to verify that
>>> +> MAX_CHAIN_LEN pinned duplicate blocks are unlinked and trailing vali=
d
>>> +blocks behind them are matched with 0 extra literal bytes.
>>> +
>>> +CVE: CVE-2026-119741
>>> +Upstream-Status: Backport [ https://github.com/RsyncProject/rsync/comm=
it/a7404a9a633cff28ee1602f328b9c3fa69cdbd04
>>> ]
>>> +
>>> +Signed-off-by: Darsh Kelaiya <dkelaiya@cisco.com>
>>> +---
>>> + match.c | 54 ++++-
>>> + testsuite/hashsearch-collision-skip_test.py | 234 +++++++++++++++++++=
+
>>> + testsuite/hashsearch-dup-chain_test.py | 225 +++++++++++++++++++
>>> + 3 files changed, 504 insertions(+), 9 deletions(-)
>>> + create mode 100644 testsuite/hashsearch-collision-skip_test.py
>>> + create mode 100644 testsuite/hashsearch-dup-chain_test.py
>>> +
>>> +diff --git a/match.c b/match.c
>>=20
>> Hello,
>>=20
>> The 50 lines hunks on match.c is the gist of the fix. The remainder of
>> your patch
>> (~500 lines of p1 and whole p2) are only testsuite patches, but the
>> current recipe does not inherit ptest:
>> * Did you test those? Outside of the expected ptest/oe-selftest, the
>> test tricks should be explained IMHO.
>> * How would you feel about downsizing the patch to only the fix parts
>> (excluding tests)?
>>=20
>> Regards,
>> --
>> Yoann Congal
>> Smile ECS


--=20
Yoann Congal
Smile ECS

