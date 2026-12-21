Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.51979.1797866182885326973
 for <openembedded-core@lists.openembedded.org>;
 Mon, 21 Dec 2026 07:16:23 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=CweSaJAn;
 spf=pass (domain: smile.fr, ip: 209.85.128.44, mailfrom: fabien.thomas@smile.fr)
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bce42696e3so41003915e9.0
        for <openembedded-core@lists.openembedded.org>; Mon, 21 Dec 2026 07:16:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1797866181; x=1798470981; darn=lists.openembedded.org;
        h=in-reply-to:references:to:from:subject:message-id:date:content-type
         :content-transfer-encoding:mime-version:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=94x4wyVerm/kpPLpY4H4lp+bgltZCmGv1IVUGEMASwo=;
        b=CweSaJAnSceH8Yd93e8rHLkbD+MVIKNBXfstwNr/p7dNGkcDyeTxNpHVnVN5kpUQh+
         sbDj7acyPjz1/Kc/x34qkmNB3xF0qaBHsoRjjgkd6kIa6m6RMHW7acHB8bywoObRYn4A
         aK5laVVyx6cz5BOWEyQER41tcPfxHpoQrbMHZJIc/3WNqqD2qfoCBL9Bj+NI1eAgvWDX
         VQpI/m3N8h+pbCVWAyEsYGeeHUcBZSNafojeOFjDgdL1KlI2GMPqtgTHEpiOfhFnYZxJ
         mFDoMseHcFBCob4o4taJcGJ2VvPDV11A8oOSdUgJlnRGEdT+eHWDoWpmq8F0CQqdPwOG
         Qb/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797866181; x=1798470981;
        h=in-reply-to:references:to:from:subject:message-id:date:content-type
         :content-transfer-encoding:mime-version:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=94x4wyVerm/kpPLpY4H4lp+bgltZCmGv1IVUGEMASwo=;
        b=qygM77V0YRH/n5ERP7qZyyLz9s7+brJudvSg9t+TIY++Zw3skAfrRmT/lAsKnWAOA3
         BiOk55WJvJPwtSCKsnnahD9Ybf+nXKLAv8ikEEo5ZH0gf6m3dGdrU30Fv//wWtzB0i60
         mUW9Zn31KI+TH2ygjbw2wvGtVXBxPl+lX1VG4BkCwp1p+YbqdMjdA2R6mfdYHIFDR9VN
         cUIGq2u8q7OUaXE/qkvcKpMw8zw57EoVRDEqrxhQ4LBW1cF0ST/kDSUd7rk/ZRjlmEXH
         mVmXpjFPZaFPn67UIWwA7d4WA96+VEYrwpMUOndKzCdocFf9WUc6gNIqUImglgaG52g+
         UjdQ==
X-Forwarded-Encrypted: i=1; AL+hErEv7Pm9sWzxFjAg2ZIkp503EsFvSy0tiDzx8LfMBmUlzHL0rvMUo9WFjImyancdLgAUhetmY9rm2HsGjY6bXCB9PA==@lists.openembedded.org
X-Gm-Message-State: AB4q+uFwPaxq48ZgCz6lIKAbXJDS7OeJUmXE/qdxIIoaaM8dkPF8e7b+
	H2k+5Owji5sRYTalK65QYS2R16ev/gLunck41lbqKw9e92/6g0Ahm2ulCE+MCBjdVEY6qmveljP
	LbRepbF4=
X-Gm-Gg: AZFdTZdButHpTzYqywMXgN55CJu9WRiUUSMyt8zKWUb+wQObkSbgzbKmfb8P9o+acKP
	uvUuRC/WckUF5yNms6pBOzRkKnBdXOPb+9gEVd+pvm1d34iLadbmjoeKBs1upTFTe6fLl66AHdb
	0SnR6n4e7nGlFWQ47P2hx5WFnfe5t+B/RlBgF54s5SjGU/O2r02C2ACjEixIE6XesZkxP4F8ArO
	tqt24/EiLO5Eu6TcFWXJ1SsRMTdFGeNr1Yu1oK6SHzWUW3SUGhdLXMrnK7dGbvtjUO2sIA3fses
	C8/hL1IQk2Bus80PnX7zt25ROlXkANOhOfmsEff+3ndE36SItOiT04jiw2odLCEUgBCh2gfxUH2
	3pxKPGVKkO8xe9agqhC0wnNiSF8Vc8oqbWtr+b/8+6rHS/zHA9ok4lVocEQtaG8LH1cMW80lULI
	+Qukq3RRcam2oGtvOVw5eQBwtvXVAS/kagj2ERPEVBJhfZXRPoAwy3kup7/3qFKdi9idmHoqk3J
	mRXQ8GIIIWTREBD9u+0scqxLIRtqFbvXCjip+U4Uj0HMkgXOHyH5ibYid5gksZimTKApxNBbWD3
	BlkB1E+uZ0SnX7zX3e6e/nSmPy6G+4bk1uTBH4UTHOPwv/fCuGc1txqi6df5n3LrvWa42OMonO/
	FpNPFjq7SEAZ71LNa1tdPV19gvie19rbtLO2gtaR+AAzuDY2z2cyAQtKYLNfKzKl9CX6x0g==
X-Received: by 2002:a05:600c:a085:b0:4bd:8751:8a59 with SMTP id 5b1f17b1804b1-4bdb2557a8dmr125282185e9.18.1797866181328;
        Mon, 21 Dec 2026 07:16:21 -0800 (PST)
Return-Path: <fabien.thomas@smile.fr>
Received: from localhost ([2a01:e0a:8cc:5b00:2270:efa7:7aaf:bcdc])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef902c4529sm14877217f8f.28.2026.12.21.07.16.20
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 07:16:20 -0800 (PST)
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 21 Dec 2026 16:16:20 +0100
Message-Id: <DNQIDDA0YCB2.139JSR4X6B0CB@smile.fr>
Subject: Re: [OE-core][scarthgap][PATCH] sudo: Security fix for
 CVE-2026-96512
From: "Fabien Thomas" <fabien.thomas@smile.fr>
To: <rsangam@mvista.com>, <openembedded-core@lists.openembedded.org>
X-Mailer: aerc 0.22.1
References: <20261130044832.224300-1-rsangam@mvista.com>
In-Reply-To: <20261130044832.224300-1-rsangam@mvista.com>
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 21 Dec 2026 15:16:29 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253481

On Mon Nov 30, 2026 at 5:48 AM CET, Rohini Sangam via openembedded-core wro=
te:
> Pick patch from [1] and [2] also mentioned at Debian tracker in [3]
>
> [1] https://github.com/sudo-project/sudo/commit/db669167ca599f2a94cd8a4c5=
fae9e473c81a2fd
> [2] https://github.com/sudo-project/sudo/commit/1820a349687522f51023d1ae5=
925125f59679a8c
> [3] https://security-tracker.debian.org/tracker/CVE-2026-96512
>
> Signed-off-by: Rohini Sangam <rsangam@mvista.com>
> ---
>  .../sudo/files/CVE-2026-96512-pre1.patch      | 73 ++++++++++++++++
>  .../sudo/files/CVE-2026-96512.patch           | 83 +++++++++++++++++++
>  meta/recipes-extended/sudo/sudo_1.9.17p2.bb   |  2 +
>  3 files changed, 158 insertions(+)
>  create mode 100644 meta/recipes-extended/sudo/files/CVE-2026-96512-pre1.=
patch
>  create mode 100644 meta/recipes-extended/sudo/files/CVE-2026-96512.patch

Hello Rohini,

Thanks for the patch. sudo is at the same version, 1.9.17p2, on all
branches (master, blacksail, wrynose and scarthgap), so they all need this
fix.=20

Could you please send it to master first, then to blacksail and wrynose.=20
So we can take it in scarthgap once the newer branches have it.

Regards,

--=20
Fabien Thomas
Smile ECS

