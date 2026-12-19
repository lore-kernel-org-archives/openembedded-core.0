Received: from mail-qv1-f47.google.com (mail-qv1-f47.google.com [209.85.219.47])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.13863.1797680448657380542
 for <openembedded-core@lists.openembedded.org>;
 Sat, 19 Dec 2026 03:40:48 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=hAgtdVzu;
 spf=pass (domain: gmail.com, ip: 209.85.219.47, mailfrom: alex.kanavin@gmail.com)
Received: by mail-qv1-f47.google.com with SMTP id 6a1803df08f44-91f0274f88cso32260596d6.0
        for <openembedded-core@lists.openembedded.org>; Sat, 19 Dec 2026 03:40:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797680448; cv=none;
        d=google.com; s=arc-20260327;
        b=Bl8wociPyauhN87W4lPOkkB+xXJpvkMyabfE46gy8zf1atVJCSnSDCMfsBxGX0J3QY
         StfGGZbQ9k2V7RTE0KWZDjpDhN4zpXZ/lvD138I9vbt4dEbb+VRgtlAyC1h+YzC401Yo
         OqlRqY3OHHqVKdAEMrPULWu1vGN2neE0ZLmEpRUvotqGjbzJVpH2xp4bHX4L0A2S7B+n
         7lhiGekRTlmx/03dzQRIZC3iys5iLqZOzYdTdcGFT7oVR+jPGJnzgerASuV7VSL9rlKy
         xmvUjHh1FSmTfh9wxSBUiD3CTwmmDsBNVuuTtG6F/HjYUCl98XEBRxzG70gk8odlshD3
         TuDw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=xHgsl15Srf9Ca+UUubLMIV3XCdzXA7kJTlGja4ZdmFo=;
        fh=6Z4xUuTqkcxNv6cvnn0HdSGcZYvnhz2BRm++iEwx924=;
        b=sY7apFUH8UjhJNXXVUhtM6VoyCkM4los2+9QGde9eHIM4EX2Y7SFv4CKRFf5vSW5an
         UYOzw8a2t5Ur2tfh6yu/CrEQeog+vADM24j2N/naQcoAwIUO1uMO26f4btaMe9JnDRvR
         6Otkelumts6xd+tRb2E/HZuI2iCn0lYngNCVTpJIWBdgfpucykQzQ+ec6vq2oMISXNQN
         7Wk6gnFrDVHLHdJLMs6nw3DWWWfouPcxucIPZ7sFHiYqf/uc3gX5bkKVQO1LhvV7i1Vx
         yrlVsS4Zl314J1UNe8d75XsL3tB+QLqE+sANBn/G/zWc8TEgBAYijbfbHJ1xveLC/iOJ
         rwBg==;
        darn=lists.openembedded.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797680448; x=1798285248; darn=lists.openembedded.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xHgsl15Srf9Ca+UUubLMIV3XCdzXA7kJTlGja4ZdmFo=;
        b=hAgtdVzuFnNO0vY3GzY4y9zj6O9PjxTjQmpCZ8dKUGWIFjQ8GnK3YNRMZ6dUnzoX9U
         PyGYEObiPwMiXlqS3oQFQ2S5ZbO3uu9rn6HtciN7qZ+aO+vDNc7giaKmlX0iivhoC7a3
         p6tWrnl7ZQHZXeMUYNCt/ZmT5U1fC+JoG4MrogS2YryvdL6W16WLrImcEiC7IYLMSCcc
         KEuMsYJWn6fw8VA6T42uuIdzQiSLsd7Ov2LK+DNUybPDbhnzrQBgL12Hb6pYszDKx6vN
         dZ8UN8xl77uYc4CWji2g5m0ayfqVCznzFzoI89fTr1eENkSFwu9DxaqVvP8dnU5Iv3v8
         ijcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797680448; x=1798285248;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=xHgsl15Srf9Ca+UUubLMIV3XCdzXA7kJTlGja4ZdmFo=;
        b=XicDjEvPAaUDV7d/qBJZcw8ZBLmW06Ne9dd1GYSpbh7eMR5jRQKMkIwdbjihsW0s7c
         IYsmfAi5mTIFDxyrIt96cxQIVFS81OAbBUMJKkp0eEArzhs/HYkXINZkOpzbmLDvslru
         9IilSDGdn1DuQvRY/w0iQZL3Yh24/sKwRxCBWT0WRMCVSU56/WtKnGofOsBvBSyi58y/
         qHWUqrWn/mUMJeGRPw8C6/o+c/B8NR56WvlhKi2eP0cJexCAEuciNbH53i8uVRaGWc73
         lTIwKzkxn1q3m10vTyKeiuMFPfhsc9LCC9P5czN4WMW43PnReU2xBKAlvr0M/FCT/rnS
         Bg0g==
X-Gm-Message-State: AB4q+uGSfi6s0ZTQH2OA94K2g2WoGUW4sqKIfFcXaCWWUT0mmKo5SPhm
	rd+lbRtPgJb9IIJa39ciPl8JWxuBgTKd+kUMJpOXxbw9rMHwds+4BAeu02jVcdpsVAswjQ0wRUG
	JUjJXENIAHXL7BDw804BvTHDlb+vs/zTZgQ==
X-Gm-Gg: AZFdTZd0Frsijo+ZFIhbghPdA+JtiunjpJa1AQ8M2lcmcIDQ3k0mKcQ0IyO/wrPqURC
	TvwnH9fy/gg1oCwASUvGuP4XCn1GxA13MJOYsKfxfHP092F8Q1Zs9LmBYknffvKitTrtVE3chUh
	2mbxc05TMXQiyPkFYP9Fc2FwqB6p4l7sDX4K8EYFJCXvAY0sKEgPj3wSI51nR2A2LlVolkoivsd
	3yzZnqX1Eq/kc33DuvkNVKFzuqxaKAStZz8q/KkdDbQO0ocp+6UqtfE+FqN3PY5MXfURRkibGMz
	+JFlQcg3gwHIkeD0SapXei0v1+LeEUgeqYTXmkK8mjVaCcj/2xpeSgxy/+7/tqv/aKevLAoAsZA
	J1Bzb6UGsf0fPPd0AR4fftQrqMOelF13Icy6V0MiJdewKCpUXF9T68d6+errO6DrJeK8btvbjrC
	ZumbMag4jueBc0jc54
X-Received: by 2002:a05:6214:434a:b0:91f:2374:d001 with SMTP id
 6a1803df08f44-92471bdb734mr22540416d6.25.1797680447632; Sat, 19 Dec 2026
 03:40:47 -0800 (PST)
MIME-Version: 1.0
References: <20261218141352.57000-1-jaipaul.cheernam@est.tech> <20261218141352.57000-2-jaipaul.cheernam@est.tech>
In-Reply-To: <20261218141352.57000-2-jaipaul.cheernam@est.tech>
From: Alexander Kanavin <alex.kanavin@gmail.com>
Date: Sat, 19 Dec 2026 12:40:36 +0100
X-Gm-Features: Aa3M54qPnLkURsXvcqElq3hFyITNsEBC1VtigQ_8bw2weQcrorm2xFHJqZtW55w
Message-ID: <CANNYZj8RQNjAnhR7ozbtKMfk1de2Bv6S6K96ijwSs8xg0+w7Mw@mail.gmail.com>
Subject: Re: [OE-core] [blacksail][PATCH 1/2] apr-util: inherit upstream-stable-release-point
To: jaipaul.cheernam@est.tech
Cc: openembedded-core@lists.openembedded.org
Content-Type: multipart/alternative; boundary="000000000000803adc0662fb18b4"
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sat, 19 Dec 2026 11:40:56 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253371

--000000000000803adc0662fb18b4
Content-Type: text/plain; charset="UTF-8"

Same comment as in the patch for wrynose.

Alex

On Fri, 18 Dec 2026 at 15:14, Jaipaul Cheernam via openembedded-core
<jaipaul.cheernam=est.tech@lists.openembedded.org> wrote:

> apr-util only makes 1.6.x point releases, with security and build fixes.
>
> Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
> ---
>  meta/recipes-support/apr/apr-util_1.6.5.bb | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/meta/recipes-support/apr/apr-util_1.6.5.bb
> b/meta/recipes-support/apr/apr-util_1.6.5.bb
> index ba1e3359ff..b3692b4db4 100644
> --- a/meta/recipes-support/apr/apr-util_1.6.5.bb
> +++ b/meta/recipes-support/apr/apr-util_1.6.5.bb
> @@ -22,7 +22,7 @@ EXTRA_OECONF =
> "--with-apr=${STAGING_BINDIR_CROSS}/apr-1-config \
>                 --without-sqlite2 \
>                 --with-expat=${STAGING_DIR_HOST}${prefix}"
>
> -inherit autotools lib_package binconfig multilib_script
> +inherit autotools lib_package binconfig multilib_script
> upstream-stable-release-point
>
>  MULTILIB_SCRIPTS = "${PN}-dev:${bindir}/apu-1-config"
>
>
> -=-=-=-=-=-=-=-=-=-=-=-
> Links: You receive all messages sent to this group.
> View/Reply Online (#253313):
> https://lists.openembedded.org/g/openembedded-core/message/253313
> Mute This Topic: https://lists.openembedded.org/mt/122824543/1686489
> Group Owner: openembedded-core+owner@lists.openembedded.org
> Unsubscribe: https://lists.openembedded.org/g/openembedded-core/unsub [
> alex.kanavin@gmail.com]
> -=-=-=-=-=-=-=-=-=-=-=-
>
>

--000000000000803adc0662fb18b4
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div>Same comment as in the patch for wrynose.</div><div><=
br></div><div>Alex</div></div><br><div class=3D"gmail_quote gmail_quote_con=
tainer"><div dir=3D"ltr" class=3D"gmail_attr">On Fri, 18 Dec 2026 at 15:14,=
 Jaipaul Cheernam via openembedded-core &lt;jaipaul.cheernam=3D<a href=3D"m=
ailto:est.tech@lists.openembedded.org">est.tech@lists.openembedded.org</a>&=
gt; wrote:<br></div><blockquote class=3D"gmail_quote" style=3D"margin:0px 0=
px 0px 0.8ex;border-left:1px solid rgb(204,204,204);padding-left:1ex">apr-u=
til only makes 1.6.x point releases, with security and build fixes.<br>
<br>
Signed-off-by: Jaipaul Cheernam &lt;jaipaul.cheernam@est.tech&gt;<br>
---<br>
=C2=A0meta/recipes-support/apr/<a href=3D"http://apr-util_1.6.5.bb" rel=3D"=
noreferrer" target=3D"_blank">apr-util_1.6.5.bb</a> | 2 +-<br>
=C2=A01 file changed, 1 insertion(+), 1 deletion(-)<br>
<br>
diff --git a/meta/recipes-support/apr/<a href=3D"http://apr-util_1.6.5.bb" =
rel=3D"noreferrer" target=3D"_blank">apr-util_1.6.5.bb</a> b/meta/recipes-s=
upport/apr/<a href=3D"http://apr-util_1.6.5.bb" rel=3D"noreferrer" target=
=3D"_blank">apr-util_1.6.5.bb</a><br>
index ba1e3359ff..b3692b4db4 100644<br>
--- a/meta/recipes-support/apr/<a href=3D"http://apr-util_1.6.5.bb" rel=3D"=
noreferrer" target=3D"_blank">apr-util_1.6.5.bb</a><br>
+++ b/meta/recipes-support/apr/<a href=3D"http://apr-util_1.6.5.bb" rel=3D"=
noreferrer" target=3D"_blank">apr-util_1.6.5.bb</a><br>
@@ -22,7 +22,7 @@ EXTRA_OECONF =3D &quot;--with-apr=3D${STAGING_BINDIR_CROS=
S}/apr-1-config \<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 --without-sqlite2 \=
<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 --with-expat=3D${ST=
AGING_DIR_HOST}${prefix}&quot;<br>
<br>
-inherit autotools lib_package binconfig multilib_script<br>
+inherit autotools lib_package binconfig multilib_script upstream-stable-re=
lease-point<br>
<br>
=C2=A0MULTILIB_SCRIPTS =3D &quot;${PN}-dev:${bindir}/apu-1-config&quot;<br>
<br>
<br>
-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-<br>
Links: You receive all messages sent to this group.<br>
View/Reply Online (#253313): <a href=3D"https://lists.openembedded.org/g/op=
enembedded-core/message/253313" rel=3D"noreferrer" target=3D"_blank">https:=
//lists.openembedded.org/g/openembedded-core/message/253313</a><br>
Mute This Topic: <a href=3D"https://lists.openembedded.org/mt/122824543/168=
6489" rel=3D"noreferrer" target=3D"_blank">https://lists.openembedded.org/m=
t/122824543/1686489</a><br>
Group Owner: <a href=3D"mailto:openembedded-core%2Bowner@lists.openembedded=
.org" target=3D"_blank">openembedded-core+owner@lists.openembedded.org</a><=
br>
Unsubscribe: <a href=3D"https://lists.openembedded.org/g/openembedded-core/=
unsub" rel=3D"noreferrer" target=3D"_blank">https://lists.openembedded.org/=
g/openembedded-core/unsub</a> [<a href=3D"mailto:alex.kanavin@gmail.com" ta=
rget=3D"_blank">alex.kanavin@gmail.com</a>]<br>
-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-<br>
<br>
</blockquote></div>

--000000000000803adc0662fb18b4--
