Received: from mail-ej1-f53.google.com (mail-ej1-f53.google.com [209.85.218.53])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.36721.1796221343549309620
 for <openembedded-core@lists.openembedded.org>;
 Wed, 02 Dec 2026 06:22:24 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@linuxfoundation.org header.s=google header.b=X1zXYSbk;
 spf=pass (domain: linuxfoundation.org, ip: 209.85.218.53, mailfrom: richard.purdie@linuxfoundation.org)
Received: by mail-ej1-f53.google.com with SMTP id a640c23a62f3a-c5198302d38so1390787066b.0
        for <openembedded-core@lists.openembedded.org>; Wed, 02 Dec 2026 06:22:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1796221342; x=1796826142; darn=lists.openembedded.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=9U1l35LFx5MMxq4wPREoTnnBs6d8XxVj+iT3Z61ANY4=;
        b=X1zXYSbk08GSCI40yexQD0orZp71xkdsy/MkvvR9XqgHY63EZjxolux5YUyLuA5rEm
         4rRGjP+KKVQbhfo3LBGbSBUe0aUN6y8hbMC8KpGwEYdIjyzG6z9KBrxaoTuKI45TJoKu
         3oSxx+DkjJ8jVEi9/5QygJGS9LxLaYGgThxLU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796221342; x=1796826142;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9U1l35LFx5MMxq4wPREoTnnBs6d8XxVj+iT3Z61ANY4=;
        b=xRWNRt+S+ocChVqBndtsjsE0p6irhHoskcG4n85cRJE1nj2a4If5MJtJxY5qgvMvxF
         wZ5nt79HkGVa2O9JV43atHJxRcPOsWz9+8H2Dvu8EkOh9pzRmDUwf+sSz8jDXcEfmxPQ
         3M5qe3UzU6i4zTubVK07nQIm+3l11tHykdklQsSdvnhgDrSJ5YP4uNGEsoQ/YyNN+9vF
         dP6W25geTvxh9xjY/UWFn3L5WDlG0oyZpLSn+9xbtkmecwmxkBXg/6RzHCCZj80RmXAT
         9tBIL41t5CKi7BoeC3EAifArHHyJIWsGLIIWZOYie+trdq65Vl7Cd89CvLDR3f0ODaVB
         78oQ==
X-Gm-Message-State: APuU4Z+rP5l8Sdk5V54VIujaucIRdX6+oZJPlQ3e6GFxhUj2bjdA+Zgl
	+UWKfdEA886xUYP+sryvRtuukFMwumrjlyq+8emctlKLan5TNEf+7lIW7s99CL6DwQo=
X-Gm-Gg: AZFdTZcmjexEcFXYDWRowl7wwT8JkwzWqWU4tsUdiMJq8XG4sngTTaQbL3k6KNjQvZa
	Hew03dKpz0cFY6u267m1H81E3CL9PX9CYZAo8ZwZ1NGsABMWUzp6KxZKZipvsTi6eF5V+Gi3Duu
	scCVRtTW5Wl7U/XxLiZ9tI8+xdEyYiKSj+K2MGNYKvY+ytMY+92wFS4oUsfP9Dh5GPK6lzPhIJY
	eCnVaFoZyIbJEyaVrf4v58SxFmHSqkYFTkPulh3VhjKizln0sX20IMhwac0E/YhTFhOm6wnFOvx
	s9A2JZfub0IzbmzfMYLtn50MWgKVPWEE5f30zB9/gpv3uDCiO7F4IHt5hWZhyD8JqtZ5zs+lGkr
	3dpSwJMym7uEoHH4WTk6hAs7GVBVBpuX+CaaDBgpxE6uAYRzKCMl+Q7lNR0NRL6Tx470TCo1yUp
	5xr4whgYAZtmuDT/D4tKP+RttR75lCACT+ZMk9ESZsmv/yZIkZFuodwO37CbAU4TLKMyd9kNpHH
	kZuFU0itDEWSTFoelTby9ujAMLHdxvJnKtfrTwRIAHnY9MhU5T5a+SGgU5QFh0q13+W61BEDlv/
	I0hom3QMJfrBf80PZx1tkxeAPIGRIk7uIk/SBw/xcSiTcmgMGTbcOpX51H8lKRuBUxd+XehBO+T
	oXq/LAmz/fwVQj2t7gA==
X-Received: by 2002:a17:906:688a:b0:c41:4d5:e97c with SMTP id a640c23a62f3a-c513aaad0b5mr2451604166b.37.1796221341587;
        Wed, 02 Dec 2026 06:22:21 -0800 (PST)
Return-Path: <richard.purdie@linuxfoundation.org>
Received: from ?IPv6:2001:8b0:aba:5f3c:4afb:ca07:c420:e54d? ([2001:8b0:aba:5f3c:4afb:ca07:c420:e54d])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c51a161e387sm847078966b.47.2026.12.02.06.22.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 06:22:20 -0800 (PST)
Message-ID: <e43f14900bc0dbd5422b8f3ac553fa0b494f5e2e.camel@linuxfoundation.org>
Subject: Re: [OE-core] [PATCH] bitbake.conf: Allow fragments after the
 distro is included
From: Richard Purdie <richard.purdie@linuxfoundation.org>
To: Alexander Kanavin <alex.kanavin@gmail.com>
Cc: openembedded-core@lists.openembedded.org, Peter Kjellerstedt
	 <peter.kjellerstedt@axis.com>, Paul Barker <paul@pbarker.dev>, Mark Hatle
	 <mark.hatle@kernel.crashing.org>
Date: Wed, 02 Dec 2026 14:22:20 +0000
In-Reply-To: <CANNYZj_bmTc0ePJZckmP4AbevgJ7mt+SJgZBYCCSJCOZszkA7Q@mail.gmail.com>
References: <18ED3010F6D991D4.2226965@lists.openembedded.org>
	 <3b335d1229c242094d84dba9bb955c0f3a37608c.camel@linuxfoundation.org>
	 <CANNYZj8THGrfRd9_LL9z5Uaf5kdh3PUDnCDi4MKozcLVpaw5uA@mail.gmail.com>
	 <9ee86b3af78ab7d9c01b13b74c4b8dd072772717.camel@linuxfoundation.org>
	 <CANNYZj_bmTc0ePJZckmP4AbevgJ7mt+SJgZBYCCSJCOZszkA7Q@mail.gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-10build1 
MIME-Version: 1.0
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 02 Dec 2026 14:22:29 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251838

On Wed, 2026-12-02 at 14:58 +0100, Alexander Kanavin wrote:
> On Tue, 1 Dec 2026 at 18:50, Richard Purdie
> <richard.purdie@linuxfoundation.org> wrote:
> > > There are caveats I can think of.=C2=A0
> > >=20
> > > 'require fragment' means that it's not anymore possible to look
> > > at
> > > OE_FRAGMENTS (or other variable set via addfragments) to tell
> > > that
> > > something is enabled.
> > > Fragments also have non-specific summary/description assignments,
> > > which would step on each other if directly included?
> >=20
> > Those are valid concerns. Perhaps we should:
> >=20
> > Have a "enabled fragments" equivalent to BBINCLUDED
> >=20
> > Add an "enable-fragment" directive so that conf can specifically
> > set
> > one?
>=20
> That should work, I only worry a bit about confusion this could
> create. Is one supposed to use OE_FRAGMENTS in some places and
> enable-fragment in others? Would a fragment be ignored quietly if it
> is enabled 'incorrectly'? I think back when fragments were first
> implemented, we decided against a new directive in favour of a
> variable? The implementation should be careful about this.

I've merged the rest of the layer changes but left this bit out for
now. Making the check use BBINCLUDED should avoid the reason this patch
came up in the first place.

The variable makes it a lot easier for most users to use, from more
places. The other format would be for the case where you need to do
this internally within the config itself. We'd not want to "ignore"
something.

I'm still torn on what we should do here...

Cheers,

Richard
