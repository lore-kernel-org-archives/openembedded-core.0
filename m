Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.71172.1797927652434536465
 for <openembedded-core@lists.openembedded.org>;
 Tue, 22 Dec 2026 00:20:52 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=UkcTM/C7;
 spf=pass (domain: gmail.com, ip: 74.125.82.175, mailfrom: ragaprasanth@gmail.com)
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-38acbc73b74so967009eec.0
        for <openembedded-core@lists.openembedded.org>; Tue, 22 Dec 2026 00:20:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797927652; cv=none;
        d=google.com; s=arc-20260327;
        b=hgKRwGYAqcACevFuhLPb1ITx++RtHDV1u4TZFahbgc306QoxdXoTIgue+aBbXQGqWC
         c5p50Rxj/CWzrpWd82ansqcYFuS6/ZrYrjkMocZ8DfigqQc75HxnaJkqTdkiQBKxSclN
         pItVSVSzUhL7XuqyL1tj5kujkFANFqVBSXXBYPzorcsY5PmBNRzUnKDr6JpSQ7/IElli
         XLom7Zcn/m0LbhCsxDf5lnlYy31mHnLOn9192x0GN+CdP3njyCph1annpOJU/+H5eYIF
         OVKxPukc3ikW+s9/9yg4KLG7QPZWNAVc50wFt/YymEjljmEnKln3dJTInbfALvGEjcM/
         /p6g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=O4CKJZxMgtzc7ej59fooEDTia+4aUXWQDf+5whiDzm8=;
        fh=o+/xkHdvcZat8bTNo9F5aQfR2JTnLRY8oRYr4FmVHSI=;
        b=MhUrt5Wm9zf0U0s85iqrTHhA5NS0PO3i2q5wqXGg2TGi1vvIntUCzzdwsBJzlhy6My
         B9+/8ucnfSTERC6s1/bo0t2gu/X+xvPfAnRRQggb+Z5d99ZJ47tP0mWnD6GkQ5AeJSU0
         53NLKM1J0F1PbdyV7UXDQFeuFlGkKJ81gYvQDQxFpaGEpqsONmD6yeupKFIzoKF0pRmD
         iDLP80jf9vWJKXP6gBiwhF7UOQ2fv82HL63j2xui59cFWJFXD52TJntJBEceSNVr5GRq
         DllDwPT71bscZJGsgAtv+hANcXnvaltobEhW/EGW5urf/5nZ8nh1OWLeLOLbSqcE0MR4
         vy8Q==;
        darn=lists.openembedded.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797927652; x=1798532452; darn=lists.openembedded.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=O4CKJZxMgtzc7ej59fooEDTia+4aUXWQDf+5whiDzm8=;
        b=UkcTM/C7pFIxDjZrxg2CmjewfvI66jOL3GIUTnbnFV3lQ2WJON/ljYjD1snLFawCAU
         AkUuLqL0Qc51QHP4MaBGaO+050i6EoXy7nEPAuVj5vr4OszG9pnJpYF4ug1uT4Z85QYf
         X16aylqPie9NbpzJBgqvTmmA4HVS231rOtf4RAjUGHjAh8V+07Ut9FYXU3MtRlm4mEWH
         71SFkU1Z2yb7924DbxBXhMl1Qn3pmDKZxjBVS0gsVJUz4VxE5FlvHCbuV3Wd2G1XieKq
         2+bpm5QUoiy4gPtK/37U1grNJvJCIZMcI96ss6eKebg+fdN+s6KPAzOGlTKMEZy4RVIV
         4t4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797927652; x=1798532452;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=O4CKJZxMgtzc7ej59fooEDTia+4aUXWQDf+5whiDzm8=;
        b=L2WFNHOcSMQLqqyRpRIh8ABBWhk6WMagllRYce2DLzYJLt8A8nd+DwMcYveH3T8pka
         sN1bObxBUnihBGnlxdilSdxBkgGWFK4nP6E6J87UgD7adqlYk0ncrNW+NNCjRWSB8FxH
         dUEJHyON7Ryqm5uYUxWjE6vgFGzNwrO7cxcv7mUj5LydkLwyFafzNSceogvUunzWNYv6
         /z217ju2mIp6zyul3qO+ly/DDQ/kuYXXMisW410xzRofkoPGsABs2AGpMCIbznQ7S5WW
         jfzs2rCllVWDYHiav6OMn0IWkD5LL5E8eItSeoA6VCrO5tPRNkIg7d6OtWDi+pLNcwG5
         IBtg==
X-Forwarded-Encrypted: i=1; AL+hErGzZwOesBw7C13LU7h0U48Ybt7PCmsxBz6+DjsjbAHdl8H6QxVQduwFnNZoLIHMbUlWxB0HUdLvbvVRwi8G1DHmjA==@lists.openembedded.org
X-Gm-Message-State: AB4q+uHhYSkwvJsEO687qZmuiJCi13VKk5+/coybjS5FEDzl6Udc1M7b
	ifvuEICe/OLUb8/stA712Kep9eg/evAvBmtG0pPIcR1ggi5nd3Vd851kaLN2PNT/Nn0qAvw7sxI
	zYBfsgc+7SPidTpqqg33nYxOyjtuzE34=
X-Gm-Gg: AZFdTZcGmIf8lwdzx9GonERUD3wvo5xcNXsihwAcMh9uUP5Cb65mcgoyS+70Lr6vRP9
	dNMndpEYFFA6YUWEnBAgt/+REnFrNwhR6KB5rLEiawhGplVR8R2POX41lisK/LWdeGKNM88R+10
	Phwhx57Tg44eY+UfcBH8b/cEBrdUqtfCiGg04GkJ9UpezAhpzsC/yu/feYNapxQmkaaWR5JdQcH
	ONWri674tvw9s1Ij+6Bg0wYOz3zOfk112WXQQcxcsXzn5xYrKXfQaVvy2tUqvfimOObAEpdyi/A
	sb1kJBOSD/oGmJ/NVQ1ezQethY4wLp5PqkH8z5s6Q2cMcyyxGlrfP6lMsFIPiPxYw51GsNeN2NQ
	IGTG4fXFMseUKVRqTPX8TyhiI7UVBSu6DdoX2ZH4WeXFUWekAw5iYH6Q0D+6Ie4RH8QKOeh1kEY
	QPo9IiWw==
X-Received: by 2002:a05:7300:7b8a:b0:386:9e9c:867 with SMTP id
 5a478bee46e88-38b2795e64dmr2059472eec.10.1797927651246; Tue, 22 Dec 2026
 00:20:51 -0800 (PST)
MIME-Version: 1.0
References: <20261214101510.2897156-1-c137.marques@gmail.com> <DNQGUS8EUHJI.2MTFB5MP8O1H6@smile.fr>
In-Reply-To: <DNQGUS8EUHJI.2MTFB5MP8O1H6@smile.fr>
From: Prasanth R <ragaprasanth@gmail.com>
Date: Tue, 22 Dec 2026 17:20:14 +0900
X-Gm-Features: Aa3M54o12ARnT1VFZ8yjb74F4i8GfkRQp4sngZVoiGAGZyntoLaunmla-eOaRao
Message-ID: <CAG7eodG+mjv9N9+sizH53c+e9dzgs-X7pjmDYewxH2O5eF9OHA@mail.gmail.com>
Subject: Re: [blacksail][PATCH] spdx30_tasks: include the SDK target packages
 in the SDK SBOM
To: Yoann Congal <yoann.congal@smile.fr>
Cc: Alexandre Marques <c137.marques@gmail.com>, openembedded-core@lists.openembedded.org, 
	Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>, 
	Richard Purdie <richard.purdie@linuxfoundation.org>
Content-Type: multipart/alternative; boundary="000000000000fc0534066334a6ca"
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 22 Dec 2026 08:20:53 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253554

--000000000000fc0534066334a6ca
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Yoann,

Agreed, that keeps existing tools working.

@Alexandre, will you send v2, or shall I?

Thanks,
Prasanth R

On Mon, Dec 21, 2026 at 11:05=E2=80=AFPM Yoann Congal <yoann.congal@smile.f=
r> wrote:

> On Mon Dec 14, 2026 at 11:15 AM CET, Alexandre Marques wrote:
> > From: Prasanth R <ragaprasanth@gmail.com>
> >
> > The SDK target and host parts both write sdk-rootfs.spdx.json. The host
> > part runs last and overwrites the target one, so the SDK SBOM lists the
> > nativesdk packages but none of the target sysroot packages.
> >
> > Write separate target and host documents, with their own build IDs, and
> > include both in the SDK SBOM.
> >
> > SPDX 2.2 wrote separate host and target SBOMs, so this was lost when
> > the SDK SBOM moved to SPDX 3.0.
> >
> > AI-Generated: Uses Claude
> > Signed-off-by: Prasanth R <prasanth.r@lineo.co.jp>
> > Signed-off-by: Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com=
>
> > Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
> > (cherry picked from commit 06452702d0694c13534555e7097a772641c39f19)
> > Signed-off-by: Alexandre Marques <c137.marques@gmail.com>
> > ---
> > As requested in the review of the wrynose series [1], this backports
> > patch 1/2 to blacksail. Patch 2/2 (a67f44021f, "spdx30_tasks: fix
> > missing SPDX runtime dependencies") is already in blacksail, so only
> > this one is needed.
> >
> > The cherry-pick applies cleanly. Tested on top of blacksail
> > (28fa337f90) by building the core-image-minimal SDK for qemux86-64
> > with and without the patch and comparing the SBOMs: 458 packages,
> > 20971 files and 51 vulnerabilities added, the nativesdk packages
> > unchanged, and the sdk-rootfs build split into sdk-rootfs-host and
> > sdk-rootfs-target.
> >
> > oe-selftest -r spdx passes.
> >
> > [1] https://patchwork.yoctoproject.org/comment/44183/
> >
> >  meta/lib/oe/spdx30_tasks.py | 34 ++++++++++++++++++++++------------
> >  1 file changed, 22 insertions(+), 12 deletions(-)
>
> Hello,
>
> I have a small doubt about the stability with this patch: The missing
> SBOM target components is a problem worth fixing IMHO but this patch does
> change the build-id: it changes from "sdk-rootfs" to "sdk-rootfs-target"
> and "sdk-rootfs-host". Tooling expecting "sdk-rootfs" would break.
>
> Can we adapt the fix a little to put "sdk-rootfs-host" in "sdk-rootfs"
> and add "sdk-rootfs-target". This way tooling expecting "sdk-rootfs"
> wouldn't even notice the difference but "sdk-rootfs-target" would be
> available if needed. If you want to go this way, this trick should be
> explained in both the commit message and the code.
>
> Thanks,
> --
> Yoann Congal
> Smile ECS
>
>

--000000000000fc0534066334a6ca
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><p dir=3D"ltr">Hi Yoann,</p>
<p dir=3D"ltr">Agreed, that keeps existing tools working.=C2=A0</p><p dir=
=3D"ltr">@Alexandre, will you send v2, or shall I?=C2=A0</p>
<p dir=3D"ltr">Thanks,<br>Prasanth R</p></div><br><div class=3D"gmail_quote=
 gmail_quote_container"><div dir=3D"ltr" class=3D"gmail_attr">On Mon, Dec 2=
1, 2026 at 11:05=E2=80=AFPM Yoann Congal &lt;<a href=3D"mailto:yoann.congal=
@smile.fr">yoann.congal@smile.fr</a>&gt; wrote:<br></div><blockquote class=
=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rg=
b(204,204,204);padding-left:1ex">On Mon Dec 14, 2026 at 11:15 AM CET, Alexa=
ndre Marques wrote:<br>
&gt; From: Prasanth R &lt;<a href=3D"mailto:ragaprasanth@gmail.com" target=
=3D"_blank">ragaprasanth@gmail.com</a>&gt;<br>
&gt;<br>
&gt; The SDK target and host parts both write sdk-rootfs.spdx.json. The hos=
t<br>
&gt; part runs last and overwrites the target one, so the SDK SBOM lists th=
e<br>
&gt; nativesdk packages but none of the target sysroot packages.<br>
&gt;<br>
&gt; Write separate target and host documents, with their own build IDs, an=
d<br>
&gt; include both in the SDK SBOM.<br>
&gt;<br>
&gt; SPDX 2.2 wrote separate host and target SBOMs, so this was lost when<b=
r>
&gt; the SDK SBOM moved to SPDX 3.0.<br>
&gt;<br>
&gt; AI-Generated: Uses Claude<br>
&gt; Signed-off-by: Prasanth R &lt;<a href=3D"mailto:prasanth.r@lineo.co.jp=
" target=3D"_blank">prasanth.r@lineo.co.jp</a>&gt;<br>
&gt; Signed-off-by: Mathieu Dubois-Briand &lt;<a href=3D"mailto:mathieu.dub=
ois-briand@bootlin.com" target=3D"_blank">mathieu.dubois-briand@bootlin.com=
</a>&gt;<br>
&gt; Signed-off-by: Richard Purdie &lt;<a href=3D"mailto:richard.purdie@lin=
uxfoundation.org" target=3D"_blank">richard.purdie@linuxfoundation.org</a>&=
gt;<br>
&gt; (cherry picked from commit 06452702d0694c13534555e7097a772641c39f19)<b=
r>
&gt; Signed-off-by: Alexandre Marques &lt;<a href=3D"mailto:c137.marques@gm=
ail.com" target=3D"_blank">c137.marques@gmail.com</a>&gt;<br>
&gt; ---<br>
&gt; As requested in the review of the wrynose series [1], this backports<b=
r>
&gt; patch 1/2 to blacksail. Patch 2/2 (a67f44021f, &quot;spdx30_tasks: fix=
<br>
&gt; missing SPDX runtime dependencies&quot;) is already in blacksail, so o=
nly<br>
&gt; this one is needed.<br>
&gt;<br>
&gt; The cherry-pick applies cleanly. Tested on top of blacksail<br>
&gt; (28fa337f90) by building the core-image-minimal SDK for qemux86-64<br>
&gt; with and without the patch and comparing the SBOMs: 458 packages,<br>
&gt; 20971 files and 51 vulnerabilities added, the nativesdk packages<br>
&gt; unchanged, and the sdk-rootfs build split into sdk-rootfs-host and<br>
&gt; sdk-rootfs-target.<br>
&gt;<br>
&gt; oe-selftest -r spdx passes.<br>
&gt;<br>
&gt; [1] <a href=3D"https://patchwork.yoctoproject.org/comment/44183/" rel=
=3D"noreferrer" target=3D"_blank">https://patchwork.yoctoproject.org/commen=
t/44183/</a><br>
&gt;<br>
&gt;=C2=A0 meta/lib/oe/spdx30_tasks.py | 34 ++++++++++++++++++++++---------=
---<br>
&gt;=C2=A0 1 file changed, 22 insertions(+), 12 deletions(-)<br>
<br>
Hello,<br>
<br>
I have a small doubt about the stability with this patch: The missing<br>
SBOM target components is a problem worth fixing IMHO but this patch does<b=
r>
change the build-id: it changes from &quot;sdk-rootfs&quot; to &quot;sdk-ro=
otfs-target&quot;<br>
and &quot;sdk-rootfs-host&quot;. Tooling expecting &quot;sdk-rootfs&quot; w=
ould break.<br>
<br>
Can we adapt the fix a little to put &quot;sdk-rootfs-host&quot; in &quot;s=
dk-rootfs&quot;<br>
and add &quot;sdk-rootfs-target&quot;. This way tooling expecting &quot;sdk=
-rootfs&quot;<br>
wouldn&#39;t even notice the difference but &quot;sdk-rootfs-target&quot; w=
ould be<br>
available if needed. If you want to go this way, this trick should be<br>
explained in both the commit message and the code.<br>
<br>
Thanks,<br>
-- <br>
Yoann Congal<br>
Smile ECS<br>
<br>
</blockquote></div>

--000000000000fc0534066334a6ca--
