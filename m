Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.12048.1796736869603724719
 for <openembedded-core@lists.openembedded.org>;
 Tue, 08 Dec 2026 05:34:29 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=ZvHcky43;
 spf=pass (domain: smile.fr, ip: 209.85.221.51, mailfrom: bastien.jauny@smile.fr)
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-490c3ae81d3so511745f8f.2
        for <openembedded-core@lists.openembedded.org>; Tue, 08 Dec 2026 05:34:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1796736868; x=1797341668; darn=lists.openembedded.org;
        h=in-reply-to:references:to:from:subject:message-id:date:content-type
         :content-transfer-encoding:mime-version:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2ZnqqJZrT+pg4TPPwl6wTMV+8sbgszyZhuJIjjClYB4=;
        b=ZvHcky43KiicjPUreZfXB+h6dS4zYxOK+XjO6yVBnm9TbDJc8AsbEA1BVbbsY7Ip2x
         Yi1pNl4lMLruYwtFozXl9Qoyxs4xdTXvXrQpAFxgzFjBhHtxHAg++Mm49qknOr+pmgON
         I1TjYo8izdy7mL6E9j5yEgwh8mdv8mdJN+jouduU0U+HU/G+sqX2EHBcV67QuJhVm2Nl
         12Jzc4K9gCTEYRq3WnArIl4VwqiqD+VyGhdVDpvi+44cymI2BzggAsV8odmFXwVSUxN4
         MFs0qv0kWf1R1JdVtX0DxF1K/39I7AR8ia6PDiAgLE6mRZfe5l1ew091NuzjlgC1kJKO
         UgYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796736868; x=1797341668;
        h=in-reply-to:references:to:from:subject:message-id:date:content-type
         :content-transfer-encoding:mime-version:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2ZnqqJZrT+pg4TPPwl6wTMV+8sbgszyZhuJIjjClYB4=;
        b=AYHCt++Y/rvwlQW3G/CrTnJ2oM6J8S0P2sxwGlf6Cb6Vh7p7qPr7+dY1/EsRTRdUTi
         AlfJzcuoCgFPz03OgUavQTuruIQlmem0+5nA45lB3s/iL5khWuedUEZmThKYOqMUqP6u
         apJN/oq7KCa1Fkro7GTGv0wSqQzxIP97sJUi7OS5hkylll65o+Yg0FXbLafy8oU/vKWM
         nXUus3mHL5Jg8cJqj6g0eZxjoqfUKd6enxs+iCJTgjbB3g8rA7MgMUqqWtpfEQH/UqXx
         Hgv2rqzBWgrB5Fmu4JXUBn9FOlQjJx+ZiNPE3TiBBW4AXTPEbu9EuzH6dLT4oFJiR24+
         hcOQ==
X-Forwarded-Encrypted: i=1; AL+hErHs+BvDbUjfsQ42jPyMsvDGs/V9kB7nl+aIRKpUMEH+OsWK2f2dCFTrhWT0XgyGEVYwkJOlP2q33qY5PEnSyGGb/g==@lists.openembedded.org
X-Gm-Message-State: AB4q+uF5oTZZqpnmFCIO69jtFJS2SQzewsvHMq7CKJpStauKPbq1GuaU
	qePNvOiTRKMnJA/rtz3H98qqZNM3KoZ1KNTZdkgKQH6EP9i4mAEsaKnFnsPMQ/rpcmg=
X-Gm-Gg: AZFdTZdQ007F/MGIXhhElOgNv0ZAfijFQDclxit91XGI4S7HEr14SFDphgQ6ETXzpLN
	zARLs92oxtlGpKFzri1lsMkZ0itbQAymBsYcitaMW6ODBVFdYXNjwAET/ZqWdIgPYQwmWTFbG7X
	rxmIqYsDfdbGEK0wBZNPBHR4Yaqhlqn7vW904dHEElrbUtO+dYloTCEkc47+YD99CNiFm70YsDH
	hE27UkbbcF6l9V/VjDDEaclN8YAASdB12vVIbehLOObw0601J0kxi60fm8xYS90iZreDQ1rPCKe
	6e53oaobVEu6J7DjN6pPbmA6nJxKbSh2XXrZxetbUAgw0u5SXn+34DelEFREQ7Jgmu3XTHh/ojL
	Jf8skqTZsXCBd5U/uSa2AoH8H56i1fI+0c3t5/x4+/57kj42I0WX4EVRMNSGSK1jghCKgIJLSA7
	W5FvG5wgUkNQT7bzF3zzbFGYgSmbxWwoRtV15U5aXjfur2u6urJxAGq4fPJHfvAPnLdd2qo424N
	sdcQINTL1iDcw6n3KajARbdDiMVod9fIVK741MebIXKxXUENngZHdwtu5/xnxAYOWFzAoK8ubYP
	u//Z8RvH9+vpk5P9cjKGyU6lzVMMnYQbPpkv2GUmmIK2NgyYmTUT7QENxB/p+i3Hakag3uTuXWI
	zzqgvSzF/wQ01zo8XjpF2CwP9I7oi7yoAT5ZUNYI5eIPchkQ=
X-Received: by 2002:a05:6000:4616:b0:4a6:d298:832c with SMTP id ffacd0b85a97d-4d1e9b1fb25mr26560649f8f.31.1796736868050;
        Tue, 08 Dec 2026 05:34:28 -0800 (PST)
Return-Path: <bastien.jauny@smile.fr>
Received: from localhost (static-css-ccs-204145.business.bouyguestelecom.com. [176.157.204.145])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d173ab8e0bsm32578692f8f.38.2026.12.08.05.34.27
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 05:34:27 -0800 (PST)
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 08 Dec 2026 14:34:26 +0100
Message-Id: <DNFE29P9M4U0.375Z9WINLRNX6@smile.fr>
Subject: Re: [OE-core][wrynose][PATCH] dpkg: fix CVE-2026-91094
From: "Bastien Jauny" <bastien.jauny@smile.fr>
To: <braychur@cisco.com>, <openembedded-core@lists.openembedded.org>
X-Mailer: aerc 0.17.0
References: <20261124072017.224940-1-braychur@cisco.com>
In-Reply-To: <20261124072017.224940-1-braychur@cisco.com>
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 08 Dec 2026 13:34:33 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252293

Hi,

On Tue Nov 24, 2026 at 8:20 AM CET, Bansi Raychura via openembedded-core wr=
ote:
> This patch applies the upstream fix using the three commits below as
> referenced in [4]. This CVE allows malicious symlinks in quilt=E2=80=99s =
.pc
> state to cause writes outside the extracted source tree during
> rollback. [1] prepares the tar exclusion options for reuse, [2] applies
> those exclusions to debian.tar to prevent it from supplying a hostile
> .pc directory with symlinks that escape the source tree, and [3]
> removes any existing .pc state during unpack before quilt loads it,
> preventing untrusted quilt data from triggering directory traversal.
>
> [1] https://salsa.debian.org/dpkg-team/dpkg/-/commit/314abb9f28c247c61f6c=
de753b9c2491fabfc02f
> [2] https://salsa.debian.org/dpkg-team/dpkg/-/commit/2a31760bc2a968878700=
476c1de5b8ea7809e460
> [3] https://salsa.debian.org/dpkg-team/dpkg/-/commit/50fb8e7fe20cee0d5b14=
000c32ca8c31f3bf0574
> [4] https://security-tracker.debian.org/tracker/CVE-2026-91094
>
> Signed-off-by: Bansi Raychura <braychur@cisco.com>
> ---
>  .../dpkg/dpkg/CVE-2026-91094_p1.patch         | 55 +++++++++++++++++++
>  .../dpkg/dpkg/CVE-2026-91094_p2.patch         | 49 +++++++++++++++++
>  .../dpkg/dpkg/CVE-2026-91094_p3.patch         | 50 +++++++++++++++++
>  meta/recipes-devtools/dpkg/dpkg_1.23.7.bb     |  3 +
>  4 files changed, 157 insertions(+)

Thanks for the backport. It seems this CVE also affects the blacksail
version of dpkg (1.23.11). Could you please submit this backport to the
blacksail stable branch before we can integrate this one?

Thanks,
--=20
Bastien Jauny
Smile

