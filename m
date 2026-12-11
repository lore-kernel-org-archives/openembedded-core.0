Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.15406.1797005544235514714
 for <openembedded-core@lists.openembedded.org>;
 Fri, 11 Dec 2026 08:12:24 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=gy/YYJWx;
 spf=pass (domain: smile.fr, ip: 209.85.128.43, mailfrom: yoann.congal@smile.fr)
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bc1b6e4ef0so10353345e9.3
        for <openembedded-core@lists.openembedded.org>; Fri, 11 Dec 2026 08:12:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1797005543; x=1797610343; darn=lists.openembedded.org;
        h=in-reply-to:references:from:subject:to:message-id:date:content-type
         :content-transfer-encoding:mime-version:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hr0THvcvUYEYiI9CREe8ZDX3i3N6Q1q773FpMCBkqug=;
        b=gy/YYJWxl3IfBUMPTGVlq1kcdpJLA0ZAojm4TYZOZH+hghJXRvCrLOtYGwhQPj3mAB
         7FBfGLnalWNVMFCrfF0G2opYjjk6X6G438hdIpC1DovgLc8hBwJPWmoC0qCarOlK6mRU
         0GluLLorggF0Pxq+0Ds23W09KUZDaov9OepAMKKxk2V72vJ+btoapcHP6kp5CDp7RVnL
         lW3PdQYdA+8+p+c6PaJgfN1gP2uO+ysd/1zcJ1vLXcPSih8uenu9GgkMlGPDw2ZsxOVJ
         i8RaduoDXr/mWTd5v54KxtPhHG7xWP8OhyLNgHRIcZr4wLflvbHtBZ9mDSFRsDosceAA
         W7sw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797005543; x=1797610343;
        h=in-reply-to:references:from:subject:to:message-id:date:content-type
         :content-transfer-encoding:mime-version:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=hr0THvcvUYEYiI9CREe8ZDX3i3N6Q1q773FpMCBkqug=;
        b=l9Y42cJy3aEf82RW1OoBwXvHU79rLJ6dnQOcUP1+eq6qJRuLYNMQOv+R3ZJU5gXLpJ
         6pyGOm+6bthiqbzqzZXIHCdyxPNG5YX6kT/tEv/QYgLZaxip9vEGSQriGObt2zW0ihM1
         0h0Aj5fxXAHPTGMB6THgCsNyNAhDVE+WOXlCckp1cmF3F0Y5TokWQVQroKv5xJh7T115
         fsIhk7rEdF7Hiyl0SAjGkeL6QyM6qkLWHlVigOwwRAHO3e+rHsapor3zRr7+4arP+fNh
         sxM6oDnPFQFHp3bkdSEj3nlCTdSEDPAMDETqc9f4hjxid8YOrSrTNZd5yEGCy2OHi3Rr
         5MXQ==
X-Forwarded-Encrypted: i=1; AL+hErH8zwpG5m7XUO8UMwFXGmMbjffWOLp4ncLxIV2Ql5ZLOgZU2KxsOIAXSxrhsg7y5/q6TuIFAIcJBRPzXlxRnMsyYw==@lists.openembedded.org
X-Gm-Message-State: AB4q+uFGFPl+rpQtk+p41AR1xIR0YSaAwAwGhdhILLix9PO8YfT338BA
	Ji+7+gs4r0cFLxjyiGQAQVFAFq1XKLXbsloPgxdHzdz+/BIUG6NZwKsT59Zoz5ehZS8=
X-Gm-Gg: AZFdTZcckutvMGJQEbjGxmjHQmwUjQNcqeraE26IisGsZgtbA/n7A0W+krJJo3gOE3w
	FQbKdsWVzDdhtH/Lyd3FWnJRiMTgOdcns+a0pXy25oe/Bu6bc5yq/ZGndFTo8aAtNNupz71UvcA
	8S3sZoX/TJqDcN8cV5yaEZ6uKqr95JZFP0w1RQVC7W4nn/TQiAs2CQZG0JtMT6QZg3opHqLcM4U
	XweorpZ7FlSE1wMVuLqMVQIwFRMR4goaKEpdAJvZqsKvuJoBHfyDGReQa2P6GOIUHRuH1HO4e9y
	GMLlTiDMtjYXrgOrV++dEZTR1QyyyEuxPafemsgfsGgAu0g5YhJadlwbWoT2hsLwGMkrzSOHt8i
	ST/9QGAmeIAs+9/PqEsB97NoPwFH315JIj48k/F3did0fX8n1vDafoTCJpGIjOI0VhWmQNYwy6k
	abyO1Quido1W4fJ0A2rqTLy39micAn+2qc8dhYXUJigp26FtyZm8b9Z2LjExhwshrQUeVWpRIzn
	GuYpWZ9b9J2UtnPu+pGCf0agA44wwZyig61QOkCmUk3HoRgYldq0RRqjAC0l8N2ldY1/XaGWbXv
	6kJpNVrQ3j/rr7uZTfurKG34QgipNR46Lk+CTe04KoRF9ySZAKu7odzQPZWn7of0kJUvo3YO1nF
	F4TF55diiLs0mSeaz3iEVWOWvpovpHHZWXCzN4Q==
X-Received: by 2002:a05:6000:2988:10b0:4df:5d59:5dc with SMTP id ffacd0b85a97d-4e33ddecfcbmr4748804f8f.15.1797005542497;
        Fri, 11 Dec 2026 08:12:22 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from localhost (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e342534683sm6311749f8f.41.2026.12.11.08.12.21
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 08:12:22 -0800 (PST)
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Fri, 11 Dec 2026 17:12:21 +0100
Message-Id: <DNI1AT9I0T66.2N08EAXPFM07J@smile.fr>
To: <dkelaiya@cisco.com>, <openembedded-core@lists.openembedded.org>
Subject: Re: [OE-core][wrynose][PATCH v3] curl: fix CVE-2026-80231
From: "Yoann Congal" <yoann.congal@smile.fr>
X-Mailer: aerc 0.20.0
References: <20261128090756.2595052-1-dkelaiya@cisco.com>
In-Reply-To: <20261128090756.2595052-1-dkelaiya@cisco.com>
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 11 Dec 2026 16:12:29 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252666

On Sat Nov 28, 2026 at 10:07 AM CET, Darsh Kelaiya -X (dkelaiya - E INFOCHI=
PS PRIVATE LIMITED at Cisco) via openembedded-core wrote:
> From: Darsh Kelaiya <dkelaiya@cisco.com>
>
> Backport the native CA connection-reuse fix [1] against the current
> Wrynose curl 8.19.0 recipe.
>
> Move the effective native CA setting into the primary SSL configuration
> and include it in connection matching and cloning. Update each affected
> TLS backend to read the connection setting using the curl 8.19.0 layout.
> The upstream advisory is referenced in [2].
>
> Adapt the option setter and default CA setup to the existing code and
> extend unit3303 with independent origin and proxy native-CA cloning
> and connection-matching checks.
>
> [1] https://github.com/curl/curl/commit/7be1e70cb6bcd83e130ecfe8cb91b6a7d=
cdeff42
> [2] https://curl.se/docs/CVE-2026-80231.html
>
> Signed-off-by: Darsh Kelaiya <dkelaiya@cisco.com>
> ---
> Changes in v3:
> - Refresh directly against current Wrynose without held patches 1-3/5.
> - Adapt native-CA assignments in the existing option setter and TLS
>   configuration setup, removing the CVE-2026-11564 dependency.
> - Add independent unit3303 checks for native-CA cloning and connection
>   matching for origin and proxy, with raw SSL options unchanged.
> - Remove the optional local cherry-pick footer.
> ---
>  .../curl/curl/CVE-2026-80231.patch            | 286 ++++++++++++++++++
>  meta/recipes-support/curl/curl_8.19.0.bb      |   1 +
>  2 files changed, 287 insertions(+)
>  create mode 100644 meta/recipes-support/curl/curl/CVE-2026-80231.patch

Hello Darsh,

I have removed both patches of yours from my wrynose queue, because they
do conflict with each other:
- [wrynose,v3] curl: fix CVE-2026-80231
  https://patchwork.yoctoproject.org/patch/106219/
- [wrynose,v3,2/3] curl: fix CVE-2026-11564
  https://patchwork.yoctoproject.org/patch/107722/

With the CVE-2026-80231 patch applied first, curl do_patch fails:

  Applying patch CVE-2026-11564.patch
  patching file lib/setopt.c
  Hunk #1 FAILED at 407.

CVE-2026-80231 changes "ssl->native_ca_store" to "config->native_ca_store"
in set_ssl_options(), and CVE-2026-11564 removes set_ssl_options() using th=
e
old line as context. Refreshing that hunk is not enough: the new
ssl_easy_config_compl_options() from CVE-2026-11564 sets
sslc->native_ca_store, which CVE-2026-80231 moves to ssl_primary_config, so
it would not build either.

Interrestingly, upstream fixed them in the other order:
- CVE-2026-11564: https://github.com/curl/curl/commit/d69bfad3fa3daf5e72331=
f6870667607828d5891 (June)
- CVE-2026-80231: https://github.com/curl/curl/commit/7be1e70cb6bcd83e130ec=
fe8cb91b6a7dcdeff42 (August)
The second one already updates ssl_easy_config_compl_options().

Could you send a new series in upstream order, with CVE-2026-11564 and its
dependent patches first and CVE-2026-80231 on top of it? Please check that =
it
applies and builds with your other curl patches for wrynose
(CVE-2026-8926 and CVE-2026-80255 from series 54630,
https://patchwork.yoctoproject.org/project/oe-core/list/?series=3D54630).
I am keeping those two in the queue for now.

Thanks,
--=20
Yoann Congal
Smile ECS

