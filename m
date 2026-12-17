Received: from mail-qt1-f173.google.com (mail-qt1-f173.google.com [209.85.160.173])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.3528.1797532806939502450
 for <openembedded-core@lists.openembedded.org>;
 Thu, 17 Dec 2026 10:40:07 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=RyXlrj0i;
 spf=pass (domain: gmail.com, ip: 209.85.160.173, mailfrom: bruce.ashfield@gmail.com)
Received: by mail-qt1-f173.google.com with SMTP id d75a77b69052e-55eafee7931so14827111cf.3
        for <openembedded-core@lists.openembedded.org>; Thu, 17 Dec 2026 10:40:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797532806; x=1798137606; darn=lists.openembedded.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:subject:cc:to:from:date:message-id:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RNo6N+X/OqK1VHmDboSiLr208H7pzmm46XgtGfzYj/Y=;
        b=RyXlrj0iJwLkU6crvD/p25s8iz4JN3gPMeqFv9qDinSOi7tINKVkFvzwX5Q3+T21FC
         V4NGmIOKwBel7x/xvohv9P8xiDrTZ4ao0bznVfHjFs376h/c7hJgQzwrEnlQzADpepA3
         6CTvlIiZWBjSydOd9/1DHb7RSKcTdwITTBEkQ/7+WgcOSN7lO8k1r4Zuv2rmZobe8qCH
         mcPzJ3MfS7HO6Orb/akURqwu4jUkZYg/sLnXfCTAVUbZZ92jMIvDItFbsUb1ix06xLo9
         J3q+0kHUbLCUTe67w1m44b3kDeYT9bingjbSlg7WjZE25PeGhPKM8PQDhWPux4Dr3Qr4
         VSxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797532806; x=1798137606;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:subject:cc:to:from:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RNo6N+X/OqK1VHmDboSiLr208H7pzmm46XgtGfzYj/Y=;
        b=viR1B34lzQmoAVMwwLAKebn47fO2i0CHCCEYPfV4nB+eOcEK7yZayTLmeHzd+nbCbm
         2M9EqhI1i1oilb6knuuIA8jz6NPk6SqlnJRi78mCqsbLclkEwM/YwDn9FbPLk2MrVzoZ
         7D248JkRJnzinecVQ658kgpD7Lonl8W3Y/IL2zFKkYpVrz+HE4pFPkLQQgJ6ILJ1rGN6
         cspEj9gKgQKA5iRtRoUhoy87caDsP4tABkZ955pkICGZMDF6NkNr6XCjvNDQ/hKQ6KIF
         CLWJllTymeMlEOJLwFAtGNzoVD6tNMG4UgsdAHwXBcsqQQOsdCq1R/JBBr3ISgg0OMhJ
         lxLw==
X-Gm-Message-State: AB4q+uEmLJnZTkzX08ckrstBxkpwHhlB6RWt5va3UTMNDQiHajePe47O
	hnIGHBuTOM0in09236Hs47uGDbWto9VwIiyOBW536feKshTEJ+Nx3h2h32pT52AxvB4=
X-Gm-Gg: AZFdTZc0HlxG/RN//COTDvWm3LkfsJ5LVwpeXn3IZmCaHucapeQF076EbOcjhWj3Erc
	KAAJxJG6QPYPark0rzcVPwtw0rcFXYcTtLE/45Ff5ZsY105hJwBAhVYxJYBQpBjFzTU/L86iXBK
	mnoPUe2+tQZ+KpnA5hK6yYSgZuW+qV7iBIttrrUt60Yq6Dtf7ETGCm5amPcdQIAgK7gCMECQSzm
	dB+j47zQ+zoyAcZ86ReqLaSXyetzr0p+GGvu83kf26UuYelu83dqE9uOVeEIdn/lq8XPuqis9A0
	h46q4cTROExct14WeKcd3bHfave6M+fWH/ggiXX/fLkHhCnNErzzNH5B8oRpovKqC+hifn+2+DO
	TCtGU6emAeK3lHeJY/2hZN1kGDVXZq1Sngtfh+lu9+mNMNbGs6sladnlZ5GEXpragXhLiycfLqo
	LkTVkclA2iDA265Cr3WIMJGeKHOsEI0/V22IYMO5kqXXGF4WqhncZmN9w6AXa15mq+VCnK0An+8
	LEDtaiOjq7pfg23OZAHeAd4pzti9ZS30ewDoft/B2EE9/kDELoL4K9dRcTBbjnF+6vY5v8AJzEu
	CGcxdWFveAQqIsCtDQ+WBvNcxYWwWUXaLuywFjeN5bD7u5JuekwA8f2tDtABAlaYriF7yEEf/M9
	YttSNFQHKJVy2f84/oCBeLCg1r+DEczXRQv8mmKp1PNxl0GFJXiGJQLoy5GP47nJqrQM3hCc=
X-Received: by 2002:a05:622a:906:b0:560:2aa9:f7d0 with SMTP id d75a77b69052e-56050ad18a3mr54202471cf.12.1797532805652;
        Thu, 17 Dec 2026 10:40:05 -0800 (PST)
Return-Path: <bruce.ashfield@gmail.com>
Received: from [127.0.1.1] (pool-174-112-34-35.cpe.net.cable.rogers.com. [174.112.34.35])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603e09d058sm51116401cf.12.2026.12.17.10.40.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:40:05 -0800 (PST)
Message-ID: <6b242c85.bfbe2361.387c4a.9d33@mx.google.com>
Date: Thu, 17 Dec 2026 10:40:05 -0800 (PST)
From: Bruce Ashfield <bruce.ashfield@gmail.com>
To: mengcc@amazon.com
Cc: openembedded-core@lists.openembedded.org
Subject: Re: [PATCH] kernel: pass the kernel's AR and NM when building with clang
In-Reply-To: <20261217014925.2167347-1-mengcc@amazon.com>
References: <20261217014925.2167347-1-mengcc@amazon.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
MIME-Version: 1.0
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 17 Dec 2026 18:40:16 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253232

Here's the promised follow up after I dug around a few grep's and
agent research tasks later ...

The changes to LTO and CFI working with clang just pointed out that
we really need to finally do this cleaup of the flags. I've had
bits and pieces of this locally for a while, so I dug them up and
did that extra checking.

Khem already caught that module.bbclass was missed, and that is really
what jumped out at me when reading the patch.

It isn't anything you did, the problem was already there: we pass
CC/LD/AR/OBJCOPY/STRIP by hand at every place that calls kbuild. The
kernel's EXTRA_OEMAKE, module.bbclass compile and install,
make-mod-scripts, kernel-devicetree, the merge_config.sh call in
do_kernel_configme, do_config_analysis, do_kernel_configcheck and
oe.kernel_module.kernel_module_os_env() all have their own
copy.

They've already drifted (the kernel make and the module install never
got AR), and every new tool means finding all of them again. NM is
just the latest one, and I'd expect OBJDUMP or READELF to show up
at some point.

I have a patch locally that defines the list once, in
kernel-arch.bbclass, which the kernel, module-base and
make-mod-scripts all inherit:

  KERNEL_TOOLCHAIN_ARGS = 'CC="${KERNEL_CC}" LD="${KERNEL_LD}" \
      AR="${KERNEL_AR}" NM="${KERNEL_NM}" OBJCOPY="${KERNEL_OBJCOPY}" \
      STRIP="${KERNEL_STRIP}"'

I think that's the right place to do this. If anyone knows of a
call site that needs the flags, but doesn't inherit kernel-arch,
let me know and I'll revisit.

The make callers pass it as arguments, merge_config.sh gets it as an
environment prefix, and the python callers can use a small
oe.kernel_module.kernel_toolchain_env() helper. It includes your
KERNEL_NM definitions, so with it, adding a tool is a one-line change.

If you'd like, I can send it as a PoC/RFC, and your clang/LTO change
becomes either nothing more than that, or a small follow-on for
anything I've missed.

Or, if you'd rather fold the idea into a v2 yourself, that works for
me too. I just didn't want you to spin another version that touches
every callsite again.

The merge_config.sh part still needs the kern-tools change and the
SRCREV bump, as you said, and I'll send the bump.

Bruce
