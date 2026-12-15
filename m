Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.5552.1797368527971902367
 for <openembedded-core@lists.openembedded.org>;
 Tue, 15 Dec 2026 13:02:08 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@pengutronix.de header.s=20260414 header.b=DjUwV3as;
 spf=pass (domain: pengutronix.de, ip: 185.203.200.13, mailfrom: mfe@pengutronix.de)
Received: from ptx.office.stw.pengutronix.de (ptx.office.stw.4.pengutronix.de [10.9.0.3])
	(Authenticated sender: relay-from-ptx.office.stw.pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id A4A1B205C5C;
	Tue, 15 Dec 2026 22:02:01 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797368521;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=KkzbUErayl/su3aHna2FvD87h+mf8Wt4Xtg+v0UBmMM=;
	b=DjUwV3asoqbS3bgxsRkC79EMyBRbEhDio4kQIIokQ94G5x6+Ttfe+hb7OgS6yIYV3OwCHH
	bPy4Tal7K+1j/K6JVt2C7VVygnjKbliftBsDDi08fcTQhx9rLIiGft6mzw3viGQmA6yM4m
	pMZevlNe4IEFCYu/rAXKzXWM+7ny7bR625TGW8jsfrks6rPOBnvGosczMH621WppRLC+gt
	vyhYaEiOidTBj3S3mu781HkP1lRHvGX0aMg64IYENFNRZf2WVyXOFxZSatRh03IkGiIRs/
	FXAX63M+A9a9Dvus4oIFz0x1EbUMIT6UMysWXYM0WE+QA8YiKIcUsj4e6+DYPw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797368521;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=KkzbUErayl/su3aHna2FvD87h+mf8Wt4Xtg+v0UBmMM=;
	b=U6UAP9KWSRfcY5bAA1DqPJaDm1VpI/LImp7mNnwqAFy8EfEPmlCHpbudW8pKJqr+13hGdl
	+uEvvrhG8z9BOLCF8rqjkmqnYCPQLdVgNt0wovc+FteYXPOEIPsu5lV+eAsUdQWv42WjDF
	kE2eAOVC+sWTT6n9q8ibwjvVdebbYDcqQnH/lE2AkSO8mDp6a2zSugK59bCucieubK3Vfw
	/x4be8M2XFXnNYNkiELekFjpj4pQWZRE302tg12GKsTPeJgV/dKlrS0UuBLDDU1ybKQCS3
	FpxW4NK7jAK2aU1xgGW4r+UOA+qCZqzD3xlHxSPUwdMz+9X2N1/N1V8+6A+dbA==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=relay-from-ptx.office.stw.pengutronix.de smtp.mailfrom=mfe@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797368521; a=rsa-sha256;
	cv=none;
	b=Z8pOwNCejxa8WDnSuQ/70HuI+vNG6rVM7clLygkBuwtfMFfBqs3JdBvm1fX3il/1rS1oRs
	XIFgvfwAOVsvVejo5jdR5Rcwk+WBtSTrI4cG8Dq2e1L7z5WY+IYA0nleQB5eKUu5WW+ptN
	hibLbM+WJP6+CUtSqS+2QVKIrNwYIODeDeiiXPNvEAdvYkeHqQu5qDgDhAKOLFTFf4xIKC
	8xHT5frTVdhzR/yRbZk5syEQ930poE9wLFVFKxE1z1Y7fq7fo0oG2wTxjNo1cnbqe0SKmk
	AE4wh0E3WQ38yKgI4uqaLCRVpirc57Si45EoYSAou5lYxcXYbRNMCFUrBAJZVA==
Received: by ptx.office.stw.pengutronix.de (Postfix, from userid 1064)
	id 900AF1BF8CA; Tue, 15 Dec 2026 22:02:01 +0100 (CET)
Date: Tue, 15 Dec 2026 22:02:01 +0100
From: Marco Felsch <m.felsch@pengutronix.de>
To: Alexander Kanavin <alex.kanavin@gmail.com>
Cc: antoine.lubineau@tld-robotics.com, yocto@pengutronix.de, 
	paul@pbarker.dev, peter.kjellerstedt@axis.com, 
	openembedded-core@lists.openembedded.org
Subject: Re: [yocto] [OE-core] [PATCH v5 2/4]
 classes/cargo-update-recipe-crates: support v1 Cargo.lock format
Message-ID: <usvy6eeaehhimagavbpvexhuiokg4hyykmkm6yanvk2fwffhbn@zlie7tx5nanz>
References: <20261201-mfe-multi-cargo-lock-files-v5-2-6c4eae24ec27@pengutronix.de>
 <CANNYZj8v_+2kD44JgULOCWX9yHcyME+=qMRxFV=RZMO=ct_OfQ@mail.gmail.com>
 <mttnh5heo7umbsbryljyyojom6r5ckpeeudzgeozrzf26mjw6l@ytviq4wovxpg>
 <CANNYZj9=pAeEqnOf6PatezPo9qrJx0iiN8hjyUeWCL_hkNFNPQ@mail.gmail.com>
 <vzffoje5jelkdlhu7ybgybfsrocf4y7d3lbi25gth5mdovt4k3@epqxf3h7s623>
 <CANNYZj_Y7hX-t3K+pY7ReM3KvohDXBGw_=9XnyVScJXJ1Htv+w@mail.gmail.com>
 <l5ogadq4dfkqvvtxvz525rlnaeads4b4tt7vrzdbtaxepmlcop@yqcfrokogupm>
 <CANNYZj_6VETBkaGVH0diMJvXDAO8oe_Bs=gbGApTUHdMUeU8Lg@mail.gmail.com>
 <yfirk6gjymxlwvqdmpvkq6o2ihxwxrw3hthpfi7umqdprb4ywt@2p2ff43veugp>
 <CANNYZj8qgZDqbpA6v9DETZUDX8K9ZbPboxoar-BF8NSuDkjh3w@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CANNYZj8qgZDqbpA6v9DETZUDX8K9ZbPboxoar-BF8NSuDkjh3w@mail.gmail.com>
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 21:02:15 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252953

On 26-12-15 21:19, Alexander Kanavin wrote:
> On Tue, 15 Dec 2026 at 20:30, Marco Felsch <m.felsch@pengutronix.de> wrote:
> 
> > Can you please elaborate (small snippet for hello-rs) how this would fit
> > my need to pull in:
> >   1) the package sources and
> >   2) the rust std sources
> >
> > IMHO the cfg-if issue can still be triggered.
> >
> > If your package pulls in the cfg-if package as depedency and no one
> > pulls in in the rustc-std-workspace-core, you would never add it
> > rustc-std-workspace-core to the cargo source list which gets pulled by
> > bitbake to build the local cargo registry or did I miss something?
> >
> 
> Before we discuss further, I forgot to mention another problem: if oe-core
> updates the rust recipe to a newer version, then the list of standard
> library crates generated by update_crates task from a previous version's
> sysroot installation and written into SRC_URI in a recipe becomes
> mismatched with it. And that will invite trouble and mysterious failures.

The recipe would need to run update_crates in this case, of course. Is
this really an issue? Layers are updated on purpose and during such an
layer update, you can run the update_crates. E.g. the CI runs dependabot
and $user needs to fix the fallout. No rust ecosystem version bump -> no
changes, bumps exist -> run update_crates.

> Basically Cargo.lock of the standard library will ask for one set of
> versions, the recipe will provide a different set, and cargo will not be
> able to find what is locked, and fail. Is this the case?

Sorry but I don't get this. OE-Core provide a certain rust version. In
case the version is updated, the recipe needs to be updated as well.
OE-Core defines the rust version to use. I've never seen a multi
rust-version case. Either the whole system uses 1.98.1 or 1.100.1 but
not both.

If mean different versions of the same crates, this isn't an issue at
all. E.g. rustc-1.98.1-src/vendor/ already uses 3 differeent versions of
cfg-if:

- rustc-1.98.1-src/vendor/cfg-if-1.0.4/
- rustc-1.98.1-src/vendor/cfg-if-1.0.1/
- rustc-1.98.1-src/vendor/cfg-if-1.0.0/

The multdir patch verifies that "crate+version" = "checksum" is meet
across all used crates, which triggers the bug for cfg-if. This is
something which must be the case always, all the time, across all rust
versions else you have other very serious problems.

> If it is, then the only idea I have right now, is to adjust the rust recipe
> (via .bbappend) to put all the crates from the unpacked source into the
> sysroot, and then have the recipe that needs to use -Z build-std to get
> them from the sysroot and place them into ${WORKDIR} in a layout identical
> to what the crate fetcher would do. Heavy and horrible but guarantees that
> they will match. You can probably speed it up by using hard links.

I've checked rust-source.inc and common-source.inc you mentioned
previously. This doesn't fit my use-case for my-package_1.0.bb since it
is supposed to be used for the rust ecosystem recipes and not for
arbitrary rust application/libraries recipes.

What I've thought about is something like this:
 - a small class, say cargo-build-std.bbclass:

   DEPENDS += "rust-native"
   do_configure:append() {
       for c in ${STAGING_LIBDIR_NATIVE}/rustlib/src/rust/vendor/*; do
           [ -e ${CARGO_VENDORING_DIRECTORY}/$(basename $c) ] || \
               ln -s $c ${CARGO_VENDORING_DIRECTORY}/
       done
   }

 - and the recipe pulls it via cargo-build-std

I think this goes in the same direction as you mentioned. Either way is
fine for me but it's important to have a mainline solution. I don't want
hacks nor local workarounds.

That being said, the cfg-if v1 issue isn't solved by this. Sure I can
ignore it since I'm no longer triggered with a solution I've suggested
above, but other could still trigger it.

Regards,
  Marco


> 
> Alex
> 
> Alex
