Received: from mail-lf1-f54.google.com (mail-lf1-f54.google.com [209.85.167.54])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.6735.1797582874051385011
 for <openembedded-core@lists.openembedded.org>;
 Fri, 18 Dec 2026 00:34:34 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@linaro.org header.s=google header.b=seGs49IS;
 spf=pass (domain: linaro.org, ip: 209.85.167.54, mailfrom: mikko.rapeli@linaro.org)
Received: by mail-lf1-f54.google.com with SMTP id 2adb3069b0e04-5c3a343c47bso1083821e87.1
        for <openembedded-core@lists.openembedded.org>; Fri, 18 Dec 2026 00:34:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797582872; x=1798187672; darn=lists.openembedded.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:to:from:date:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qiGBr8XVMKZLcvWSLBMUH0qi6yRCJgBK0hKhCgX9U7s=;
        b=seGs49ISl2W96pPDpHCY3plBMUgi+8IkHZVZuT0fDkdLCa7iPNcVmmAYmuKpCek4H2
         HBLgz49CTO5OEi6QEkSndnZ3fxP7OTu9766OqcNQKmD7Upkmu5SxP4y7KYHXGtGzfJYO
         OZLU6gOfWQkpyw6niTXu7MPNA2U2B2A+/7t3A93VKjM3jA+lEBChbikc3NDgV0sChoeJ
         bUqAw+2KDUS38Tkalqe5DnBBt6NWy7xxnm/oPVtqZCRcp2YKy/63Doly+XlEvVRtQI0z
         cXv+fLRtygkGTWdOZFJTDmOygWR80kcAsNujvaheXc5t71xRXrzmlJ6irsBcbADa0D6/
         X2lw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797582872; x=1798187672;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qiGBr8XVMKZLcvWSLBMUH0qi6yRCJgBK0hKhCgX9U7s=;
        b=0p+4GexMU4cbk+HrcKj9yL1LuDQkqoVj6Q9zFs2tDtJBcLdAyaYvSoXxytvEDfLbiG
         C+Y3s+gu9pddsgpE9zLT33jSsJBRh0kOSqDSecwPB+lG8Nk5JZV06yAMZuOPTwQ0bg4m
         3SoZbG7dyMK/G1Odb37GnEqdzR1kI2ae+gctc3ZD+yeeSZnNXVLxFb1joIH2uowc0+g0
         OPqBz6kQdFlW6Ikumx84pso3TDCTYYG9ER861REWCh8+YHIW+mdSyPSWa5OojtJCPJuF
         PwoZUsck471xkKqqygjPovat5a4r4GOsbgTexGIIwD2CWbq09c6vtWr8lz3mSMvM9uct
         DPfw==
X-Forwarded-Encrypted: i=1; AL+hErHJ3N9N1GgSArKB5CaC9s78xl1CvP8sbsYXqAtV9sbrEvCd0fFd7M2CtKMt4uycbgMzeI+xIIGWMRP0rJcCewFlyA==@lists.openembedded.org
X-Gm-Message-State: AB4q+uGi/C5gGI3C7uRQ22L1qHC03x/Q0VqTqtCihJpvPZ9gbQaflly1
	W05iNpuIIX6usPpGo1cY0A1E+1YHX+l9Tl2zipAdFueeHO7fkHBQgeiGUM3jHv4vBnE=
X-Gm-Gg: AZFdTZexRM/IIUEYrLIYph/1PaIHRxUZcQ8gOz/EEIwClcA2vp1fUPaqCFwi3YI1BQP
	qZXSwcEYQH739OpPa1a2kDOd5wPpq6IFCgs3c4Z4j1ecJro8QM5Gxppg/b2zT61hF30mV6RgRVC
	7YXQY43kMd/gCU/F3bdOWXi6JhbHKcd9aOa3IdNh64Dxoq5VByPko/ZLwLKmDwowHjZ3TWrVfNN
	ZsAhuHkXQFrd9pltM3I6TMHHL3pVRdS16QL4kvbyYOINO2SzEjqcb2ooAL6rJK31dV1dOu4X/tt
	jO7Wm1Kn+9RI2FWwNAUvTxrRg4ONSuNGJdndmFWUwRTaanlk2WskGQLejnjGTQVgsgUK5mj1Txa
	0aClJ8qkM5cFW5v3IDa6Wsc/STSBawlgc8wBWnsQLbJJHKIGHubcqC+LNGlwi6EHy8UNDG3Cz8h
	6t4qEYDeneP/mTKzWwacPXCxawZ2MooH4zI4NNtboBaldHQMnJG36k6dQ6KPMe3EXELzQ68RtWH
	6vRjWbm/k5GDVkpLnPe0vcNTw3i0YLNmhi0Oeh4PmjIw17A+y4dC13HP7imysCa/3sHPa6OrTms
	CdY9pbG+X9NIivZ2lDjzK2HdeA1YeL7WZ7eA3+oN/2i8/WrJKxF2SOKnDsIpatZ9nar9wibXff5
	fFQ==
X-Received: by 2002:a05:6512:33d1:b0:5c3:a142:baa2 with SMTP id 2adb3069b0e04-5c55ad8b92fmr1141844e87.14.1797582871898;
        Fri, 18 Dec 2026 00:34:31 -0800 (PST)
Return-Path: <mikko.rapeli@linaro.org>
Received: from nuoska (78-27-71-225.bb.dnainternet.fi. [78.27.71.225])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54043d4e3sm2299572e87.75.2026.12.18.00.34.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 00:34:31 -0800 (PST)
Date: Fri, 18 Dec 2026 10:34:29 +0200
From: Mikko Rapeli <mikko.rapeli@linaro.org>
To: Nylon Chen <nylon.chen@sifive.com>,
	openembedded-core@lists.openembedded.org, thomas.perrot@bootlin.com,
	ross.burton@arm.com, raj.khem@gmail.com, quaresma.jose@gmail.com,
	meta-arm@lists.yoctoproject.org, peter.lin@sifive.com,
	zong.li@sifive.com, greentime.hu@sifive.com,
	michelangelo.desimone@sifive.com
Subject: Re: [OE-core] [RFC PATCH 0/4] Move generic OP-TEE recipes from
 meta-arm to oe-core
Message-ID: <ayTwFRw-eMmllIkv@nuoska>
References: <20261217095511.909837-1-nylon.chen@sifive.com>
 <ayPS_8ssrqPQLAio@nuoska>
 <CAHh=Yk-WSCvbBz0eu0Oczk0ZaSSpZTGqymtjbXwdWvNXuxTEXQ@mail.gmail.com>
 <18F24B6A6F4E5ADB.1106168@lists.openembedded.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <18F24B6A6F4E5ADB.1106168@lists.openembedded.org>
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 18 Dec 2026 08:34:42 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253267

Hi,

On Fri, Dec 18, 2026 at 10:21:57AM +0200, Mikko Rapeli via openembedded-core wrote:
> On Fri, Dec 18, 2026 at 10:19:47AM +0800, Nylon Chen wrote:
> > Hi Mikko,
> > Thanks for the detailed suggestions. I agree these are valuable, and I
> > would like to keep them out of the current series so that v2 review
> > can stay focused on the restructuring Jose asked for.
> > My proposal is to handle them as follow-up series after v2 lands:
> > 
> > - Series A: porting the oeqa runtime wrapper for optee-test, plus a
> > selftest that builds the same configuration as qemuarm64-secureboot
> > and runs optee-test via oeqa on qemuarm64 (with other architectures
> > able to follow the same pattern).
> > 
> > - Series B: the optee-ftpm recipe and its matching oeqa runtime test.
> > Would this work for you? I would also appreciate the meta-arm
> > maintainers' view on the maintenance burden of this build and test
> > setup, as it will help shape Series A and B.
> 
> Sure, these are ok for me. But I have gotten the impression that
> recipes can only be added to oe-core if they are covered by active
> build configurations with tests. I guess Richard decides on this.
> Maybe this could also be codified in oe-core README.md.
> 
> Options are to include OP-TEE in default build configs for qemu machines,
> maybe not such a good idea, or to separate the config and tests into a selftest,
> though usually these are for bbclasses. Maybe this is an exception since the recipe
> and its tests span from boot firmware to kernel and userspace and all of these need
> to work together.

Or another idea could be to provide qemuarm64-secureboot type machine configuration
with OP-TEE in meta-yocto with tests to match the full stack.

For genericarm64 machine in meta-yocto, we have already enabled OP-TEE and RPMB support in
linux-yocto kernel config but the oe-core/meta-yocto builds and images are missing
optee-client and optee-test and the oeqa runtime tests to verify the stack. And major
limitation is that genericarm64 does not build the boot firmware. That is supposed to
be on HW already, possibly with OP-TEE. And sadly OP-TEE tests are very specific
the exact version version of OP-TEE in firmware so it's hard to get tests passing
on different versions of OP-TEE in firmware of various boards.

There are issues, but I have nothing against including OP-TEE in oe-core.

Cheers,

-Mikko
