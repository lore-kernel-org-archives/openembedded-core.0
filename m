Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.78660.1797957572026741139
 for <openembedded-core@lists.openembedded.org>;
 Tue, 22 Dec 2026 08:39:32 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=jN23ZvKr;
 spf=pass (domain: smile.fr, ip: 209.85.221.51, mailfrom: yoann.congal@smile.fr)
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4ef523ef9aeso918545f8f.1
        for <openembedded-core@lists.openembedded.org>; Tue, 22 Dec 2026 08:39:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1797957570; x=1798562370; darn=lists.openembedded.org;
        h=in-reply-to:references:to:from:subject:message-id:date:content-type
         :content-transfer-encoding:mime-version:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eVEHfNPD9FDrsE1stiYC1isHu6bCJ838kP9O3ruGFS8=;
        b=jN23ZvKrg2RVlwzf/UTfAklltbl9qcNCCO+Q5nd10ovr92g7PW3BIKwJInq1p0jX2Y
         P8zq5R8v6l38ndjgbEKv6yzbKTmza8YLX6MMXUYOgxYCPH4GUj+txG/9cbmEoGlsZpZ8
         WynQ9bPEkaOAl4FNg2T18GhX1kGejGMoemBJY5LFC5ZslJJO+3NYl6Ur1ZNa7GpRdcjh
         al8FXxLlQT8GtepKK8OdjHQ9vTyipkFE7MGGfqo0kkGRRA/RY05tldM+S9BHZap/G5X/
         XGFQHvnPHelbE4YBAkzL9np6WayaYTmFXpi1HyM6aiKV5G6wQV6JqidL1D/o+jLpbrBq
         Pu8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797957570; x=1798562370;
        h=in-reply-to:references:to:from:subject:message-id:date:content-type
         :content-transfer-encoding:mime-version:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=eVEHfNPD9FDrsE1stiYC1isHu6bCJ838kP9O3ruGFS8=;
        b=LXpaKUs9cSxqxONDegSJhsFfsxXNJfpkeu7l7YD1+Cna8NlPuoFcMzO5a0SJGEUMRE
         oxtDOsOzsTjUIHKRtOSKdBlxL35p0OXgm8cI9wRn1lEVX0aFOaz0Pva3iIkclg/dz5mg
         UuMCJ3DQur0PAA+KHvUKvzdVynwzibqAsfZJnwJZ2sRN/A13inixMvWH/Ng114boClB3
         iEn+mrUN0QmJpc5xGMzWkgoyzFEhaE5UMlC7o7cPK5pUFMR+6jRCRwHAopVfScMkwc+K
         09A0UX4f3dkSVUEbfJwWGkhrqKiWT9+1Wy4hX653tlCQLMR87JjDgVXnLa91YxBuMa6J
         Oo3w==
X-Forwarded-Encrypted: i=1; AL+hErHpLRonMgdYzAZsqngsWZAzcdyhiYyxFGR1ykh0EerWTp0A2f5ue05wNh+4BZxvEV6sU1eDIEhHDseOzamdJG4qqA==@lists.openembedded.org
X-Gm-Message-State: AB4q+uHq1Axy77N4nNMXVd5fNILsDWqyGmRH6vhAfILCYmLOGTM8Hlex
	myhE1wzuR4AqOVgyo/UN5ZbuG4Z4v1VnPoJM2ycJQepislsOF3a5U8GycgT/Jovfqx82NGIbPNH
	xpQDv+Hc=
X-Gm-Gg: AZFdTZfzlqw5Os2EQnB7Wpps9WB+FqoPNaS8LNRlT01dShkkda/OFksDMyorxejQTSp
	lbOKZIfMWsq+ysa1b9SF/wCPzk+znI6rCVMEIu6N9sZ+RRCihVqDLfz1H4EdUpw+qN5o3BTqmc0
	SG489egPxKPAkFBkpHbBhLzxCinVXcjk0lNGNn+HKuRpLERZLRXMZGw+1V4FexLc0CTRqnJqH0U
	PmXk4UsdwxYYWoTaSBYBkd4vudK/0q3EHAxG8M0vN8FWwYVltkU6Bj3MxrUiGx1xHg3U5LJ3GdT
	aLbbxeu9cvfTshCZGSAGtoEuWEwEWOIXz0HDLV7r8GN1jrzsupaBZxa5i4T/7u3NQ3hb0qoL3bM
	SlJikt1mjNm82wmR/CmmKw46EL682qtf2uSiXZh0xpsN4FrvIu87jbiaTEfKkNp6IR0R4A6lymu
	RQPpv1ytfjMXF/3C4+G57f2SQPlg1BvgiH+cMRPy8Fjp9ll6TTBcoCL6Ydyv5iCFLRQKm0tycah
	fMGhZkI12/gsmjlkNHmjBAg8/jA4kqarYtjpqChOX6QTvAup7IruGrThwXnEzTJubgK1ZFiIhZl
	ry1HUq9lWi00kLMT2HfnJKi8FCrteE2efxOx0sPeRZ8HB91uYmy1BTDgr5q3Pf4pnwiecOV6wXP
	OLdDoP+jXEcYE8Jve+PKXWUllWNo57PadXkg=
X-Received: by 2002:adf:e002:0:10b0:4ef:fa6f:8ae7 with SMTP id ffacd0b85a97d-4effb7a758cmr3812007f8f.5.1797957570375;
        Tue, 22 Dec 2026 08:39:30 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from localhost (static-css-ccs-204145.business.bouyguestelecom.com. [176.157.204.145])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f13e2bfac3sm24707f8f.39.2026.12.22.08.39.29
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 08:39:29 -0800 (PST)
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 22 Dec 2026 17:39:29 +0100
Message-Id: <DNRERKUPHUJU.14469P9F2J7BD@smile.fr>
Subject: Re: [OE-core] [PATCH] screen: Fix for CVE-2026-71409 CVE-2026-71410
 CVE-2026-71411
From: "Yoann Congal" <yoann.congal@smile.fr>
To: <peter.marko@siemens.com>, "parth.kansara@einfochips.com"
 <parth.kansara@einfochips.com>, "openembedded-core@lists.openembedded.org"
 <openembedded-core@lists.openembedded.org>
X-Mailer: aerc 0.20.0
References: <20261215122731.3016487-1-parth.kansara@einfochips.com>
 <18F16D2FAF6092E1.537320@lists.openembedded.org>
 <AS8PR10MB50736234C49C7C3F4975CCB3FD5F2@AS8PR10MB5073.EURPRD10.PROD.OUTLOOK.COM>
In-Reply-To: <AS8PR10MB50736234C49C7C3F4975CCB3FD5F2@AS8PR10MB5073.EURPRD10.PROD.OUTLOOK.COM>
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 22 Dec 2026 16:39:32 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253571

Hello,

On Tue Dec 15, 2026 at 1:30 PM CET, Peter Marko via openembedded-core wrote=
:
> Additionally, why patch these CVEs instead of backporting upgrade commit?
> Are there some API changes in 5.0.2?

(Just to follow up in this thread)
Upgrades look incompatible with our policy:
https://lore.kernel.org/openembedded-core/DNNT5DON8BRI.160YAT07IEZRD@smile.=
fr/


> Peter
>
>> -----Original Message-----
>> From: Peter Marko via openembedded-core
>> <peter.marko=3Dsiemens.com@lists.openembedded.org>
>> Sent: Tuesday, December 15, 2026 1:30 PM
>> To: parth.kansara@einfochips.com; openembedded-
>> core@lists.openembedded.org
>> Subject: Re: [OE-core] [PATCH] screen: Fix for CVE-2026-71409 CVE-2026-
>> 71410 CVE-2026-71411
>>=20
>> I think you wanted to add [wrynose] tag to this patch.
>> Peter

Parth, can you resend this with the [wrynose] tag so I don't loose track
of this patch?

>> > -----Original Message-----
>> > From: Parth Kansara via openembedded-core
>> > <parth.kansara=3Deinfochips.com@lists.openembedded.org>
>> > Sent: Tuesday, December 15, 2026 1:27 PM
>> > To: openembedded-core@lists.openembedded.org
>> > Subject: [OE-core] [PATCH] screen: Fix for CVE-2026-71409 CVE-2026-714=
10
>> > CVE-2026-71411
>> >
>> > Pick the patch from [1], [2], and [3] , also referenced in the NVD rep=
ort [4], [5] and
>> > [6].
>> >
>> > [1] https://cgit.git.savannah.gnu.org/cgit/screen.git/commit/?h=3Dscre=
en-
>> > v5&id=3D15a1481ad85309835c466a49f99a55537a78d596
>> > [2] https://cgit.git.savannah.gnu.org/cgit/screen.git/commit/?h=3Dscre=
en-
>> > v5&id=3D21aef43ea720b5c810b913830e3add075e517dbb
>> > [3] https://cgit.git.savannah.gnu.org/cgit/screen.git/commit/?h=3Dscre=
en-
>> > v5&id=3D3dea5ff20c58ad497062d094b6a9b80a7535a7db
>> > [4] https://nvd.nist.gov/vuln/detail/cve-2026-71409
>> > [5] https://nvd.nist.gov/vuln/detail/cve-2026-71410
>> > [6] https://nvd.nist.gov/vuln/detail/cve-2026-71411
>> >
>> > Signed-off-by: Parth Kansara <parth.kansara@einfochips.com>
>> > ---
>> >  .../screen/screen/CVE-2026-71409.patch        | 44 +++++++++++++
>> >  ...-71409_CVE-2026-71410_CVE-2026-71411.patch | 65
>> > +++++++++++++++++++
>> >  .../CVE-2026-71410_CVE-2026-71411.patch       | 51 +++++++++++++++
>> >  meta/recipes-extended/screen/screen_5.0.1.bb  |  3 +
>> >  4 files changed, 163 insertions(+)
>> >  create mode 100644 meta/recipes-extended/screen/screen/CVE-2026-
>> > 71409.patch
>> >  create mode 100644 meta/recipes-extended/screen/screen/CVE-2026-
>> > 71409_CVE-2026-71410_CVE-2026-71411.patch
>> >  create mode 100644 meta/recipes-extended/screen/screen/CVE-2026-
>> > 71410_CVE-2026-71411.patch

Regards,
--=20
Yoann Congal
Smile ECS

