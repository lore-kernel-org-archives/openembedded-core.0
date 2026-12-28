Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.29153.1798459329592810076
 for <openembedded-core@lists.openembedded.org>;
 Mon, 28 Dec 2026 04:02:09 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=bowZAGX9;
 spf=pass (domain: smile.fr, ip: 209.85.221.54, mailfrom: yoann.congal@smile.fr)
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4eff4679153so4445671f8f.2
        for <openembedded-core@lists.openembedded.org>; Mon, 28 Dec 2026 04:02:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1798459328; x=1799064128; darn=lists.openembedded.org;
        h=in-reply-to:references:from:subject:to:message-id:date:content-type
         :content-transfer-encoding:mime-version:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=U8642HsDBXEOnbQhJ4paMJcgsJ6leXtbKMkXlz06niA=;
        b=bowZAGX94WxuoDOu0mP3dzSE6rCwFwE2DCkIOcb9I16PJmZ9QtUuD71hXlA2K1rMe1
         oYuuN6Oi+tnmszej2RsC1ibBesi0nsTi7D/r6DeY9Mu18TUzqK9vknHiLeyaEyBQATg1
         Ng150H7Wc9tAMRMxO+3PG+SHoNyQRrLCuR6BSLWgFIGUlz57/T14+ptEx7akAWGbB2L9
         KpoT+t4Q+lf6m+TBlzj4OA1MgXcN9e/prWveJhcFbkBB1i3WclwvitLvj3AXJy+iHA/B
         RADQEAO6ilVQLtRt1y5OS4Y9Xh1yVOMsJyJXOt5nxo4lOOoz/L6aYyBmruja+Ju+7wLz
         CI8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798459328; x=1799064128;
        h=in-reply-to:references:from:subject:to:message-id:date:content-type
         :content-transfer-encoding:mime-version:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=U8642HsDBXEOnbQhJ4paMJcgsJ6leXtbKMkXlz06niA=;
        b=Vk+NiYZkrFYZ1ECvaGRVL38FUzwr9uk+MKT7xbOSNb7RtPZYIAMS0jv129sZ62Wman
         GOqmTIOlbEqOWbWDL+VoBnshnxO/yn9R5luHF4Fg/cb1ycUCi2IwpxCOcW2lGUjMvkLl
         vYudHf811mSLyBmPIBYtzocHhaFlEsvak5vSA/4pcNN+VmQm+ho8O6g2Vgg564u6dCk5
         mZAcTp3Z16S7aUi2/4hfmEQ8iWw5QNQxWSC3/Y3PYSKYVODD4UTwK6Oa8MsHwtg0aiS5
         jrS8vfpI4K7Y/hRwz+z+VcVRVGVDAa2IkCDwPMOVJDhBVjX7pMpnrBV6TPoGupPzRQzK
         t5dg==
X-Forwarded-Encrypted: i=1; AL+hErHTv/j/ucSaZYmRoE8uH17zXvmvv8JJLzW/XbKKdldrHSKFEsqCYnU3kpsMtpzwwyjdNOxCAMjj3OaBtcE0mDZXkg==@lists.openembedded.org
X-Gm-Message-State: AB4q+uE5bBiL8dJzE1Q3vYxDMq98NAKF6g7TwtVsH7ahuCT+xRz9Zw/y
	Zch097K2UivYe71QAI7Hzhabb7Pbs213JySwtxpHXCBUZB9cCXFmWh3kBAsXPOIaVxA=
X-Gm-Gg: AZFdTZeCy1JG2Zhmocvdd0Gq7TysRKamVF5NM3PiEq8aBEhzByc4u9zInDrzH9oGI9V
	V1N29Tr8MjDn8OyzYjpF/H2neZ4WfJeMyDsclSgwigZmcS94Sy7oqrwvkeIYz/mjP2YPORsPuQ0
	wMfaQ24pYwvR9zfYrSiQyAkW/so5HPRgTwDnB2nUdmuzVKriJqczm34hx+QhY1bD1akQAA8cEtW
	hNZWWwc64WUapU4Q+vlgnsInYCMsOsT3fkBGwc4uh2IeO9jkrxtJ1cAcAk2lnokJ8i6fVNMcr2G
	0CWxn36WrLWzYsW1+tFcSAMrFaSQzGjUaaMIb8vFCQ16QhCFdCCMWaWcJ7cp2/wSCmisb8S5KPG
	fSd4WVuZDr/UeeC+S9NuQfgyMKSCCOivhpORVg2hcF2ZMrx5N0NqNRco17oFMHnLZ/rI8TB5vFG
	WWwGiG1RrHbh4yFuAXncibO0thxUimK4O2TYhzErUYqpi5QxTMr3ivi9HAJ1PkEQ7fuvK6U+QBJ
	5Skv1Qa602XoASUrAPnhWsGybk43l/ZS+Aiao4BmAVTFkp/nL9bi10cYT2kGjvawZLzFok8z3Vz
	BjVJLkiRazQQjwXE/AFY9QHBLfz299zHIWiVK4T5sNDpj/UZ+HHXG5hKLuc8Ck9NkO8yOyrzphD
	LGHcwpogG9CV5UlFCdsJUWxyJgTvrCLH4BWwAmw==
X-Received: by 2002:a05:6000:18a5:b0:4f1:5df5:4fa2 with SMTP id ffacd0b85a97d-4f15df55228mr13309573f8f.5.1798459327904;
        Mon, 28 Dec 2026 04:02:07 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from localhost (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f01653ea71sm41056066f8f.13.2026.12.28.04.02.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 28 Dec 2026 04:02:07 -0800 (PST)
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 28 Dec 2026 13:02:07 +0100
Message-Id: <DNWCMH0N8NCI.2JVO54M0HIEW2@smile.fr>
To: <peter.marko@siemens.com>, <openembedded-core@lists.openembedded.org>
Subject: Re: [OE-core] [scarthgap][PATCH v2 2/2] glibc: stable 2.39 branch
 updates to 34688bd97e
From: "Yoann Congal" <yoann.congal@smile.fr>
X-Mailer: aerc 0.20.0
References: <20261205222105.1894548-1-peter.marko@siemens.com>
 <20261205222105.1894548-2-peter.marko@siemens.com>
In-Reply-To: <20261205222105.1894548-2-peter.marko@siemens.com>
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 28 Dec 2026 12:02:14 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253759

On Sat Dec 5, 2026 at 11:21 PM CET, Peter Marko via openembedded-core wrote=
:
> From: Peter Marko <peter.marko@siemens.com>
>
> Update SRCREV to pull the latest fixes from the upstream
> release/2.39/master branch, including fixes for the following CVEs:
> * CVE-2026-115819 CVE marked in commit message in commit list below
> * CVE-2026-121758 (https://sourceware.org/bugzilla/show_bug.cgi?id=3D3477=
4)
> * CVE-2026-124024 (https://sourceware.org/bugzilla/show_bug.cgi?id=3D3491=
4)

Hello,

Are you sure CVE-2026-124024 is fixed by this upgrade?
Looks like it's fixed by the next bump "glibc: stable 2.39 branch updates t=
o 8bc4b51ff7"

If that's the case, could you send a v2 squashed bump to 8bc4b51ff7 so
we have the correct info in commits?

Thanks!


> * CVE-2026-126765 (https://sourceware.org/bugzilla/show_bug.cgi?id=3D3499=
3)
>   per https://sourceware.org/git/?p=3Dglibc.git;a=3Dcommitdiff;h=3Db42be3=
d484e0593a96215dd315b2c8a4eff1a356
>
> Refresh patch with a minor conflict in test makefile.
>
> Commits between the old SRCREV (b7a0de2c8f) and the new SRCREV (34688bd97=
e):
>
> 34688bd97e posix: Fix double free after allocation failure in glob (BZ 34=
993)
> 386a4a93af powerpc: Fix stack buffer overflow in loader error messages (b=
ug 34541)
> 1614eaca96 elf: Consume hex arguments in _dl_exception_create_format leng=
th pass
> d542541863 iconv: ISO-2022-CN-EXT: fix SO handling without a designation =
(bug 34774)
> c0ebe959a3 stdio-common: Fix double null terminator in wide scanf %s and =
%[ (BZ 34989, CVE-2026-115819)
> 462704f624 aarch64: Fix SVE tanf mixed-lane results [BZ #34922]
> 2351f67353 linux: Add C++ and multiple inclusion guards to sys/pidfd.h (B=
Z 34752)
  ^ Note: no CVE-2026-124024 or bug "34914" reference in the above log.

> Testing Results:
> +--------------+--------+--------+------+
> | Result       | Before | After  | Diff |
> +--------------+--------+--------+------+
> | FAIL         | 222    | 222    |  0   |
> | PASS         | 4939   | 4941   | +2   |
> | XFAIL        | 16     | 16     |  0   |
> | XPASS        | 4      | 4      |  0   |
> | UNSUPPORTED  |        | 227    |  0   |
> +--------------+--------+--------+------+
>
> Changes in testcases:                Before  After
> posix/tst-glob-nospace                  ---  PASS
> stdio-common/tst-wscanf-nul             ---  PASS
>
> Signed-off-by: Peter Marko <peter.marko@siemens.com>
> ---
>  meta/recipes-core/glibc/glibc-version.inc              | 2 +-
>  meta/recipes-core/glibc/glibc/0032-CVE-2026-5450.patch | 4 ++--
>  meta/recipes-core/glibc/glibc_2.39.bb                  | 2 +-
>  3 files changed, 4 insertions(+), 4 deletions(-)
--=20
Yoann Congal
Smile ECS

