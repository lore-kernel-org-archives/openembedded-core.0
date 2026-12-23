Received: from mail-qt1-f179.google.com (mail-qt1-f179.google.com [209.85.160.179])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.7728.1798021291412282526
 for <openembedded-core@lists.openembedded.org>;
 Wed, 23 Dec 2026 02:21:31 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=uT+1dn7M;
 spf=pass (domain: gmail.com, ip: 209.85.160.179, mailfrom: alex.kanavin@gmail.com)
Received: by mail-qt1-f179.google.com with SMTP id d75a77b69052e-55eafee7931so22623441cf.3
        for <openembedded-core@lists.openembedded.org>; Wed, 23 Dec 2026 02:21:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798021290; cv=none;
        d=google.com; s=arc-20260327;
        b=lCUbClm3BSFyB88ryEA5dr2Dy3oZ8+u2zGK20OGH0QaMO7/Y5PGMcgNzHfu3RbII6t
         13Ll8FFl374YizSaYXOnqaS0w4i6/wPR6CdJytxzBC0T8RkDTGi4v8xvXUA2RusZWbb/
         QUb+MwhDqIYkjX/6PP5Dnt9hArBYXf5NCmy7oAXuuQT0T2jYaS+e5LJHOHOE+HiGLfVR
         tk7+garm93FQBNoXIPPAqA2ULUIrobnFSN6VPB4u1h+oUgiMQc4m94w3bZq8MVHB/6no
         eK6+08aToWG/ffE4E/n+f1QDhxxv4Qz5f1KaMyEK6611XlQqc2V4+2+I6l1l4IJmW7rB
         oKpw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=j1TOn4fmgMeQpfaxlBDjKLPBARodoicWs27UINqJdi8=;
        fh=CrxWcJSA84QiYVpIQZSscr+QdZGLVDZQC9SpP91I380=;
        b=InrBW+xCFAOVUah8+AJAT/l7S3l2ah7Aydx2CVHefDRxW1Z+qbxQbGkcpMuwHaLhj8
         nwcC37bibEAw++BacaOHC6DkYJw2OMKopvKkjjsB74g1HxHS8VhwQNV+X+67Cw2Q1q3R
         1orPKsDEJnb4l9H6IydIXOA5LTU1vr8I8mieGH+xHmZ+NEZ9tbeMTN3JpQkZHLkvUAu/
         m9/iwAMNAZbGMFWPTLh7kPhOJVEb+txHRiDDM+d18bmPLkumYB7/ahmspOTMwjttn28L
         Z1O55W5PJpoPOIcr4fwy8DFxO/1XgC2qMXh+k43zSgLe77jj/d6EeP1YyzQoMh5nfgUj
         8tmQ==;
        darn=lists.openembedded.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798021290; x=1798626090; darn=lists.openembedded.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=j1TOn4fmgMeQpfaxlBDjKLPBARodoicWs27UINqJdi8=;
        b=uT+1dn7Mr4bKkoZz5IhbYNjDw3/niSwMskk7QCRlW01zZB9a+73ZvNLCGm8y5jaA9D
         H6Kzh6K93zelOkpcle3NpINE/BA9OZAksfeoA0Yg59JeuXlDDB2MBnHpOngx3kOeJdx5
         CGv1DF2mSkScr4jWm7iSIRvmOLSsloSqcYx23r0tZady7EhceUuJYzs3mR++Rc9vgycb
         JS3neGL3a/Xp3fZDW7WwMNJt92GXeyqoCXqbO3f8M6Xnl5pecM8gtDoqCalxPIV7nJ9x
         ZhDHZkd16pnPeb4ET4ZK097YBKy/DiblHWR99hN/rm+Z4YQOcZd65Ts2LOdvL7ZZsqij
         InXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798021290; x=1798626090;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=j1TOn4fmgMeQpfaxlBDjKLPBARodoicWs27UINqJdi8=;
        b=sbDoyH3VHwNpcyFLUccx0qzEqtA63xhf9JVZMookU9dn52hQ2oXz2xcrFxOC4ZXIZ7
         JuXAC0yy2TET0uDkPieGN4AjsyYEFTrb5sLih9QDvG1KhpNVC0QXghYVf4ra4Y5n09VC
         buE1mlI7DjsoKHM4K1NnOu5XP33uSzttxaT7oqT6gvo1ohgYZcqSqVnk1N3hD51UzzfG
         I0+oZW2X0X/d+w6JKlqcqLCcitQaq8lK0xJa1tpRKT+0ntcSblpW9HwUsucTmqSCDNuz
         MIcPrO54LYKmPc6agVVVSmTgXH9uZV1wNFyk13Kcjx/Y3LU8rnepjekjzj0JYXOP/rIX
         mSZg==
X-Forwarded-Encrypted: i=1; AL+hErFT4uvoTElAm4Jw/J7Q+fV/yaV0e4rIOkaeIm2H8mOhozBTblrZNCZ+iZXXTvxG0qFACfy3mZA2FPGjPLlLlU0btA==@lists.openembedded.org
X-Gm-Message-State: AB4q+uEykVs6SuGobMRTDIFEZYxhF8KTm+pwWIuo2wXw+ReRpAOo12r7
	Sa5TE0pUYOYEIxTuk+rvY3X/adTBLWR0m7JQIWxV+n4DO+m/s5Xc5jMt1ze+ZwqgsyqtmqD0+fQ
	s5kULeKw5jsGvhYBgvNzXADQpcb86VJg=
X-Gm-Gg: AZFdTZeKZe8PKo3gG7GuPKyyNp5eo9xz54pN4icuX5d5jPOua28q7V2R8M0Di1Tivni
	MlJRwaYBUc0GKQl6XIkipWyA6OgMYEHVOfs1F7bkD8HEg2mplpiuew3uRrNtBX15nNi9TBYx0f8
	q381hm1TDOWemBE3LHJGf1TtnHzZH8QmColcXc3zjcEIZYyauCB//u1r2JIdLxUwnvKq/C4YGf8
	utuiLFF3us0pOrzg1iLr+9alFa8ltgsPrioGbqNDkh7eCdctYHw4n70fEDb9v4my0nDgNcI+B4/
	Anig1nMhypoWoA088OK5GUuUEaptY63zxRtwQn3+DXFzbkdtH7MB4J31esW1LPWkg80QOQvRBYk
	F1nbvC/1ehzwNBdL5tfnq14PfJDBTDmVd4z/8P5XCdSjaVcF4IYTs+AVagBTqwX0PE2U/vTGUU4
	h2mM6KgkK1LD0zf6g=
X-Received: by 2002:ac8:5a41:0:b0:560:84ea:d895 with SMTP id
 d75a77b69052e-5608f42f2eamr87544151cf.4.1798021290203; Wed, 23 Dec 2026
 02:21:30 -0800 (PST)
MIME-Version: 1.0
References: <20261218224423.554153-1-marek.vasut@mailbox.org>
 <CANNYZj-=tEvdafzOZFm7HnEvNco5Sp-3EzXruXX=EB3YtOdknQ@mail.gmail.com>
 <463ba487-9060-4040-9706-798d05d26fe8@mailbox.org> <b9e8bf2072ea60c89bfb29e25a80abbba4b7f28c.camel@ericsson.com>
In-Reply-To: <b9e8bf2072ea60c89bfb29e25a80abbba4b7f28c.camel@ericsson.com>
From: Alexander Kanavin <alex.kanavin@gmail.com>
Date: Wed, 23 Dec 2026 11:21:18 +0100
X-Gm-Features: Aa3M54psK_-HDAq-0sqbbWE1XjoqJR-1Fb1gfVJ47aYP9x3XqdOEvkXImsb9kF0
Message-ID: <CANNYZj8Zg6m0cAEsYuOsfM4uONiM9iHV=N_4n_nkCOir4aWtwg@mail.gmail.com>
Subject: Re: [OE-core] [PATCH] lib/oe/patch: Restore Upstream-Status regex
 into qa.py
To: Daniel Turull <daniel.turull@ericsson.com>
Cc: "marek.vasut@mailbox.org" <marek.vasut@mailbox.org>, 
	"openembedded-core@lists.openembedded.org" <openembedded-core@lists.openembedded.org>, 
	"richard.purdie@linuxfoundation.org" <richard.purdie@linuxfoundation.org>, 
	"mathieu.dubois-briand@bootlin.com" <mathieu.dubois-briand@bootlin.com>
Content-Type: multipart/alternative; boundary="0000000000004d1e2a06634a7491"
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 23 Dec 2026 10:21:39 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253588

--0000000000004d1e2a06634a7491
Content-Type: text/plain; charset="UTF-8"

On Tue, 22 Dec 2026 at 09:01, Daniel Turull <daniel.turull@ericsson.com>
wrote:

> Thanks for the fix. The breakage is from my commit, and I
> only tested it inside bitbake, not patchreview.py standalone.
>
> Both of your options work and neither creates a circular import:
>
>   1. Define UPSTREAM_STATUS_RE in qa.py and have patch.py use
>      oe.qa.UPSTREAM_STATUS_RE. It's the smaller change, but qa.py is a
>      slightly odd home for a patch-related regex.

  2. Put it in a small new module that both qa.py and patch.py import.
>      Cleaner placement, at the cost of an extra file.
>
> I don't have a strong preference. Richard, Alexander, which one would you
> rather
> have? Marek, could you send a v2 with that one?
>

Going back to the original patch, why is the whole module imported for just
one constant? Is it possible to rather 'import UPSTREAM_STATUS_RE from
oe.patch' and avoid all the additional baggage? Or vice versa, if the
definition is moved.

Alex

--0000000000004d1e2a06634a7491
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div dir=3D"ltr">On Tue, 22 Dec 2026 at 09:01, Daniel Turu=
ll &lt;<a href=3D"mailto:daniel.turull@ericsson.com">daniel.turull@ericsson=
.com</a>&gt; wrote:</div><div class=3D"gmail_quote gmail_quote_container"><=
blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-l=
eft:1px solid rgb(204,204,204);padding-left:1ex">
Thanks for the fix. The breakage is from my commit, and I<br>
only tested it inside bitbake, not patchreview.py standalone.<br>
<br>
Both of your options work and neither creates a circular import:<br>
<br>
=C2=A0 1. Define UPSTREAM_STATUS_RE in qa.py and have patch.py use<br>
=C2=A0 =C2=A0 =C2=A0oe.qa.UPSTREAM_STATUS_RE. It&#39;s the smaller change, =
but qa.py is a<br>
=C2=A0 =C2=A0 =C2=A0slightly odd home for a patch-related regex.=C2=A0</blo=
ckquote><blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex=
;border-left:1px solid rgb(204,204,204);padding-left:1ex">
=C2=A0 2. Put it in a small new module that both qa.py and patch.py import.=
<br>
=C2=A0 =C2=A0 =C2=A0Cleaner placement, at the cost of an extra file.<br>
<br>
I don&#39;t have a strong preference. Richard, Alexander, which one would y=
ou rather<br>
have? Marek, could you send a v2 with that one?<br></blockquote><div><br></=
div><div>Going back to the original patch, why is the whole module imported=
 for just one constant? Is it possible to rather &#39;import=C2=A0UPSTREAM_=
STATUS_RE from oe.patch&#39; and avoid all the additional baggage? Or vice =
versa, if the definition is moved.</div><div><br></div><div>Alex</div></div=
></div>

--0000000000004d1e2a06634a7491--
