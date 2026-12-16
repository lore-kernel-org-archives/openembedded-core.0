Received: from mail-qv1-f42.google.com (mail-qv1-f42.google.com [209.85.219.42])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.1026.1797440616136057724
 for <openembedded-core@lists.openembedded.org>;
 Wed, 16 Dec 2026 09:03:36 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=mTkfRwod;
 spf=pass (domain: gmail.com, ip: 209.85.219.42, mailfrom: alex.kanavin@gmail.com)
Received: by mail-qv1-f42.google.com with SMTP id 6a1803df08f44-9243f3dfa76so4699386d6.1
        for <openembedded-core@lists.openembedded.org>; Wed, 16 Dec 2026 09:03:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797440615; cv=none;
        d=google.com; s=arc-20260327;
        b=hru8D555+KAPr7PlZNgOkbRAGiaB9Zw3J68jyv10Ao/U6a1DePNEC5uf0cgu7X/Gxu
         QPuXLVbjuBql/ZVC5ArH6nEJD/u1T6DiLECuuOXz0t+Em4/MlObzNR8w17ZTEcYYCZJc
         gXfW7IGIVR5clG3gUn0OUDuZQ+0V/MGjIxOwEiejmf0oOr4a11zAr0CcFNU1heRpXOEA
         PXer8VljG6Kcyh9XB9lbp/X5SMIUGYXu8RrnOaHhp0cE7y0L+ulVrXwVPmwcpLN8sMC4
         Bu9Klth4SUJQrOxxoG/5bslcvEuulAjJXWLY6VT80qTs9YbacNLRUvkRB0rVIosEjdOR
         4OSA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=srgUuyhKEQnpfk2vm0ZkJDTJ2RbiXooL961PxIWY3IA=;
        fh=+pWC8nmhn6zM2tQ4Zg6KLkESeNP1fLALD9TDMVP6F88=;
        b=XD4H2qPHs8cmQSTzq517fJvKVBgGlvwCkA59YI0I7wXoBSGKPmbUMee6JVITprBXYv
         kdDrQf4uEvxEIaeLH31fHmIaEjupTqIbOvvZSjIMqwZ8bYoj6E+9Wk6UtynOTYBa8Qp6
         X/mnbxsvUEfKZfJwBBhr/y6A1uADkR4j5jCrJKHDHLWTRObW/WRgDjr4X2OvLPr3kdn2
         Re6VcQMRN0G7hjEWOGLfG21WFTlAHynYVCVWX0BHIIDS6H3ituqFXtio3YdIaAJRfcge
         mrGlHHxncsdfVVbrPSdScxOiBWtx/d+r6VogY3wtVuh0WQK3uGhynp2PdsvR4UOg6uOp
         zBEA==;
        darn=lists.openembedded.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797440615; x=1798045415; darn=lists.openembedded.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=srgUuyhKEQnpfk2vm0ZkJDTJ2RbiXooL961PxIWY3IA=;
        b=mTkfRwodc8AMKr2OqervEKwrl44q776gxP4gJOFqFbytuT3ZweMeQ5D9u7zasj3+Qs
         bX1uOJQIEK7ugq/gsiCUXFMUYgF8M/2RhqdNS3y/DH5FfGYkgyJ/Hd+b35lbfOcFaBqR
         kmQstkGtIgyA1obtvkLJwwe5BCApjkjuv98lO6SmEl5wiwN4MiK7UopNvRfM15CPffCe
         cxiOg2AOavTSbiz2G3UgjRfhQJucGw5R3o+LJ6suBne66jgKGmoDuvTvNg8bsXMnIQqI
         NgRICCCZNjw/APHyP/bRPQAmgREY60tZ2KdZh+yEbj4gaWFCDFATMVguvUVzhbcAoSql
         v0hA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797440615; x=1798045415;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=srgUuyhKEQnpfk2vm0ZkJDTJ2RbiXooL961PxIWY3IA=;
        b=RcGLgHvOc4pHuKseyCoqxNQaaW2NXSdrXppP4sphMj6DnF2O1p02XmBtQLA26qLnlm
         YqAX+mnQbLbjwHGq75I61liCZlkyDiPUXZ6eMOYgTSmMfT8N5wjnwOEOcwEDeYQkq3OM
         QIyx8t9pdIfj5vF9Awej7RMflA93WLfz3tRrjDau+FV24LSNjyJA8d6zTzHDArc3Bvc+
         fydGm1QB2RD2eIhrfnPDw5D2rNHYc2vY2pXnN70Je4HVJn1sq/spvbsvetWz1QwauoPR
         tiwGc8TPKsruE2sctJxM+dKVs8DCKi4c2UDsdWAe2fkvQ63zEmH1mpKZJ67F6GllWoas
         R1Dg==
X-Forwarded-Encrypted: i=1; AL+hErH3HyorvkKsKyg1XSdlUFIHUx3ZpeG/nS0kfjxzzQ2P1f14BI0nySzwnMWYfFT5mvk2bDgWzo8snIOBAbIQhT+N7Q==@lists.openembedded.org
X-Gm-Message-State: AB4q+uGLveIx1m/Q4S7mUwtiPBuPfSAvRqvD+4nmcfaMzQql1mP5yBZF
	vdF6uQtfZXL2L1cJa+Mg/7nMDthrItingSkCnFWM36LYH1algw/U0bhAY0xNY4VvbZ64nErv7G5
	DlMkX0+ECT2IoP06wd1qR1+QvmmK1FEw=
X-Gm-Gg: AZFdTZf4IIcmVbdFs1CD0IVNIcWw0+247KFAqU+hG7NdFDn7+tDdYgQgN+EOtmpuQjA
	2ROhLouG6U77R48QS1HZDsvbo790HwRq4CYc+EJnwx2D1jnGxTIQjG9htVlEA8Qom/V7wNLHUyV
	eaV2orFsi0QaYeaWdGK1QCbn2wm2Anxnd0eM63y75y64/2YKRaK7OND3l4er/suCSxQQrEhVxuD
	H708aMW33Alb0vZRCQeSFRAiMgPcHurOBiYpVqgYgEYcN65LCCHaL+FRGVUeJZBnxpr8nclMaFJ
	zUZSCQ4vbfzyfYlXWfP8vo3ffcLlYv3Ibuuo4hsY7NwBvvKYANdGl6LKqZL7mJDQz+fmsH8N3bH
	G2SaDurZ9z/ltwL79eTvICGe6pdWEFwEuHbRE8UfAdxaeM5M6jaTPsRAK84e3pGIL8F1JaU0ryA
	uzz9UoALYWJeUi0bmiPw==
X-Received: by 2002:a05:6214:2685:b0:924:20e5:8c70 with SMTP id
 6a1803df08f44-924366823f4mr55835506d6.17.1797440615022; Wed, 16 Dec 2026
 09:03:35 -0800 (PST)
MIME-Version: 1.0
References: <vzffoje5jelkdlhu7ybgybfsrocf4y7d3lbi25gth5mdovt4k3@epqxf3h7s623>
 <CANNYZj_Y7hX-t3K+pY7ReM3KvohDXBGw_=9XnyVScJXJ1Htv+w@mail.gmail.com>
 <l5ogadq4dfkqvvtxvz525rlnaeads4b4tt7vrzdbtaxepmlcop@yqcfrokogupm>
 <CANNYZj_6VETBkaGVH0diMJvXDAO8oe_Bs=gbGApTUHdMUeU8Lg@mail.gmail.com>
 <yfirk6gjymxlwvqdmpvkq6o2ihxwxrw3hthpfi7umqdprb4ywt@2p2ff43veugp>
 <CANNYZj8qgZDqbpA6v9DETZUDX8K9ZbPboxoar-BF8NSuDkjh3w@mail.gmail.com>
 <usvy6eeaehhimagavbpvexhuiokg4hyykmkm6yanvk2fwffhbn@zlie7tx5nanz>
 <CANNYZj8=PBYnfKtp8a07nDsnpyzB3d8ntEnhqfZ++mGtLbNk5g@mail.gmail.com>
 <dqw4qqiofgtorzaczgr6sftiiuzrr5tuid46rmdidna46bntac@l5eawrc3wdrl>
 <CANNYZj_n2S5Nmv1FujpkVVA-j3K87HRBKSpFPQE8skChAEqcNQ@mail.gmail.com> <mf3hwd4yin2d3272vvbyzflpc4p6j7jjvb4v5mdvyxfjb54pxb@f54hw7dadcnc>
In-Reply-To: <mf3hwd4yin2d3272vvbyzflpc4p6j7jjvb4v5mdvyxfjb54pxb@f54hw7dadcnc>
From: Alexander Kanavin <alex.kanavin@gmail.com>
Date: Wed, 16 Dec 2026 18:03:23 +0100
X-Gm-Features: Aa3M54oBUKO2sHRadlJwtfc0YJOPWWDa9tZEyZB9oWXQKJmxHNOZ7WjwSttzqbg
Message-ID: <CANNYZj_w93ay8LS_P+P2mse0coMVNbXkQang6ovJ940i=Lx4aQ@mail.gmail.com>
Subject: Re: [yocto] [OE-core] [PATCH v5 2/4] classes/cargo-update-recipe-crates:
 support v1 Cargo.lock format
To: Marco Felsch <m.felsch@pengutronix.de>
Cc: peter.kjellerstedt@axis.com, paul@pbarker.dev, 
	antoine.lubineau@tld-robotics.com, yocto@pengutronix.de, 
	openembedded-core@lists.openembedded.org
Content-Type: multipart/alternative; boundary="0000000000005d069e0662c341be"
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 16 Dec 2026 17:03:38 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253109

--0000000000005d069e0662c341be
Content-Type: text/plain; charset="UTF-8"

On Wed, 16 Dec 2026 at 16:13, Marco Felsch <m.felsch@pengutronix.de> wrote:

> I wanted to do the OE-Core upstream changes for
> cargo-update-recipe-crates first and later on provide the required
> changes for the rsinit recipe. The other way around doesn't make any
> sense.
>
> The mechanism could have been used by others too, e.g. to provide a size
> optimized binary for storage-constrained devices. So its absolut no
> Pengutronix specific use-case.
>
> However, the new approach decouples the build-std feature from
> cargo-update-recipe-crates.bbclass and therefore I no longer depend on
> OE-core.
>

I didn't mean the order of doing the work. I meant the order in which you
explain the work to maintainers and reviewers, e.g. me or Paul.

In this situation it's really best to start with the core use case:
optimizing the footprint of an early initramfs executable, implemented in
Rust. You present the project which is being optimized, you show the
options used to optimized it, and you present the numbers before and after
(disk, memory, execution speed). If needed, you propose making it a general
function (if it's in a bbclass or other common place, or a recipe that you
intend to add to oe-core). Then, once we fully understand (and support)
your goals and design, we can start looking at patches, and I assure you,
the patch review would have been far smoother and quicker then.

I'd still very much like to see those optimization options and numbers. Can
you show them?

Cheers,
Alex

--0000000000005d069e0662c341be
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div dir=3D"ltr"><div dir=3D"ltr">On Wed, 16 Dec 2026 at 1=
6:13, Marco Felsch &lt;<a href=3D"mailto:m.felsch@pengutronix.de" target=3D=
"_blank">m.felsch@pengutronix.de</a>&gt; wrote:</div><div class=3D"gmail_qu=
ote"><blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;bo=
rder-left:1px solid rgb(204,204,204);padding-left:1ex">
I wanted to do the OE-Core upstream changes for<br>
cargo-update-recipe-crates first and later on provide the required<br>
changes for the rsinit recipe. The other way around doesn&#39;t make any<br=
>
sense.<br>
<br>
The mechanism could have been used by others too, e.g. to provide a size<br=
>
optimized binary for storage-constrained devices. So its absolut no<br>
Pengutronix specific use-case. <br>
<br>
However, the new approach decouples the build-std feature from<br>
cargo-update-recipe-crates.bbclass and therefore I no longer depend on<br>
OE-core.<br></blockquote><br></div><div class=3D"gmail_quote">I didn&#39;t =
mean the order of doing the work. I meant the order in which you explain th=
e work to maintainers and reviewers, e.g. me or Paul.=C2=A0</div><div class=
=3D"gmail_quote"><br></div><div class=3D"gmail_quote">In this situation it&=
#39;s really best to start with the core use case: optimizing the footprint=
 of an early initramfs executable, implemented in Rust. You present the pro=
ject which is being optimized, you show the options used to optimized it, a=
nd you present the numbers before and after (disk, memory, execution speed)=
. If needed, you propose making it a general function (if it&#39;s in a bbc=
lass or other common place, or a recipe that you intend to add to oe-core).=
 Then, once we fully understand (and support) your goals and design, we can=
 start looking at patches, and I assure you, the patch review would have be=
en far smoother and quicker then.</div><div class=3D"gmail_quote"><br></div=
><div class=3D"gmail_quote">I&#39;d still very much like to see those optim=
ization options and numbers. Can you show them?</div><div class=3D"gmail_qu=
ote"><br></div><div class=3D"gmail_quote">Cheers,</div><div class=3D"gmail_=
quote">Alex</div></div>
</div>

--0000000000005d069e0662c341be--
