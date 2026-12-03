Received: from mail-yw1-f180.google.com (mail-yw1-f180.google.com [209.85.128.180])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.292.1796318387169828270
 for <openembedded-core@lists.openembedded.org>;
 Thu, 03 Dec 2026 09:19:47 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=C7kSEAqB;
 spf=pass (domain: gmail.com, ip: 209.85.128.180, mailfrom: raj.khem@gmail.com)
Received: by mail-yw1-f180.google.com with SMTP id 00721157ae682-8b315dd057bso63407b3.1
        for <openembedded-core@lists.openembedded.org>; Thu, 03 Dec 2026 09:19:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796318386; cv=none;
        d=google.com; s=arc-20260327;
        b=dYR8O0jhof+oZnVmqXrYNf4S9IQMgI2Ci2mRq9YqinKoPB3f3yDNqC22wZvzD5LSic
         u7WLvtoDa2EoJQBYLFMU53dYEtZtQCk/1d88EHUuRNY5soEVzsLhrICzjj6zb8cxapO0
         Zy3rkA2RwxWygjq8HmX/geIYWwHdCOlkTVkiJPKmk30+MlsZirTF63n6WxnTolzPJp9o
         tdJ4AHO+bAt2llVM/8sz1tA5wUcmou9Fbotiw8cUWOJwAF0QoKDcO677Siboia0t2pw7
         9+vGnkCaaLPMB8z+CYxcs3vyvRyLxSbrlVW/6REP/6vDwD9Zc0fgn+FzZ4pgJtwipK88
         UVOw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=n3xgvxE5ZyLJdgGFo9PDuektMIk3XsVqZk2BOBFUmcs=;
        fh=o0d5YiXyM9OpnYMhI+/wHhbhl0rUXz5jLbOKsWSX+Ao=;
        b=myi6KfIKb8rBc5wFJjFhklY6RTMf31eH2+yHHQxx40Xo1Ommx7MdHVOsQAvl8P74Yt
         IB8tVeXzX0zSGPRGt4/I+YNdE0fTvnkCvh9/FUr3ujDNgmG61h63Ptuk86vJGy9obH+F
         aeCk6ODIViDHaAjY8Ii+Vi0XB4tk+wJ8JKiUhqbaGp7ApxfrW+Pzffmz7MSY+pbu/22j
         xSWwtLcYPGM0K07TQg1Zc/ZLO/yLPUCkX6MKaYoeu6OWcTtzcggQdg+QRxlJpBC8Dni5
         bsS3GwEaxZY5vrlMtnxA6xPZ3pi+tozZH/mZ7JcdnleYPAxjFu3XvbEpKJ2x9pNf0Ldg
         +hqQ==;
        darn=lists.openembedded.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796318386; x=1796923186; darn=lists.openembedded.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=n3xgvxE5ZyLJdgGFo9PDuektMIk3XsVqZk2BOBFUmcs=;
        b=C7kSEAqBT/iU48Jik10+u2ILhen5UyRBrOEZTd9G0z8GDuRxTwXbumiMNJM9lksckN
         7iku5iuEizNZOg4E/wSQ0bOEMvO7dYwEzeOESmE7NDmKOId0WVP3qNJgBQkwY4xcOsMS
         UerTTDcxe964hOpb7Kgg6b1bN0SlIEBuVRpgCpou/DqNmDPewiUT+Yvlc4uoKFDghiXv
         BVfr9957xYK4962CfiUIgSAybaaMKuAMHLA2C6VIFAj3ujOedKG8rUL7s6IW33yXOgmy
         XcPTPnIXX3ODUqVCbKAPJIb8vH3km/t6xnbUXci2xtobog7pL3EtF7Lkl6YbFbV/zP5+
         yZ/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796318386; x=1796923186;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=n3xgvxE5ZyLJdgGFo9PDuektMIk3XsVqZk2BOBFUmcs=;
        b=MnpB573J7LhgC7wnkC+rzcqtovhevzsbSf8EBS9Ks7vIcg3os2h6KKf1URJ+Dsy0Fr
         4P30h35s6zEz5etLb4OgP6a8hvmuT8mzOM9t7CSPvIn2t8lwyFDJMXo9NjsfbpEBI8I3
         y5IEEB1urlWkkp9tUy2lZQ4Sr4HBlnsANBVopTuXb8byN8XCwle7G1jBtAelLOz11lYy
         +bO9T2QYr4CFYA0+tjbE2Qm5IeNtl9MWP6gTpKywO9t4zOZJAetrzpLV19nh/3uO5e/p
         cbMMuf22nq9a623aVuzIMpY/NcP4ZuW9Pi8uCaZbuY7gt3Zvg8Nd4QB+qt1Mn2X31ns3
         C5Sg==
X-Forwarded-Encrypted: i=1; AL+hErF+m3hLz9FxHnO9wUR78zLFioyX6kNMtneykc8R1559OLF/Na9GIWUp0OG8Ob9VlytVTITxvEcs/JO3mtftFWKILg==@lists.openembedded.org
X-Gm-Message-State: APuU4Z/6URi3HcVdqxnSpicsDV1NKfszobVlN+IS9XQBAyh7wox0AH+B
	+4T0Pkz4nM+3IeUj4XUZuh7SDv1UBC1qs1vQCIpmrehGVsY1BcUqo9VdjDBfBHhDTEXyy2Nzb4b
	naB0iCCIurcFQa7xw3NhHMb/+06m7vGRNvdFc
X-Gm-Gg: AZFdTZdejGYSKECra9Lw/87eg539Ao4zw98YfceBs9Pw1Dm24g4Ax8l1Y82C6dfUAjY
	womkygkOcxgw1wjNeR0Yo/94Vib5VCzSj6bgypm7Ghw5z3CXYr8kdCpluQ1ubENc5q9uDsHr3dV
	4UWQFw34gzFydY4eLcnOLYwctXdzXCQA4D+KH1Bk1eErWoKrQuc6Rv/IIhSbEH14qXfeROQNjsq
	CSn12P1owxkO12vK0LP1lLKjwlHZw8gOGqIAbbMZPSUDkEjYorXzgdjRyz3h0CwdLVPtqk6ap6c
	zRbwiRU9XYwn2fT7KQim9Xhehowgn78e/Hz7Sdj/zVAdsGHNwU63/2UAa7rvP7qIyt5qfWVcYVF
	N2aSRvv3ds2AkZxmr/mBp6SwrlENnqDuUjvymFX2i4SAmeOu18ixlockG4+njgK7WQg/GTsFiIY
	JBzlJg6/KN6hE61VH9tfyGTO6R739vINkY078ljCLQpsGFh8zH4jqgZn+nbDPAm0c3bD025eUV/
	s4n9yHbcT8hXaF5pwTnul7M/BHkSeFNOweCHCjw5jgBOj9HXMSDkvy8cxeN3AeXnSXBD7yPWkLP
	dsXjJ/0+3ExhnYKdr8i1IgtuCBcZsnqLXnWTdGh9n1Y86W0CnLnBoewR6/YioyReJg==
X-Received: by 2002:a05:690c:3010:b0:8b4:f787:a170 with SMTP id
 00721157ae682-8b52044088dmr219190427b3.13.1796318386196; Thu, 03 Dec 2026
 09:19:46 -0800 (PST)
MIME-Version: 1.0
References: <20261128174750.1470765-1-khem.raj@oss.qualcomm.com>
 <CANNYZj_Og04TCsh2AHu4a5iTvi4FTtU-05FjfT+N1BEDp2uPXQ@mail.gmail.com>
 <CAMKF1spaJRopSSXPAxQrRid4+N3j7f-PQzDtjNsFYDS-OT9ruQ@mail.gmail.com>
 <CAMKF1sr_5JLq6QnR_+y36ZPX5UkaZvuiCD_XY38MuWCsa-LYWQ@mail.gmail.com>
 <18EC93E16142486E.2062891@lists.openembedded.org> <CANNYZj-Li-7R3UYuwWF0SeC35xL7o2m1xBxHvvSfZn2ML=2dAw@mail.gmail.com>
In-Reply-To: <CANNYZj-Li-7R3UYuwWF0SeC35xL7o2m1xBxHvvSfZn2ML=2dAw@mail.gmail.com>
From: Khem Raj <raj.khem@gmail.com>
Date: Thu, 3 Dec 2026 09:19:19 -0800
X-Gm-Features: Aa3M54pqQUa8hSdbKAlQN-6gTou-ma3J7DPO-rjqiX2yxDPbzmxSLTx8bqWE_ao
Message-ID: <CAMKF1srZEon6SjrrYwULUv5rSvqifRZr27dHdH5u3jDaTVpfJQ@mail.gmail.com>
Subject: Re: [OE-core] [PATCH] avahi: Mark the upstream version as unknown
 until 0.9 is released
To: Alexander Kanavin <alex.kanavin@gmail.com>
Cc: Ross Burton <ross.burton@arm.com>, openembedded-core@lists.openembedded.org, 
	Khem Raj <khem.raj@oss.qualcomm.com>
Content-Type: multipart/alternative; boundary="00000000000050172e0661bdf7a8"
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 03 Dec 2026 17:19:56 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251911

--00000000000050172e0661bdf7a8
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Nov 29, 2026 at 9:28=E2=80=AFAM Alexander Kanavin <alex.kanavin@gma=
il.com>
wrote:

> On Sun, 29 Nov 2026 at 18:22, Alexander Kanavin via openembedded-core
> <alex.kanavin=3Dgmail.com@lists.openembedded.org> wrote:
>
>> So we could perhaps change that logic to have the alpha/beta/rc exclusio=
n
>> only in the default regex (or not at all), and fix up any fallout. Avahi
>> would be the only beneficiary though, so I understand if you don't want =
the
>> hassle.
>>
>
> And even then there's a mismatch: upstream tags 'v0.9-rcN' (using dash)
> but we set PV to '0.9~rcN' (tilde, to avoid the version-going-backwards
> issues when 0.9 finally appears).
>
> So forget it, let's just take this patch :)
>

Thanks for the review. I agree, we can take this patch and hope it gets out
of RC phase


>
> Alex
>

--00000000000050172e0661bdf7a8
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div dir=3D"ltr"><br></div><br><div class=3D"gmail_quote g=
mail_quote_container"><div dir=3D"ltr" class=3D"gmail_attr">On Sun, Nov 29,=
 2026 at 9:28=E2=80=AFAM Alexander Kanavin &lt;<a href=3D"mailto:alex.kanav=
in@gmail.com">alex.kanavin@gmail.com</a>&gt; wrote:<br></div><blockquote cl=
ass=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid=
 rgb(204,204,204);padding-left:1ex"><div dir=3D"ltr"><div dir=3D"ltr">On Su=
n, 29 Nov 2026 at 18:22, Alexander Kanavin via openembedded-core &lt;alex.k=
anavin=3D<a href=3D"mailto:gmail.com@lists.openembedded.org" target=3D"_bla=
nk">gmail.com@lists.openembedded.org</a>&gt; wrote:</div><div class=3D"gmai=
l_quote"><blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8e=
x;border-left:1px solid rgb(204,204,204);padding-left:1ex"><div dir=3D"ltr"=
><div dir=3D"ltr"><div class=3D"gmail_quote"><div>So we could perhaps chang=
e that logic to have the alpha/beta/rc exclusion only in the default regex =
(or not at all), and fix up any fallout. Avahi would be the only beneficiar=
y though, so I understand if you don&#39;t want the hassle.</div></div></di=
v></div></blockquote><div><br></div><div>And even then there&#39;s a mismat=
ch: upstream tags &#39;v0.9-rcN&#39; (using dash) but we set PV to &#39;0.9=
~rcN&#39; (tilde, to avoid the version-going-backwards issues when 0.9 fina=
lly appears).</div><div><br></div><div>So forget it, let&#39;s just take th=
is patch :)</div></div></div></blockquote><div><br></div><div>Thanks for th=
e review. I agree, we can take this=C2=A0patch and hope it gets out of RC p=
hase</div><div>=C2=A0</div><blockquote class=3D"gmail_quote" style=3D"margi=
n:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);padding-left:1ex=
"><div dir=3D"ltr"><div class=3D"gmail_quote"><div><br></div><div>Alex=C2=
=A0</div></div></div>
</blockquote></div></div>

--00000000000050172e0661bdf7a8--
