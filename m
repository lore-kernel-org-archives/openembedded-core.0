Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.15240.1796142353231258667
 for <openembedded-core@lists.openembedded.org>;
 Tue, 01 Dec 2026 08:25:53 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@pengutronix.de header.s=20260414 header.b=apBCWnsj;
 spf=pass (domain: pengutronix.de, ip: 185.203.200.13, mailfrom: mfe@pengutronix.de)
Received: from ptx.office.stw.pengutronix.de (ptx.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::109])
	(Authenticated sender: relay-from-ptx.office.stw.pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 6E7B8201911;
	Tue, 01 Dec 2026 17:25:47 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796142347;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=89yjTkO4SuW/rBIkzUqVNPFUjfzmoLHp1Sh28nV+eqA=;
	b=apBCWnsjD7c4BBvxLHYFZXEAZkTMYstNemCEtxWbe8XThGIOq0THW+44yu46Udsk8GSfB5
	X6/m7KH521eoiwvD/KdNfjyoLTdD8WRLm+hCjdenwJi9iEvUpckwSJlzud+dtrsUikzFnz
	MoG1QDkaKf0iol8lYdD3UZVai8YseYrZ4cuXY9VU5atjiRDGcexVOeYO+yIFdTERDTYXwq
	rjT0LnSON2ERanx+f3efGtV1qAT/FIwsi+tSdL/D1JvMBhD1fdwxA9DAjxLR8C9kTTCtwB
	i+1bs2hZzRmID+bs/l7HLrZhXq7E2qw5A6ClsEHhCfr1kRHrHaf1Prs6o1Prbw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796142347;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=89yjTkO4SuW/rBIkzUqVNPFUjfzmoLHp1Sh28nV+eqA=;
	b=e/zMSZWJBF+JD40RmRTb8aKibNrdV9alZLIir3CwLyo7nlG9CLPMdHf0g36pGn7EGIpJ5f
	BisVZ8sqxNMjEA14Ra/ShZ8o68QzDq6+cpg0lJH3PmSPhCdohsbFLbDPlnOj+uEXJZVuIB
	LW+hAWOL6Uwve5EViF8ZvS/lubgc0Wucg+qIXGwerUVMMLKDILcVk6D4wbfoOKTbuns/uj
	kgcxaOKerpogaUZ5pqXCu5jm/PtRmdRZ6Rlzu2Ya/nJdP3VGzShu/L94iro82h41fJBsTF
	uF2QKLCy0/R9pi8n/4ygqt1Nc6SkS3hI9Mn9gUFREVthBK0ZVwFTGn3aDqeLgA==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=relay-from-ptx.office.stw.pengutronix.de smtp.mailfrom=mfe@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796142347; a=rsa-sha256;
	cv=none;
	b=XrHvzM9kw9bZMlWPdhvaPr7CBaF17jKKmq7RLVme9y5a0I806rGclKzGQmoa62Lv5wj6iz
	BhtwM7GN/0VYCDjDKRSGXosCovTTnJYIWeBNqyRz4ojW1JtcYzMybTxyQrSwbdAx13jpBl
	NZ9IJZKmkoUaEJRfWxqaL/Gy8eaZ89Nahn9ho5bwTi7zvNh9bXaRn3HTOlX6HUZRFWk7o2
	LMnnWSq+57suLILhpdubkFPY+h1P4+ZoeKMEJ2PPECGmn7N74YNE9u1qQNBUJznwznpAVS
	66OXLXiwGeA/xshJdwi7yhZnjM94aqi6CrYILJAQzb5+kZLTX19gyHy5xOaoZw==
Received: by ptx.office.stw.pengutronix.de (Postfix, from userid 1064)
	id 588E81BF5C7; Tue, 01 Dec 2026 17:25:47 +0100 (CET)
Date: Tue, 1 Dec 2026 17:25:47 +0100
From: Marco Felsch <m.felsch@pengutronix.de>
To: Paul Barker <paul@pbarker.dev>
Cc: openembedded-core@lists.openembedded.org, peter.kjellerstedt@axis.com, 
	yocto@pengutronix.de, antoine.lubineau@tld-robotics.com
Subject: Re: [OE-core] [PATCH v4 3/3] classes/cargo-update-recipe-crates:
 support multiple Cargo.lock search directories
Message-ID: <nbgugqz5bhez2t4qf2udqfiobe6i632r5wcvgwntoqshy73fz7@t27zyzpjxuxg>
References: <20261130-mfe-multi-cargo-lock-files-v4-0-a3ebce5cc283@pengutronix.de>
 <20261130-mfe-multi-cargo-lock-files-v4-3-a3ebce5cc283@pengutronix.de>
 <DN8V1YTLDUAY.175K5IM80O2V3@pbarker.dev>
 <18ED17AB19C3015E.2226965@lists.openembedded.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <18ED17AB19C3015E.2226965@lists.openembedded.org>
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 01 Dec 2026 16:26:03 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251758

On 26-12-01 10:37, Marco Felsch wrote:
> Hi Paul,
> 
> On 26-11-30 21:24, Paul Barker wrote:
> > Hi Marco,
> > 
> > Thanks for the v4 series, patches 1/3 & 2/3 are good, I have a couple of
> > comments on this one.

[...]

> > > Keep the existing CARGO_LOCK_SRC_DIR and extend it to support a
> > > space-separated list of directories, to allow:
> > >
> > >   CARGO_LOCK_SRC_DIR = "${S} ${STAGING_LIBDIR_NATIVE}/rustlib/src/rust/library"
> > 
> > In this example you'd need to ensure ${STAGING_LIBDIR_NATIVE} is
> > populated before do_update_crates runs. It's probably worth modifying
> > the `addtask` line so do_update_crates always runs after
> > do_prepare_recipe_sysroot.
> 
> My rust package which uses this mechanism has the following line:
> 
> | do_update_crates[depends] += "rust-native:do_populate_sysroot"
> 
> I would still need this line with your proposed change, right? If this
> is the case, what benefit would have a do_prepare_recipe_sysroot?

With v5 this is fixed now. I see that {PN}:do_populate_sysroot didn't
fixed your point. Sorry for the noise.

> > We should also consider what should happen if one of these directories
> > is missing or doesn't contain a Cargo.lock file. Should that cause an
> > error?
> 
> That's a good point, it should have the same behavior as it is right now
> with the single directory use-case:
>  - each specified path need at least one Cargo.lock file
>  - each specified path must exist
>  => else an error is thrown.
> 
> Do you agree?

I've implemented exactly this beavhior in v5. Should be fine since it
mimics the current status.

> > > This way the behavior can be backported.
> > >
> > > Crates found in multiple lockfiles are listed only once, in the section
> > > of the first Cargo.lock containing them; conflicting checksums for the
> > > same crate version now fail the task. The crates.io warning now names the
> > > lockfile it came from. Output for recipes with a single lockfile is
> > > unchanged.
> > 
> > The "first" Cargo.lock file mentioning a particular crate will depend on
> > the order in which Cargo.lock files are parsed. I don't think os.walk()
> > explores subdirectories in a deterministic order, can we modify this so
> > that the output is deterministic?
> 
> Please see the mail from Antoine:
> https://lore.kernel.org/all/CAMPh3wqn5VMvufgZyUC3+=yzm3b0n3aciiROqnTYGDcsg2wgxg@mail.gmail.com/
> 
> This is already a bug in the current implementation. Seems like nobody
> cared till now. Of course we can fix this but this for sure causes
> changes on $someSpecificHostOs. For this reason I would like to leave
> this discussion out of this series.

I've added a deterministic fixes patch to the v5.

Sorry for pushing so fast, but I wanted to get this done because other
recipes rely on this mechanism for possible static builds.

Regards,
  Marco
