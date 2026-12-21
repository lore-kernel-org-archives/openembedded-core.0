Received: from mail-yx1-f47.google.com (mail-yx1-f47.google.com [74.125.224.47])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.57689.1797882481212102807
 for <openembedded-core@lists.openembedded.org>;
 Mon, 21 Dec 2026 11:48:01 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@openavr-org.20260707.gappssmtp.com header.s=20260707 header.b=G82tWY2h;
 spf=none, err=permanent DNS error (domain: openavr.org, ip: 74.125.224.47, mailfrom: troth@openavr.org)
Received: by mail-yx1-f47.google.com with SMTP id 956f58d0204a3-6820cdfc8dcso95679d50.1
        for <openembedded-core@lists.openembedded.org>; Mon, 21 Dec 2026 11:48:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797882480; cv=none;
        d=google.com; s=arc-20260327;
        b=SN3Vb4MDE2fjkUSuo08LZOmqmdy0rkxloC8pE0pRKzuRuhiJ3yTqDUmpMc5oLSRirp
         mi2n5BNo6dZ4bPgmQEqIkB71oXK9YWOeB28htv4IyIo8wZoGNhMGqP6QCpnrSh7S7OqR
         SqKa34sAzRwyuJQXopi09akNjRR9Pbr03EtXVUaEgZ+jNzBNP+fU4shvNQKp7Pky8Kck
         ycSkf9amVDTUYrc/KQxsb1lWydENm0EjTYcVhd28TZDnVHSwUZQYn1dEWqcCLs7EYj8U
         Ds1ULO4ojAnc7qz42ZkXVsJNUfzq5VmOVrmRbIWjUmLTYKqD+8kd3XTLM8JF9RWn+MAc
         /nOw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Gh2jg51yEzBTfAYVRA2X5vXyZQUgrcVrlBNjUrgSURI=;
        fh=84u5twalLWHWyu4I5tlnhA21dW3Y7PjvBbxEz6bRUHA=;
        b=k+6GUkrK1KNFwMNp0CYcrP0po4Uh8qs+44OEjXXBfyfP9fsDdW2Y0TonJnPh1bszAz
         CUaUwGnEJ4cUXomM3WpO90vuWl0d/WywKlYOf1BSnmy9RXvwf+w0jdu0KJTq7tRa6bXN
         1YypEEQY50fO1OVXCLkWSZl4zhKPDGLSe4E77EQETMjYX95UXVGhmvExnB7q0tPxABF1
         iSeRu41cRDApBR8XEUMwZdg4viXleU0hSrZ6stoBAuPP8mA3z+vNhGB9ew56jooDqLwu
         5Fc0h6GGRNP1D3s0JglGE4bRab2gysWfcAmiFxu6pBxf0lrkBjJ7XB0mQnwgZ//92dV5
         AhKA==;
        darn=lists.openembedded.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=openavr-org.20260707.gappssmtp.com; s=20260707; t=1797882480; x=1798487280; darn=lists.openembedded.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Gh2jg51yEzBTfAYVRA2X5vXyZQUgrcVrlBNjUrgSURI=;
        b=G82tWY2h/RZRWYTcOKGNquWWwlUkgansJdF/h92PeNRq115z5biAwM9l/2mV5zCyIO
         twhmAJ1DKTgQRmhRil1iLvcMl0Uhm8QCKRPHeoYSKMdb/9KcUugM/bLqUyOXhyyEs38c
         1mrXX1h8YBsVEyM3zt7yby4INDuAXPlV8RR0wESAleO+KrF+sweMwKlV+oWllB9wFq9D
         drPuCUhjN18eZS2hC1q3yVTt2IX1ZV0bZp59NelGLFYF+F+SqEaPpwMHkTsm5wKFeqCh
         Plj2duBjSgwnorQsLWWg/9RWKs+iZyxbyeLkD6G+DaWr827ZEWlXhXfkspLO/kKepLSk
         Sarg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797882480; x=1798487280;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Gh2jg51yEzBTfAYVRA2X5vXyZQUgrcVrlBNjUrgSURI=;
        b=K1IvqCXmMURSjQtHD2AV1jv2b3eP0zNt4AyxxWvMoCJ3xQk5JFQ/IeI+mFPJAs0YPN
         syTQ4cyhGv7xul8HAUumHC0CsRV3jv4RAWKPO+Hm3uL1obJWLYU1tYoL5tqhzm4XriZr
         ExMjnC7sCNkd3T0St2grPJCaikcHLM1D4CU+FgDsRiVYH0PPHW0tHQzdQvRoZEoJNc8z
         C3iipceu8jWgcJh/MqFRwfuz8/rYhu42HQo/VlrSGQE6Mdd6uMW9QFgIQnKFaLMnv9Q3
         QbX3Q0yCejFCjik761s9TX/J7AjvKHVjBNUPGEysBTcd6JKbsn0fsq7iAN2bhCW3oeFP
         QwZA==
X-Gm-Message-State: AB4q+uE+w1xw4RiMrGunUjxXMXuPGwJbL1B3nQyIjbtmaczLULqtMcGT
	aqo885Hv+dEIaS2XKq04fGFDqwsoTp5NCB7APbyIAUZlv3viGs86GJcK+ouyJmkKovh7YZf6mXh
	xCTI5I4E5ifwB+AcM12ASiKbALGIo+gO1XyBlZhkZpg==
X-Gm-Gg: AZFdTZe4yYWmQCSWaGmeRqeMpNVNrwYc2Cq/FLoDyfJ8GyzOobBrlZ1r6kUsvhPwjs8
	5Iz7aQNCrMGz+KcTSrDSZrS0o3tZ4c9+yqbSrgMh0JnrVOYRWs57o8fKnTcIZcKq86S7MlRuyTl
	ZmBsMnFqKsvf1BGfN/w+YOGBDayxS2XcgIZholmvSeVShvmdG/nW9QSrj7374AHdc12Ctvkqv8f
	l8Qaz+rsY1tSogob0glaTnoEElwzg9MU0cbZfVFQF/9sKHWLFODcwpTpi5czKFR3Q61Tb1V8HKc
	ltqdFrsPuo9BRTXHIDFjNK//3DCWOlKP6hGNa866q0El9Z1QO5HlTWezKM7GHlWTlj2bj6THKQT
	DpvLE7Gx8mIYpI1p7kRpsgOt8LY7LMsLDcx8mt+QuqQegmSA+VEJxhCwMn+PHRrNpsg+OVt5f8/
	ZuLyCvOsSstf/8m6Tn
X-Received: by 2002:a05:690e:4384:b0:67d:a7fe:a90a with SMTP id
 956f58d0204a3-681d9f50e60mr1882950d50.79.1797882480209; Mon, 21 Dec 2026
 11:48:00 -0800 (PST)
MIME-Version: 1.0
References: <18F356FFDC81514F.1166444@lists.openembedded.org>
In-Reply-To: <18F356FFDC81514F.1166444@lists.openembedded.org>
From: "Theodore A. Roth" <troth@openavr.org>
Date: Mon, 21 Dec 2026 12:47:48 -0700
X-Gm-Features: Aa3M54pXVK_IjmGYoqqWQMtrPi7ZVXaWw-TVENHkaJ0CcAv-tmfABNW4NA_EPjI
Message-ID: <CAFMvBt1ZmTT8e3gUSptrWk_47H95fbyRNxjGE5e6LY5P+VCZTQ@mail.gmail.com>
Subject: Re: [OE-CORE][PATCH] image_types_wic.bbclass: Handle booleans in WICVARS
To: troth@openavr.org
Cc: openembedded-core@lists.openembedded.org, 
	"Theodore A. Roth" <theodore_roth@trimble.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 21 Dec 2026 19:48:08 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253496

Looks like Ross already fixed this on master and I missed that.

Please ignore this submission.

Ted Roth

On Mon, Dec 21, 2026 at 11:05=E2=80=AFAM Theodore A. Roth via
openembedded-core <troth=3Dopenavr.org@lists.openembedded.org> wrote:
>
> From: "Theodore A. Roth" <troth@openavr.org>
>
> When generating a wic image, the do_rootfs_wicenv() function generates
> the following exception when processing a boolean value:
>
>   The stack trace of python calls that resulted in this exception/failure=
 was:
>   File: 'exec_func_python() autogenerated', lineno: 2, function: <module>
>        0001:
>    *** 0002:do_rootfs_wicenv(d)
>        0003:
>   File: '.../oe-core/meta/classes-recipe/image_types_wic.bbclass', \
>   lineno: 225, function: do_rootfs_wicenv
>        0221:    with open(os.path.join(outdir, basename) + '.env', 'w') a=
s envf:
>        0222:        for var in wicvars.split():
>        0223:            value =3D d.getVar(var)
>        0224:            if value:
>    *** 0225:                envf.write('%s=3D"%s"\n' % (var, value.strip(=
)))
>        0226:    envf.close()
>        0227:}
>        0228:addtask do_flush_pseudodb after do_rootfs before do_image do_=
image_qa
>        0229:addtask do_rootfs_wicenv after do_image before do_image_wic d=
o_image_wicenv
>   Exception: AttributeError: 'bool' object has no attribute 'strip'
>
> Signed-off-by: Theodore A. Roth <troth@openavr.org>
> Signed-off-by: Theodore A. Roth <theodore_roth@trimble.com>
> ---
>  meta/classes-recipe/image_types_wic.bbclass | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/meta/classes-recipe/image_types_wic.bbclass b/meta/classes-r=
ecipe/image_types_wic.bbclass
> index bc460fb10d..58852e0d28 100644
> --- a/meta/classes-recipe/image_types_wic.bbclass
> +++ b/meta/classes-recipe/image_types_wic.bbclass
> @@ -222,7 +222,7 @@ python do_rootfs_wicenv () {
>          for var in wicvars.split():
>              value =3D d.getVar(var)
>              if value:
> -                envf.write('%s=3D"%s"\n' % (var, value.strip()))
> +                envf.write('%s=3D"%s"\n' % (var, value.strip() if hasatt=
r(value, 'strip') else value))
>      envf.close()
>  }
>  addtask do_flush_pseudodb after do_rootfs before do_image do_image_qa
>
> -=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-
> Links: You receive all messages sent to this group.
> View/Reply Online (#253494): https://lists.openembedded.org/g/openembedde=
d-core/message/253494
> Mute This Topic: https://lists.openembedded.org/mt/122885491/3617677
> Group Owner: openembedded-core+owner@lists.openembedded.org
> Unsubscribe: https://lists.openembedded.org/g/openembedded-core/unsub [tr=
oth@openavr.org]
> -=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-
>
