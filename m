Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.9715.1797465345214713206
 for <openembedded-core@lists.openembedded.org>;
 Wed, 16 Dec 2026 15:55:46 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@pengutronix.de header.s=20260414 header.b=aFPqhmyt;
 spf=pass (domain: pengutronix.de, ip: 185.203.200.13, mailfrom: mfe@pengutronix.de)
Received: from ptx.office.stw.pengutronix.de (ptx.office.stw.4.pengutronix.de [10.9.0.3])
	(Authenticated sender: relay-from-ptx.office.stw.pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 9B0E420297B;
	Thu, 17 Dec 2026 00:55:38 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797465338;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Z7+UsahhtRF3yDIUsz2cbxyO6wGitER0s/itJ4jQbdQ=;
	b=aFPqhmytYD+JHUyIKwe+FqseVmVIu2HLJEIER1TAvxuOHWdhFWvyb3N/RuRDJGDHHFQynM
	UpvO5oKikeP6v1I5EcCOZsA3UVjeDbBYrOhSsM5H1QAZs+31ypBoJVX+zfVeKDM74I0FFI
	VPcErWhSUKqbYvvfn2kaQXaxuyojZHDnnZQXzjShd9FecHFjQ7+26ebenQnhxJXDsEmvpZ
	F+gCOSnjfFuyLuHv4gGn3KOK0VpE/bZUZf03tcZEe+vt5qPQczWwap4e6KZrkZI6jHF2Dd
	s1LuEOXGS3gff0crhC00nkwcip1x475OIY8X0uL75PaXMNJWKIuTSoLQ58rHEw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797465338;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Z7+UsahhtRF3yDIUsz2cbxyO6wGitER0s/itJ4jQbdQ=;
	b=e4T3gG5BTKa3Uu8/izl9mn9NIxkx4578wPXtuz6hQR06yrmtL1XG/0BlNcxaWu6z8nOhqF
	fSX/tnsEfXentdkT4Z2fcdk6LmgPQQ9XHbRzaUreodSw+PN1BIDZiwb++RwF61d7Vj2clB
	sfMLaoVThHT2oUm7B8UD/Pj795dixhdMO24dIqX9xewn6fYbnbunH3eQeugpETYbxXxtIQ
	yoiEEpG3V9uBvto0MGEWLlEGg1WVSjwduJFJo+wGmTyU3n/R4ol5Hd+8AaoTalGEo+e53w
	nWdOkfIe8egTBmWOoAmB/t0SXy2/zZTaznkk5w74DAofwoTcSC4Ezg6BjAU4RQ==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=relay-from-ptx.office.stw.pengutronix.de smtp.mailfrom=mfe@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797465338; a=rsa-sha256;
	cv=none;
	b=fL9ojJkM0lgTAuRsGr4wAs4Jjla1kG4oIQJJjido3TbyeJorut2Ze74pYeKWFn7/m+BVOG
	IbrsRQI5T00+dx5wWAD5XwOzcGeKs+Y1azyTvBSHy5I+taquvdDu4g0yR3xOKB6wGE3VvA
	HAWVB5V3Mfl67CKRgNoVY5YjY5J1MRRo+aAcGyLnqvgE3uwKz3PKCkvzz5iTcaHJ6nVJik
	l2aiPSOWJi0s3qBKEJ1JpF+6JwVZ/J5+QPmO9sCXHL0fEyNkKDoey4yWtAX19gJt6oa5db
	pY79G7D/vOBAG/tzPM6y0XciMlpIZFDBitwy3Dx43qcXy7rNhr5f3LF4fGlA4A==
Received: by ptx.office.stw.pengutronix.de (Postfix, from userid 1064)
	id 70FF41BFA49; Thu, 17 Dec 2026 00:55:38 +0100 (CET)
Date: Thu, 17 Dec 2026 00:55:38 +0100
From: Marco Felsch <m.felsch@pengutronix.de>
To: Alexander Kanavin <alex.kanavin@gmail.com>
Cc: peter.kjellerstedt@axis.com, paul@pbarker.dev, 
	antoine.lubineau@tld-robotics.com, yocto@pengutronix.de, openembedded-core@lists.openembedded.org
Subject: Re: [yocto] [OE-core] [PATCH v5 2/4]
 classes/cargo-update-recipe-crates: support v1 Cargo.lock format
Message-ID: <7qcgnf344s33u7hswxfefk3bcnw7en7xx3t5cnhp6zvwcsiult@wivg5bg6ekp7>
References: <l5ogadq4dfkqvvtxvz525rlnaeads4b4tt7vrzdbtaxepmlcop@yqcfrokogupm>
 <CANNYZj_6VETBkaGVH0diMJvXDAO8oe_Bs=gbGApTUHdMUeU8Lg@mail.gmail.com>
 <yfirk6gjymxlwvqdmpvkq6o2ihxwxrw3hthpfi7umqdprb4ywt@2p2ff43veugp>
 <CANNYZj8qgZDqbpA6v9DETZUDX8K9ZbPboxoar-BF8NSuDkjh3w@mail.gmail.com>
 <usvy6eeaehhimagavbpvexhuiokg4hyykmkm6yanvk2fwffhbn@zlie7tx5nanz>
 <CANNYZj8=PBYnfKtp8a07nDsnpyzB3d8ntEnhqfZ++mGtLbNk5g@mail.gmail.com>
 <dqw4qqiofgtorzaczgr6sftiiuzrr5tuid46rmdidna46bntac@l5eawrc3wdrl>
 <CANNYZj_n2S5Nmv1FujpkVVA-j3K87HRBKSpFPQE8skChAEqcNQ@mail.gmail.com>
 <mf3hwd4yin2d3272vvbyzflpc4p6j7jjvb4v5mdvyxfjb54pxb@f54hw7dadcnc>
 <CANNYZj_w93ay8LS_P+P2mse0coMVNbXkQang6ovJ940i=Lx4aQ@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CANNYZj_w93ay8LS_P+P2mse0coMVNbXkQang6ovJ940i=Lx4aQ@mail.gmail.com>
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 16 Dec 2026 23:55:51 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253126

On 26-12-16 18:03, Alexander Kanavin wrote:
> I didn't mean the order of doing the work. I meant the order in which you
> explain the work to maintainers and reviewers, e.g. me or Paul.
> 
> In this situation it's really best to start with the core use case:
> optimizing the footprint of an early initramfs executable, implemented in
> Rust. You present the project which is being optimized, you show the

It could be of interesset for any rust package, if you have size
contrainted embedded devices not just for our initramfs rust
application.

> options used to optimized it, and you present the numbers before and after
> (disk, memory, execution speed). If needed, you propose making it a general

Does a OE-Core contribution require really this level of detail, or is
just out of curiousity? If it is required you would need to do this
level of detail for each PACKAGECONFIG default change, for each and
every package in OE-Core.

> function (if it's in a bbclass or other common place, or a recipe that you
> intend to add to oe-core). Then, once we fully understand (and support)
> your goals and design, we can start looking at patches, and I assure you,
> the patch review would have been far smoother and quicker then.

The intent of this patchset was pretty clear written in the last patch
of this series. If you followed the earlier version, there were only two
patches one adding a fix and one adding the multidir support.
Yes, the approach had flaws but the first sentence of the last patch
starts with:

| Recipes using cargo's -Z build-std must also vendor the standard
| library's dependencies.

So obviously I want to build a rust package with a custom build std
crate. Yes I could have added why build-std is used, but you never asked
on this particular patch. Once you asked on this v1 fix which is _still_
valid, I told you why we're rebuilding the std crate.

> I'd still very much like to see those optimization options and numbers. Can
> you show them?

Numbers are:
 - initramfs size and static linked rsinit (musl): ~90-100KB
 - initramfs size and static linked rsinit (glibc): ~450-500KB
 - initramfs size and dynamic linked rsinit (glibc): ~2-3MB

Of course loading time is faster but I have no measurements on my hand
currently.

Execution time is also not measured because it also depends on the
kernel to init the block device.

Regards,
  Marco
