Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.13439.1797000187013773016
 for <openembedded-core@lists.openembedded.org>;
 Fri, 11 Dec 2026 06:43:07 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=P7MbPqp8;
 spf=pass (domain: smile.fr, ip: 209.85.128.49, mailfrom: yoann.congal@smile.fr)
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bbd2c5931bso7924375e9.2
        for <openembedded-core@lists.openembedded.org>; Fri, 11 Dec 2026 06:43:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1797000185; x=1797604985; darn=lists.openembedded.org;
        h=in-reply-to:references:to:from:subject:message-id:date:content-type
         :content-transfer-encoding:mime-version:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FLRGyD9P69FTvnc3eMJPQJYZWTta991iZNe7nXAs9ok=;
        b=P7MbPqp8YCTahQiiCmz4gv34U2oWrjWNw2DCFP2d/CaNNVKIqkTGa5hni6DSkgKY3v
         qzR243BeXHj4eFqZJEqBwgc+vBFojJcN3XJAUOKEw7bGdUlghIMPVQfGS3Y8S8AhpBDb
         PvFB6IM2urmIfRIwKwTaKYWRLDzLXYqiyU3j0FjyQw3IXsTEHt7STzBnb9qpQYRw61CQ
         aby/p36GYbnTFuVYn8RZZfKLq4BQr36s6jn/ntkUZSyZli50VaIEel+xBzGvUg/y9Top
         fHZ4sqgrgt/H/3uXuP/02dHPnqipVsAXUQx0UXbGz823yuVjfdK6w/pLAv0sovQUyRks
         jY5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797000185; x=1797604985;
        h=in-reply-to:references:to:from:subject:message-id:date:content-type
         :content-transfer-encoding:mime-version:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=FLRGyD9P69FTvnc3eMJPQJYZWTta991iZNe7nXAs9ok=;
        b=12ipVPGJsR3giSGEaT6S05J1KZxmSb7aL8U3buzrXftueUoFfGZxdIso6dpW44Mnb7
         +hwQTdDAa0KR8jg23wvgtTa6uo5v5a9x96/UE+mjX6W6PG6EtTlX3o+AUevf+kUDlSMf
         +f6P3q1mkllCVumnGvKLoQDwTTpN6XPdQrP//yV8ki5XCMaLIIp4l9IptX5lhRzr/ZPe
         NWeelHmYtwfGgdbCrQ/u3AdMdQcwYnqm/1eujh94X7iyMPgGbkunUJ90XHIKpoq1Lnw6
         P1yIjf//Gt1gnMcb5/5C3QtvkEA9AFGOvxg3h2qewAhYDQTIGl+DmR4rWAwbtkHAT0Of
         w77g==
X-Forwarded-Encrypted: i=1; AL+hErEYxS8Ap15LMBCMxX7ZC6jPRie1+MmKJF6cazbjO+TzGdY6Fx+LD+n3XLTv1pmTHUC5s7AqfZmB/gMIUOQZdcvf1g==@lists.openembedded.org
X-Gm-Message-State: APuU4Z8JO0vAM12g7nzvRHAofFguM2zsjXbKMhoYLOXTR4So+KuMwXPX
	1cLO/oQ3MedbGwQxMv3qyZfQ+Wj1XnIfDqLHgFajX/sHh/FFwIz9Vpj+m2/MmCDsNUU=
X-Gm-Gg: AZFdTZdVKb+1mqm5qsLY0Jyy2aWHbJ31wfcGqSgjP/FNb1GFJO37rtnEShhWbHe1XwK
	j53fELV7iLdIf1cg1sWA5IdiQK7Z8UXyEq1j9UOv5mDskfYKvzRzdZFULtnRLsZOjRnXAImBOg+
	YVdkc2llrCU5ao4MuS7cXpGZSatFICVOCityp/zgns0axTKebzzqZA4lPj9ytCIINXJadgnxEbJ
	SaWA1vPqABxgTsC0bqzpJm96cFi6k9UVoAVClQLaosirm5YZL3u0VxK+8nTlEYFFR+8zC0oYydz
	p5eK35/UDnSJwmhCjO07C8ziUQXiTmtTNuKHim0h2Vlivb5m8mYA5AWWlbtRAczrNWV3TGAY1Xq
	dwAV0QsRD+fkAcc23N8e3Ggn35Lhh9qY3lxB8b97Pl4RPlQM6bOPM+O3lXPKPbCLD2614LjPM7d
	VPWl3hDxJ6EBy00Sq5J/117AxgQ57Ri68lBJdOE6vPNYd5iObU+lyPhEk773zBnHyfq23m4yC65
	xQ7qTRC6HTGY48aBSAo/LfH4yTsQeYFA8aG7+R6itny0uWCfMDe2iud9WXHNH+QGkZQ3Uulg5Iu
	EQyLfDzor8HHlFc8juHHdRaV/rTN5WOoMGzorPe+3NI/UawHczQIEHoF0tuYSeWHe/4Ieoyw+Ql
	KpM5j1qL8XtuiXDH0VhKB9HnpjFeps8LvMI/Kig==
X-Received: by 2002:a05:600c:c0d9:b0:4bb:e377:77c1 with SMTP id 5b1f17b1804b1-4bc2799f873mr36009175e9.1.1797000185457;
        Fri, 11 Dec 2026 06:43:05 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from localhost (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a469adasm57526885e9.4.2026.12.11.06.43.04
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 06:43:05 -0800 (PST)
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Fri, 11 Dec 2026 15:43:04 +0100
Message-Id: <DNHZEG9KJ7VZ.14WBXXTICHO0H@smile.fr>
Subject: Re: [OE-core][wrynose][PATCH 1/6] git: fix CVE-2026-105437
From: "Yoann Congal" <yoann.congal@smile.fr>
To: <asparmar@cisco.com>, <openembedded-core@lists.openembedded.org>
X-Mailer: aerc 0.20.0
References: <20261125051246.3108822-1-asparmar@cisco.com>
In-Reply-To: <20261125051246.3108822-1-asparmar@cisco.com>
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 11 Dec 2026 14:43:15 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252636

On Wed Nov 25, 2026 at 6:12 AM CET, Ashishkumar Parmar X (asparmar - E INFO=
CHIPS PRIVATE LIMITED at Cisco) via openembedded-core wrote:
> From: Ashishkumar Parmar <asparmar@cisco.com>
>
> This patch applies the upstream Git 2.53.1 backport for
> CVE-2026-105437. Use size_t for merge-output sizes and checked
> addition before allocating the merge buffer. The upstream fix
> series is referenced in [1] and the CVE advisory in [2].
> The Git 2.53.1 release notes are referenced in [3].
>
> Preserve Git 2.53.0 and retain the upstream regression tests.
> The required st_add5() helper is included with the overflow fix.
>
> [1] https://github.com/git/git/commit/1c93cc03eaed7d3e830864c502aae495514=
21fd2
> [2] https://github.com/CVEProject/cvelistV5/blob/main/cves/2026/105xxx/CV=
E-2026-105437.json
> [3] https://github.com/git/git/blob/v2.53.1/Documentation/RelNotes/2.53.1=
.adoc
>
> Signed-off-by: Ashishkumar Parmar <asparmar@cisco.com>
> ---
>  .../git/git/CVE-2026-105437_p1.patch          | 235 ++++++++++++++++++
>  .../git/git/CVE-2026-105437_p2.patch          | 211 ++++++++++++++++
>  meta/recipes-devtools/git/git_2.53.0.bb       |   2 +
>  3 files changed, 448 insertions(+)
>  create mode 100644 meta/recipes-devtools/git/git/CVE-2026-105437_p1.patc=
h
>  create mode 100644 meta/recipes-devtools/git/git/CVE-2026-105437_p2.patc=
h

Hello,

Some CVEs on this series are not fixed on blacksail and as far as I
known, nothing was sent.

Can you send a fix for the CVEs affecting blacksail?

Also, can you look into the 2.53.1 upgrade? This looks doable. And same
for blacksail.

Regards,
--=20
Yoann Congal
Smile ECS

