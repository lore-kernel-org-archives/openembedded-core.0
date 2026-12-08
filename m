Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.9156.1796724391146939140
 for <openembedded-core@lists.openembedded.org>;
 Tue, 08 Dec 2026 02:06:31 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=FRk2eS9V;
 spf=pass (domain: smile.fr, ip: 209.85.221.47, mailfrom: bastien.jauny@smile.fr)
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4a358881793so2522004f8f.0
        for <openembedded-core@lists.openembedded.org>; Tue, 08 Dec 2026 02:06:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1796724389; x=1797329189; darn=lists.openembedded.org;
        h=in-reply-to:references:to:from:subject:message-id:date:content-type
         :content-transfer-encoding:mime-version:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=r+6AGz0PSX19mxdldycy62wOBlJDrv1yJzwiTD3/Gpc=;
        b=FRk2eS9VSFgjbMwGIenGujWhApAN7JLW1vgAt5ds9Q9jEFqI01O4cS+g2wXPeggRCW
         EaO2kDCu0t8kr3n645FRZEdy276zMGNLsqG68rXKfLyw/78uUJ50vPCu9B496zyyLvDk
         o6lo/pN1dbVPW8Q69mhHN5/Kn8bbi7HFCtE5sCJ1klYsf0v+Lwr+fNn+GAT/5Bd3RP57
         fu2tU2MvyRseDbtje7M3+1WMsadlSD+BZedEM3XlBVNgKR0C+/dGj2wesjaU7JaffMrI
         CCHSjSRxW3y6v7Iy1g2pnSiY7uExlhODQGFu0stwf2YMtH3jTpHD8G3ab08rHHE6BSts
         1VBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796724389; x=1797329189;
        h=in-reply-to:references:to:from:subject:message-id:date:content-type
         :content-transfer-encoding:mime-version:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=r+6AGz0PSX19mxdldycy62wOBlJDrv1yJzwiTD3/Gpc=;
        b=DlAQgWiRvyHl9pLLH2nGFyytRybRj7zyMYk0jJJdDX39ul1u5xVz7jX3/IcN+l+tKf
         37oCWA+hkD3+fBWfZ553OriroF3i4ohxWSdFXdIpSVjF9GgF7S4HsjdvlDH+dHJ/TxVp
         x9EvwBlgUqOWA+D1Rxx/pTXPLW3d/U9+hM+YhOJf72PPVXxQMFO5VbJxSlTkI15iK4a1
         3KWY12pXZ6JY0Fqf0/YSjltiFryRBGMskPqc3SYITkfQJvrmB33+iYB9FKJgIqtbfMQJ
         3cbkS73rgXBzYc+w2kCFqnbiprV4tbdaZlaHsfqBwjLxW5dljqaTyPyF2QVo38hQuMQU
         mPug==
X-Forwarded-Encrypted: i=1; AL+hErFNISSUrgpOWTCX1Cpy93AOzEVXWP0IcoWmYaxjGaJnqMMWddI7Km2Gaf8agW7iPFJ9duqmupA47qQeD6oOLAiWWQ==@lists.openembedded.org
X-Gm-Message-State: APuU4Z8V6H1TNxgWrRawbKeE3h6g9pA9yTaesvMsczNqs8nD62aafmAp
	Mo8tZKTa+P2gEvv3NP5EVVF4zSNgJNMEPu2Mw3ideIObaX12rjzhhl+cS3XQ0/50fU8=
X-Gm-Gg: AZFdTZdznspb3nvO3dvK75ByUOLWT5lFsGTG4aCfceyW4ykTXA5vToy5ouVh2I4sn+k
	1CI0aoWZx+UTygqg2EbQsWhW9dO6qt5DnkyAymfshkB9lGtyN71KNfUWiVb+/Mjzsg5kqixqRos
	wBzxxUykquuePNcyypJ3hBxUGxESFqb8/maSZQprGg0nUd6tjd/gSle33sJnlKOnGNwYnZSKv/8
	QTkgcqF/gXeEWgU6bz2vF6lUaoZDlTkFXAMtA//uLYna1Lsqq0fng/HCVoGf4w6nq9jR4JkI0AS
	YNWGQ9uIl1zcmgx7/nJD0v6ZeULmWbXNXcX2H729tY5o5adqk5xfHXvLdT9vc0oInjk1WeNn+WV
	MjIuOzcZMFyAP8tu/AUCvjS4skEeKGu7zlY6D3ScNO6r4U+pIc400ktDBkyxjwdqNA1eNI5aFsr
	i9gMuvpZmDVjU4Pk4JfvNxmaIe416lhtB/aGEQgVqAtu69jemAa97qJUVdi1vi2HHkjbaReQtVI
	Cx89ro5gSGp/4NaeZMSy0t4FfuEqeks9tBb99kSLdPTIdC418ISNrtAZW2JZgVDFSP1g3RpOBIe
	rtLMeVvqOuPoOV+lJXVmKwzn+6ApE2dSFQqMBbFJ25MLnC8Dm/MOGvC8p0T591qIL3KZ4wIWD6C
	QdlQmG9XJqW8mNTsTSG0IX4Sc5yMt4VEm5+zA0GLgxHnhI7c=
X-Received: by 2002:a05:600c:3e14:b0:4a7:7f3f:6f8e with SMTP id 5b1f17b1804b1-4bbeb601f56mr262430225e9.0.1796724389554;
        Tue, 08 Dec 2026 02:06:29 -0800 (PST)
Return-Path: <bastien.jauny@smile.fr>
Received: from localhost (static-css-ccs-204145.business.bouyguestelecom.com. [176.157.204.145])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc06bd2e70sm59482105e9.8.2026.12.08.02.06.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 02:06:29 -0800 (PST)
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 08 Dec 2026 11:06:28 +0100
Message-Id: <DNF9N12WK5B0.1ZFSIAJ9TBC7@smile.fr>
Subject: Re: [OE-core][wrynose][PATCH] zlib: Ignore CVE-2026-76844
From: "Bastien Jauny" <bastien.jauny@smile.fr>
To: <devanshp@cisco.com>, <openembedded-core@lists.openembedded.org>
X-Mailer: aerc 0.17.0
References: <20261124094942.1560147-1-devanshp@cisco.com>
In-Reply-To: <20261124094942.1560147-1-devanshp@cisco.com>
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 08 Dec 2026 10:06:34 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252253

On Tue Nov 24, 2026 at 10:49 AM CET, Devansh Patel via openembedded-core wr=
ote:
> From: Devansh Patel <devanshp@cisco.com>
>
> Analysis:
> - The current CNA record identifies webpack-dev-middleware as the
>   affected product, rather than zlib [1].
> - The webpack maintainer advisory confirms this product mapping [2].
> - Hence ignoring this CVE for zlib as an incorrect product match.
>
> Reference:
> [1] https://www.cve.org/CVERecord?id=3DCVE-2026-76844
> [2] https://github.com/webpack/webpack-dev-middleware/security/advisories=
/GHSA-g84c-rxfj-3j2c
>
> Signed-off-by: Devansh Patel <devanshp@cisco.com>
> ---
>  meta/recipes-core/zlib/zlib_1.3.2.bb | 2 ++
>  1 file changed, 2 insertions(+)
>
> diff --git a/meta/recipes-core/zlib/zlib_1.3.2.bb b/meta/recipes-core/zli=
b/zlib_1.3.2.bb
> index 8a23d98c..ef9bc62d 100644
> --- a/meta/recipes-core/zlib/zlib_1.3.2.bb
> +++ b/meta/recipes-core/zlib/zlib_1.3.2.bb
> @@ -50,3 +50,5 @@ BBCLASSEXTEND =3D "native nativesdk"
> =20
>  # Adding 'CVE_PRODUCT' to avoid false detection of CVEs
>  CVE_PRODUCT =3D "zlib:zlib gnu:zlib"
> +
> +CVE_STATUS[CVE-2026-76844] =3D "cpe-incorrect: This CVE affects webpack-=
dev-middleware, not zlib"

Hi,

This is no longer relevant since the databases are now updated and
correctly list webpack-dev-middleware. This is also applicable to the
scarthgap patch you submitted so I'll drop both.

Regards,
--=20
Bastien Jauny
Smile

