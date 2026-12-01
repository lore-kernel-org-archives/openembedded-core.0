Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.7487.1796117848900427397
 for <openembedded-core@lists.openembedded.org>;
 Tue, 01 Dec 2026 01:37:29 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@pengutronix.de header.s=20260414 header.b=YJH0R3ML;
 spf=pass (domain: pengutronix.de, ip: 185.203.200.13, mailfrom: mfe@pengutronix.de)
Received: from ptx.office.stw.pengutronix.de (ptx.office.stw.4.pengutronix.de [10.9.0.3])
	(Authenticated sender: relay-from-ptx.office.stw.pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 4C99320101E;
	Tue, 01 Dec 2026 10:37:26 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796117846;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=TjlxbebtljAvoWrNrsbWf6K4/A0N65nioeSR3xwLOnE=;
	b=YJH0R3MLfa3KneYYq/K0xlF2nim+Fl5J2rCh1U0AXBi1F0HbLFwcXSDf5tHBgNEmjl/uVY
	QZFQiUtHwkN5+vjce3FGcvx46oguH0a0Lrr0mRIwBXnejINlrWiaTPRPddwp90upuC1tma
	j5/j6ivVCECO+LErGmQ6ZxHqsUfLb6QkWkhA+N+vUVOs+q0qv98SFh1XSfd0DOkYmbX1/6
	2kinARSDVyU3FE7XhfCa+jpl5Eifsjmlrmg607YeHf6hAh4z8fAxDFAJ+qI71mvxsvb8u/
	IQQRW0DZUs9vg6rcA4Yh47gDsA/o5ME8Bw2QHDUgs7UZyyo00dEFnKzrqgfl/A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796117846;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=TjlxbebtljAvoWrNrsbWf6K4/A0N65nioeSR3xwLOnE=;
	b=UGTWLUkEr8nNPUCkfD66HM9F8COmOh0zDUPTl0+EXlvDUih6wmU+QRrJvEshB4FqbmBDim
	9lts9sZUVuIiFHG3QLKn2GkaSOZ++ou+Qz/ytrgcZRtZF5UZk3u4O/j1Gnm5p8gORpKjsb
	2pAxq5GI00ipfSL4ZTRvae8mU7WV+vuvNdDabujR3woAAxKoQr2LHzqvIxv2sg1WWGduZf
	jDUkU7POdWDX+a9kJEc2kogIMlQbDF3a6kNCEQDC1LidMcgt+tnYKDWwP1TMJMvwX/52gA
	CKeGOpxmBG3jlEqFYAIkjX0s57pRjZQ2RfpngkANqNPxCCo5nSysXuTNjeCThA==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=relay-from-ptx.office.stw.pengutronix.de smtp.mailfrom=mfe@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796117846; a=rsa-sha256;
	cv=none;
	b=OdleB6GK+gpb5sYttcwOmmK7u6HIeA9+PonLgaPoDe1eoIRtQ/G0TS4mnRBflwO9BfUmjz
	6MuqYe/mObI5oSBSJL483CiA3iPa0215tm8iTzXtpH0tmA8T8pCcHd3ljWcLs8wdDHQHnx
	eLJS/xoEkIsggES8sONqaiIs/FmECvHlMFznmz6nIt5XMhpMv11qVPyq12avrnuQT/hzLp
	2Nkvspxu+CZX+SHygK3JV3FB9Itnt0s+R2GtUdiwX2AhYTZ26y3FnHgEBSa+W/NNPSR+kD
	4v6hX5u0D/Y9A8hxVB1slG7N81n6hup/VnWPayQ2UhWQRnXM+z6y/QB+jLcY4Q==
Received: by ptx.office.stw.pengutronix.de (Postfix, from userid 1064)
	id 2E8CD1BF691; Tue, 01 Dec 2026 10:37:26 +0100 (CET)
Date: Tue, 1 Dec 2026 10:37:26 +0100
From: Marco Felsch <m.felsch@pengutronix.de>
To: Paul Barker <paul@pbarker.dev>
Cc: openembedded-core@lists.openembedded.org, peter.kjellerstedt@axis.com, 
	yocto@pengutronix.de, antoine.lubineau@tld-robotics.com
Subject: Re: [OE-core] [PATCH v4 3/3] classes/cargo-update-recipe-crates:
 support multiple Cargo.lock search directories
Message-ID: <a4khjdd6zgrsat4wfy3mjre4zwan75hb6evkrankr3bj7ezgjg@i5rhoutq5kfl>
References: <20261130-mfe-multi-cargo-lock-files-v4-0-a3ebce5cc283@pengutronix.de>
 <20261130-mfe-multi-cargo-lock-files-v4-3-a3ebce5cc283@pengutronix.de>
 <DN8V1YTLDUAY.175K5IM80O2V3@pbarker.dev>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <DN8V1YTLDUAY.175K5IM80O2V3@pbarker.dev>
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 01 Dec 2026 09:37:39 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251697

Hi Paul,

On 26-11-30 21:24, Paul Barker wrote:
> Hi Marco,
> 
> Thanks for the v4 series, patches 1/3 & 2/3 are good, I have a couple of
> comments on this one.

Thanks for the review! :)

> On Mon Nov 30, 2026 at 8:40 PM GMT, Marco Felsch wrote:
> > Recipes using cargo's -Z build-std must also vendor the standard
> > library's dependencies. The std sources staged by rust-native
> > (.../rustlib/src/rust/library) ship a Cargo.lock but no vendor
> > directory, so those crates need crate:// entries in SRC_URI as well.
> > Until now only a single directory could be scanned (CARGO_LOCK_SRC_DIR),
> > which forced the std crate list to be maintained by hand and go stale on
> > toolchain upgrades, breaking do_compile with:
> >
> >   error: failed to select a version for the requirement
> >   `cfg-if = "^1.0"` (locked to 1.0.4)
> >
> > Keep the existing CARGO_LOCK_SRC_DIR and extend it to support a
> > space-separated list of directories, to allow:
> >
> >   CARGO_LOCK_SRC_DIR = "${S} ${STAGING_LIBDIR_NATIVE}/rustlib/src/rust/library"
> 
> In this example you'd need to ensure ${STAGING_LIBDIR_NATIVE} is
> populated before do_update_crates runs. It's probably worth modifying
> the `addtask` line so do_update_crates always runs after
> do_prepare_recipe_sysroot.

My rust package which uses this mechanism has the following line:

| do_update_crates[depends] += "rust-native:do_populate_sysroot"

I would still need this line with your proposed change, right? If this
is the case, what benefit would have a do_prepare_recipe_sysroot?

> We should also consider what should happen if one of these directories
> is missing or doesn't contain a Cargo.lock file. Should that cause an
> error?

That's a good point, it should have the same behavior as it is right now
with the single directory use-case:
 - each specified path need at least one Cargo.lock file
 - each specified path must exist
 => else an error is thrown.

Do you agree?

> > This way the behavior can be backported.
> >
> > Crates found in multiple lockfiles are listed only once, in the section
> > of the first Cargo.lock containing them; conflicting checksums for the
> > same crate version now fail the task. The crates.io warning now names the
> > lockfile it came from. Output for recipes with a single lockfile is
> > unchanged.
> 
> The "first" Cargo.lock file mentioning a particular crate will depend on
> the order in which Cargo.lock files are parsed. I don't think os.walk()
> explores subdirectories in a deterministic order, can we modify this so
> that the output is deterministic?

Please see the mail from Antoine:
https://lore.kernel.org/all/CAMPh3wqn5VMvufgZyUC3+=yzm3b0n3aciiROqnTYGDcsg2wgxg@mail.gmail.com/

This is already a bug in the current implementation. Seems like nobody
cared till now. Of course we can fix this but this for sure causes
changes on $someSpecificHostOs. For this reason I would like to leave
this discussion out of this series.

Regards,
  Marco

> > Signed-off-by: Marco Felsch <m.felsch@pengutronix.de>
> > ---
> >  .../cargo-update-recipe-crates.bbclass             | 53 ++++++++++++++--------
> >  1 file changed, 33 insertions(+), 20 deletions(-)
> >
> > diff --git a/meta/classes-recipe/cargo-update-recipe-crates.bbclass b/meta/classes-recipe/cargo-update-recipe-crates.bbclass
> > index 9f92f0a522979fde8f0b88abdefb9a03c0c651ee..449a1c5d81b92c686e9aea76648a55e88ec77efc 100644
> > --- a/meta/classes-recipe/cargo-update-recipe-crates.bbclass
> > +++ b/meta/classes-recipe/cargo-update-recipe-crates.bbclass
> > @@ -23,12 +23,12 @@ do_update_crates[doc] = "Update the recipe by reading Cargo.lock and write in ${
> >  
> >  RECIPE_UPGRADE_EXTRA_TASKS += "do_update_crates"
> >  
> > -# The directory where to search for Cargo.lock files
> > +# Space-separated list of directories where to search for Cargo.lock files.
> > +# Crates found in multiple Cargo.lock files are listed only once, in the
> > +# section of the first Cargo.lock file that contains them.
> >  CARGO_LOCK_SRC_DIR ??= "${S}"
> >  
> >  python do_update_crates() {
> > -    cargo_lock_src_dir = d.getVar("CARGO_LOCK_SRC_DIR")
> > -
> >      def get_legacy_checksums(crates, filename):
> >          # Old (v1) Cargo.lock files do not carry a 'checksum' field per
> >          # [[package]]; instead they are collected in the [metadata] table:
> > @@ -48,13 +48,13 @@ python do_update_crates() {
> >              checksums[(name, version, source)] = value
> >          return checksums
> >  
> > -    def get_crates(filename):
> > +    def get_crates(filename, src_dir, seen):
> >          try:
> >              import tomllib
> >          except ImportError:
> >              import bb._vendor.tomli as tomllib
> >  
> > -        c_list = '# from %s' % os.path.relpath(filename, cargo_lock_src_dir)
> > +        c_list = '# from %s' % os.path.relpath(filename, src_dir)
> 
> If there are two entries in CARGO_LOCK_SRC_DIR, each path containing a
> Cargo.toml file, this will just say `# from Cargo.lock` for each. Is
> there a better way to differentiate them without embedding absolute
> paths in the output?
> 
> Best regards,
> 
> -- 
> Paul Barker
> 

> 
> -=-=-=-=-=-=-=-=-=-=-=-
> Links: You receive all messages sent to this group.
> View/Reply Online (#251650): https://lists.openembedded.org/g/openembedded-core/message/251650
> Mute This Topic: https://lists.openembedded.org/mt/122523102/4454719
> Group Owner: openembedded-core+owner@lists.openembedded.org
> Unsubscribe: https://lists.openembedded.org/g/openembedded-core/unsub [m.felsch@pengutronix.de]
> -=-=-=-=-=-=-=-=-=-=-=-
> 

