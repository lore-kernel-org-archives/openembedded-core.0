Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.12055.1798372420327447655
 for <openembedded-core@lists.openembedded.org>;
 Sun, 27 Dec 2026 03:53:40 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@linuxfoundation.org header.s=google header.b=U5lDBosA;
 spf=pass (domain: linuxfoundation.org, ip: 209.85.128.52, mailfrom: richard.purdie@linuxfoundation.org)
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bdbf05de88so32688085e9.2
        for <openembedded-core@lists.openembedded.org>; Sun, 27 Dec 2026 03:53:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1798372419; x=1798977219; darn=lists.openembedded.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=/48JHpQJdADGbd9Cdwhq9Pn56unbm2+YUrBjGY8XKro=;
        b=U5lDBosA/m3PRjXl3CdkVZlIAlRYvgT66YSPu6CRmrVJf7FWgrBg6ZCw1MhuZa5+RL
         nssYBsdHaBloxEwbmQYsH/nasm3UcoVA8e3gw3ldyLTI2aao4XQETYQTBGBPWjSaOHgN
         yCZr/Jw1NDI7xD0gKoeyzEVO97iYfmTyHgJOQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798372419; x=1798977219;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/48JHpQJdADGbd9Cdwhq9Pn56unbm2+YUrBjGY8XKro=;
        b=hOYhtAjIW5UvLgDQBi/wehqJtjDYHWXYG5urnAPSwm2kiiA396xj1f0DxsCoADUBzg
         MFPOZ5jvpHeMXef5TrMSRc+vm3N7T6MKBSGQjM2edptjTMDv6EM2j4MT/QbojAFkd5jh
         qrMLSkyDnwPxipPcpmcbZeOoyrgkgjI6xw4DwAHuNhjfX7wy03EVkbSUbiX6UWfcoEan
         WORSma6aBOAw+1Mwkozjc7M5c9eSSFlGZesS4WIDY5MHTSC192kYDq89Hn0PfSlJ8Re6
         ChGPh2GBzzs15yR8X48vVl5ozMcKuZkNLLTpWL5eLm2htSbMGT29S99AuqHImMnNK+XA
         nitw==
X-Forwarded-Encrypted: i=1; AL+hErFpPzc+wrSbuH6AsMdTpHl5Y+jRa9G6zwyqJEMn/cySbb9tUUeq01CmYNr+9Ye1cICpVHuuXTK43CxA9Bqbf239ZA==@lists.openembedded.org
X-Gm-Message-State: AB4q+uGIljkALJwER7K9Z+UVuceYKapYm4l3/gOrvA7QRFQeliYBrPpg
	vQ3bJF6AH7wKPs/lXASDSwC8OCS+p9Uj38WOeUmXuoDaGdXJMjMRxa0tda6pzerJC2Y=
X-Gm-Gg: AZFdTZdS58LsG1GIPJC2BsNfLDH6oU3GtX3xU8sCg3zKqDQfvxTMK+b67Ko6HwaXGUa
	BOPJ7eSf9Em8CoO4Iu7rSCnqCe+x7b/whO2Miqp+c6i258t5uqh5XgTW328ZKaRVSGsrkwCPYwv
	Y6w3Sz4tHAC2wgvA9lcUZdMuMfGA75leQF9h/jsxWYNj5JCO9bJXjJbSxUQfPxtiT/5+bjkX/h+
	VgEKMFSWE9lm3YGt3ztQN4cPV5b+2Uxwxkfc8fXqAIu1dqb3ow4bmGIvA0N1YVbWfWxjynCRC9L
	skzfRLpVfC8YzqZcuj3SBqNtclgdify2FQnCVYbbQEWn5VaICks2xAR59ou9+jzHuygDGRzEYbK
	9JICEL5oW1Ne9dgEY+L7hsJ+zdWb5uwmeWRmzZHOVUuneB72ETe+OmkU/HEetZwFjYfjBjqjEg4
	l4/nZ8NoxkjB7zHznyEdNd2Mi2T9mYohB0InGiy/lDSNhf8vVYgAI+a/bHoQcJe+8cQ6SYNSMhP
	Q9X6AgSQBTPZWVj5KVxmLa9sgotjdToVHWtJwbG/qe/wlQwD4/bjoDnmjNTrAcilCq+z/Kn2KUV
	Ql/79tFRquZfHFQO1QR07izopdKTF8SK4D1OFw/AQTzgA3diVe1m5EFjoy89AEVFX1/HbSyRYzU
	JOXvBNMG7cjlHYw2aFkr4JJSGpHJ2Dt6npupETpc=
X-Received: by 2002:a05:600c:3b83:b0:4bd:bae4:b9c5 with SMTP id 5b1f17b1804b1-4bdcf85bb9bmr216364735e9.4.1798372418562;
        Sun, 27 Dec 2026 03:53:38 -0800 (PST)
Return-Path: <richard.purdie@linuxfoundation.org>
Received: from ?IPv6:2001:8b0:aba:5f3c:8970:f499:f6aa:6c68? ([2001:8b0:aba:5f3c:8970:f499:f6aa:6c68])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1413a3713sm27792276f8f.11.2026.12.27.03.53.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 03:53:37 -0800 (PST)
Message-ID: <f97d6dec7d2e000af3847e477d9113bbc67ae6e3.camel@linuxfoundation.org>
Subject: Re: [OE-core] [PATCH] debianutils: upgrade 5.24 -> 5.25
From: Richard Purdie <richard.purdie@linuxfoundation.org>
To: Venkata.Navuduri@windriver.com, openembedded-core@lists.openembedded.org
Cc: Randy.MacLeod@windriver.com, Ahmed.Merdan@windriver.com
Date: Sun, 27 Dec 2026 11:53:35 +0000
In-Reply-To: <20261226161702.3978834-1-Venkata.Navuduri@windriver.com>
References: <20261226161702.3978834-1-Venkata.Navuduri@windriver.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-10build1 
MIME-Version: 1.0
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sun, 27 Dec 2026 11:53:46 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253723

On Sat, 2026-12-26 at 16:17 +0000, Navuduri, Venkata Adhitya via openembedd=
ed-core wrote:
> Release notes:
> https://salsa.debian.org/debian/debianutils/-/blob/debian/5.25/debian/cha=
ngelog
>=20
> Changes in 5.25:
> - savelog: fix the gzip error message for "savelog -C -d".
> - ischroot: return a non-zero value unless the process is actually
> =C2=A0 inside a chroot (it returned 0 in unshare mode).
> - Man page fixes for add-shell, remove-shell, update-shells, run-parts
> =C2=A0 and which.
> - debian/copyright: remove the old FSF postal addresses.
>=20
> The recipe has no local patches, so only LIC_FILES_CHKSUM and SRCREV
> change.

Thanks for the patch. I will merge this but in future please watch out
for making the commit messages a bit too verbose. The line above
doesn't really add anything useful to the change.

Cheers,

Richard


