Received: from mail-lf1-f43.google.com (mail-lf1-f43.google.com [209.85.167.43])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.93738.1797311675115918824
 for <openembedded-core@lists.openembedded.org>;
 Mon, 14 Dec 2026 21:14:35 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=w+CWJnqK;
 spf=pass (domain: gmail.com, ip: 209.85.167.43, mailfrom: maxin.john@gmail.com)
Received: by mail-lf1-f43.google.com with SMTP id 2adb3069b0e04-5c3974c774fso177031e87.3
        for <openembedded-core@lists.openembedded.org>; Mon, 14 Dec 2026 21:14:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797311673; x=1797916473; darn=lists.openembedded.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rhYiKSIbPmmlQkraCnfWvRnfD4kejKWPi//PaoFWJdQ=;
        b=w+CWJnqKACReLZ1Y1Op1NElzTop++RmY262TnVs/Kzm0kOznLd4BTzXgGivborSJL0
         kJqBIG+ULclyr8qoW7X47S1CMrd+ygnvOS1gtkv03y6ku4ObQFJa7cR7XnPLKLR+B4/M
         vwK1o95GsU42p9OqWx6EsaFbdlRwmAsj34JWlroePgfGWdgp/wy20e17m2Wj6taDhkBS
         jKwo6YNX2uor/bTM84tyht0fPm4h8c1b3M23B8lsOn2WQibw7YMC+q9HS7/eX2s4t4rv
         BkRWF9M6Dzc0+Xc+BQ0h/3vfnhgPbAonSPLdHAemgStmwst54/hcvbDE06P7/NML6Idy
         fHZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797311673; x=1797916473;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rhYiKSIbPmmlQkraCnfWvRnfD4kejKWPi//PaoFWJdQ=;
        b=nZ7I/sBAjeCo4pwMps4pvudDutlaDqBGwlfrD8Qns7Kd1ycKRbPR2PYvo31oQCuuYu
         RxOXONBf2L3ji19bmpD50W5zq6QSxS/rJa+Ei48Gq5lswjwbdsZGl5rTn3dAi4Ud3bRv
         4K/IaAyHTGy1uTk+NpGensb9cVp4fBp4DJFa8t7hvJ0mm9OXP0CZSPGXV0I9d9i1GLSa
         BSkj5kelc744kYptByPkx8BWweVhmTIflMkfJF+gW0EloctRLNRVOTDXiQ2xrxV7JjMs
         i9wZl99ak4TUnEyKdEQE2EBRGiEEsdFLZsp3J/PiKlRC7BR0eMMQq3bW3DDvoFbZMaeh
         U5ZA==
X-Gm-Message-State: AB4q+uEFJxjF4cmErwgXpr761vqlxN25MplLWzbqjE/OQYeIA2bJ/nKc
	k0tesMvW8fGj8YueOij6ZFtiyqcQSJ2mmC3hy9cf+LGes6Je5VQLfdTH
X-Gm-Gg: AZFdTZf9TYyiqEZzEl7a+cihntvFsgPtq/JQjOePtooB7dLvsl0m2p3s32/70JnPEkm
	Sfl5L8bOdqnBM2Mk0j2ZR11SW7zIXvTppr5ZlXgc3UEqOCnfUC2QwFZf7p2Xpzg1YrpGfdCw0YW
	A3mK5CeZTmKwofvJl+Y7oXhULvIIkHBrhwjM2dEaB0BqZUrKDpOxo0iJGVcuUotRepchz425QNS
	Lq0ISP5A1F5YqxHLaCumzwfxplqeD0wozczy5rdg87eSFaJezSXf6RznL5BQg0hGeB0i+OpIP0S
	sZ6n0q1/89IZKNPDwQMNIEGoVVlsFgI3aDAEO0IHJcfC2x8wQ7nyvM/43VEUpc36icmPhMJ+s5E
	7wVqtV4XpgAlo1opjvXO+SDRj0mn/Be1HDaiG10gMPjxrGItddkPwmVzsailvpnEAYpZfFB2Nmi
	TMIF1TsKmIs6EuKfiBROOhtgfL7bxTnXEO/reB8XHrXS7wvNdAyFuWWFY3ettu/70UOBEJh0NXh
	/A4rX61566M/yyK5InfeRQvDhv/rhXWItZYGPL5Gkpk+FwtUftETC71GFS2/Sp4tlekJ2+2ikFP
	OFjz6SdabeIqdP54oYmoA0fuDwj90aFQ7zoqjSci5NEriwrE6SySO8Ud9aOUm/Emc48TkeRpRkK
	z673ag2r15BYSLGDwHw8DDmnIjJewwj8qt6bhx2lxh22l5Q==
X-Received: by 2002:a05:6512:110c:b0:5c3:96ed:8117 with SMTP id 2adb3069b0e04-5c51894d12dmr2239751e87.15.1797311673026;
        Mon, 14 Dec 2026 21:14:33 -0800 (PST)
Return-Path: <maxin.john@gmail.com>
Received: from Thor.home (nb6bp2luucgh1ubvhqb-1.v6.elisa-laajakaista.fi. [2001:99a:a58:9b00:9119:221d:45f0:de83])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54040d1f4sm168310e87.55.2026.12.14.21.14.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 21:14:32 -0800 (PST)
Date: Tue, 15 Dec 2026 07:14:30 +0200
From: "Maxin B. John" <maxin.john@gmail.com>
To: jaipaul.cheernam@est.tech
Cc: openembedded-core@lists.openembedded.org
Subject: Re: [OE-core] [PATCH 23/29] iw: drop separate-objdir.patch
Message-ID: <ayDMtg7kMw5pvo7L@Thor.home>
References: <20261214124919.96271-1-jaipaul.cheernam@est.tech>
 <20261214124919.96271-24-jaipaul.cheernam@est.tech>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261214124919.96271-24-jaipaul.cheernam@est.tech>
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 05:14:43 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252860

Hi,

On Mon, Dec 14, 2026 at 01:49:13PM +0100, Jaipaul Cheernam via openembedded-core wrote:
> The patch lets iw build out of tree, but the recipe has built in tree
> since the separate build dir was dropped [1], so it is unused. Also
> drop the now unneeded -f '${S}/Makefile'.
> 
> Packaged files are unchanged (sha256, qemux86-64 glibc).
> 
> [1] https://git.openembedded.org/openembedded-core/commit/?id=fef943ab63d30bd1d6f9be00b0976000a55cca0e
> 
> Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
> ---
>  .../iw/iw/separate-objdir.patch               | 50 -------------------
>  meta/recipes-connectivity/iw/iw_6.17.bb       |  3 --
>  2 files changed, 53 deletions(-)
>  delete mode 100644 meta/recipes-connectivity/iw/iw/separate-objdir.patch
> 
> diff --git a/meta/recipes-connectivity/iw/iw/separate-objdir.patch b/meta/recipes-connectivity/iw/iw/separate-objdir.patch
> deleted file mode 100644
> index 179fd901249..00000000000
> --- a/meta/recipes-connectivity/iw/iw/separate-objdir.patch
> +++ /dev/null
> @@ -1,50 +0,0 @@
> -From ff9f0a631c99fb6e2677c02bf572a5e69c70f5cf Mon Sep 17 00:00:00 2001
> -From: Changhyeok Bae <changhyeok.bae@gmail.com>
> -Date: Mon, 27 Jan 2020 22:48:03 +0100
> -Subject: [PATCH] Support separation of SRCDIR and OBJDIR
> -
> -Typical use of VPATH to locate the sources.
> -
> -Upstream-Status: Pending
> -
> -Signed-off-by: Christopher Larson <chris_larson@mentor.com>
> -Signed-off-by: Maxin B. John <maxin.john@intel.com>
> ----
> - Makefile | 8 ++++++--
> - 1 file changed, 6 insertions(+), 2 deletions(-)
> -
> -diff --git a/Makefile b/Makefile
> -index 90f2251..714cdb9 100644
> ---- a/Makefile
> -+++ b/Makefile
> -@@ -1,5 +1,9 @@
> - MAKEFLAGS += --no-print-directory
> - 
> -+SRCDIR ?= $(dir $(lastword $(MAKEFILE_LIST)))
> -+OBJDIR ?= $(PWD)
> -+VPATH = $(SRCDIR)
> -+
> - PREFIX ?= /usr
> - SBINDIR ?= $(PREFIX)/sbin
> - MANDIR ?= $(PREFIX)/share/man
> -@@ -92,7 +96,7 @@ all: $(ALL)
> - version.c: version.sh $(patsubst %.o,%.c,$(VERSION_OBJS)) nl80211.h iw.h Makefile \
> - 		$(wildcard .git/index .git/refs/tags)
> - 	@$(NQ) ' GEN ' $@
> --	$(Q)./version.sh $@
> -+	$(Q)cd $(SRCDIR) && ./version.sh $(OBJDIR)/$@
> - 
> - nl80211-commands.inc: nl80211.h
> - 	@$(NQ) ' GEN ' $@
> -@@ -100,7 +104,7 @@ nl80211-commands.inc: nl80211.h
> - 
> - %.o: %.c iw.h nl80211.h nl80211-commands.inc
> - 	@$(NQ) ' CC  ' $@
> --	$(Q)$(CC) $(CFLAGS) $(CPPFLAGS) -c -o $@ $<
> -+	$(Q)$(CC) -I$(SRCDIR) $(CFLAGS) $(CPPFLAGS) -c -o $@ $<
> - 
> - ifeq ($(IW_ANDROID_BUILD),)
> - iw:	$(OBJS)
> --- 
> -2.23.0
> -
> diff --git a/meta/recipes-connectivity/iw/iw_6.17.bb b/meta/recipes-connectivity/iw/iw_6.17.bb
> index f3e80c3697e..34d1fd01438 100644
> --- a/meta/recipes-connectivity/iw/iw_6.17.bb
> +++ b/meta/recipes-connectivity/iw/iw_6.17.bb
> @@ -10,7 +10,6 @@ LIC_FILES_CHKSUM = "file://COPYING;md5=878618a5c4af25e9b93ef0be1a93f774"
>  DEPENDS = "libnl"
>  
>  SRC_URI = "http://www.kernel.org/pub/software/network/iw/${BP}.tar.gz \
> -           file://separate-objdir.patch \
>  "
>  
>  SRC_URI[sha256sum] = "aebdcfa3691aa5065a9b0d7def66c761c8b01a59dd81bc315d0305e05c3b04de"
> @@ -18,8 +17,6 @@ SRC_URI[sha256sum] = "aebdcfa3691aa5065a9b0d7def66c761c8b01a59dd81bc315d0305e05c
>  inherit pkgconfig
>  
>  EXTRA_OEMAKE = "\
> -    -f '${S}/Makefile' \
> -    \
>      'PREFIX=${prefix}' \
>      'SBINDIR=${sbindir}' \
>      'MANDIR=${mandir}' \

Thanks for taking care of this.

Reviewed-by: Maxin B. John <maxin.john@gmail.com>

Best Regards,
Maxin
