Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.8747.1797592954406676316
 for <openembedded-core@lists.openembedded.org>;
 Fri, 18 Dec 2026 03:22:34 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=QDsqnalk;
 spf=pass (domain: smile.fr, ip: 209.85.128.52, mailfrom: yoann.congal@smile.fr)
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bd84544573so14131855e9.0
        for <openembedded-core@lists.openembedded.org>; Fri, 18 Dec 2026 03:22:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1797592953; x=1798197753; darn=lists.openembedded.org;
        h=in-reply-to:references:to:cc:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=cmY34EGH5GRcXUgKH8/SsJsAcJ03sDnf/13HPlTLUec=;
        b=QDsqnalkmJvaasRZkOVlJZrHg3DPP/zoMCA/vY0Zly9TsQVWd+T7rjhUN4beUlMbDS
         wsfxYc9yY6Nyvd5GZAxvPpVS14bx3FT5BCXLdRhZ6kAhDzfvVwNLvLFtTFtJVUYDgPuf
         MBvCzGtioAigz6lgQu5mv7QfRxkBAeF0H2wsyHNivntIJgkL1DhQxjKfivT19uToxhE9
         vy5Tdw+PftteGO0a7wgzI4pp9jdh7T3kgfrdMFeEdMt8W4+J/PFA26PqPMJruBa+zgZo
         2d89fcLJ1ryDAJk8EWJYAnjllBTll+Py8maLumJHitJ4dg7JCV5afTHsfsJUSDVuK2Fk
         9uaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797592953; x=1798197753;
        h=in-reply-to:references:to:cc:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cmY34EGH5GRcXUgKH8/SsJsAcJ03sDnf/13HPlTLUec=;
        b=CDAc2E3XY9qWdDkj/7HZKhUWSr0u0gS9BfZqwtaobHap5I6FY3wJDopDlTK0+d7lSZ
         ynCoX2yAhMwPG06mas9KfuIBEdkUcIMIyydFbFW8l4fyhIcVY+R9IJ5I/4r0x+EsRf4H
         SxxjXHS+0b3EDTZkVi6Y539OkQGnZfOfDZK+Lf0n1Lo8VE4VmxNoqLQF9v0OAhVqzWDy
         EKpgRnUBgPIEHeVcG7gP9rT2I5yI3KBD4l1xRRKFDMBurfFIDx7NtzvF+drPONs2k/AU
         RdEE3cjORqs+iXC5a0Lb0NgSlAgXcHaB2H69AaWp7f6R5RDtoaZElU1HVvjQ3hUjeou3
         GdOA==
X-Forwarded-Encrypted: i=1; AL+hErF+Wui2tUfQEnVUO+VwuNMNxs/svMRkfVrerx/wJip8dWVeUwIrGWVoeyiG8VkiVPFBIYqESxjYUDZFUoAisL8X7A==@lists.openembedded.org
X-Gm-Message-State: AB4q+uHsGCoGGJXAkIDMPECf4yhXrdLlA7xf7YWUNcb3b5eOxa0X4Mt5
	fb9rOySM+tPk8qrhQjRrgZXL2H2hvk9U4Oa+ppu6l/9eekn6mXIpGiQf0c8gE8ev4nE=
X-Gm-Gg: AZFdTZfI5yFhR6x7ttOUgXT1Lr9iFdOjo2Y70fw3E74slJedJLDu2HoPKMMfmuZYqM1
	TDG88zF8nr7sDB6JQ7hP2oYo/qdCCPnm7baCZhmzdF82evfIvG1JZq06oFdgnfGb3aqUsfKzKQ6
	n4kX48zilX2kSI08RYxP7yTCkzKEeGTTDsye9yGtVGlvfqDxQuCze7Wv1Pb8fCDoj5adkR4QI5Z
	ac63zTP11dIJ/gNyvrOhLshwQz7Ln9BVyWsM4WEZUNWYRTzUFjv2ft+SLBRuitlTuTWoZ5OrxCS
	IUYXqQ228oE7yaeryk0wcHYRRyx+j+U9IFnVzp1mZW7X0wrwtzInWWDETx3DUQSuHc6dpYLwZEv
	c5xobhg83UhD8DOcDedLZLkWVC637TROElToI9zMBXylyHb0kLDnxacMHe+roEHd+lVMTTWNAON
	KnXx6cJQPi5TXagdP9tzyDDxAf5wY88ZdsdHNH16KlByFo5tlPx83QgMeilwTyd7EEwztl6OMd9
	FeGiiEjELNGLz9nuaX9CJmVfiuWcHYmmzCDZPRjREQr2tczC48k3CrhBmY243LPiX9Qi+6uWquR
	yC8cZbER+basiAF7NcMwvx5WdfcCyLrxGDuohEgiqG6I3XwViWLyZlnWF4RHiQ4l9tAUGve7aKe
	a+AfH9mYbzBPcPDRe6BB3cn4elXwdRtnXqmpi7Q==
X-Received: by 2002:a05:600c:4e13:b0:4bd:a1a5:d500 with SMTP id 5b1f17b1804b1-4bda1a5d669mr68821355e9.21.1797592952849;
        Fri, 18 Dec 2026 03:22:32 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from localhost (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eba2ea9c6asm12313392f8f.18.2026.12.18.03.22.31
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 03:22:32 -0800 (PST)
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Fri, 18 Dec 2026 12:22:31 +0100
Message-Id: <DNNTIPOEAD21.3PYQWLIAHCWTQ@smile.fr>
Subject: Re: [PATCH] sudo: fix CVE-2026-150135
From: "Yoann Congal" <yoann.congal@smile.fr>
Cc: <thomas.petazzoni@bootlin.com>
To: =?utf-8?b?Sm/Do28gTWFyY29zIENvc3RhIChTY2huZWlkZXIgRWxlY3RyaWMp?=
 <joaomarcos.costa@bootlin.com>, <openembedded-core@lists.openembedded.org>
X-Mailer: aerc 0.20.0
References: <20261218100909.3504513-1-joaomarcos.costa@bootlin.com>
In-Reply-To: <20261218100909.3504513-1-joaomarcos.costa@bootlin.com>
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 18 Dec 2026 11:22:43 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253286

On Fri Dec 18, 2026 at 11:09 AM CET, Jo=C3=A3o Marcos Costa (Schneider Elec=
tric) wrote:
> A patch [1] to fix this vulnerability, marked as High [2], is available i=
n
> 'main' branch of sudo.
>
> See 'Notes' section in Debian's Security Tracker [3].
>
> Backport the fix to sudo v1.9.17p2.
>
> [1] https://github.com/sudo-project/sudo/commit/7d1eeddb41c0fea2ecd9500f3=
5965fa09e8defa3
> [2] https://nvd.nist.gov/vuln/detail/cve-2026-150135
> [3] https://security-tracker.debian.org/tracker/CVE-2026-150135
>
> Signed-off-by: Jo=C3=A3o Marcos Costa (Schneider Electric) <joaomarcos.co=
sta@bootlin.com>
> ---
>  .../sudo/files/CVE-2026-150135.patch          | 54 +++++++++++++++++++
>  meta/recipes-extended/sudo/sudo_1.9.17p2.bb   |  1 +
>  2 files changed, 55 insertions(+)
>  create mode 100644 meta/recipes-extended/sudo/files/CVE-2026-150135.patc=
h

Patch does match the fix referenced from Debian, no change and it looks
sane.
Reviewed-by: Yoann Congal <yoann.congal@smile.fr>
--=20
Yoann Congal
Smile ECS

