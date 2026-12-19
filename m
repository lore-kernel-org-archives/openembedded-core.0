Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.7319.1797639570599871758
 for <openembedded-core@lists.openembedded.org>;
 Fri, 18 Dec 2026 16:19:31 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@linuxfoundation.org header.s=google header.b=Uas9f0PA;
 spf=pass (domain: linuxfoundation.org, ip: 209.85.221.42, mailfrom: richard.purdie@linuxfoundation.org)
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4b52fcb410dso895297f8f.1
        for <openembedded-core@lists.openembedded.org>; Fri, 18 Dec 2026 16:19:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1797639569; x=1798244369; darn=lists.openembedded.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=osim9y7nqPt7LBi0j9Ckvxm8aXfcsQs6ZxaHV5KBzJM=;
        b=Uas9f0PARHmCwdctmCu6XQ8zV2VFSPTJEY1rJxsG3dUHw6J9e6BWK77qxQYobk3Trw
         P/Czp0avQwxM7RJH0eOy0/IJyWr+yncwS8m8Lmjws46RSKgoZItCfg+q0QxveMAPnNyk
         2k4WRYmd370JsjWE4uKBHYd+zKZJ4iwh9Hs3c=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797639569; x=1798244369;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=osim9y7nqPt7LBi0j9Ckvxm8aXfcsQs6ZxaHV5KBzJM=;
        b=t+vpD3u6hwq96qJkiur9fWVCl6YEFvrZylrqj1iM7omwHIZOEZqL6XZc3xcwMNGzlH
         gNkm4azXVVr8OyC5tPWXxucRLOaqhvZtKv7xTt/w2x9DXCWeS9YRGLEeS/6TySN3CZOU
         SR0LECRNeXP1mul761rQIqnnag5X5ZA/VZLLCZh1QiiFX5h6PsimuaElfhSS48vJYxQq
         WddOtcSphJghTWSNpFV5v1EXdRI2OTiOspB/xPRR4f3+sUSA69kXXzTKfk6FoxzkSNKn
         ZS3LwfcByeWOIg/TGkMOQdE9WuIV/iGICDn+s986prPr5pdH7rPgoSjCki/TBoLW2IbQ
         EeAg==
X-Forwarded-Encrypted: i=1; AL+hErEMfHD5QmxZBE9cxju7eXnQNPUwkQ2ojqXXvaEc/QnvWrnJ8EjjzA0AQnq00wLA7zp+3VnOF0/DbPGGUE4FuELe+Q==@lists.openembedded.org
X-Gm-Message-State: AB4q+uHZ1otZuNZG9dErFmvg/AhVuS64/lj/SZVSDTliwckeMsbNcWz6
	8hgFUXmAWQNwtp17PpcvNWIZsOOWtweQeIvZlwNfXiFPYwZ0R5myjAeKzgD289baZic=
X-Gm-Gg: AZFdTZemrI8v0a4Nvlg5AB5sAWC/I63pGqQtKremM2DuOEQybUgKbvI3RgUuiHz3bDz
	+hgZPLGS+MFfgeU/ScKNaj9RAeWrdhEq3s7QsE3q+gV5EYs5ZJovvq6zGL/85XxP+RbNfpkHE4L
	GhqMNNOBZMDglIooHKTunogQB8VJY/AsRRLJFamv/Zr20Xjc3Rz0wSZbbB9ywpkuxz6Ea4VKzs4
	1COfRaXEXTB+MWyirWSiWwmjKvoAtu3vbhq5SyK5EPWPqCaX6TC3+042bK5DjSaiMS1t//n4e+D
	JMvnifhltgOuh13tUakYQvuT16faN5EHRPiKCli94mMJJ2nRM1MAnqZERvUNysMF1R6NhTT3xOW
	QkY5ReP5fvypsIyzq6IyoSHKHeDr7n9d5gyzUB41vDflim8ywwZ+tLAyJi56WzRXsIRefRydycU
	F3TCvLvX0UJD3UhSej7d0xfIGtfst2KiY6/PAgjMnshO3llVLBUxdSqs9CI7V+G1j6FdrcxiJKW
	rHPaKuPxBK0xmA25yMFCoGTdfFqDFdSYcGE9FDBwEPeFuu+gp8nJbHFMxeXyDHevWkG7uKNQHBD
	dGT+Mj7ywb3fG3LBrcmiGLXJrkhl5lPUtgwEFhXrzhK2VehCFSWNEL8/PDyFjrlpcfvudWNyYhs
	PVCsEyrrHHvS7tKsNzD5i9HoLfW/P6V+h2CCW
X-Received: by 2002:a5d:5946:0:b0:4ab:1d39:92c3 with SMTP id ffacd0b85a97d-4ee52caea82mr1939660f8f.20.1797639568855;
        Fri, 18 Dec 2026 16:19:28 -0800 (PST)
Return-Path: <richard.purdie@linuxfoundation.org>
Received: from ?IPv6:2001:8b0:aba:5f3c:860a:5c40:8c36:cb4? ([2001:8b0:aba:5f3c:860a:5c40:8c36:cb4])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee0f45f82sm107576f8f.15.2026.12.18.16.19.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 16:19:27 -0800 (PST)
Message-ID: <94c50b2178643ad1fd58ffe4979f47a3afe6c668.camel@linuxfoundation.org>
Subject: Re: [PATCH] lib/oe/patch: Restore Upstream-Status regex into qa.py
From: Richard Purdie <richard.purdie@linuxfoundation.org>
To: Marek Vasut <marek.vasut@mailbox.org>, 
	openembedded-core@lists.openembedded.org
Cc: Daniel Turull <daniel.turull@ericsson.com>, Mathieu Dubois-Briand
	 <mathieu.dubois-briand@bootlin.com>
Date: Sat, 19 Dec 2026 00:19:25 +0000
In-Reply-To: <20261218224423.554153-1-marek.vasut@mailbox.org>
References: <20261218224423.554153-1-marek.vasut@mailbox.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-10build1 
MIME-Version: 1.0
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sat, 19 Dec 2026 00:19:35 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253337

On Fri, 2026-12-18 at 23:44 +0100, Marek Vasut wrote:
> Since oe-core 279710f9c137 ("lib/oe/patch: add get_upstream_status()"),
> patchreview.py depends on bitbake, which for such a trivial tool is a
> large new dependency. This dependency is unnecessary, simply do not pull
> in the oe.patch in qa.py. Now patchreview.py works as pure oe-core tool
> again.
>=20
> Fixes: 279710f9c137 ("lib/oe/patch: add get_upstream_status()")
> Signed-off-by: Marek Vasut <marek.vasut@mailbox.org>
> ---
> Cc: Daniel Turull <daniel.turull@ericsson.com>
> Cc: Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
> Cc: Richard Purdie <richard.purdie@linuxfoundation.org>
> ---
> =C2=A0meta/lib/oe/qa.py | 3 +--
> =C2=A01 file changed, 1 insertion(+), 2 deletions(-)
>=20
> diff --git a/meta/lib/oe/qa.py b/meta/lib/oe/qa.py
> index f8760357070..cd36cb5070d 100644
> --- a/meta/lib/oe/qa.py
> +++ b/meta/lib/oe/qa.py
> @@ -225,9 +225,8 @@ def exit_if_errors(d):
> =C2=A0
> =C2=A0def check_upstream_status(fullpath):
> =C2=A0=C2=A0=C2=A0=C2=A0 import re
> -=C2=A0=C2=A0=C2=A0 import oe.patch
> =C2=A0=C2=A0=C2=A0=C2=A0 kinda_status_re =3D re.compile(r"^.*upstream.*st=
atus.*$", re.IGNORECASE | re.MULTILINE)
> -=C2=A0=C2=A0=C2=A0 strict_status_re =3D oe.patch.UPSTREAM_STATUS_RE
> +=C2=A0=C2=A0=C2=A0 strict_status_re =3D re.compile(r"^Upstream-Status: (=
Pending|Submitted|Denied|Inappropriate|Backport|Inactive-Upstream)( .+)?$",=
 re.MULTILINE)
> =C2=A0=C2=A0=C2=A0=C2=A0 guidelines =3D "https://docs.yoctoproject.org/co=
ntributor-guide/recipe-style-guide.html#patch-upstream-status"
> =C2=A0
> =C2=A0=C2=A0=C2=A0=C2=A0 with open(fullpath, encoding=3D'utf-8', errors=
=3D'ignore') as f:

oe.patch lives in the same directory as qa.py, it doesn't involve bitbake?

Cheers,

Richard
