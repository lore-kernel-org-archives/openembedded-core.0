Received: from mail-qt1-f181.google.com (mail-qt1-f181.google.com [209.85.160.181])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.3888.1796757527066900072
 for <openembedded-core@lists.openembedded.org>;
 Tue, 08 Dec 2026 11:18:47 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=vceQxkYC;
 spf=pass (domain: gmail.com, ip: 209.85.160.181, mailfrom: alex.kanavin@gmail.com)
Received: by mail-qt1-f181.google.com with SMTP id d75a77b69052e-53664b4860bso1065451cf.1
        for <openembedded-core@lists.openembedded.org>; Tue, 08 Dec 2026 11:18:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796757526; cv=none;
        d=google.com; s=arc-20260327;
        b=O4j3H1s3bjMYtMVULwl5Lktq03ZyuVlCdqzgh5ASxIVFVvK236hG8brmHlD77M3CQD
         +FP7yym3WF5DZdeu8e7LXRSEOe8tIxR8wqpPgKcBoxzmBQOt4W7ReTuagyIKMn/bTdbM
         cRlFl0dQvntvliba+r0bSALH9EvCIYx5gIFVYXQlmCwvUztROa3PYDb7Eir8iF+cHQiL
         tX5lfXwiZLKBmXSd4VwgrOzHSBcXujoQx5rlWABuZefBlEjqtGeM4jDzqmiW722ndwr0
         Ob8RAXtq+Gdq3KBsJzS0mZNF8KDac9GFw3J+EvSbkiYma0UTfI7BSt4bnBrOXp/oYAJD
         hL4Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=fHMjRO1LIUpL/O4i025Vtvfurp/0J/Mf3yUsKRoZ6Gc=;
        fh=ORCyjKiKkKQe4DD1v73GcetMaOmt3zSY4iiheo46GbQ=;
        b=ZEjLKgtegdBpA0thupvr67Xp1AFNrobLJ1+1lIC+UzlNgwdg7uft0t2+9iaBk5+A88
         E5VUcmwOQxk8+GNKhykzn3MJcnJ5w5kN9kpSJdO4rw6LpXjYnO6Lj4qOJCpzrCFikG26
         9AwuwzzwyTxiXplACkCKFZI3JKcwfekWUNmR8thKcrFiGoXlnNYYGkBpHwKnHa6VRBKo
         NdEVfmMz2lqMNub1mdwTeWA2a/0hPZKGQM2yx0/nKA84lVhCNaT3GvTmZvFMK/86+fxQ
         C64n/Q9YCpdR5C5UDN9F+XxoMER+5c3gMolZOdrXfCRKewPDVWzfHZzaGX5H3SdVYtee
         eFIw==;
        darn=lists.openembedded.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796757526; x=1797362326; darn=lists.openembedded.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fHMjRO1LIUpL/O4i025Vtvfurp/0J/Mf3yUsKRoZ6Gc=;
        b=vceQxkYCNa95mbCpLY0FRDJDeuGx/o6zBLP8hmic4j+efjgSCJ0XPhx+N0QuaZpB8c
         WmF+K871HzNbcHw/83Blwq59rmyaT/Wvg4CKG3pk/uz1gRx234mEcykARGaqrhJQ79NR
         K15wJwsh6tUC1E5Ogrv5NOGh/jV85Uu0xlm2iGnfmQs8SqYwb0luxVFd5oJpqUEVkIO5
         OZJTdV+cngmzeVr67rEQXV3zPEQqmnw2i2isAc4PwxehA63SvQRXw4erlW4XE8sahhIx
         qrYwgzlBdB9XTHMO94FHTTEV3UT6hCKX6zXeegs1PjKIK8KPPw/5r17yGX8w5w17PS2G
         MBhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796757526; x=1797362326;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=fHMjRO1LIUpL/O4i025Vtvfurp/0J/Mf3yUsKRoZ6Gc=;
        b=R5p0b2XKmf+N3YCaOjdqxVjuo+K0IabZDnRMrAWtOvGNH8YylNXjgosLV565//Caj6
         oRCMsTprZWSqCQV+0wLeAmB4xcMU8RMdYtdYmQ/5IFgVcfA3tPYNHYrigS+DArbVfckB
         Bo8KFcBrwQoPO0K2fgcCgYXZzDZmWO9Zb4eRIR8OV+6HqscvDHDprzrlxz3+KpBiCoK0
         qc9Odh+UIHG4yOubV8g/nS/6W4lUAxDI/x6AWKAW/KN5xNLpAitDsAi4D82qh8Y3ebIM
         VsUpdq/XAoV73qGfEHTadQyO0ku+1Cq47pKYa7Xue0c9NItNL9fSM79h09KoBw3VYTHB
         s4uQ==
X-Forwarded-Encrypted: i=1; AL+hErEo0U88sQXWyxV9SISSoOFJIs6MkN8ckyhQxRh/68ZTNtjCQLfmzfGU3ur32QJxZ/oRDNTwWS+nm+8yF6rCxRy1NA==@lists.openembedded.org
X-Gm-Message-State: APuU4Z/y/BMcXkCB5lnhrpJ10qDwm6OruU9S+P+ouH/iGhIvt6iyU1EF
	r46jfDjOVkDzyhla8dGtct3Rwmu79RDQ9SfyWpkEKEjQywXFS5zmlKJp92byVmJx2PWPA8a49ru
	xvkPGf+e5KcWEqauf9pncuX7iCx0lMPE=
X-Gm-Gg: AZFdTZcbxJFkEezno5jr0JTIlSbq3/z9YfnMzOBre8CWD+JuOFM9hBi//51AIz26Oaa
	wZVAFaEcDXDCLECS5GSdhc9en8CVLpQA0zE0yYSa3IaicO5Y5aaDntulD9EysWb8rh3qEWXELRb
	+Oa2ey+VmqDGplprvnlbKl/A617nE+49ueTkui91tlSmK3T5tE+F7GSp7YLvw0wbLkSBlJC15wV
	vUnPP2jFi+epotGrTHs+6SzPwPhQ7aE84zp0G2n86gwcq+rX37eWQj0zVDoIaVbyH2kinqKGLmL
	9FUvV+HTu1gZQ8LTqwHLamVycOIhseNg6TDRQNItr/2s2A7gN9iqB5X5lkRznA8l8FtxnEpJ03+
	Qyg+FHKL8ZH4BhXY67rCP76jHSrULk5DyyyXRLl6RQpkTlIaL2AljtisJKqukr7ZnDpvpDVvj
X-Received: by 2002:a05:622a:4296:b0:536:55c7:a1d7 with SMTP id
 d75a77b69052e-55e7da7515emr566581cf.54.1796757525993; Tue, 08 Dec 2026
 11:18:45 -0800 (PST)
MIME-Version: 1.0
References: <20261208112600.18869-1-jaipaul.cheernam@est.tech>
 <20261208112600.18869-25-jaipaul.cheernam@est.tech> <18EF5D0801233D6D.383940@lists.openembedded.org>
In-Reply-To: <18EF5D0801233D6D.383940@lists.openembedded.org>
From: Alexander Kanavin <alex.kanavin@gmail.com>
Date: Tue, 8 Dec 2026 20:18:34 +0100
X-Gm-Features: Aa3M54q5oMOVxI73omqR8NMGcaJe-38yj5SUElv7afKsuLeDhxa-h1RMQ-B2tg4
Message-ID: <CANNYZj9potDwT98qOrRz_5=MhN=Ktd8RWy1=OxTT2oWmYzG79Q@mail.gmail.com>
Subject: Re: [OE-core] [PATCH 24/30] gawk: upgrade 5.4.1 -> 5.4.2
To: alex.kanavin@gmail.com
Cc: jaipaul.cheernam@est.tech, openembedded-core@lists.openembedded.org
Content-Type: multipart/alternative; boundary="000000000000159dfe06622436c4"
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 08 Dec 2026 19:18:47 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252303

--000000000000159dfe06622436c4
Content-Type: text/plain; charset="UTF-8"

On Tue, 8 Dec 2026 at 20:11, Alexander Kanavin via openembedded-core
<alex.kanavin=gmail.com@lists.openembedded.org> wrote:

> This version update needs a few additional tweaks to avoid ptest failures,
> feel free to copy-paste from my gawk update patch in
> https://git.openembedded.org/openembedded-core-contrib/log/?h=akanavin/package-version-updates
> (or use that as guidance to come up with better fixes that don't just skip
> the failing tests)
>

There's of course a considerable overlap between that branch and your
patchset. I'll wait until yours merges, then rebase and send any leftovers.
It's the typical 'Alex rollup' that I do a couple times a year to catch up
on any version updates that fell through the cracks.

Alex

--000000000000159dfe06622436c4
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div class=3D"gmail_quote gmail_quote_container"><div dir=
=3D"ltr" class=3D"gmail_attr">On Tue, 8 Dec 2026 at 20:11, Alexander Kanavi=
n via openembedded-core &lt;alex.kanavin=3D<a href=3D"mailto:gmail.com@list=
s.openembedded.org">gmail.com@lists.openembedded.org</a>&gt; wrote:</div><b=
lockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-le=
ft:1px solid rgb(204,204,204);padding-left:1ex"><div dir=3D"ltr"><div class=
=3D"gmail_quote"><div>This version update needs a few additional tweaks to =
avoid ptest failures, feel free to copy-paste from my gawk update patch in=
=C2=A0<a href=3D"https://git.openembedded.org/openembedded-core-contrib/log=
/?h=3Dakanavin/package-version-updates" target=3D"_blank">https://git.opene=
mbedded.org/openembedded-core-contrib/log/?h=3Dakanavin/package-version-upd=
ates</a></div><div>(or use that as guidance to come up with better fixes th=
at don&#39;t just skip the failing tests)</div></div></div></blockquote><di=
v><br></div><div>There&#39;s of course a considerable overlap between that =
branch and your patchset. I&#39;ll wait until yours merges, then rebase and=
 send any leftovers. It&#39;s the typical &#39;Alex rollup&#39; that I do a=
 couple times a year to catch up on any version updates that fell through t=
he cracks.</div><div><br></div><div>Alex=C2=A0</div></div></div>

--000000000000159dfe06622436c4--
