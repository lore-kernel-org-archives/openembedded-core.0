Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.6589.1798108216713464409
 for <openembedded-core@lists.openembedded.org>;
 Thu, 24 Dec 2026 02:30:17 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=JtnMnA20;
 spf=pass (domain: smile.fr, ip: 209.85.128.44, mailfrom: yoann.congal@smile.fr)
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso22409555e9.1
        for <openembedded-core@lists.openembedded.org>; Thu, 24 Dec 2026 02:30:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1798108215; x=1798713015; darn=lists.openembedded.org;
        h=in-reply-to:references:to:from:subject:message-id:date:content-type
         :content-transfer-encoding:mime-version:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TylT1uGwZSfanI6bkWyocDmonEbG+v05cgWvcaT7ZRs=;
        b=JtnMnA20FYmyvh6xKi+RzCgLHKZSnG302KHbeKl7EKdrBdjN/SsJiapgTFHdmYbLRX
         a+kAHtQcBFv34g2vurz5rRi7DNjhslc1ysyEoue53wNPXcZYf4GAkvtHX94P6w9tdmsT
         mdXR/N5POn5h10pkpCTX9V2A+MYpy9HuWaEwjGTL8uM8GbTEdw9mkf79Vefl2ZlDNt4i
         8pOfj0A3Kzi2xjJGJXVT8u6eVuMkNU2iECH8tQSW21s7nkG6sMHthM/1TKgP30R2D647
         ZrW2qCAoD79LF41C2nLQq/LixFxvRfIEtVMSSzpkOxKolJBjE5KOwWlX+G0IGNKXIspQ
         CKSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798108215; x=1798713015;
        h=in-reply-to:references:to:from:subject:message-id:date:content-type
         :content-transfer-encoding:mime-version:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=TylT1uGwZSfanI6bkWyocDmonEbG+v05cgWvcaT7ZRs=;
        b=VoT86F+dVYeotLwP+++uiIX8Fm/I5ZJPfo4U0bJrdJbREYh0LXOIacPmdi2JGXuYEp
         wuICLrQXaDKkJEwcttSPPNXH3mSFhrb8UZKd5iVjDVw7PyKSn2lNPZlQTvvkiS+WDHpw
         UoV1digZK7z0Q7DjduM4JoBP/RzaE1FsZ4Xqt8X836B7hvHTLdLZbjZBAoG3kKCakxR2
         tRdAVDkZHVzd96gVy62zxjwLvFQLxlPrKvgdRpf/8XLi9yV+2uaNNOE9FZ9LDOFTQ82q
         AW9SNcQA7TB5XctDSgY6fRFX+jtndeamw80Ctop2UQ9SqQqiQw3JAXoL7/cl3ZJyi/ld
         6mhQ==
X-Forwarded-Encrypted: i=1; AL+hErH46+7/qqLZ8BAS2+WKxOrdwJh54LrXldP4pe9+8AUccgZIPqOix4vB+7WVsh3AZlLh0pHjkHvjc4sLgB6fM7Wr3Q==@lists.openembedded.org
X-Gm-Message-State: AB4q+uG/MsVb20PMcB7TEcBtA0qgEhqTWl3y69CLlNP54peOKMgZ48fp
	vDIwnpjWnNQpwMobVlVnR7s0m4anEjx5jahPLOXDeZbesVRomjhuK4gnwJi1hingKQo=
X-Gm-Gg: AZFdTZfR6m4S3tKvH8s8xvv5P+qfVrNKG1saHA2ev12gyUPOqTJt5YEVZkAHo6BgBuj
	zw6iG1oj/aG8OOHT97/Godqi6X0vT+kFrJHkGX3nTzFD7dvmsPXyUnxvfQUWPm5SRfZ6UBjk/aw
	aqov3GX7rO6oOdxY0bLC78rr8CsCTG39iEEroMJfXn1a/buIkAq3OOWN7LqETTy0a9CO296Xvy6
	mSHrn7DLl7fHy0UQGZ76bZSyLGJSwZe7fcsXPevKwwjGMIT+RxjUcrzkmjyFxLjEZtT7srZ3JUp
	Z2WNUwkAa0YE0XHwSOuwTSayMTyPUXwNrHd1AVBCFENruMOrbGjuifsFiBXp5mFtcGPM/DfZiFO
	QY6VZ4m/fnKrWDYi5idGgycUR27YWMkZPEzKbhcw1rgWnT4ZIhzWcNOBT4G/vJTNK9llFpkhQIU
	EOuoYixM3Dy1DDy1FETulMYl2Kkqj8KrsFSIu9ovvt8xeKVoSPvRgcaIGCz3gaC1pk6Qy6G7oSC
	aPljUZwP814dlGh/08djDOkRztxkOMzyOmSYcBBujPWdMe7/m+43gTLpxK/vMAMBD5PGPx6aQ3S
	twpSsyfTHGGQzXoCs4Gp9k8zpZtmZBl9ZREiy/2sx66pcwFAqr7WBk2fDyCbkbQWuuXfVFZBJfb
	P8Ca1SLiIYUeSwMvT3W2FddGl67eMuuPOHi2C/NE=
X-Received: by 2002:a05:600c:4f12:b0:4bd:ce3f:c53 with SMTP id 5b1f17b1804b1-4bdcf8ebae5mr132922365e9.30.1798108215164;
        Thu, 24 Dec 2026 02:30:15 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from localhost (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda3a8ccb2sm320121725e9.1.2026.12.24.02.30.14
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 24 Dec 2026 02:30:14 -0800 (PST)
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Thu, 24 Dec 2026 11:30:14 +0100
Message-Id: <DNSW5Y3CKDSA.12XW844NE4W5T@smile.fr>
Subject: Re: [OE-core][wrynose][PATCH 2/2] expat: fix CVE-2026-124317
From: "Yoann Congal" <yoann.congal@smile.fr>
To: <dkelaiya@cisco.com>, <openembedded-core@lists.openembedded.org>
X-Mailer: aerc 0.20.0
References: <20261125063309.3652971-1-dkelaiya@cisco.com>
 <20261125063309.3652971-3-dkelaiya@cisco.com>
In-Reply-To: <20261125063309.3652971-3-dkelaiya@cisco.com>
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 24 Dec 2026 10:30:23 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253645

On Wed Nov 25, 2026 at 7:33 AM CET, Darsh Kelaiya -X (dkelaiya - E INFOCHIP=
S PRIVATE LIMITED at Cisco) via openembedded-core wrote:
> From: Darsh Kelaiya <dkelaiya@cisco.com>
>
> Backport the unknown-encoding decoder fix [1] identified by [2] to
> Expat 2.8.3. Applications registering multibyte unknown encodings can
> pass truncated input to the conversion callback, causing an
> out-of-bounds read.
>
> Include the upstream regression test [3]. Its custom encoding handler
> asserts that conversion callbacks receive a complete sequence. The
> test reuses the XML_Char helpers from the preceding CVE-2026-115506
> backport.
>
> [1] https://github.com/libexpat/libexpat/commit/3d77567612994172f9d09b46f=
31bb604e16fb08d
> [2] https://nvd.nist.gov/vuln/detail/CVE-2026-124317
> [3] https://github.com/libexpat/libexpat/commit/05075975dc246f5f6c0757d53=
2f22f518850e7af
>
> Signed-off-by: Darsh Kelaiya <dkelaiya@cisco.com>
> ---
>  .../expat/expat/CVE-2026-124317_p1.patch      |  54 +++++++++
>  .../expat/expat/CVE-2026-124317_p2.patch      | 106 ++++++++++++++++++
>  meta/recipes-core/expat/expat_2.8.3.bb        |   2 +
>  3 files changed, 162 insertions(+)
>  create mode 100644 meta/recipes-core/expat/expat/CVE-2026-124317_p1.patc=
h
>  create mode 100644 meta/recipes-core/expat/expat/CVE-2026-124317_p2.patc=
h

Hello,

This patch does not apply on wrynose anymore and will need a
refresh/rebase.

Regards,
--=20
Yoann Congal
Smile ECS

