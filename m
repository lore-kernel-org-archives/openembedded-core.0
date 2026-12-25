Received: from mail-qv1-f47.google.com (mail-qv1-f47.google.com [209.85.219.47])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.31323.1798224763546436283
 for <openembedded-core@lists.openembedded.org>;
 Fri, 25 Dec 2026 10:52:43 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=kHdibddl;
 spf=pass (domain: gmail.com, ip: 209.85.219.47, mailfrom: alex.kanavin@gmail.com)
Received: by mail-qv1-f47.google.com with SMTP id 6a1803df08f44-9248f394562so38361296d6.1
        for <openembedded-core@lists.openembedded.org>; Fri, 25 Dec 2026 10:52:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798224763; cv=none;
        d=google.com; s=arc-20260327;
        b=tAZkA/Tyaa6a3Ll8tPxgIjfQJcEYmtZ7OCWDsQzXPEtvwlrrdcGqGt9gcUQbq6D+b1
         mm5zDPMEoesOagwGF4bWe11ZckZhX/nizhsMoVJHP5/eDtpCvDyKOS4uNg6Xp++drt5j
         O2D3tp99K1FqMxQSvnXpFFfUkG3sBDeDadT6j4QCBRs4/HOE8pEl/4jRgYELeM0pjmYZ
         i3j42igwbHp/kyuZOUKF7yukjXG/uCoz9nqDvP6f4vZg6WcQVqVBIohd/rJorzjYSOCd
         nRv1LI6dC3YdMoPkXWDmaqi8ZqHYHRFWheE9ZTb77m9fcBB2bBqKABXbf3oEBKPGmYXz
         6dYA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=4U6+i+2N/VK6zuS82BsPmxWLNGsno/tvFnpLYv8VwjU=;
        fh=wHnuG2awKsFF4esEFzQyV/dDpFGNffanUPimeYQxw80=;
        b=a5MPFSat6FRZdw/BSfdppWeIfzhJbsMSPjkmjROc2kEah70l2qeMdB4QVxX7PBHNPD
         XGkg7uvS8XFMvxTp8XwhOHBr8s8oi/Fz9dnGKXarsQyHKrHYMekptaA+BPqwFit/enA5
         Cjk5Px/nxO3aezt7Rexu8wGoj8tWm6i1OL1Wi73RFny9KZ+rFEpopJtjdbBLPl3oK1MU
         wNNQitdn1YzwRpTegibeEbCCb1j0f+1CvlvtP668pq39DnKf8oy91Qt3YwWvMFp4lx4q
         kWWa5PYkEZB6eQXjbPLIccN5F0RJGEZdibWL/eYCXxYRFcAndQ0P6cHs6EZqVbio3U+f
         8BPw==;
        darn=lists.openembedded.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798224763; x=1798829563; darn=lists.openembedded.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4U6+i+2N/VK6zuS82BsPmxWLNGsno/tvFnpLYv8VwjU=;
        b=kHdibddlKUHBgp5+Gk+OXi06viqTzhrqUbrTn96YiwVJXUDU9Ql7qQd78gm5+wfoMu
         qIvEs89zr2KTYumBTzIVlWpA5NCKVzKflKzAoidX13DlZLM5IK1PTpKwFPiWXwo3+RxZ
         Rm1qXjKoeCGDIlgcKvn06sRDJTNfcWVVEOMJU4OyON37QiZxVQwCxAQd6leVD50DVr4O
         UP5HBiy8nUAQeKy+sd30M0z6lbOE6UXRShWPXXumKRO6UVixkWg1gPElA2akfBo13+ik
         WgFeMewx971Coggpi+F8X3KmNjcKp/6bYjtAZQ2CsCyYtW5nk5RtIoBNtRnIZsC7yFMO
         EtuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798224763; x=1798829563;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=4U6+i+2N/VK6zuS82BsPmxWLNGsno/tvFnpLYv8VwjU=;
        b=y8Eg8bSMAajUkKQ/Rz/myNtIOZIq/9O2nnKzSmqpni3MAgqoYA8kVtpvOKW5PphWJZ
         EgsQFKWjff+XQpqcPUA21g4Phq/7+VBWw03sLSABd9u1iHKumrhbow77bG5dZBjOMeQD
         p1qCO/XsoPyf7u2VqtQ9hWB40764PzQgsRczfhsWe9yAG/KxRYEYCPrzzuuZgyyrp9FF
         /05pbd7sbaQuSONL4Mj2HfEC/wP8O5KD23RdPJgdm44Fg6E9XrzYyBA4VsjA8oXP0Hn4
         ei5367KDqSuUlRjXbAcwqGyjxYMiHJfTFX3HTe+LGbSegO8x/CplXlGbEcTp2nLn9cAl
         vJeQ==
X-Gm-Message-State: AB4q+uHmp+poUcfWYEWEBgY4H7I+YMVvFYvw4TS5rJrqZaibWKC7qMng
	tp4b9I7ubpirClyavERCLD4HGzU00bJFYOi07CqQC7sDWww2R+acBtHZK5J8Rn/zRx22dYXVfqH
	AZou4ynkJxr3w34QbIWbYdc+N706CdFY=
X-Gm-Gg: AZFdTZexJBSzsr15jxco51ezlwoKDvYkere/z7VHjs68ojQxw+kfN0ajqU18r9d41I1
	K1umYlYw7Lm7sa1bnMux1i9IR/j2rhw6hgCTAxjm5WkkfRq+Wvt+wG26V4ORefw9vBLOHL/8BLQ
	UiSfR2e955boBAVeSvq/OT6Xuk4YfAoikqxrufUpCG8y9u+GlmdTa6+ZnRz85dFgRWAbXacJzfb
	e0D50tRpe0tVgRJhKz1X1yQVEpffw8hqE5Rjfdu4wcn1d3Tfug3r7sM5ZkuW77uXJdyUBNlSciK
	AU7EwlUBTgPo8P9wizP8KysUy9qD288f/lw5T4ZrZeVB7Jr5HWDHL7kZ0qZtTckpPtJpywR9LSk
	OTaDfcB5k4Q8kydYH8oix/BGqOfnyhVhh8oqKjmletN4wZxX4m3ANedmKk6xVZkNhTrfOg4Drlv
	w0XPhsmTx7vr4JFtAa/ZIjTdJwkOg4j2qXn+rLpCCKOTbfPvqUZOQ=
X-Received: by 2002:a05:6214:20a6:b0:924:758a:c50e with SMTP id
 6a1803df08f44-9249fd53a90mr241362286d6.32.1798224762504; Fri, 25 Dec 2026
 10:52:42 -0800 (PST)
MIME-Version: 1.0
References: <20261221152005.1011666-1-guilherme.gs.santos@ctw.bmwgroup.com>
 <20261221152005.1011666-2-guilherme.gs.santos@ctw.bmwgroup.com>
 <CANNYZj9jvyf2-gt3q4VZzGkDk2_bZYNKQE985=_s48LfWOkeeg@mail.gmail.com> <CALikb_xkb89Jx-Y6BsuES0tVrVxaXhqu=y1gd-57aC_+F4dO_w@mail.gmail.com>
In-Reply-To: <CALikb_xkb89Jx-Y6BsuES0tVrVxaXhqu=y1gd-57aC_+F4dO_w@mail.gmail.com>
From: Alexander Kanavin <alex.kanavin@gmail.com>
Date: Fri, 25 Dec 2026 19:52:31 +0100
X-Gm-Features: Aa3M54oJlgGnZZNC9FPydN0-Ghft8_fokBekm802poAp30SW7O-Bp8S3sdXoXqU
Message-ID: <CANNYZj-J4RpHAPzHyfSYW4693hdyp9LHzzMvQGcr_7O9WgM6iw@mail.gmail.com>
Subject: Re: [OE-core] [PATCH 1/2] insane: report crates listed more than once
 in SRC_URI
To: Guilherme Santos <guifecha@gmail.com>
Cc: openembedded-core@lists.openembedded.org, 
	Alexandre Marques <alexandre.marques@ctw.bmwgroup.com>, 
	guilhermegssantos <guilherme.gs.santos@ctw.bmwgroup.com>, 
	Richard Purdie <richard.purdie@linuxfoundation.org>
Content-Type: multipart/alternative; boundary="0000000000003209a0066379d486"
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 25 Dec 2026 18:52:52 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253673

--0000000000003209a0066379d486
Content-Type: text/plain; charset="UTF-8"

On Thu, 24 Dec 2026 at 14:25, Guilherme Santos <guifecha@gmail.com> wrote:

>
> Do you have a different approach in mind? I am open to flagging only
> the case where the same crate and version comes from different
> registries (the check currently also flags exact duplicate URLs), or
> to handling it in the fetcher, if you think that is better.
>

Thanks! Before we settle on how to handle the situation, can you
investigate what cargo does in this situation? Is there a policy about
mixing two registries with overlapping sets of crates? Are they treated as
mirrors of each other, or namespaced to avoid clashes? What happens if one
registry does not have a crate, but the other one does, in that order, and
then in the opposite order? I'd like to understand what the 'correct'
behavior is, and that is de facto set by cargo.

Alex

--0000000000003209a0066379d486
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div dir=3D"ltr">On Thu, 24 Dec 2026 at 14:25, Guilherme S=
antos &lt;<a href=3D"mailto:guifecha@gmail.com">guifecha@gmail.com</a>&gt; =
wrote:</div><div class=3D"gmail_quote gmail_quote_container"><blockquote cl=
ass=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid=
 rgb(204,204,204);padding-left:1ex"><div dir=3D"ltr"><div dir=3D"ltr"><br>D=
o you have a different approach in mind? I am open to flagging only<br>the =
case where the same crate and version comes from different<br>registries (t=
he check currently also flags exact duplicate URLs), or<br>to handling it i=
n the fetcher, if you think that is better.<br></div></div></blockquote><br=
></div><div class=3D"gmail_quote gmail_quote_container">Thanks! Before we s=
ettle on how to handle the situation, can you investigate what cargo does i=
n this situation? Is there a policy about mixing two registries with overla=
pping sets of crates? Are they treated as mirrors of each other, or namespa=
ced to avoid clashes? What happens if one registry does not have a crate, b=
ut the other one does, in that order, and then in the opposite order? I&#39=
;d like to understand what the &#39;correct&#39; behavior is, and that is d=
e facto set by cargo.</div><div class=3D"gmail_quote gmail_quote_container"=
><br></div><div class=3D"gmail_quote gmail_quote_container">Alex</div></div=
>

--0000000000003209a0066379d486--
