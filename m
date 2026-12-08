Received: from mail-qv1-f50.google.com (mail-qv1-f50.google.com [209.85.219.50])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.3666.1796757321560736657
 for <openembedded-core@lists.openembedded.org>;
 Tue, 08 Dec 2026 11:15:21 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=Gi5cDiTU;
 spf=pass (domain: gmail.com, ip: 209.85.219.50, mailfrom: alex.kanavin@gmail.com)
Received: by mail-qv1-f50.google.com with SMTP id 6a1803df08f44-923b32790c6so1947496d6.3
        for <openembedded-core@lists.openembedded.org>; Tue, 08 Dec 2026 11:15:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796757320; cv=none;
        d=google.com; s=arc-20260327;
        b=k8d6/6keYcNKpzQEqNvtkHQ9Iug3pyg8BTmTzPV9OcSpgxb07sKaStkmKgAIieZwI/
         4SdNocp5ams94EgT9m2VcqMQ5BnAh5hu32tUqBQ8cxAQIb/gUzvyi67KT4nyYfoPtmUE
         uIRNcIn9hZQwasXhnclhqRTwNZh0qwdnt30weRqgQ8uXXcCVpn918v6M7Upn/zvEWywy
         qzMR64xO8qMBgeyFKeu5ZjXrxZJTkVdztelWX1cImzZsOhQX+5E7DvhpofK//bsOOLmx
         1TepHuzXlOWljBqjYQyRMQlNI/lI0QonnaJQthM5Iu6NC9hVaQr2SCirNRkbD7J8YG3N
         yXtA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=O59+3z9zONpZtdINYxGsFbJ1lsmCzbjxA+9A64SOLUo=;
        fh=6Z4xUuTqkcxNv6cvnn0HdSGcZYvnhz2BRm++iEwx924=;
        b=oA0/58tzwOYTTMk4tVbf/csAeAZc0mZz68jPSxDdzpYD6iL8eIOUNmCevh9oz6UeQy
         1vlWvI/CowCnTsMI0jCNnPR2Vp/gy7OOnqTvqShy+gHUTK1KyrRMv4oumMXrxpwLauoU
         DNvsEjqwl5rNG4ERCdSUvDVhh32Tc7tO/eu21KB2hih/ru2+QPGgyheKrh1MjWROFM8F
         IOhOvkLpLTcI0l76yIAigKqS0BSewyAmNiYS4Ng6BRk/EbPVVsZhUVgfRkflWLq9Y8o6
         mC5eCBjjgQD+okECQ7K2xUn/1W6oG2shBe89ldmzh+KqqllQ+K1ccFztTkJHYDElOU+O
         rZAw==;
        darn=lists.openembedded.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796757320; x=1797362120; darn=lists.openembedded.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=O59+3z9zONpZtdINYxGsFbJ1lsmCzbjxA+9A64SOLUo=;
        b=Gi5cDiTUTxLeFdiCYb+Fl2mOxSWPdDbIectNR9joBKT8FV/EGQ2L/tHqubi+0kJCJ6
         pdUSCBmVuAo9Ic2VtVaMIZ9T/5QZnm1n2QJ7ox27MqYf4sG0XuWikyRtLz4t6YBGWTEd
         LdaV1AUqFZaGn3u2fBRlWCAJNExOcbaEZt7+IWGI0jW/vjAj6wGTjSjNhPv1nOyqYpn4
         M3xOCqxLUvG3qTJtyq9MztjuDjlMn/Di+1JfSQcD1wVhAGpS3mDUVzF2iVkJhObXSJsl
         2GnaTdIjTgD7xtGSJUru9/lTA/igxlINlnRMxIwG7J00vnwFOxYFBRiK49toDR172EJ/
         SbKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796757320; x=1797362120;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=O59+3z9zONpZtdINYxGsFbJ1lsmCzbjxA+9A64SOLUo=;
        b=lhFkBJ8n7bIKloFToCEuBsqh4+YIVQga+9OuHaFj0KNNJzgpRav5PFVMhOVGF+2AXV
         jDUTYfRrWZSnOfihwmWxAZ0f++uy6nUUrBRuo4someqa2ad2fqpOmbe6rjGZqU0EMcHZ
         3QZWYe0ceeMH5GUr6NVFBiqUV2VVZCZt4d4QGY7LyjLq/B7uAFgt/MZ8VK7kDpKFYDr/
         Xx74Ep+sfz58pZJY3Qda/CP8kCDdOPyGKL2Tcg71b9IzLzqbp14uvI1yplyO9KhSJQZo
         dYe3vQHSujnBbluLlZ+D7YNH3jD0pQO1vSGwPAAmQQzC+iZ1CnjvtkXQJsn/yIJtM4BE
         rgDg==
X-Gm-Message-State: AB4q+uFFs6WpDXSXFu2/aF3SLFba6ePxCbr0szF57YyoGk0+sdLzgnWH
	JU7aHLcGcghZnUYRC2efUFqJ9T530YsNrJbngwy+EBlnXQq7ve7642QQbKdKm9fLB5sgNyOcKmT
	W1Ua4RvAzvyC0B4kYHsMJbh+VTylO6D0pOakm
X-Gm-Gg: AZFdTZc5uGufXV1zmdIOB+C7wWI6huos6Qzh4ZuesXjn7zK7IOOkh/c4maqdccUqz/N
	updRNf6HHprvOIzX6goHWPMpM0rQZNWSJnd6DpBVG96Y9RuoUni8kE6DXwdwTkrkd7bgqxFpJ2c
	y59ywD8GDnnZJGTTTo4Ucc7qrniIJ/DReyZAkWLBzgYL0OsUT0lMZ/2v+kJL65xZsEptjh7AGrv
	5Y+TGwI+S2Lz7WaOw7nV1VnFhk5irsT/1GyaaSKMhHU50QcO6BiW1iu+1/7I9+rQp7Qz0tK3Vkt
	ny+4VxwP++93RB2nMl5B8Gxa+YvKWAxgTPGWN2Jppk3ZAgG2MwdeX0fOnQx8DuvfLtu6ciouwwM
	2YzCynMzLPdD8B4+hZ/DO622OkJn+NmOHw7V2nW/mJRiNkdoW3Brck80jSq8G98cS0+OQy2AQhM
	QTDmR01FK0y7qOHT5+
X-Received: by 2002:a05:6214:ccd:b0:921:259b:fd05 with SMTP id
 6a1803df08f44-923c35ee60emr2184896d6.6.1796757320452; Tue, 08 Dec 2026
 11:15:20 -0800 (PST)
MIME-Version: 1.0
References: <20261208112600.18869-1-jaipaul.cheernam@est.tech> <20261208112600.18869-26-jaipaul.cheernam@est.tech>
In-Reply-To: <20261208112600.18869-26-jaipaul.cheernam@est.tech>
From: Alexander Kanavin <alex.kanavin@gmail.com>
Date: Tue, 8 Dec 2026 20:15:08 +0100
X-Gm-Features: Aa3M54oEH61264zxRPh3RJz4S8K-QsCYoFqAX15togTxVB3VO9pLUbglrNyNuuc
Message-ID: <CANNYZj-mnp5c2uK-UQ84H=+e3eqiym3T-uz0qn9ON-qtXOOiFQ@mail.gmail.com>
Subject: Re: [OE-core] [PATCH 25/30] gawk: Replace printf configure patch with CFLAGS
To: jaipaul.cheernam@est.tech
Cc: openembedded-core@lists.openembedded.org
Content-Type: multipart/alternative; boundary="000000000000d556ac066224290f"
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 08 Dec 2026 19:15:27 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252302

--000000000000d556ac066224290f
Content-Type: text/plain; charset="UTF-8"

On Tue, 8 Dec 2026 at 12:26, Jaipaul Cheernam via openembedded-core
<jaipaul.cheernam=est.tech@lists.openembedded.org> wrote:

> -Upstream-Status: Inappropriate [needs a config option]
>
> +# printf %F/%a configure checks can't run when cross-compiling
> +CFLAGS += "-DPRINTF_HAS_F_FORMAT=1 -DPRINTF_HAS_A_FORMAT=1"


Note the 'needs a config option' - what this means is that we should ask
upstream to add a configure.ac option for this (via ticket), or make a
patch for it, or at least add a note to the comment in the recipe above
about it.

Something like this would be better:

# printf %F/%a configure checks can't run when cross-compiling and
configure.ac disables that feature, but it is needed for ptests to pass
# this should be solved properly with an explicit option passed in to
./configure

Alex

--000000000000d556ac066224290f
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div class=3D"gmail_quote gmail_quote_container"><div dir=
=3D"ltr" class=3D"gmail_attr">On Tue, 8 Dec 2026 at 12:26, Jaipaul Cheernam=
 via openembedded-core &lt;jaipaul.cheernam=3D<a href=3D"mailto:est.tech@li=
sts.openembedded.org">est.tech@lists.openembedded.org</a>&gt; wrote:<br></d=
iv><blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;bord=
er-left:1px solid rgb(204,204,204);padding-left:1ex">-Upstream-Status: Inap=
propriate [needs a config option]<br><br>
+# printf %F/%a configure checks can&#39;t run when cross-compiling<br>
+CFLAGS +=3D &quot;-DPRINTF_HAS_F_FORMAT=3D1 -DPRINTF_HAS_A_FORMAT=3D1&quot=
;</blockquote><div><br></div><div>Note the &#39;needs a config option&#39; =
- what this means is that we should ask upstream to add a <a href=3D"http:/=
/configure.ac">configure.ac</a> option for this (via ticket), or make a pat=
ch for it, or at least add a note to the comment in the recipe above about =
it.=C2=A0</div><div><br></div><div>Something like this would be better:</di=
v><div><br></div><div># printf %F/%a configure checks can&#39;t run when cr=
oss-compiling and <a href=3D"http://configure.ac">configure.ac</a> disables=
 that feature, but it is needed for ptests to pass</div><div># this should =
be solved properly with an explicit option passed in to ./configure</div><d=
iv><br></div><div>Alex</div></div></div>

--000000000000d556ac066224290f--
