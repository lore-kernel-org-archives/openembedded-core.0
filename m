Received: from mail-qv1-f46.google.com (mail-qv1-f46.google.com [209.85.219.46])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.3552.1796757065093601127
 for <openembedded-core@lists.openembedded.org>;
 Tue, 08 Dec 2026 11:11:05 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=FbhrzyIk;
 spf=pass (domain: gmail.com, ip: 209.85.219.46, mailfrom: alex.kanavin@gmail.com)
Received: by mail-qv1-f46.google.com with SMTP id 6a1803df08f44-9214032a2fdso1561566d6.0
        for <openembedded-core@lists.openembedded.org>; Tue, 08 Dec 2026 11:11:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796757064; cv=none;
        d=google.com; s=arc-20260327;
        b=d11dozp2rAoVYjPDQZRqIKp1J6JeOBbr5h7flrxsASjxVRUsLDzNQFrokVX9j++4ck
         XTGKE3ijBnI//0kK7bT7Vqxd4h9LIWk5fnT3XRdFNlQzZ1eeVzVYG6hsIu/WrQqgUa3A
         /1ChGdSWb9LkcmULkXxm7yxNHgUNWmcz6dHgeqsqrH3aQ+6M8++59MxK23eFH7gvwk6J
         iHEvebo7u39/o47er3R05jgUX9PsZfVLLFBv1UqmoSC7gfh3qvco3UfoJ+SP9R1BP5G9
         zOnfy9tdMvI8GacBDCLdo5xV0ACUT9ZakOsnCsl+o+79sBOHy0+1xfeQWyBWE/JKBT/h
         qi8Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=jfNvP2w2XeDnNZLI4SlmxPIjDH5GCBJLULTcKaXHb3Y=;
        fh=6Z4xUuTqkcxNv6cvnn0HdSGcZYvnhz2BRm++iEwx924=;
        b=PcqHnmqvIzeatNIjP/taXrgN823jMQ28yqIoTVxZlqJ/P+65orV8BAjNmICHaL2cwq
         MX76Hmpndb/X1/L/f24n+8hvg1CaYE3iL1f7z1ZapwFX1LQesaxR9gDkBEztk/W3uTan
         HuIQv43BWXqpVNpNfo5tF5NuM4mAKy1nNCFnN34rlXCrXsnFsx92vft2KoeY3nJl3r68
         gOhhdidOL9zHTHzymwKqOihM4ZnpyZYcfcDl1/3hGSAXHcMVUumVP/URq7W0G7aIo+W2
         L4Nh3heiqR1Jp13SKMnPRrn3HQlmH10wwJTsI//0gSo1yuddY3MNXYacfPODkv9HeWdM
         oh9w==;
        darn=lists.openembedded.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796757064; x=1797361864; darn=lists.openembedded.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jfNvP2w2XeDnNZLI4SlmxPIjDH5GCBJLULTcKaXHb3Y=;
        b=FbhrzyIkUvSKcwTaJKU773jZ2oizdwsXYgQzlcPtmhqULEaK9CezXXe8ht5tkZUXSM
         YiFGakhiNE4SF6YjZAIzCQPgq5XlnWkq+EW/2bzl36q6fOEDFU/5wyvVOFs5vK7QdxOr
         2dZPNe7hWlLsofKu7xm6myLC5++y9fWwddV35Z7E8kRfbmefu57fDZJV/I5aQq3okJrS
         MxAmVFrMFnsGmWosLr88I/9kS+W+Wp17tvBBUOeuP4oaJH8OVr7CyYUjhf6mZWdexVhF
         VqT5K85QI4hwXkGqoKjQ//zNXPDrY3c4zmc8GVfFwRBXHOQ76zY9vQ1cN593IMcTKcYi
         sKCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796757064; x=1797361864;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=jfNvP2w2XeDnNZLI4SlmxPIjDH5GCBJLULTcKaXHb3Y=;
        b=wrUMK96j0i2UwI30D0EKeBfZd6bY6PQLzc80KXu3GBZaXQW/Mxhn08vcAUXYuxhko7
         dwDfC7ALJ/qtheA8hC4Rc20VqWKUgOEp651O8F3ZnV25d/NbUo8kVisSaMNwH/zhMl4v
         g0K6t71ZhrwLmj2qUCasNwePWRBF8ApO+xWVJHVoc8ly1dXG/1zKfjnzf3Rq3k1YRJM8
         AdOWKadd4KWC8Dv0sm6uGlwgktGCFy4p5kYdPnBkBVQWo2Zwc/T89JCpaNwCl6xpo4at
         tJjplCTsQa/qweU/57IA6spQ9dGVtSIWgQjuOyP/p1HHv4L2lb1r7QeyTEb/dtjXRbdI
         8lDw==
X-Gm-Message-State: AB4q+uELkSBcwJ1owM1J84kIM8yyJsEeIDxs8D9PEKPVg07gSrI25Z8z
	zjXsbDZiMe2ZzAB9mhBdf1dCT9dl2sB99z85dIi0IlIVgIHBQ3O0KgurKYRygq5sUsPWa+3pXk7
	ZTKHbFox09PL/x3/K3kzVSy1VruaoPwc=
X-Gm-Gg: AZFdTZcSo7I0TqpfmO1yqPb6aBle5eT2H7N5msQw/DY2Xzwmop4gjm1hrpGv5u7R69L
	k3a5dfKHkmINRi7qUshtMULQ+nrMpU9Me8vCVyfXTWw3ph7RlgqUPlBpn/w11atW7MGy5LmKFEL
	4quYQBXH61s+SAnixhPSK5Orrj2WXZiejKWr84GCLwQksEZ/9Zkh09chRPjQg7UvzPmLJlrUxpe
	kWYurF+ykXA0VpL5VXUK42iEEB2CKBgl3arCVew2mhjIXP9Ru+CcCxzrbXu68DfZtCPwLhA3Lxz
	ELJ+6K4vn7ZKRNfT8aL7dfz/+PYwRwqr1xdkaXCI4WkK2Pev2qh4N5go7LySu2bSCS7nNJoN/dX
	IDTuRrzJekOzjkXAWuK2o7lvBepXcfDyJFQT4yO7OrIV0VE36NDpBwV+LaDJfI340gMqj5T4=
X-Received: by 2002:a05:6214:3d01:b0:921:dff9:a110 with SMTP id
 6a1803df08f44-923c371635bmr1020716d6.46.1796757064016; Tue, 08 Dec 2026
 11:11:04 -0800 (PST)
MIME-Version: 1.0
References: <20261208112600.18869-1-jaipaul.cheernam@est.tech> <20261208112600.18869-25-jaipaul.cheernam@est.tech>
In-Reply-To: <20261208112600.18869-25-jaipaul.cheernam@est.tech>
From: Alexander Kanavin <alex.kanavin@gmail.com>
Date: Tue, 8 Dec 2026 20:10:52 +0100
X-Gm-Features: Aa3M54pHzwGx7ebc6SKDZlLNrw3OmOaW-IFu3OtBihP4NbwYp4iQPtwfIgf_HwI
Message-ID: <CANNYZj9a+gsg3Mj+Rg3pXyBiE1KYEAbqtEPR0aRda9ggkz9mtw@mail.gmail.com>
Subject: Re: [OE-core] [PATCH 24/30] gawk: upgrade 5.4.1 -> 5.4.2
To: jaipaul.cheernam@est.tech
Cc: openembedded-core@lists.openembedded.org
Content-Type: multipart/alternative; boundary="0000000000008c67e90662241a78"
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 08 Dec 2026 19:11:07 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252301

--0000000000008c67e90662241a78
Content-Type: text/plain; charset="UTF-8"

On Tue, 8 Dec 2026 at 12:26, Jaipaul Cheernam via openembedded-core
<jaipaul.cheernam=est.tech@lists.openembedded.org> wrote:

> diff --git a/meta/recipes-extended/gawk/gawk_5.4.1.bb
> b/meta/recipes-extended/gawk/gawk_5.4.2.bb
> similarity index 98%
> rename from meta/recipes-extended/gawk/gawk_5.4.1.bb
> rename to meta/recipes-extended/gawk/gawk_5.4.2.bb
> index d1a5114a4d4..7b3ad41fd56 100644
> --- a/meta/recipes-extended/gawk/gawk_5.4.1.bb
> +++ b/meta/recipes-extended/gawk/gawk_5.4.2.bb
> @@ -31,7 +31,7 @@ SRC_URI = "${GNU_MIRROR}/gawk/gawk-${PV}.tar.xz \
>
> file://0002-printf-Avoid-undefined-behavior-converting-out-of-ra.patch \
>             "
>
> -SRC_URI[sha256sum] =
> "07f6f7342b7febe4313fc2c2542ad93d64fe20ad8717200109f105a826f5fd37"
> +SRC_URI[sha256sum] =
> "b95e4909533b5f988c6b5e5539b3b3ddf76e7d7df02ca2e5b5b7d6f62db78e6a"


This version update needs a few additional tweaks to avoid ptest failures,
feel free to copy-paste from my gawk update patch in
https://git.openembedded.org/openembedded-core-contrib/log/?h=akanavin/package-version-updates
(or use that as guidance to come up with better fixes that don't just skip
the failing tests)

Alex

--0000000000008c67e90662241a78
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div class=3D"gmail_quote gmail_quote_container"><div dir=
=3D"ltr" class=3D"gmail_attr">On Tue, 8 Dec 2026 at 12:26, Jaipaul Cheernam=
 via openembedded-core &lt;jaipaul.cheernam=3D<a href=3D"mailto:est.tech@li=
sts.openembedded.org">est.tech@lists.openembedded.org</a>&gt; wrote:<br></d=
iv><blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;bord=
er-left:1px solid rgb(204,204,204);padding-left:1ex">diff --git a/meta/reci=
pes-extended/gawk/<a href=3D"http://gawk_5.4.1.bb" rel=3D"noreferrer" targe=
t=3D"_blank">gawk_5.4.1.bb</a> b/meta/recipes-extended/gawk/<a href=3D"http=
://gawk_5.4.2.bb" rel=3D"noreferrer" target=3D"_blank">gawk_5.4.2.bb</a><br=
>
similarity index 98%<br>
rename from meta/recipes-extended/gawk/<a href=3D"http://gawk_5.4.1.bb" rel=
=3D"noreferrer" target=3D"_blank">gawk_5.4.1.bb</a><br>
rename to meta/recipes-extended/gawk/<a href=3D"http://gawk_5.4.2.bb" rel=
=3D"noreferrer" target=3D"_blank">gawk_5.4.2.bb</a><br>
index d1a5114a4d4..7b3ad41fd56 100644<br>
--- a/meta/recipes-extended/gawk/<a href=3D"http://gawk_5.4.1.bb" rel=3D"no=
referrer" target=3D"_blank">gawk_5.4.1.bb</a><br>
+++ b/meta/recipes-extended/gawk/<a href=3D"http://gawk_5.4.2.bb" rel=3D"no=
referrer" target=3D"_blank">gawk_5.4.2.bb</a><br>
@@ -31,7 +31,7 @@ SRC_URI =3D &quot;${GNU_MIRROR}/gawk/gawk-${PV}.tar.xz \<=
br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 file://0002-printf-Avoid-undefine=
d-behavior-converting-out-of-ra.patch \<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 &quot;<br>
<br>
-SRC_URI[sha256sum] =3D &quot;07f6f7342b7febe4313fc2c2542ad93d64fe20ad87172=
00109f105a826f5fd37&quot;<br>
+SRC_URI[sha256sum] =3D &quot;b95e4909533b5f988c6b5e5539b3b3ddf76e7d7df02ca=
2e5b5b7d6f62db78e6a&quot;</blockquote><div><br></div><div>This version upda=
te needs a few additional tweaks to avoid ptest failures, feel free to copy=
-paste from my gawk update patch in=C2=A0<a href=3D"https://git.openembedde=
d.org/openembedded-core-contrib/log/?h=3Dakanavin/package-version-updates">=
https://git.openembedded.org/openembedded-core-contrib/log/?h=3Dakanavin/pa=
ckage-version-updates</a></div><div>(or use that as guidance to come up wit=
h better fixes that don&#39;t just skip the failing tests)</div><div><br></=
div><div>Alex=C2=A0</div></div></div>

--0000000000008c67e90662241a78--
