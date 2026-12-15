Received: from mail-vs1-f50.google.com (mail-vs1-f50.google.com [209.85.217.50])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.103482.1797350597300542057
 for <openembedded-core@lists.openembedded.org>;
 Tue, 15 Dec 2026 08:03:17 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=bKojaIj9;
 spf=pass (domain: gmail.com, ip: 209.85.217.50, mailfrom: bruce.ashfield@gmail.com)
Received: by mail-vs1-f50.google.com with SMTP id ada2fe7eead31-7d2d18f1bf5so432246137.0
        for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 08:03:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797350596; cv=none;
        d=google.com; s=arc-20260327;
        b=eqtqNoNWNnRmfv864J4jWrB9AalgASnb4BsPlT8tByWcjS8ItvF6V7PfRDGdltfh/m
         CPUeMFWAnKH1Z2TKaeVRmmJ63odk7l3lZXEmjABYGT4qdBvysdSQVp96JP/NHeEqJtoH
         vWDV4eLDAiKLw6EZNmqitBp8+XfNb/BLl1dY0DLSQFZSU1T8UzJa7NEDIEG2bf6drBIP
         G9AGnLHZZc0QtlzhfZCcSyAFaVgEiq+5opB6tN6HteAr557RpMcr+R/5/Djd8MuTNPrj
         n974hMDIHKiSSkSrLSmGFhMxBmwJfWyl6js196jpJ03k592LCt+dDZH7m3Xp4H554wqP
         qFDQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=BQVfbmPOVoHQ0hQuzUSRNGwQi8PxXAxr5+DFZ5j3Pk0=;
        fh=/cZmMduiXgie1BJb/nRtKJ22quL1vuAgmb1Fil/aVI8=;
        b=h4NenLeFSKQs6aPqRkwxx1O9+VA+7cMheUTncnZvsz+wth1NTO3nUzbMLCUKUzHfsv
         BEtPVxWW0I2hs9UoJFCLzXbz2Js/7BpSkfqZ6CrtIVAMZo3rXGhqfSa68rx+d7fxW4K0
         hkWhQhN+d9VtYvEegOkpfBkCE0I4VykCAvl3ayvUSzsgGfjdOJjUGMcU4V88JvEilIoL
         SB8vJrkuMtA9FUPiT1V7AoPMvRv4kIc+ShMLHQ4/FxZf+n+qhR/wM+vgrdsjcGfhO3nn
         BshzmRyq6jV/KQbHbqCIl1Zz4pWVp0FuYcUn34Zt/UoFM/xLMOTEdMd4+KQfLLuyDtZ9
         f/Ug==;
        darn=lists.openembedded.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797350596; x=1797955396; darn=lists.openembedded.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BQVfbmPOVoHQ0hQuzUSRNGwQi8PxXAxr5+DFZ5j3Pk0=;
        b=bKojaIj9cOjwMskLvYlQnp3N81SGzkEDFCU1QzBg36qeusF8egfPO7Nu4m/tnB06Am
         cK1M4oWcD9MLvGZb1UHsYLQprmauIm5u1Ip8GBhm/dYS+zTEGWD+JK3/Tz4Z7WCk9g+n
         qJmbNmncq/JX29hdI/hJPil/1kA4i6RAtXsLi0emyJKKuJpIoWDMxxnof4RpKLDeEvp1
         VlE9dOQEO9MGiR6h7M1AHvy+luA2fgTeLZDSeLsYV8xsERpagrVPLVHxgm/qmO1qVb86
         vDIXuysFMTUhELx1e08wcfnHhHLrrhGXHeSgurVFLtwVLy7DBZhfoJh+s/OUs8SNP+5P
         PmQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797350596; x=1797955396;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=BQVfbmPOVoHQ0hQuzUSRNGwQi8PxXAxr5+DFZ5j3Pk0=;
        b=kgmQOKI46240DVlATM544LlA2T0k47dZF+psZ5RjaeQO2LIzVG/jmavehLB/ORo8Pj
         OiXSQlfUu40IzQaHGTNInUNVMB9AE1RCTVoD7X9wTL9xODMKmGOnb2B9kZpqTNkXsjTf
         oeQDBXLvPRx3M4AxHFFfvcHA2kLFj50AX8z2cBHQynjx/lrM7vL0GR5Yif3jr+Dm2JHe
         ogDHuyc7Qj6yAXS0SX7cm5RgZqpRWsn/nYmJYuso7V8vPznqVTch2rCdzyd5pX+BVKLn
         vRQkKFbeskIEPyUQeCi4+P0G2WTHRbJa2WeBj8tqfJ5E4MC2XEWOrD7AosknVxlJAXaV
         2WWA==
X-Gm-Message-State: AB4q+uF1DKVjzZxRCIkHwUP91gkKloqRw/yr+mn0hIQQuhxQN0Cfj6c9
	PLy0KNsY9GgTLGOk47Pz7nB0ZODw1eE9LjvDlXjF8POxiaEy3Ld+VWTiNbxb94CI4h5PDbRDGcX
	ceSdWiGmfX4Q5mwkwyADDI30eL8xg0Vg=
X-Gm-Gg: AZFdTZdxIpykMP4NWs6zjplRaDAl73vT8CKaSbeayjyvArR7+TUomhdRHmlowDPq8Tw
	Ot0iVKEe02xHJar8KLRRpzSfRvELd1MAG6fwpd6kLecrZB1AOqp+pv5uHY+GX7+Rm1EuF2XSU6V
	Zp7N+Ocwnf9tztIEAl65q+IcUW/P/6TGQxeiQnQbaZ42sdvcykuuUvIYBc75vM+cTZxqE3baZGk
	Mna7+dl/ObcAg2+p/bf0TP6DMPglBkf8irf2DKlPxRFDzZ+coVNvxWkrTL7uQ75VGZJqgrSTGvf
	oYiLVWl85q06k6wpjnKk8NNkml290C+LEXsksjuvcoIfCRmYvgsPt23IYKnJR3Qusgowo3jiACN
	Ni7vRyWXj5Ihhjl+baRjFfILlFsiNsVvT3s2Mp4Lj73lrAQkGAOI9M1nHNPS3N99n0tgimtazoU
	77tVLRI/PevxAsN8UPVUbh7FiXJW9/RxS/YobOrznVhq6niFJ/gfXhrwHI5NHM+zhWhS8MgUlzK
	g4=
X-Received: by 2002:a05:6102:a4c:b0:7db:1bb8:5b08 with SMTP id
 ada2fe7eead31-7db8dcda295mr5662655137.2.1797350595143; Tue, 15 Dec 2026
 08:03:15 -0800 (PST)
MIME-Version: 1.0
References: <20261215151723.2412905-1-alexander.sverdlin@siemens.com>
In-Reply-To: <20261215151723.2412905-1-alexander.sverdlin@siemens.com>
From: Bruce Ashfield <bruce.ashfield@gmail.com>
Date: Tue, 15 Dec 2026 11:03:02 -0500
X-Gm-Features: Aa3M54pUZwbYzW50XmC3ahek9ImrFnUJE477psfvK6Y7HZHqFtgOy6JGGKl23ZI
Message-ID: <CADkTA4Pdu-KKsnOL_E2EHmBw7+dF8-C1TOrb5sAmP4fiF4dyug@mail.gmail.com>
Subject: Re: [PATCH v2] make-mod-scripts: also run modules_prepare
To: "A. Sverdlin" <alexander.sverdlin@siemens.com>
Cc: openembedded-core@lists.openembedded.org
Content-Type: multipart/alternative; boundary="000000000000c2ad770662ae4b10"
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 16:03:24 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252920

--000000000000c2ad770662ae4b10
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 10:17=E2=80=AFAM A. Sverdlin <alexander.sverdlin@si=
emens.com>
wrote:

> From: Alexander Sverdlin <alexander.sverdlin@siemens.com>
>
> No released kernel is affected; this prepares for Linux v7.5.
>
> Kbuild commit 1b9279a567d0 ("kbuild: move scripts/mod target out of
> single-build"), currently in linux-next and queued for v7.5, stops
> building scripts/mod/modpost as part of "make prepare". With such a
> kernel, kernel-build-artifacts lacks modpost and every external module
> build fails with:
>
>   No rule to make target '.../scripts/mod/modpost', needed by
> 'Module.symvers'.
>
> Add modules_prepare, the documented target for preparing external module
> builds, to the target list. It builds modpost on both old and new
> kernels.
>

This looks good to me.

I'll follow up with the tests and kernel-devsrc changes in the next day or
so.

Bruce



>
> Signed-off-by: Alexander Sverdlin <alexander.sverdlin@siemens.com>
> ---
> Changelog:
> v2:
> - added modules_prepare make target independently from  CONFIG_MODULES=3D=
y
> v1:
>
> https://lore.kernel.org/all/20261214150334.4057153-1-alexander.sverdlin@s=
iemens.com/
>
>  meta/recipes-kernel/make-mod-scripts/make-mod-scripts_1.0.bb | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/meta/recipes-kernel/make-mod-scripts/make-mod-scripts_1.0.bb
> b/meta/recipes-kernel/make-mod-scripts/make-mod-scripts_1.0.bb
> index 18768c1ec4..bc8397bf66 100644
> --- a/meta/recipes-kernel/make-mod-scripts/make-mod-scripts_1.0.bb
> +++ b/meta/recipes-kernel/make-mod-scripts/make-mod-scripts_1.0.bb
> @@ -32,7 +32,7 @@ export LOCALVERSION =3D "${KERNEL_LOCALVERSION}"
>  #
>  do_configure() {
>         unset CFLAGS CPPFLAGS CXXFLAGS LDFLAGS
> -       for t in prepare scripts_basic scripts; do
> +       for t in prepare scripts_basic scripts modules_prepare; do
>                 oe_runmake CC=3D"${KERNEL_CC}" LD=3D"${KERNEL_LD}" \
>                 AR=3D"${KERNEL_AR}" OBJCOPY=3D"${KERNEL_OBJCOPY}" \
>                 STRIP=3D"${KERNEL_STRIP}" \
> --
> 2.56.1
>
>

--=20
- Thou shalt not follow the NULL pointer, for chaos and madness await thee
at its end
- "Use the force Harry" - Gandalf, Star Trek II

--000000000000c2ad770662ae4b10
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div dir=3D"ltr"><div class=3D"gmail_default" style=3D"fon=
t-size:small"><br></div></div><br><div class=3D"gmail_quote gmail_quote_con=
tainer"><div dir=3D"ltr" class=3D"gmail_attr">On Tue, Dec 15, 2026 at 10:17=
=E2=80=AFAM A. Sverdlin &lt;<a href=3D"mailto:alexander.sverdlin@siemens.co=
m">alexander.sverdlin@siemens.com</a>&gt; wrote:<br></div><blockquote class=
=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rg=
b(204,204,204);padding-left:1ex">From: Alexander Sverdlin &lt;<a href=3D"ma=
ilto:alexander.sverdlin@siemens.com" target=3D"_blank">alexander.sverdlin@s=
iemens.com</a>&gt;<br>
<br>
No released kernel is affected; this prepares for Linux v7.5.<br>
<br>
Kbuild commit 1b9279a567d0 (&quot;kbuild: move scripts/mod target out of<br=
>
single-build&quot;), currently in linux-next and queued for v7.5, stops<br>
building scripts/mod/modpost as part of &quot;make prepare&quot;. With such=
 a<br>
kernel, kernel-build-artifacts lacks modpost and every external module<br>
build fails with:<br>
<br>
=C2=A0 No rule to make target &#39;.../scripts/mod/modpost&#39;, needed by =
&#39;Module.symvers&#39;.<br>
<br>
Add modules_prepare, the documented target for preparing external module<br=
>
builds, to the target list. It builds modpost on both old and new<br>
kernels.<br></blockquote><div><br></div><div><div class=3D"gmail_default" s=
tyle=3D"font-size:small">This looks good to me.</div><div class=3D"gmail_de=
fault" style=3D"font-size:small"><br></div><div class=3D"gmail_default" sty=
le=3D"font-size:small">I&#39;ll follow up with the tests and kernel-devsrc =
changes in the next day or so.</div><div class=3D"gmail_default" style=3D"f=
ont-size:small"><br></div><div class=3D"gmail_default" style=3D"font-size:s=
mall">Bruce</div><br></div><div>=C2=A0</div><blockquote class=3D"gmail_quot=
e" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204)=
;padding-left:1ex">
<br>
Signed-off-by: Alexander Sverdlin &lt;<a href=3D"mailto:alexander.sverdlin@=
siemens.com" target=3D"_blank">alexander.sverdlin@siemens.com</a>&gt;<br>
---<br>
Changelog:<br>
v2:<br>
- added modules_prepare make target independently from=C2=A0 CONFIG_MODULES=
=3Dy<br>
v1:<br>
<a href=3D"https://lore.kernel.org/all/20261214150334.4057153-1-alexander.s=
verdlin@siemens.com/" rel=3D"noreferrer" target=3D"_blank">https://lore.ker=
nel.org/all/20261214150334.4057153-1-alexander.sverdlin@siemens.com/</a><br=
>
<br>
=C2=A0meta/recipes-kernel/make-mod-scripts/<a href=3D"http://make-mod-scrip=
ts_1.0.bb" rel=3D"noreferrer" target=3D"_blank">make-mod-scripts_1.0.bb</a>=
 | 2 +-<br>
=C2=A01 file changed, 1 insertion(+), 1 deletion(-)<br>
<br>
diff --git a/meta/recipes-kernel/make-mod-scripts/<a href=3D"http://make-mo=
d-scripts_1.0.bb" rel=3D"noreferrer" target=3D"_blank">make-mod-scripts_1.0=
.bb</a> b/meta/recipes-kernel/make-mod-scripts/<a href=3D"http://make-mod-s=
cripts_1.0.bb" rel=3D"noreferrer" target=3D"_blank">make-mod-scripts_1.0.bb=
</a><br>
index 18768c1ec4..bc8397bf66 100644<br>
--- a/meta/recipes-kernel/make-mod-scripts/<a href=3D"http://make-mod-scrip=
ts_1.0.bb" rel=3D"noreferrer" target=3D"_blank">make-mod-scripts_1.0.bb</a>=
<br>
+++ b/meta/recipes-kernel/make-mod-scripts/<a href=3D"http://make-mod-scrip=
ts_1.0.bb" rel=3D"noreferrer" target=3D"_blank">make-mod-scripts_1.0.bb</a>=
<br>
@@ -32,7 +32,7 @@ export LOCALVERSION =3D &quot;${KERNEL_LOCALVERSION}&quot=
;<br>
=C2=A0#<br>
=C2=A0do_configure() {<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 unset CFLAGS CPPFLAGS CXXFLAGS LDFLAGS<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0for t in prepare scripts_basic scripts; do<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0for t in prepare scripts_basic scripts modules_=
prepare; do<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 oe_runmake CC=3D&qu=
ot;${KERNEL_CC}&quot; LD=3D&quot;${KERNEL_LD}&quot; \<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 AR=3D&quot;${KERNEL=
_AR}&quot; OBJCOPY=3D&quot;${KERNEL_OBJCOPY}&quot; \<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 STRIP=3D&quot;${KER=
NEL_STRIP}&quot; \<br>
-- <br>
2.56.1<br>
<br>
</blockquote></div><div><br clear=3D"all"></div><div><br></div><span class=
=3D"gmail_signature_prefix">-- </span><br><div dir=3D"ltr" class=3D"gmail_s=
ignature">- Thou shalt not follow the NULL pointer, for chaos and madness a=
wait thee at its end<br>- &quot;Use the force Harry&quot; - Gandalf, Star T=
rek II<br><br></div></div>

--000000000000c2ad770662ae4b10--
