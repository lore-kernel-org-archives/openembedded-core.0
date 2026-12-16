Received: from mail-qv1-f51.google.com (mail-qv1-f51.google.com [209.85.219.51])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.6965.1797412869510832321
 for <openembedded-core@lists.openembedded.org>;
 Wed, 16 Dec 2026 01:21:09 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=mEN2Z5Oz;
 spf=pass (domain: gmail.com, ip: 209.85.219.51, mailfrom: alex.kanavin@gmail.com)
Received: by mail-qv1-f51.google.com with SMTP id 6a1803df08f44-921cf98f9e4so9301786d6.3
        for <openembedded-core@lists.openembedded.org>; Wed, 16 Dec 2026 01:21:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797412868; cv=none;
        d=google.com; s=arc-20260327;
        b=JGTWUQY5l0Exo21zRIiSOH7ncc6vEw9gP2tqGeUBe1puujilYbQR5aLSUgioLkgm+u
         kgz4oNs2du+1bI7dP4KAy/RRYk251CeGCDBS7BCbEavMVLibMEyTdgSCWFqi4gymqF8l
         ZcjIuCRgPKw2g+tudmuIIJK5/IGlG6VAFlUqgJ/1HOer6+Go4t1VDTHtG1IAhgiOjEkC
         3JepmhqIY1iIMIWeodUMPhHnlAz6tcNdtbTmGs4/qnafdB4Fyoe9A3s01cq32IUm0sBA
         3Nc/+JxRkAXsX4M916Co8LBPGOlE3cW28EmIf6rqDy2bUhv4qFTJYqPjMuca/1j1oSAz
         V0Bg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=ycPjj8WOiRNTx2nKTSZnwiPpqxw46zPSj5tZu0WABOQ=;
        fh=t3rt7xZP7qBVFFO88dxMH7DfTu7REmIcMq4t7Vx2ncI=;
        b=BxH/QpbXbE7u2jQxgtv5ki2u01XErDNDzSpL8U4TUGVqJR123iNkxu5boGS2m0He5M
         IdzYhJrph5Mp1VcUyANGWJMs/YkZ0446/8zfV7d9CnFBByhl4aLBevNCcxvBfWWHReMo
         cP86eIG5OZ8neIieAEwrjP44LipZKM7YLL9uIPXFRN0aFAhbZLQOdr1LRU+zpCNoRVhd
         serPwCz9vRG9XgNspSm7iXRGB1LqI+V2RFn380J/5Yt5qNrcBwRO99W1/FS1ofi+9scy
         vN3gMe4wT9EF/gEpYw02you4SPIFqL/GxJai+IIsxEk1a8a26N14DA5DgYrwHHHypar6
         6tQw==;
        darn=lists.openembedded.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797412868; x=1798017668; darn=lists.openembedded.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ycPjj8WOiRNTx2nKTSZnwiPpqxw46zPSj5tZu0WABOQ=;
        b=mEN2Z5OzNphJgadHt7L5AP2Ec0BB//uN8amdYS3bCNqMB8nXdeMTiRU7uVfZTC6zaJ
         JpcOXhl+rsnfmKUYsMjBhNtZrsvWC5O7Jt0VBG+AYux/5Y407RiUQqqQ493yYYKTAD09
         u1pUMOvsnQDRW57Hzt16+aI1pfAFbZQL/eo47vrj79H9QZhgVPZNQmLklRfat/CFzZNJ
         to8ej6c40Fagu3GTdZkvnmrGgy1/iHth4nACE9O2Xq85Ynkup2QKgtsZwATfg6w3Oair
         8RCEs8922SDchNuovjifwizysBWoTQdNIIJEnpyu/l5VSyOqP7yf3UmrhWVSOeOBqIEN
         93AQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797412868; x=1798017668;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ycPjj8WOiRNTx2nKTSZnwiPpqxw46zPSj5tZu0WABOQ=;
        b=RKqeh9MEdxyMX84JlDNmPfVk4E5Olmk7lG39YQysahnqqyic+cLprisibEXa9lYiMG
         yEcybOgQaO0iYSe68VZppoM4+zuVlFXgWyMAFBUhZqqZm56m0y6Jgq3qslMhVKgynZGf
         Zp+9H7MvwvBDYfUznYjwzE65HiedFLGtwRUr1mpQO/IzdpXA2OUsuAvq8vGwgX35AraG
         pxU6CLgIqxBSt8Tn0BplyDROcXgXhlME8UYOF40UZXuGTtcxg+3Ek93m29vCOmEw3Urr
         NRhX/OvT15kdF/rm+LlL2lsXfqpyNd+WwEb/5alWKCKcJtcZ2VwUh/HcmTRvm8Bgvtwp
         L01Q==
X-Gm-Message-State: AB4q+uFz7YQuekFGkLtkbCvEKBRekFxApZxL8YiOI2PaJtO9eHGESO2J
	l7nj5jFXdslH3MA1LrgP547XP8ZeAaKTm0Ze3b0SFkCTkJGxTtk9eruaOdMUC3PDlV6pcAgyLL6
	gJPC04uuz6zurfVC9ki+QYK1002MW2PE=
X-Gm-Gg: AZFdTZcOq6f/5yWEcYgM3Uf9b1QAHrA33PkVu/W3h/SusC6xtSxS8Nh7yixEVCY1Grc
	TlRNiCrik43wJnr+JHu1c/BuiS7z3rF/CCAzCPxkjo+51XaRkrlyEEjSxhPVhL/PB8HnbwLXYRh
	sJpYnyx3fZFw492KS7+msc9j3pcQzCmJZLgdjMczzrcqyfqJ1ocV5+bH6+PgQv6EjmqcIUimjVz
	5twalNclwW0mMDpo2yN3ZHW1dGe3AX8AblPKTrp7tH+ueT9KVC+DJJfajUig27uIq0ys0U0FmfF
	9iurg0nOLf08QHqoew0i5giM0QiNBDQ6RG9288gaNehIwYoqPHjf7CHrCaUrZh5lzcBIxwkSZLP
	07yHqlrS9NhblPwziznmmQ9lUbU6p/MoRcbb/WF66wLch74SdSiEteL/DqDxNEV/tQC5e7Buza3
	1KRGrA3TrQionb2QalWaldA68Eekc4JZHSMY+XL64=
X-Received: by 2002:a05:6214:ca7:b0:921:bc58:c185 with SMTP id
 6a1803df08f44-924366a66f0mr33840556d6.32.1797412868567; Wed, 16 Dec 2026
 01:21:08 -0800 (PST)
MIME-Version: 1.0
References: <20261216071735.90164-1-bkosuri@qti.qualcomm.com>
In-Reply-To: <20261216071735.90164-1-bkosuri@qti.qualcomm.com>
From: Alexander Kanavin <alex.kanavin@gmail.com>
Date: Wed, 16 Dec 2026 10:20:57 +0100
X-Gm-Features: Aa3M54pXuuG_GyG6ZoziprH5brBPGLtvwk6M-OEUWMvqynx4yXwcDr-7i1BAjJk
Message-ID: <CANNYZj-NaETGAOtp3_0YjWabB_-CD6fpLvV4H8tPkVfdCGC76Q@mail.gmail.com>
Subject: Re: [OE-core] [PATCH] gobject-introspection: add nativesdk support
To: bkosuri@qti.qualcomm.com
Cc: openembedded-core@lists.openembedded.org
Content-Type: multipart/alternative; boundary="0000000000008bb93d0662bccb98"
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 16 Dec 2026 09:21:11 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253072

--0000000000008bb93d0662bccb98
Content-Type: text/plain; charset="UTF-8"

On Wed, 16 Dec 2026 at 09:21, Bala Sai Kosuri via openembedded-core
<bkosuri=qti.qualcomm.com@lists.openembedded.org> wrote:

> External SDK builds that generate GIR and typelib data need
> g-ir-scanner and the related scanner support in the SDK host sysroot.
> The existing recipe only provides native and target variants, so SDKs
> cannot include those host-side tools.
>
> Add a nativesdk variant, disable its own introspection data generation
> to avoid a circular dependency, and install SDK wrappers matching the
> existing target cross-introspection flow. The wrappers run target helper
> binaries through qemu and prefer the SDK target objdump when resolving
> shared library dependencies.
>
> Tested with a qcom-multimedia-proprietary-image SDK build.


Is it possible to see this SDK build or the recipes for it? I'd like to
know how it's assembled and used.

Also this needs to be tested in oe-core too, so it doesn't quietly regress.
Can you include nativesdk-gobject-introspection into one of the standard
SDK packagegroups? Can you add a test for it in meta/lib/oeqa/sdk/cases/ ?

Alex

Alex

--0000000000008bb93d0662bccb98
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div dir=3D"ltr">On Wed, 16 Dec 2026 at 09:21, Bala Sai Ko=
suri via openembedded-core &lt;bkosuri=3D<a href=3D"mailto:qti.qualcomm.com=
@lists.openembedded.org">qti.qualcomm.com@lists.openembedded.org</a>&gt; wr=
ote:</div><div class=3D"gmail_quote gmail_quote_container"><blockquote clas=
s=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid r=
gb(204,204,204);padding-left:1ex">External SDK builds that generate GIR and=
 typelib data need<br>
g-ir-scanner and the related scanner support in the SDK host sysroot.<br>
The existing recipe only provides native and target variants, so SDKs<br>
cannot include those host-side tools.<br>
<br>
Add a nativesdk variant, disable its own introspection data generation<br>
to avoid a circular dependency, and install SDK wrappers matching the<br>
existing target cross-introspection flow. The wrappers run target helper<br=
>
binaries through qemu and prefer the SDK target objdump when resolving<br>
shared library dependencies.<br>
<br>
Tested with a qcom-multimedia-proprietary-image SDK build.</blockquote><div=
><br></div><div>Is it possible to see this SDK build or the recipes for it?=
 I&#39;d like to know how it&#39;s assembled and used.</div><div><br></div>=
<div>Also this needs to be tested in oe-core too, so it doesn&#39;t quietly=
 regress. Can you include nativesdk-gobject-introspection into one of the s=
tandard SDK packagegroups? Can you add a test for it in=C2=A0meta/lib/oeqa/=
sdk/cases/ ?</div><div><br></div><div>Alex</div><div><br></div><div>Alex</d=
iv></div></div>

--0000000000008bb93d0662bccb98--
