Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.13636.1797679125402743071
 for <openembedded-core@lists.openembedded.org>;
 Sat, 19 Dec 2026 03:18:46 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@linuxfoundation.org header.s=google header.b=Q7G9fKPX;
 spf=pass (domain: linuxfoundation.org, ip: 209.85.221.43, mailfrom: richard.purdie@linuxfoundation.org)
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4eb2bb4c578so1954730f8f.0
        for <openembedded-core@lists.openembedded.org>; Sat, 19 Dec 2026 03:18:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1797679124; x=1798283924; darn=lists.openembedded.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=DORV8yx2U5//jd3rpvFvtkjOprN9tcTSl1LyskYBL7s=;
        b=Q7G9fKPXycuIfsnZJCivW0zLS+TUU6VSBChgffpcdBkkOTrM3AnlD6QreEZ2hm2opQ
         CL4PAmEcHnAUzA33v/+0EDpFUW0lqcr2RqVrk4bPnr7xm5zy9gFMfYAxM/TigGAOt0ST
         jvna3zzooOZB30tiiufvsYnU5yHBWJVfOGhfs=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797679124; x=1798283924;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DORV8yx2U5//jd3rpvFvtkjOprN9tcTSl1LyskYBL7s=;
        b=ZoVDxMB+hdBs1WM3RDAu1YRRlycM1rkMgu8Dpldg8D1hE9knFN22JgkyGX/OK3lv8+
         NY/y03i7+6c1mCjdQA3AMG2+UWEjZ4IiLYfbMvBOvPXL0oNaBtJtpGFjVWgLaMw5bonI
         RlflEo8gj7k+BORjCAp8ryXmSBcfd843IRt988us2gT1+9K+zITsCz6TQLjckfqUCNGi
         U4kU8brg0gH5n32wgRD0pRx9mFBqzC1cHCslVvYKRW7xumXucyuvv5H3mtC8LCMKywy5
         4fZWMicj/Dn+oCuDriNe42b9gXFzpspC4A/4xeodQNiY7m7x8ZT6BXf4kcUSJhPAW6A7
         4+Wg==
X-Forwarded-Encrypted: i=1; AL+hErGjrBDH2Ud9M1y7FtthTS9ADLrv6G78sgXZa84yktPE+YCmu8PIv+i/aTMflL7wPvfsmMu1jcRZ+tSxCfSrQC0S8w==@lists.openembedded.org
X-Gm-Message-State: AB4q+uHGngvoWVRiVr0Rgec31pkYeGxAUwqo7+qXo595nO+YGba6RM6V
	Kil11LI3nw7JzMTgk9I0JJahaFIdHtYNw7OLIwLzc5feQekax4JhOgkUFrfS5yvRRuY=
X-Gm-Gg: AZFdTZd2Gg8GNhTUX4GoMYkGxbngBAlUF8uapKajK6khw16TxcyuNwAn65AsT+IjoS8
	xf1KD90BXFj59bkgF6rkCa3Hd5UbAWm2oP0bL5Xm9EWExrCEXMdLocDhPzokRo9rxkCeQpRP+TR
	TAoD4zDJ/zNozzcyaUn8Z7b2mO/keiP6wHBzlXEwtBFd8/p/iROtu1D1Yauy3slakKbTHJL5D2i
	eLNBFgktGbIwy7750ea0xLB6OX9EHa5LCoXRo/kZ4gQq7hpFwI30qgXfzlqPR6E/NV58n9PzwyX
	wJbIGo2uiTIoDbwVRV6dFf/1MPtoeH5srH508esobkiZVadbEXGU6c+kaQDm6EoEHeTaj6YdK8J
	zcoSlSmKgpR9kgyytOZtDouUssYxKD4+/mOC0NZVopzq5osiGjb7GJR52Zh8cekwlTkJoaNrs+K
	7yUt8cM299/myZgBIw5jhNuTFyeKm8Ujb0fjyAVhxoiwCB073jcPXtsOeg7BDNhRu1cgjH+LLtG
	XXj2NpggZqIOe7QnWu9KD9zSmpeDaL7ttXrazw+ZmzyuI0smZOY+srwP9HL/ZgGOGF9z7rOz4Sq
	5bpycBSL4uzONSwTqdGRPGMD2wNA6g7yOtjTr5RDhAkrc9TbJGmjkZ3SZnH0VIYV4KvlzGHtCZe
	FwyBWYQ346GgczdlYyLuDMng/lpwCtQjs+ezkQB8=
X-Received: by 2002:a05:6000:2681:b0:4eb:d1b:e51f with SMTP id ffacd0b85a97d-4eef68e26acmr1993755f8f.23.1797679123905;
        Sat, 19 Dec 2026 03:18:43 -0800 (PST)
Return-Path: <richard.purdie@linuxfoundation.org>
Received: from ?IPv6:2001:8b0:aba:5f3c:aa24:2824:70de:decf? ([2001:8b0:aba:5f3c:aa24:2824:70de:decf])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee19e0354sm3163410f8f.41.2026.12.19.03.18.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 03:18:43 -0800 (PST)
Message-ID: <7dae1b8ff9115584d0bc1b89cf5a68455ab85f65.camel@linuxfoundation.org>
Subject: Re: [wrynose][PATCH] Revert "image-buildinfo.bbclass: add missing
 vardeps to buildinfo_target function"
From: Richard Purdie <richard.purdie@linuxfoundation.org>
To: Marek Vasut <marek.vasut@mailbox.org>, 
	openembedded-core@lists.openembedded.org
Cc: yoann.congal@smile.fr, adrian.freihofer@siemens.com, Mathieu
 Dubois-Briand	 <mathieu.dubois-briand@bootlin.com>, Rasmus Villemoes
 <ravi@prevas.dk>
Date: Sat, 19 Dec 2026 11:18:42 +0000
In-Reply-To: <20261219104728.7727-1-marek.vasut@mailbox.org>
References: <20261219104728.7727-1-marek.vasut@mailbox.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-10build1 
MIME-Version: 1.0
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sat, 19 Dec 2026 11:18:56 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253366

On Sat, 2026-12-19 at 11:46 +0100, Marek Vasut wrote:
> This reverts commit 9988059d601fe88b2b3c824882dc786447d7bb7a.
>=20
> This breaks qemuarm nodistro OE wrynose build of core-image-base
> with the following addition to local.conf
> "
> INHERIT +=3D " image-buildinfo "
> IMAGE_BUILDINFO_VARS:append =3D " NATIVELSBSTRING "
> "
>=20
> The report is as follows:
> "
> $ bitbake core-image-base
> ...
> ERROR: When reparsing /oe-core/meta/recipes-core/images/core-image-
> base.bb:do_rootfs, the basehash value changed from
> d1613bc940983112b7f778e733b3105b83fcfda0cc55c8df1a4f48f75e1c1ecf to
> d95f1ea53f68f04d710c3ec9ee9a4f320e27a00b2c5bbe5da5364c8cd1cd3634. The
> metadata is not deterministic and this needs to be fixed.
> ERROR: The following commands may help:
> ERROR: $ bitbake core-image-base -cdo_rootfs -Snone
> ERROR: Then:
> ERROR: $ bitbake core-image-base -cdo_rootfs -Sprintdiff
> "

I suspect this highlights an underlying issue since NATIVELSBSTRING
gets set late and it is probably switching between "universal" from
uninative and the underlying distro.

There are already other open bugzilla issues around NATIVELSBSTRING if
I remember correctly so I'm not sure the revert is correct.

Cheers,

Richard
