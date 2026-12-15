Received: from mail-qv1-f48.google.com (mail-qv1-f48.google.com [209.85.219.48])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.2783.1797360548179577392
 for <openembedded-core@lists.openembedded.org>;
 Tue, 15 Dec 2026 10:49:08 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=T5k+kD5n;
 spf=pass (domain: gmail.com, ip: 209.85.219.48, mailfrom: alex.kanavin@gmail.com)
Received: by mail-qv1-f48.google.com with SMTP id 6a1803df08f44-921365696d9so8664176d6.1
        for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 10:49:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797360547; cv=none;
        d=google.com; s=arc-20260327;
        b=gjxpzd6nFgXFqqXsuHYAIzgeIUoH23m1Rd/a1GkeIc3VRUKQBRfYTOpz2/lN70ScLG
         mL7MM7x4WTk0svV0Yl27VfhZeX3msiNL4KyzmujnRNuPGNo+oNGvQWIAGusGtg2XRmRd
         eboXGAiI8vo1TH+1meqWqeAewbJTPnVjtiv8Hgh8OczDb/CvEr9dNUyEqN/qACjIOuf6
         lUd9DN/0OfaZP/uDyPxpTMFCOr/HbEDDvrD1U5nF2kwPtFaUHE6AHU0fLYdfNwlwmmtf
         8N4EeY/dvZAUhuSAAJvd2sjNMwC7AO2q+FOBmq4m25aafPzarlH2Uk3S3ZOpg65WB0s5
         7Lug==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=FomLceXeC59NrcIA5TaSZVcCyIWNvaD8BrrTBVFtKVo=;
        fh=AQ+7cDFHX38zB5KnD6+P/JA2FHw2xOo1FU1OY8yDmIU=;
        b=WDKVfOgWZCK3rla5XhK4CuVP+qb/eXE5sYf5ypd3+ls40LI5HSRatwxl9uaNtEkMXk
         a73XYBv+13xeyNHsSSW0ViM/l2NC4VuWV8dhFZBbY08T++fEkCpGXWLRRo2l+pd4yuPh
         lPetieDeQWu3MlFZCOw3qPQsTbeTVx+sHZ6x2SHpAMUkkdEPdb/Vq6k+5hatWoT9S5ep
         J0P8LFgJfRN4FONw6VGfxLIdRHO++g0JaCmnEjesxNXc+6veviwMGekamdmJE6B+eWUD
         7DxZLsSAw4x8feCYqNVTkkZqQqIhdv04J620/Tof922KxF6GYBmKmGdZQhwFY6D8JLel
         C3Zg==;
        darn=lists.openembedded.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797360547; x=1797965347; darn=lists.openembedded.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FomLceXeC59NrcIA5TaSZVcCyIWNvaD8BrrTBVFtKVo=;
        b=T5k+kD5nQ+31qJu9OOahwXVSshsPyj/N8H9lyXLO2z5tkuPETbdBbnDBtIvYHEgFNY
         22D+0rX72YialHoHSOtRbQkYTbokKazVjgGKKriP1ZsFSD1LMCsXXSIL5XWnM0OZn/K8
         GrBJz7vZSXCV6z/HGbIk8IUwcxBq3+3kHi64uhRqF55C5Z5cMWyPB0Wqsg8jV84Y1rsH
         /vVVBpGDfyVInw5QuC5+WzNbRKhTNRQMhtEL+YKmLpqYXTwaNC25cyJk6g/bLcmhvOlQ
         cWQLUUw2y9JEVobh1yuIde3IohgS7lC61W59ptnPG1djuhFrCF8R/ABSsIkUB5dIligB
         g8oA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797360547; x=1797965347;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=FomLceXeC59NrcIA5TaSZVcCyIWNvaD8BrrTBVFtKVo=;
        b=FuzD9631GoG3iqEWenFOYc8MiNF2SLitD+cVeGyJBjMb9iKPHlz8vyONUIHA4656QL
         ityaxcFwD6E7/UR6Qwqh41384agnrG/4aa/wDgHTvGK+hX7o06ssv+PtC7OuquiJt9J5
         cX02MQSwzSyFePBM7FF3RtghlY1ihBvRkFQkAhZYom2h0rDEGMuaX9iBO2S5IJ2cdlQc
         JHieailvIK3FX6ePr0Sdo+Tqhc9Z43eIcLM8Wh8RQqqckpfGHI0I88ejeoBJZBrtskG+
         F5SUQR4OJ4MgYmgXIcdY3VgcyBNfphg7sJ0aZpTDPsJ2eMdHjfNYHW1P+05PXUu7bZ68
         i+3w==
X-Gm-Message-State: AB4q+uFLuy1WKjYPpS9GjKsvp5/FXxnYK6r9Uv1e1Yd/iRSvqAqlof7f
	IT4scpZUVwBltpabjAS5H5rxyF5Ii6BEVijk7s0lsAyE5UKq9YuZNyAZ2VI5z0y3OWM8IZY9VFd
	tQnGp/Dv366a7va0Qf9AqO7e3oICs780=
X-Gm-Gg: AZFdTZdiikiu0WZS86AYAFY1rQ7uWjGxsiWhWV37eTDOb36juGROjjIlP7f63JZF/dN
	/h1pN+0VhsHfK8ryd3mKPMAn/NW4D1Pre1ja4Oog9THayh4HqhEko/DcegH/Z9Or2odlCR8W9Vb
	aCyiiTdL7A67xV2pQtd7G9LFTDferfGvXm9lQ+IEfBflWeW8Mfg2dtywVqHmiewH7cF9PMyKd22
	/31ZxjUoC3iiL5hzoufBZb9Qt8XH310ZygiVs/eKiUJi453xYhHvfVPS4+leX9ufVFniEI+CLnU
	INjF2Dhp4txrYylBeSNLFDb5eFGoe+NtMDt7w9S1HB/CLh/30e06ixpX0ePMf8JK++gjAQOPHgp
	DpSULXTWpIDEJa1DLoL7B+rOrCRgYFz6P3IMF8AhNAlJjfUjViZe2Mown9yhB/5wAJmgpBej2FI
	9uV6E44cAd7JpvFsTM
X-Received: by 2002:a05:6214:240d:b0:924:329f:3c88 with SMTP id
 6a1803df08f44-924358cb4aamr2377806d6.56.1797360546983; Tue, 15 Dec 2026
 10:49:06 -0800 (PST)
MIME-Version: 1.0
References: <20261201-mfe-multi-cargo-lock-files-v5-0-6c4eae24ec27@pengutronix.de>
 <20261201-mfe-multi-cargo-lock-files-v5-2-6c4eae24ec27@pengutronix.de>
 <CANNYZj8v_+2kD44JgULOCWX9yHcyME+=qMRxFV=RZMO=ct_OfQ@mail.gmail.com>
 <mttnh5heo7umbsbryljyyojom6r5ckpeeudzgeozrzf26mjw6l@ytviq4wovxpg>
 <CANNYZj9=pAeEqnOf6PatezPo9qrJx0iiN8hjyUeWCL_hkNFNPQ@mail.gmail.com>
 <vzffoje5jelkdlhu7ybgybfsrocf4y7d3lbi25gth5mdovt4k3@epqxf3h7s623>
 <CANNYZj_Y7hX-t3K+pY7ReM3KvohDXBGw_=9XnyVScJXJ1Htv+w@mail.gmail.com> <l5ogadq4dfkqvvtxvz525rlnaeads4b4tt7vrzdbtaxepmlcop@yqcfrokogupm>
In-Reply-To: <l5ogadq4dfkqvvtxvz525rlnaeads4b4tt7vrzdbtaxepmlcop@yqcfrokogupm>
From: Alexander Kanavin <alex.kanavin@gmail.com>
Date: Tue, 15 Dec 2026 19:48:55 +0100
X-Gm-Features: Aa3M54pSCKa1JtICPt-kqsY6Cx7CCz9kQlpjDRgYbCd4OelsvnqPdmAeE3J9T0s
Message-ID: <CANNYZj_6VETBkaGVH0diMJvXDAO8oe_Bs=gbGApTUHdMUeU8Lg@mail.gmail.com>
Subject: Re: [OE-core] [PATCH v5 2/4] classes/cargo-update-recipe-crates:
 support v1 Cargo.lock format
To: Marco Felsch <m.felsch@pengutronix.de>
Cc: openembedded-core@lists.openembedded.org, peter.kjellerstedt@axis.com, 
	paul@pbarker.dev, antoine.lubineau@tld-robotics.com, yocto@pengutronix.de
Content-Type: multipart/alternative; boundary="000000000000efb84c0662b09cac"
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 18:49:12 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252936

--000000000000efb84c0662b09cac
Content-Type: text/plain; charset="UTF-8"

On Tue, 15 Dec 2026 at 13:44, Marco Felsch <m.felsch@pengutronix.de> wrote:

>
> +do_update_crates[depends] += "rust-native:do_populate_sysroot"
> +CARGO_LOCK_SRC_DIR = "${STAGING_LIBDIR_NATIVE}/rustlib/src/rust/library"
> +
>

This is the piece I was looking for. Doing this is hacky and there are no
promises that this will continue to work: the library sources are installed
by the rust recipe to that location for the purpose of building the kernel
(specifically being able to run 'make rustavailable'), and shouldn't be
used for other goals.

I'd suggest you rather follow what the main rust recipes do, and include
rust-source.inc/common-source.inc directly into the needed recipe, so the
complete set of crates is available in ${WORKDIR} and you don't need to
separately maintain and fetch them in SRC_URI. This allows dropping both
the v1 support patch and the multidir patch that add code without tests for
what honestly is a marginal use case with a single user.

@Paul Barker <paul@pbarker.dev> FYI.

Alex

--000000000000efb84c0662b09cac
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div dir=3D"ltr">On Tue, 15 Dec 2026 at 13:44, Marco Felsc=
h &lt;<a href=3D"mailto:m.felsch@pengutronix.de">m.felsch@pengutronix.de</a=
>&gt; wrote:</div><div class=3D"gmail_quote gmail_quote_container"><blockqu=
ote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px=
 solid rgb(204,204,204);padding-left:1ex"><br>
+do_update_crates[depends] +=3D &quot;rust-native:do_populate_sysroot&quot;=
<br>
+CARGO_LOCK_SRC_DIR =3D &quot;${STAGING_LIBDIR_NATIVE}/rustlib/src/rust/lib=
rary&quot;<br>
+<br></blockquote><br></div><div class=3D"gmail_quote gmail_quote_container=
">This is the piece I was looking for. Doing this is hacky and there are no=
 promises that this will continue to work: the library sources are installe=
d by the rust recipe to that location for the purpose of building the kerne=
l (specifically being able to run &#39;make rustavailable&#39;), and should=
n&#39;t be used for other goals.</div><div class=3D"gmail_quote gmail_quote=
_container"><br></div><div class=3D"gmail_quote gmail_quote_container">I&#3=
9;d suggest you rather follow what the main rust recipes do, and include ru=
st-source.inc/common-source.inc directly into the needed recipe, so the com=
plete set of crates is available in ${WORKDIR} and you don&#39;t need to se=
parately maintain and fetch them in SRC_URI. This allows dropping both the =
v1 support patch and the multidir patch that add code without tests for wha=
t honestly is a marginal use case with a single user.</div><div class=3D"gm=
ail_quote gmail_quote_container"><br></div><div class=3D"gmail_quote gmail_=
quote_container"><a class=3D"gmail_plusreply" id=3D"plusReplyChip-0" href=
=3D"mailto:paul@pbarker.dev" tabindex=3D"-1">@Paul Barker</a>=C2=A0FYI.</di=
v><div class=3D"gmail_quote gmail_quote_container"><br></div><div class=3D"=
gmail_quote gmail_quote_container">Alex</div></div>

--000000000000efb84c0662b09cac--
