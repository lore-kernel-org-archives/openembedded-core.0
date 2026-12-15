Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.4419.1797365096336435073
 for <openembedded-core@lists.openembedded.org>;
 Tue, 15 Dec 2026 12:04:57 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@linuxfoundation.org header.s=google header.b=X/DzomCq;
 spf=pass (domain: linuxfoundation.org, ip: 209.85.221.43, mailfrom: richard.purdie@linuxfoundation.org)
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4ac109a8a12so872800f8f.3
        for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 12:04:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1797365095; x=1797969895; darn=lists.openembedded.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:to:from:subject:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Fg+qxVPh6B48ZuIHjaJnRp7R6cJ9k+wxobemLQqHaIk=;
        b=X/DzomCqcY3tV/iYaQiaSO6JSKn/ainNRwfFdoR8hUm4LtBbI2MQgHyjihMfcnjAt4
         /8fjgiqwsPAwYnOH9WWqW7dcscOaSA3vq5ho5/EXVUdkRRftd1sBrnsTTraF1VpNIGFe
         XgTXZNuONPXuwMOkZt4rXIvCzjEJ7beBl9xos=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797365095; x=1797969895;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Fg+qxVPh6B48ZuIHjaJnRp7R6cJ9k+wxobemLQqHaIk=;
        b=RCKc0rfTwXaexmlaRxfTC1kpdbfZIia8ozgxbznl+8NF8aQX94sMSe+cSjl11xDQ+1
         Pf8ihOOZi9AGqCWXQ+XB/viMPhDM4XV6v/Acnu7Xs1PZI48NIvySh6POFtRvvbl8h8x1
         tOH1E+facfgO9C8qBN20TwGvYfjiVBNSsbIeN/iQOiiPv353wt7BTq8yGvYvjNlMlv+s
         JI7ETkuxMXHhtqzVueZVWbz64KbFSVAibmREo/ZfJ0yztYJGxPQY/ERiNl3DeOcigwrq
         mVMZS8G2mB6Ut5CHHGTOSygB8U5Sn97QM7cKFQWg7umBiXDDUybyOyeK3J+akKSBH2Sr
         lLtA==
X-Forwarded-Encrypted: i=1; AL+hErGzgjYXpcJm6e8FT+QnHkH2vT0RbyS88PP6veZnOJPA0qmOLYaExZVuJcLTdgkOOtZ56ZnIpiEd+U4YyJkuSV9Gww==@lists.openembedded.org
X-Gm-Message-State: AB4q+uGaa21i7M0ZnVbRgj5+4bJF1qgQ0Gh8obpT0sASs1Be1IK2yS19
	WckFXRqfreR59DUr/SRKwSGJ5jR0qv7ZmFRNSBECQuj0ckxXvzXz/0Ae+7WJTiMJ6F4=
X-Gm-Gg: AZFdTZdxhku8UTO7ir908pR3NXfkaTIYBdlaC4JEPQXJlWmGomvXIOj4YB2Iyo2uvhB
	8J+oc1BHBfR/B+B/sl6X1A1JrYZ0E2QCEk13x3sBMWGxGJ9mKO10L7kGrMrJYwa7RwoWhj5vmIy
	LB+4D2aePvwpYaAx5DNjaUi/SM7ZBei6wwo826XftVyydyEl5A3g4gG9fGT7zdov9rDZHRY6/qZ
	zH4rMysUIK74QLH5XhuHbFQjVAid3NU+69+hhCxn2bQteU6RjPvGMw0fQqMsU4bxy7FFz+23IC1
	6EvX1PFnodi6e+HSDgGgJwvFgf5aUDmmxQ/PIcaKA5iw2yQiWRXqLTHGxRzsUPka0qpdCcwAI95
	/Q7d44R/WZGsAzImLpjs7s1bQvrN3ObjEQqGYmZKLNWv8sW5VNaPjuyEdUzFGhW/NHYnog+SXVe
	i0Tq6IlNgeVQOxKXgz/nZITUAcsS0EJbXbuDLg+RbukdnVv6/umy3gjw+fr8H9kxln0Dw6qA2Wu
	+KirYMJUeAaFwxPzNIUSXHzLZ1SAIPYm/hNm1NNTOfwzlrNeUA3xIWqkPaia8L5bOUTuj7NZX2r
	3BBsSHR2bvXA17dpfUTw2N4PVVuL3Do87Ayj8JZun9QoBOOWEqcKvf3IgJmRCIOi3bbmIt8+rtB
	jlfDHpY/GVcuDmYDrZw==
X-Received: by 2002:a5d:5947:0:b0:4a6:bc53:2478 with SMTP id ffacd0b85a97d-4ea5b993b57mr499840f8f.13.1797365094561;
        Tue, 15 Dec 2026 12:04:54 -0800 (PST)
Return-Path: <richard.purdie@linuxfoundation.org>
Received: from ?IPv6:2001:8b0:aba:5f3c:7b7f:e569:642c:d475? ([2001:8b0:aba:5f3c:7b7f:e569:642c:d475])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c327a1dsm626532f8f.34.2026.12.15.12.04.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 12:04:53 -0800 (PST)
Message-ID: <102d03f8d40978c901b37eb91a2ac2b9220165d7.camel@linuxfoundation.org>
Subject: Re: [Openembedded-architecture] [bitbake-devel] Boolean values
 changes merged
From: Richard Purdie <richard.purdie@linuxfoundation.org>
To: Peter Kjellerstedt <peter.kjellerstedt@axis.com>, bitbake-devel
	 <bitbake-devel@lists.openembedded.org>, openembedded-core
	 <openembedded-core@lists.openembedded.org>, openembedded-architecture
	 <openembedded-architecture@lists.openembedded.org>
Date: Tue, 15 Dec 2026 20:04:51 +0000
In-Reply-To: <DB5PR02MB102135728D67DD4E4E1D7A1D8EF5F2@DB5PR02MB10213.eurprd02.prod.outlook.com>
References: <18F1420D6258DCE6.537320@lists.openembedded.org>
	 <7fb2ec22cb5839f0ec82f8ba811537924f9890f3.camel@linuxfoundation.org>
	 <DB5PR02MB102135728D67DD4E4E1D7A1D8EF5F2@DB5PR02MB10213.eurprd02.prod.outlook.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-10build1 
MIME-Version: 1.0
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 20:05:03 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252946

On Tue, 2026-12-15 at 18:56 +0000, Peter Kjellerstedt wrote:
> > -----Original Message-----
> > From: Richard Purdie via openembedded-architecture
> > <richard.purdie=3Dlinuxfoundation.org@lists.openembedded.org>
> > Sent: den 15 december 2026 13:17
> > To: bitbake-devel <bitbake-devel@lists.openembedded.org>;
> > openembedded-core <openembedded-core@lists.openembedded.org>;
> > openembedded-architecture
> > <openembedded-architecture@lists.openembedded.org>
> > Subject: Re: [Openembedded-architecture] [bitbake-devel] Boolean
> > values changes merged
> >=20
> > On Mon, 2026-12-14 at 23:19 +0000, Richard Purdie via bitbake-devel
> > wrote:
> > > I just wanted to let people know, I merged the boolean type
> > > support
> > > into bitbake and updated OE-Core to use boolean values in many
> > > places.
> > >=20
> > > It has been under discussion for a while, things felt ready. I
> > > wanted
> > > to do it now, before we get any closer to the holidays, rather
> > > than
> > > wait and then have to defer until January.
> > >=20
> > > I also wanted to keep it close to the layer changes, we may as
> > > well
> > > migrate these things together.
> > >=20
> > > The biggest impact is on task flags like nostamp and noexec.
> > > Hopefully
> > > things shouldn't be too hard to convert and core had the
> > > significant
> > > share of references. I did send migration patches for meta-
> > > openembedded
> > > and meta-virtualization since I had them from testing.
> >=20
> > I have a few extra changes I think we need to make, probably
> > EXCLUDE_FROM_WORLD will have the most impact but I think we should
> > also
> > get it done now. I'll send these shortly.
> >=20
> > I was was asked for and agree a list of the changed variables would
> > be
> > useful. As things stand, I have changed or plan to change:
> >=20
> > BitBake
> >=20
> > BB_GENERATE_MIRROR_TARBALLS, BB_GENERATE_SHALLOW_TARBALLS
> > BB_LOG_HOST_STAT_ON_FAILURE, BB_LOG_HOST_STAT_ON_INTERVAL
> > EXCLUDE_FROM_WORLD
> >=20
> > BitBake Flags
> >=20
> > [noexec], [nostamp], [fakeroot], [manualfakeroot], [network],
> > [selfstamp], [quieterrors]
> > [func], [python], [task], [export], [unexport]
> >=20
> > OE-Core: build behaviour
> >=20
> > CCACHE_DISABLE, CLEANBROKEN, DEBUG_BUILD
> > INHIBIT_DEFAULT_DEPS, INHIBIT_PACKAGE_DEBUG_SPLIT,
> > INHIBIT_SYSROOT_STRIP
> > SSTATE_SKIP_CREATION, SSTATE_VERIFY_SIG
> > LICENSE_CREATE_PACKAGE, NPM_INSTALL_DEV,
> > SBOM_CVE_CHECK_SHOW_WARNINGS
> > UPSTREAM_CHECK_COMMITS, UPSTREAM_VERSION_UNKNOWN
> >=20
> > OE-Core: features
> >=20
> > GI_DATA_ENABLED, GIDOCGEN_ENABLED, GTKDOC_ENABLED,
> > EXEWRAPPER_ENABLED,
> > ENABLE_WIDEC, KCONFIG_CONFIG_ENABLE_MENUCONFIG,
> > OVERLAYFS_ETC_CREATE_MOUNT_DIRS, OVERLAYFS_ETC_EXPOSE_LOWER,
> > OVERLAYFS_ETC_USE_ORIG_INIT_NAME
> >=20
> > OE-Core: kernel, U-Boot and FIT
> >=20
> > KERNEL_DEBUG, KERNEL_DTBVENDORED, INITRAMFS_IMAGE_BUNDLE
> > UBOOT_SIGN_ENABLE, UBOOT_INITIAL_ENV_BINARY,
> > UBOOT_INITIAL_ENV_BINARY_REDUND, FIT_KERNEL_SIGN_ENABLE,
> > FIT_SIGN_INDIVIDUAL
> >=20
> > OE-Core: testing
> >=20
> > TESTIMAGE_AUTO, QEMU_USE_KVM, PTEST_EXPECT_FAILURE
> >=20
> >=20
> > and since we live in this brave new AI world, Claude suggests the
> > following to find potential references that need fixing!
> >=20
> > VARS=3D'BB_GENERATE_MIRROR_TARBALLS|BB_GENERATE_SHALLOW_TARBALLS|BB_L
> > OG_HOST_STAT_ON_FAILURE|BB_LOG_HOST_STAT_ON_INTERVAL|CCACHE_DISABLE
> > |CLEANBROKEN|DEBUG_BUILD|ENABLE_WIDEC|EXCLUDE_FROM_WORLD|EXEWRAPPER
> > _ENABLED|FIT_KERNEL_SIGN_ENABLE|FIT_SIGN_INDIVIDUAL|GIDOCGEN_ENABLE
> > D|GI_DATA_ENABLED|GTKDOC_ENABLED|INHIBIT_DEFAULT_DEPS|INHIBIT_PACKA
> > GE_DEBUG_SPLIT|INHIBIT_SYSROOT_STRIP|INITRAMFS_IMAGE_BUNDLE|KCONFIG
> > _CONFIG_ENABLE_MENUCONFIG|KERNEL_DEBUG|KERNEL_DTBVENDORED|LICENSE_C
> > REATE_PACKAGE|NPM_INSTALL_DEV|OVERLAYFS_ETC_CREATE_MOUNT_DIRS|OVERL
> > AYFS_ETC_EXPOSE_LOWER|OVERLAYFS_ETC_USE_ORIG_INIT_NAME|PTEST_EXPECT
> > _FAILURE|QEMU_USE_KVM|SBOM_CVE_CHECK_SHOW_WARNINGS|SSTATE_SKIP_CREA
> > TION|SSTATE_VERIFY_SIG|TESTIMAGE_AUTO|UBOOT_INITIAL_ENV_BINARY|UBOO
> > T_INITIAL_ENV_BINARY_REDUND|UBOOT_SIGN_ENABLE|UPSTREAM_CHECK_COMMIT
> > S|UPSTREAM_VERSION_UNKNOWN'
> > FLAGS=3D'noexec|nostamp|fakeroot|manualfakeroot|network|selfstamp|qui
> > eterrors|func|python|task|export|unexport|nodeprrecs'
> > INC=3D"--include=3D*.bb --include=3D*.bbappend --include=3D*.bbclass --
> > include=3D*.inc --include=3D*.conf --include=3D*.py --include=3D*.sh"
> > {
> > =C2=A0 grep -rnwE "$VARS" $INC .
> > =C2=A0 grep -rnE
> > "\[($FLAGS)\]|VarFlag\([^)]*['\"]($FLAGS)['\"]|ARCHIVER_MODE\[(diff
> > |dumpdata|recipe)\]" $INC . | grep -v 'PACKAGECONFIG\['
> > } | if [ -n "$ALL" ]; then cat; else grep -vE
> > "[:=3D]\s*(True|False)\s*$|getBool|, (True|False)\)|^\S+:\s*#"; fi
> >=20
> >=20
> > Cheers,
> >=20
> > Richard
>=20
> It would be appreciated if the above script was available in the=20
> openembedded-core repository, e.g., as=20
> `scripts/contrib/identify-boolean-variables.sh` and kept up-to-date=20
> with the variables as they are migrated. Because it is hard to keep=20
> up with what variables have been updated... E.g., I ran the above=20
> and started to update some of the variables in our layers, only to=20
> realize that they had in fact not been updated yet on master, only=20
> on master-next.

The intent was to merge those sooner but I ran into a failure, meetings
and real life. They will go in ASAP, sorry.

Cheers,

Richard
