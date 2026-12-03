Received: from mail-yw1-f175.google.com (mail-yw1-f175.google.com [209.85.128.175])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.207.1796318225012426774
 for <openembedded-core@lists.openembedded.org>;
 Thu, 03 Dec 2026 09:17:05 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=naTegkKf;
 spf=pass (domain: gmail.com, ip: 209.85.128.175, mailfrom: raj.khem@gmail.com)
Received: by mail-yw1-f175.google.com with SMTP id 00721157ae682-8b4d07494b0so13525797b3.0
        for <openembedded-core@lists.openembedded.org>; Thu, 03 Dec 2026 09:17:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796318224; cv=none;
        d=google.com; s=arc-20260327;
        b=HNguoeffjL8+w5qrjAt9cXD4i2bjlNb4jkGFEWqNLtkYM7BYmJKzhDccfkNwFtMXix
         yD9Y3JKvq67Y464Y1qeDGhraJ27ev57E8OAg3sRjZ2kSWf5zxyccfww0sw4dHkIGE7aE
         BDcevTymxGkpj9b4Ftmy4isfzhBCsC123WXRa/clCfZQzKGg/vbmOqkyjnLFOpzegF6u
         c7mLrjxH9tRcNmiDBOucBO1Gxap0nATxRE1bfhFRo9yH3PTYwiCntcAvmE/r/lEuJL/u
         IeoOtmfVM0PIZd/upk4RSP0Hp6U6EyMjrIdp6LJW58Gk+IPOr08SmiMEUaRtPT/pgRrh
         PHLg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=ws7eE1EYeSixh+EgP0YhcatLZzXCTWQ7HbBrwOgq2v8=;
        fh=uQXJSX5HQdV7Bpm/5f7E3gHiMp+QkR5hG5gig+zP85k=;
        b=kk0Ml1hsMGBUcphbc4rFDSN+1FWJ6TJLqZH7/iPu83HGQv9D9aeUdWdTgzmeOY5LEe
         NKAkUJJTNKN3QSnBN5YTLL32XwXrIM1Z35iIxuuC5E8AD+/mUHpS/dotPwmbaP6+SF2Y
         CMSmkPh7xS2MKbMO8y1UwoiYAhagRt1oBaCNyakqY+wl2MsJ+R4kKAjCq6n+W+WSgYpg
         VFaH6NYhiaBaBeiv0Zvpaw4MOrHRbCpxEfhTCsplnScr+YggGBPtVxvLACgG/5eY+Gct
         CKoClsNYQioasdb/rtBVEjfdRYeNq7sRR1/jE7Leg+680MhC9g4Hy8E4uUnVsqq/xE31
         m0Sw==;
        darn=lists.openembedded.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796318224; x=1796923024; darn=lists.openembedded.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ws7eE1EYeSixh+EgP0YhcatLZzXCTWQ7HbBrwOgq2v8=;
        b=naTegkKfcq4wrI1Gs82M5viOuj1GsBdcq+T3DQOwPY2bxjmvPxNlKJQGWhWIYG2nQJ
         5FYVtgmIV49ntKCtCM3bBLB7L0uSjVLqm6SwW/SBnwC/eJuHnBmwNaDK8YVjJohSn0HK
         C9yBWO+uakwBD7sYBTFfsdTgBeOtKmTK2GqreQxEsNuJankx+8NBF8dO/4BncOcYC5DE
         SEZK7MG+j1IFFYQuHN3iFHIQ6oxDf2MFM9I9fvpJ708PuGDs1lS00OlinQ1KnXDjQ32B
         3TKtDM/gZ030sLGpcZz05CVKe/nwfK4URPJeQpwMSHt0QuTFsxNQK85ElIdw3KzCw4Om
         c6Aw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796318224; x=1796923024;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ws7eE1EYeSixh+EgP0YhcatLZzXCTWQ7HbBrwOgq2v8=;
        b=MIuyU0HnaWBJm/QQPQkNRfkA6vK9qj82SH8aHoUgvPefXE2TOwT4gAJsU8dxJtjW7y
         5XFjZNmaLpTZ2AFuu2PU1e1/sq9Sf4t330a9XZJ7CWuAn8WliADQVXkOhhVIQbwXlGuB
         +QXWjXbrzQjD29Jxq6w32TM7wfzekDo2c+nTQSlRxJMiFd+1oLdZ6LjrFCUBocUlwqcZ
         mmkzT/vi8RnGE7/K3t92Gxrj+Xv/ZrpK3Ghoynfzbr6ZEx3axk08z6wF1tIVtzstoam0
         XZOUEWf3rbwE0lQPL48mDkcOCCXqat5s6EKEeg/FDGWhSdBPR/Zp23ZAd1V9yyqKrRP0
         glLQ==
X-Gm-Message-State: APuU4Z8+tTiHZNVBjzD7aYD6AJIy0NqCV2sZeDNQioVOw9jtZYwT5wDL
	CQjqDS33y2dy1RdukTBVebzkPhYrnLYT6n9n9oWZCeBgoWuZ8VnqO7g1+agfr/jCgbFQvMK1h1m
	W0PH3X2iL05lofxIoEiQbqLAKdZFMXhGB+doD
X-Gm-Gg: AZFdTZf0ocdxDmwjc6Z/ifdbpJzOi3IKE+zBSStFbK/4zJE0fR0uJfOpOWFPFIXT9EH
	q0SjDuSEDhyLorfwJUWCX4+wn0t9czLDX7xXWcUNhMWlgxoUngDvN3XW515EBhuIukJZ6MPn+tT
	ELNXJqgns3FZeMjxrRUyHFTO1NcY5oEUy83gVH9zWUQRm3f67Sezm+9L/dmRADi8FgVC2y6fZ/m
	JxhcVPdI/I4LGqEFjPnj5X84oachaE7r3Xczbas2HBL9UDLJngcbXXtcuHNnt6UuSs7DteJjIT9
	5z8bHWQp61SM4l5xe1YNhckO4Mx5D4JjwJ5uN1qDyUyvyEQqOYY0jKy9+YT8EtiRcpDttnbmKYU
	tzx3YgGXEuhZo5gCflFsAvG207FiIfXg4PVvVYLe8zBnbQ5ksGaaNuqpDG8VZiEYKHygvo4UoY3
	HnOmEqWls074zGm+XNnOlImTTGmHvNlJ60dlpzkSc64+bCfjKKVw4lhbzt4NZgTB+4MNXs6VJl8
	Fv29bzNxFKsmffSGO0k2R+chCVc2TAW/B2hPAk4hjcK8UXSJScmjvh+o1OYJfj5ve2ljFruschd
	7mbMP+uL2J0y6YrquhRNfcAghP9d8Armp/rDNXJmH2g/C8UHDQ8hBQsmEdD9jYyCGg==
X-Received: by 2002:a05:690c:6813:b0:8b5:6dba:d1db with SMTP id
 00721157ae682-8b5f5a90321mr13748237b3.15.1796318224051; Thu, 03 Dec 2026
 09:17:04 -0800 (PST)
MIME-Version: 1.0
References: <20261126165819.1624670-1-khem.raj@oss.qualcomm.com> <20261126165819.1624670-2-khem.raj@oss.qualcomm.com>
In-Reply-To: <20261126165819.1624670-2-khem.raj@oss.qualcomm.com>
From: Khem Raj <raj.khem@gmail.com>
Date: Thu, 3 Dec 2026 09:16:37 -0800
X-Gm-Features: Aa3M54r6VRn2GDVIEVSrn9dcDptjrHbYkRJdOBffNmSNIsqolLZl7A8Er_cAuBc
Message-ID: <CAMKF1srPbkycOrQYjsFa09P9nOkPS2aTM_+47p3E81NdtjZgyQ@mail.gmail.com>
Subject: Re: [PATCH v2 2/2] packagegroup-core-buildessential: Add clang with
 clang toolchain
To: openembedded-core@lists.openembedded.org
Cc: Khem Raj <khem.raj@oss.qualcomm.com>, Ross Burton <Ross.Burton@arm.com>, 
	Paul Barker <paul@pbarker.dev>
Content-Type: multipart/alternative; boundary="000000000000a5f2010661bded1d"
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 03 Dec 2026 17:17:06 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251909

--000000000000a5f2010661bded1d
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

I see this patch is still pending, any feedback, concerns ? I have tried to
address the review comments thus far.

On Thu, Nov 26, 2026 at 8:58=E2=80=AFAM Khem Raj <raj.khem@gmail.com> wrote=
:

> When the target is built with the clang toolchain, python's sysconfig
> and perl's Config record ${TARGET_PREFIX}clang as the C compiler, so
> anything compiling on the target through them fails when only gcc is
> installed:
>
>   FileNotFoundError: [Errno 2] No such file or directory:
> 'x86_64-yoe-linux-clang'
>
> The target clang package installs the ${TARGET_PREFIX}clang symlinks.
> Add it to packagegroup-core-buildessential
>
> Signed-off-by: Khem Raj <khem.raj@oss.qualcomm.com>
> Cc: Ross Burton <Ross.Burton@arm.com>
> Cc: Paul Barker <paul@pbarker.dev>
> ---
> v2: Drop anon python from ptest.bbclass, it slows things down
>
>  .../packagegroups/packagegroup-core-buildessential.bb            | 1 +
>  1 file changed, 1 insertion(+)
>
> diff --git a/meta/recipes-core/packagegroups/
> packagegroup-core-buildessential.bb b/meta/recipes-core/packagegroups/
> packagegroup-core-buildessential.bb
> index 2cd67ad05f..d33af54d26 100644
> --- a/meta/recipes-core/packagegroups/packagegroup-core-buildessential.bb
> +++ b/meta/recipes-core/packagegroups/packagegroup-core-buildessential.bb
> @@ -29,3 +29,4 @@ RDEPENDS:packagegroup-core-buildessential =3D "\
>      pkgconfig \
>      "
>
> +RDEPENDS:packagegroup-core-buildessential:append:toolchain-clang =3D "
> clang"
>

--000000000000a5f2010661bded1d
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">I see this patch is still pending, any feedback, concerns =
? I have tried to address the review comments thus far.</div><br><div class=
=3D"gmail_quote gmail_quote_container"><div dir=3D"ltr" class=3D"gmail_attr=
">On Thu, Nov 26, 2026 at 8:58=E2=80=AFAM Khem Raj &lt;<a href=3D"mailto:ra=
j.khem@gmail.com">raj.khem@gmail.com</a>&gt; wrote:<br></div><blockquote cl=
ass=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid=
 rgb(204,204,204);padding-left:1ex">When the target is built with the clang=
 toolchain, python&#39;s sysconfig<br>
and perl&#39;s Config record ${TARGET_PREFIX}clang as the C compiler, so<br=
>
anything compiling on the target through them fails when only gcc is<br>
installed:<br>
<br>
=C2=A0 FileNotFoundError: [Errno 2] No such file or directory: &#39;x86_64-=
yoe-linux-clang&#39;<br>
<br>
The target clang package installs the ${TARGET_PREFIX}clang symlinks.<br>
Add it to packagegroup-core-buildessential<br>
<br>
Signed-off-by: Khem Raj &lt;<a href=3D"mailto:khem.raj@oss.qualcomm.com" ta=
rget=3D"_blank">khem.raj@oss.qualcomm.com</a>&gt;<br>
Cc: Ross Burton &lt;<a href=3D"mailto:Ross.Burton@arm.com" target=3D"_blank=
">Ross.Burton@arm.com</a>&gt;<br>
Cc: Paul Barker &lt;<a href=3D"mailto:paul@pbarker.dev" target=3D"_blank">p=
aul@pbarker.dev</a>&gt;<br>
---<br>
v2: Drop anon python from ptest.bbclass, it slows things down<br>
<br>
=C2=A0.../packagegroups/<a href=3D"http://packagegroup-core-buildessential.=
bb" rel=3D"noreferrer" target=3D"_blank">packagegroup-core-buildessential.b=
b</a>=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 | 1 +<br>
=C2=A01 file changed, 1 insertion(+)<br>
<br>
diff --git a/meta/recipes-core/packagegroups/<a href=3D"http://packagegroup=
-core-buildessential.bb" rel=3D"noreferrer" target=3D"_blank">packagegroup-=
core-buildessential.bb</a> b/meta/recipes-core/packagegroups/<a href=3D"htt=
p://packagegroup-core-buildessential.bb" rel=3D"noreferrer" target=3D"_blan=
k">packagegroup-core-buildessential.bb</a><br>
index 2cd67ad05f..d33af54d26 100644<br>
--- a/meta/recipes-core/packagegroups/<a href=3D"http://packagegroup-core-b=
uildessential.bb" rel=3D"noreferrer" target=3D"_blank">packagegroup-core-bu=
ildessential.bb</a><br>
+++ b/meta/recipes-core/packagegroups/<a href=3D"http://packagegroup-core-b=
uildessential.bb" rel=3D"noreferrer" target=3D"_blank">packagegroup-core-bu=
ildessential.bb</a><br>
@@ -29,3 +29,4 @@ RDEPENDS:packagegroup-core-buildessential =3D &quot;\<br>
=C2=A0 =C2=A0 =C2=A0pkgconfig \<br>
=C2=A0 =C2=A0 =C2=A0&quot;<br>
<br>
+RDEPENDS:packagegroup-core-buildessential:append:toolchain-clang =3D &quot=
; clang&quot;<br>
</blockquote></div>

--000000000000a5f2010661bded1d--
