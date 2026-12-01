Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.15174.1796143287473767313
 for <openembedded-core@lists.openembedded.org>;
 Tue, 01 Dec 2026 08:41:27 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=Wh4KbSYz;
 spf=pass (domain: smile.fr, ip: 209.85.128.47, mailfrom: yoann.congal@smile.fr)
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bb5b8ef642so99721695e9.1
        for <openembedded-core@lists.openembedded.org>; Tue, 01 Dec 2026 08:41:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1796143285; x=1796748085; darn=lists.openembedded.org;
        h=in-reply-to:references:cc:from:subject:to:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=zR9EkOBRS+RNqVxhAndF8/CyRp4hvH51kazO3lMud6k=;
        b=Wh4KbSYzHa2j1Nt9Ylg10JleNFkimTeFHUNkDto9wqAzCVtsiZo1nhPRUxWJyPA2wt
         1zFqLbvBW5QOzAwhf5nHh+RsljwIrJ+tc0fAvWAP6OOG3kLgxeXHxtJezBBUxGkJc7qV
         jnUNO5oaQNka0a13Qm/LVTzKwBnii2NXq/8ZXGLCQ7RC0h3IAjg4+MmuGahpYil8kayt
         Bd0gewAJegpLuMiYlsWT5DeIAXyAtIC51FGtWd0JvevICBuzVqCLYWlF4iGGbK2rHhkk
         w70EqnlmoR2ED37BsAusltQAPltGT1uz9vt2XdxOLColXVhuimT7mHbFkUUvLi3VPkco
         9RpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796143285; x=1796748085;
        h=in-reply-to:references:cc:from:subject:to:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zR9EkOBRS+RNqVxhAndF8/CyRp4hvH51kazO3lMud6k=;
        b=DvJy1mB6irg1RFV32mofYWKytO6opKQyXnlwuJKw48kdlgJ1kyYZJQ+etdbStRdEZ3
         kvSkEgCRHd0kuesUwQNrJIy+pZcJJs1FwQqrQ4i2RnXC/KVXKYO2BTxDZ+jhwRghWsaq
         F9IyVfZFNqWg4Uo4eH0yBY17YTvEy+m6lUL7cJYrfzw/5/GCLgvd1vmkM7B/ZO94mNNG
         N1qfGN8Fnl6ietjCbxM6YlL+xqjwz0DYrQkS2yciyBE93wJKn8Wy0u+tQcJTMM7tj8Q6
         Hhc5rBtYEkx54xyKyZW9/Nu+Atb3VpG0ogVoje09bwHWuzpn1RB1HcovG01SHlcCxOJn
         qIJA==
X-Forwarded-Encrypted: i=1; AL+hErF47o9pWZhWVIC3q3yfny2qj942zSMvvmqc11dP2ls9kLw0a1xGDltXGwnbmdlVOC1w5vFlFxDy6X+uoX1e3MbEGA==@lists.openembedded.org
X-Gm-Message-State: APuU4Z/zRPv6eh9w5FFZ0KZiWgWQ1vprNDjYdXfhllwHrbWHi19IZS7W
	0xe6ufY4Qeki1XdgbCFf8opxRCiwqegV6UJTP7dP24oGkGa18fjV6VwdV1XseTOtkAY=
X-Gm-Gg: AZFdTZfVUlhltIEoxcVdlO55z4ys257mTO1DzfZuG65r5nrDXnnQbu8uwPm3e3j3CG8
	zQDIlvHO/0vSYEn0z6Z14nTiHig3Hf6rfCebzHm+++FP6KOPSzr/CfeDFNeUH4pqHIEcEkVYyei
	Se7Rmh2EaqO0qRPEmE18T1V7wMXdHN9ZC5knQ4jCDbqCpytMMJqU/fFhCxSive8Qqp9aBsCUUvr
	lWE0CixAXzoIBUcXlD4DsmIMY4Ujl7g+mSOYv+01dBUmVwzpNwENLF2QdVCnhopNaGPQ71BSxNs
	XFbeIOib2yC0W9/lhCeL3FHXO6VU0YNHdcO9ychqyh6w7KqQ2Ql66zj0PWtwkyMtZ6Wj9tBQzXN
	X1IPlff/Oo6GG2LONRYSxgkX/dIUoTuy4qKjf9Ht62RZBxBkXuac4O3Bab5SIhsTulxBvCszipt
	lmnC1VvdjusY+KUihyxJJKZC7Hn26Msrog0wu5VT1ayHGvzKX7TiRpVAfjDudKdoTkKPXrAku1g
	sHAUIZFsMfFltxqcRjzTB8n5+u/xhRQhAlAq44xPGhDQqdiwQjzvnHBt+sFJk0TTmr/Km7pNu1Q
	fNJbgcwULU13OYJB9tpal6ZnnVKt/ggd3NUYHE7RLyDW3TNGVaVHZiHjFQ4h+FUBD+vNZWwbBW2
	1OUJ27ShoH+fiy+6/cg==
X-Received: by 2002:a05:600c:5303:b0:4ba:495c:2f5d with SMTP id 5b1f17b1804b1-4bb8880767amr686198715e9.9.1796143285575;
        Tue, 01 Dec 2026 08:41:25 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from localhost (2a01cb001331aa0020b0c7d5d76130ef.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:20b0:c7d5:d761:30ef])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853ca452sm975234875e9.15.2026.12.01.08.41.24
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 08:41:25 -0800 (PST)
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 01 Dec 2026 17:41:24 +0100
Message-Id: <DN9JNLQ30O3C.QKD78JRFAM2K@smile.fr>
To: "Joao Marcos Costa" <joaomarcos.costa@bootlin.com>, "Devansh Patel -X
 (devanshp - E INFOCHIPS PRIVATE LIMITED at Cisco)" <devanshp@cisco.com>,
 "openembedded-core@lists.openembedded.org"
 <openembedded-core@lists.openembedded.org>
Subject: Re: [OE-core] [scarthgap][PATCH v2 1/3] sqlite3: fix
 CVE-2026-119373
From: "Yoann Congal" <yoann.congal@smile.fr>
Cc: "thomas.petazzoni@bootlin.com" <thomas.petazzoni@bootlin.com>
X-Mailer: aerc 0.20.0
References: <20261125145239.4173659-1-joaomarcos.costa@bootlin.com>
 <20261125145239.4173659-2-joaomarcos.costa@bootlin.com>
 <PH0PR11MB7616D086D123CA668099DA27D3422@PH0PR11MB7616.namprd11.prod.outlook.com> <e8b9b17c-65d4-4267-8049-fe25eba8bb05@bootlin.com>
In-Reply-To: <e8b9b17c-65d4-4267-8049-fe25eba8bb05@bootlin.com>
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 01 Dec 2026 16:41:33 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251759

On Tue Dec 1, 2026 at 2:22 PM CET, Joao Marcos Costa wrote:
> Hello, Devansh (cc Yoann)
>
> On 11/26/26 9:20 AM, Devansh Patel -X (devanshp - E INFOCHIPS PRIVATE=20
> LIMITED at Cisco) wrote:
>> Hi Jo=C3=A3o and Yoann,
>>=20
>> Could you add a Backport Changes: section to the inner=20
>> CVE-2026-119373.patch header? The upstream fix changes ext/fts5/=20
>> fts5_index.c, while this backport applies it to sqlite3.c. Please also=
=20
>> explain why ext/fts5/test/fts5prefix2.test, manifest, and manifest.uuid=
=20
>> are omitted.
>>=20
>> Thanks,
>> Devansh
>> ------------------------------------------------------------------------
>
> Sure, I'm preparing a v3. Same for the other 2 patches in this series.

Devansh, Joao: beware of what is in the current review branch:
https://lore.kernel.org/openembedded-core/cover.1795798718.git.yoann.congal=
@smile.fr/
Can you reply in this^ thread if anything needs changing?

FYI, there is some level of appreciation from me for when I judge if a
"Backport Changes:" is needed/appreciated/required.

For exemple:
* dropping NEWS change is not needed,
* dropping test is appreciated but not required
* and after reading enough sqlite3 patches the source layout change
  becomes obvious so I did not judged it needed this time.

Regards,
--=20
Yoann Congal
Smile ECS

