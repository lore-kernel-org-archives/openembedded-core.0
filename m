Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.98454.1797335706545037868
 for <openembedded-core@lists.openembedded.org>;
 Tue, 15 Dec 2026 03:55:07 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@pengutronix.de header.s=20260414 header.b=AjALSjv6;
 spf=pass (domain: pengutronix.de, ip: 185.203.200.13, mailfrom: mfe@pengutronix.de)
Received: from ptx.office.stw.pengutronix.de (ptx.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::109])
	(Authenticated sender: relay-from-ptx.office.stw.pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id D3365201F1A;
	Tue, 15 Dec 2026 12:55:03 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797335703;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=MaJ+40nmJhBXNuUE+8zuFEnlz7R3IGMtxakjY21160w=;
	b=AjALSjv6iUuRxHXHFTeQkIom0QlqixZJvfDzZgzMu+tvuaGpSygS/gJK4RXKl36e+AKNA4
	VnwloPfVAFiAp6mh9rBQPuSAlM30EhFlBbtJQa4taqkIzyZmzX1m/8G6jNrO1cM0YkgmfL
	P+vfQwNVj83PH4Ctw7e8U6+3qxMsxZ6GiKbj0WNxoR/Oc/e7zuVFZ5D+G+0PDoObP8J2Es
	yQLQ2rUwY8+Z2+KX2uehflz4iNHzuDhX/ERUxGH44JTNPh4eTbX1gjaGxpZkTHiwMjGeoG
	JTpF6j2n7nfy0GsaRmRLrrjnJxryEjLs3JGLN/J8joDAEstpWmns/aVUnEjahA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797335703;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=MaJ+40nmJhBXNuUE+8zuFEnlz7R3IGMtxakjY21160w=;
	b=WK6v2CQOxUuE/fgkh1lu2J0V+UIUOVEamjdldj8Bo1gfGM14fnwYdzG59ufaSjX4WCWnt8
	VxuPTIybW3miQcPrwFs1FmEszpaVkkyCg8tLda4mfjVNV7FEoY3fJVj+YbnW03gC4g06ec
	Cyhdi/p9M777e/ZDPp/+KWo7Cr6IsI4dsxjBADJ42S48liC0YLY1iWM6PtKUYy4DT1OWR+
	ufT+41JIycavziE71YUQ7FHwDCrhWE5SP5SAafAwuIG9VR/7mK4JKHYj5ylpfjKQrm4P7Q
	hRiqhbKoF3oIxAW69C5fNFZ4xfnbPFkSnezIMlfqY+gHPYoak6Z5FvmAjzzXHA==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=relay-from-ptx.office.stw.pengutronix.de smtp.mailfrom=mfe@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797335703; a=rsa-sha256;
	cv=none;
	b=Re9uiPm3ZnwCVb8TMDfx/kx0+D2YCj1UBIaDO+dCPfNGscTlwoVbGaleNB6i3TjfU53wkq
	uQCfQWATtRaVnfUUny8aiOz8t9X5DxZacPoZZs2C8QyTO6yprJkalSDQ0ofdxhQkvHYp+X
	csRRS1P42e5A5ycMx42QCvXHAnM4WzbM6L0aYq0RENklqlG57dlHLmQK2IfcaJzkGvNQBM
	gmOnLpdpJRcXcfBqH+eOsvfM4qGVShBjMuQauzBJdQdN5ro+VhONt8jkA9KgfTcWq0kqRw
	9vSPA/qGFHooeg7ikJhMIpxpeAQ8aTG1leqGHacEsZdD1rncXUy7z1joS3QAaQ==
Received: by ptx.office.stw.pengutronix.de (Postfix, from userid 1064)
	id B1AC01BF554; Tue, 15 Dec 2026 12:55:03 +0100 (CET)
Date: Tue, 15 Dec 2026 12:55:03 +0100
From: Marco Felsch <m.felsch@pengutronix.de>
To: Paul Barker <paul@pbarker.dev>
Cc: Alexander Kanavin <alex.kanavin@gmail.com>, yocto@pengutronix.de, 
	antoine.lubineau@tld-robotics.com, peter.kjellerstedt@axis.com, 
	openembedded-core@lists.openembedded.org
Subject: Re: [yocto] [OE-core] [PATCH v5 2/4]
 classes/cargo-update-recipe-crates: support v1 Cargo.lock format
Message-ID: <emtozfp37q7mdsdpl5a6wobj4joe76xjkq7y5gmxmilm3r3agm@mspfe3ksjzbz>
References: <20261201-mfe-multi-cargo-lock-files-v5-0-6c4eae24ec27@pengutronix.de>
 <20261201-mfe-multi-cargo-lock-files-v5-2-6c4eae24ec27@pengutronix.de>
 <CANNYZj8v_+2kD44JgULOCWX9yHcyME+=qMRxFV=RZMO=ct_OfQ@mail.gmail.com>
 <mttnh5heo7umbsbryljyyojom6r5ckpeeudzgeozrzf26mjw6l@ytviq4wovxpg>
 <CANNYZj9=pAeEqnOf6PatezPo9qrJx0iiN8hjyUeWCL_hkNFNPQ@mail.gmail.com>
 <vzffoje5jelkdlhu7ybgybfsrocf4y7d3lbi25gth5mdovt4k3@epqxf3h7s623>
 <DNKBG1210Y2C.1WV8ASNVGJG2M@pbarker.dev>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <DNKBG1210Y2C.1WV8ASNVGJG2M@pbarker.dev>
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 11:55:16 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252877

On 26-12-14 08:34, Paul Barker wrote:
> On Fri Dec 11, 2026 at 2:02 PM GMT, Marco Felsch wrote:
> > On 26-12-11 14:42, Alexander Kanavin wrote:
> >> On Fri, 11 Dec 2026 at 13:57, Marco Felsch <m.felsch@pengutronix.de> wrote:
> >> 
> >> > The cfg-if crate still uses the old syntax. The crate depends on
> >> > rustc-std-workspace-core 1.0.1. With other crates already pulled this
> >> > dependency, it becomes 'seen'. Once 'seen', the checksum has to match.
> >> > With the old syntax of cfg-if it doesn't match, because the class can't
> >> > determine the checksum.
> >> >
> >> 
> >> I'm afraid I still don't understand the problem. What recipe are you
> >> running the update_crates task on, where cfg-if's lockfile in an obsolete
> >> format becomes a problem? Why is it  a problem for that task, if the task
> >> operates on the lock file of that recipe, which is presumably in the
> >> supported, recent format, and recursively lists everything needed?
> >
> > In our particular case, we rebuild the rust stdlib with size optimized
> > options and generate a static linked binary. In this particular case the
> > Cargo.lock files of the whole rust stdlib are checked.
> >
> > I think the below example will show the issue:
> >
> >  - crate-a
> >    cargo.lock file version 2+
> >    deps:
> >      - rustc-std-workspace-core 1.0.1
> >      - ...
> >
> > is parsed first. The rustc-std-workspace-core+version dep incl. the
> > checksum is added to the crates.inc file and from now on it's enforced
> > that all other crates with the same deps
> > rustc-std-workspace-core+version need to match the checksum.
> >
> > Since we rebuild the rust stblib with, cfg-if gets checked too:
> >
> >  - cfg-if crate
> >    cargo.lock file version 1
> >    deps:
> >      - rustc-std-workspace-core 1.0.1
> >
> > Since we can't parse the checksum for this crate version, the checksum
> > check (explained above) isn't meet.
> >
> > I hope this helped explaining the issue.
> >
> > Regards,
> >   Marco
> 
> Hi Marco,
> 
> Rust library crates typically don't ship with Cargo.lock files, this is
> usually restricted to application crates, i.e. where a final executable
> is built.
> 
> Where does the version 1 Cargo.lock file come from? If this is in a
> public library then a link to this would be really helpful.

The Rust stdlib ships cfg-if, as described above. cfg-if used the old
format to be compatible with old Rust versions till it was deprecated,
we need to be able to parse it too.

We pull in and rebuild the stdlib(/crate) with size optimized options
for our static built binary.

Regards,
  Marco

> 
> Best regards,
> 
> -- 
> Paul Barker
> 
> 
> 
