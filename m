Received: from mail-qv1-f48.google.com (mail-qv1-f48.google.com [209.85.219.48])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.14406.1797002440010120092
 for <openembedded-core@lists.openembedded.org>;
 Fri, 11 Dec 2026 07:20:40 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=Pa3V66/v;
 spf=pass (domain: gmail.com, ip: 209.85.219.48, mailfrom: alex.kanavin@gmail.com)
Received: by mail-qv1-f48.google.com with SMTP id 6a1803df08f44-921cf98f9e4so5828046d6.3
        for <openembedded-core@lists.openembedded.org>; Fri, 11 Dec 2026 07:20:39 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797002439; cv=none;
        d=google.com; s=arc-20260327;
        b=APMCp+/6Lv6RjnjiPLNL7sjh+GGxiINwohSDxMvThsiI6zIlyFsa5UaTX3KSC6zV5C
         g9cOfd5KdF52cAAchShdA/v4mPKbS+zGGZnF7S2hdbhvyiYC9Z3AwyXvCBgpiK1GUGMa
         5nJGcDHS+O50Ai/gNUHlMvL3ByU/oC8pY8uzflnJEP6XiNfBzI0jDBU56z87cKApDRQ5
         S9n62Q0oucylPlJaGxpzsgVVG6sS+Sr3c/cMWgO5GMZgweb31koKIkgYuh+D/idu/Vna
         Zb2bRitiBr+mF2jWRQqgusARxXvZxJKl8geXNkt0i1vobv10bonZtMD508xlzv5nG44b
         aW+Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=g/9UeonkHck1YMryzQX+WtScr5jq6A3yYX8yQMmPibU=;
        fh=cbgl5IOPsNxVRhYTH4PVIGJOnA+jpdWoNWXXxuAa4Z0=;
        b=UocSOFnaH085iKcvtio0ZAj0rtbcY/+Z4nleuAtyXwN9pIX0pEdPPD8QtDdWA+u3+q
         N07qT0e9XvW5myOXArmwaRCdYxh8KG2fceTNWfXyvibBkGGeR4itKqYKrmk9xhPk3a5I
         NsQvvxUbjVayYZIViDOKbyuwVBh/pO9frwIf8Pu/LqUBtzEbLkVCuNZ7ah4EF9cqxnE2
         PEPc+MXAc4O4/svLsR4wb7eoiEyvRHGh8rPkdMCblnKnW8AlCf5k4X8OF6i5aNUfhO4P
         vnJS276xtw9wM7mdLQ2Tsta7KvnaAoOWI30HqHt6SNREYDYWTwbah8XKDzlGjMn1Ikcj
         7ZCQ==;
        darn=lists.openembedded.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797002439; x=1797607239; darn=lists.openembedded.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=g/9UeonkHck1YMryzQX+WtScr5jq6A3yYX8yQMmPibU=;
        b=Pa3V66/vNyxTaRXbz3JLmeRH69pnzTQmntf4GoBtLUwmamFeGctEguLM/QNwpB9iqR
         n1H5j14067S8iRm1CuqgyrlwiliPH4sbPVq+576BoHIXrLQiKsLOcGiNCRVPIm2eZFtM
         spm/KhumMsrXa7+rfAhUc46K9sicD8Q99DC3h04be0eFOJ1IhnEs1azznVrnLMY3Quqt
         vwpkmrNn/rWmk5QvQTXDE1DQ2RpC22dzslHv63+0fXkHH3aJ5OWLLXkMv255sliAT/uL
         onPzASpDUPr5uI0roOFbBSozxiCo7Cr6M9p63cIVViykEcWZ3lvx/MtbDitIOO1msUGh
         Cfyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797002439; x=1797607239;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=g/9UeonkHck1YMryzQX+WtScr5jq6A3yYX8yQMmPibU=;
        b=rwq5A+ZsGVqr0OArF2QF46wAKd/QjyFHxYUnmiuXawN1+OqN0uXj1W8ReZ9uh04Udz
         yHADwWl+V+QmL2vsokECAp9lKAuqJV4DZKknz7ZbRZulcxjMw3Z3+eFVmXa4mtqTi7AZ
         p/q9KsBxf96EuEbOULhnDRV18R1/wq9tSOHNBfpLOHLmGwuiKBGIuUOBBHaCmoaT5UoN
         +pnOUdEUMLXPsYlITkwxapDJgEpwn6qQAZIgQnlCXQ/wSbms978sv831LhA57gnwEZO2
         J05BJaSYU/HJW9uPRM2dcTlUY813qTNnsVU2LgaIWABNbKY9f7WGimiaE5lEGeeaU2lN
         q5dA==
X-Gm-Message-State: AB4q+uFbnfCGIg2Fo6vb6z/ur9N6ZaNdeLUjPGxtrbSMKN36faNfIMTY
	d01S5Bq9JAplJYbIvv8VGxfyhtYJGtQgc89T919jvbsNhvP6NEG/1IctNuOCZjhSIs47mxvl7E5
	SQINCK+eHr0YllvhNEu0jSJkozzlCwMuDsA==
X-Gm-Gg: AZFdTZeWsUpc62mPZQTxhkSvqPQvIh5pbLCRSu+OVtZVKzbCmxzHhCRhvhPl0HClmfn
	mHaGLwyRdwodUeJEMb0vLhIRPTT1RPSqwWo5wcNEHbJ7vdkHeI58CKwHD69ZExxO+zp7FhIxiLj
	paf0mg+s9BYrm3SAPuu4gyrAzu/iPHtTCwPRVj4fE0ZsUolFr+9zLCrPtSIOLtMijdD3Id8ZtOJ
	olOnbTv2aH83ueLh/9ftNyXvbklWxx3NG6ngtu9DCcHLHMgCNPXcnr4EkMvPJsrLKB1f/52uJ2/
	q7vtk4pja+34u13xjgN1gE6no5FIV2Fa4eHefnWKsgsRM2CJJ+dma2RGQefScCSJMQIcLQImw4x
	+QQI0K2v/62U4pZHZ3tvvzDrOWw6P7t3GogCVe/W2VtqbavrB/aPpZeSToi1viHXsFS484kQ=
X-Received: by 2002:ad4:5ec9:0:b0:923:e39f:c988 with SMTP id
 6a1803df08f44-923e57836demr40224586d6.39.1797002438718; Fri, 11 Dec 2026
 07:20:38 -0800 (PST)
MIME-Version: 1.0
References: <20261211151614.2737788-1-richard.purdie@linuxfoundation.org>
In-Reply-To: <20261211151614.2737788-1-richard.purdie@linuxfoundation.org>
From: Alexander Kanavin <alex.kanavin@gmail.com>
Date: Fri, 11 Dec 2026 16:20:26 +0100
X-Gm-Features: Aa3M54okLcD-pA1fcnyzKzuzryN3tQFCRRdZiUp7oaPfYjvzblt_ysCRlhnL-6w
Message-ID: <CANNYZj-hJiRsd8=KzDAc2exF2KX_0aXAdS61dMw9acVe8hjY9Q@mail.gmail.com>
Subject: Re: [OE-core] [PATCH] pipewire: Drop spurious RDEPENDS
To: richard.purdie@linuxfoundation.org
Cc: openembedded-core@lists.openembedded.org
Content-Type: multipart/alternative; boundary="000000000000053b1a06625d3c84"
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 11 Dec 2026 15:20:45 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252641

--000000000000053b1a06625d3c84
Content-Type: text/plain; charset="UTF-8"

On Fri, 11 Dec 2026 at 16:16, Richard Purdie via openembedded-core
<richard.purdie=linuxfoundation.org@lists.openembedded.org> wrote:

> --- a/meta/recipes-multimedia/pipewire/pipewire_1.6.12.bb
> +++ b/meta/recipes-multimedia/pipewire/pipewire_1.6.12.bb
> @@ -237,7 +237,6 @@ FILES:libpipewire = " \
>  # to use libpipewire. Without these, it is essentially unusable.
>  RDEPENDS:libpipewire += " \
>      ${PN}-modules-client-node \
> -    ${PN}-modules-protocol-native \
>      ${PN}-spa-plugins-support \
>

Wait! :)

This is not a native recipe! From memory (and that memory may not be
correct), this is a target module that has an unfortunate -native suffix in
its name.

Alex

--000000000000053b1a06625d3c84
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div dir=3D"ltr">On Fri, 11 Dec 2026 at 16:16, Richard Pur=
die via openembedded-core &lt;richard.purdie=3D<a href=3D"mailto:linuxfound=
ation.org@lists.openembedded.org">linuxfoundation.org@lists.openembedded.or=
g</a>&gt; wrote:</div><div class=3D"gmail_quote gmail_quote_container"><blo=
ckquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left=
:1px solid rgb(204,204,204);padding-left:1ex">--- a/meta/recipes-multimedia=
/pipewire/<a href=3D"http://pipewire_1.6.12.bb" rel=3D"noreferrer" target=
=3D"_blank">pipewire_1.6.12.bb</a><br>
+++ b/meta/recipes-multimedia/pipewire/<a href=3D"http://pipewire_1.6.12.bb=
" rel=3D"noreferrer" target=3D"_blank">pipewire_1.6.12.bb</a><br>
@@ -237,7 +237,6 @@ FILES:libpipewire =3D &quot; \<br>
=C2=A0# to use libpipewire. Without these, it is essentially unusable.<br>
=C2=A0RDEPENDS:libpipewire +=3D &quot; \<br>
=C2=A0 =C2=A0 =C2=A0${PN}-modules-client-node \<br>
-=C2=A0 =C2=A0 ${PN}-modules-protocol-native \<br>
=C2=A0 =C2=A0 =C2=A0${PN}-spa-plugins-support \<br></blockquote><div><br></=
div><div>Wait! :)=C2=A0</div><div><br></div><div>This is not a native recip=
e! From memory (and that memory may not be correct), this is a target modul=
e that has an unfortunate -native suffix in its name.</div><div><br></div><=
div>Alex</div></div></div>

--000000000000053b1a06625d3c84--
