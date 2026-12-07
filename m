Received: from mail-qt1-f171.google.com (mail-qt1-f171.google.com [209.85.160.171])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.15353.1796647604043993259
 for <openembedded-core@lists.openembedded.org>;
 Mon, 07 Dec 2026 04:46:44 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=E9S2a7vW;
 spf=pass (domain: gmail.com, ip: 209.85.160.171, mailfrom: alex.kanavin@gmail.com)
Received: by mail-qt1-f171.google.com with SMTP id d75a77b69052e-55c48582654so31154561cf.0
        for <openembedded-core@lists.openembedded.org>; Mon, 07 Dec 2026 04:46:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796647603; cv=none;
        d=google.com; s=arc-20260327;
        b=afATvq37/tusqrNjDeP1fi6DvbRB+uzEVBMNfVDS4yrhzJhLEiCnvuyU6f6+g8LhWD
         14NLJnE2WVfGq8bsElnErX+Jx4l8heYSL6f1+6uRr7fNILZHVHPDnloaJvUX7o6SpQnf
         KGpF8iz5IpmESNls+yZph3dfwUwU9TnzWf0JzX8OVpq5HzzpsFvLS4yo4lJKvC0AbvtH
         2U+jrx/eY0ujBL82S8PhHLkv7XfS60ZAU7cqDSlZh98SvKV/mIoTQNbDHgOjFCS6PJuB
         fvfPVsCjnEEkaXdmgq7AFKlmtWdldBShCnHk78c15UcGWmUpEo0ZTdnto5sp2QMR2+rt
         hZbA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=Qt4ainlI8sjij/7DB+nNSQEwKpq8uscHOu0K2fbEmow=;
        fh=aIQIyV84NNnjzkudt+L7EuzF7ZyGtpkmes4hwapSGkE=;
        b=NEXDg/8om3WgBMAEJi2j6u1YWYsrHI4ndr2Ot75r3G+6Df26SLad8bFFD6FDjODTzN
         uFgOtiG2/pFN9MhFFDimokES5Gq551Z9FP41Akps4vqmq/AOftsZMj3Aw+73ojGghmXn
         5gJ+Ke3Z5wUWFAqWHBCGdVQarZh68LCKo008TA06pzFcgl9AJu+MakuntRI2gf0SOR/o
         Cv8LKKGW04Bybt5KRYtw2OJGrd6c3XBuVNgovhkzmLCnLSH474x1gG7zZ1V1O8Hw8uX4
         ovXVd3vefcfO0YuLxUusqDkkAX7jIL9CsYATWd+1vZqsMShW5dDxcSb0V8V9BKlhjjzS
         i/pg==;
        darn=lists.openembedded.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796647603; x=1797252403; darn=lists.openembedded.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Qt4ainlI8sjij/7DB+nNSQEwKpq8uscHOu0K2fbEmow=;
        b=E9S2a7vWK+vTO4Gvf4AntgCwFVhtdJwtEY+cRhGU+ml2P6hAzDp+cGMPhWsq1ksq+C
         gWP7/8s4mI351agczYTQ/R74SXSO9kHEza6pwUjuEvI1/B2REoMsd6XF2O3uhUBd0HjO
         bXhfT8wmPyTUjwwPsIBN3ad2kSPS1U3FeiLm1VrzbHUzDBlXlIk3h+GCsMO/McbaBjUs
         nvgmdzhZ5fGcxf61JHwp9shfeiMcw9qVx/C1yIHiX1mqko8eLYtinUpMXDcnz1NEdVYc
         kSj+By6Gj4JAEaOhxostN8TKscGwnzm4XkdVgs0f9NKqQ/z8ZBxScGLyuCxnfdWep+bn
         vE5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796647603; x=1797252403;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Qt4ainlI8sjij/7DB+nNSQEwKpq8uscHOu0K2fbEmow=;
        b=A2SsVEG7lYUTb/pdQ39V8fAIE4i2YZRH8WQzeCc311EQ8YQEMh4g+XVL7fWYKn+2BS
         UNlY+K8Fdpw8PaG/qp7H8BL1xAhUhhlB0HPSkpPLUEc5AEiBoHiUwdyAdq8Awmlhhfet
         LFv27NlgvqMtRMJmnaCsIokuNhcZM/PRxCuADUlNGgBJf/tPZfF4Qt/rELm/E5oUppAe
         0Q6JKJuhr0mAIQp4OYefSYc1S/xbHrtPs7EweQF6RbiKuwwQ2HxuH06PXD73pOpMkDwD
         EiOZdUIlHMb0YjqAEmtQEv8yUl17vzb4AvfbdfrehjE3IKGk1SbCry5N3m/eHBXgLr+S
         Ow4Q==
X-Gm-Message-State: APuU4Z/63hysG+UvXlAfS7JvBxBqRuY5nZUouJxnHBxY1Pw+vMQQHCCC
	6CmwVEv5pV48enPxqg2W6+Aubas4b+6EN9SCwTv8p6cJjvdoRz6RtIROIh+XMEbPFHZv28FDS26
	XW8tfh/2DTelb6DISl+fkxYx+70JrQunShA==
X-Gm-Gg: AZFdTZcIpDRhW69kphwiirHzDGQOQnm+mmLXbOi6fDA3HzhcsHw5Suzth4wYhjp1Udj
	QaaIAS9UnlOjILeD53onaHITWvOIgBs5/9W1iWL1b1xbc3R3OVE8q+QS2qpJQSc2vVQpwMbaKDA
	+SaQZ+evT3o+afSWbM2/gLf9GBLKJVvHAL0FhcA78Vcn5z9YyzeCK+z6GXGl0ZqPNVE3IaEwNye
	+goCIWckHe6tQy0GHSnaXegw496GWI9JCwnRRCecddqrkcU3SJrbEXhDbVbleke9nYO77JRmeQA
	AwB+6MU3PYkBAosuY1SaLY+kVlNXIGVFu/T5o5bFwl9/jWgYl1Iu2ESqy4ebtLiUaySsw3h7N74
	SW+eF6IKF6L0uh/3x2XtJdfhRiaWo38U5U0zNHirEpGxwNSTh4mjznKl+L3wveUw60KnsuRXbk1
	M6d28hmhbnf5SZPCVo
X-Received: by 2002:a05:622a:1f14:b0:55d:2e93:ffad with SMTP id
 d75a77b69052e-55e38d62119mr136023991cf.37.1796647603109; Mon, 07 Dec 2026
 04:46:43 -0800 (PST)
MIME-Version: 1.0
References: <20261207083945.1297612-1-UpStream_IP-SK@bmwtechworks.in>
In-Reply-To: <20261207083945.1297612-1-UpStream_IP-SK@bmwtechworks.in>
From: Alexander Kanavin <alex.kanavin@gmail.com>
Date: Mon, 7 Dec 2026 13:46:31 +0100
X-Gm-Features: Aa3M54oiX8ux1oGN4d3WHm2aMT5mPwPsJZYlDQxjAoMNMtOnC3BsSr2p8SUsVgw
Message-ID: <CANNYZj-g+4b71S6pOdkHnndhnJBqsM07vh6gCbCC8DFSPOcPHQ@mail.gmail.com>
Subject: Re: [oe-core][wrynose][PATCHv3] alsa-lib: Add ptest
To: UpStream_IP-SK@bmwtechworks.in
Cc: openembedded-core@lists.openembedded.org, 
	Sana Kazi <Kazi.S@bmwtechworks.in>
Content-Type: multipart/alternative; boundary="0000000000002b850606620a9e88"
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 07 Dec 2026 12:46:47 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252195

--0000000000002b850606620a9e88
Content-Type: text/plain; charset="UTF-8"

On Mon, 7 Dec 2026 at 10:00, Sana Kazi via openembedded-core
<UpStream_IP-SK=bmwtechworks.in@lists.openembedded.org> wrote:

> +ALSA_LIB_PTESTS = "test/control test/client_event_filter test/lsb/config
> test/lsb/midi_event"
> +
> +do_compile_ptest() {
> +    for t in ${ALSA_LIB_PTESTS}
> +    do
> +        oe_runmake -C ${B}/$(dirname $t) AM_CPPFLAGS="-I${S}/include"
> $(basename $t)
> +    done
> +}


It's better to avoid hardcoding the list of tests in the recipe, and obtain
them directly from upstream source, for example with makefile-getvar. There
are examples in oe-core, can you please look into it?

Alex

--0000000000002b850606620a9e88
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div class=3D"gmail_quote gmail_quote_container"><div dir=
=3D"ltr" class=3D"gmail_attr">On Mon, 7 Dec 2026 at 10:00, Sana Kazi via op=
enembedded-core &lt;UpStream_IP-SK=3D<a href=3D"mailto:bmwtechworks.in@list=
s.openembedded.org">bmwtechworks.in@lists.openembedded.org</a>&gt; wrote:<b=
r></div><blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex=
;border-left:1px solid rgb(204,204,204);padding-left:1ex">+ALSA_LIB_PTESTS =
=3D &quot;test/control test/client_event_filter test/lsb/config test/lsb/mi=
di_event&quot;<br>
+<br>
+do_compile_ptest() {<br>
+=C2=A0 =C2=A0 for t in ${ALSA_LIB_PTESTS}<br>
+=C2=A0 =C2=A0 do<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 oe_runmake -C ${B}/$(dirname $t) AM_CPPFLAGS=
=3D&quot;-I${S}/include&quot; $(basename $t)<br>
+=C2=A0 =C2=A0 done<br>
+}</blockquote><div><br></div><div>It&#39;s better to avoid hardcoding the =
list of tests in the recipe, and obtain them directly from upstream source,=
 for example with makefile-getvar. There are examples in oe-core, can you p=
lease look into it?</div><div><br></div><div>Alex</div></div></div>

--0000000000002b850606620a9e88--
