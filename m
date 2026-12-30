Received: from mail-oo1-f54.google.com (mail-oo1-f54.google.com [209.85.161.54])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.24855.1798670584747059283
 for <openembedded-core@lists.openembedded.org>;
 Wed, 30 Dec 2026 14:43:04 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=FqFYtZCn;
 spf=pass (domain: gmail.com, ip: 209.85.161.54, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-oo1-f54.google.com with SMTP id 006d021491bc7-71e0105c82aso3818325eaf.0
        for <openembedded-core@lists.openembedded.org>; Wed, 30 Dec 2026 14:43:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798670584; cv=none;
        d=google.com; s=arc-20260327;
        b=PN384LR72Vwb0kKFzfdYHwMX7/aN0OqElIQ8nqytPAYYNim3tTZ5XFl7UPUi7MM51D
         pu1CTihmngJhvicpqnIfG+OFE5nbhDdbHGpq/JDotWUmjG+4IGbxFpn5cHBVqrfUE0I0
         KPaQ0/8y6wW1EdqvBmHHWecj+xPdv70TSD/xw8RKx9/zonqvjnmcfoe2k4fRs5Gv/5Zm
         zIMXqmAI3cdQVJytTaD4QPw4Bqaea+8p2vo8Hsjt/sQaP9XqzJtGYRuYK1zLdjC9uG6l
         3WuRpEsoEO8ZQZxF0cxRhxqsKlCbsM/6P/9so98zA7hiWedgWt3ztXwXJaoQcG0kxyi5
         QF0A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=4c/wN4r0+oTEsHr1V3Hg5A+y2/N6HyxYhf7j5Jo20xs=;
        fh=TGF7TVa5Eshw5M6K2XLmjdIMKFhrsPaliuC+tv7wzuY=;
        b=Tng0FuYzisg2g1Xzuvq5EoRvzN7UoEzjqDgNPitNfhxzITBY1wbmaUMiIraoNOLnCM
         ICIqsjECj993jzm8id+JhWrOY+XGgx5fPjxqckR3md0gfZ6DTw38yCaXEN+dnSzJ6JC1
         2kvS8CRqc8IGfADH+vhF3/52mzmEIAZsml7dr5ltaW/YsDzUvPTE0AKaucKTJdRDpif1
         iHvAcHW/7yeXKfkO409eBRRRsV4OirCPhxOaEUGK3fpAI43xAW+WSI95gtwcU4t/CIk9
         citKqLMOEl/JTXbN1HGnF+IqLLniSWF8UMFLEMVzVJ4K5g+aNJRYSxn+N0LxYELIfYOE
         DrEQ==;
        darn=lists.openembedded.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798670584; x=1799275384; darn=lists.openembedded.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4c/wN4r0+oTEsHr1V3Hg5A+y2/N6HyxYhf7j5Jo20xs=;
        b=FqFYtZCnzcs7nGTEHeKETf9qZ+bYxZ2T3WsrXobQTajScdDpa3SLcW6VU/6x9/VuMi
         eWwr2NTUYXMPVoctxE6FBoUU70EtnFBxG90Jz9+tL+X6BBIytlKnqCrUxubqlXaObge3
         x8FvQddqZq4LMqWvcMp3eVbSqSRVhhDK6w104RJKmoqDkrxmoo/tPkLFoAn+sn3AhdkR
         mYVTHVcFbD3aE6+ak8gxyJtPCCUlEwwTCsDAkJnlH7JquaMblbfwHQFTCeCKGxwRmJOo
         82DsiBpWUzSZM8IneZnv4jslKZmD/bchSSaqKh6yZHDOukmQLGjObH90oHoh8+bzJk0d
         C3Jg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798670584; x=1799275384;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4c/wN4r0+oTEsHr1V3Hg5A+y2/N6HyxYhf7j5Jo20xs=;
        b=uJy2MrroX+fI4Vau/lVxE5q3yIDwx/l7A48YY7b97kMYYtwD64cMfV5fxlNB32KF4v
         LjD1ZLd9G3J+7EjKHz1UxarbiMmUy451cI3w77iAUmkXgGhoBt4hlTyttwLOY+gGshjY
         miVeYyFlYeyt/vU8jsaMzcsIWgy/TPlqmGvlFJHtb4IoeQ4dnmmBLry3ieYxERvOSsVw
         P3OSbYd52UWZjGxlpQRa0Nq9k62qs+X6Ks20kPnmGLa9BQ9niOtonSPCo1ybpgOh722Z
         B+/042Bur5lE+MgvWD99+LbQcO9LxvavZflmIOW8b4zBMdisG+uuiv4H2A9+1ck5+IWV
         7CBg==
X-Gm-Message-State: AB4q+uEkqGLRXCQu8vKuZwnczXzx5Zh5p7wCHN3aHyjMlU5/Q4tIbifQ
	spjN2MhEWso17N0cTUZn/sEkxJ4wv54PKHFp+PapTFVzEL5CCxqPnLEo2bwN9igsc2aZMZIN8m7
	VbIOSko/aIkc5A14G8dio+27sU2VNkbBzS1pp
X-Gm-Gg: AZFdTZeDxRej0UEFjxxyy5SrwUnGPe3Y9qbU3ZxbRYzcrr3vFNHz5AP2eaplpJ6NTS2
	mURXMhY2zzxcz6caaEo9GaJ6pTqmoEoM8f95p7SoN+KKR1Xgh/c6GmDDoxj7hjm1lBzuE/ksumf
	ffEnG4GlZWRe2aiI1cOdqRbH+hWZal62MHXZt58AV8DJMaAqGAvYhh9I78ygbmdlaJSRpMu2j+l
	7sXGJx9tkDzdkbk7bt7/I/rLHXrRniVPnSwpYZyiHFJQ+aMVQcOXLQiYq+oskPjV3RJg/y7donB
	5d4aWG348i5CEbbmFHHXNifQHKzHwfzWmzUBwuD2olWPHdW4iE/XVSTI1T+cmhc6QCERkc8KyIp
	mtR9nyY7tmaKzUf4FUfBMA4++xxwmUwuOjIMqFEGeFnDMiDHKPfsnW4XZQ7aVlBG+AZmya/nrxs
	JOFr0woCA3/HUOfl+92cR3UkD7FMGO+Q8Zaq/Tobmk3+M=
X-Received: by 2002:a05:6820:3385:20b0:71c:2198:c597 with SMTP id
 006d021491bc7-73abd9df875mr16298641eaf.8.1798670583977; Wed, 30 Dec 2026
 14:43:03 -0800 (PST)
MIME-Version: 1.0
References: <20261230091013.1040055-1-ankur.tyagi85@gmail.com>
 <20261230091013.1040055-11-ankur.tyagi85@gmail.com> <DNY6HHQKMQGV.20KK7PH9FAYB@bootlin.com>
In-Reply-To: <DNY6HHQKMQGV.20KK7PH9FAYB@bootlin.com>
From: Ankur Tyagi <ankur.tyagi85@gmail.com>
Date: Thu, 31 Dec 2026 11:42:52 +1300
X-Gm-Features: Aa3M54qYUKP5IVvRRc1ni3LSnuht2azO78zSmMlKjHHSbPKTibDbL_v7TMH8pJY
Message-ID: <CADySD0HwtjnUP4gNAZS0QX+HANziX2S6RpZef1hiOaRKwwLYCw@mail.gmail.com>
Subject: Re: [OE-core][PATCH 11/14] mtools: upgrade 4.0.50 -> 4.0.51
To: Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
Cc: openembedded-core@lists.openembedded.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 30 Dec 2026 22:43:10 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253866

On Thu, Dec 31, 2026 at 4:38=E2=80=AFAM Mathieu Dubois-Briand
<mathieu.dubois-briand@bootlin.com> wrote:
>
> On Wed Dec 30, 2026 at 10:10 AM CET, Ankur Tyagi via openembedded-core wr=
ote:
> > From: Ankur Tyagi <ankur.tyagi85@gmail.com>
> >
> > Improvements since the 4.0.50 release are:
> > - Minor manpage fixes (contributed by manpage-l10n project)
> > - Fixes for dealing with edge cases and bad input
> >
> > Signed-off-by: Ankur Tyagi <ankur.tyagi85@gmail.com>
> > ---
>
> Hi Ankur,
>
> Thanks for the upgrade.
>
> It looks like some patch is not applying correctly after the upgrade:
>
> ERROR: mtools-native-4.0.51-r0 do_patch: Applying patch '/srv/pokybuild/y=
octo-worker/genericx86-64/build/layers/openembedded-core/meta/recipes-devto=
ols/mtools/mtools/disable-hardcoded-configs.patch' on target directory '/sr=
v/pokybuild/yocto-worker/genericx86-64/build/build/tmp/work/x86_64-linux/mt=
ools-native/4.0.51/sources/mtools-4.0.51'
> CmdError('quilt --quiltrc /srv/pokybuild/yocto-worker/genericx86-64/build=
/build/tmp/work/x86_64-linux/mtools-native/4.0.51/recipe-sysroot-native/etc=
/quiltrc push', 1, 'stdout: Applying patch disable-hardcoded-configs.patch
> patching file config.c
> Hunk #1 FAILED at 849.
> 1 out of 1 hunk FAILED -- rejects in file config.c
>
> https://autobuilder.yoctoproject.org/valkyrie/#/builders/4/builds/5297
>
> Can you have a look at the issue?

Hi Mathieu,

I have sent v2 with the fix.

cheers
Ankur

>
> Thanks,
> Mathieu
>
> --
> Mathieu Dubois-Briand, Bootlin
> Embedded Linux and Kernel engineering
> https://bootlin.com
>
