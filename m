Received: from mail-qv1-f49.google.com (mail-qv1-f49.google.com [209.85.219.49])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.13913.1797680804546374633
 for <openembedded-core@lists.openembedded.org>;
 Sat, 19 Dec 2026 03:46:44 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=CTkDusCx;
 spf=pass (domain: gmail.com, ip: 209.85.219.49, mailfrom: alex.kanavin@gmail.com)
Received: by mail-qv1-f49.google.com with SMTP id 6a1803df08f44-923f5ac8741so28082426d6.0
        for <openembedded-core@lists.openembedded.org>; Sat, 19 Dec 2026 03:46:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797680803; cv=none;
        d=google.com; s=arc-20260327;
        b=X8McD/whwOKFoeahM2LPUiP1wKH4lFQH8BJq8S6OBfrrdFAA8d7utIHMYfDHCh0iAN
         ijFOg9D6Nxx3Bt5emNZb0LXdbkKubITQ3qwqTNvDUNmYUPEx9N2oB9lj6o8NzunFTq4X
         sR5+3tXo8aaDZvc8/efrfevAWa8quCJXcoiFLqUwY3hNCHzrST9gVo8MmcOPgjANxrSq
         k8j/aDm79cQipMVfMwFudW4YwfD1MbWCWow+Th/LfGrQMVZbBz9pHWNq0Y2BRHK6m7TX
         hmZu9n+Jcrs58vfhbvoPt18Oq9MJPuOEnAZbjvPD+0luDq567EvKZbb454OUXApYt/1g
         PrEg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=xUX4W6eXrsA/xTdlyu181UeJVmOZHIejABrAuRqyNIc=;
        fh=8fZgZ6HpXT2Un2/9SweX/NLD1iLdtMrE7tIDP2JjHfE=;
        b=d6fHpEvFAKvvQt6IVmHeFE5jL54XxV22KVU5LnRwniuXWuwopR1ocAqxyaRQgh0Ubl
         c77jifbDURXYb/f93f9UzC0lBhQk9O3/9JotSIBkTZ4Io7FIOs2NV4kG0jAByBkNBReg
         a5BeJWlHZgxdnTDeBi03Ugc9CxbDyYlkAonktEKwK7zG1z5C4OOhI7IOuQQWGe9HO9xf
         XNIzZow4vkdQbyiStfqC8OfLajOyr2c4QA4Mi9it+4X5Njr+NlWu4+DHodIQO2M2mbQZ
         SmlI2eCRXUVy7m/mESdLAVMkiJObbsPgCRrMnDm9idpWIDy12M4dDdCEwEno8e5roQGJ
         4LoA==;
        darn=lists.openembedded.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797680803; x=1798285603; darn=lists.openembedded.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xUX4W6eXrsA/xTdlyu181UeJVmOZHIejABrAuRqyNIc=;
        b=CTkDusCxx7OXg5IIEX5NCJ0C4d0+WnrMHTl9c9WSQ6oe6B3fl9WTQQlrKOFpLJh9nx
         9Z3oi2cdNrnlOzkoeezM401bXC9kUWIK2X2G+6eg165ac383QjW9LE7OatQoy67MgI/G
         AmOZg5I5my4vfbZzHVUFePAYIuMFYXgNDp72SHWfIFrBJUsGUEsuoTYOtM1/BXJYyWD2
         iyUXiqG91m4Wy/eHTGargejFIoSKJpQUU16P4DMbwQSUXKHiGA3wXNiRTBjHJaxI/uOn
         sRydNBThyMHAsn5N/QDtcxW/QSFphnZm7F+QJA/3RDVHLWBniiVoiqn9A1fuvrS9GJwt
         mWAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797680803; x=1798285603;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=xUX4W6eXrsA/xTdlyu181UeJVmOZHIejABrAuRqyNIc=;
        b=prY33KWCWBAt5hpW3NrA3f2+U9zW6ZHDZjvCzSqPPA7JvSdHiR1GUnej8JFywoNZfS
         wgMN3/YKcntzgsMWM/l5/rSs9jHvpwbbR9iaMztfLhOTmkrxUg07Mp0sWsQqQCmst7KL
         9WaWypY0rKmBu8wteSfw2kz8f1L5GbOQrcSG7JM2jNtmhw55meEJjmmLkoyrGgkBteGa
         W8rxiEIxMEYRIaAv1OKvFNW9dyDa9PIH1n6oQfq2+y9I4RCnzbifF9XGxiIBfcSi7BZi
         SoEikT1wqmDGZEUz4/9iToovecfD+GoFWDtSzEaO8ohcag2J9JVVPjUT3nDoTZk2uMs5
         Ys+Q==
X-Gm-Message-State: AB4q+uH+sHrqrYhrE2aeFMbHD/52sPj/nCwJKVCxxmVoz8wxpjMTs63k
	mTSfw8gmm34Z4/ObASNK1tkF2fXUWLzk4unhOt7yX4Idyp2VvaTdt9lQTLCI33ZAzSHJ/l9xW/l
	HjX11qBfzEhfOqtBwyN9SYlQenUKQfCs=
X-Gm-Gg: AZFdTZcGPaQfwI41H/bNPx9iceFtoF23kYCYLJhDaYM+mnuZZRXBRZ2wHRA3mQwLIcE
	mrJXqtvw7336zzDGJW9rLx1Nr915vBsCm/eXX+Uiy3WHmZEujBH2jlI79f5TLaIYlnALNfzDuDU
	rmuGNk1HLM5es775JMoiJS9q4mMcrI0eJQy3oPraGPCCin2XNk5/0ySxYHcVM4r9qTEGeDQ1hxK
	I+FNwmVgPO5ROkLrLAZczA2usJf+5Lo+RYktCGnH4JqRYvb2g2GU/D4NlwwRRkUmk6YGFXM5/Aw
	UvDJfGlxI2MKFmuUAngvYQnOEXOIYbT1JlY8537HEsCjSoKX07MyvAugoBqU/wOS6XJm7Ir5kWS
	qu5I0u/Li+1Mau63L8opBo9PegqkDdj/y28ZbkDAPSzvy0D5uHOiTyt0K5c2qyDmeXhQzGfB8Jg
	nl1nOXRrt+qId+s5+B
X-Received: by 2002:a05:6214:4906:b0:924:796b:4b9e with SMTP id
 6a1803df08f44-924796b4d8fmr8036396d6.36.1797680803630; Sat, 19 Dec 2026
 03:46:43 -0800 (PST)
MIME-Version: 1.0
References: <20261218224423.554153-1-marek.vasut@mailbox.org>
In-Reply-To: <20261218224423.554153-1-marek.vasut@mailbox.org>
From: Alexander Kanavin <alex.kanavin@gmail.com>
Date: Sat, 19 Dec 2026 12:46:32 +0100
X-Gm-Features: Aa3M54oh4luNm85AbnCRItNiPTxRi-hPYfszBXMlMqwX4n4N7hpj3MDVQDnOpAA
Message-ID: <CANNYZj-=tEvdafzOZFm7HnEvNco5Sp-3EzXruXX=EB3YtOdknQ@mail.gmail.com>
Subject: Re: [OE-core] [PATCH] lib/oe/patch: Restore Upstream-Status regex
 into qa.py
To: marek.vasut@mailbox.org
Cc: openembedded-core@lists.openembedded.org, 
	Daniel Turull <daniel.turull@ericsson.com>, 
	Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>, 
	Richard Purdie <richard.purdie@linuxfoundation.org>
Content-Type: multipart/alternative; boundary="000000000000b852fd0662fb2dc0"
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sat, 19 Dec 2026 11:46:46 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253372

--000000000000b852fd0662fb2dc0
Content-Type: text/plain; charset="UTF-8"

On Fri, 18 Dec 2026 at 23:44, Marek Vasut via openembedded-core
<marek.vasut=mailbox.org@lists.openembedded.org> wrote:

>  def check_upstream_status(fullpath):
>      import re
> -    import oe.patch
>      kinda_status_re = re.compile(r"^.*upstream.*status.*$", re.IGNORECASE
> | re.MULTILINE)
> -    strict_status_re = oe.patch.UPSTREAM_STATUS_RE
> +    strict_status_re = re.compile(r"^Upstream-Status:
> (Pending|Submitted|Denied|Inappropriate|Backport|Inactive-Upstream)(
> .+)?$", re.MULTILINE)
>

This duplicates the regex expression in two different places. Can it be
rather moved somewhere so it remains as a single, common definition?

Alex

--000000000000b852fd0662fb2dc0
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div class=3D"gmail_quote gmail_quote_container"><div dir=
=3D"ltr" class=3D"gmail_attr">On Fri, 18 Dec 2026 at 23:44, Marek Vasut via=
 openembedded-core &lt;marek.vasut=3D<a href=3D"mailto:mailbox.org@lists.op=
enembedded.org">mailbox.org@lists.openembedded.org</a>&gt; wrote:<br></div>=
<blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-=
left:1px solid rgb(204,204,204);padding-left:1ex">=C2=A0def check_upstream_=
status(fullpath):<br>
=C2=A0 =C2=A0 =C2=A0import re<br>
-=C2=A0 =C2=A0 import oe.patch<br>
=C2=A0 =C2=A0 =C2=A0kinda_status_re =3D re.compile(r&quot;^.*upstream.*stat=
us.*$&quot;, re.IGNORECASE | re.MULTILINE)<br>
-=C2=A0 =C2=A0 strict_status_re =3D oe.patch.UPSTREAM_STATUS_RE<br>
+=C2=A0 =C2=A0 strict_status_re =3D re.compile(r&quot;^Upstream-Status: (Pe=
nding|Submitted|Denied|Inappropriate|Backport|Inactive-Upstream)( .+)?$&quo=
t;, re.MULTILINE)<br>
</blockquote><div><br></div><div>This duplicates the regex expression in tw=
o different places. Can it be rather moved somewhere so it remains as a sin=
gle, common definition?</div><div><br></div><div>Alex</div></div></div>

--000000000000b852fd0662fb2dc0--
