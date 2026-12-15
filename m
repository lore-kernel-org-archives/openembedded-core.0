Received: from mail-qv1-f50.google.com (mail-qv1-f50.google.com [209.85.219.50])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.4710.1797366000553940068
 for <openembedded-core@lists.openembedded.org>;
 Tue, 15 Dec 2026 12:20:00 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=Q6nZ/UFi;
 spf=pass (domain: gmail.com, ip: 209.85.219.50, mailfrom: alex.kanavin@gmail.com)
Received: by mail-qv1-f50.google.com with SMTP id 6a1803df08f44-9217fbf97fbso10314846d6.2
        for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 12:20:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797366000; cv=none;
        d=google.com; s=arc-20260327;
        b=KDF5jxmKNSN+HS1UXz3sAsn12i5YXTYu0mPORn9SdKv/O6lCmYwBzwndq4XFpCo68V
         IlY8YpnljAooyG+F/gunT+F4ZUvb0vOSKOeiiJ3nvE4q/14hdWaz+Qldp2RYx51zolgN
         oXz5EngdExd7cJwdsvmcAPJLuY6aIuHwgCWL4Y0j8HH/R3u7mJF/BAPRWFhKMcfDF9b2
         ureSDX1cZWqUARLKZbbz0t1IAdo9MflRczquSBp6l2J5PuCzktlv1K874S2Oe80QCDFi
         NpxEcEgytlTA5rfbRIFu317c/OD0YLHXnarvgBsQsPt5x2lLzUBqnMHShp0kDP07zUYp
         AyjQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=ireO/IZmxZZKJnUNRMGhyGxeOuVgUXoQBkrQAPVvBp4=;
        fh=z/SCAR2/gBSi9u6haJaAnv8Tj0scfpqDZoXMmw5d3CE=;
        b=ed8ETzTWcxUxQXy2ygp1ooVMo1+oRwXTH31Nh9ukxB4d0KGE5xW71wUiA2n2q8ryxz
         TGlvR65W2TZcIVMHttV4nVQ3RTIx3CR2CETkAQpt2E2vzH/a4/5wAOAhPnvJ9te9Z8J3
         k5ag5k40P/k2u1L4T83+sBT5vECFA7Y1qrjvjSZyQBpFUMWJMjPDC+7b2UHrwZmG41tG
         iTF8A60f0CNZ8c6thXe9Lffgy75Fb1ucLOmq7dy6mqFwIfEE7rtFFO46QdVZ/KhfhoTl
         RtsmaA2gffnNNFHX1/FUgR8RazOMVgdE6psIZETQzcxPvQIIt6pNeSt7fw1KGb1nG/WC
         bPRQ==;
        darn=lists.openembedded.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797366000; x=1797970800; darn=lists.openembedded.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ireO/IZmxZZKJnUNRMGhyGxeOuVgUXoQBkrQAPVvBp4=;
        b=Q6nZ/UFiEYcTFlZaM5F7HnVKTwdhgldCIN/NuwAMMkY9hd2mF6A+traaL4QUH4Hkov
         7O2ywr9lCcFTLyxYkkfhMhT5AYXeOgoC7UsZl5cZXKlMKJ11ajUlmW7pHLEZRtRCl4RD
         gxHPx9wELgkdgydL4Kof6L8o4iAK0zgvDmCVO4D+J1Ymc3zJrRBJMf24m85pvP1MNwqJ
         /9Jr7j3+qRTV5U7NCa5aK7PzIrzNgST1e+p8mbldhlWQjwrIDihTeOPL4oY3jYcX5J2P
         ZmCdwDQdQjFg8iU/jeS+SIBeK4VMQw45AeYpeXYzUyTMcctfafI7enCWWxMwFGI+kFiH
         D8cA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797366000; x=1797970800;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ireO/IZmxZZKJnUNRMGhyGxeOuVgUXoQBkrQAPVvBp4=;
        b=jsS4TINeyC8sEerojGTaq7EJEyteAYQCc+JiDCXHC/XDtAG8IF3jedeFx1Gdnml+/h
         FqNl6fzpmSEQa+d2HyzLggqLRo307gGFC6kIuo6ahUiZM5Qh2jKG1vQVQej/b34b4/8T
         dyut5twGxHYOXT5LvFuTcoJoQnZxrs3AlepAND8VpPu3+YMQC3NTIGzP/bAzjyIuJ+rJ
         f1g9Cjbfe0+8UuRqxKJli/wwIbZCfhrvtRUVwfmLOkpIg92Cls+R94oY2as1QT11x+C8
         VT+YQzK8sxsdgbNJbDImorTldK8DQTcFIMEEN2Mxvy02SXd8KTEpdx5nID4aAQmi12T/
         ubVg==
X-Forwarded-Encrypted: i=1; AL+hErHL55aVg3PoY23BWCowawF2WJJ+yfvTZU5fS5u9NrHbBLA2aiKUD3eUTIvZvK3DdbWrNittsXvLyApXHrazwvx+ew==@lists.openembedded.org
X-Gm-Message-State: AB4q+uGocLC+3xWaY9cu45AFLCErz+1ai7ewKxJHs1ciKrZ44arl4g67
	n3qMINnvAdU5BFYSFycfzY52+PX+8eV7hVRmXQeHrPURGEkWAB9/2hVLFH7b4u6qJI9dlFJNULR
	vAHVxZi5RWwDl+Bp/TAvcmenPSYWJDbk=
X-Gm-Gg: AZFdTZeS7RmthcZoJ4MVWCzznXWhYDSBwXILyPKkkdfunMngNKsCQM9rbOJzQ7KzHa6
	MC9qEKkGi1b/OHMXVAF5tTOpWc0Gm8/UPlrssHqdBQUxQ23hbU7OedZf2RbzjtV8w8EpSswLz2E
	Is1OOwWiyQ8PL9vHttLxmFvQf0VWQ9JZlQAHCrub6ckgcyISJvyKcW6XpbzoUkkng5Sx8DcpgCi
	9QFnmQFgRrgnbFZb7El+KkDAOHyJphF8Cuf2RgpN/x9/yiaG6f1UmpvF8QjlZbjwyaFP7+m5e8J
	YgiMbHbnwpT0MWNib9GMIQsIAEFgQVPxf/voqvaZiAYWwf5TTWUNeOtgnyRjcPOm+j5hMMcX7g/
	Je3NCMpLLbXxEEA6pzQMYVICt923zzfmn2hgd29dYoW2t+XH8Vfotyogsk9CeEF3AJXcwitw=
X-Received: by 2002:ad4:5d62:0:b0:923:f05d:8dfa with SMTP id
 6a1803df08f44-9243599bd39mr6398786d6.54.1797365999660; Tue, 15 Dec 2026
 12:19:59 -0800 (PST)
MIME-Version: 1.0
References: <20261201-mfe-multi-cargo-lock-files-v5-0-6c4eae24ec27@pengutronix.de>
 <20261201-mfe-multi-cargo-lock-files-v5-2-6c4eae24ec27@pengutronix.de>
 <CANNYZj8v_+2kD44JgULOCWX9yHcyME+=qMRxFV=RZMO=ct_OfQ@mail.gmail.com>
 <mttnh5heo7umbsbryljyyojom6r5ckpeeudzgeozrzf26mjw6l@ytviq4wovxpg>
 <CANNYZj9=pAeEqnOf6PatezPo9qrJx0iiN8hjyUeWCL_hkNFNPQ@mail.gmail.com>
 <vzffoje5jelkdlhu7ybgybfsrocf4y7d3lbi25gth5mdovt4k3@epqxf3h7s623>
 <CANNYZj_Y7hX-t3K+pY7ReM3KvohDXBGw_=9XnyVScJXJ1Htv+w@mail.gmail.com>
 <l5ogadq4dfkqvvtxvz525rlnaeads4b4tt7vrzdbtaxepmlcop@yqcfrokogupm>
 <CANNYZj_6VETBkaGVH0diMJvXDAO8oe_Bs=gbGApTUHdMUeU8Lg@mail.gmail.com> <yfirk6gjymxlwvqdmpvkq6o2ihxwxrw3hthpfi7umqdprb4ywt@2p2ff43veugp>
In-Reply-To: <yfirk6gjymxlwvqdmpvkq6o2ihxwxrw3hthpfi7umqdprb4ywt@2p2ff43veugp>
From: Alexander Kanavin <alex.kanavin@gmail.com>
Date: Tue, 15 Dec 2026 21:19:47 +0100
X-Gm-Features: Aa3M54quOuPQogNDis8rmMb39SKgfZhKO4IQPKPM06kAAksMQro6oDYjdUjZs9U
Message-ID: <CANNYZj8qgZDqbpA6v9DETZUDX8K9ZbPboxoar-BF8NSuDkjh3w@mail.gmail.com>
Subject: Re: [yocto] [OE-core] [PATCH v5 2/4] classes/cargo-update-recipe-crates:
 support v1 Cargo.lock format
To: Marco Felsch <m.felsch@pengutronix.de>
Cc: antoine.lubineau@tld-robotics.com, yocto@pengutronix.de, paul@pbarker.dev, 
	peter.kjellerstedt@axis.com, openembedded-core@lists.openembedded.org
Content-Type: multipart/alternative; boundary="000000000000f0f4450662b1e103"
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 20:20:03 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252948

--000000000000f0f4450662b1e103
Content-Type: text/plain; charset="UTF-8"

On Tue, 15 Dec 2026 at 20:30, Marco Felsch <m.felsch@pengutronix.de> wrote:

> Can you please elaborate (small snippet for hello-rs) how this would fit
> my need to pull in:
>   1) the package sources and
>   2) the rust std sources
>
> IMHO the cfg-if issue can still be triggered.
>
> If your package pulls in the cfg-if package as depedency and no one
> pulls in in the rustc-std-workspace-core, you would never add it
> rustc-std-workspace-core to the cargo source list which gets pulled by
> bitbake to build the local cargo registry or did I miss something?
>

Before we discuss further, I forgot to mention another problem: if oe-core
updates the rust recipe to a newer version, then the list of standard
library crates generated by update_crates task from a previous version's
sysroot installation and written into SRC_URI in a recipe becomes
mismatched with it. And that will invite trouble and mysterious failures.
Basically Cargo.lock of the standard library will ask for one set of
versions, the recipe will provide a different set, and cargo will not be
able to find what is locked, and fail. Is this the case?

If it is, then the only idea I have right now, is to adjust the rust recipe
(via .bbappend) to put all the crates from the unpacked source into the
sysroot, and then have the recipe that needs to use -Z build-std to get
them from the sysroot and place them into ${WORKDIR} in a layout identical
to what the crate fetcher would do. Heavy and horrible but guarantees that
they will match. You can probably speed it up by using hard links.

Alex

Alex

--000000000000f0f4450662b1e103
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div dir=3D"ltr"><div dir=3D"ltr">On Tue, 15 Dec 2026 at 2=
0:30, Marco Felsch &lt;<a href=3D"mailto:m.felsch@pengutronix.de" target=3D=
"_blank">m.felsch@pengutronix.de</a>&gt; wrote:</div><div dir=3D"ltr"><div =
class=3D"gmail_quote"><blockquote class=3D"gmail_quote" style=3D"margin:0px=
 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);padding-left:1ex">
Can you please elaborate (small snippet for hello-rs) how this would fit<br=
>
my need to pull in:<br>
=C2=A0 1) the package sources and<br>
=C2=A0 2) the rust std sources<br>
<br>
IMHO the cfg-if issue can still be triggered.<br>
<br>
If your package pulls in the cfg-if package as depedency and no one<br>
pulls in in the rustc-std-workspace-core, you would never add it<br>
rustc-std-workspace-core to the cargo source list which gets pulled by<br>
bitbake to build the local cargo registry or did I miss something?<br></blo=
ckquote><br></div><div class=3D"gmail_quote">Before we discuss further, I f=
orgot to mention another problem: if oe-core updates the rust recipe to a n=
ewer version, then the list of standard library crates generated by update_=
crates task from a previous version&#39;s sysroot installation and written =
into SRC_URI in a recipe becomes mismatched with it. And that will invite t=
rouble and mysterious failures. Basically Cargo.lock of the standard librar=
y will ask for one set of versions, the recipe will provide a different set=
, and cargo will not be able to find what is locked, and fail. Is this the =
case?</div><div class=3D"gmail_quote"><br></div><div class=3D"gmail_quote">=
If it is, then the only idea I have right now, is to adjust the rust recipe=
 (via .bbappend) to put all the crates from the unpacked source into the sy=
sroot, and then have the recipe that needs to use -Z build-std to get them =
from the sysroot and place them into ${WORKDIR} in a layout identical to wh=
at the crate fetcher would do. Heavy and horrible but guarantees that they =
will match. You can probably speed it up by using hard links.</div><div cla=
ss=3D"gmail_quote"><br></div><div class=3D"gmail_quote">Alex</div><div clas=
s=3D"gmail_quote"><br></div><div class=3D"gmail_quote">Alex</div></div>
</div>
</div>

--000000000000f0f4450662b1e103--
