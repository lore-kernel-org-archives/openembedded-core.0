Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.50107.1797860553140222113
 for <openembedded-core@lists.openembedded.org>;
 Mon, 21 Dec 2026 05:42:33 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=cr1EcrvP;
 spf=pass (domain: smile.fr, ip: 209.85.128.48, mailfrom: yoann.congal@smile.fr)
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bd999df950so30205115e9.3
        for <openembedded-core@lists.openembedded.org>; Mon, 21 Dec 2026 05:42:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1797860552; x=1798465352; darn=lists.openembedded.org;
        h=in-reply-to:references:to:from:subject:message-id:date:content-type
         :content-transfer-encoding:mime-version:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BoZpOigyCKsojc8esbE7YMEAVlcRZ0pr6wNQpkIn+DY=;
        b=cr1EcrvPXUdSPZsiNB3MsQPsXA3bOGYE8+J9CdICmb4EsXYXrJJ2Bs+vcUsYJPomj8
         zzQPUKZtGrwEtAw+j+7PK1GBGoMqAAF7kgtO9ShIPQkE8om3kbbL1BJrY1xsSH9IQXbB
         fEZidu/G0fxEk+pxLnEsO7/ek3JqSZEgDMUEYDaVIpMXMIO7GupxQ0lH/rAzJDtotfKx
         blto1zsS0fi6BrZJnQ2iqctCdW2hc2u/W7lwMImbODfGqrqE+LuFbmF8BPIujurN7Scd
         YKUkhL2CrQqy51sWg3wY9O1kZDyeS4OIazQ1288sDB3QJAp2i2XnAuWvWZp9KV/BXPJs
         /RZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797860552; x=1798465352;
        h=in-reply-to:references:to:from:subject:message-id:date:content-type
         :content-transfer-encoding:mime-version:x-gm-gg:x-gm-message-state
         :from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=BoZpOigyCKsojc8esbE7YMEAVlcRZ0pr6wNQpkIn+DY=;
        b=vBb1G+iB001Qr60Dc1XGb+oItAJvoX2C4AVb0Pk94cGTRJaqDSN25+JcFjwVgr4K5C
         9cu1kW0lvz/US7+yOa1I8e3Tj+auPOl6y32G70btu4AQAtWC0y1dVQ8A09vDJQXVYDeY
         FsP2SEcs9dd+ewsNm2BFjedLjcBn68OD15eiyo7x1z/GMYmHGuALjpmegwRg+S9XEGOD
         3H7qPc0ByuVceW8uMI5mFzW+p/wh8zJx2nv3sjIgTKwWp0PdNxtNYy+3V/t42fzGOIIc
         0EhrA//fMWW456Do/tYsypZLVexg2zkpYTvoGl+AJLzVdaHWiLen5uN9WqP4w2AB0ylc
         3/LA==
X-Forwarded-Encrypted: i=1; AL+hErGy2AUT4yfDLAuQgLO+5z4WIzO0BgwU/ehKKsv7eE8LBhQAcLz7RBTyU48B7GnVGJJfIQJL+O1unNJ9re4KZXlKag==@lists.openembedded.org
X-Gm-Message-State: AB4q+uHHttuvVclYpBOqOdO9+KAXdXymivBcoZ3fBVMQ8l/l0VEf8ba9
	Xb3BI54sMCPc6eNbGwxBp6iLfGbLlZEc3c9Lrh18qVh5YHChnyjeDiyZlLQQD5Yq2h8=
X-Gm-Gg: AZFdTZdeK9TMZXDT6jrShfuls4+EwVdZjhAxWTflRTCLQgsQnDSz5ZvHdOx1gjBzXxa
	Wp1LPRT48b1j5JyskSKJGpEesWB5q/4YORo+H3DgQPa++9NlEgCNFcpv+a87O8ehQ01iJgU3HhY
	1rcC4f5wWsUzY6fbjQBzzJAL6VdGd/eeJ796nX7o5IaMkym0ic18m4yFd7s2VhgJ5Q2I8VaDlsq
	qGn/w7brVyog/uuEkzYO6w6ZkpoC6c8Sh+LdS+dWynP5e9tOCzdh6wKAYsyaTHHhBJ+kF/p5G9s
	ctcu59AKxQN+SQ8+Rfl4v8lIos0V/TQZoHzBGWm7Gob1xLCgh1X7je2pBz28fz3/3ahLajBhMo7
	0RoU1V65x58bXNAiiheQwITxaxCyOfcrHDe8uxIjSYvchCBCYy29dpt26gnRPL1YYAntHxRqfoT
	n681u0e9gigUg7Ht7IA/+324GuuTqJK7NEGMqwyrmtwoubl5ZGvt0LJIaDnU1nO8WTMyE5iAJEd
	/PRdH2s5HDh1yIhJi4I32C+SxqIfsYT8heLJlisTSI9g6kAPn1Nwc5kz9z8wDTu/wa2Xq2Ry2Wx
	tyDds9g3an2fDW1zZ7UeSMneb5RlpvWGRMxdTgXicxHruq05km6TOoeAUhbVu2JUovhM6iQ+seM
	XFsGouxHmn9uiX77BMpZmIcWpY2me669NO2kYD4ByP4JSyDDmuafHuLyWn/o=
X-Received: by 2002:a05:600c:4f8c:b0:4bd:a3fe:3ee with SMTP id 5b1f17b1804b1-4bdb2533705mr122606315e9.5.1797860551344;
        Mon, 21 Dec 2026 05:42:31 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from localhost (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee1ccef4asm18510513f8f.47.2026.12.21.05.42.30
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 05:42:30 -0800 (PST)
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 21 Dec 2026 14:42:30 +0100
Message-Id: <DNQGDIX9BUOD.2R90BDON8WX04@smile.fr>
Subject: Re: [OE-core] [blacksail][PATCH v2] rsync: fix CVE-2026-119741
From: "Yoann Congal" <yoann.congal@smile.fr>
To: <dkelaiya@cisco.com>, <openembedded-core@lists.openembedded.org>
X-Mailer: aerc 0.20.0
References: <20261210112510.3810716-1-dkelaiya@cisco.com>
 <DNH68TH2E6BE.1AU91U328AQ9V@smile.fr>
 <258170.1796978918582648504@lists.openembedded.org>
In-Reply-To: <258170.1796978918582648504@lists.openembedded.org>
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 21 Dec 2026 13:42:35 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253469

On Fri Dec 11, 2026 at 9:48 AM CET, Darsh Kelaiya -X (dkelaiya - E INFOCHIP=
S PRIVATE LIMITED at Cisco) via openembedded-core wrote:
> Hi Yoann,
>
> The v2 instructions used a standalone host configuration. I have now
> run the two tests against the patched Blacksail rsync-native build.
>
> From an initialized build, the steps are:
>
> bitbake -c compile rsync-native
> bitbake -c devshell rsync-native
>
> The devshell opens in ${S} , which is also the build directory for this r=
ecipe. Inside it, run:
>
> make -j4 check-progs
> python3.11 runtests.py hashsearch-dup-chain hashsearch-collision-skip
>
> The recipe=E2=80=99s configure log uses recipe-sysroot-native, and both C=
VE
> patches were applied. The two tests passed (2/2, exit status 0).
> Python runs the test harness, the executable under test is the
> recipe-built rsync-native.

Hello,

Please send a v3 with those instructions.

Also, p2 looks more like a regression fix than the second needed part of
the fix. If that the case, can you name patch _regression? (I know we
don't have a strong policy on patch naming but since you wil have to
send a v3, you might as well do this at the same time)

Thanks!
--=20
Yoann Congal
Smile ECS

