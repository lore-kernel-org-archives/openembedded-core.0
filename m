Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.11154.1796993832959574027
 for <openembedded-core@lists.openembedded.org>;
 Fri, 11 Dec 2026 04:57:14 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@pengutronix.de header.s=20260414 header.b=ZEOCYT95;
 spf=pass (domain: pengutronix.de, ip: 185.203.200.13, mailfrom: mfe@pengutronix.de)
Received: from ptx.office.stw.pengutronix.de (ptx.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::109])
	(Authenticated sender: relay-from-ptx.office.stw.pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 8FC4C20185E;
	Fri, 11 Dec 2026 13:57:10 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796993830;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=z9/OktpK3N5KbTuHxHKlc2TiSxrUIl19MtuoYcjNZVg=;
	b=ZEOCYT95G/fSho2hTJ25sqJueEh5QrIcMVCuzresTTJGgE8+nEKcUqodGydp6QpKWNjqgA
	KM3vqg98ltPrVtioQgayM+UTVO6PtI+5unRKcFis7XlZMKqe5ROXVzOybSUHcL8wiGzl0+
	dyrHt/STplO5h7HPeTD5fSpBOCDanu1I/lbe3qbhpXokdlNfr2BOOCmr/0dsmdMGFr8AtI
	J1tqy/DGu9hPylZ+44SZBEp88Mc/GfMYUMbmJ3inpBYg6lcH1eeUxBm2IbFlhDKV13Sy0R
	gDwqskANzdRPJmGLdxpzOW+qORrBg66A/pVcd0g6AkFX2hiM699PEK9twxMCig==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796993830;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=z9/OktpK3N5KbTuHxHKlc2TiSxrUIl19MtuoYcjNZVg=;
	b=emNLuHbFnGybwWyqfKV5IoYMY/2Ki2GXj5V8/9Td54iFlsyhYlUWbjbMV8REunvYERCmkB
	Gue7AA7Ii9MQdPlCWTUSP3EZdnknWIFARt/hDPL4fggjUM57+jGqChNPq9QhFez6wodU1A
	glLrflqjmbX76JSzhK4DSvoDDxqSGtf02mGzSen8mPza4I67WG8f5+htHOKjHDkj4rWWlV
	wNsM1VdCtS8VsC/i8TTshP8PAbyQbbxOOvl9zvUY3idUuTC3f3nAm1hawI4bWJw5NZDSiD
	Wv8Po8u0TtiUEUupPJYtZ4+/e4xNqzgO6xGPHHszVAvl4AvCgNYTIoCPGOxYGA==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=relay-from-ptx.office.stw.pengutronix.de smtp.mailfrom=mfe@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796993830; a=rsa-sha256;
	cv=none;
	b=VoMB0NoRQs7kk2u/WBFvrnNK7erRblrBuBGaFPzqaWcEMhFZ0wUkU+eXzzFx62kM/mgB8I
	BtUzIB6wr3c+QZNTkoIbjNY8RSwEGo9QMGsSczDNufhBr1jFSoLLaWiDkDdp4mFqyN/oHK
	ATqllHwCR0m4dW5I2TEXmme5D5RtXFYKeBEZy85Ep8DrABmdZrEMJYpiXVjzzzM5wmKV2m
	rUvZjKLG/CWTjE5fW7qrAdXkP2vnxdll/TzE2I+64PaZ79/vW7FEio+IC78eyzGYhzDQkQ
	yHpMEMBHnHoUdwhdXUKq1AUG06rZwkBf+txAcm+BkuVslLiSbWTojXTA5Mr1OA==
Received: by ptx.office.stw.pengutronix.de (Postfix, from userid 1064)
	id 66C9B1BF659; Fri, 11 Dec 2026 13:57:10 +0100 (CET)
Date: Fri, 11 Dec 2026 13:57:10 +0100
From: Marco Felsch <m.felsch@pengutronix.de>
To: Alexander Kanavin <alex.kanavin@gmail.com>
Cc: openembedded-core@lists.openembedded.org, peter.kjellerstedt@axis.com, 
	paul@pbarker.dev, antoine.lubineau@tld-robotics.com, yocto@pengutronix.de
Subject: Re: [OE-core] [PATCH v5 2/4] classes/cargo-update-recipe-crates:
 support v1 Cargo.lock format
Message-ID: <mttnh5heo7umbsbryljyyojom6r5ckpeeudzgeozrzf26mjw6l@ytviq4wovxpg>
References: <20261201-mfe-multi-cargo-lock-files-v5-0-6c4eae24ec27@pengutronix.de>
 <20261201-mfe-multi-cargo-lock-files-v5-2-6c4eae24ec27@pengutronix.de>
 <CANNYZj8v_+2kD44JgULOCWX9yHcyME+=qMRxFV=RZMO=ct_OfQ@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CANNYZj8v_+2kD44JgULOCWX9yHcyME+=qMRxFV=RZMO=ct_OfQ@mail.gmail.com>
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 11 Dec 2026 12:57:23 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252623

On 26-12-10 12:18, Alexander Kanavin wrote:
> On Tue, 1 Dec 2026 at 17:21, Marco Felsch via openembedded-core <m.felsch=
> pengutronix.de@lists.openembedded.org> wrote:
> 
> > Cargo.lock files in the old v1 format don't store a checksum per
> > [[package]] but collect them in the [metadata] table as
> > "checksum <name> <version> (<source>)" = "<sha256>". do_update_crates
> > only read the per-package field, so it emitted crate:// entries without
> > SRC_URI[...sha256sum] for such lockfiles. Fall back to the [metadata]
> > checksums and skip "<none>" entries used for e.g. git sources.
> 
> 
> v2 format was introduced (and made default) almost 7 years ago:
> https://blog.rust-lang.org/2020/01/30/Rust-1.41.0/#less-conflict-prone-cargo-lock-format

That's correct, but I still don't see any reason not having the support
for it. 

> Is there some archaic software you have to maintain? Is it built with some
> equally old yocto release? In other words, what prompted writing this patch?

The cfg-if crate still uses the old syntax. The crate depends on
rustc-std-workspace-core 1.0.1. With other crates already pulled this
dependency, it becomes 'seen'. Once 'seen', the checksum has to match.
With the old syntax of cfg-if it doesn't match, because the class can't
determine the checksum.

You can run:
  curl -L https://crates.io/api/v1/crates/cfg-if/1.0.4/download -o cfg-if-1.0.4.crate
  tar -xzf cfg-if-1.0.4.crate

and check the Cargo.lock by yourself if you want. Same is true for
version 1.0.5.

Reason for the old syntax might be to be compatible with legacy Rust.

Regards,
  Marco


> 
> Alex
