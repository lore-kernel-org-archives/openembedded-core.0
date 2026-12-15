Received: from mail-qt1-f173.google.com (mail-qt1-f173.google.com [209.85.160.173])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.2277.1797359101093585467
 for <openembedded-core@lists.openembedded.org>;
 Tue, 15 Dec 2026 10:25:01 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=hLaFrRKX;
 spf=pass (domain: gmail.com, ip: 209.85.160.173, mailfrom: alex.kanavin@gmail.com)
Received: by mail-qt1-f173.google.com with SMTP id d75a77b69052e-560292028e5so7732301cf.0
        for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 10:25:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797359100; cv=none;
        d=google.com; s=arc-20260327;
        b=PMMLJIoN79KYSrDXuP54MmLncyDqFuuTV36KPmLP5z7CQUOTqeDhwNch7qpM36iKzB
         yzp/WphIGxxiHKoR0/TiuF1vrbnVHPe4WvVwbbvxvffUxf5ALxohd/gMuXdN3oWbDE7j
         /2RSqjsDpkvy9FkVN2UshVMzhprXe2+toA2wMiPNRHUPXyD8q+yHn8P2euD0HnAqXqzg
         q4CMGRQta7aoXjT1HhMrodOiuYTcJbZ0iJY70GY/8OnzhsBqumzJ/uay07GxE3Z69Q4Q
         I3oNUcbsFXZS6dpEMbOft1RuU0k0JUCpqGBi9k8ZvE3xrRQc5jXztXwISu90cP65WHAQ
         pU1w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=AlClIvNadSV8cbpkWoH7sxZ99vLxI+scZmBwQa0kiPY=;
        fh=cd5F8yb5LRyfjqYMiywqittpSOP0dA8j82gsNb7/kDo=;
        b=WfIR4oGnYbdxuKglwOb3krfFzXOUPo85QbhSiVzkCXg3+xkKHl4jwhPnTwCIYKCz2h
         IOjjLlogxaY1m7eRGbMqTNDkgogpkgxotRmeienvxxkTcJF3TJyovzaG8Zgw4fpreaT0
         yJ68CgI/3Nrwi5/PNuyQUUrYl0dfNQJySwilcSm+nQkuYvtSTkgTU2d31uqBP6qZEFoy
         YVCOKc/ncRkp3f7fiFUgvkeBw1I1jUpGKTprbsVK8mvBVfO3z+NsbFEdOxEX4hUxv4Dn
         qP3TpvFpytX5VlWpcxExfSon86rBybLByHhZb0mcJbTADwLSDA9UIoXhYJ2P/onBUNp8
         6hsg==;
        darn=lists.openembedded.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797359100; x=1797963900; darn=lists.openembedded.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AlClIvNadSV8cbpkWoH7sxZ99vLxI+scZmBwQa0kiPY=;
        b=hLaFrRKXeZldLAdry0B2ZPZX1qDfURCIbEBBPmCQjamU79O9IubSpxkZzgIsacq3jJ
         oPIswDL+8lTET25U7BJA2ghUC0s5sX5wWwuLW2phXQR1GvU8dijm1ZZG2UblTMrJgEyX
         Mh0RTl0o8w/Qzh4oprthX13rIr/ha9O3eifN+TSYRHOAaoj6OxVXfddBxYZz3PUXLmsw
         LWtLUWgUNNqNtgEFXQusKZzSWgaLc2VbmTmpONLnIw4K/FzUlkCD47oZhbBHiCKz0uCJ
         RiIFpFQQIkU4XInWhqa8QByi/Tx5ZyDJtSc5InsonQ/Zx4hTGqQv2cgna5hZGSCwvqa8
         3qqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797359100; x=1797963900;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=AlClIvNadSV8cbpkWoH7sxZ99vLxI+scZmBwQa0kiPY=;
        b=yj/+ANUkr6TL1tGzGL59kX4p4XGz7o+/4uHsIMXPOrqPnwUOgA3s1gwHFwF/1MZa8r
         rxgnvnLanf5IzSK3FW+06DM09jcV46dBq+Q01z6puDHujkGFuxTtppWhZGqMYu4+eCiC
         2Bo3FOcKrGi+FHR3/lwx1AQUCtd1ktZ17GeVahvc/EtrFhu8N/AkO3ciH41KDqUCJJsQ
         uPJzQlatcKpCYVVj1q0V8g+Oa8IsL6+Hw/8bemKDQAwG1smgapLvFIYEUBM2MeuIanFG
         rvCOIH7av/ta6HuTSqOJ/sg2krPtF7bLGB2PaaMv1m0A+pU64bQSdFtomz4CG8xpr9D0
         DgoQ==
X-Forwarded-Encrypted: i=1; AL+hErE1jY+Qvxq3bkuq7KPFxfFPtq0kQhAWl7SsZ+I6YQWBfwyt9YSvb73wLII91hJANq2teECa1RIgaF3/pW2nMtQ3Hg==@lists.openembedded.org
X-Gm-Message-State: AB4q+uE8zE9JVcflZ3aCLLo3NhNm/Gt6KWxie40dSZsc6LjiMVBEIe+w
	EGMfjVECJeCC1xPWnBCiIJRxfXwtur4EBxWYe+6/JEYluMoWigM9hOWvQHb3Us65eNqjYr37U35
	JOZO8NrXZ1vl1pOih1AeFiWCNpITQNNJ3w3b/
X-Gm-Gg: AZFdTZd0LAYtwb8oU1qi+Ll5t5IlLijpu7dYONjJ7mjB9yxr+obi2pzedUf4X5UfUud
	XAqOyqxXgAm++vAcuiGzh+DyjBRoOYKnhxxIWwPT+EoXvQrc1uoCk7GWsHuTGzVNvykHs0rWjg0
	6CoyH9tS4jAgkzDoUONygzWImzV+BLzq95gDMrc7pWH1hpOOCcI0TAMURVSUKvBRn23u06nhkZO
	pk9g7NSRL4DOPGJj1MBmGeP3O+wWP5eNjtIdwq4jrOPn5DQGlUg816CO4Iura1A5gbIEjqdTQpo
	50t6e5+2bEDkN7Ji7zl/sTKrHVEk88fC1NzwLk6fkNV3enzWp5wv3sWzljWISWGhpIElJx2kPKA
	rkbnvapDyAAnlgq4RCp7iBnP359z6I+ucLJ2mqJTOtEWCAA6WRg2wA00p/GMVZKecfDDmdcI=
X-Received: by 2002:a05:620a:2688:b0:94c:adca:8f0e with SMTP id
 af79cd13be357-94cadca9719mr578318985a.55.1797359099983; Tue, 15 Dec 2026
 10:24:59 -0800 (PST)
MIME-Version: 1.0
References: <20261201-mfe-multi-cargo-lock-files-v5-0-6c4eae24ec27@pengutronix.de>
 <20261201-mfe-multi-cargo-lock-files-v5-2-6c4eae24ec27@pengutronix.de>
 <CANNYZj8v_+2kD44JgULOCWX9yHcyME+=qMRxFV=RZMO=ct_OfQ@mail.gmail.com>
 <mttnh5heo7umbsbryljyyojom6r5ckpeeudzgeozrzf26mjw6l@ytviq4wovxpg>
 <CANNYZj9=pAeEqnOf6PatezPo9qrJx0iiN8hjyUeWCL_hkNFNPQ@mail.gmail.com>
 <vzffoje5jelkdlhu7ybgybfsrocf4y7d3lbi25gth5mdovt4k3@epqxf3h7s623>
 <DNKBG1210Y2C.1WV8ASNVGJG2M@pbarker.dev> <emtozfp37q7mdsdpl5a6wobj4joe76xjkq7y5gmxmilm3r3agm@mspfe3ksjzbz>
 <DNLBZQZPLW8Q.SAKBYFE5FO20@pbarker.dev>
In-Reply-To: <DNLBZQZPLW8Q.SAKBYFE5FO20@pbarker.dev>
From: Alexander Kanavin <alex.kanavin@gmail.com>
Date: Tue, 15 Dec 2026 19:24:49 +0100
X-Gm-Features: Aa3M54oJBFMDg81ZJg11Bdbyn0UFgl-U-rOMJLPDlqCcEQ2gsX7IofUDDkESizY
Message-ID: <CANNYZj_F=2ADKjSYo+s5s34BLheXqrBvAn8YZ_gcEKwKcp08SA@mail.gmail.com>
Subject: Re: [yocto] [OE-core] [PATCH v5 2/4] classes/cargo-update-recipe-crates:
 support v1 Cargo.lock format
To: Paul Barker <paul@pbarker.dev>
Cc: Marco Felsch <m.felsch@pengutronix.de>, yocto@pengutronix.de, 
	antoine.lubineau@tld-robotics.com, peter.kjellerstedt@axis.com, 
	openembedded-core@lists.openembedded.org
Content-Type: multipart/alternative; boundary="000000000000b03ca40662b04670"
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 18:25:02 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252934

--000000000000b03ca40662b04670
Content-Type: text/plain; charset="UTF-8"

On Tue, 15 Dec 2026 at 14:13, Paul Barker <paul@pbarker.dev> wrote:

> Thanks for the extra info.
>
> The tarball rustc-1.100.1-src.tar.xz contains vendored versions of
> cfg-if with Cargo.lock files, both of which are in the obsolete v1
> format. These are:
>
>     vendor/cfg-if-1.0.1/Cargo.lock
>     vendor/cfg-if-1.0.4/Cargo.lock
>
> Looking at cfg-if-1.0.4.crate as downloaded from crates.io, this also
> includes the v1 format Cargo.lock file.
>
> This Cargo.lock file is not present in the cfg-if source repository [1],
> so it must have been added during the crate release process. Since
> cfg-if is now obsolete and will not be updated, we're stuck with this
> until all dependencies on cfg-if are removed across the Rust ecosystem.
>
> Given that, I think we do have to add support for the obsolete v1
> format, even though it's annoying to have to support a format that went
> obsolete years ago.
>
> [1]: https://github.com/rust-lang/cfg-if


Wait a moment. I'm still reviewing Marco's response to me [1] that came in
a few hours ago, so I do not greenlit this yet.

[1] https://lists.openembedded.org/g/openembedded-core/message/252895

Alex

--000000000000b03ca40662b04670
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div dir=3D"ltr">On Tue, 15 Dec 2026 at 14:13, Paul Barker=
 &lt;<a href=3D"mailto:paul@pbarker.dev">paul@pbarker.dev</a>&gt; wrote:</d=
iv><div class=3D"gmail_quote gmail_quote_container"><blockquote class=3D"gm=
ail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,=
204,204);padding-left:1ex">Thanks for the extra info.<br>
<br>
The tarball rustc-1.100.1-src.tar.xz contains vendored versions of<br>
cfg-if with Cargo.lock files, both of which are in the obsolete v1<br>
format. These are:<br>
<br>
=C2=A0 =C2=A0 vendor/cfg-if-1.0.1/Cargo.lock<br>
=C2=A0 =C2=A0 vendor/cfg-if-1.0.4/Cargo.lock<br>
<br>
Looking at cfg-if-1.0.4.crate as downloaded from <a href=3D"http://crates.i=
o" rel=3D"noreferrer" target=3D"_blank">crates.io</a>, this also<br>
includes the v1 format Cargo.lock file.<br>
<br>
This Cargo.lock file is not present in the cfg-if source repository [1],<br=
>
so it must have been added during the crate release process. Since<br>
cfg-if is now obsolete and will not be updated, we&#39;re stuck with this<b=
r>
until all dependencies on cfg-if are removed across the Rust ecosystem.<br>
<br>
Given that, I think we do have to add support for the obsolete v1<br>
format, even though it&#39;s annoying to have to support a format that went=
<br>
obsolete years ago.<br>
<br>
[1]: <a href=3D"https://github.com/rust-lang/cfg-if" rel=3D"noreferrer" tar=
get=3D"_blank">https://github.com/rust-lang/cfg-if</a></blockquote><div><br=
></div><div>Wait a moment. I&#39;m still reviewing Marco&#39;s response to =
me [1] that came in a few hours ago, so I do not greenlit this yet.</div><d=
iv><br></div><div>[1]=C2=A0<a href=3D"https://lists.openembedded.org/g/open=
embedded-core/message/252895">https://lists.openembedded.org/g/openembedded=
-core/message/252895</a></div><div><br></div><div>Alex=C2=A0</div></div></d=
iv>

--000000000000b03ca40662b04670--
