Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.71573.1797240128606317499
 for <openembedded-core@lists.openembedded.org>;
 Mon, 14 Dec 2026 01:22:09 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=GdkVryTs;
 spf=pass (domain: smile.fr, ip: 209.85.221.50, mailfrom: bastien.jauny@smile.fr)
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4a32576da88so1848682f8f.3
        for <openembedded-core@lists.openembedded.org>; Mon, 14 Dec 2026 01:22:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1797240127; x=1797844927; darn=lists.openembedded.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=mKQGyZ5lz/vHsQNEzxxzZSJasoCugWX8cnTVUKGDE14=;
        b=GdkVryTs2bu1TY3Uv5BZC5GluZG5HzjkZZHQu2vJlQcduJU1QN0L7UNy1pw2NbR1Fj
         l7hQTHcMR6kKXfUukA0MAsiqVUAlrrbzsfAqxVh7Q0ODvEXi2ypL6vrS2lug3beAMQjj
         SJnjOWmRLCDRFTzzSQX/d8AnMDxJO/jwcrGKUDW0YN8IWxncKb9rMGMyVi4b4Kgr3ber
         b2GtM6gpm2aQWa3Vzq4mNEahnBJzKYBh3LdPAzh8/3ElFFYwpuBVJSDOf+/GUQFzJQIV
         cqajA596MJ/ItXOsLCe6MEAgkDf3Xum/M9JQBFbxv4kz4fDkxQ5y2uPH0yrSLjXWFYcy
         PXtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797240127; x=1797844927;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mKQGyZ5lz/vHsQNEzxxzZSJasoCugWX8cnTVUKGDE14=;
        b=XP+I9PpiczyxlX0Y6J1S4LaVDJisgIdxDkkDCTwib6VEnp+Gmk0qjAyHnAJIhUcdER
         3NL6+vyyfn4T7xIyw+DhzC1X8geDMvp5sukUbcVt065CZl7xOxIvHK2cu1jKYFe6Cvia
         naVur6rWeudZo3Z1U5YVZ4E2YDrk+LpyhTreomrziK7oNYa69S/ON8np4N0W0Xzwv1NU
         n3Ij9UGJSLurMud1vcT1dCqOd0Ww8aqENRhYO45VQq1+RehrbTn6kSQFMHkL4LYkUiHO
         VAwH/VSTb7Q9epS3kzARBwhXQvevqUWC/2oI0ArOTdNYYXZL2T3xT0Mizv6n8+ewXRmb
         edjQ==
X-Forwarded-Encrypted: i=1; AL+hErEJHVGSRmz19nIVO9s6jTWDCbINcnbKrw8yfzucD9ctSw+BQSWBvHRIov+ihxY3L4vr4IW6DHmZ34MVC2kTK5qs3Q==@lists.openembedded.org
X-Gm-Message-State: AB4q+uE3Z0S3jl1+RLnPK0u/WsJBawLXIDtHkghr8lnv04jDgdXPfzWM
	94m4qg0zIbv8iunUNiDcFRb0gwQ+xuWS1XyCI3prnOr3oRX7/4qrf+eLtSUUJTY6VuE=
X-Gm-Gg: AZFdTZc8SbxUmsKd5mSzdnFvEtHEiqovSxsVbuyAHPN2HJTWybWgkaE1ui5gj7fe9sV
	FRM8mftXnLdCbsVKSUe7l8yZgYk31eiPSC83Y9V4Iqw2G9Ktn4Jcmc0pBDmnyuXm9jFn4PF+oVR
	Qweqli9zRrT6wnYAcGN5hPmOA7VYou8nKmAPUbGQbMMT/ZJt1mbUUHIt+y/BBKF+cZjyQGwqiCY
	AcHpcJKje+r0jL8OeCtZNF+rKmItqAKe008E+O/MWwUcGwSnJR0zJBYVx3xc0Srd2W6IZmo0gRs
	bcpwXS2W4ACsOhNxMgwz/NXHA2KSeDY1Q0gWYxDfIo6ScVuPgERfZeCtQ9p1cxrs4HSwR4MndqY
	fQTh5RNgV1NFReY+Oi4M/nrvDR7WDK7Op/lA8Ugvc4TKuI6xddjEeY2phiHOYqDNj7sWrX87lxB
	+hG+PTJFxeg4paaorCCW+Jdq/Q62P6QHh64XUK6deREQU0LzrPlR1HDEGHXS9LFTTgozdccpNWK
	w7sQRW9i69J2XTVdvq/zVMHgxcPrhM5sfSC3Zt73UBda8Yw8OOGTJtfhl0S3glA18BuT68EDJMY
	wjsF2MZ2cBwRm7jkSMIn0gNXjUiOrGSW4o5rMC97YDc741Rysu2yfa+IS5ugiPHK8X5T11RcLhv
	Em1vnSjNIqqXGve4098AFz25xaLjErPArBq8p/MCD3vGOuWli
X-Received: by 2002:a05:6000:2389:b0:4b7:760c:71ac with SMTP id ffacd0b85a97d-4e55ad9a073mr9525782f8f.24.1797240127003;
        Mon, 14 Dec 2026 01:22:07 -0800 (PST)
Return-Path: <bastien.jauny@smile.fr>
Received: from localhost (2a02-8434-bfe9-7501-cdd7-1f5e-0fa2-9d0f.rev.sfr.net. [2a02:8434:bfe9:7501:cdd7:1f5e:fa2:9d0f])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64cc9cbb9sm9254761f8f.38.2026.12.14.01.22.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 01:22:06 -0800 (PST)
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 14 Dec 2026 10:22:06 +0100
Message-Id: <DNKCGBUEXLCE.3USBJYX7RWU65@smile.fr>
Cc: <cheng.jiang@oss.qualcomm.com>, <wei.deng@oss.qualcomm.com>,
 <shuai.zhang@oss.qualcomm.com>, <xiuzhuo.shang@oss.qualcomm.com>
Subject: Re: [OE-core] [wrynose][PATCH] bluez5: backport obexd
 phonebook-dummy and NewMissedCalls fixes
From: "Bastien Jauny" <bastien.jauny@smile.fr>
To: "Jinwang Li" <jinwang.li@oss.qualcomm.com>,
 <openembedded-core@lists.openembedded.org>, <yoann.congal@smile.fr>
X-Mailer: aerc 0.17.0
References: <20261124032429.3477445-1-jinwang.li@oss.qualcomm.com>
 <DNFDHWTBS4IY.2IQQAWIWMMZGD@smile.fr>
 <b96816ef-f190-4aec-85a5-920f46a64f57@oss.qualcomm.com>
In-Reply-To: <b96816ef-f190-4aec-85a5-920f46a64f57@oss.qualcomm.com>
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 14 Dec 2026 09:22:12 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252752

On Mon Dec 14, 2026 at 9:57 AM CET, Jinwang Li wrote:
> Hi Bastien,
>
> On 12/8/2026 9:07 PM, Bastien Jauny wrote:
> > On Tue Nov 24, 2026 at 4:24 AM CET, Jinwang Li via openembedded-core wr=
ote:
> >> Backport three obexd fixes from upstream:
> >> - Fix FILE* leak in phonebook-dummy
> >> - Fix the size of the PBAP NewMissedCalls parameter (uint8, not uint16=
)
> >> - Report NewMissedCalls for the mch folder in the dummy backend
> >>
> >> Signed-off-by: Jinwang Li <jinwang.li@oss.qualcomm.com>
> >> ---
> >>   meta/recipes-connectivity/bluez5/bluez5.inc   |   3 +
> >>   ...exd-Fix-FILE-leak-in-phonebook-dummy.patch |  47 ++++++++
> >>   ...ap-Fix-NewMissedCalls-parameter-size.patch | 110 ++++++++++++++++=
++
> >>   ...d-pbap-Report-NewMissedCalls-for-mch.patch |  74 ++++++++++++
> >>   4 files changed, 234 insertions(+)
> >>   create mode 100644 meta/recipes-connectivity/bluez5/bluez5/0001-obex=
d-Fix-FILE-leak-in-phonebook-dummy.patch
> >>   create mode 100644 meta/recipes-connectivity/bluez5/bluez5/0001-obex=
d-pbap-Fix-NewMissedCalls-parameter-size.patch
> >>   create mode 100644 meta/recipes-connectivity/bluez5/bluez5/0001-obex=
d-pbap-Report-NewMissedCalls-for-mch.patch
> >=20
> > Hi,
> >=20
> > This patch will need the same treatment as the precedent, could you
> > please:
> > - state the backported commits
> I've referenced the original commit in
> meta/recipes-connectivity/bluez5/bluez5/0001-obexd-Fix-FILE-leak-in-phone=
book-dummy.patch
> meta/recipes-connectivity/bluez5/bluez5/0001-obexd-pbap-Fix-NewMissedCall=
s-parameter-size.patch
> meta/recipes-connectivity/bluez5/bluez5/0001-obexd-pbap-Report-NewMissedC=
alls-for-mch.patch
>
> > - check the applicability to the wrynose version
> I found this issue in the wrynose/master branch and reproduced it in a=20
> PTS test case. The PBAP NewMissedCalls parameter size does not match the=
=20
> specification.
>
> > - submit an adjacent blacksail patch if needed
> This patch was previously merged into the master branch but was later=20
> reverted when BlueZ was upgraded to version 5.88. And I can sent it to=20
> blacksail.
> https://github.com/openembedded/openembedded-core/commit/75d7c3a71f6e8b44=
6006345a956e8344e138b8b2
> >=20
> > Thank you,

Hi,

As with the other bluez5 patch, please reword the commit message with an
integrator point of view.

Blacksail would be needed too.

Thanks,
--=20
Bastien Jauny
Smile

