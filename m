Received: from mail-qv1-f46.google.com (mail-qv1-f46.google.com [209.85.219.46])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.36117.1796219925341737661
 for <openembedded-core@lists.openembedded.org>;
 Wed, 02 Dec 2026 05:58:45 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=Sed1x8xV;
 spf=pass (domain: gmail.com, ip: 209.85.219.46, mailfrom: alex.kanavin@gmail.com)
Received: by mail-qv1-f46.google.com with SMTP id 6a1803df08f44-92157f2e8c1so124072646d6.1
        for <openembedded-core@lists.openembedded.org>; Wed, 02 Dec 2026 05:58:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796219924; cv=none;
        d=google.com; s=arc-20260327;
        b=gD+zn7srsn+PFVvSnAEW9iJPcJYNrMzfz/8bI/S6EuSEPhkB9ncbQpzqwFTnAjBaNZ
         HQqvgi799wbKW0gq8yS3jlfP4B8c/0z2+SgK/Tdcp+6+KGZ9Tvs53IuFzjShptvsfL0G
         RT1r7CGqRyeADOFCvn/rZFGrVDLkm9UGHKBmzRN01t0KYUpShFhcDUFn2DaHvnEcryi0
         f3vSjbCHizjlKFwyUaCOgR791ABnVJdoJr+cFhlOFe3vmPKAdSX2tXyUHC/O05GiDxCB
         ypwaGkq+f6Yr1DUUYCVv4kBStnTKfkI+yr0fBtWjiLNYkGo8WA2ues2qtoXODWEQtz8J
         l3Og==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=9YjHM++iRsYyJ7aj3UEUUEyh4ovKuiMZpkIiSDCngW0=;
        fh=yfj7fLhRmoz/wTwVStIJM76dWsN+zKB9ZJxu4XEhySk=;
        b=WABIM7lo6zsdr16Au5CJZSfF93SRR/1rWTrf66kYkYJ9voo2SEW3jDNdtK3jjhE0S8
         fF2g/wQAAZhLkd+cc1jGM2rsSByW4FdiYOR8aFyCRfzDa58qEyWSSQ7DXlBc7OP4AXHQ
         GwH1GKJetCPFNSgsy+KZDGYMuw9EQiod1fB9i1KXnc7YpRoJ4WjTFurQYT8LK1i1Vc2B
         NXe9dwwhkCpKDZebG3wwrQJ+YTWdNXED+Oi6IvlXDwrsEnA1EnbGGygEsJzWU/PmrETE
         OsIpT14vxxPuTXbNkbUu+LRZMToVBT0WyeMq1VMUqgx32ZFwxJJJvc1WgztJ5oHOCyUv
         FNVQ==;
        darn=lists.openembedded.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796219924; x=1796824724; darn=lists.openembedded.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9YjHM++iRsYyJ7aj3UEUUEyh4ovKuiMZpkIiSDCngW0=;
        b=Sed1x8xVPuP1jyyZ9/mz6VCNsUXYeT4r5mAZ65q10RzcI1bCPwqs5+ebUFkWNCMkzQ
         N6KiX5TTDo2S42ACDX32uMJvojgf8SDefuMemv/39doHsK1stYg/ji+BG55FUy5LLckp
         9P9VyftxSr+26ndHhGDbpeuZuFB+dDCkl7WbR15VLM263Kig5fQuWAgsZuQyIkjkTx6V
         5JrrPRvSwzuV4AK+8xj/BdfdbkRM3EGq0OdiG2+d9rjL7kJuNjIaqgN5IwD2GTCGp89f
         xlZDPqZj8Tc+IihAkIMIXfQTiT3VUzHc123hONXps+mbahQVEOjGi01AtFEqqsTnFpC6
         zKGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796219924; x=1796824724;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=9YjHM++iRsYyJ7aj3UEUUEyh4ovKuiMZpkIiSDCngW0=;
        b=CA0BhKPyQmM+Kltn7sBpJv3aUYWQAIRfKqLjAiqxthVFz093C7lB1Wru3q6J1r+AzQ
         ZBSHb/9qsq/oBQZX83pj+XZdJSP5usksy+T9kKcBniZRqQmW3omDenB+22wXwq03Lmn1
         QbdboTFVHJNMCwV8M41ccQRWAeUXGWEj0UyKDN2YY49wrPnknPoOYhKdKUlkLO371ahz
         wcV9/zfjT7QV6xU1Dzvz84ZBLvcsca3co9wmD2KSQd9hKPFips8hEdCVFnISkmSttIky
         0uz/t6ipxPWth6HWd9p6ECdQ7X1iNgqlXgiy4jZw9jv4y8QLgPfib7i3nnk7drOz1Aa3
         mIZg==
X-Gm-Message-State: APuU4Z/zzZCq8JNisicBAlKfjYTOQkrxojnc3Bh3WEoNTQ+4QB2hW5pi
	JAMYc+HKoLl/0ocKXKoGMuv/SJ7vDiOUInBrKeh11QrCzVLMAknA3X+eJeDvSIdModosdmpf3a0
	5hVAV9HYDuthmJgNCqbnoIZcbK9DiY20=
X-Gm-Gg: AZFdTZdOAisr69WTPK2rv5BS8C5FvahbyQt44KPYIB6ES5DGMO5A2X/YN5MjSsqaLDq
	IxI7ps5vXJV+GUz0kCYzFrRBiW6apdj0scTkZ2fC1KPQkbbjlpIuiAP/hkVSfOJF+0p9KwMWHU+
	Y3VCjyJGFNIrrWlmFWMQRr4jA+PgZ+QpyXTJNwXHzPNNbL3weNluHNKA9mQ/fVNGk4lTKYGZ4Cw
	5qj8GEu0EBrlncklL8hEd/pbiOztVZ1oEHWiaIPH6MucdXy9KrnUImMK1Oerv7LwN+atAjtR3VT
	LbYt5G0ExJDTXKl5BTHh2lsQuUsBr9e1VAehlL//JQVo6xxkooco5WOK1gBrsps2+qmoRn6Pgli
	xZj0kchB2+na9CcM1rJ1nDzfSQIVLfr9gn7stG69uZpAK1msJmkAjNqBTZ32Xslb7zm0Bsc8=
X-Received: by 2002:a05:6214:4010:b0:921:3766:8315 with SMTP id
 6a1803df08f44-92137668466mr754013816d6.35.1796219923151; Wed, 02 Dec 2026
 05:58:43 -0800 (PST)
MIME-Version: 1.0
References: <18ED3010F6D991D4.2226965@lists.openembedded.org>
 <3b335d1229c242094d84dba9bb955c0f3a37608c.camel@linuxfoundation.org>
 <CANNYZj8THGrfRd9_LL9z5Uaf5kdh3PUDnCDi4MKozcLVpaw5uA@mail.gmail.com> <9ee86b3af78ab7d9c01b13b74c4b8dd072772717.camel@linuxfoundation.org>
In-Reply-To: <9ee86b3af78ab7d9c01b13b74c4b8dd072772717.camel@linuxfoundation.org>
From: Alexander Kanavin <alex.kanavin@gmail.com>
Date: Wed, 2 Dec 2026 14:58:32 +0100
X-Gm-Features: Aa3M54qOnfbTsvMuCm6ckXzgrRxCcnfBO4yV1g2yPMRIFgxVOnAbGvPXpvqfIg0
Message-ID: <CANNYZj_bmTc0ePJZckmP4AbevgJ7mt+SJgZBYCCSJCOZszkA7Q@mail.gmail.com>
Subject: Re: [OE-core] [PATCH] bitbake.conf: Allow fragments after the distro
 is included
To: Richard Purdie <richard.purdie@linuxfoundation.org>
Cc: openembedded-core@lists.openembedded.org, 
	Peter Kjellerstedt <peter.kjellerstedt@axis.com>, Paul Barker <paul@pbarker.dev>, 
	Mark Hatle <mark.hatle@kernel.crashing.org>
Content-Type: multipart/alternative; boundary="0000000000007542b50661a70a34"
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 02 Dec 2026 13:58:49 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251833

--0000000000007542b50661a70a34
Content-Type: text/plain; charset="UTF-8"

On Tue, 1 Dec 2026 at 18:50, Richard Purdie <
richard.purdie@linuxfoundation.org> wrote:

> > There are caveats I can think of.
> >
> > 'require fragment' means that it's not anymore possible to look at
> > OE_FRAGMENTS (or other variable set via addfragments) to tell that
> > something is enabled.
> > Fragments also have non-specific summary/description assignments,
> > which would step on each other if directly included?
>
> Those are valid concerns. Perhaps we should:
>
> Have a "enabled fragments" equivalent to BBINCLUDED
>
> Add an "enable-fragment" directive so that conf can specifically set
> one?


That should work, I only worry a bit about confusion this could create. Is
one supposed to use OE_FRAGMENTS in some places and enable-fragment in
others? Would a fragment be ignored quietly if it is enabled 'incorrectly'?
I think back when fragments were first implemented, we decided against a
new directive in favour of a variable? The implementation should be careful
about this.

Alex

--0000000000007542b50661a70a34
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div dir=3D"ltr">On Tue, 1 Dec 2026 at 18:50, Richard Purd=
ie &lt;<a href=3D"mailto:richard.purdie@linuxfoundation.org">richard.purdie=
@linuxfoundation.org</a>&gt; wrote:</div><div class=3D"gmail_quote gmail_qu=
ote_container"><blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0p=
x 0.8ex;border-left:1px solid rgb(204,204,204);padding-left:1ex">&gt; There=
 are caveats I can think of.=C2=A0<br>
&gt; <br>
&gt; &#39;require fragment&#39; means that it&#39;s not anymore possible to=
 look at<br>
&gt; OE_FRAGMENTS (or other variable set via addfragments) to tell that<br>
&gt; something is enabled.<br>
&gt; Fragments also have non-specific summary/description assignments,<br>
&gt; which would step on each other if directly included?<br>
<br>
Those are valid concerns. Perhaps we should:<br>
<br>
Have a &quot;enabled fragments&quot; equivalent to BBINCLUDED<br>
<br>
Add an &quot;enable-fragment&quot; directive so that conf can specifically =
set<br>
one?</blockquote><div><br></div><div>That should work, I only worry a bit a=
bout confusion this could create. Is one supposed to use OE_FRAGMENTS in so=
me places and enable-fragment in others? Would a fragment be ignored quietl=
y if it is enabled &#39;incorrectly&#39;? I think back when fragments were =
first implemented, we decided against a new directive in favour of a variab=
le? The implementation should be careful about this.</div><div><br></div><d=
iv>Alex</div></div></div>

--0000000000007542b50661a70a34--
