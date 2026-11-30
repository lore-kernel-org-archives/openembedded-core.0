Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.35758.1796055455876448861
 for <openembedded-core@lists.openembedded.org>;
 Mon, 30 Nov 2026 08:17:36 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=FSyiAmto;
 spf=pass (domain: smile.fr, ip: 209.85.208.54, mailfrom: yoann.congal@smile.fr)
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6b87a240de3so13355084a12.1
        for <openembedded-core@lists.openembedded.org>; Mon, 30 Nov 2026 08:17:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1796055454; x=1796660254; darn=lists.openembedded.org;
        h=in-reply-to:references:from:subject:to:message-id:date:content-type
         :content-transfer-encoding:mime-version:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=f2uDR3Kcv39n04GuauSGR0poDph0sW8QMKII/XLQRgA=;
        b=FSyiAmtoojMrzhK7BHGM8nReAnvz3MwseR7nmM0MH3jH/RWnj1fzA8L7AM2GWvv3/N
         lIJX1ZU0Q3RwmDw/t4o6t2nU6hfetgcUomqxYBReF74rDACFYi0lZSFPqZL7f5XkEUo6
         4bN490Kq1R32Q9Uo/KUNp855/GHznurVrPpBeAJuxlE5kf8YqIEyIFMo6W2Vglw0a1Fu
         7kULVZ5jlopvzPv4Ckq2dpcvlMTZDzfJsi8pazCXIJ/HEc6tIppJDY2AUAkUGG4nd/bt
         SOG9bpVzH+ickVKEDyVVcVhqYf8Jn3fdbJyDJce7YuOAHmQpM/RtaiItYYz6Pg11wjbs
         kVcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796055454; x=1796660254;
        h=in-reply-to:references:from:subject:to:message-id:date:content-type
         :content-transfer-encoding:mime-version:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=f2uDR3Kcv39n04GuauSGR0poDph0sW8QMKII/XLQRgA=;
        b=SlWZ0+mbXaY9lkh9hao0zppsLjJIq/CI/FCIe7lX1TLitv2dEw+BLa2OOaAOzw28nS
         04jlwYdLIhNxPNzL6/Khqt5Z0LRQp44DDjkHv9WQxc8D2urVjJ08HTzqYXy241wD3GHh
         mtmJLamIqn6GiAqlEd5JYFYB6pdkfyGQfFuMUjVL1vz3pEiHk1e1ILPu6IqIVUdKkVlK
         WAY20xh7yaL5867GR+vOrlP8lk9mNNMowGXe63Sfs7rDFl0Hw8Rq5XYm3sN17bLDtzAb
         CNXQbiUSGiK655R6Nz6kUCnECrb1B2gFmD8d2nWlxTAZ5d0QrRD0W1lyNL4+41RxjMGK
         qbSw==
X-Forwarded-Encrypted: i=1; AL+hErFWnaqLcK2qd5anwH53QpdsM0PIkbkAbn7VeVvr3At0EEwIxFJjJddqyckfSim474aUdPpQXCmKYADs7SG9wsrzAQ==@lists.openembedded.org
X-Gm-Message-State: APuU4Z9AakPA0pZRNLAuCu7ywIldkLWp3xe0Fp2adEoyiMIOcDCFYAnF
	Ew0L1pVJWJM9AjvFXromi8QIvpE8H59s+YqySdkEj8WkOaq3Xd8ZGK4o/rYEauD8Pm4=
X-Gm-Gg: AZFdTZdraNG6YX5XLiq1QBMBOX3ex5DhbbzjWz1haf1Mj2+MjOJ707KsI1rJbQhxUxK
	cUomS16my4O1AcAeu6wkm0gTkjPRE7o2KE8zAfHVoZffh5PQjJnvXqu9knpGKvRgM/x+2zmNF2q
	CbTg20unPW0kVV/XSA4xupOJwa4x//Qsyi6Fvkt2eYOJlUQuQ/BMzn2ATVWWcisLnZKnLR+b9Fv
	MIsiiW/SfpvWnWr//s4cpm87ttv7/OXkyZYWFuE21VQfWLHjkRvBbdtDVFdLh6dhXHtGV9PfCk7
	JlP/BUEAjpU9M4NQ2em48qekxvXnmWXxl/UPLzEBYQVqPmOlyQ/wGva/VFDtQdy+gtbxNonLr0N
	ZLwYCLWvm0fU9iMlYaS6xE5x1klg/BsM9s6nOkST1H5foe2OjmElwL2Vy15grmOvN/Yr4LT2tHk
	d6Skz4tUuDxQVmOKs730uO+4wjOKL8Sn9+plBuRcKRtC4mLNnAi2leXwOcxeIfTorWkiSxWJzBf
	+PRkehJfLzmoeEnslQlIOyH+7pJAsYdQDouVcPWuf5wwKIsAObBTTYEYw+11RnepelOcSdaPI3D
	kxDWIaSq9oLwgTYZay6LGBGgtv50Q6Md2csURUy6BSIGoSoPvmoXE1yfjscP4vJJRjAWOz05oI4
	8qv39f8/bl37HFGA=
X-Received: by 2002:aa7:d841:0:b0:6b4:2aa6:2bf7 with SMTP id 4fb4d7f45d1cf-6ba37e69ccamr17309682a12.17.1796055453829;
        Mon, 30 Nov 2026 08:17:33 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from localhost (static-css-ccs-204145.business.bouyguestelecom.com. [176.157.204.145])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab5ffcad11sm63690403f8f.0.2026.11.30.08.17.32
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 08:17:32 -0800 (PST)
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 30 Nov 2026 17:17:32 +0100
Message-Id: <DN8OIS8RCU9X.1XWVUD981O2OP@smile.fr>
To: <qa-build-notification@lists.yoctoproject.org>, "Yocto-mailing-list"
 <yocto@lists.yoctoproject.org>, "OE-Core ML"
 <openembedded-core@lists.openembedded.org>, "Pokybuild User"
 <pokybuild@yoctoproject.org>
Subject: Re: [qa-build-notification] QA notification for completed
 autobuilder build (yocto-6.0.5.rc1)
From: "Yoann Congal" <yoann.congal@smile.fr>
X-Mailer: aerc 0.20.0
References: <010101a1f96f774d-78432ac4-7ac8-4131-a918-627d037a8112-000000@us-west-2.amazonses.com> <DS4PR11MB3523032CAEB6877482D11BD525F4432@DS4PR11MB352303.namprd11.prod.outlook.com> <SA3PR11MB9174907BC981F85BEBE4106570F44E2@SA3PR11MB917490.namprd11.prod.outlook.com>
In-Reply-To: <SA3PR11MB9174907BC981F85BEBE4106570F44E2@SA3PR11MB917490.namprd11.prod.outlook.com>
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 30 Nov 2026 16:17:38 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251626

On Mon Nov 30, 2026 at 12:29 PM CET, Debal via qa-build-notification Ghosh =
wrote:
> Hi All,
>
> QA for yocto-6.0.5.rc1 is completed. This is the full report for this rel=
ease:=20
> https://git.yoctoproject.org/yocto-testresults-contrib/tree/?h=3Dintel-yo=
cto-testresults
>
> =3D=3D=3D=3D=3D=3D=3D Summary =3D=3D=3D=3D=3D=3D=3D=3D
> No high milestone defects.
>
> No new issue found.

Highlighted commits for this release:
* dropbear: add follow-up patches for CVE-2019-6111:
  `scp -r host:dir <existing dir>` now errors instead of doing something
  that could be exploited.
* python3-urllib3: Fix CVE-2026-97687: May throw a new warning in a configu=
ration that will be unsupported in futur release.=20
  User code will keep working but change might be needed to avoid the
  warning.
* rsync upgrade 3.4.1 -> 3.5.1: This is an exception to the stable rules
  to handle the otherwise very difficult to patch CVEs.

Regards,


> Thanks,
> Debal Ghosh
>
> -----Original Message-----
> From: Ghosh, Debal=20
> Sent: 25 November 2026 20:42
> To: qa-build-notification@lists.yoctoproject.org; Yocto-mailing-list <yoc=
to@lists.yoctoproject.org>; OE-Core ML <openembedded-core@lists.openembedde=
d.org>; Pokybuild User <pokybuild@yoctoproject.org>
> Subject: RE: [qa-build-notification] QA notification for completed autobu=
ilder build (yocto-6.0.5.rc1)
>
> Hi all,
>
> Intel YP QA is planning for QA execution for YP build yocto-6.0.5.rc1. We=
 are planning to execute the following tests for this cycle:
>
> OEQA-manual tests for following module:
>
> OE-Core
> BSP-hw
>
> Runtime auto test for following platforms:
>
> Alder Lake
> Amston Lake
> Arrow Lake
> Bartlett Lake-S
> Meteor Lake
> Raptor Lake
>
> ETA for completion: 27/11/2026.
>
> Best regards,
> Debal Ghosh
>
> -----Original Message-----
> From: Pokybuild User via qa-build-notification <pokybuild=3Dyoctoproject.=
org@lists.yoctoproject.org>=20
> Sent: 20 November 2026 20:20
> To: yocto@lists.yoctoproject.org
> Cc: qa-build-notification@lists.yoctoproject.org
> Subject: [qa-build-notification] QA notification for completed autobuilde=
r build (yocto-6.0.5.rc1)
>
>
>     A build flagged for QA (yocto-6.0.5.rc1) was completed on the autobui=
lder and is available at:
>
>
>         https://valkyrie.yocto.io/pub/releases/yocto-6.0.5.rc1
>
>
>     Build URL: https://autobuilder.yoctoproject.org/valkyrie/#/builders/2=
9/builds/5161
>
>     Build hash information:=20
>
>     bitbake: 6e260eb6ab1631607ea414d9ff8ede1155faa5d9
> meta-agl: f5bae8295caf377908099079d810321d3acc2463
> meta-arm: 673e8d7c5dcd14de58092eb73e6ecc5eee5c1735
> meta-aws: a498da240af9a9c80a8a3d4bd494c2e12165c74e
> meta-clang: ef0d22f21910a0c30c967eeb17d8f209806e2d81
> meta-intel: fcd2544222aa8e2f6caf100b854971cf1618a8fe
> meta-mingw: 5876c193da3ad86b5e23012374b5350e49b0c755
> meta-openembedded: c0fcd7cca3760ef24e087ac4a31b8f357cb204da
> meta-qcom: baecdeaf8f7fed25f553d4cc8f6ee554f548c6b6
> meta-virtualization: f27e2594ab43f4e596eb8e287e7e446ef4064810
> meta-yocto: e941c69844c28fc40c4f149251f7281207525abe
> mixin-wrynose-linux-firmware: d0fd372d1da9cacca04585f7a1b088fdfb32b77e
> oecore: 16a03ed6c2db2fa1d7edac4f288a74958a00eb9f
> yocto-docs: a361ccfc75eb853805e5acd4ab32b439f6d0af06
>
>
>    =20
> This is an automated message from the Yocto Project Autobuilder
> Git: git://git.yoctoproject.org/yocto-autobuilder2
> Email: richard.purdie@linuxfoundation.org
>
>
>     =20
>
>
>
>
>
>
>
> -=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-
> Links: You receive all messages sent to this group.
> View/Reply Online (#772): https://lists.yoctoproject.org/g/qa-build-notif=
ication/message/772
> Mute This Topic: https://lists.yoctoproject.org/mt/122367495/4316185
> Group Owner: qa-build-notification+owner@lists.yoctoproject.org
> Unsubscribe: https://lists.yoctoproject.org/g/qa-build-notification/leave=
/14721440/4316185/830777862/xyzzy [yoann.congal@smile.fr]
> -=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-


--=20
Yoann Congal
Smile ECS

