Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.7540.1796814019698019863
 for <openembedded-core@lists.openembedded.org>;
 Wed, 09 Dec 2026 03:00:20 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=dhfqesek;
 spf=pass (domain: smile.fr, ip: 209.85.128.48, mailfrom: bastien.jauny@smile.fr)
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bb9d8e8e90so7497345e9.3
        for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 03:00:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1796814018; x=1797418818; darn=lists.openembedded.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=o2z+OfiiJBrQ+DYpPIWIZKNl5tHu71Ax2MFPj4BWlss=;
        b=dhfqesekZJtrQyOr5XFhJmblMTKbcOZH8qA4NJ4J1s90Zxh8qFY3rFD1Qbc/kX/lfg
         v9DFvKVeAOc+RFsE4JHkydfqpKcuuM8mRlRILJ36DHB7zzjnga8sEQaimJa6hc9dSY7W
         ExRisegNkKLYOadKpJUx5aA0/x+IvY490BrSBW54X9IkWFOqGceKfskaIfR9oiu2nG2w
         uM/RMRtLJ16ox8dgzI5bnr2px1vlII7cF4J5gt7z1TM34l9c9qhSxy19oX2pHRyhW/my
         FazXzZ6gJhAWE6FIzc/dVok3z27EmP2vCggBfuxmhoRTXgruca+U3m6+8QqF5XI0SSCk
         9iLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796814018; x=1797418818;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=o2z+OfiiJBrQ+DYpPIWIZKNl5tHu71Ax2MFPj4BWlss=;
        b=WGN5B73geT0UeO/eMsBjjJoMqb73qGQmMdxgENpD7mAN6MOzgDLunfdzegGLrWK6aJ
         bVymb2Vk5Jnnt7kYPL0o8XIezD173deVY0JDLqfLY8ZX5wDt/5A+k/mW7sDyzgbhNhti
         F3+lIdVgDRVOIKVGSHLM4HeltcA/dnRQd6RETz9WWkVEaMiPtnK19l9GDpUcUFT1uPnD
         8cZiJUEVx28w/wK0U7uu6ZbClu2KRD4K6CsUT2Q6Skp84PeioBs58FMjWS5vznIcczSD
         7GgrVxv6nOos9eciJ3yq5p+YZKFB2OTVTdyw+cDnL5HwVqu4MlIf9ywonYP5mw37SEXf
         IsEg==
X-Forwarded-Encrypted: i=1; AL+hErGO/80HYHLjZ9Ha7Fu0grM5jGB/3UjsiTI0g+6UH8TBMQXhTKZW9vpdVn9o8BC5IgoxjXFg/TUS5oiXSXZTUtaMFg==@lists.openembedded.org
X-Gm-Message-State: APuU4Z9uqcfH8vdtUL/8aZmuXKXsuVWbvmxrzisdS26pZ0tIS5IZSkvJ
	LsUgiLwIom6RC1oKWuZATSx5Ps91J9T2MP8a4bH2TwYfAIeptUVXvRfa7KBpQqZTRoA=
X-Gm-Gg: AZFdTZebLFhPXAXU2w7UW/9h/A9y8gQPr4Ykjg6WXSoQHaBqrPksgYqLwtUr9gH8PN5
	goAjWITxaWG2jcplffSwaIlYCBfpVELzP3MCoolRIt+tzOotb1xk+xDgY4L//3qHq6x1kDggU0V
	/eGaQRtZtCLu9vI8LjHRiZPPK/8Vh2uAFWuRGEl7zVmV+WEOePhd2W5q1pTZIRDQ5Ic9OHNje5m
	u51189XpA8r7yulUnS9TcKrEuKXNssCARVMxcXeFydwB69MaiWau5EHZTKww1lSxkzQPNKs5t7r
	8cwg1Z0/0IGEJOsiQWnHrYhywcNkdSlTS93GILVycyw2HRiVgA3ZCYS1OWklLLsFljOA1oV3fGB
	k86Y1u8kCT70QMYTD2VrjtQwbBAVTrrmCC/qVbT/d96uE92uDPO+CBQwh+z6Sm/07Rb8V5DwsBy
	iKIKd7aKbUzz36REvMOVnOf+28Is3eYfklJhjKwcmrpIlR15fL0jr6UTRHeJkPxi1I1pfUypvpJ
	Rs2VzTVthObYav8nJZKM3HDjDTgvsOg3HHY+vRoxwGKn2oeESX+uYdZSqSdAmhk1mkH9/BhFS9M
	8rJwUAZ2ecup5oKcSiIUDk/QDne56cblfQHP+WT4ntmICEH+zl0GUhPHCtgzvX2dmgD68IDVDIj
	4WUCDRbTd0FlksUXMfhWl/vD5Wru0r6DJ5kwmQA5xer4fKdw=
X-Received: by 2002:a05:600c:46cd:b0:4bc:8f7:5e5f with SMTP id 5b1f17b1804b1-4bc0ed5198cmr45297145e9.29.1796814017606;
        Wed, 09 Dec 2026 03:00:17 -0800 (PST)
Return-Path: <bastien.jauny@smile.fr>
Received: from localhost (static-css-ccs-204145.business.bouyguestelecom.com. [176.157.204.145])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc11d999a7sm36357095e9.6.2026.12.09.03.00.16
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 03:00:17 -0800 (PST)
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Wed, 09 Dec 2026 12:00:14 +0100
Message-Id: <DNG5EQZDYQ4L.1MCJ85FAMBS5M@smile.fr>
Cc: <yoann.congal@smile.fr>
Subject: Re: [OE-core] [wrynose][PATCH] systemd: Fix resolve hook stall
 before network-pre.target
From: "Bastien Jauny" <bastien.jauny@smile.fr>
To: <niko.mauno@vaisala.com>, <openembedded-core@lists.openembedded.org>
X-Mailer: aerc 0.17.0
References: <20261120142857.13769-1-niko.mauno@vaisala.com>
In-Reply-To: <20261120142857.13769-1-niko.mauno@vaisala.com>
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 11:00:29 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252371

On Fri Nov 20, 2026 at 3:28 PM CET, Niko Mauno via openembedded-core wrote:
> systemd-networkd-resolve-hook.socket is ordered before sockets.target,
> so it listens long before systemd-networkd.service can start after
> network-pre.target. Until networkd answers, systemd-resolved sends
> every lookup not found in /etc/hosts to the hook, and each one waits
> 30 s for the hook query to time out:
>
>   systemd-resolved[134]: Query on hook '/run/systemd/resolve.hook/io.syst=
emd.Network' failed with error 'io.systemd.TimedOut', ignoring.
>
> Backport systemd commits 37adb410a2b6 and 20572a8938dd, which order the
> socket after network-pre.target and drop Before=3Dsockets.target to avoid
> an ordering cycle. They are in systemd 259.7 and 261; OE-Core master
> already has them. Lookups made later, while other ordering still holds
> networkd back, keep waiting on the hook.
>
> Tested on qemux86-64 with systemd-resolved: a lookup ordered before
> network-pre.target now returns at once instead of after 30 s, and
> networkd and the hook socket start with no ordering cycles.
>
> AI-Generated: Uses Claude Code (Claude Opus 5.5)
> Signed-off-by: Niko Mauno <niko.mauno@vaisala.com>
> ---
>  ...e-sockets.target-from-networkd-resol.patch | 43 +++++++++++++++++++
>  ...workd-resolve-hook-After-network-pre.patch | 36 ++++++++++++++++
>  meta/recipes-core/systemd/systemd_259.5.bb    |  2 +
>  3 files changed, 81 insertions(+)
>  create mode 100644 meta/recipes-core/systemd/systemd/0001-units-drop-Bef=
ore-sockets.target-from-networkd-resol.patch
>  create mode 100644 meta/recipes-core/systemd/systemd/0001-units-order-ne=
tworkd-resolve-hook-After-network-pre.patch
>

Hi, thanks for the patch.

I'll put this on hold for now due to a pending systemd upgrade in the revie=
w queue=20
that would eventually include these commits.

Regards,
--=20
Bastien Jauny
Smile

