Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.16637.1797008740699994313
 for <openembedded-core@lists.openembedded.org>;
 Fri, 11 Dec 2026 09:05:41 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=MJgKGNyY;
 spf=pass (domain: smile.fr, ip: 209.85.221.51, mailfrom: yoann.congal@smile.fr)
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4a5024b3c28so520284f8f.0
        for <openembedded-core@lists.openembedded.org>; Fri, 11 Dec 2026 09:05:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1797008739; x=1797613539; darn=lists.openembedded.org;
        h=in-reply-to:references:to:from:subject:message-id:date:content-type
         :content-transfer-encoding:mime-version:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4aO+AXw7Z3F5bbt8o93DhbRl2Y97CgyXNNQXFjCje+c=;
        b=MJgKGNyYLqYX6AfEOeHLYjJVsZAhqWL0pt8FytFaa5Vs2NCXBXpnoZf8IIzx2Z6Mgo
         nxseTKIKh1Jb6a2vfuX7BpJfuLIKYGcSKH9nTJ108nMA6zMXB3EWKe4Z4f2BgoK8KSu7
         2HXP/cpR3Flai1+iaKyej1wh3HZdPyZtR1iAr/91wlXBpaSOEB7CxJh7TwuiX1jVLNNs
         svzn9VWH4DI//y9gKwUaWaLnK0lVpTeiYOHqGepwi6tYX/vv2evFegRmQDv6QWfxdBFI
         3/MWlTyEEwVkZytL72L8hmcUKb01lmEaY5GQSR7gtif56DUM9+3WadQz1Cu7qfKpXNyF
         pn+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797008739; x=1797613539;
        h=in-reply-to:references:to:from:subject:message-id:date:content-type
         :content-transfer-encoding:mime-version:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=4aO+AXw7Z3F5bbt8o93DhbRl2Y97CgyXNNQXFjCje+c=;
        b=dk05sbfRCh+J5JRhT4rIKJXcxxOXaWrHVZOWEOHIj65xG5KgAGuHPlAM3MNBQRfhgH
         HR4MZcgVb5JUANTfM1zezrpUQUVLn3/Tv6nL+OaxvFJONSaEGcJzDhm6M4dwtWDeK9Hd
         DhCGju+lwDZUfZw0qPFPV47wkws6N+5UDKufpNgyWRnnOmwbwKEoSP7W4Y/tamMtVwvp
         g3NMitjN1QfqWafntbD2jUwLlvxRPPmyr3yd+PDV7LXxvOhf1yHrkWhX2vV1SwG8vFWd
         fyi/krnjktYps8vSw4z2hhd7p+Zk3gko4yyi+MmsGrHsIwHqswkVTJ9SuufYBFgGHHv9
         ijMQ==
X-Forwarded-Encrypted: i=1; AL+hErGzFjOxgCm10jjBGLC52U/+T+R+3r+UHJ7DORkMvtBguDL6CHwhdGzshqUANdiz36mxe/og/tDWH1cvDGk9frVZiQ==@lists.openembedded.org
X-Gm-Message-State: AB4q+uGCJTYv0EfszQOVK2M7nU+TDT5Z3wjy+i2XWBF8f2LoymxPQ8tg
	/WNr1XofVfAEbErPp9Pvte6UcqUykKLjWM12c/WPgDUrhTD2NoCTxUiTliV3898oF4Y=
X-Gm-Gg: AZFdTZdyyUrm3FJ4e9J436JtDwio5Jy5D3/9rTKBv78hXngwpneKbwBNhmS5aRJdvas
	23Fh8lSEAYgCdAvZst6zHh//hPCtXP/O0QCGM6lmwvxw0Y2IUmjiKrlkLZllg1cwUtyXfhw3UEV
	Kr3ItRoFOgyWa8AoZ8ch7znicMfMNmjsGLPSWpDfoAI8652Kt/0XLiGD2sDyTY5i1txXRFtfAqN
	Xx7i7yT9zu+Q6qXQ/9NZmTW0NnCT6kuObrKrirN+5IHMJiaYx6mIR+YuCcFttdZ4g5JQEAn4U2J
	SDaS9/z42tZqaqE2nD5OCI90v/Ldi2frx2RA44Fk7GcH+SMVDo9xgzxCEk6WDa3fuK2kQ1Milwa
	kHsFfqTozOolja6ZCNMYxSTKcxHPSbgHrw6uTxIWUOA8m1Ej29GK9wa/4pnpWWkIwLSOJxChVA+
	E5IYaJ9Jq+Ug3Ghp4zQlfcmaDAEAR3gGRHc7A1evYoBJaOugInQcDylk3TBgvDIqv7Jn16wRtjf
	dXHhf5lcKLY8z7/rEEYPqiNMP/4Sp7l6CZwc24HS1pa0ZxLYZeSqIW2LYoCZHHq/UfdnXAdsqxK
	Vye4E5f2ZqrnlEoBvTKkADtjFO3+LN7hELpuHwyJ1xYloccc1rIIWTsZbjK5q1H1I0BsCvGzxsE
	ZF6CfgGiaPRriuPy3nWcO6vcJy/+LSkb1TDwlAw==
X-Received: by 2002:a05:6000:186a:b0:4a9:6c58:178a with SMTP id ffacd0b85a97d-4e392b8dea0mr5308180f8f.12.1797008739064;
        Fri, 11 Dec 2026 09:05:39 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from localhost (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e33f5f8b85sm6432670f8f.2.2026.12.11.09.05.37
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 09:05:38 -0800 (PST)
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Fri, 11 Dec 2026 18:05:37 +0100
Message-Id: <DNI2FL8NIK8D.15HXX92DJTQ62@smile.fr>
Subject: Re: [OE-core][wrynose][PATCH 0/9] curl: Security fixes
From: "Yoann Congal" <yoann.congal@smile.fr>
To: <dkelaiya@cisco.com>, <openembedded-core@lists.openembedded.org>
X-Mailer: aerc 0.20.0
References: <20261106071932.490299-1-dkelaiya@cisco.com>
In-Reply-To: <20261106071932.490299-1-dkelaiya@cisco.com>
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 11 Dec 2026 17:05:45 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252671

On Fri Nov 6, 2026 at 8:19 AM CET, Darsh Kelaiya -X (dkelaiya - E INFOCHIPS=
 PRIVATE LIMITED at Cisco) via openembedded-core wrote:
> From: Darsh Kelaiya <dkelaiya@cisco.com>
>
> Backport nine additional security fixes to curl 8.19.0 on Wrynose.
>
> This series applies on top of my earlier curl CVE series [1],
> from CVE-2026-86414 through CVE-2026-18924.
>
> These commits address MIME cleanup, HSTS expiration, SSH host
> verification on redirects, output-file handling, FTP wildcard
> callbacks, connection cleanup, credential removal from effective
> URLs, interface-bound connection reuse and certificate parsing.
>
> The CVE-2026-94266 commit includes the Git 2.53.0 compatibility
> backport needed for the effective-URL behavior change. Keep that
> companion change with the curl fix.
>
> The CVE-2026-87866 commit carries the source fix for wolfSSL
> pinning, including the shared ASN.1 parser and affected TLS callers.
>
> [1] https://lists.openembedded.org/g/openembedded-core/message/249332
>
> Darsh Kelaiya (9):
>   curl: fix CVE-2026-92391
>   curl: fix CVE-2026-87863
>   curl: fix CVE-2026-86410
>   curl: fix CVE-2026-92390
>   curl: fix CVE-2026-92388
>   curl: fix CVE-2026-92392
>   curl: fix CVE-2026-94266
>   curl: fix CVE-2026-107929
>   curl: fix CVE-2026-87866
>
>  ...l-stripping-creds-from-effective-url.patch | 140 ++++
>  meta/recipes-devtools/git/git_2.53.0.bb       |   1 +
>  .../curl/curl/CVE-2026-107929.patch           | 470 +++++++++++
>  .../curl/curl/CVE-2026-86410.patch            | 102 +++
>  .../curl/curl/CVE-2026-87863.patch            | 203 +++++
>  .../curl/curl/CVE-2026-87866.patch            | 750 ++++++++++++++++++
>  .../curl/curl/CVE-2026-92388_p1.patch         | 139 ++++
>  .../curl/curl/CVE-2026-92388_p2.patch         |  33 +
>  .../curl/curl/CVE-2026-92390_p1.patch         | 270 +++++++
>  .../curl/curl/CVE-2026-92390_p2.patch         | 150 ++++
>  .../curl/curl/CVE-2026-92391.patch            | 203 +++++
>  .../curl/curl/CVE-2026-92392.patch            |  59 ++
>  .../curl/curl/CVE-2026-94266_p1.patch         | 225 ++++++
>  .../curl/curl/CVE-2026-94266_p2.patch         | 235 ++++++
>  meta/recipes-support/curl/curl_8.19.0.bb      |  12 +
>  15 files changed, 2992 insertions(+)
>  create mode 100644 meta/recipes-devtools/git/git/0001-http-handle-curl-s=
tripping-creds-from-effective-url.patch
>  create mode 100644 meta/recipes-support/curl/curl/CVE-2026-107929.patch
>  create mode 100644 meta/recipes-support/curl/curl/CVE-2026-86410.patch
>  create mode 100644 meta/recipes-support/curl/curl/CVE-2026-87863.patch
>  create mode 100644 meta/recipes-support/curl/curl/CVE-2026-87866.patch
>  create mode 100644 meta/recipes-support/curl/curl/CVE-2026-92388_p1.patc=
h
>  create mode 100644 meta/recipes-support/curl/curl/CVE-2026-92388_p2.patc=
h
>  create mode 100644 meta/recipes-support/curl/curl/CVE-2026-92390_p1.patc=
h
>  create mode 100644 meta/recipes-support/curl/curl/CVE-2026-92390_p2.patc=
h
>  create mode 100644 meta/recipes-support/curl/curl/CVE-2026-92391.patch
>  create mode 100644 meta/recipes-support/curl/curl/CVE-2026-92392.patch
>  create mode 100644 meta/recipes-support/curl/curl/CVE-2026-94266_p1.patc=
h
>  create mode 100644 meta/recipes-support/curl/curl/CVE-2026-94266_p2.patc=
h

Hello,

This series does not apply cleanly any more.

Can you rebase please?

Regards,
--=20
Yoann Congal
Smile ECS

