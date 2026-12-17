Received: from mail-qv1-f51.google.com (mail-qv1-f51.google.com [209.85.219.51])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.19078.1797508277968523475
 for <openembedded-core@lists.openembedded.org>;
 Thu, 17 Dec 2026 03:51:18 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=ZmMttl4S;
 spf=pass (domain: gmail.com, ip: 209.85.219.51, mailfrom: alex.kanavin@gmail.com)
Received: by mail-qv1-f51.google.com with SMTP id 6a1803df08f44-923d573f6cbso4215586d6.3
        for <openembedded-core@lists.openembedded.org>; Thu, 17 Dec 2026 03:51:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797508277; cv=none;
        d=google.com; s=arc-20260327;
        b=Zd0M3AaazAFUOaL8vxOhq3hBPQXkzBYxrlzcOSE3eTB04BVwp+9WX6vrf0PwBxzKTL
         ZKle8QTzNd8qVz0i1zVVUzh9b8xxPaiLpnOl4TY8Rz2q4UwPaLra1aBU66lxv2zMWF+U
         CsbVXufbPiexuA8CB7Yl2Ze8YN4wc8Rd2Nt6fiIoH2/LicRcqmoDXQBxMelUdsGcxEoI
         wI21GWSvdSRIUMgyy0nxtFlqUZ6vVme5MNPwyv8GAKBr89NPXEtPiLiN7WGQS/ve8nde
         W+ttTtndldNkeygrcBkiA6R0zCuCAGCdrWShM2X/pjU5Y6vY6BZIqwVvyLM7X+aUA89p
         XDnQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=TOimAVU+nqyiV67V7s+JlU4XyPJVvIvVYDKPV9VGwe4=;
        fh=CvYVT5ZCSscigsHmgKr201ftZCIhVknB1CuyDJaaMTI=;
        b=ajb7Qz8CLymCWVVjvJlJg+SmhIOQw/m/LvUbO4rACFuS/9V8UDI5MW/XCUggW6fWuj
         Vr/hvmV+qOvmD5+N5jtXuS7wh7mLZCauPfb5FmtC1ZdVwaIzQk6QuiGFIu+w0xOXSA8r
         vx1r4uCUHeaoK2vQOLrnS76fgOg6NYZpJQVBGfKKyiJjmRs/vHE9oNdFBMrY/hWndxdD
         hTXrGdGLSvsZJPOhpftOK8ev4zwqyX3zc+W4Oj7LRvtrNwp9ss1RLFPe4wZkvRZc42V3
         ZVoiRhgdGR3croGG5GEfawdT+zOyQbos9bWU9fewtBC9+oYyr/0C6z9aPVZIv5aCI1x5
         F9pw==;
        darn=lists.openembedded.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797508277; x=1798113077; darn=lists.openembedded.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TOimAVU+nqyiV67V7s+JlU4XyPJVvIvVYDKPV9VGwe4=;
        b=ZmMttl4SEcxC3Xre/5gVqaXRoK5VWIzojsxMRHGIeuzw7XKzQT97OSqhWXiZC7yHs7
         2ZifNfv40mcFkmps5FaBCC7oYVpkzChqItlizJXTG/7dfseSuupWjoYcCKw/YKaeqtGV
         Ky/b05GtMBBMxM/hDcOmeNWM7XjpifdyVbVopzUGmH5mxd4xYw6D+5iekWtsK3lHIYlo
         ubNiBQQZX7o/UudrB0ZbACXQJ0xwif2R7vZuxLUVq6N/V7V3DdZtKjZ0uW93LEOJD2EI
         H9bQ5ZLNadWV1fEcIDzxE1UnPGkjTQH48m56+pQ9KetlDpd/I498xbymP0khkVrxBOc0
         Lzdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797508277; x=1798113077;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=TOimAVU+nqyiV67V7s+JlU4XyPJVvIvVYDKPV9VGwe4=;
        b=moOf4t+irwdIR68p2xOv3cWd6v/8eSFn4kDcMVZmyv5/d/h5N8oxdLhSzf1GGLdIrm
         FYdHKAzfWIprG60dp6w6taDfrD+MRdFC6lRKzOigYW59OMLwpMIIM6VKnrmuzwkit7su
         q6UQvzJWN2R2vAhUjjK+8z6NPdDc2lClPAX8fxE7augoOo34oEKLky/+P9yjecFujOE+
         L5n3c92hqRPURfVo1soyN61eIRezhvIDcw9RpVDHicX6CVNbwo944LxxmBld/9DkLfeh
         0qDNvcNOFi9znLZeYkXfu9AQ2nXlqP62dMr0Rf9FDpP40Z3UCtX/Zh/xpxCCPXzF04a6
         g6ow==
X-Forwarded-Encrypted: i=1; AL+hErHYqAe77PuFDPTAmwilvzDa+b8QYwU61cKhwhDrbr0VP1uL9BW1reLCfazACjzS//ngFY9fC9rUbCff0xZMoKs1Tw==@lists.openembedded.org
X-Gm-Message-State: AB4q+uGAMcmuXJHf2/ijE17pe8CKbbP5xNFkp+CZf9wiWpIHnQxeWXEu
	3GvKVI/tgvhALD4g1Hy0QOl1UksZLjg2vds0Vzw/C2ad9HtYd59dH6gLwMJOqmEEYk6fS2mC1IU
	uYMwLuDp+6w54AehAcvqzgzX7FdBtkxA=
X-Gm-Gg: AZFdTZfTUkt4Y1ciMyVTEtKtelnPslKF9M8HQTwNhk2Oznm5FyeSQhlbOv7xMvznB/s
	QCFAd4/ac65CN9yx+dlaPyXLbyMMDZ3onPCl1BqIZ3IOQziAPwX8WBkhXV7STzWuSZwLfkuGCsN
	TMlODrysPAf2AHULCQ3W+3PQFCo4Sh8ftlBXEpBxuinqDVj6vZsVicqX0tyIqVbj5S0RxFsJ10p
	LH8aDqSLcoX72MEKC+zRO2Yql/Gk+EgffIalx40Bs/ScfO42AkcoEyoP08ss9I97rl46XlfKye+
	X0WePP8B9JLwN1GfnAXIORAyY8Okxo1v0UeFuwmSveeiY3/LWnvAZx0csZf7e6PN+Fl+98J2ieO
	8R6DlnTgsbZJB/6YqBjyoDJQTT7LsHyrI4UK3Q1+8XkcPjuy6f6hH3hTu+k/kqvNZIaOnUbfYus
	f5qhH6JTxEW3sEOFufPYMUx97q/ktmQyR/SR/eNQ==
X-Received: by 2002:a05:6214:4a82:b0:923:e15b:d0 with SMTP id
 6a1803df08f44-924532d1482mr26563126d6.7.1797508276895; Thu, 17 Dec 2026
 03:51:16 -0800 (PST)
MIME-Version: 1.0
References: <CAHh=Yk8cN8h6T5evkmzvPS-LB=-o18F2eK+Dr-hWuyq7_HOJKQ@mail.gmail.com>
 <0B9D9507-FEF6-41F9-BD96-6E7A44A579F3@arm.com>
In-Reply-To: <0B9D9507-FEF6-41F9-BD96-6E7A44A579F3@arm.com>
From: Alexander Kanavin <alex.kanavin@gmail.com>
Date: Thu, 17 Dec 2026 12:51:05 +0100
X-Gm-Features: Aa3M54ol1SIt55T-vUxQt0D9H2LcO-EGrNhX6_QDUUlkq_ax12iIV4SMHxAfuz8
Message-ID: <CANNYZj-HfhFrHmkPCtatGqTPoXeEEYN1GEXO=d2fWX0K7vriXA@mail.gmail.com>
Subject: Re: [meta-arm] [RFC] edk2-firmware: generic EDK2 UEFI firmware
 support in oe-core
To: ross.burton@arm.com
Cc: Nylon Chen <nylon.chen@sifive.com>, 
	"openembedded-core@lists.openembedded.org" <openembedded-core@lists.openembedded.org>, Zong Li <zong.li@sifive.com>, 
	Greentime Hu <greentime.hu@sifive.com>, 
	"meta-arm@lists.yoctoproject.org" <meta-arm@lists.yoctoproject.org>, 
	Michelangelo De Simone <michelangelo.desimone@sifive.com>, Jose Quaresma <quaresma.jose@gmail.com>, 
	Nick Hu <nick.hu@sifive.com>, Alex Lin <alex.lin@sifive.com>
Content-Type: multipart/alternative; boundary="00000000000053462f0662d3029f"
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 17 Dec 2026 11:51:24 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253186

--00000000000053462f0662d3029f
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, 17 Dec 2026 at 12:48, Ross Burton via meta-arm <ross.burton=3D
arm.com@lists.yoctoproject.org> wrote:

> Absolutely it should. It=E2=80=99s bothered me for a long time that oe-co=
re has
> ovmf and meta-arm has edk2-firmware.  There=E2=80=99s a lot of duplicatio=
n going on
> here.
>
> I think a new edk2 recipe that is flexible enough to be bbappended with
> the right machine-specific configuration is the way forwards: qemux86-64 =
in
> oe-core can build omvf and the shell, and meta-arm-bsp can append it to d=
o
> the right configuration (and probably add more patches as needed).
>
> edk2-platforms would probably need to be part of core also as otherwise
> there will be lots of copies, but I can see this being more complex: it
> doesn=E2=80=99t make releases and different platforms may require differe=
nt
> revisions or branches.
>
> This is party why the meta-arm recipe is so ugly in places, and why I=E2=
=80=99ve
> been holding off merging it into core=E2=80=A6
>

I was going to say something similar: the ovmf recipe in oe-core seems
x86/qemu specific, and perhaps the right way forward is to
generalize/rename it to be shared across platforms?

Alex

--00000000000053462f0662d3029f
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div dir=3D"ltr">On Thu, 17 Dec 2026 at 12:48, Ross Burton=
 via meta-arm &lt;ross.burton=3D<a href=3D"mailto:arm.com@lists.yoctoprojec=
t.org">arm.com@lists.yoctoproject.org</a>&gt; wrote:</div><div class=3D"gma=
il_quote gmail_quote_container"><blockquote class=3D"gmail_quote" style=3D"=
margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);padding-lef=
t:1ex">Absolutely it should. It=E2=80=99s bothered me for a long time that =
oe-core has ovmf and meta-arm has edk2-firmware.=C2=A0 There=E2=80=99s a lo=
t of duplication going on here.<br>
<br>
I think a new edk2 recipe that is flexible enough to be bbappended with the=
 right machine-specific configuration is the way forwards: qemux86-64 in oe=
-core can build omvf and the shell, and meta-arm-bsp can append it to do th=
e right configuration (and probably add more patches as needed).<br>
<br>
edk2-platforms would probably need to be part of core also as otherwise the=
re will be lots of copies, but I can see this being more complex: it doesn=
=E2=80=99t make releases and different platforms may require different revi=
sions or branches.<br>
<br>
This is party why the meta-arm recipe is so ugly in places, and why I=E2=80=
=99ve been holding off merging it into core=E2=80=A6<br></blockquote><div><=
br></div><div>I was going to say something similar: the ovmf recipe in oe-c=
ore seems x86/qemu specific, and perhaps the right way forward is to genera=
lize/rename it to be shared across platforms?</div><div><br></div><div>Alex=
</div></div></div>

--00000000000053462f0662d3029f--
