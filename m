Received: from mail-qt1-f173.google.com (mail-qt1-f173.google.com [209.85.160.173])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.15232.1797004794082104337
 for <openembedded-core@lists.openembedded.org>;
 Fri, 11 Dec 2026 07:59:54 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=vsVNqZnb;
 spf=pass (domain: gmail.com, ip: 209.85.160.173, mailfrom: alex.kanavin@gmail.com)
Received: by mail-qt1-f173.google.com with SMTP id d75a77b69052e-55d3563e50eso14549791cf.0
        for <openembedded-core@lists.openembedded.org>; Fri, 11 Dec 2026 07:59:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797004793; cv=none;
        d=google.com; s=arc-20260327;
        b=lmRCYtvLz4JONogyc3bCzZtEZQoHtIEq0GMC42azNOLCfwM0FJxmRW4/oiy8GKxPMB
         Y/RsvsphYL3DiQOok9unVpAa2c+0vls0po2inMqsXw+YjrUbJAO8dTrhaIcDDpH7T0RT
         avjzs26IGxZSf5uFhJngkRHbOhevyBB9PUNmXa5wVHy8mA0iQkOHrBHa4BIzdMUM8afL
         ZPDGbHglTjnw02og3miFuEdmL6r6r7qv3+j04Me5oaJWXCLlif71pGuYbHEZkKiZIhhX
         r8AMwgspW9Cjn/AG/5ziCK/P1geumJlSJaAKGKKc73FzY6F+bkcNGN1n7UvuCkkSN6wK
         LStw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=6QwmR5I7/GPbHTmZurYwZpnHpyTVM2YYNgOr16IQZLU=;
        fh=10sZVtyvF4lIJvkhbF2Gx1ZUPMDsNZIY4oU8p/jLDH8=;
        b=ShoixC/sR5Z6hbLUgz3cs05ITydkCTFpVM/I1Ndg3l6fR6WYjgr1K7XW6c+OGbJE55
         bbtwKkrwj7AIG7400WcDx/OEp8VXqGABoDu+MskgGjXhRKuWWHHEaxTW00p+VgZU13qq
         hQWZVtdWehEfNXEQP/Zuh9ij+izRZyzl7pB0suJ6RXxzhpza3ZQxwnY94TY/41iNqx+h
         Dc+l2sXn1k5kecM8IF4k42RuCRUcpikLQ8QDdRb2MZi6D4K01GAbhzqjF7tUvxcptQEM
         v4z41KT75uYlcajKSevlvhytmRlomSwRKFcHY+OtS2usQh34ElNMiToCLCRzvX1fI7QG
         y04A==;
        darn=lists.openembedded.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797004793; x=1797609593; darn=lists.openembedded.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6QwmR5I7/GPbHTmZurYwZpnHpyTVM2YYNgOr16IQZLU=;
        b=vsVNqZnb/c0uW3Mk1oOj8SNBn+EyeDKD0cm5Ga4Yjg78AWSUEKEF8/YoGwcRwy1BGU
         9oM21pjDvmASh4jfrTE8Q106YqsiV/SI+d3PPeKMT/OvQjxYmOaJpnWgCwh43HpE+2Jp
         /QZFMqWRC4F5mt5SsDmTlXoOw18XaUln1Yzq8mZhRrN+4VIRfVuRldbDZk8vxXBzW/6u
         hd+84hsnKsRmmMr0aZfLF5WxXYpmJZPkHAi2q97haGHCl8UbukgWCMx0tEBv9hmAPsmu
         rMos8z4eNH/c9uj12y0/YC4lfk4Ho7+Dd+mTLoW21gv5t2vDr1NosCRm+0IstYXxOfnr
         yTMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797004793; x=1797609593;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=6QwmR5I7/GPbHTmZurYwZpnHpyTVM2YYNgOr16IQZLU=;
        b=bD/hGU1H+fyic3wLj9bJoZ2lm/wyINHc02bkNNtHAlo4/vK47fA6gPC9xnArRyidcQ
         LlL5xg2vkISh8kDps/jefhjOp9fSvu3Rno3q05M9NrmoUNyrRVVOk9G0lilwUBSjKI3w
         1b7PuKImWOIycReig7Wxfqdv+nj4FjZbofErR/ssmczmu9pm0zydntcpQEbes2bIhlEJ
         zQK2+lCmywmOUSmay3HRf6Vg2w+23KVIdTwECP6lovqhyBMM8PNxCj6zoNKIjELtQldl
         C3FjevHC58wUfgnWTepxLOI4rrIpCMbH+UBdoKJ4+V21QbgBMrFCHrlExezT7+r74VzO
         t7pg==
X-Forwarded-Encrypted: i=1; AL+hErE2t/M78yn0ekX4ka1cvL4WtrRFS02QwYdLIvJXRSeu7uBpUPr3+kwQkpRBmbMwQU1apKJc2ywbXFL/sPYXT8jHSg==@lists.openembedded.org
X-Gm-Message-State: APuU4Z+KPMui0I5qm5YUoch3ItbBGPUAJV2a6ZBA/Wzonrr9g+/Hc2BV
	+/FLfBQma/5bedsqh0YCDS54qdLuonR8Dcc3tkRCvjX87WV+Dk/WDwrvAiCX7N27YIbF/MrMiU/
	9g36qEp+Vh6k2ldzRR5UZyUHzLFfJqTA=
X-Gm-Gg: AZFdTZcCivG4PpXD/8SSIgCHitu5p/m4G8lM0EQxWpMnyu/RyDOfX68epW1gWYJ1rYd
	tsfbc6/nq8Zh/tq3j3ncTB8pelRkxdTTAxHLYzdfo2DTl8/4gOG2F21BEuW2zRfe/gjbJpJsbbK
	WLnPFsxe39AFXTBUMs0LcB26XUa567dHffUCqJKc/h1mY7X6JIXv849ObzWBDY9V4NNS4/ShuVG
	IgMyjM2Uqf/OIyhC0RR4g5K8eG1IRs/yDM9fcbtjABe4DfvuRmh657n/stEe0apHNnr0u7PY/3Z
	2jzsfXGznxbk8iL94c2WG/KXOwt8VVFTPqnCqIz0+ILx/KGMEiQqWXlnlsQyvzxSH2PVjQNHEpQ
	gJas1n6ohCfN6I7f7TN1ByEKLcrlPCxOduQ69AsaUYJy2Ua4voB1OF0tl2v5r4/gw0S5BKEc=
X-Received: by 2002:a05:622a:493:b0:55d:2ac6:29ab with SMTP id
 d75a77b69052e-55e99135bc6mr53876551cf.54.1797004793147; Fri, 11 Dec 2026
 07:59:53 -0800 (PST)
MIME-Version: 1.0
References: <20261211151614.2737788-1-richard.purdie@linuxfoundation.org>
 <CANNYZj-hJiRsd8=KzDAc2exF2KX_0aXAdS61dMw9acVe8hjY9Q@mail.gmail.com> <3ABC7D15-4AD4-45D1-B33C-2363299ADC3D@arm.com>
In-Reply-To: <3ABC7D15-4AD4-45D1-B33C-2363299ADC3D@arm.com>
From: Alexander Kanavin <alex.kanavin@gmail.com>
Date: Fri, 11 Dec 2026 16:59:41 +0100
X-Gm-Features: Aa3M54rwVTO3Kjdi1KfoCaYcKgfaQfKsG0OicX5XqHPlcoTmQ0EYvgt4PWPQ12I
Message-ID: <CANNYZj_Zv2WsvyJJybxVh3gaG4_jQ-q8hu8npcu5sTqBCRjsAA@mail.gmail.com>
Subject: Re: [OE-core] [PATCH] pipewire: Drop spurious RDEPENDS
To: Ross Burton <Ross.Burton@arm.com>
Cc: Richard Purdie <richard.purdie@linuxfoundation.org>, 
	"openembedded-core@lists.openembedded.org" <openembedded-core@lists.openembedded.org>
Content-Type: multipart/alternative; boundary="0000000000005afa5d06625dc83f"
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 11 Dec 2026 15:59:57 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252654

--0000000000005afa5d06625dc83f
Content-Type: text/plain; charset="UTF-8"

On Fri, 11 Dec 2026 at 16:29, Ross Burton <Ross.Burton@arm.com> wrote:

> > This is not a native recipe! From memory (and that memory may not be
> correct), this is a target module that has an unfortunate -native suffix in
> its name.
>
> Do we need to rename these to pipewire-[foo]-protocol instead?
>

I just built target pipewire and yes:

$ ls
tmp/work/x86-64-v3-poky-linux/pipewire/1.6.12/deploy-rpms/x86_64_v3/*native*
tmp/work/x86-64-v3-poky-linux/pipewire/1.6.12/deploy-rpms/x86_64_v3/pipewire-modules-protocol-native-1.6.12-r0.x86_64_v3.rpm

Alex

--0000000000005afa5d06625dc83f
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div dir=3D"ltr">On Fri, 11 Dec 2026 at 16:29, Ross Burton=
 &lt;<a href=3D"mailto:Ross.Burton@arm.com">Ross.Burton@arm.com</a>&gt; wro=
te:</div><div class=3D"gmail_quote gmail_quote_container"><blockquote class=
=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rg=
b(204,204,204);padding-left:1ex">&gt; This is not a native recipe! From mem=
ory (and that memory may not be correct), this is a target module that has =
an unfortunate -native suffix in its name.<br>
<br>
Do we need to rename these to pipewire-[foo]-protocol instead?<br></blockqu=
ote><br></div><div class=3D"gmail_quote gmail_quote_container">I just built=
 target pipewire and yes:</div><div class=3D"gmail_quote gmail_quote_contai=
ner"><br></div><div class=3D"gmail_quote gmail_quote_container">$ ls tmp/wo=
rk/x86-64-v3-poky-linux/pipewire/1.6.12/deploy-rpms/x86_64_v3/*native*<br>t=
mp/work/x86-64-v3-poky-linux/pipewire/1.6.12/deploy-rpms/x86_64_v3/pipewire=
-modules-protocol-native-1.6.12-r0.x86_64_v3.rpm</div><div class=3D"gmail_q=
uote gmail_quote_container"><br></div><div class=3D"gmail_quote gmail_quote=
_container">Alex</div></div>

--0000000000005afa5d06625dc83f--
