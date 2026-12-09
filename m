Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.6460.1796808963046770701
 for <openembedded-core@lists.openembedded.org>;
 Wed, 09 Dec 2026 01:36:03 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=KTx0mxB7;
 spf=pass (domain: smile.fr, ip: 209.85.128.50, mailfrom: yoann.congal@smile.fr)
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bb61185057so4188195e9.1
        for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 01:36:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1796808961; x=1797413761; darn=lists.openembedded.org;
        h=in-reply-to:references:to:from:subject:message-id:date:content-type
         :content-transfer-encoding:mime-version:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tSIII4mGY0bjzXxJT0wIhgf2RWLoLyzdNwOAmZzdLks=;
        b=KTx0mxB7C5u2bWWETFfb9jjKJj0+cDkISVKU/TH4R6hwmHZbEkeluG/nN1bjk7PiBg
         NNOCavKIuM4xD0A4FzmxxvDw3LOJftxUyu3KZcLUik7ZM2o+NTiqLcsxARGGjGYrcKA8
         cs7mfcOOwxksg5SLmawFRDOKngItva5GswmFeNgDdi6rXjhJAdWLl2a/+C5FPCDqHnew
         PSijSoRAtZxXeJCvxPB6aVX7xfXM5VVx4uHR7Wgcwjf7E+A2gdy15mArSadTccYipQdt
         67YnRTacWyf8F1FGwoK4vh2zmrXLAJWPHyFR2VWSz3KTTXd0+Pq+jmZoYI8ri/S6QXev
         HuWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796808961; x=1797413761;
        h=in-reply-to:references:to:from:subject:message-id:date:content-type
         :content-transfer-encoding:mime-version:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=tSIII4mGY0bjzXxJT0wIhgf2RWLoLyzdNwOAmZzdLks=;
        b=LKvaARA2VQ7vepiudWqtcNvGKA47sKi31c2ICQXJ8RiDplbVP1so16t7u2vl1DpByu
         jm0GkeFdQS/eYMQSzTyfySUnrI2JtxWSF8Va7HjRdwvmmMzNrgUCHCXRGQk1L+rguNIV
         6nPHFcGr6s/zMmqqxSSraKgZTrJ1AB6nGkyqq63bW01pCWFG+jTcOTdhPrvCaLKJyyHe
         qaCyweuYl6Bctm+lfHqqjKu9u1w4suC6+z20/5DKn5+LB88OYWQ+ca1s1x97BnGRMjsn
         pdlyQwkltZ+eCX6/dqmKSi4Pj0UYa2YkTFAuSi3BwJuxk8JJwuaMYcxfthL5mIiDsSD9
         pzxQ==
X-Forwarded-Encrypted: i=1; AL+hErHwyNG82lOStYTRrLQAFfraSFlK9MrkTytkQ8Jxax8I0EXwyPXM754VTHXZBFCxu+ulR52C/HP1cu+Mubd20Z67Dw==@lists.openembedded.org
X-Gm-Message-State: APuU4Z/2jht3E7LnSroUdaxKq82pCcdJT8/7ipf5J3WFocetmy3bW4gP
	YVCoRMQDdR9HqTNiH1216gi/2FP2QaY05EwXIlVb2d3qXkLKj0H+6zDa3IrTO4tIdjI=
X-Gm-Gg: AZFdTZcQKQ9i4HbTBYyXUoEP98ecC2UA8unStdBl7Ypvm6mgCZWDjST9KFbmFsKanRB
	RMtc/REz9fJJdToRI0540MAnAaQwSNqMBlx4zWBVR+4mLLr25tEuw7rPdGuUMHLJWHcbEivQngk
	omjLcFHomQk/gaiqN4mGcd3q95dihHzrNnGKiaCo4y2KMR5SQcP50+zp2falLMcLBVTwN4BTXZH
	sa0Mti6CME8VPGZcw6Gc9R94qAFy7WajovQ+4msQhovvpCL5uDsuFWPMzuVNRrsb3E7vWe8Ifyl
	4nSDNWZI2fwx/Uv1hgaOiIgeLdSSh/G7A85aVyfxkZinoWu2wdHIyzwuFIhG842yOwhsUHlpqVR
	t1I/yUnFTGSueQrAvEv8suBuxeDA6pM5ksEmWmqHHp4by0qGClp2vndovDLfwRNTvgHopRQ1lA+
	/xTFV/5GiRgvvYqfxILdCmpW5O+36/OjvRqzjRD7F8vqEG6o3jeLt9zhfxmvbrd+TTxTtL7IxrT
	dC0SyUmUmHuiAPuTFC0kWIZ+jfZ/jtNAIxUyLXDlKk+O01+LS9bAsyiusVtzqN9aZQXaPTGj4ZW
	ZjkOOZqurvv9sgLUueVPzaknKSsa4Iyc2q3lfGFuMXIYckVTR+1nFXZZUm8EqJQMO0gzipYgTsP
	rqZ3NH5qn2TjMgQ==
X-Received: by 2002:a05:600c:83c3:b0:4a6:eca1:7d5c with SMTP id 5b1f17b1804b1-4bc0ed44dfcmr40800275e9.32.1796808961225;
        Wed, 09 Dec 2026 01:36:01 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from localhost (static-css-ccs-204145.business.bouyguestelecom.com. [176.157.204.145])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc12491199sm17857705e9.11.2026.12.09.01.36.00
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 01:36:00 -0800 (PST)
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Wed, 09 Dec 2026 10:36:00 +0100
Message-Id: <DNG3M8WT66TM.3TDDILNYY00S4@smile.fr>
Subject: Re: [OE-core] [wrynose][PATCH 1/1] rsync: upgrade 3.4.1 -> 3.5.1
From: "Yoann Congal" <yoann.congal@smile.fr>
To: <devanshp@cisco.com>, <openembedded-core@lists.openembedded.org>
X-Mailer: aerc 0.20.0
References: <20261030042054.1345082-1-dkelaiya@cisco.com>
 <20261030042054.1345082-2-dkelaiya@cisco.com>
 <DMUHJWSRQ76T.6J7L5GYY9LLU@smile.fr>
 <193387.1796806022831584703@lists.openembedded.org>
In-Reply-To: <193387.1796806022831584703@lists.openembedded.org>
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 09:36:12 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252352

On Wed Dec 9, 2026 at 9:47 AM CET, Devansh Patel via openembedded-core wrot=
e:
> On Sat, Nov 14, 2026 at 05:22 AM, Yoann Congal wrote:
>
>>=20
>> On Fri Oct 30, 2026 at 5:20 AM CET, Darsh Kelaiya -X (dkelaiya - E
>> INFOCHIPS PRIVATE LIMITED at Cisco) via openembedded-core wrote:
>>=20
>>> From: Darsh Kelaiya <dkelaiya@cisco.com>
>>>=20
>>> Consolidate four OE-Core master upgrades into one Wrynose backport
>>> using the published rsync 3.5.1 release tarball.
>>>=20
>>> The TSC approved this exception to the stable branch policy for rsync
>>> on Scarthgap and Wrynose [1]. The upgrade avoids carrying the large
>>> security backport series and includes the regression fixes following
>>> 3.5.0. It also aligns the version with master and Blacksail.
>>>=20
>>> The release includes the earlier security fixes from 3.4.x and the
>>> 33 security fixes in 3.5.0. The affected version ranges differ between
>>> those CVEs. Version 3.5.1 fixes path handling, standard-stream access
>>> and other regressions introduced in 3.5.0 [2].
>>>=20
>>> Backport Changes:
>>> - Upgrade directly from Wrynose's 3.4.1 recipe to 3.5.1, folding the
>>> intermediate version updates and source patch refreshes together.
>>> - Remove CVE-2025-10158.patch because its fix is included in the
>>> release sources.
>>> - Refresh the three retained source patches and add the optional idn
>>> PACKAGECONFIG from master, disabled by default.
>>>=20
>>> Upstream 3.5.0 security fixes:
>>> CVE-2026-53802 CVE-2026-53803 CVE-2026-53785 CVE-2026-53784
>>> CVE-2026-53793 CVE-2026-53795 CVE-2026-53796 CVE-2026-53797
>>> CVE-2026-53799 CVE-2026-53800 CVE-2026-53801 CVE-2026-53783
>>> CVE-2026-53786 CVE-2026-53798 CVE-2026-53788 CVE-2026-53789
>>> CVE-2026-53791 CVE-2026-53790 CVE-2026-53792 CVE-2026-53794
>>> CVE-2026-70461 CVE-2026-70458 CVE-2026-70456 CVE-2026-70457
>>> CVE-2026-70459 CVE-2026-70464 CVE-2026-70455 CVE-2026-70453
>>> CVE-2026-70452 CVE-2026-70463 CVE-2026-70460 CVE-2026-70462
>>> CVE-2026-70454
>>>=20
>>> The original upgrade authors are credited as follows:
>>> - Richard Purdie: 3.4.1 -> 3.4.2 and 3.4.2 -> 3.4.4.
>>> - Jaipaul Cheernam: 3.4.4 -> 3.5.0 and 3.5.0 -> 3.5.1.
>>>=20
>>> [1] https://lists.openembedded.org/g/openembedded-core/message/248203
>>> [2] https://download.samba.org/pub/rsync/NEWS
>>>=20
>>> Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
>>> Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
>>> (cherry picked from commit 7ae818a6c3635bff7701c339174b6d281a507462)
>>> (cherry picked from commit 3f583855eece3b022dec3703e6622eedac0159e9)
>>> (cherry picked from commit 5a5de1c212718d3918dfbe9b6ab770dd76316d6f)
>>> (cherry picked from commit 6367a867b6a6079bf83eeffcc8bca5f5ec22b7ab)
>>> Signed-off-by: Darsh Kelaiya <dkelaiya@cisco.com>
>>> ---
>>> ...-prototypes-to-function-declarations.patch | 78 ++++---------------
>>> .../rsync/files/CVE-2025-10158.patch | 36 ---------
>>> .../rsync/files/determism.patch | 6 +-
>>> .../rsync/files/makefile-no-rebuild.patch | 6 +-
>>> .../rsync/{rsync_3.4.1.bb =3D> rsync_3.5.1.bb} | 4 +-
>>> 5 files changed, 23 insertions(+), 107 deletions(-)
>>> delete mode 100644 meta/recipes-devtools/rsync/files/CVE-2025-10158.pat=
ch
>>> rename meta/recipes-devtools/rsync/{rsync_3.4.1.bb =3D> rsync_3.5.1.bb}
>>> (95%)
>>=20
>> Hello,
>>=20
>> I prefer we do not squash commits when cherry-picking from master:
>> * It is easier to compare with master and,
>> * if a bug triggers in a user system with the update (which might be the
>> case here), bisecting through intermediate versions might help.
>>=20
>> Given the near upcoming 6.0.5, I'll cherry-pick from master myself.
>>=20
>> Thanks! (and sorry that did not worked out)
>> --
>> Yoann Congal
>> Smile ECS
>
> Hi Yoann,
>
> Thanks for the update. Could you share the status of the rsync upgrade
> for Scarthgap? Were you planning to take it up in the next review
> cycle post yocto-v5.0.22 tag?
>
> I understood previously that you had planned to include the rsync
> upgrades for both Wrynose and Scarthgap in the upcoming release i.e
> v6.0.5 and 5.0.22. Please let me know what is the status.

Hello,

I rejected the sent upgrade for wrynose and by extension the same
upgrade for scarthgap. For wrynose, I did the cherry-pick myself but not
for scarthgap (I kind of expected someone would send a revised scarthgap
series and then forgot about it).

The current status is that I'm now waiting for a scarthgap series that
looks like the wrynose series (not-squashed cherry-picks from master if
possible).

If you want to see what patches are on my radar, you can look at
unarchived patches on patchwork: For example, scarthgap:
https://patchwork.yoctoproject.org/project/oe-core/list/?series=3D&submitte=
r=3D&state=3D*&q=3Dscarthgap&archive=3D&delegate=3D
Archived patches mean that I don't plan to take any actions with those.

Regards,
--=20
Yoann Congal
Smile ECS

