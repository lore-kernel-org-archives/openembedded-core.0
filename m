Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.10382.1796729040366591687
 for <openembedded-core@lists.openembedded.org>;
 Tue, 08 Dec 2026 03:24:00 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=MLlWOEtE;
 spf=pass (domain: smile.fr, ip: 209.85.128.52, mailfrom: bastien.jauny@smile.fr)
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bbcb9bccf6so5026755e9.1
        for <openembedded-core@lists.openembedded.org>; Tue, 08 Dec 2026 03:24:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1796729039; x=1797333839; darn=lists.openembedded.org;
        h=in-reply-to:references:from:subject:cc:to:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ZKyYqka9oS/OPHMCVc8/SZ1uXjvLyX5gLEKKZkX5YuM=;
        b=MLlWOEtE5U8zoDJugpWxSAQfVmxpaLGhidNiYgP4K4dFzSYT3oMJomLbQPmT9M0Nlp
         eCaEqouPif6vAkUYt5GzwvSTPZJ3UOeKbSk+H3Gm3EZNJsbyLGoh8GnRZVtwlqI3x+g6
         /BcV/cD1I3F5gT9imeGllBn5W8dMuDlbsGKeSPENfQzylg+o3VYA1xUb9jlsiTToSIpG
         8p/KpAtnwXJcWtU7fxjeIq9nsilrOHiO06dYu/pJqct/hBNaIleBg4JqNAeB7rQZcDsz
         ls5IWVeZtBg4nvJvk4gyA5CxysXXDj2jaaaCk3G9IpofKYIp69EOxLKhnXtcHl+idrIN
         HClA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796729039; x=1797333839;
        h=in-reply-to:references:from:subject:cc:to:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZKyYqka9oS/OPHMCVc8/SZ1uXjvLyX5gLEKKZkX5YuM=;
        b=JKpbLFhZdiwWteXSSQqM7T/CkmM93NcSTQmfqLngAY6W8sPdDAb3slwxjmJ2ybD0B1
         xvcvgtW9/ftbv7NcHKsv6gGDgdK6OfAi8TFMXd3+MfTE8FjC3UJxAk9Fo1nqLz7InnQr
         Vr4Js2y+OF9BsZv8g6ecT+GDM7QSnn/r7Egu1EfxELoAHsqmVqNY+AxKcrYxiLRjozIB
         e+a8/EpCyiER4b89gYbW2MJSvvOvW/NSiWvXjXJKBHRLsS38tV7T0142ASNY2GdIP0ci
         HLIUzjQXitdAyddXp8T0KKkKFdCAi7eTMYZvfTXFCXTaeYEzp2XRNnnl4ejDY3gd+0OR
         Zrig==
X-Forwarded-Encrypted: i=1; AL+hErFhUiKuYuCrzivPoyRKXsCRq0hK6V91yaTRXD6CpSWS+kHbJo230z66tpLmdWKohKLgecLn5NlpTKq89L6YjUdqbQ==@lists.openembedded.org
X-Gm-Message-State: APuU4Z9UokSknKsuVapkMPpfGhizdXmIn9f9HgamgNrfZVg1QkfdmbHf
	wUDP9/PN8GANnhX95SugGzbhN6ieIu2lRXHXNABFLJ4vmCN2De05CxGt05GmKk4FKC4=
X-Gm-Gg: AZFdTZdqDtqeF2/qoqG+8QOGFlre7IGVjUkN8Dc8A3nDuJcR+0Mm4tG88pHzNNw+szI
	9j17mZ8lkWzGSdAbGzVn20ar5WawlQIS401PCTmCLF4tEdrCoffBt4CldUtWX/NaW2Z+z4Q/zPm
	WRfOJhk1KE4CqQALeYQWCMP+E9/gkYQvvWwZoPcW4ryaZoqXyNfRBW6uZjcVIQop8Ee7ChUE3JS
	c2sZ4Xddwi1JhtUlzJFrP40VCyuMUFF1OrdtrdzaxgCZZxBC8zGQZ+Kd/O0BOosnU1JpEqdNPMk
	qqMNDjrl6qVu8XotrWoD4TvK99fmVN8Y8ou0VlqjLexwK/+8+bFNVtEmaY7KnkczyXnnojGvc/9
	qsNVnEQSlCB2asjU3hae+N34MAhQHmuY5FC8wPVy7/nzdeahn3QoWqd7DnhILrT2vHNl6jsGC4A
	C/y8zRZ3Y6CzESkI33+3asQgg//Vu6jSEvMZcAoO7zOEBMEUc4iuqCqDO01lKO+f0/fh/CpGdDM
	QGoL1jgOqcLeZwPzeK+v0VAMW+6y/koFmIWkeoVpCN4Ta4I1xoFF+mO9JiezfSo4+WlXSMU76lz
	nFq9edd94bhZ1aAa54Xmr7XUFaPn+oGhJKKqp36aC/w1uncQQ/fFyMqsxpe4frH/3UTGgyynPtG
	SOZY+6bby3Ay2+CVhsFF8bcAFBcGfeZQNu4s7WtPLJ6oVv7QW
X-Received: by 2002:a05:600c:4688:b0:49e:65f2:db64 with SMTP id 5b1f17b1804b1-4bc06bae1cdmr48150695e9.5.1796729038694;
        Tue, 08 Dec 2026 03:23:58 -0800 (PST)
Return-Path: <bastien.jauny@smile.fr>
Received: from localhost (static-css-ccs-204145.business.bouyguestelecom.com. [176.157.204.145])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4def4e64ad8sm2142464f8f.4.2026.12.08.03.23.57
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 03:23:58 -0800 (PST)
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 08 Dec 2026 12:23:56 +0100
Message-Id: <DNFBACLUPXAN.15Y6IYJUI3XNJ@smile.fr>
To: <jinwang.li@oss.qualcomm.com>,
 <openembedded-core@lists.openembedded.org>, <yoann.congal@smile.fr>
Cc: <cheng.jiang@oss.qualcomm.com>, <wei.deng@oss.qualcomm.com>,
 <shuai.zhang@oss.qualcomm.com>, <xiuzhuo.shang@oss.qualcomm.com>
Subject: Re: [OE-core] [wrynose][PATCH] bluez5: Fix use-after-free in
 connection_lost
From: "Bastien Jauny" <bastien.jauny@smile.fr>
X-Mailer: aerc 0.17.0
References: <20261124021709.3368726-1-jinwang.li@oss.qualcomm.com>
In-Reply-To: <20261124021709.3368726-1-jinwang.li@oss.qualcomm.com>
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 08 Dec 2026 11:24:08 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252258

On Tue Nov 24, 2026 at 3:17 AM CET, Jinwang Li via openembedded-core wrote:
> A sink may start reverse discovery when processing a remote stream
> configuration. If the signaling channel disconnects after the stream is
> configured and discovery holds the last setup reference, stream cleanup
> frees that setup before the pending discovery callback runs, causing a
> use-after-free.
>
> Complete discovery with the disconnect error before releasing streams
> so the callback runs while its setup is still valid.
>
> Signed-off-by: Jinwang Li <jinwang.li@oss.qualcomm.com>
> ---
>  meta/recipes-connectivity/bluez5/bluez5.inc   |  1 +
>  ...ix-use-after-free-in-connection_lost.patch | 43 +++++++++++++++++++
>  2 files changed, 44 insertions(+)
>  create mode 100644 meta/recipes-connectivity/bluez5/bluez5/0001-avdtp-Fi=
x-use-after-free-in-connection_lost.patch

Hi Jinwang,

A few remarks:
- could you reference the commit it's backported from? You can look at
  other submissions to see how it's usually formatted.
- is wrynose really affected by this? The original bug seems to indicate
  that it depends on certain features to be relevant.
- we have an "upstream first" rule that would block this if blacksail is
  also affected. Can you please check if this is the case? And submit a
  blacksail patch if need be?

Thanks,
--=20
Bastien Jauny
Smile

