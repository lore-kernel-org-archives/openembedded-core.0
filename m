Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.98565.1797337022983601459
 for <openembedded-core@lists.openembedded.org>;
 Tue, 15 Dec 2026 04:17:03 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@linuxfoundation.org header.s=google header.b=SAWc7cZk;
 spf=pass (domain: linuxfoundation.org, ip: 209.85.128.41, mailfrom: richard.purdie@linuxfoundation.org)
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so6312175e9.2
        for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 04:17:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1797337021; x=1797941821; darn=lists.openembedded.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:to:from:subject:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=G+KbV2uwmYyKnGmSmTtieJUMvIr/EEAEvHRwh4lCKGY=;
        b=SAWc7cZkaWUMxYKeL9Q9bu3q7o0GKTniOhXQG53e0j6BHGUxJCPswQVgNuQdRS1ex3
         jV/ljExVNSjYdydj1D8us0KLANkqTL+eLsoHrHex2ungw8Cb0F1nnsHHkm3s21l9hZiR
         EWPzXTszayyJ+i9plAzqc4vMGRaZyl71MzH6k=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797337021; x=1797941821;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=G+KbV2uwmYyKnGmSmTtieJUMvIr/EEAEvHRwh4lCKGY=;
        b=VLDtH0Kx6ltNfMosMioybaqeEKi4kWJBB2KbnMDOTyVTqrY+bWHRJzUUaYADCDgUoa
         SbGJ4XUCKKKjqYQQpwgEOedaB7yRh5F9zqBQaKnLl60NS2I4nZGWSb6xHdJ2Hluwu3+J
         BR9SLS9mX/8LqRnFe/eNOzrWkr1k8AE1NC3l+7Y05wkjy4s+n6bqA2eczIQruENA+pYw
         toaHgCHgemeBJODLBziL2J7PUDBmAnHnzxFn2irM1vO5yVWSawpA0YJJqiPY4/GYoVsA
         CNcx+tDupS43EzK5edUoZC4ZWJPzQbn9Xhh6Yh8HbkpqMJEmWawm3BfzjfpD+FiGaCs8
         axpw==
X-Forwarded-Encrypted: i=1; AL+hErFwBvFWwF/NtcilUnxJXncNJUnwthMZsTSuUGA3miPOt0WdN34hgRNYEZogBqwRVuAq2i7vDN5PCJLnqXQSfb6/uQ==@lists.openembedded.org
X-Gm-Message-State: AB4q+uG4PYsVFF6McgN7kjDziP124GF3WeloVqbJPx0eSm+KPTPhDEoN
	Qgj4o+1lH1cvdDaZppuYh0h+H0rwCYEXq5Lp4fafTEBGRlwxYDlEmVNLF1BVQkonSuE=
X-Gm-Gg: AZFdTZep8p++euvD8b4QbVMOOpfvUyjijbsPgEWZ1KSR5wfO7YjmQijeZxxqdudN2FA
	NEX5UhWAZZc6shL5Sqcaj0DG4U15y5zsit8gwpI2EvwLfepN0Ony3EaW2tv/DwKIPuY9A0HtmIJ
	FkpkqIP8qJ9V9dODO+6VPVZeGsZUouI69tbSRO99QGtzfLcsbAaeZCLZ45LNvIuxR/RKFfD6N4w
	n0/AmVSnasdffeQwx3jeRrNn5olRjYmW9++vHNNQMK6NRD++RX8TIukxnNhYhO2TsZlZzqss7fo
	vweKg5dndmydsPLk0WbcrS63J3wHnnQloL8WF6a+R+/iNMjD9XMysANKYjq0+/ySRFzpX1zdZqF
	CqYnlT7AGKteAbCWHubbK/1C0xcAUxNHjoCtZGHfoQxckBk4edKBOEGBoamhzdEc7c/jlRzaXxn
	lrvQ6i24dB15725VXbBl+opZJnO1Y0tPx3We9dbw1vXqtfyJ91CcX+Mzbcxe8QfS9WN6pHzY1YV
	tVFlGNV3oCp98ijHje6EcwOH1fb5IaTkQX4uMccLd7KurZ2RDcaZwFTN30gZj/4+UhNFH3v4ilc
	rxJHkO5+5TzodPAzOsqiBrW3NnUmtakwJLvn7QW9mnF7zYuPxosqPze8YDVB1PcKIQ8MdxbTOgG
	9lo0AVAgLTHfrH6A=
X-Received: by 2002:a05:600c:b8d:b0:4bc:2f0e:b8 with SMTP id 5b1f17b1804b1-4bc36785d6fmr191593445e9.0.1797337021266;
        Tue, 15 Dec 2026 04:17:01 -0800 (PST)
Return-Path: <richard.purdie@linuxfoundation.org>
Received: from ?IPv6:2001:8b0:aba:5f3c:bee:5c92:494d:deb6? ([2001:8b0:aba:5f3c:bee:5c92:494d:deb6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95f2952fcsm3242064f8f.49.2026.12.15.04.17.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 04:17:00 -0800 (PST)
Message-ID: <7fb2ec22cb5839f0ec82f8ba811537924f9890f3.camel@linuxfoundation.org>
Subject: Re: [bitbake-devel] Boolean values changes merged
From: Richard Purdie <richard.purdie@linuxfoundation.org>
To: bitbake-devel <bitbake-devel@lists.openembedded.org>, openembedded-core
	 <openembedded-core@lists.openembedded.org>, openembedded-architecture
	 <openembedded-architecture@lists.openembedded.org>
Date: Tue, 15 Dec 2026 12:16:59 +0000
In-Reply-To: <18F1420D6258DCE6.537320@lists.openembedded.org>
References: <18F1420D6258DCE6.537320@lists.openembedded.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-10build1 
MIME-Version: 1.0
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 12:17:07 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252878

On Mon, 2026-12-14 at 23:19 +0000, Richard Purdie via bitbake-devel wrote:
> I just wanted to let people know, I merged the boolean type support
> into bitbake and updated OE-Core to use boolean values in many places.
>=20
> It has been under discussion for a while, things felt ready. I wanted
> to do it now, before we get any closer to the holidays, rather than
> wait and then have to defer until January.=C2=A0
>=20
> I also wanted to keep it close to the layer changes, we may as well
> migrate these things together.
>=20
> The biggest impact is on task flags like nostamp and noexec. Hopefully
> things shouldn't be too hard to convert and core had the significant
> share of references. I did send migration patches for meta-openembedded
> and meta-virtualization since I had them from testing.

I have a few extra changes I think we need to make, probably
EXCLUDE_FROM_WORLD will have the most impact but I think we should also
get it done now. I'll send these shortly.

I was was asked for and agree a list of the changed variables would be
useful. As things stand, I have changed or plan to change:

BitBake

BB_GENERATE_MIRROR_TARBALLS, BB_GENERATE_SHALLOW_TARBALLS
BB_LOG_HOST_STAT_ON_FAILURE, BB_LOG_HOST_STAT_ON_INTERVAL
EXCLUDE_FROM_WORLD

BitBake Flags

[noexec], [nostamp], [fakeroot], [manualfakeroot], [network],
[selfstamp], [quieterrors]
[func], [python], [task], [export], [unexport]

OE-Core: build behaviour

CCACHE_DISABLE, CLEANBROKEN, DEBUG_BUILD
INHIBIT_DEFAULT_DEPS, INHIBIT_PACKAGE_DEBUG_SPLIT,
INHIBIT_SYSROOT_STRIP
SSTATE_SKIP_CREATION, SSTATE_VERIFY_SIG
LICENSE_CREATE_PACKAGE, NPM_INSTALL_DEV, SBOM_CVE_CHECK_SHOW_WARNINGS
UPSTREAM_CHECK_COMMITS, UPSTREAM_VERSION_UNKNOWN

OE-Core: features

GI_DATA_ENABLED, GIDOCGEN_ENABLED, GTKDOC_ENABLED, EXEWRAPPER_ENABLED,
ENABLE_WIDEC, KCONFIG_CONFIG_ENABLE_MENUCONFIG,
OVERLAYFS_ETC_CREATE_MOUNT_DIRS, OVERLAYFS_ETC_EXPOSE_LOWER,
OVERLAYFS_ETC_USE_ORIG_INIT_NAME

OE-Core: kernel, U-Boot and FIT

KERNEL_DEBUG, KERNEL_DTBVENDORED, INITRAMFS_IMAGE_BUNDLE
UBOOT_SIGN_ENABLE, UBOOT_INITIAL_ENV_BINARY,
UBOOT_INITIAL_ENV_BINARY_REDUND, FIT_KERNEL_SIGN_ENABLE,
FIT_SIGN_INDIVIDUAL

OE-Core: testing

TESTIMAGE_AUTO, QEMU_USE_KVM, PTEST_EXPECT_FAILURE


and since we live in this brave new AI world, Claude suggests the
following to find potential references that need fixing!

VARS=3D'BB_GENERATE_MIRROR_TARBALLS|BB_GENERATE_SHALLOW_TARBALLS|BB_LOG_HOS=
T_STAT_ON_FAILURE|BB_LOG_HOST_STAT_ON_INTERVAL|CCACHE_DISABLE|CLEANBROKEN|D=
EBUG_BUILD|ENABLE_WIDEC|EXCLUDE_FROM_WORLD|EXEWRAPPER_ENABLED|FIT_KERNEL_SI=
GN_ENABLE|FIT_SIGN_INDIVIDUAL|GIDOCGEN_ENABLED|GI_DATA_ENABLED|GTKDOC_ENABL=
ED|INHIBIT_DEFAULT_DEPS|INHIBIT_PACKAGE_DEBUG_SPLIT|INHIBIT_SYSROOT_STRIP|I=
NITRAMFS_IMAGE_BUNDLE|KCONFIG_CONFIG_ENABLE_MENUCONFIG|KERNEL_DEBUG|KERNEL_=
DTBVENDORED|LICENSE_CREATE_PACKAGE|NPM_INSTALL_DEV|OVERLAYFS_ETC_CREATE_MOU=
NT_DIRS|OVERLAYFS_ETC_EXPOSE_LOWER|OVERLAYFS_ETC_USE_ORIG_INIT_NAME|PTEST_E=
XPECT_FAILURE|QEMU_USE_KVM|SBOM_CVE_CHECK_SHOW_WARNINGS|SSTATE_SKIP_CREATIO=
N|SSTATE_VERIFY_SIG|TESTIMAGE_AUTO|UBOOT_INITIAL_ENV_BINARY|UBOOT_INITIAL_E=
NV_BINARY_REDUND|UBOOT_SIGN_ENABLE|UPSTREAM_CHECK_COMMITS|UPSTREAM_VERSION_=
UNKNOWN'
FLAGS=3D'noexec|nostamp|fakeroot|manualfakeroot|network|selfstamp|quieterro=
rs|func|python|task|export|unexport|nodeprrecs'
INC=3D"--include=3D*.bb --include=3D*.bbappend --include=3D*.bbclass --incl=
ude=3D*.inc --include=3D*.conf --include=3D*.py --include=3D*.sh"
{
  grep -rnwE "$VARS" $INC .
  grep -rnE "\[($FLAGS)\]|VarFlag\([^)]*['\"]($FLAGS)['\"]|ARCHIVER_MODE\[(=
diff|dumpdata|recipe)\]" $INC . | grep -v 'PACKAGECONFIG\['
} | if [ -n "$ALL" ]; then cat; else grep -vE "[:=3D]\s*(True|False)\s*$|ge=
tBool|, (True|False)\)|^\S+:\s*#"; fi


Cheers,

Richard
