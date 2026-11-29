Received: from mail-yx1-f53.google.com (mail-yx1-f53.google.com [74.125.224.53])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.14810.1795967689972303322
 for <openembedded-core@lists.openembedded.org>;
 Sun, 29 Nov 2026 07:54:50 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=BDq+qoOR;
 spf=pass (domain: gmail.com, ip: 74.125.224.53, mailfrom: raj.khem@gmail.com)
Received: by mail-yx1-f53.google.com with SMTP id 956f58d0204a3-67db3a48dc6so11380933d50.3
        for <openembedded-core@lists.openembedded.org>; Sun, 29 Nov 2026 07:54:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795967689; cv=none;
        d=google.com; s=arc-20260327;
        b=snkt+SMwwyYdBdQoeFHL06vq3es4FMa9ALic7DwgBgA0zu64jlMy3R3GxWssxjd0/X
         daf0ajI+h3sFkrii5dQiey/FJ7P1XQR9Wm/arV1maNZXsWC03U3S7h2HOU8XQj1mRH7T
         J9yeMxyEyY88dibQpSaPpUh8IortwspMoG9X4FQl9SFp/FdBKLxp/pE0cf0JhYwOE+OG
         jTYFaBf6ELy5kg/aRkzOpVBk1HVmsiZsHOnWv6oee97U/v6FPJfbw+XUqb1CHV1NGuRw
         hRd/Jl9oEAok2rZMGfXfHNGMXPdAWMJ98L0SoWuJbv+KhwghwCpTaaNvWvLUfnS+Cb1g
         mzqQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=AEQlQkaaPm61DTpMg5jkYRG3azv5wqbX9t+4s4q5A5I=;
        fh=n/jYWVuQ8NLGcE3Bom6SI8sdLTUAM1X3oOAqOCp12/I=;
        b=R/cKtt51PIoBN/0lQfCXOaw86LEPpNi/4y7HeeIhXAD0Ov0txpwli9H3Okjk/SSkRN
         J3EUut0ssjYivoaVWj2kqjJiLwNg6RA2IQIcURq/JpATcnDzlCcuEPsZr0uCTwm9El62
         CUM8BaVJgnt7jgt7bYGJTvc9a7k5LtoaFEFV66xDOtP7OYS/ro+D0h6b9oAKaEWLaPAe
         pv2BaaDkat26lJzvzKsjRyFU6l7nsIEAZUVQoshX2Zlca75Inwg2iJ3vHpRjf2ZATuDA
         EE+4Egv0tGWUeUuOJJApS72DITSK7hO8w9QdNQxsWJGCw7PWukiU9drO3E6SyLzcMHUd
         /IsQ==;
        darn=lists.openembedded.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795967689; x=1796572489; darn=lists.openembedded.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AEQlQkaaPm61DTpMg5jkYRG3azv5wqbX9t+4s4q5A5I=;
        b=BDq+qoORT9thq7Vld+lirAvtn+V6x5OBqMCu3LHzUSZAFgSauD9rh1kWznN5A1hhmx
         VQuLE5VLUfwslWwVTCQUXgpuI4AzJ95EMxDjdqQ4ilD8iHXnzY6x/JsRXJsN6aWWIexv
         zChUuYmDmswi83g/IfQsIXfZSTN+pUBq5dlXDG+0uzhPrCEnaLbmymVkNuLCa3Ap0W8h
         H10I3QZOoxsoc/1/SXfjmalWEwbd27GNx9bGGw1DbQkC5WeeXNYJOySISIgAaJO494XT
         L5/hWEK+VlXIQ6LQQRDocEWKbd+z1fdUrxyeQj4T8Id8UpUBxk87rUBzXa0iH7C+ekBh
         AsTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795967689; x=1796572489;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=AEQlQkaaPm61DTpMg5jkYRG3azv5wqbX9t+4s4q5A5I=;
        b=1WPwdQ32NWcKSo8cvI2quW8jHhKo/Zfs1ckbVWXQvXbKAgi1OyM73caS+auM1YUMLT
         EJWqDKCh/rpQwSh5JHxcaOHOKYTl6kgm0P83kVuO0c6UrM9p6TUxM/U+j0EJmxmNV130
         7suYiUOc5q1Ofu0bQC80u3BN9XEOqufVA5YjxyseKg1vxobdtJyGl59hxJ9LD+dumJKp
         XRrlB6XHDTMP+dD/JnvjAYfHhAfp3Hqjd6hGHhpFkrIHvdjyY0fucZ/GxoYf6QL7N4ro
         n2RIqfUC41LKbcwYTu1olYBjsQBri6+eLqSsnqeY0EKOw7WnDXne0ptowgOH9mD1OM4T
         mzdQ==
X-Gm-Message-State: APuU4Z+P5RESioS9hIUIBa8wDKZYo8xfLK3YbUtBjONOcfhbQo25/evz
	HhtPBYRtbtHZULUVhMuw2d/zfNlikhynjjKAWfkelZwaSYKOzX05Uqgp62A9zYlxbYEcFnwCyG5
	MtytQTGYWkvUMIE7lOHEFM6wDNyi0Q98=
X-Gm-Gg: AZFdTZedljI4wdBHEnOvkQfiXb7dgmtph7Bj86XE3m9+JMQaKpHMAAe+JEKPeUhwu4C
	1hLVfs/TOdDyi36hZHwybTfkiMguVH663IYI5sVf51zI0qcVD6ejIwq6pLvNYA97QoDt3lTVAun
	QEK1avCrVFWXzqdwQMqulCciL0RWlSMn4FE4MKsYQI+xufx8dldS9CoJu/1iWSD4DtKi7BaImH8
	AuCrKr7zv4fpnGHxr3VSAeVRtDeihAWwgUScU0H9NjuH1G4OTMdor/L4riTsPirGqwDovAIXHmM
	4muz4yCeeeDtRwSsOdaRs2EhGa4OWnIHosJFhh5QXKFtClXz53iAsUKPbHRotsPa6oOlMiWAbQP
	Z/jX7T44V3em3Y5Mvxb+AI4bnUE1HjSaBvKdu94qhDH44GyS4HG3DfQYpk6B1x2KelohQNfqkGC
	Xe0g0BXCEHbEgnaBr4uehvvB0mBJqViklfsYmeMzxMC0Jd5qtYvHna+x56xqJMKTfQpBDxAZ9e0
	oj5LZEGjF126B+1sb77XccrA2pQc4k9gojZjmyWNyZRbldmqE2rOhTJuGmSxPO+RNM6vmUYY24T
	ETnxvOXzjB734dBVi9F97E52bNoiNyBpZM2JAfhFD+nIgnq7fRiGcPBjvwdmMCvaLXZAiGIHRXX
	EOceVkoHwoHhOG5T+7OxmDg==
X-Received: by 2002:a05:690e:12c1:b0:67d:c0d2:d1a4 with SMTP id
 956f58d0204a3-67df43f2946mr12114163d50.24.1795967688972; Sun, 29 Nov 2026
 07:54:48 -0800 (PST)
MIME-Version: 1.0
References: <20261128175629.1475352-1-khem.raj@oss.qualcomm.com> <CANNYZj_+Sn25n6of91V+4rX9bJYkCF6vzRF9_s7MQMbm+SccGA@mail.gmail.com>
In-Reply-To: <CANNYZj_+Sn25n6of91V+4rX9bJYkCF6vzRF9_s7MQMbm+SccGA@mail.gmail.com>
From: Khem Raj <raj.khem@gmail.com>
Date: Sun, 29 Nov 2026 07:54:22 -0800
X-Gm-Features: Aa3M54qndO8XQR98zFUxcNViGVLWJyy0jDdJULdpJ--82gJnWqjjBr_h63XuGxY
Message-ID: <CAMKF1spCf6DkzZ-OZRPxRe3GFDtUjxdPXgbuZqJvv1JF-_N5-w@mail.gmail.com>
Subject: Re: [OE-core] [PATCH 1/2] libtoml11: Add upstream version check
To: Alexander Kanavin <alex.kanavin@gmail.com>
Cc: openembedded-core@lists.openembedded.org, 
	Khem Raj <khem.raj@oss.qualcomm.com>
Content-Type: multipart/alternative; boundary="000000000000211e2b06616c50b9"
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sun, 29 Nov 2026 15:54:58 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251522

--000000000000211e2b06616c50b9
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Nov 29, 2026 at 1:02=E2=80=AFAM Alexander Kanavin <alex.kanavin@gma=
il.com>
wrote:

> On Sat, 28 Nov 2026 at 18:56, Khem Raj via openembedded-core <raj.khem=3D
> gmail.com@lists.openembedded.org> wrote:
>
>> Only consider vX.Y.Z release tags.
>>
>> +UPSTREAM_CHECK_GITTAGREGEX =3D "^v(?P<pver>\d+(\.\d+)+)$"
>
>
> What issue prompted this patch? Upstream has only vx.y.z tags, and the
> existing default check is working fine.
>
> https://github.com/ToruNiina/toml11/tags
>

It's preventative since there is a v3.0.0-beta tag which is not marked
pre-release so this does prevent the check to
fail. But re-looking at it.  I am not too hung up on getting it in, we can
address it when it happens again in future.


>
> Alex
>

--000000000000211e2b06616c50b9
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div dir=3D"ltr"><br></div><br><div class=3D"gmail_quote g=
mail_quote_container"><div dir=3D"ltr" class=3D"gmail_attr">On Sun, Nov 29,=
 2026 at 1:02=E2=80=AFAM Alexander Kanavin &lt;<a href=3D"mailto:alex.kanav=
in@gmail.com">alex.kanavin@gmail.com</a>&gt; wrote:<br></div><blockquote cl=
ass=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid=
 rgb(204,204,204);padding-left:1ex"><div dir=3D"ltr"><div dir=3D"ltr">On Sa=
t, 28 Nov 2026 at 18:56, Khem Raj via openembedded-core &lt;raj.khem=3D<a h=
ref=3D"mailto:gmail.com@lists.openembedded.org" target=3D"_blank">gmail.com=
@lists.openembedded.org</a>&gt; wrote:</div><div class=3D"gmail_quote"><blo=
ckquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left=
:1px solid rgb(204,204,204);padding-left:1ex">Only consider vX.Y.Z release =
tags.<br><br>
+UPSTREAM_CHECK_GITTAGREGEX =3D &quot;^v(?P&lt;pver&gt;\d+(\.\d+)+)$&quot;<=
/blockquote><div><br></div><div>What issue prompted this patch? Upstream ha=
s only vx.y.z tags, and the existing default check is working fine.=C2=A0=
=C2=A0</div><div><br></div><div><a href=3D"https://github.com/ToruNiina/tom=
l11/tags" target=3D"_blank">https://github.com/ToruNiina/toml11/tags</a></d=
iv></div></div></blockquote><div><br></div><div>It&#39;s preventative since=
 there is a v3.0.0-beta tag which is not marked pre-release so this does pr=
event the check to</div><div>fail. But re-looking at it.=C2=A0 I am not too=
 hung up on getting it in, we can address it when it happens again in futur=
e.</div><div>=C2=A0</div><blockquote class=3D"gmail_quote" style=3D"margin:=
0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);padding-left:1ex">=
<div dir=3D"ltr"><div class=3D"gmail_quote"><div><br></div><div>Alex</div><=
/div></div>
</blockquote></div></div>

--000000000000211e2b06616c50b9--
