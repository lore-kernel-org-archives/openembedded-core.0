Received: from mail-vs1-f46.google.com (mail-vs1-f46.google.com [209.85.217.46])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.10010.1796620254424315391
 for <openembedded-core@lists.openembedded.org>;
 Sun, 06 Dec 2026 21:10:54 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=mcO1uPJV;
 spf=pass (domain: gmail.com, ip: 209.85.217.46, mailfrom: bruce.ashfield@gmail.com)
Received: by mail-vs1-f46.google.com with SMTP id ada2fe7eead31-7db1bb9523aso416496137.0
        for <openembedded-core@lists.openembedded.org>; Sun, 06 Dec 2026 21:10:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796620253; x=1797225053; darn=lists.openembedded.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:subject:cc:to:from:date:message-id:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=79C87ukGmXHETimjX7+aYYep4ciVeGCRP5+KBeuRHbw=;
        b=mcO1uPJVBLXPEV9Xd5qI0MbuCvl1LYX7bwVFrKdF+wEP0WvXnmZEEdpzoTn7qL9HMV
         TzFb3ut8mB5HRHeniK0M3bLtM4gZiO9yInLgxrbnx3OQaXq6E8r4CQZQSrjxMfCemLS4
         P/0AYYv5aKhweNVeO+4tN4OEwk4UXLVBAxP7KmqahzBUOygGFzDDeAOBr0ADEf78IIyl
         14B7ZRXfr8qs5/CIzNk/4KSfhtoj4gt34uyxHDbviDJXSGa3ARXBnP4I/8q6eq2n+J+B
         ErlwpXpaMwvQf7h9HJS9cY2QB4IGn5+7WyoibvdkWyNsIEtU5XXqnkeqUZns//5guoxv
         eGBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796620253; x=1797225053;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:subject:cc:to:from:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=79C87ukGmXHETimjX7+aYYep4ciVeGCRP5+KBeuRHbw=;
        b=G/6bpWZhp7r1GLtR8Pev++SvyY2xHHK1Tp6JUKZQsx97XKO+bpj+GR4XJKLfGQzI9X
         NsaddN9TcAHSd8fisHghWIMaiLB4UQy49EUgrktB9twpqnQVEK7l/mwiD8e23LEjxCcw
         eq2N5JVenpSE9Epsf/0JRSohwHei7R1TxgYulJq04D4mGAnUzcpOnFHXacn8324ud3XY
         UTst/RW0AtBOGAhA3qIrPadjWYk9kK7q476miqX/WWBoq4HH6zHpXLBL3EBBR/vwqD7M
         FCuiuY5DHTxO0YAu2u1JUqHKi5QS1uuA1HkFgMOFZjNoou1Q/T5+Pui7j7IeofET84xd
         v/ZQ==
X-Gm-Message-State: AB4q+uGlTUBLvintMVmqTGnnPnmGq4Pky/KtEgYKzTiCOtt7K2opFpPs
	Ximy8lByiLwwpsJp1C937kA8H7JZFVMKnK+h9xsqXeFPj9Pj9icGbMG1
X-Gm-Gg: AZFdTZdQ2Cb5wE6I7KfJQOgfzsuDbkWG6iyzzHFOgIT1O0oKTVw1mgDIAbSFDOhflbP
	ugly5uqg6YXscGE8nzVmOpt4Y3GAftB3/d1nK3d6jnVZ5tuB2iozWyhobovAMROVYBMKxodtOXL
	c8Vcvr3+ZuFUEE8T3RA1CskvZmewbd64A6vTZMm7A+arzFLCuQuiE5CaWy0P0+RdRnzMxCFuXKD
	6poh8G6vwPu3wIni77EexTUb17fy5exQMTqM4u0a1IUKYSU4Yi6JEFbyf57QJQkejAQ8podLCJ7
	2ld/gciADF/6PNq+HWfr01obLv75MxqxcCzRr1R2oSpn2oXvZo1AmMQjOY/NDlHaBgbiHx8C+0H
	g15d2oObqr5GG+jCRKkQX7WrwZrTtwWuVRgnZkxOKgQNW/GRC79Ogx5f8PTTc6c2aqoZhe0Itjj
	5POtqGBRm6vhmC+vOcD+hCTa5JO8SP6zra0VILkscooPmRkU/0XsyRrxCZ1gQ1/ERJURN4NywR2
	602G7uaoM3C7PXzIeoYIaaJvrGj3QLmCJAH6FuaV5VNw61TJSAiNrfEQhnRbUPAaH0D+2T+DZ1w
	5n/B24606stvsU3cOrxbBSYaKcttNODISTqlZXPhbS1fwK3Ooai89kgtmo3uZp5i+kyg4dZiC81
	/GmSLr16xGIY2muilXeQrbt7Q4CatDVakqNzOHzSa9Zv8dSvKCA==
X-Received: by 2002:a05:6102:5088:b0:7ba:b5ea:c4b8 with SMTP id ada2fe7eead31-7daec57278amr6154320137.1.1796620253292;
        Sun, 06 Dec 2026 21:10:53 -0800 (PST)
Return-Path: <bruce.ashfield@gmail.com>
Received: from [127.0.1.1] (pool-174-112-34-35.cpe.net.cable.rogers.com. [174.112.34.35])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7dae96e9d30sm5106017137.6.2026.12.06.21.10.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 21:10:52 -0800 (PST)
Message-ID: <6b163fdc.10cedc40.1368fb.e519@mx.google.com>
Date: Sun, 06 Dec 2026 21:10:52 -0800 (PST)
From: Bruce Ashfield <bruce.ashfield@gmail.com>
To: mark.yang@lge.com
Cc: openembedded-core@lists.openembedded.org, Markus Volk <f_l_k@t-online.de>
Subject: Re: [OE-core] [PATCH] kernel-module-split: strip and re-sign
 compressed kernel modules
In-Reply-To: <20261207041924.310347-1-mark.yang@lge.com>
References: <20261207041924.310347-1-mark.yang@lge.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
MIME-Version: 1.0
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 07 Dec 2026 05:11:09 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252161

On Sun, Dec 6, 2026 at 11:19 PM mark.yang via openembedded-core
<mark.yang=3Dlge.com@lists.openembedded.org> wrote:
>
> Strip compressed kernel modules like uncompressed ones,
> and sign them again if CONFIG_MODULE_SIG_ALL is set.

Thanks for following up on this one, and for the reproducer again.

I've added Markus to Cc, since this reworks his 3483d029346c
("kernel-module-split: don't re-sign compressed kernel modules"),
and he has the raspberrypi4-64 configuration (MODULE_SIG_ALL +
MODULE_COMPRESS_XZ) that it was found on.

At the risk of repeating what you know already, let me summarize
for the mailing list archive why I don't think this brings back the
failure Markus fixed. His do_package failure was modules_sign
targeting the .ko.xz files, whose rule needs an uncompressed .ko
that isn't in ${PKGD}. With the decompress step the .ko is there,
and the empty CONFIG_MODULE_COMPRESS_* on the command line empties
suffix-y in Makefile.modinst, so the targets are the plain .ko
files and the sign-only rule signs them.

There is something else hiding in here, though. MODULE_COMPRESS_ALL
only exists since v6.12. On older kernels any MODULE_COMPRESS_{GZIP,
XZ,ZSTD} compresses at modules_install, so the existing guard never
fires and a v6.6 kernel with compression and MODULE_SIG_ALL still
fails in do_package today.

Your patch fixes that as a side effect, but I'd like it to be its own
patch:

 1/2: make the existing skip key off the modules themselves (any
      .ko.gz/.ko.xz/.ko.zst below ${PKGD}) rather than
      MODULE_COMPRESS_ALL. That's a small, standalone fix for the
      do_package failure on any kernel version, and it is a
      reasonable stable candidate, since neither Markus's change
      nor yours is on a release branch, and they can carry kernels
      older than v6.12.

 2/2: this patch, rebased on 1/2, dropping that skip as it does
      now and calling out the pre-6.12 case in the commit message.

The empty compression options to modules_sign belong in 2/2, since
they are only needed once the modules are decompressed.

A couple of comments on the patch itself:

> +post_strip_kernel_modules_compress(){
> +    case "$(find ${D} -type f -regex '.*\.ko\.\(gz\|xz\|zst\)' -print -qui=
t)" in
> [...]
> +    find ${PKGD} -type f -name '*.ko' -not -path '*/.debug/*' -exec $compr=
ess {} +

This guesses the format from the first compressed module it finds
in ${D}, and then compresses every .ko anywhere in ${PKGD}. A recipe
that mixes compressed and uncompressed modules (an out-of-tree
recipe with a .ko installed by hand, for example) ends up with all
of them compressed, and the find isn't limited to the modules
directory.

Sure that's a corner case, but it is something that we can handle.

I think it would be simpler and exact to put back what was
decompressed: either record the list in the preprocess step, or for
each .ko check for the matching .ko.{gz,xz,zst} in ${D} and use that
format. At the very least, both finds should be limited to the
modules directory (${PKGD}${KERNEL_MODULE_INSTALL_PREFIX}/lib/modules
or similar).

> +# Use the format of the modules in ${D} and the options of
> +# scripts/Makefile.modinst.

Copying the options is fine with me, but can you say which kernel
version they match? They have changed over time, so having a reference
point will help whoever looks at this next.

> This is a behaviour change for every kernel which compresses its
> modules.

Agreed, and thanks for calling it out. The -dbg and -src packages
for those kernels will get a lot bigger, but that's what you'd get
for uncompressed modules anyway, so it's the consistent behaviour.

Markus: if you get a chance to run your raspberrypi4-64 build
through do_package with this (or the v2) and check that the .ko.xz
modules still load with MODULE_SIG_FORCE, that would be great.

Bruce
