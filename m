Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.7159.1796812463278579801
 for <openembedded-core@lists.openembedded.org>;
 Wed, 09 Dec 2026 02:34:23 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=ePtXHReJ;
 spf=pass (domain: smile.fr, ip: 209.85.221.53, mailfrom: bastien.jauny@smile.fr)
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4a68190a2a7so621454f8f.1
        for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 02:34:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1796812462; x=1797417262; darn=lists.openembedded.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=08O1sPHkfbKocyqZO04O6QzWTahGnFjzpaYjncp7oB0=;
        b=ePtXHReJjb+c1aLHc3jFme928G4oaIvLFqqBnOj2L65Yk6KwmKMADPA/SdxnaLE9nc
         YHrqIMvG5PddMbT+t6RYxoNNc0nvNnPDkYY211349ufQlpLmvqfzpxmavpUfKYAr5acI
         6tsi4eBvhV5bSqGpZdClt6NXgdeeTPDLd/D8cBa2DhxYv89YaYnDjlHRduAliWwBpx+3
         PmqpHwt7zLNHZPLsCRctPbsxdOu8lxVEkgCq3/SJL4kQxSKiJ44aPTuJVxHaQ4b+kTUI
         HzkUs8sZs9vlvNbg4iG1uQWDBJvNTGh06dJ/GvKCIHGSShEzG4Yldjtd+HSrRrlGe8qK
         e8bQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796812462; x=1797417262;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=08O1sPHkfbKocyqZO04O6QzWTahGnFjzpaYjncp7oB0=;
        b=ka1XNBK7QtWN8XJCwsTIM6irIwvVmT+VJiDAxaL+aGN8+nknRGZfnDL82cywLPCtTT
         yur9z0O2MgtCitWrRJx1YOWrSVvw9CzgU0uLhE8I3ZupXPQruQ1qqZ20U/TIrojQkbfB
         5ixe+4e/3vRkwlXTVSDwu8ABTGBrMD9Tqamor9PsZEPUAvXoMZwnqglrrzmg4MlfN11t
         xly80dAVEun0olIURJculD/AHjQyYMWbwRKbW9Ca9rihO/emsZ+S1nYjncQqQolpeUBi
         24i+kDsK6RGrWaGQIPT74kkkD6q2eCn6ZsuANpR7UBLI3w+PwmjsD0xvVXS01oRDWSRb
         3oew==
X-Forwarded-Encrypted: i=1; AL+hErGetAen+Ackv1rQ1sQiuphTwG6QEe4kIDUvLdpImPwNDreKCAlxObGa1VM/n6HGt05QsUKp8t0ixVe4GItKqIuNiQ==@lists.openembedded.org
X-Gm-Message-State: AB4q+uEkRbvmA4ZrlxWPXxlKSVttpb7FuN8fzkseMG+bOjwi1Yz+g69U
	GFLMKA6QuGwghAMH4U4+VIfZ3CFad4CFh0bnLQ4gJaxyoUpz4D8j+mxjvafeuwkKaSs=
X-Gm-Gg: AZFdTZdkR79KQbZssbIkJfi7DNh8eaXs2SfsCAMVvknm4DHLh3J+tZnYJCHU/ppZkf8
	9afzvKIJfP14/nin8s9JEWNEeD79H67G0MKVUHSmg/y1nwtKeZvt5+uQbBijjBoEeSsMvoZrUu7
	q/Fnvrn9bmLq8AisyhS5YUsmu3vy4GLV7f7A/lDCQxgI8T3D4dr8QKcdsNyllNAveg8Z87dspqZ
	c+fcUd+AAV8aeafQYWIWOQCokgr80jlRhk3Ya3W8nPdVAHM3RvVvjCRoR5/pHg3xTASqVBV4DS9
	6YozZUyTi36VODxAapEJO2ay8PNiroy1kMXEwgbFd3J937NpTG06tGmw5ai7VNG0+wPmBc1nqVd
	s0dgAn+n7C5uHjFA4RwLV5nPa3/I0g6lvwgvvkh8vH1EIwcknRkoxF4gprwOUlZB9jFAJ3hqTC8
	tvmGxpcYlVQJagnuHaTL2da3Sz735EVWikJZqPHmV4vSRYhZZIpKgoH7DyQ4DW29QYlZ8uhcuuh
	6ul1rctlRlXqlJ1F8XaxohPNG/cnIukYG22QL7cbw8QeLB0hzgxCoIu0wzg1tnP/PkfSUvKH1ZZ
	qSSLQwzw0WjeQCFqwqa7Ujl+v+ZK8NAA5s1aF+aqEUU2BA35egktOAVIJePfz4NG00vSINTR1Ov
	heoSSTf5iUO7gT65ONOE+cAg6z7Pc6P7JejWh3/JYMJeuSaY=
X-Received: by 2002:a05:6000:2887:b0:4a7:557:fc0 with SMTP id ffacd0b85a97d-4e048983425mr3994268f8f.32.1796812461577;
        Wed, 09 Dec 2026 02:34:21 -0800 (PST)
Return-Path: <bastien.jauny@smile.fr>
Received: from localhost (static-css-ccs-204145.business.bouyguestelecom.com. [176.157.204.145])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02e188fb7sm5251180f8f.42.2026.12.09.02.34.20
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 02:34:21 -0800 (PST)
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Wed, 09 Dec 2026 11:34:20 +0100
Message-Id: <DNG4UWU9X203.V1QQG3HEZ4IS@smile.fr>
Cc: "Khem Raj" <khem.raj@oss.qualcomm.com>
Subject: Re: [OE-core] [wrynose][PATCH] glibc: Do not use Transparent Huge
 Pages in malloc by default
From: "Bastien Jauny" <bastien.jauny@smile.fr>
To: <ecordonnier@snap.com>, <openembedded-core@lists.openembedded.org>
X-Mailer: aerc 0.17.0
References: <20261120160746.314-1-ecordonnier@snap.com>
In-Reply-To: <20261120160746.314-1-ecordonnier@snap.com>
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 10:34:29 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252365

Hi Etienne,

On Fri Nov 20, 2026 at 5:07 PM CET, Etienne Cordonnier via openembedded-cor=
e wrote:
> From: Etienne Cordonnier <ecordonnier@snap.com>
>
> Since glibc 2.43 malloc on aarch64 defaults to glibc.malloc.hugetlb=3D1
> with a 2MB THP size, which considerably increases memory usage on
> embedded systems (an aarch64 system went from 465 MiB to 1105 MiB
> AnonPages at idle and started swapping).
>
> The default is a compile-time constant in glibc and GLIBC_TUNABLES does
> not reach AT_SECURE programs. Add a configure option to glibc to disable
> the default and wire it up as the malloc-default-thp PACKAGECONFIG, off
> by default to get the pre-2.43 behavior. THP can still be enabled at run
> time with glibc.malloc.hugetlb=3D1.
>
> Backported to wrynose (glibc 2.43): the glibc patch is the 2.43 backport
> of the upstream submission, using the pre-refactor malloc-hugepages.h.
>
> [YOCTO #16490]
>
> Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
> Tested-by: Etienne Cordonnier <ecordonnier@snap.com>
> (cherry picked from commit 766b888b41243980b811e848b40fb09894995ea7)
> AI-Generated: Uses Claude Code
> Signed-off-by: Etienne Cordonnier <ecordonnier@snap.com>
> ---
>  ...le-malloc-default-thp-configure-opti.patch | 189 ++++++++++++++++++
>  meta/recipes-core/glibc/glibc_2.43.bb         |   7 +
>  2 files changed, 196 insertions(+)
>  create mode 100644 meta/recipes-core/glibc/glibc/0023-malloc-Add-disable=
-malloc-default-thp-configure-opti.patch

The backport looks good to me but I have a few requests before taking it
in.

Could you please keep the original commit message and author, while adding
you as the backporter? You can have a look at other similar submissions
for reference.
You can then add justifications for the modifications made to the
original commit.
This will help keeping track of the changes for the review.

I also notice that this should also be submitted for blacksail, since it
uses glibc 2.44. Can you provide it before we can proceed with wrynose
please?

Thanks,
--=20
Bastien Jauny
Smile

