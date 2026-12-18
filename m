Received: from mail-qv1-f45.google.com (mail-qv1-f45.google.com [209.85.219.45])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.10984.1797601862789369444
 for <openembedded-core@lists.openembedded.org>;
 Fri, 18 Dec 2026 05:51:03 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@kudzu.us header.s=google header.b=aTv66i8T;
 spf=pass (domain: kudzu.us, ip: 209.85.219.45, mailfrom: jdmason@kudzu.us)
Received: by mail-qv1-f45.google.com with SMTP id 6a1803df08f44-920fed989b2so18124696d6.2
        for <openembedded-core@lists.openembedded.org>; Fri, 18 Dec 2026 05:51:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797601862; cv=none;
        d=google.com; s=arc-20260327;
        b=poJTcVnXYgiVwyfcuDIXPROS/wzxfK5NFht+qfbJQERo8NXKYYzl/iQ6qFJPaDsODi
         iEVDs54FdKgk2LaxPLUoH9nXhn4Hfpt/brP5u1QlyG+9bqybMsixPGw72bKDhla1Vwiw
         IIHZZSmcC6H+ERlF3oopOQJ7/tUQ3ySvVfPSlznbGdSkXepLbumdLInH9qamU43Z60eP
         uEKQjXRWVk3KuuyMPkBQbsaI17XjEoKMqjXlrDS72m8oXCyHHZXGgNaiORFp5CtNunAT
         uEuJYSnuRsRGgtnXmy6U2PIlbrDTrGnJ+JBSaxK0rB5+QxsKSCDYUNrCehb1US2SASfw
         aSmA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=FqmBe+kqEhpjTmyGybra7qfP4p+jwjWkwan3t07NqWY=;
        fh=JVqeuYXDsvWUxETAgxPjgy1DITIocPHMfpW+y9eJpfA=;
        b=ZIbZhU82rnlH7Fe+iuErSz2Zoxq+q4LhtPHMu7GclNjkkKOvOC6otsjRHOdUMDlOtk
         yHF49EzGysGmOe6ZAeTrEH0dhMrTK/KUwEj9jaHc/+d6WLDUG1x93Bb24phjbXuO3gIR
         tZuioBph0Q1Q0k9u3B+j04P7NFat8i4SdsWLqR7ooeZLsx2bzeqwmSq22GFEPTMZd8wB
         GpcyyBDEO9ioTalaX/vk9wPjX1lltJMDXO8P4zsjPj+JAITTiPGzUIZgy/pqwMlVXM3d
         QTNPja4oWtyCOKYa/1v9tlImSuFE9VuIVTkYdmsQyseE2XWI5RxqtRhNtwVg2t44a5ZK
         zGiA==;
        darn=lists.openembedded.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kudzu.us; s=google; t=1797601862; x=1798206662; darn=lists.openembedded.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FqmBe+kqEhpjTmyGybra7qfP4p+jwjWkwan3t07NqWY=;
        b=aTv66i8ToK2v9+3hVRg9Rysk0yy5DJyIg3acPoaMWRJHbCnqjqdoQjcu2OpsF3tqXP
         9MoukCsvE81UwoXz56Aj7bSFT38idMrKUzqnLNM7iFMLyhuRfPmxs1oJuh2w1ZeKd5M0
         d4BBfcmkCaVgm6bW7IClFPV11VN5T8qf4a7ImWr9r/uDYgmALnJzOhSAnV8ukf3dIHWs
         luSlLRC8JUQuTaSMgymEcF0GPdCTOt59z3iTOUxjbwF1nEzywJYTq2t/G8Onrx3FtJoG
         Vh0Am4xrseWWaigWs7Dq8Uz9jQ9ZvDomr39/0GOvB3Fz2MMU5X1hmQi1UhxmhY+B2svy
         nLbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797601862; x=1798206662;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FqmBe+kqEhpjTmyGybra7qfP4p+jwjWkwan3t07NqWY=;
        b=JwJG1hhEQB1WupKkeDIqsT/bgqB0Re0Bj657DY+u2CUNgH3WxZ4anyQEho57DY80ap
         yvNMG+AS9DUR3fjjUtsF4ZTvq7xlq8QlanS5IWhbG7QggtqGx+/ErHMUVESYpHYpRISG
         WIeCnkLgZUXXj7XNvc9cvjSBDr5qaPztQiwh33TX63ZnRK7nJ5rODEfugmUD/HxZzyfb
         1eFn5uETpuRPfjB5vjw6zZv1eV+6G66YgThE1WMRrsg+CGsK2JxAYSeL2LV69wrrf0Cm
         mVvxJxXLw7KG2YapGgMKJ22z/VWr+zu386LomXsoNRVdKMgzF6v5n/paQfm3lkTQQlP6
         4xXQ==
X-Forwarded-Encrypted: i=1; AL+hErGwqZe0pypCfsVsXNMo7Ab84csxW8hRTU0kZfg7ymOPQP3kisCmIMMlhpJrQJSrI60FwLrnD4VVSk+d9vQSVZUgzw==@lists.openembedded.org
X-Gm-Message-State: AB4q+uF/hKFmKX4243ejimX6sTKAfllI4R+irFgVLt1HWBjavW8b4q9Z
	p7vddqLhge2nN8zc4zO7ebC5Y3aGq3CPugxXOAWYJ5G8M9T2Lr5xABOQOcnbPssUESS6MEVzXLC
	nGjC+f37xIwAsuJFLsxDgdftLMqGOVD7NeeerZLUu
X-Gm-Gg: AZFdTZezjEpfBaKQJT0jMVIxcbJUGWLkCAqjYTte3LblX321a7xKpmJvi52wolcli7w
	msqlCI0RLhHPyhYxBcgZyzyl4qbr+m/j3xZx+/wGnIzRjCVS1k/hgI7jYMZ53mspyIgcbh1A8Xs
	HO3+1zxmxTmiZZCSPKo8CYkZxj7pJzH45H5OxrVZYgA8jE6hFm/YcB8CSX9CLFs3O+lUf+6qjG+
	O4J94WB9n6BU7pWEKt6RF+6glX0Sb6qztgTJ2lAAKAJ4QEdjSRFuLYFYKWgII6Hl3t78FaP5CW/
	6ik3ZFyA+tq3pjSu3gCFnvbTdwBVTcMQIcByOxBbarCvqRftfwMF13A/whRlIhdnnapYh6jGOXk
	0Ce+9FsWlDZAGpHF4y3AUeJyD2I4tt3wqBzSr3bnpw/VSN8rOeKiQSUqf0A==
X-Received: by 2002:a05:6214:2624:b0:924:3f3e:65e3 with SMTP id
 6a1803df08f44-924535e5d97mr100582876d6.46.1797601861730; Fri, 18 Dec 2026
 05:51:01 -0800 (PST)
MIME-Version: 1.0
References: <20261217095511.909837-1-nylon.chen@sifive.com>
 <ayPS_8ssrqPQLAio@nuoska> <CAHh=Yk-WSCvbBz0eu0Oczk0ZaSSpZTGqymtjbXwdWvNXuxTEXQ@mail.gmail.com>
 <18F24B6A6F4E5ADB.1106168@lists.openembedded.org> <ayTwFRw-eMmllIkv@nuoska>
In-Reply-To: <ayTwFRw-eMmllIkv@nuoska>
From: Jon Mason <jdmason@kudzu.us>
Date: Fri, 18 Dec 2026 08:50:49 -0500
X-Gm-Features: Aa3M54pGe-51rjEHGV_94FDAHfUr36-BNeBoiovhtjc2kU5m-sGxwrzizwDJvBQ
Message-ID: <CAPoiz9zGeWkZHrHZ1Bn5=kESymGa9NYMwgeEknQJr1BxxcGuOw@mail.gmail.com>
Subject: Re: [OE-core] [RFC PATCH 0/4] Move generic OP-TEE recipes from
 meta-arm to oe-core
To: mikko.rapeli@linaro.org
Cc: Nylon Chen <nylon.chen@sifive.com>, openembedded-core@lists.openembedded.org, 
	thomas.perrot@bootlin.com, ross.burton@arm.com, raj.khem@gmail.com, 
	quaresma.jose@gmail.com, meta-arm@lists.yoctoproject.org, 
	peter.lin@sifive.com, zong.li@sifive.com, greentime.hu@sifive.com, 
	michelangelo.desimone@sifive.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 18 Dec 2026 13:51:06 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253311

On Fri, Dec 18, 2026 at 3:34=E2=80=AFAM Mikko Rapeli via openembedded-core
<mikko.rapeli=3Dlinaro.org@lists.openembedded.org> wrote:
>
> Hi,
>
> On Fri, Dec 18, 2026 at 10:21:57AM +0200, Mikko Rapeli via openembedded-c=
ore wrote:
> > On Fri, Dec 18, 2026 at 10:19:47AM +0800, Nylon Chen wrote:
> > > Hi Mikko,
> > > Thanks for the detailed suggestions. I agree these are valuable, and =
I
> > > would like to keep them out of the current series so that v2 review
> > > can stay focused on the restructuring Jose asked for.
> > > My proposal is to handle them as follow-up series after v2 lands:
> > >
> > > - Series A: porting the oeqa runtime wrapper for optee-test, plus a
> > > selftest that builds the same configuration as qemuarm64-secureboot
> > > and runs optee-test via oeqa on qemuarm64 (with other architectures
> > > able to follow the same pattern).
> > >
> > > - Series B: the optee-ftpm recipe and its matching oeqa runtime test.
> > > Would this work for you? I would also appreciate the meta-arm
> > > maintainers' view on the maintenance burden of this build and test
> > > setup, as it will help shape Series A and B.
> >
> > Sure, these are ok for me. But I have gotten the impression that
> > recipes can only be added to oe-core if they are covered by active
> > build configurations with tests. I guess Richard decides on this.
> > Maybe this could also be codified in oe-core README.md.
> >
> > Options are to include OP-TEE in default build configs for qemu machine=
s,
> > maybe not such a good idea, or to separate the config and tests into a =
selftest,
> > though usually these are for bbclasses. Maybe this is an exception sinc=
e the recipe
> > and its tests span from boot firmware to kernel and userspace and all o=
f these need
> > to work together.
>
> Or another idea could be to provide qemuarm64-secureboot type machine con=
figuration
> with OP-TEE in meta-yocto with tests to match the full stack.
>
> For genericarm64 machine in meta-yocto, we have already enabled OP-TEE an=
d RPMB support in
> linux-yocto kernel config but the oe-core/meta-yocto builds and images ar=
e missing
> optee-client and optee-test and the oeqa runtime tests to verify the stac=
k. And major
> limitation is that genericarm64 does not build the boot firmware. That is=
 supposed to
> be on HW already, possibly with OP-TEE. And sadly OP-TEE tests are very s=
pecific
> the exact version version of OP-TEE in firmware so it's hard to get tests=
 passing
> on different versions of OP-TEE in firmware of various boards.

Even worse, no one is actively running them as a part of CI because
they take anywhere from 30 mins to 2 hours, depending on the (virtual)
platform.

Putting qemuarm64-secureboot in meta-yocto (or really anywhere outside
of meta-arm) is going to be painful because that will require
including meta-arm for Trusted Firmware A, and I think this would be a
deal breaker for RP (but I'll let him say that).  Really, anything Arm
is going to need tf-a.

Would the AB be free to do occasional runs of optee tests if it were added?

Thanks,
Jon

> There are issues, but I have nothing against including OP-TEE in oe-core.
>
> Cheers,
>
> -Mikko
>
> -=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-
> Links: You receive all messages sent to this group.
> View/Reply Online (#253267): https://lists.openembedded.org/g/openembedde=
d-core/message/253267
> Mute This Topic: https://lists.openembedded.org/mt/122806017/3616920
> Group Owner: openembedded-core+owner@lists.openembedded.org
> Unsubscribe: https://lists.openembedded.org/g/openembedded-core/unsub [jd=
mason@kudzu.us]
> -=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-
>
