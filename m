Received: from mail-qv1-f54.google.com (mail-qv1-f54.google.com [209.85.219.54])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.3504.1797447365442205654
 for <openembedded-core@lists.openembedded.org>;
 Wed, 16 Dec 2026 10:56:05 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=Wb7TtpPx;
 spf=pass (domain: gmail.com, ip: 209.85.219.54, mailfrom: alex.kanavin@gmail.com)
Received: by mail-qv1-f54.google.com with SMTP id 6a1803df08f44-9244388f85cso4334386d6.3
        for <openembedded-core@lists.openembedded.org>; Wed, 16 Dec 2026 10:56:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797447364; cv=none;
        d=google.com; s=arc-20260327;
        b=fjkJk3+Uw91wYmxZZtt2dDPlIa9blvodZsubIhU/EG3FeY9lXblik/Lc4zZ1oLHeqz
         m1usYq/F3bW1DIW/aIOpg6n07KM9bjVc9Y70w/lVdJm4Fs4QsOGxmjGPh3xBUaAZtBJs
         6M8J0aZmsoDDs60KdcxS9XXoq2jOlKC8MYjUycRNBrwy/mNAmaB7lJoNZGZUadDAMqAb
         GHpsXpU7Ud91QBQ8UlJamIG9xWx2cUChqtaDpFzNl+oKDKGyfxKpUuaMg+LLhchicT+L
         RqCWqD8CxYJNS58ZcWCq2jV26G6+k8gg8EVWAnVMeW6lqcjmEYHwkTBxrZ/J9D6X0vA6
         3BDQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=DYk9tVgEtpeOL4fMifhPr4gb6XcudYvfEw8HFcmD+To=;
        fh=72SP/MtDYwOLJUBx5csHVWl1o3UDcDBPt/jLmflBm04=;
        b=o4dANfSRUO9g5j+95OibQjyPlRFyimle4DZDaoX7eBFdKEmWcp02T2Z4aWdOVKwTcK
         F72iJJcImYq1nqrcpYik0BmYry9OzWNmrBiozwVAe/5/HJ2P0T8bQMFGDMxuW6kh9KA2
         tIB0a4XZmSWXCOaWDtLKlhqJ/MpI/rcYNdgBUIRUdvPPtEsFvq/b+dF3qn4IFk20w9mi
         imwMOoYkTX/GM7o0PB8phZXSeqS1kHrVO2VsLKob7WMnj5FYio1lLfvZt79DDEf4fmew
         KFqU5YZjbe1HgB/WE7eAJCv9dOKVGTpxs92c2muVKvyaEECkRpj52xDkYJ0xoofYS+Hi
         xCGQ==;
        darn=lists.openembedded.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797447364; x=1798052164; darn=lists.openembedded.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DYk9tVgEtpeOL4fMifhPr4gb6XcudYvfEw8HFcmD+To=;
        b=Wb7TtpPxoOY63PLTK71MoMKhXZpg3oGBdJ0X4xQXyKLeGqwUaOWS2c1f+pxdgsHG7l
         mI+SONHhJ+NwzXzNWihM/+0bJaP8KXtu7noNGpclalMP6D1KkYHVB9/emzxLKKe95+MQ
         rw54qaaqx+W396ylJgG/tWI8rnZW7l3sHwJvXjGGOm+n0oGFc/PfmcCZTfiei1ou1N/8
         wXw76ETZm0pKhEUN96ObcnjeK0aI+Am4fo7JBETa3aPI0jWssrIL/j6gkW1Pnle/5un2
         aOTuVUhgnQ9eBulO/0R1IjGgnAoneoqxxvq6hnjUJJNa1Biu5yRTSu38DEdSpSU/airF
         iN0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797447364; x=1798052164;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=DYk9tVgEtpeOL4fMifhPr4gb6XcudYvfEw8HFcmD+To=;
        b=WH9iXcmkCUL3qomHqG0PZiJUpoOCt15zockBMhTapuxjri/4yW8ogejLlAKyRLhghE
         GSq0MsXbPS/PwIiH/B61VV+Bc+9z6aomzjQBBV6RAJusY0Wxx7Zwv6YtIZnU/Q1Ge9fX
         3JDkRhwbuZIsXYAXZlMicivuAuwNYRMOQxRiv36SsKyK437LIyqv/R45lJ91IQDjPFDx
         HLtLCDStOYY5FTzRBGbthDPeVRMzC2g3ra8QnCEiDQ6+NW7+O7GnhFwQr3iDO6vlImYs
         GvGvffh3zjycW9jPQMdX+K//9WkMkCRf5xksJw0oUw1QE5EGESHX6ad01SAlOq5rt6YH
         UeFw==
X-Gm-Message-State: AB4q+uG3HJFE763vvJM5SQPvVqQ5epO7CYW6LjLDfu2gwZriH1apNqND
	jCG4goKTuM70y0+GHa41Rn/bWzKJj8mTbUm/9C947v1xSc4feHi0SZmBG86HBmpb+30GPhwY3/Y
	hHt4+q37/Y8DR17jqBrkRlOnL4Ywv655U5g==
X-Gm-Gg: AZFdTZd4udW3iqfZd5rlRNTnBclbFQKqidcQeCMXPGwtSKDxcq3CtSdyRIgURTeSi3M
	ZkY/8I2y4o6K7MZSzmoPy9XjXXyJWkPvfckQecaOiTrbLyrHyU+0WloTUgIpjpw+/MOX2QTBzqL
	HoUlFj9P/rQQ6dEA1/i2RE26Rd20XumAkC9bmRQHorOcikVRp13DvdaGWFKncGuFhrsO88T7P9T
	z0FIOwHRXPjr/lMCAnPJSb/F9pqQuG7zgrbeFRxfpwDz8zYebZZ6/8VIk3euj0kzyvnSZV6gYY/
	uHdAAx1TqNOViBGMjqpChmX93vDJdlnibKtR9rAeJbW7aVtY3a002MRccr5XJUbuzoox2ooMxqQ
	sOiu6IzzTupDi9Sb1or+NnQrTobT0AhCX3PfcHiECycTXNjVgG4cJHErUBNV0A6bVKByznS24Gb
	DHp7EUufRJbH0yOsow
X-Received: by 2002:a05:6214:4689:b0:924:3f41:e319 with SMTP id
 6a1803df08f44-9243f41e4ebmr33695906d6.57.1797447364252; Wed, 16 Dec 2026
 10:56:04 -0800 (PST)
MIME-Version: 1.0
References: <20261216185024.1754686-1-abinav.parupudi@windriver.com>
In-Reply-To: <20261216185024.1754686-1-abinav.parupudi@windriver.com>
From: Alexander Kanavin <alex.kanavin@gmail.com>
Date: Wed, 16 Dec 2026 19:55:52 +0100
X-Gm-Features: Aa3M54of5g9W_NCItUb4Wa8eTqMqVI3wOcuazImgyMLsJOMWXZHet97lNCIfbck
Message-ID: <CANNYZj9d1srj7PKh5tXEzf8vdXRhSxhoirF6KOL2W+UBMyDZMg@mail.gmail.com>
Subject: Re: [OE-core] [PATCH] cdrtools-native: ignore alpha releases in the
 upstream version check
To: Abinav.Parupudi@windriver.com
Cc: openembedded-core@lists.openembedded.org, Randy.MacLeod@windriver.com, 
	sumanth.gavini@windriver.com
Content-Type: multipart/alternative; boundary="000000000000a619370662c4d316"
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 16 Dec 2026 18:56:09 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253116

--000000000000a619370662c4d316
Content-Type: text/plain; charset="UTF-8"

Thanks, the patch is fine, but we should also consider what to do with the
recipe in general. I think Ross planned to replace it with cdrkit (e.g.
Debian fork which I think is similarly not maintained anymore)? Or is there
still valid use cases for this in 2026 at all?

Alex

On Wed, 16 Dec 2026 at 19:50, Abinav Parupudi via openembedded-core
<Abinav.Parupudi=windriver.com@lists.openembedded.org> wrote:

> The SourceForge files page for cdrtools mentions cdrtools-3.02a09, an
> alpha from 2017, in its download banner. The version check picks it up
> and reports it as the latest release, so AUH proposes an upgrade from
> 3.01 to 3.02a09. The proposed upgrade fails to fetch, because the
> tarball lives under alpha/ and not in the path used by SRC_URI.
>
> Upstream has stopped developing cdrtools. Its README says to use
> schilytools instead, and 3.02a09 is the last alpha. Restrict the version
> check to plain numeric versions so alpha releases are not reported.
>
> Tested with devtool latest-version cdrtools-native:
>   before: Latest version: 3.02a09
>   after:  Latest version: 3.01
>
> Signed-off-by: Abinav Parupudi <abinav.parupudi@windriver.com>
> ---
>  meta/recipes-devtools/cdrtools/cdrtools-native_3.01.bb | 3 +++
>  1 file changed, 3 insertions(+)
>
> diff --git a/meta/recipes-devtools/cdrtools/cdrtools-native_3.01.bb
> b/meta/recipes-devtools/cdrtools/cdrtools-native_3.01.bb
> index 231f5cdd28..d716c18968 100644
> --- a/meta/recipes-devtools/cdrtools/cdrtools-native_3.01.bb
> +++ b/meta/recipes-devtools/cdrtools/cdrtools-native_3.01.bb
> @@ -20,6 +20,9 @@ SRC_URI = " \
>
>  SRC_URI[sha256sum] =
> "ed282eb6276c4154ce6a0b5dee0bdb81940d0cbbfc7d03f769c4735ef5f5860f"
>
> +# Upstream is abandoned; ignore the 3.02a* alpha releases listed on
> SourceForge
> +UPSTREAM_CHECK_REGEX = "cdrtools-(?P<pver>\d+(\.\d+)+)\.tar"
> +
>  EXTRA_OEMAKE = "-e MAKEFLAGS= CPPOPTX='${CPPFLAGS}' COPTX='${CFLAGS}'
> C++OPTX='${CXXFLAGS}' LDOPTX='${LDFLAGS}' GMAKE_NOWARN='true'"
>
>  # Stop failures when 'cc' can't be found
>
> -=-=-=-=-=-=-=-=-=-=-=-
> Links: You receive all messages sent to this group.
> View/Reply Online (#253115):
> https://lists.openembedded.org/g/openembedded-core/message/253115
> Mute This Topic: https://lists.openembedded.org/mt/122796487/1686489
> Group Owner: openembedded-core+owner@lists.openembedded.org
> Unsubscribe: https://lists.openembedded.org/g/openembedded-core/unsub [
> alex.kanavin@gmail.com]
> -=-=-=-=-=-=-=-=-=-=-=-
>
>

--000000000000a619370662c4d316
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div>Thanks, the patch is fine, but we should also conside=
r what to do with the recipe in general. I think Ross planned to replace it=
 with cdrkit (e.g. Debian fork which I think is similarly not maintained an=
ymore)? Or is there still valid use cases for this in 2026 at all?</div><di=
v><br></div><div>Alex</div></div><br><div class=3D"gmail_quote gmail_quote_=
container"><div dir=3D"ltr" class=3D"gmail_attr">On Wed, 16 Dec 2026 at 19:=
50, Abinav Parupudi via openembedded-core &lt;Abinav.Parupudi=3D<a href=3D"=
mailto:windriver.com@lists.openembedded.org">windriver.com@lists.openembedd=
ed.org</a>&gt; wrote:<br></div><blockquote class=3D"gmail_quote" style=3D"m=
argin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);padding-left=
:1ex">The SourceForge files page for cdrtools mentions cdrtools-3.02a09, an=
<br>
alpha from 2017, in its download banner. The version check picks it up<br>
and reports it as the latest release, so AUH proposes an upgrade from<br>
3.01 to 3.02a09. The proposed upgrade fails to fetch, because the<br>
tarball lives under alpha/ and not in the path used by SRC_URI.<br>
<br>
Upstream has stopped developing cdrtools. Its README says to use<br>
schilytools instead, and 3.02a09 is the last alpha. Restrict the version<br=
>
check to plain numeric versions so alpha releases are not reported.<br>
<br>
Tested with devtool latest-version cdrtools-native:<br>
=C2=A0 before: Latest version: 3.02a09<br>
=C2=A0 after:=C2=A0 Latest version: 3.01<br>
<br>
Signed-off-by: Abinav Parupudi &lt;<a href=3D"mailto:abinav.parupudi@windri=
ver.com" target=3D"_blank">abinav.parupudi@windriver.com</a>&gt;<br>
---<br>
=C2=A0meta/recipes-devtools/cdrtools/<a href=3D"http://cdrtools-native_3.01=
.bb" rel=3D"noreferrer" target=3D"_blank">cdrtools-native_3.01.bb</a> | 3 +=
++<br>
=C2=A01 file changed, 3 insertions(+)<br>
<br>
diff --git a/meta/recipes-devtools/cdrtools/<a href=3D"http://cdrtools-nati=
ve_3.01.bb" rel=3D"noreferrer" target=3D"_blank">cdrtools-native_3.01.bb</a=
> b/meta/recipes-devtools/cdrtools/<a href=3D"http://cdrtools-native_3.01.b=
b" rel=3D"noreferrer" target=3D"_blank">cdrtools-native_3.01.bb</a><br>
index 231f5cdd28..d716c18968 100644<br>
--- a/meta/recipes-devtools/cdrtools/<a href=3D"http://cdrtools-native_3.01=
.bb" rel=3D"noreferrer" target=3D"_blank">cdrtools-native_3.01.bb</a><br>
+++ b/meta/recipes-devtools/cdrtools/<a href=3D"http://cdrtools-native_3.01=
.bb" rel=3D"noreferrer" target=3D"_blank">cdrtools-native_3.01.bb</a><br>
@@ -20,6 +20,9 @@ SRC_URI =3D &quot; \<br>
<br>
=C2=A0SRC_URI[sha256sum] =3D &quot;ed282eb6276c4154ce6a0b5dee0bdb81940d0cbb=
fc7d03f769c4735ef5f5860f&quot;<br>
<br>
+# Upstream is abandoned; ignore the 3.02a* alpha releases listed on Source=
Forge<br>
+UPSTREAM_CHECK_REGEX =3D &quot;cdrtools-(?P&lt;pver&gt;\d+(\.\d+)+)\.tar&q=
uot;<br>
+<br>
=C2=A0EXTRA_OEMAKE =3D &quot;-e MAKEFLAGS=3D CPPOPTX=3D&#39;${CPPFLAGS}&#39=
; COPTX=3D&#39;${CFLAGS}&#39; C++OPTX=3D&#39;${CXXFLAGS}&#39; LDOPTX=3D&#39=
;${LDFLAGS}&#39; GMAKE_NOWARN=3D&#39;true&#39;&quot;<br>
<br>
=C2=A0# Stop failures when &#39;cc&#39; can&#39;t be found<br>
<br>
-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-<br>
Links: You receive all messages sent to this group.<br>
View/Reply Online (#253115): <a href=3D"https://lists.openembedded.org/g/op=
enembedded-core/message/253115" rel=3D"noreferrer" target=3D"_blank">https:=
//lists.openembedded.org/g/openembedded-core/message/253115</a><br>
Mute This Topic: <a href=3D"https://lists.openembedded.org/mt/122796487/168=
6489" rel=3D"noreferrer" target=3D"_blank">https://lists.openembedded.org/m=
t/122796487/1686489</a><br>
Group Owner: <a href=3D"mailto:openembedded-core%2Bowner@lists.openembedded=
.org" target=3D"_blank">openembedded-core+owner@lists.openembedded.org</a><=
br>
Unsubscribe: <a href=3D"https://lists.openembedded.org/g/openembedded-core/=
unsub" rel=3D"noreferrer" target=3D"_blank">https://lists.openembedded.org/=
g/openembedded-core/unsub</a> [<a href=3D"mailto:alex.kanavin@gmail.com" ta=
rget=3D"_blank">alex.kanavin@gmail.com</a>]<br>
-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-<br>
<br>
</blockquote></div>

--000000000000a619370662c4d316--
