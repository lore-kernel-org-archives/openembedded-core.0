Received: from mail-qt1-f175.google.com (mail-qt1-f175.google.com [209.85.160.175])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.10554.1795943256191198458
 for <openembedded-core@lists.openembedded.org>;
 Sun, 29 Nov 2026 01:07:36 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=a0DkSBox;
 spf=pass (domain: gmail.com, ip: 209.85.160.175, mailfrom: alex.kanavin@gmail.com)
Received: by mail-qt1-f175.google.com with SMTP id d75a77b69052e-55d2b4a99d4so91451591cf.1
        for <openembedded-core@lists.openembedded.org>; Sun, 29 Nov 2026 01:07:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795943255; cv=none;
        d=google.com; s=arc-20260327;
        b=iPUdA3lFLr8S9a4elYjGiznCozcxRhVQ+KUDLvTGbdmSp8NB3tz4AFMO62aI4XqW+E
         aFUtONqUYvHK8Y/rrSXHnrdd36ROKgnD5mB24Fn9x+hFEFUoaMvqszQFCXuViot4X2j0
         aqp5Nz6AxhfJhbh2Nmt2BoV7XGG5pyPxZsL/nZtNhAWSByBOtbvIwzJot+AIVwkt7Asn
         Q+IO3o0qQ6fvxc1TZW1DXq1BxHBTSUYsAACswmobK196BDRBRiZWWY6dyoErL36M+Mti
         nCYwn3CnL1H1Owl3av7xbByN1+5N26othNuJAOESsx71xN4mzN6d7AJDh6Wf6ygBN6z1
         Mybw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=9UQ2zF5ZMjTAGJia5543grYpniKY0PdnS7cMx6msVcQ=;
        fh=IIGSP5ttPxX7XJ64L4z1vyaY/NOPbSfkk2ig8BCb4Ag=;
        b=eMxfBsklphpJ0pvHwBxNl7IRnl5sGmzfYEAW7QeIWL1h1A/B6BW3eFvPW9LneRwcOA
         g9QYctJC72zLMKkKyWVGK56CraeDlO8DwGY4CCcSPlS8Zv0ynEnj61EJBzH/zlJajsty
         VV+FX3Hvdouk0q9h2OshC315toeIy0h5aYAF/mVqZaNIEskIp7+RYAlp6ZdhF3rZvj4N
         sz1UrPg+pIkKN1+MFr633fp/cwnjfFGSWm0REpe9zk/F0xeNOPNQjoDzPT7R8jAVHly+
         g+4spqi/CnUveR0ZyELjl1CMqly0rnPhrZt8q5FsN15hE9YiF8i0aGYN1hWQ5Q14hQBU
         Srhg==;
        darn=lists.openembedded.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795943255; x=1796548055; darn=lists.openembedded.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9UQ2zF5ZMjTAGJia5543grYpniKY0PdnS7cMx6msVcQ=;
        b=a0DkSBox5WgPr8sFLpYpiVT43WgMSkZPVHSTli5XcGj7UtRRCq3yL+sSWNlS9j9geb
         VwnAbLKr6a6MDCPB8RQlyKtt6Kez0Y/eCZzcIovuplt1EMvY59p3A56C6QfWscEr1yzo
         ZSD6GZ0oeyim8DzgAhXxMI29yRw9BhksjsujGY9mxTCTy+rBHURE4mAlMmxH/nkzTwVI
         zZJ+9RDWCYODY6oEr3bKIxv4avMDkiGX7ywCRwv5n6AkuIWJ/MbDY0bRQaqDeEDMUKRf
         MjU5KlOui3uYTKDe1hWDWHPv3svLmtEr9ZjTzrUZN0l5o1NjL54g00zHIZqr2/9hmkZT
         wx6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795943255; x=1796548055;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=9UQ2zF5ZMjTAGJia5543grYpniKY0PdnS7cMx6msVcQ=;
        b=xb8VoWZSgNclsmoaDhuE1etHL0ZyPV+XoNOIRLL5l21BIOeLHH6GEelUERjquLsrzp
         DYuD0kMLF9a4B0z3SPpbn1YwcnAO9NxHBTriUDtQaP1pRihtqemrJXSnBlJxnCk923Fu
         OcvAUlKAUZeva8WfSG6O3Cr9lpp+5Up8Vv6q6lmzKBZ6PxxvoJB68W/dp5Z9ehTU8fYk
         yklrDW9zDLfRhvRRujykH8mI6qXJW+IXyCE12vNVASGtBG+w3hMEudCxEefhiV/BeIDW
         oV9OQ90FPUGZ/9JDabDTWlJ2f8BtBxZVy3IwneOUuvB1mfm2fHBtg1bxzkq5Lf+ZJXPq
         YbfA==
X-Gm-Message-State: APuU4Z+0TvPLLmJI4iajLTr1r0STzcfBdJdoAL4k8bGJ0q0gLTmhqO2L
	DSI5DS3UjiKFIMkUzDOqR2XALE7DdKvFt7BYvl61xwmDLID+cdWF9VwU5fi4L3gcVzQzS9BmRE8
	OySCGDwAPz/SDwmMh89VNnj/U/TfW5qDajQ==
X-Gm-Gg: AZFdTZdd5denlh2/NnMn72fxFRkv6qae1zlNC+knzVJ1IZh3kQwc0Q/eZ8w8CMDQ6Cb
	tnm4nov+6iDMAN5OX8kL022CB+dAzThoK537cvnrb+5kl+2kMxHf+PLCKU5RnhuD40FNoZqGeyU
	R6EPCko4TTJFXCFDI3mT9rK+lIxwaLrZD4tGVhrDKHpdtw3RGh8wsUM3vNvIyiPOMreZzY0P26d
	8PsI1elpkRc3hjd1AfBqgN/lMh7ssA1UXSep0nQB0qW2HnUw+gG2IFD6b+G7OgOARpBs+DC7nfS
	mk6XYmpSI5JaLQVwLs3SHJM18M/SzYT6tsfdBJBnaJlhCRGye4t6MOMb7NP004CFBGejG63MsjP
	AWv6uSYAD9hxk0FR5P6DZi65ul1MJ6fRyKmF0GDU6SoViY0V3WMAYJbdsERlk2WgPjpbaVsg=
X-Received: by 2002:a05:622a:413:b0:55d:3347:8138 with SMTP id
 d75a77b69052e-55d76a5c564mr561426161cf.44.1795943255073; Sun, 29 Nov 2026
 01:07:35 -0800 (PST)
MIME-Version: 1.0
References: <20261129070552.3072212-1-khem.raj@oss.qualcomm.com>
In-Reply-To: <20261129070552.3072212-1-khem.raj@oss.qualcomm.com>
From: Alexander Kanavin <alex.kanavin@gmail.com>
Date: Sun, 29 Nov 2026 10:07:23 +0100
X-Gm-Features: Aa3M54qTZWloa677ujxZOYQoB3EmcKEFfQOcsCUGc-Azv2erxIxYuY7WaJtqwsc
Message-ID: <CANNYZj-qZ4fNpKzY43OXY_Pv0nbnM4TO5-g4-A1yAGFHeEMsOw@mail.gmail.com>
Subject: Re: [OE-core] [PATCH] python_flit_core: Drop upper bounds on
 flit_core in build requires
To: raj.khem@gmail.com
Cc: openembedded-core@lists.openembedded.org, 
	Khem Raj <khem.raj@oss.qualcomm.com>
Content-Type: multipart/alternative; boundary="000000000000c171f90661669f38"
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sun, 29 Nov 2026 09:07:40 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251521

--000000000000c171f90661669f38
Content-Type: text/plain; charset="UTF-8"

On Sun, 29 Nov 2026 at 08:05, Khem Raj via openembedded-core <raj.khem=
gmail.com@lists.openembedded.org> wrote:

> Most projects pin the flit_core build backend below its next major
> version (flit_core <4 or <5) in pyproject.toml. With flit-core 4.2.0,
> pyproject-build rejects 35 recipes in oe-core and meta-openembedded,
> including python3-typing-extensions, python3-docutils, python3-jinja2
> and python3-click, before flit_core is even called.
>
> Remove the upper bound on flit_core from pyproject.toml before
> configure, so the flit-core we ship satisfies these requirements.
> Projects that still use the [tool.flit.metadata] table, which
> flit_core 4 removed, need their own fix.
>
> AI-Generated: Uses Claude Code


Wait.

flit-core 4.x is a major release with incompatible changes (as listed in
the next patch), so brute-forcing removal of build time version
restrictions is asking for trouble. Have you verified that these 35 recipes
do not break at runtime?

Alex

--000000000000c171f90661669f38
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div dir=3D"ltr">On Sun, 29 Nov 2026 at 08:05, Khem Raj vi=
a openembedded-core &lt;raj.khem=3D<a href=3D"mailto:gmail.com@lists.openem=
bedded.org">gmail.com@lists.openembedded.org</a>&gt; wrote:</div><div class=
=3D"gmail_quote gmail_quote_container"><blockquote class=3D"gmail_quote" st=
yle=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);padd=
ing-left:1ex">Most projects pin the flit_core build backend below its next =
major<br>
version (flit_core &lt;4 or &lt;5) in pyproject.toml. With flit-core 4.2.0,=
<br>
pyproject-build rejects 35 recipes in oe-core and meta-openembedded,<br>
including python3-typing-extensions, python3-docutils, python3-jinja2<br>
and python3-click, before flit_core is even called.<br>
<br>
Remove the upper bound on flit_core from pyproject.toml before<br>
configure, so the flit-core we ship satisfies these requirements.<br>
Projects that still use the [tool.flit.metadata] table, which<br>
flit_core 4 removed, need their own fix.<br>
<br>
AI-Generated: Uses Claude Code</blockquote><div><br></div><div>Wait.=C2=A0<=
/div><div><br></div><div>flit-core 4.x is a major release with incompatible=
 changes (as listed in the next patch), so brute-forcing removal of build t=
ime version restrictions is asking for trouble. Have you verified that thes=
e 35 recipes do not break at runtime?</div><div><br></div><div>Alex</div></=
div></div>

--000000000000c171f90661669f38--
