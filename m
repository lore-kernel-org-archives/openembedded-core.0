Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.3648.1797363010445229851
 for <openembedded-core@lists.openembedded.org>;
 Tue, 15 Dec 2026 11:30:11 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@pengutronix.de header.s=20260414 header.b=b4yueF+w;
 spf=pass (domain: pengutronix.de, ip: 185.203.200.13, mailfrom: mfe@pengutronix.de)
Received: from ptx.office.stw.pengutronix.de (ptx.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::109])
	(Authenticated sender: relay-from-ptx.office.stw.pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id ECB88202B03;
	Tue, 15 Dec 2026 20:30:03 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797363003;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=30UGbc0UmbWu2eO+Kgq4Fqgw1idGrse9veLLKAtWrLU=;
	b=b4yueF+wMXiA6Zti+VOE9vdR9PCTizOjJxZrBuR4gYyNwkPo88j4ATrtULt5eudMyCDWJc
	NFifYBY5JCkY6ARfMe/yYpOe36MOIdxeECyXW2wJx9+TJz0ua6jAl3buRonPXsSEZDhUjl
	cXjzXpMU3AXmliozpFlq93lGgzbpfFa3rdpZ+gBDkix98AACgx65D+Q7DiEnwqnV2KMyGJ
	Mz9HHXr/BiFZtelZnZMF4Aip7VfBeZ4kFDv2R6gcG/Z9mzU+3qUjXSZuDTDG0N3Md58qsS
	ZlOoj57eeJi77Rq6Uxmb6IeDoB48gBYythblOIq0Ekx7ES53WVFFnFyH6SrS2Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797363003;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=30UGbc0UmbWu2eO+Kgq4Fqgw1idGrse9veLLKAtWrLU=;
	b=JTbQYp98ccy0hfc7LtF25vcvMnfUFsaDd9YPh1c2EnKfCJDp09ZgloFk9lmXsLIk5iCFJN
	Cie0YTBmWO196oopjNxa1oI8TBaYSIMTbfRNhWngY0NODmlOedcLLCJ50QRvtt47pZjscA
	20McX33PkgJQM/2w0QzNON8HmbyA3SXYYyMGbb453QAfeAJjI3IKGjbWdJW3FEWTo7zz5q
	/1qQJS9Tlk6b7rhZDrP7R1YhVHLMMB4NveicopL/jVkD3KIvTXd1rbxq68cMSdbLTsXKd9
	BpwKmYooNhSH/U4kWHcs9fTMzuY3/KX6P9y+zUKzf+O262cBkvS9NPbv41sNKQ==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=relay-from-ptx.office.stw.pengutronix.de smtp.mailfrom=mfe@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797363003; a=rsa-sha256;
	cv=none;
	b=dsLJFZXbgIll+Ndyk/CcH/J1BcIul3ajDlU/ZnPc78ESKhU720WU46WunS2wB5mRzWE+8w
	m7/yN/w+KDUkud3O58HRHlCiTyiBS62iT7ghvW2fZEPKoqStwDmaSsILWQk6j7bdR3q6qV
	PT40lW+xUOgVilZjV1zCgOcvV50qOEgqGMDT2lKrSgllsaMxttqFCm4hZnzUU/BNeDoH2Y
	+8xuQtxP1nuEGZm0Y18EoFYnh8I499lJsezBBRZnQG4/8SI1dHrW3vPQ3U/1o3AViyHGXs
	7QtkMGdPhifGaXtHg3BSjFkYWARDZxNm+pUmJIrXTyz5eqxvN1PnSQkofsuN1g==
Received: by ptx.office.stw.pengutronix.de (Postfix, from userid 1064)
	id D054C1BF8CA; Tue, 15 Dec 2026 20:30:03 +0100 (CET)
Date: Tue, 15 Dec 2026 20:30:03 +0100
From: Marco Felsch <m.felsch@pengutronix.de>
To: Alexander Kanavin <alex.kanavin@gmail.com>
Cc: antoine.lubineau@tld-robotics.com, yocto@pengutronix.de, 
	paul@pbarker.dev, peter.kjellerstedt@axis.com, 
	openembedded-core@lists.openembedded.org
Subject: Re: [yocto] [OE-core] [PATCH v5 2/4]
 classes/cargo-update-recipe-crates: support v1 Cargo.lock format
Message-ID: <yfirk6gjymxlwvqdmpvkq6o2ihxwxrw3hthpfi7umqdprb4ywt@2p2ff43veugp>
References: <20261201-mfe-multi-cargo-lock-files-v5-0-6c4eae24ec27@pengutronix.de>
 <20261201-mfe-multi-cargo-lock-files-v5-2-6c4eae24ec27@pengutronix.de>
 <CANNYZj8v_+2kD44JgULOCWX9yHcyME+=qMRxFV=RZMO=ct_OfQ@mail.gmail.com>
 <mttnh5heo7umbsbryljyyojom6r5ckpeeudzgeozrzf26mjw6l@ytviq4wovxpg>
 <CANNYZj9=pAeEqnOf6PatezPo9qrJx0iiN8hjyUeWCL_hkNFNPQ@mail.gmail.com>
 <vzffoje5jelkdlhu7ybgybfsrocf4y7d3lbi25gth5mdovt4k3@epqxf3h7s623>
 <CANNYZj_Y7hX-t3K+pY7ReM3KvohDXBGw_=9XnyVScJXJ1Htv+w@mail.gmail.com>
 <l5ogadq4dfkqvvtxvz525rlnaeads4b4tt7vrzdbtaxepmlcop@yqcfrokogupm>
 <CANNYZj_6VETBkaGVH0diMJvXDAO8oe_Bs=gbGApTUHdMUeU8Lg@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CANNYZj_6VETBkaGVH0diMJvXDAO8oe_Bs=gbGApTUHdMUeU8Lg@mail.gmail.com>
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 19:30:12 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252944

On 26-12-15 19:48, Alexander Kanavin wrote:
> On Tue, 15 Dec 2026 at 13:44, Marco Felsch <m.felsch@pengutronix.de> wrote:
> 
> >
> > +do_update_crates[depends] += "rust-native:do_populate_sysroot"
> > +CARGO_LOCK_SRC_DIR = "${STAGING_LIBDIR_NATIVE}/rustlib/src/rust/library"
> > +
> >
> 
> This is the piece I was looking for. Doing this is hacky and there are no
> promises that this will continue to work: the library sources are installed
> by the rust recipe to that location for the purpose of building the kernel
> (specifically being able to run 'make rustavailable'), and shouldn't be
> used for other goals.
> 
> I'd suggest you rather follow what the main rust recipes do, and include
> rust-source.inc/common-source.inc directly into the needed recipe, so the
> complete set of crates is available in ${WORKDIR} and you don't need to
> separately maintain and fetch them in SRC_URI. This allows dropping both
> the v1 support patch and the multidir patch that add code without tests for
> what honestly is a marginal use case with a single user.

Can you please elaborate (small snippet for hello-rs) how this would fit
my need to pull in:
  1) the package sources and
  2) the rust std sources

IMHO the cfg-if issue can still be triggered.

If your package pulls in the cfg-if package as depedency and no one
pulls in in the rustc-std-workspace-core, you would never add it
rustc-std-workspace-core to the cargo source list which gets pulled by
bitbake to build the local cargo registry or did I miss something?

Regards,
  Marco


> 
> @Paul Barker <paul@pbarker.dev> FYI.
> 
> Alex
