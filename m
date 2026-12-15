Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.95594.1797322271807173849
 for <openembedded-core@lists.openembedded.org>;
 Tue, 15 Dec 2026 00:11:12 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=mdp6l1Hp;
 spf=pass (domain: smile.fr, ip: 209.85.128.44, mailfrom: yoann.congal@smile.fr)
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so2639845e9.3
        for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 00:11:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1797322270; x=1797927070; darn=lists.openembedded.org;
        h=in-reply-to:references:cc:from:subject:to:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=IGWOA0q6qnzdIHisijkwQ0Q12b/zWSS2elR2roVgPOM=;
        b=mdp6l1HpyVKZOBAy7iujgTPNAvW9xpB4RVl2w0Ofh/r4DmH1hLJs8F2mUfDpwHnwVF
         MmDfHnmDGFAcYHiDekXFs6mcsG9TxDQxevhLyboAafoKHxYkVLSgW82/23tJn3aSDegZ
         U2AQCAoFkAMV3zvSd0jfdO6IoX/mVtbnQxZHijVwZe1veuE+qqimtqZQ6UB4Q+XY/MX4
         giMDC7q6MimS2Vl57KHyZ9Xg3Ukh8q0tF/j7VEQGj0ii9hp1JHedtQLcfrjcdXWJC42C
         vOLB3do4QrCs3RIHzaYfeReehFU1HbscAhSgtEvdoTNCtO+nb7q2h3pNQddsQiu4Vbb+
         g9xA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797322270; x=1797927070;
        h=in-reply-to:references:cc:from:subject:to:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IGWOA0q6qnzdIHisijkwQ0Q12b/zWSS2elR2roVgPOM=;
        b=kWAQOnPydGK48+8wqTm7BKwgljg680AyK0B+OYCxa29H0y4XjetFfXbutBz0IEdaGi
         RFF0s5bhaWCieHgLRMHers70HB7iZan4RhmrRI/Tiy8vZ2uaCjkCuXGRn5EY6ozIcYAV
         bO7ZshpwroXapMbjwysP0RU/flCk2TPbWNXOkXnoeeq7gF1fLt/W9oJgtUqyKL/GsnFQ
         W7l15edIpait5/sMk8QRXQdqXP2U/ph78d6AMdn/fWOtfwxlfq5GbG2ffU5HAZfwEbVX
         HB8uIWXDSxHXHjrDs+EhavMJ8R12B69PG/1G4/Z7chBHrMJE7EMzISRUWmuwkZcAAGPm
         U9Ig==
X-Forwarded-Encrypted: i=1; AL+hErGZSny/XapHVbNPUy7tDMEYgshK2BrDVs8tJM03ODb3EWh7JHWgNADYhlC0dijPWoNLMAUkU7ffYYbbRT1Xuzl9gQ==@lists.openembedded.org
X-Gm-Message-State: APuU4Z+LQlsDaDW8aPntg8fbChJylEA0TmUYAHsMJvmJkwnXdyj+50m1
	QgE8esnVm3BG3EHznSQpdAUvAdicGgUSwB4pMu5J68NrtfOdUmfPPn1ELw2kELES4tI=
X-Gm-Gg: AZFdTZeuZ2iGbVi77GnQxDy04h3nF+/aJaeOwKJ4JfV1WC+QUJ8t3x7mFy6CnWMxh/j
	+0rIP+hhQlknSID2rbdn9Q/jYZbI1dYP8bNSyNyrRqAdiB/OcmI3r36GF0mGY5K66svYumEhgKG
	CjeJgyUWPdu66PLnk+VEZNw4bWhuofDBDg+Voe2NLAjmrlSP1zlPwo0EnyHWsGWeGqceFyG5p/7
	OdF8CDdwOmbpEAwyUkSBMnbewpz9BWyNcJZL8+t/oCTKO3bKVX2oMxEx9idxIyKgoRx6N4H7lii
	ZdqeypT7R+/z9cWX2VuyZ9uDyHqVkWrdHSdFzkFe8XmdM3+MOXliMboh4skhj6dYZMqkfr8O4gk
	1Wmh8vynz1/WtoWYQ4JomRDSScQ7L7I3iYjYarh8j2TKpZoROld38pns3bMWREG6tAYiDIRYyxH
	0jj9E+yuSVhrwlRKzMQK3rylKcVgyCVNCah9CmO1Y9SMhwxww2dPVwEs2zzcpGpnsWdyW3icCSC
	VGjxjGkoaW3EahRinM2HgRB7M37CEHHKFLcSUg5lfWuW9dyycTlwpT+ib4XrSfnsu+0WXeoUtWL
	3G8yCIZCzt+FIMBr6eIlIeKRai7ZA02s7QvV20/DYkNNc5/8hd9MB+hYI9v6qB3NWe/PaAD5D7J
	0aiGLiF3hsvTalqJeOsemxxH3mxnd9ijg8unR
X-Received: by 2002:a05:600c:a205:b0:4bc:38f2:701d with SMTP id 5b1f17b1804b1-4bc38f27151mr104073985e9.12.1797322270355;
        Tue, 15 Dec 2026 00:11:10 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from localhost (2a02-8440-2600-decd-baa8-9240-7228-91e3.rev.sfr.net. [2a02:8440:2600:decd:baa8:9240:7228:91e3])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfcaf37sm34298495e9.11.2026.12.15.00.11.09
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 00:11:10 -0800 (PST)
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 15 Dec 2026 09:11:08 +0100
Message-Id: <DNL5KJQ8JRXT.184LK0TVF238I@smile.fr>
To: <martin.jansa@gmail.com>, <openembedded-core@lists.openembedded.org>
Subject: Re: [OE-core] [wrynose][PATCH 2/2] oeqa/selftest/sstatetests: Work
 around the removal of i686 uninative
From: "Yoann Congal" <yoann.congal@smile.fr>
Cc: "Richard Purdie" <richard.purdie@linuxfoundation.org>
X-Mailer: aerc 0.20.0
References: <20261202181629.3345336-1-martin.jansa@gmail.com>
 <20261202181629.3345336-2-martin.jansa@gmail.com>
In-Reply-To: <20261202181629.3345336-2-martin.jansa@gmail.com>
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 08:11:17 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252871

On Wed Dec 2, 2026 at 7:16 PM CET, Martin Jansa via openembedded-core wrote=
:
> From: Richard Purdie <richard.purdie@linuxfoundation.org>
>
> Uninative 5.2 is the first version with no i686 support. The tests compar=
ing different
> kinds of sstate are still useful and we really want uninative in those te=
sts too, so
> work around the issue by having i686 refer to the last release for the te=
st.
>
> Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>

Hello,

FYI, you forgot to sign this one. That's fine this time because this is
a clean cherry-pick.

Regards,
--=20
Yoann Congal
Smile ECS

