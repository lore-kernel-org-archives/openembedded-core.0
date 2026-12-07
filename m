Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.16812.1796652347657756548
 for <openembedded-core@lists.openembedded.org>;
 Mon, 07 Dec 2026 06:05:48 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@smile.fr header.s=google2 header.b=hxifip1y;
 spf=pass (domain: smile.fr, ip: 209.85.128.45, mailfrom: yoann.congal@smile.fr)
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so30670935e9.1
        for <openembedded-core@lists.openembedded.org>; Mon, 07 Dec 2026 06:05:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=smile.fr; s=google2; t=1796652346; x=1797257146; darn=lists.openembedded.org;
        h=in-reply-to:references:to:cc:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ua7YwyTisYSnZ/dpgrb5RXBUi6yovd80JjVHwDu1KuA=;
        b=hxifip1y4JJQztZ/RczuwX/CA2tZmqqIPxCS+ia1D4tfnsZdpzJnqGojJ82gKtQlHH
         snX4p4VX19aDIVZHjtRTXUmj7s7qzQ1nImbwLUdGc7cCpfEGcgwS/GpU7sJQSQMJnMzB
         n/0G0z8OUy1HrukGfjJSZOtCVO6sezxhU/SJWoCUqpp7m46BgEfQ+oURGpoZ1jvv1E1o
         QU9bFcj7A68cfc8kyVyRWDUyR12sTFmlTKjO5hfmfkpg1mxh/64Zsxm9+NQxrPSoT1mb
         J1aQ381iVHi8bkJscK2Ru+DvlFnSMwA4KMiAcTlfHvK48sClOZQBgA5jNf6D4DtQ0dO0
         +4yg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796652346; x=1797257146;
        h=in-reply-to:references:to:cc:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ua7YwyTisYSnZ/dpgrb5RXBUi6yovd80JjVHwDu1KuA=;
        b=1Ri0UHM4M9LxfzfOU2NLnsC4+qbPWnD+5BhltTCe6ai635v3RbQyrBuHH3hJMR/A5S
         23TPFkkf1YnGO84I7anQMVLuN2RxMLOEaxsjIjKkEp9M6ya3JAv63n9zIDZ418zdRtM8
         uJzm32nTxJFXkKcr+iATBHaEPCrWzz7OQcBaeFOH/cH/d624Xk6Km2/+QBD2L6qR2SsS
         6fFcXWtmtSslC+X2X4iFn+ZF/LZx80llVuPto7yMqLwRr4xAMn/l/FqVCKDavYyYiCbq
         Amg5xiu83J9shUDeKN4NLwdr+R4hC1iPNkU+d34uScBJ5+/i8meDYYswzbRd4vONmd5B
         k7OQ==
X-Forwarded-Encrypted: i=1; AL+hErGGqX+QHclzuKeXEKqw3wlUu6ToTroqKM8eqSsyALMfZ6c2/R5mb5yDlJ6+Vt4Knd7i2wgjmM4J/nfHRoCRy+N6SQ==@lists.openembedded.org
X-Gm-Message-State: APuU4Z8YJSmODJre+kUdZzYRvSEUXT4Uv09hmCiRbGn1Sy2YyinFa6c7
	s42LDeU8jOPTMmvSO97NzhMA47a+Y94wJ15Dff9MG2Rf3k/q4OoN4vdYIuvO/+N4pT4=
X-Gm-Gg: AZFdTZf21+3WI7Y8rIUnt+KvmPWUeJ4s8n5TMSL4OsPPuVInmtf35tPRuFo6o7qiyDC
	4PYZuC0DqJWciz5+1paS4PhLDLoH/uLWLerqb7Mc6dRe3aJCIqX0PibkZg5MkyRlUDuYkCodgPJ
	wWIR8l46cp15coj6tHfHXvqhyBWyT90s+s7b0sTt9rjiEHdS4eWKQDpoL5OQJbLP/FYd08B7tA/
	oMns5KvkOLbQxmFAXQu17VgWHmv1cVMkWnt83BZMEmaL7/E9Y/1NzjulgBXug0R2oihwiG6G2dN
	8bCl+0HV5v7LFeiZV3uZfg+180Mv8yuLv2/IVC7zIwT4vhS4lSTZ75I/tYc93SAg8Z24mtKazrh
	BpVLVf2g77KO7C8oWQ0NgZnAWkpcf7KnPG+YaoSHTQr608UlvqY6pE5SbqnbikQyMZeMHmYHAhg
	XEZTFTWwkZF7anzxaOUqFxNFuUlWdjNSKLudYlq7JswWE0zQfXVy07qTShq4m9AiTdVrCkU0w/2
	XzxFvmutTQcJBAQ+uiVMpTkSkd6+t3w6uFPaRiUAFoay2mG8Jg0iNv4//t8if1TiWA18uU8pAIR
	Mg/ar9CMdLJI6iWb6P78FzNuskTl3/fJHOUI2GbCwVE2vct32tEe6T3twYE87xhWJeMos15QmwL
	QFVDHQEOrIDIr7i7XK1ejl+Ex/vXrgK9eTHLkFA==
X-Received: by 2002:a05:600c:a49:b0:4bb:8508:7fb3 with SMTP id 5b1f17b1804b1-4bbeb8bf498mr205564795e9.11.1796652346112;
        Mon, 07 Dec 2026 06:05:46 -0800 (PST)
Return-Path: <yoann.congal@smile.fr>
Received: from localhost (2a01cb001331aa00a2e4fb7b0d887544.ipv6.abo.wanadoo.fr. [2a01:cb00:1331:aa00:a2e4:fb7b:d88:7544])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17340187dsm24801685f8f.27.2026.12.07.06.05.45
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 06:05:45 -0800 (PST)
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 07 Dec 2026 15:05:45 +0100
Message-Id: <DNEK3P3TK2DL.27A08575IWYXM@smile.fr>
Subject: Re: [oe-core][wrynose][PATCHv3] alsa-lib: Add ptest
From: "Yoann Congal" <yoann.congal@smile.fr>
Cc: "Sana Kazi" <Kazi.S@bmwtechworks.in>
To: <UpStream_IP-SK@bmwtechworks.in>,
 <openembedded-core@lists.openembedded.org>
X-Mailer: aerc 0.20.0
References: <20261207083945.1297612-1-UpStream_IP-SK@bmwtechworks.in>
In-Reply-To: <20261207083945.1297612-1-UpStream_IP-SK@bmwtechworks.in>
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 07 Dec 2026 14:05:53 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252207

On Mon Dec 7, 2026 at 9:39 AM CET, Sana Kazi via openembedded-core wrote:
> From: Sana Kazi <Kazi.S@bmwtechworks.in>
>
> alsa-lib is a user space library that provides audio and MIDI
> functionality apis for simplifying application programming
> and provide higher level functionality
>
> ptest executes below binaries on target:
> 1.config
> 2.control
> 3.client_event_filter
> 4.midi_event
>
> The rest tests (pcm, seq, rawmidi, timer, latency, chmap, audio_time,
> etc.) either require real PCM/sequencer/timer/rawmidi hardware
> and hang or fail without it, or are manual CLI tools needing
> explicit device arguments, so they're unsuitable for unattended
> ptest runs.
>
> Signed-off-by: Sana Kazi <Kazi.S@bmwtechworks.in>
> ---
>  .../distro/include/ptest-packagelists.inc     |  1 +
>  .../alsa/alsa-lib/run-ptest                   | 16 +++++++++++
>  .../alsa/alsa-lib_1.2.15.3.bb                 | 27 ++++++++++++++++---
>  3 files changed, 41 insertions(+), 3 deletions(-)
>  create mode 100644 meta/recipes-multimedia/alsa/alsa-lib/run-ptest

Hello,

Sorry but adding general ptests to stable branch is not acceptable per
policy. Exception being regression tests added by upstream along the
patch.

I have to reject this.

Regards,
--=20
Yoann Congal
Smile ECS

