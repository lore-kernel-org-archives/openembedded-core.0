Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.97699.1797332313470441722
 for <openembedded-core@lists.openembedded.org>;
 Tue, 15 Dec 2026 02:58:33 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=ZtFu8jid;
 spf=pass (domain: smile.fr, ip: 209.85.128.47, mailfrom: bastien.jauny@smile.fr)
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bd8159a322so5126645e9.1
        for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 02:58:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1797332312; x=1797937112; darn=lists.openembedded.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=x/YVoYPCwmgxDvn/XzfDDMuQcJntehD8bTAiqqT8maw=;
        b=ZtFu8jid3LWS0yp9LVc+nx74c3DAPRbBFHmEIe6TWwue4nlFZhED57CjGA7/DHi5cG
         iLGNa9/whr0ZTqC12vtlUQ8olWuU8vb7QGbMC/2YHqi8/kO/NlDSrfYjvVVxtdI95R8M
         RJKjMRels0OfL37JDXSKfwppYyaqQlLeNoVTJ3WCbLoZIrB2S1rfcZwsaZX0z3m1LN9s
         czSu4WGQ8z7ycaPeFUudTCKphssDyOX8Z8jekUNd2MHrZZADyxVWJY9kAUIevqM1H7eJ
         f2IJhsRP6SFQwn+yp7lEGd95ei5mCo9NgMTWQ2KpfCFYgnxELVe6Z6dAXBCA3UE47rUK
         /ycQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797332312; x=1797937112;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=x/YVoYPCwmgxDvn/XzfDDMuQcJntehD8bTAiqqT8maw=;
        b=O0OuuAQi58mzYvzimB6MuItJjJlUzC2NgEhY18rZHlhnWjS2WL2iTiNXRAyjEXSZg/
         S7c611pIAWyeFJJaIBrn0Nkcbnibvcq+1ff/HKx0tWfbX9tO1HiWH3dvMdlNGd+pwIu+
         deybz9fx+6QMPsx1NE52Fie6tRYc/snz5rGoU49Bvb2CRfuf9ceRe3g2BNi4I9ErweOc
         BXpZEu2lg5aFuN1/vprvKgX+c0gPjw0PFkOYN2h8wH6iVREn6vV/WQ1US56SPkWdsTR+
         JaE02VfxJ4QkE/UFOSsQYhPf5OQGla9pjbzZR044QFBrfPSZu9g/OdF81KHDozT+ORw6
         s/rA==
X-Forwarded-Encrypted: i=1; AL+hErHY1HVPORye4sCq5iklofoFb3efEHYN1232fDf/N3yQjxHRwHouu838M1cSGDi8uudsUVJEQNlY6EFHaBYAoztazw==@lists.openembedded.org
X-Gm-Message-State: APuU4Z9gAsdZjz2xy0QQRs3bvYtWgLr40o7/2NI6qehuRiuR2sPPzC76
	ckPv5sOIM6H56hOzMs11AKZENByImI+X0nblspqTVgyk6pbdnaNcGBePc8YRH81YBsU=
X-Gm-Gg: AZFdTZfZbQVzbFH+S7LGoUtKhwlg9yPWn55gVhRWhyIC+kYVxDIIvJha+4CuDqJQbdC
	1j6f5tjqOpzwpIaGO2YzZQ10tKx/tS7FbGL+GwVBcx0AVoYVKbKOBv0100z93uYEK6ThZKOr/Ax
	YRW1c2Xip0b4ZacXYyBzi43KaioKmVnaqBqBAygz2+bqtC0NB1wLvog0RgvjfvTHpIoxayrJZsp
	rqnYXEHO4EWD/InWRbzC/bRipdVrwqph05QLPN+m88YNE4NUv4x89CyL7Bs4kyfo5vMWC00TLnk
	3yzEj5FImwHlLN3sTwhmZRcfb1Mh9lgghpMjiHX58ZrHpT/jt7/rCYPMBpdUemWM2Me6muFduyG
	rAfxfRpMDTC4otrOELqlEZBR2bH6CYk6LLmOmIrfZirBhnrc69SsBtG+z+7nSa+J8PfxxvQzPZn
	PaFw2V4fUfTid/wxW5kQBSTynAHvFe6Cwp3uO+dQct1jx06hRi5zWcscgFSCRq8JQVKOnNVkQF8
	VRvHIad8RFhUrf4MC3Z09XXusJBP3TOP398UCRPTKV2JHnfhbqTKPqTbkenEP3XMm4219l/Mi96
	SJaKu8jZSE4c3IjlsGddoVZClf/7ysnXl2l9n+KAZ0DOnWB5EcecrznscmmzQnTJ5IXl5Q2Fkrw
	qVBVdFzGaLNMY3UhOlt3eWmni3gvCgADyzVTxWpoW2bKQnpC14tlpRwJ37GaI31RGeheN
X-Received: by 2002:a05:600c:34d6:b0:4bb:60b1:4409 with SMTP id 5b1f17b1804b1-4bc368b9761mr162255945e9.19.1797332311742;
        Tue, 15 Dec 2026 02:58:31 -0800 (PST)
Return-Path: <bastien.jauny@smile.fr>
Received: from localhost (static-css-ccs-204145.business.bouyguestelecom.com. [176.157.204.145])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfd2b3dsm46812125e9.13.2026.12.15.02.58.31
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 02:58:31 -0800 (PST)
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 15 Dec 2026 11:58:30 +0100
Message-Id: <DNL94OVRDIGD.2RJXOIYO3YP1S@smile.fr>
Cc: "Yoann Congal" <yoann.congal@smile.fr>
Subject: Re: [OE-core] [scarthgap][PATCH 0/7] ffmpeg: backport seven
 security fixes
From: "Bastien Jauny" <bastien.jauny@smile.fr>
To: <devnull+dickson.wu.certik.com@kernel.org>,
 <openembedded-core@lists.openembedded.org>
X-Mailer: aerc 0.17.0
References: <20261127-yoc1s-ffmpeg-v1-0-f01fec79468b@certik.com>
In-Reply-To: <20261127-yoc1s-ffmpeg-v1-0-f01fec79468b@certik.com>
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 10:58:35 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252874

On Fri Nov 27, 2026 at 9:52 AM CET, Dickson Wu via B4 Relay via openembedde=
d-core wrote:
> Backport seven upstream FFmpeg fixes to Scarthgap's FFmpeg 6.1.4.
>
> Tested: git am on current OE-Core Scarthgap and zero-fuzz SRC_URI
> application. Reused Pilot-YOC1 sandbox results for the same FFmpeg
> recipe and patch stack: baseline and patched BitBake builds, patched
> do_patch, and 1,520 passing patched FATE tests with FATE_SAMPLES empty.
>
> The backports and test runs were prepared with AI coding tools (OpenAI
> Codex agents, with review by Claude). I went over the result before
> signing off.
>
> Dickson Wu (7):
>   ffmpeg: fix CVE-2026-135736
>   ffmpeg: fix CVE-2026-135743
>   ffmpeg: fix CVE-2026-135722
>   ffmpeg: fix CVE-2026-135725
>   ffmpeg: fix CVE-2026-135734
>   ffmpeg: fix CVE-2026-135738
>   ffmpeg: fix CVE-2026-135740
>
>  .../ffmpeg/ffmpeg/CVE-2026-135722.patch       | 36 +++++++++++++
>  .../ffmpeg/ffmpeg/CVE-2026-135725.patch       | 34 ++++++++++++
>  .../ffmpeg/ffmpeg/CVE-2026-135734.patch       | 36 +++++++++++++
>  .../ffmpeg/ffmpeg/CVE-2026-135736.patch       | 45 ++++++++++++++++
>  .../ffmpeg/ffmpeg/CVE-2026-135738.patch       | 52 +++++++++++++++++++
>  .../ffmpeg/ffmpeg/CVE-2026-135740.patch       | 35 +++++++++++++
>  .../ffmpeg/ffmpeg/CVE-2026-135743.patch       | 49 +++++++++++++++++
>  .../recipes-multimedia/ffmpeg/ffmpeg_6.1.4.bb |  7 +++
>  8 files changed, 294 insertions(+)
>  create mode 100644 meta/recipes-multimedia/ffmpeg/ffmpeg/CVE-2026-135722=
.patch
>  create mode 100644 meta/recipes-multimedia/ffmpeg/ffmpeg/CVE-2026-135725=
.patch
>  create mode 100644 meta/recipes-multimedia/ffmpeg/ffmpeg/CVE-2026-135734=
.patch
>  create mode 100644 meta/recipes-multimedia/ffmpeg/ffmpeg/CVE-2026-135736=
.patch
>  create mode 100644 meta/recipes-multimedia/ffmpeg/ffmpeg/CVE-2026-135738=
.patch
>  create mode 100644 meta/recipes-multimedia/ffmpeg/ffmpeg/CVE-2026-135740=
.patch
>  create mode 100644 meta/recipes-multimedia/ffmpeg/ffmpeg/CVE-2026-135743=
.patch
>
>
> base-commit: d521a7d8364fe038ce5205003170e80de218a83a

Hi,

1/7 and 2/7 are currently reviewed in wrynose branch but 3-7/7 have no
entries upstream. Could you please submit those 5 fixes for both blacksail
and wrynose branches? We need to integrate these first.

Thanks,
--=20
Bastien Jauny
Smile

