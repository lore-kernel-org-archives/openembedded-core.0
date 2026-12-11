Received: from mail-qv1-f42.google.com (mail-qv1-f42.google.com [209.85.219.42])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.12112.1796996590980921852
 for <openembedded-core@lists.openembedded.org>;
 Fri, 11 Dec 2026 05:43:11 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=BXmlMb69;
 spf=pass (domain: gmail.com, ip: 209.85.219.42, mailfrom: alex.kanavin@gmail.com)
Received: by mail-qv1-f42.google.com with SMTP id 6a1803df08f44-923e49b8d97so3301566d6.3
        for <openembedded-core@lists.openembedded.org>; Fri, 11 Dec 2026 05:43:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796996590; cv=none;
        d=google.com; s=arc-20260327;
        b=cd3zMsZNTP4Yb2C5J5/TMs9dhcWcfjE5wZAQhJXuhE2fgFR8U0OI0hXVwozVYCBsec
         /rgmRc/lyftZdSiyq63DnfKiLplRXMfXCWtEKlDQbfdUELNJolm4dQvQ9wsqH4ZWgYIT
         FXVbnmV3FRlWRvXzU6EtyOxXJB+5GrLorNhN74icYmH631cKurwmCSoJhSkahU1YvnCW
         r1ktYR1GUAWJsbQnpbhx0EbXZ1eK/yWcxZ1B+5Rqtq9i2o7DOXXb1zvuxiGGIBRUydtz
         JNOItQIOxqCXLIR4gQJ5HGN7j8jA3QV5+XRY3WNI3IvG/O/NcWOSCwXo78tbjc1MOjxb
         nV1g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=oVQBhBed1SShEhmqLniBUPdKgO/K3AY93OIbwR7Pc9k=;
        fh=AQ+7cDFHX38zB5KnD6+P/JA2FHw2xOo1FU1OY8yDmIU=;
        b=YVTwiLdDj69wJrkL9UWDUcFtxdXfvo9WQMaQ3ExjZL/XJ7gIvoSfkPuXtmi3bwao1c
         ujftHk9wRL3oEukAAFt46yuGeePeKsZvzLSC6jXRE+0g34E55tzS06yuyE6SsXldKzg5
         XLqORd7fMM35Hj1mLM4LEGWN1A+faSOHWDbvg4NZQVbtk+NIXu/CFLQBqRP16fX/vrxv
         s3GiGTot9jwBQLjw9yFpTxJQHxPD2+q7DAb5UrEG313GzVT3esXZaSQl1vzvZhw89PIL
         VAiyXCAJhU+fKRni+okwkKh1AyUXxsxo99g7czuuhtTitDVtg7n4eil7a99CFDpNX5tt
         wG1w==;
        darn=lists.openembedded.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796996590; x=1797601390; darn=lists.openembedded.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oVQBhBed1SShEhmqLniBUPdKgO/K3AY93OIbwR7Pc9k=;
        b=BXmlMb69mZN+mk6lurxKrlrTJKIk/n4RHsh15NNCGFNW2vhun5ufXbJQND9bEKhySA
         G1ELF4MetpjAySYK+jWnVTLmKZfro+tTOzC++5D6eP4BlsUePlEwURm21a+PmjPryY7Y
         mSl6eZiPlRqNPqc5oxb7el/67UYTuz7rutMWgj6lkS12VZi3GGrcchUniFIogj0g6Q8Y
         I4FU2JqhoCnIbsI8lCZgvHV95gbXRgn1mZvE9WFESh73F2L6rX+iCVS/A5ka53az8sg6
         i8XCxwM1oAVBQ2I0xnVwpW9RPic3jQNOO8kGjMIA3Yt8tA85VQefloQe2BRWwKwvvAfz
         A4UA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796996590; x=1797601390;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=oVQBhBed1SShEhmqLniBUPdKgO/K3AY93OIbwR7Pc9k=;
        b=uDy/DqeXiYq4Txm9lFMBeRK/NxT/plQJ0t4hO4aZ4vjNPAJpIsIAIb/2Uy1xE2ZVaw
         EPdLYqyQu3yeHaR+GtC9t70+VmiosB4f5HPdC2SpkGL3cI4aWLhfW4RpW/e5YcWJJKQE
         722FdV4mZUZ4wEks8B0gQ805IR5dIXUXWjHQKga1qU7ZHzDwhckOhZbjHjetunCyS541
         kYiasR0h2HL91Y1Rwb9xqTirMZnxtTcn0k0ZoCc4q+PV6PHp7kbaUJQ9HKMmdqDIjJYx
         XuehozzQ4ongl0f/SZQscZAyqHmXOBIJaXnZhfF+5CmUikPo3XElr1T11SZVjQ2ypa+2
         7h5A==
X-Gm-Message-State: AB4q+uHZFtAnrKUL3r4fmGT94rN3zwetIC8ljn1UBvIucc0aNnBnikJV
	15CGZcGuZeRzmcOqVaX/fONmptenaYoD+gErPzG1lG+kAvLjxwL/pPn2EOB/NuHBGgyCaYselh0
	urt8RXLslW2csLQhUBB49nhz7JY/DfCo=
X-Gm-Gg: AZFdTZcQHv3oBQ7HNtkTYwiHsdD5RQDebZsw/VlkAKQhvFBNAipg1F71HVca7sivD+u
	d5cjgXduCv2AhzSt+3tnC1x9B2AkKtZmvfA0plIeyfB23eeNHE+VIYnsYh2m/qu0pIlaoGvZVpI
	zAOOA8vMWEztRJpH52LeW7/bvmObqTju4qe/kekh/g3yX+Y5Fsc/xxxmWP92rsfR0UWp4hJe06Q
	7xt+FQToNmS5IbV6iYKDRAxqKQbraKy+chZ9j0ByI8OMgXtFJnpigkwPBacXYc29nmtWDd+OGHf
	yjsFUafF0mTVTaNFRjYLxZCd7Ew7ebdRBxkgiHQ2/VkTxrHAoSvvHE0tzNf2QsdwuKTxRCCeTe3
	YFczSvSxwRRBBp/aLy0ZdXi2zCHkCZuyYamoZbe7TcvZs/lwiV+aFIH35rnN/16MXHjqBJt4=
X-Received: by 2002:a05:6214:262c:b0:921:8501:760e with SMTP id
 6a1803df08f44-923e57182abmr34178236d6.42.1796996588948; Fri, 11 Dec 2026
 05:43:08 -0800 (PST)
MIME-Version: 1.0
References: <20261201-mfe-multi-cargo-lock-files-v5-0-6c4eae24ec27@pengutronix.de>
 <20261201-mfe-multi-cargo-lock-files-v5-2-6c4eae24ec27@pengutronix.de>
 <CANNYZj8v_+2kD44JgULOCWX9yHcyME+=qMRxFV=RZMO=ct_OfQ@mail.gmail.com> <mttnh5heo7umbsbryljyyojom6r5ckpeeudzgeozrzf26mjw6l@ytviq4wovxpg>
In-Reply-To: <mttnh5heo7umbsbryljyyojom6r5ckpeeudzgeozrzf26mjw6l@ytviq4wovxpg>
From: Alexander Kanavin <alex.kanavin@gmail.com>
Date: Fri, 11 Dec 2026 14:42:56 +0100
X-Gm-Features: Aa3M54pcsGQQi4oDYsmnhQCSVs95el-1U5DTbbWUYumvdyOOawJF5w_WA8GQiys
Message-ID: <CANNYZj9=pAeEqnOf6PatezPo9qrJx0iiN8hjyUeWCL_hkNFNPQ@mail.gmail.com>
Subject: Re: [OE-core] [PATCH v5 2/4] classes/cargo-update-recipe-crates:
 support v1 Cargo.lock format
To: Marco Felsch <m.felsch@pengutronix.de>
Cc: openembedded-core@lists.openembedded.org, peter.kjellerstedt@axis.com, 
	paul@pbarker.dev, antoine.lubineau@tld-robotics.com, yocto@pengutronix.de
Content-Type: multipart/alternative; boundary="00000000000058d2d106625bdfe8"
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 11 Dec 2026 13:43:14 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252626

--00000000000058d2d106625bdfe8
Content-Type: text/plain; charset="UTF-8"

On Fri, 11 Dec 2026 at 13:57, Marco Felsch <m.felsch@pengutronix.de> wrote:

> The cfg-if crate still uses the old syntax. The crate depends on
> rustc-std-workspace-core 1.0.1. With other crates already pulled this
> dependency, it becomes 'seen'. Once 'seen', the checksum has to match.
> With the old syntax of cfg-if it doesn't match, because the class can't
> determine the checksum.
>

I'm afraid I still don't understand the problem. What recipe are you
running the update_crates task on, where cfg-if's lockfile in an obsolete
format becomes a problem? Why is it  a problem for that task, if the task
operates on the lock file of that recipe, which is presumably in the
supported, recent format, and recursively lists everything needed?

Alex

--00000000000058d2d106625bdfe8
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div dir=3D"ltr"><div dir=3D"ltr"><div dir=3D"ltr">On Fri,=
 11 Dec 2026 at 13:57, Marco Felsch &lt;<a href=3D"mailto:m.felsch@pengutro=
nix.de" target=3D"_blank">m.felsch@pengutronix.de</a>&gt; wrote:</div><div =
class=3D"gmail_quote"><blockquote class=3D"gmail_quote" style=3D"margin:0px=
 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);padding-left:1ex">
The cfg-if crate still uses the old syntax. The crate depends on<br>
rustc-std-workspace-core 1.0.1. With other crates already pulled this<br>
dependency, it becomes &#39;seen&#39;. Once &#39;seen&#39;, the checksum ha=
s to match.<br>
With the old syntax of cfg-if it doesn&#39;t match, because the class can&#=
39;t<br>
determine the checksum.<br></blockquote><br></div><div class=3D"gmail_quote=
">I&#39;m afraid I still don&#39;t understand the problem. What recipe are =
you running the update_crates task on, where cfg-if&#39;s lockfile in an ob=
solete format becomes a problem? Why is it=C2=A0 a problem for that task, i=
f the task operates on the lock file of that recipe, which is presumably in=
 the supported, recent format, and recursively lists everything needed?</di=
v><div class=3D"gmail_quote"><br></div><div class=3D"gmail_quote">Alex</div=
></div>
</div>
</div>

--00000000000058d2d106625bdfe8--
