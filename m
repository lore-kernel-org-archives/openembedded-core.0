Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.29307.1798460238978235131
 for <openembedded-core@lists.openembedded.org>;
 Mon, 28 Dec 2026 04:17:19 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=j9xYOKsg;
 spf=pass (domain: smile.fr, ip: 209.85.128.50, mailfrom: yoann.congal@smile.fr)
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so44994115e9.2
        for <openembedded-core@lists.openembedded.org>; Mon, 28 Dec 2026 04:17:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1798460237; x=1799065037; darn=lists.openembedded.org;
        h=references:in-reply-to:cc:from:subject:to:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Z5EE4FW6lC1uZvvwFATt0GjSsxOoZpqaOzLbxX2x0MU=;
        b=j9xYOKsgk4W0yfJQvmIZI5GbTXx5v7vQ8YRPAyA92Wr/JavgiuYICCslzxEo+yhqvZ
         zfby4YqhOIK/yqpwAsK6B3GMW6hJ2asSmifOPkE5dmALD5HKAvd18o7wDwwOw8Q7y3Cf
         0gb4ruSBqFxpuwqXj0ZrksQLhq2PuPcBiGRB0Ik4SsISS+8lEx72vlnpapHCKs/AT0Kq
         yQGB/EXLH1PUa9/g1nCB9VTagFo8c7VHht0BSEEfQCdWQwbeXEHNLw9w+fBAZaiRTBIp
         x8z4ComLg6WuIf1kXdKqFxzqsScQA/T7gGTu3gMcldynH7o++CTTO5r7j/NEvj0ReKjA
         w1+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798460237; x=1799065037;
        h=references:in-reply-to:cc:from:subject:to:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Z5EE4FW6lC1uZvvwFATt0GjSsxOoZpqaOzLbxX2x0MU=;
        b=i+5QZzk5vMSDDVy4piTfx0IO9FuckLpjFKK37R1ffermrctyaZh37xv3uz6XKHbzpK
         DSAblJK8RjrCPQgk/fBjscNqCTDnzFoq7gn5Gc1jrR9N1kZ1fRGCJA7JRirQ6gPzew73
         nEpn+vbKv7C7OjEjZzl66atVbkzxozmcIfpMlZKoBrQEfnmTMrw4Gq99Wh3CkDgNWaiB
         sCaXjE850HFAw7X07/Wfy1f2uQvjNIAlewNurjgZUqb2sm1Q3R6jVAApF+T8fG+193R9
         ZFfm8yXJzmAH1u1Km77z61NAs+DWUCLWW14oxjrrJ79bG+HGB745P9kxTyAuL7nycDzG
         IMwg==
X-Gm-Message-State: AB4q+uGEj7JObSzB1qDP/jfLdBi1T3nBkBHaY4tASrqy2YRVeHG4exOb
	t+GARtWrmw2TLnhS9tR6IBC2bylZv1vhL7xj1URt4a4IIdHOt6DewLhT8/Nq/mGH6gA=
X-Gm-Gg: AZFdTZe/ct3aCcEunGSHakW8ey9VvJcfC25CtCDFZFcJfoko1E/SCy8GWo0dTGQPpnN
	i1jfNaBgFK9RVEEQpM87gxykCx7PM3C0UGg5T0thc/7VGw/QCRpIYvWAQ5zRrHwRs3MtHJ1/Hvm
	/Ggws+Pwny0UCK4jjT64M3+DQkjzAEzG0nId2Q6SVk7JR6Lyioyr+p6UtE9zCxfn2jbFJFnGzTB
	Ij5fNqffY/2yTUlCI/PxhYzosgvLo2RFbs2nfyGUnGdGoRbjPOi7+B3PBa/WkaEhXbYQiz9fLhV
	RkF2FqrDkVFT+xT7JiT0e0dtRD5QSnTsDnty4QKnZPsX7O0mTSM9CPEVlaPFTuIp/A+6DbtDa3u
	WJsjpSNTKp9lXibTfB5XXPjEMHpJxU5GGXfGkNr9IwceRRG4E91rqidQ+YMlC64JA5b3V2pkQ3/
	KeYGo3OEvAi1TsYk+EEJ1rC50gmuEHLKg3wbseq3ZSwZjcxWAJrNK3P+3uj9lu5ovAh5vZT9Sd0
	KLIhnVdzV3VPCAdODwS5KUxSfk3jx7sSIbNgZYGwdaeo0GALZIa4siCyVMIoJ+OgaDfE1yZl13+
	KJ4WjxkWqo/92+94sP8keGdv/fpUk/x8QGokFKOQXRFvC/CN2DgJDrNk53MIKFe4JCUA8G9sAG0
	TS/97IEieotoM1K6WOsnxPZRFDkj3RGg/2DEEhijcM2U+MHvqqvNLZt/vUUIk
X-Received: by 2002:a05:600c:46c9:b0:4bd:d23e:5ad9 with SMTP id 5b1f17b1804b1-4bdd23e5f27mr316618715e9.29.1798460237220;
        Mon, 28 Dec 2026 04:17:17 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from localhost (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efc12e8f12sm52446134f8f.37.2026.12.28.04.17.16
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 28 Dec 2026 04:17:16 -0800 (PST)
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 28 Dec 2026 13:17:16 +0100
Message-Id: <DNWCY2VXG7XJ.32QBKFX9Z97NU@smile.fr>
To: "Jaipaul Cheernam" <jaipaul.cheernam@est.tech>
Subject: Re: [scarthgap][PATCH 2/8] libsoup: upgrade 3.4.4 -> 3.4.5
From: "Yoann Congal" <yoann.congal@smile.fr>
Cc: <openembedded-core@lists.openembedded.org>
In-Reply-To: <20261218124518.54785-3-jaipaul.cheernam@est.tech>
References: <20261218124518.54785-1-jaipaul.cheernam@est.tech>
 <20261218124518.54785-3-jaipaul.cheernam@est.tech>
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 28 Dec 2026 12:17:24 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253760

Hi Jaipaul,

On Fri Dec 18, 2026 at 1:45 PM CET, Jaipaul Cheernam wrote:
> Drop patches included in the release:
>   - CVE-2024-52531-3.patch
>   - CVE-2024-52532-0001.patch
>   - CVE-2024-52532-0002.patch

Dropping these two makes cve-check report CVE-2024-52532 as Unpatched again=
: the
fix is in 3.4.5, but NVD lists every libsoup before 3.6.1 as
affected[0].

>   - CVE-2025-32050.patch
>   - CVE-2025-32051-1.patch
>   - CVE-2025-32051-2.patch
>   - CVE-2025-32052.patch
>   - CVE-2025-32053.patch
>
> Release information: [1]
>
> Changes in libsoup from 3.4.4 to 3.4.5:
>
> * Fix possible NULL deref in `soup_uri_decode_data_uri()`
> * Fix possible overflow in `SoupContentSniffer`
> * Fix assertion in `soup_uri_decode_data_uri()` on URLs with a path
>   starting with `//`
> * websocket: Fix possibility of being stuck in a read loop
>
> [1] https://gitlab.gnome.org/GNOME/libsoup/-/blob/3.4.5/NEWS
>
> Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>

Can you send a v2 which adds this to libsoup_3.4.5.bb?

  CVE_STATUS[CVE-2024-52532] =3D "cpe-stable-backport: Fixed in v3.4.5"

I checked with cve-check on scarthgap: CVE-2024-52532 is Unpatched with
this patch, and Patched once that line is added.

A v2 of this patch alone is enough, no need to resend the whole series.

You can also ping CVE databases (NVD, CISA-ADP both still list "< 3.6.1")
to make them update the data.

Regards,
--=20
Yoann Congal
Smile ECS
