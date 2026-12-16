Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.12572.1797434038451912786
 for <openembedded-core@lists.openembedded.org>;
 Wed, 16 Dec 2026 07:13:59 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@pengutronix.de header.s=20260414 header.b=V1/rcpRf;
 spf=pass (domain: pengutronix.de, ip: 185.203.200.13, mailfrom: mfe@pengutronix.de)
Received: from ptx.office.stw.pengutronix.de (ptx.office.stw.4.pengutronix.de [10.9.0.3])
	(Authenticated sender: relay-from-ptx.office.stw.pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 3DEA12007E0;
	Wed, 16 Dec 2026 16:13:52 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797434032;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=LfR40lOSPZCpZM/FUa5vk9VolLBBbDEVc5Qr/1RKFfw=;
	b=V1/rcpRfTYOquBYe/37y9+ox5FytWb1QgX6gBdbrROeIwy+eK8j+XTIHV2LrdQWNXjT7u4
	ogYQ9ch6AcYx6mCouhAsm6HmjqeZQbNBVIIxrvqW/RSq64GHnXN52Ot2g+k9WYhCgEqvu0
	aUK2hW44iXlfQ696J2PppEf+cWR6cobmWWun1OdYcIFQR+Cz1H1Mkuun+mnSj5Ez2wMjY3
	YoQiKTz+PspxAZdUhjlFfC30YLiESZyrOS6FZ9qU1c7La7cZq3C25IT/V6sKlavalWQwte
	MhANd0ipgW1cwb4CXJmo76hsJg2cH3dJbAgHBFEQEwhqM5NNWJ6WmK4NuxCdsA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797434032;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=LfR40lOSPZCpZM/FUa5vk9VolLBBbDEVc5Qr/1RKFfw=;
	b=EoEXp9gQojjm4COMKmGtpqjPi7+WMX/qAIWRresgucy27z44FY5NItZCBlLnwXCepJ+rGs
	kjzaHHA7XL+7CFL9GHGfz7xvBmdVKd0aLf+eXOJ48Vu9kzwxaRBlmBul9DUxCA6KGbUFnb
	q37HVYdx2s+RKiS9VOBsat3prT2ghkaOllQxh9/6yPhv0KD3STVEgEqwX2EOx9lsOzMt3T
	eu0nFIZRgVnZ3YoO9FEu1Ugn/7JkKstx6Ttv9m8R9OcNaPQmIfZBMURLFEbf25GqF5XxOa
	oY9NZloDlHzlDEzt67Ou1NC810WW/AhmYAJ6NgmIUuWLPk6IcMZKWSp+ICdTqQ==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=relay-from-ptx.office.stw.pengutronix.de smtp.mailfrom=mfe@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797434032; a=rsa-sha256;
	cv=none;
	b=BrIgscyPTLGV4oreQN064dHjD3WfK2OABi6Ox/02QpBD1E4sggxYjzJM5s1SArC41RGP1e
	5lmpOAtKQ9oQD8Ht861JcW64aiYqKZwF8XUJK/Kziiy/zhS+gYQTAb0VATgtD2i6QiVXtQ
	OFUEJg7ZxcXvd7v+VtJet0PjZvEExG71Ygln3Dbn6YRWqxwCbAYO4tfVEmYWwkl96q5swI
	vYvPArWIRE+8fpdbvk85AdNj/OiHI12NwXhBfO/8f8JFk8bc1T5MjURq+MuYrYzOZ9trak
	3yswhjoQT78GqGDevOFQwPBSI7I6+roEFvEkjGSYP1KeuuExcoRif0wHV+BheQ==
Received: by ptx.office.stw.pengutronix.de (Postfix, from userid 1064)
	id 19FD81BFA60; Wed, 16 Dec 2026 16:13:52 +0100 (CET)
Date: Wed, 16 Dec 2026 16:13:52 +0100
From: Marco Felsch <m.felsch@pengutronix.de>
To: Alexander Kanavin <alex.kanavin@gmail.com>
Cc: peter.kjellerstedt@axis.com, paul@pbarker.dev, 
	antoine.lubineau@tld-robotics.com, yocto@pengutronix.de, openembedded-core@lists.openembedded.org
Subject: Re: [yocto] [OE-core] [PATCH v5 2/4]
 classes/cargo-update-recipe-crates: support v1 Cargo.lock format
Message-ID: <mf3hwd4yin2d3272vvbyzflpc4p6j7jjvb4v5mdvyxfjb54pxb@f54hw7dadcnc>
References: <vzffoje5jelkdlhu7ybgybfsrocf4y7d3lbi25gth5mdovt4k3@epqxf3h7s623>
 <CANNYZj_Y7hX-t3K+pY7ReM3KvohDXBGw_=9XnyVScJXJ1Htv+w@mail.gmail.com>
 <l5ogadq4dfkqvvtxvz525rlnaeads4b4tt7vrzdbtaxepmlcop@yqcfrokogupm>
 <CANNYZj_6VETBkaGVH0diMJvXDAO8oe_Bs=gbGApTUHdMUeU8Lg@mail.gmail.com>
 <yfirk6gjymxlwvqdmpvkq6o2ihxwxrw3hthpfi7umqdprb4ywt@2p2ff43veugp>
 <CANNYZj8qgZDqbpA6v9DETZUDX8K9ZbPboxoar-BF8NSuDkjh3w@mail.gmail.com>
 <usvy6eeaehhimagavbpvexhuiokg4hyykmkm6yanvk2fwffhbn@zlie7tx5nanz>
 <CANNYZj8=PBYnfKtp8a07nDsnpyzB3d8ntEnhqfZ++mGtLbNk5g@mail.gmail.com>
 <dqw4qqiofgtorzaczgr6sftiiuzrr5tuid46rmdidna46bntac@l5eawrc3wdrl>
 <CANNYZj_n2S5Nmv1FujpkVVA-j3K87HRBKSpFPQE8skChAEqcNQ@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CANNYZj_n2S5Nmv1FujpkVVA-j3K87HRBKSpFPQE8skChAEqcNQ@mail.gmail.com>
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 16 Dec 2026 15:14:01 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253107

On 26-12-16 08:56, Alexander Kanavin wrote:
> I feel that you need to reverse the order of doing things. Start with
> describing what you are using this build-std for. What does it achieve? Why
> is it unstable upstream? Will the community benefit from it? Do you have
> prototype code for it that we can look at? You've been very cagey about the
> ultimate use case, as if it's some kind of pengutronix special secret
> sauce, and I don't particularly like that.

Sorry, but this is not true at all. I've told you my use-case multiple
times.

Again, we use it to build a static linked binary with a size optimized
rust std crate.

I have absolut zero influence why the -Z built-std feature isn't
part of the Rust stable channel yet.

The package, I'm interessted in is rsinit [1] and its no secret source
at all. The package went into meta-oe by mistake. We agreed with Khem
that fixes and features shall go into meta-oe first. Once everything is
settled, the package could be transfered to OE-core [2].

I wanted to do the OE-Core upstream changes for
cargo-update-recipe-crates first and later on provide the required
changes for the rsinit recipe. The other way around doesn't make any
sense.

The mechanism could have been used by others too, e.g. to provide a size
optimized binary for storage-constrained devices. So its absolut no
Pengutronix specific use-case. 

However, the new approach decouples the build-std feature from
cargo-update-recipe-crates.bbclass and therefore I no longer depend on
OE-core.

Regards,
  Marco

[1] https://github.com/pengutronix/rsinit
[2] https://patchwork.yoctoproject.org/project/oe/patch/20261123101533.3325486-1-f.pflug@pengutronix.de/#43733

> 
> Alex
