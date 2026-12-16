Received: from mail-qv1-f51.google.com (mail-qv1-f51.google.com [209.85.219.51])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.5974.1797407793801790870
 for <openembedded-core@lists.openembedded.org>;
 Tue, 15 Dec 2026 23:56:33 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=CyRK5M7V;
 spf=pass (domain: gmail.com, ip: 209.85.219.51, mailfrom: alex.kanavin@gmail.com)
Received: by mail-qv1-f51.google.com with SMTP id 6a1803df08f44-923e1902276so12709986d6.1
        for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 23:56:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797407793; cv=none;
        d=google.com; s=arc-20260327;
        b=VF7x4i8GrCUFhbeUGtTGPvy6iTgIxA/TlsTvpTsQ0djfbcplLQjMLIA2JaD1m0fM0l
         TyjcvJpEZdTmyLo38PJN6MCNQ2pg7Ta8emNKo76YDDbQHzVA6KZ5OxmopZYAEfy5KH0O
         +s2n7OFwTPwYap/9nSwpMgsQKVgViiXrC1AFdcbKuhmSPCBVvYhjqREKQTdchQC4sYca
         FR4b6URiogJgwDmmpS7vOtI6V7r39d4Aoa1rQBSD9KxrCKiJap5U1l2lzHHi50K22K9Y
         iFix23pKBsMt7MN0hGwU3UksswHDGqQQiYBWHbn9ySiskzBQbkMofMtF5TLo8g9uYfi4
         s7ww==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=jR26DAWjHjLJn3JSBNShaySN8HYgt+zZK5rjxDA+uHE=;
        fh=Cqale7vu/TdtlGG7LQ8LdWlkF0HVOB12/KPkht6xhJo=;
        b=GHMmwUze05FpWmAJnvRmLOXSStpjLxtZhImxftkb3BCLFmYzugaP/GeMkhDs5c5S3j
         FIzlHk2krgZDjULfNsl9N1qNBgJFYNfpjY/+pyWrx9auZeya1k9axnXILAFrLj9ZKn5C
         cEz1v8aB+T4Mm9XFleQerBzsdXMZvdG+qxb3n8B1a2avlERMTuhkGjGp58fGwZZXA6P0
         F+L2N6c85duXPGK7wUXYX2U7o+ChbzqaucVHMIrMfZ1+4gnm0dnh29aSORyNnZuok8hj
         yjQbbJKtDfnbv4anubB2WipR+5Au4v1IIlzGKQ76c2Acu1IrvPuSOCQMGAJRMMcqJbf0
         ruBg==;
        darn=lists.openembedded.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797407793; x=1798012593; darn=lists.openembedded.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jR26DAWjHjLJn3JSBNShaySN8HYgt+zZK5rjxDA+uHE=;
        b=CyRK5M7V9BOtZoHUj8+A/HQOKqYtnhCXp0GySnFhnQpBf2C0Jl9TCF7MRRwwYf6NUE
         KRpFgmnj0qm7e4NGEdp382+WwRxyU6Y+4Mjo8nIba5/lf52v+4EqnQ8H4SRkIBCbmF/U
         OJWbAudkzwipUYA15e6sWOiWYH0NTpIL2VM7RzmPpv/Asd8gqo66LMf9DKO8RnnAH3DC
         4WwpbBue8UsjXf3H1xNrKTnjOTQpWcwkS3OCq3x0uhS2H8cMqS3HPgMR+6cNcFeCym0v
         83A8QZ7MxJPz7FCescGVYMhq48ynvwzN6f34+DW5K8FVltZkgfFQM9LvBGEmAoWugNVm
         dcrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797407793; x=1798012593;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=jR26DAWjHjLJn3JSBNShaySN8HYgt+zZK5rjxDA+uHE=;
        b=tox6FOJFEZ9Dn0FmH88a6W9aa90gmV1URrukSOTSiV10ZLT4ZslnKUUpzcvls8Yhcx
         JD/tk2AMYlgdi+ZSPICKKvGCInHUetH+gBNjkV3vXt/Y3JXtt2FzIj4djN8HAemGQvQz
         e+v9HaN6YyE5RTEFPwXNviCg1l+eeJ5abTZkJMczpsZ5N4f8EFjh4ctupo3lHjK9lvxx
         qZg8tqiggU7ojcpjbdeOE5RWU52x/DooZP3FylSQUvBZyG+q7jyD0VzmN/upOYYewvBD
         KCKzgosBqMDAXeuEb1yOaqgaTxjPbmgitK+E5gSfOaiAWbdrzbOjqnMmoT6E/xAHP6ZB
         Pekg==
X-Forwarded-Encrypted: i=1; AL+hErFVOjasimrj66+JHYHTwhpHfe6of87nkAFpY/DFunX4BOK+8VK9/TDSSqmlzP2ORvmXsDGAviEynOhCZq2BiUvJFA==@lists.openembedded.org
X-Gm-Message-State: AB4q+uFfEvu/cl8wOCLqt+ezxJQiT0uYEEK8ywdmpem6GnK/ZnBlkd20
	/kphDOgnSU3V2lZwhPxv01xE20mAthoIrnHroDVOy/4K2tjSf68UtITMHHSiQDwYtDTaD6Ikuqx
	GGpAo/rZLzwa8qLZOq0cy5YiLFacXDcg=
X-Gm-Gg: AZFdTZeicDATLbzqAdNrI4VHT4+Q/c+d8cmGVW50N7+aIaE5xlw+PQHQ0TbuSl8Bky5
	SDyfPUhe7SSCtgNVDlzsKdD/fubh150D6HnNa4s1vCAiflKiOY+SZ3G7SZV5+IsdEJ61Lke2kxo
	aJhXAoeyf3lFaMcpMV/IZ7DvSvctuzDSuz6sIEi8ZeuYS/ugONqV9iJRc7ZtYnzgxLLUJhdL2ka
	6KZGJ92x00a6+A9tQWXntxFQqMMvG0Q2NPyV2k2PdO5D4A60F+FbT0eYhaRe32MK1l+D5MFd2hW
	xsCu2N9CrEXYQ9vbxAhfbQ9TRCsKKyH0JcpCeGfsw2Xwi/jL6yzkQvy4ZvjCFgiRIfhxMKeuZPo
	6CI9rtTw6HCOrtpbwR530LmROSvri/SYayMyIrRb9hAFI0c3VfqcA5hdfAa/8lz5nXJB5nBeSVk
	4zjKV/TD8Ir2YiYbmU
X-Received: by 2002:a05:6214:21e5:b0:924:3318:107f with SMTP id
 6a1803df08f44-924358b232emr36952736d6.24.1797407792756; Tue, 15 Dec 2026
 23:56:32 -0800 (PST)
MIME-Version: 1.0
References: <mttnh5heo7umbsbryljyyojom6r5ckpeeudzgeozrzf26mjw6l@ytviq4wovxpg>
 <CANNYZj9=pAeEqnOf6PatezPo9qrJx0iiN8hjyUeWCL_hkNFNPQ@mail.gmail.com>
 <vzffoje5jelkdlhu7ybgybfsrocf4y7d3lbi25gth5mdovt4k3@epqxf3h7s623>
 <CANNYZj_Y7hX-t3K+pY7ReM3KvohDXBGw_=9XnyVScJXJ1Htv+w@mail.gmail.com>
 <l5ogadq4dfkqvvtxvz525rlnaeads4b4tt7vrzdbtaxepmlcop@yqcfrokogupm>
 <CANNYZj_6VETBkaGVH0diMJvXDAO8oe_Bs=gbGApTUHdMUeU8Lg@mail.gmail.com>
 <yfirk6gjymxlwvqdmpvkq6o2ihxwxrw3hthpfi7umqdprb4ywt@2p2ff43veugp>
 <CANNYZj8qgZDqbpA6v9DETZUDX8K9ZbPboxoar-BF8NSuDkjh3w@mail.gmail.com>
 <usvy6eeaehhimagavbpvexhuiokg4hyykmkm6yanvk2fwffhbn@zlie7tx5nanz>
 <CANNYZj8=PBYnfKtp8a07nDsnpyzB3d8ntEnhqfZ++mGtLbNk5g@mail.gmail.com> <dqw4qqiofgtorzaczgr6sftiiuzrr5tuid46rmdidna46bntac@l5eawrc3wdrl>
In-Reply-To: <dqw4qqiofgtorzaczgr6sftiiuzrr5tuid46rmdidna46bntac@l5eawrc3wdrl>
From: Alexander Kanavin <alex.kanavin@gmail.com>
Date: Wed, 16 Dec 2026 08:56:21 +0100
X-Gm-Features: Aa3M54pLrllcuMMzXHdJRJ6BFbgVL8cXNO7dDAwThDOm6n29RhF77sCgqaDYR_o
Message-ID: <CANNYZj_n2S5Nmv1FujpkVVA-j3K87HRBKSpFPQE8skChAEqcNQ@mail.gmail.com>
Subject: Re: [yocto] [OE-core] [PATCH v5 2/4] classes/cargo-update-recipe-crates:
 support v1 Cargo.lock format
To: Marco Felsch <m.felsch@pengutronix.de>
Cc: peter.kjellerstedt@axis.com, paul@pbarker.dev, 
	antoine.lubineau@tld-robotics.com, yocto@pengutronix.de, 
	openembedded-core@lists.openembedded.org
Content-Type: multipart/alternative; boundary="00000000000000fc4c0662bb9d55"
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 16 Dec 2026 07:56:40 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253065

--00000000000000fc4c0662bb9d55
Content-Type: text/plain; charset="UTF-8"

On Wed, 16 Dec 2026 at 00:14, Marco Felsch <m.felsch@pengutronix.de> wrote:

>
> > If they do then we can reconsider. In normal, intended usage of the
> > update-crates class and task (building a supported, maintained rust
> > application) v1 lockfiles should never happen.
>
> So you root for: "OK, now we're aware of this corner-case bug. Yes this
> patch fixes it but we don't need it till $someone else stumbles across
> the same issue again"
>

Look, if someone needs handling of v1 lockfiles, then either they're doing
something dubious at best, or something entirely wrong. Then we should
figure out a better way to do what they're doing, instead of supporting a
less than ideal way of doing things.

It's also very likely that no one will actually need or use v1 support at
all, in which case it's dead code that is never exercised. Oe-core has a
policy: anything in it should be broadly used and broadly useful as a
foundational piece of embedded stack, and we're constantly trying to clean
things up in it to avoid boundless growth. Oe-core maintainers are very
few, stretched very thin (or absent altogether for a lot of code and
recipes). This clean-up is hard, because it's hard to tell if someone's
build will break, and they'll come complaining. So where I can prevent
adding code that is not going to be used, I will.

However, I will drop it in the next version, which introduces the
> cargo-build-std.bbclass since this is and always was my main focus with
> this patchset.
>

I feel that you need to reverse the order of doing things. Start with
describing what you are using this build-std for. What does it achieve? Why
is it unstable upstream? Will the community benefit from it? Do you have
prototype code for it that we can look at? You've been very cagey about the
ultimate use case, as if it's some kind of pengutronix special secret
sauce, and I don't particularly like that.

After this description/proposal, present the core code that will fulfil the
use case. And only then present the supporting pieces. So far the order has
been the opposite, and that creates unneeded review friction.

Alex

--00000000000000fc4c0662bb9d55
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div dir=3D"ltr">On Wed, 16 Dec 2026 at 00:14, Marco Felsc=
h &lt;<a href=3D"mailto:m.felsch@pengutronix.de">m.felsch@pengutronix.de</a=
>&gt; wrote:</div><div class=3D"gmail_quote gmail_quote_container"><blockqu=
ote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px=
 solid rgb(204,204,204);padding-left:1ex"><br>
&gt; If they do then we can reconsider. In normal, intended usage of the<br=
>
&gt; update-crates class and task (building a supported, maintained rust<br=
>
&gt; application) v1 lockfiles should never happen.<br>
<br>
So you root for: &quot;OK, now we&#39;re aware of this corner-case bug. Yes=
 this<br>
patch fixes it but we don&#39;t need it till $someone else stumbles across<=
br>
the same issue again&quot;<br></blockquote><div><br></div><div>Look, if som=
eone needs handling of v1 lockfiles, then either they&#39;re doing somethin=
g dubious at best, or something entirely wrong. Then we should figure out a=
 better way to do what they&#39;re doing, instead of supporting a less than=
 ideal way of doing things.</div><div><br></div><div>It&#39;s also very lik=
ely that no one will actually need or use v1 support at all, in which case =
it&#39;s dead code that is never exercised. Oe-core has a policy: anything =
in it should be broadly used and broadly useful as a foundational piece of =
embedded stack, and we&#39;re constantly trying to clean things up in it to=
 avoid boundless growth. Oe-core maintainers are very few, stretched very t=
hin (or absent altogether for a lot of code and recipes). This clean-up is =
hard, because it&#39;s hard to tell if someone&#39;s build will break, and =
they&#39;ll come complaining. So where I can prevent adding code that is no=
t going to be used, I will.</div><div><br></div><blockquote class=3D"gmail_=
quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,=
204);padding-left:1ex">However, I will drop it in the next version, which i=
ntroduces the<br>
cargo-build-std.bbclass since this is and always was my main focus with<br>
this patchset.<br></blockquote><br></div><div class=3D"gmail_quote gmail_qu=
ote_container">I feel that you need to reverse the order of doing things. S=
tart with describing what you are using this build-std for. What does it ac=
hieve? Why is it unstable upstream? Will the community benefit from it? Do =
you have prototype code for it that we can look at? You&#39;ve been very ca=
gey about the ultimate use case, as if it&#39;s some kind of pengutronix sp=
ecial secret sauce, and I don&#39;t particularly like that.</div><div class=
=3D"gmail_quote gmail_quote_container"><br></div><div class=3D"gmail_quote =
gmail_quote_container">After this description/proposal, present the core co=
de that will fulfil the use case. And only then present the supporting piec=
es. So far the order has been the opposite, and that creates unneeded revie=
w friction.</div><div class=3D"gmail_quote gmail_quote_container"><br></div=
><div class=3D"gmail_quote gmail_quote_container">Alex</div></div>

--00000000000000fc4c0662bb9d55--
