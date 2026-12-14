Received: from mail-oa1-f48.google.com (mail-oa1-f48.google.com [209.85.160.48])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.68403.1797222337491724780
 for <openembedded-core@lists.openembedded.org>;
 Sun, 13 Dec 2026 20:25:37 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=QsMr9sg9;
 spf=pass (domain: gmail.com, ip: 209.85.160.48, mailfrom: ankur.tyagi85@gmail.com)
Received: by mail-oa1-f48.google.com with SMTP id 586e51a60fabf-4a85c656c58so1473287fac.3
        for <openembedded-core@lists.openembedded.org>; Sun, 13 Dec 2026 20:25:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797222337; cv=none;
        d=google.com; s=arc-20260327;
        b=py/wHq0zQtcTHCGu0fcGnkeIoVm0jNLoKNl4CVxxKYwJ+mD9WKd0gENhvZ4yvAwTwW
         ETuPbgWA+9e3HRsRzfkN1FzEn1u5wDJI/jNsFwSd7x6PP59+5BT4JepO3xSlLW23LKGJ
         EcfmmmaUrRkeSZaG/bxRQmKt6N1Di3woTrUWIrF/GVsIg1BMo4WzZfbpwbqaOiQ7rLjJ
         WNStGqcaMYOJTueTj57D9PLuoG08OknfHHYi73E6nRde4QxB5N+FP7Btzw+4b+EqxlZT
         hd+lXSoUnhUqRxNjV68wY+ThhBzYMK6dld0Rc9L3uA5T6sI6Nr1/6ENpQYi4EHW40gth
         bvrg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=zUqUJBvoc9m57Dhvz8XSoHrvBUAIbX9NaGjdaCiIjXw=;
        fh=tAifJ+ZD9pKgrEmflar95Wh+zetnGQE8wEIJ1vQv51w=;
        b=cKrZjsYKkDOdGOu8Tgpiwgd36kIZpse7JDFfHAO2+vsm0HiqZFoNN22bvkElgeIR2j
         e5hhWVOZy4vsSjfO++QK0BnlqbnRaeKGkqhfRqCKmLVmSnjkTEWZ5GMRRCzayVrSOOvL
         dPO1ZLfBp3WrXpH+abeN19Q8nZhPSwJj8eOQuzGa5hbVicrLmz6PNCAGuXxNFGkG5Q9M
         96JxW5aoiYndTFvOCT8RRqc4mbtG1CjZzzPJlruj3hhG/qptq9361YkHchX4FRjG+DLD
         lZy4P4rcMCmDHoo8c187VfXwD6WFVQKye2yG1arYfj3eBfn2V3tuUipQmdnEqEfrTRyX
         YbUg==;
        darn=lists.openembedded.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797222337; x=1797827137; darn=lists.openembedded.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zUqUJBvoc9m57Dhvz8XSoHrvBUAIbX9NaGjdaCiIjXw=;
        b=QsMr9sg9ZBXdp9CVpmGb6jfwRIDHsv37DOY/y1nwdw5h1UivEOw4N2fpHPD8qbHOgh
         aRAbhjyMu0IppvtEq69a4lPNio49GixHtIOlmu0bZ1+599ti/3Bw8Ly1M4thEcSRkFFs
         IDVnhb60SgtalIDktlfV0aD3zB87pqFD+mGoDZwP1oAbW9lkeaMPXExDBctiTb1D9ufj
         BkQ7qVfGmv1tJgbeEMlIMFTiYZEfwJQ1Ui+7BxKEU055xacfFmPDo/7JCKO52wcYRaO6
         yCZci7KFwe46eFbdQPUvMYedP1gY0NS4ubRnAGpmdG9tB9/eepUg+JWu89lvN43VmUkG
         jN5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797222337; x=1797827137;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=zUqUJBvoc9m57Dhvz8XSoHrvBUAIbX9NaGjdaCiIjXw=;
        b=xZlqLyS972oxHRk5kTbOJ1BjUbs2A9We9krdddnTouEPCjjYEs1D6ddwsVBbl2MKzb
         vjHVpEWa+2dWKyQTVnO35rYcYeHFKxulzDONUxjXFmx0tyIW//oeOQLX6Yq+d3nqhVj/
         G/hSngjoIdc7jCXqoebPBZY9MfPqoR3jTvUBc5ksZ0ZMcvnMy+XCd6601MCA6yqIESMi
         GVmLV1y9BVZpw5A4ppqVMassJe4eXE7Hlec5vW6/G64/tTu15gHO64IjQlMDy10xVSvQ
         jGK6CvhyaIUrIXkbohtt758P5HCAr08QDYgrG9o79J852o7o0y4SQXjHTxsvEp2AsOsw
         rkaA==
X-Gm-Message-State: AB4q+uHi7lwvLWWq316urDLE3T1BcsOmsMRpsIYfIScn9OV8Zmlt1Nea
	9cUa/Dn0xXSTpCjn6tStAGJzZzhWehFm2uzpAhu0yH9n9IM5RzK0o1nn+RPHnFIe6IxTRDUX/xQ
	ED6Dglga9WhRnG9pRDGKX7/tWvQta9Ys=
X-Gm-Gg: AZFdTZcnmC1koEWe2fGbuggL1fNBW2dWwdj/JIwg+CDcWf0SyNh0EDnquRs5dHUwuyr
	i2zfmb5IsnrKt6GwVFS8/3bU4sdXbJWZsmOX0HRwzBLgUS0kd2FBDH8QfjE4VZ78+osP6Jd2Aaj
	j2tPyXlUgi/NLohnMCy9PwQPmSQCL7lXzY34gGyA3O2+49d2ZRuHpYr/5g7NcLqN7QzDh/te4dt
	J8fdhOlJHNUETwvMKvzhOPygiARGZw7sjbpmsrByJNlQvsCniLZ37F7LFAN2850xwSTjSaDOwlJ
	e0PCoZ+2ksYHhNH5sW9NaNPSaIZNeQe/ceG2V7PgPAE+kR5O75LKks1B7Jn+lZP5kjnK6/1Hge5
	1fxdtTJwwh9zJUfYo2LSKGYiQf23XiS0iullAcKK9xWY2gS/OuNCl3c4wVdouLVtIqn01/ZBl3r
	N3EXTHsiElMvr0JzZesUV8svIWwshfeiQ10JIGPQEb9+g=
X-Received: by 2002:a05:6871:3414:b0:4a7:4ba7:21df with SMTP id
 586e51a60fabf-4fe248c0368mr5812055fac.5.1797222336728; Sun, 13 Dec 2026
 20:25:36 -0800 (PST)
MIME-Version: 1.0
References: <20261212121135.416772-1-ankur.tyagi85@gmail.com>
 <20261212121135.416772-6-ankur.tyagi85@gmail.com> <20261214033033.1351070-1-ericyunlinchiang@gmail.com>
In-Reply-To: <20261214033033.1351070-1-ericyunlinchiang@gmail.com>
From: Ankur Tyagi <ankur.tyagi85@gmail.com>
Date: Mon, 14 Dec 2026 17:25:25 +1300
X-Gm-Features: Aa3M54qGlYIQuGgLoGC0nptB_ekn2x0GtmbFYBk4eu6XPuTqbEE8cNFTql35bOA
Message-ID: <CADySD0Ecpm52+jGOvtM5bz1jafiMcuFXr5nGAOyDaOTQF4oq7Q@mail.gmail.com>
Subject: Re: [OE-core][PATCH 6/6] drobear: upgrade 2026.94 -> 2026.95
To: Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>
Cc: openembedded-core@lists.openembedded.org
Content-Type: multipart/alternative; boundary="000000000000f691f50662906e60"
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 14 Dec 2026 04:25:43 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252735

--000000000000f691f50662906e60
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Thanks Eric, I will submit v2

On Mon, Dec 14, 2026 at 4:31=E2=80=AFPM Eric Yun Lin Chiang <
ericyunlinchiang@gmail.com> wrote:

> Hi Ankur,
>
> FYI, 2026.95 includes the upstream fix for CVE-2026-146431. From the
> 2026.95 entry in Dropbear's CHANGES [1]:
>
>   "Security: Fix network-visible timing variation in ecdsa signing that
>   could expose private keys."
>   [...]
>   "Tracked as CVE-2026-146431"
>
> It might be worth naming the CVE in the commit message (and fixing the
> "drobear" typo in the subject), which would also help if the fix is
> considered for the stable branches.
>
> [1] https://matt.ucc.asn.au/dropbear/CHANGES
>
> Thanks,
> Eric Chiang
>

--000000000000f691f50662906e60
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div dir=3D"ltr"><div class=3D"gmail_default" style=3D"fon=
t-family:verdana,sans-serif">Thanks Eric, I will submit v2</div></div><br><=
div class=3D"gmail_quote gmail_quote_container"><div dir=3D"ltr" class=3D"g=
mail_attr">On Mon, Dec 14, 2026 at 4:31=E2=80=AFPM Eric Yun Lin Chiang &lt;=
<a href=3D"mailto:ericyunlinchiang@gmail.com">ericyunlinchiang@gmail.com</a=
>&gt; wrote:<br></div><blockquote class=3D"gmail_quote" style=3D"margin:0px=
 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);padding-left:1ex">Hi =
Ankur,<br>
<br>
FYI, 2026.95 includes the upstream fix for CVE-2026-146431. From the<br>
2026.95 entry in Dropbear&#39;s CHANGES [1]:<br>
<br>
=C2=A0 &quot;Security: Fix network-visible timing variation in ecdsa signin=
g that<br>
=C2=A0 could expose private keys.&quot;<br>
=C2=A0 [...]<br>
=C2=A0 &quot;Tracked as CVE-2026-146431&quot;<br>
<br>
It might be worth naming the CVE in the commit message (and fixing the<br>
&quot;drobear&quot; typo in the subject), which would also help if the fix =
is<br>
considered for the stable branches.<br>
<br>
[1] <a href=3D"https://matt.ucc.asn.au/dropbear/CHANGES" rel=3D"noreferrer"=
 target=3D"_blank">https://matt.ucc.asn.au/dropbear/CHANGES</a><br>
<br>
Thanks,<br>
Eric Chiang<br>
</blockquote></div></div>

--000000000000f691f50662906e60--
