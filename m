Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.12512.1796997764289924308
 for <openembedded-core@lists.openembedded.org>;
 Fri, 11 Dec 2026 06:02:44 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@pengutronix.de header.s=20260414 header.b=dTEhwo/o;
 spf=pass (domain: pengutronix.de, ip: 185.203.200.13, mailfrom: mfe@pengutronix.de)
Received: from ptx.office.stw.pengutronix.de (ptx.office.stw.4.pengutronix.de [10.9.0.3])
	(Authenticated sender: relay-from-ptx.office.stw.pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id EE3FB2007E0;
	Fri, 11 Dec 2026 15:02:41 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796997761;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=ehEy+PA/DiUeLKxC58msdPggy6GF4UKp+yG/b2QIAGA=;
	b=dTEhwo/osOOnAALmgc+RfsOzAL856a68yNmGFOxuRUaFyJgZB6SvQCJjCgjziRcSNxp7RP
	hOVrs2HiO0uxqOCcD8zQEW1rwoBGopYisScykbgOLc3kBVUOZQoRKFWloSk8kCteDJFRUO
	W9dD+rAwDlUIv6S6mdc+AvpV/WqwHqaTvQda7pO5XCMkUXJUEitj3oGKOPimLuFktudFzz
	OufvRTueEOVkdwd9nmNaCU+bV9A2Vk2VC2t8Xnq5Fb6aJlDdyBsslFmput9FuqDluolirU
	fjKBrRQpLC0spPFxd5G3qEqVAx/I4lrYeABGmtI3EzUyRZbxW3ni8lFmeSMlDg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796997761;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=ehEy+PA/DiUeLKxC58msdPggy6GF4UKp+yG/b2QIAGA=;
	b=Hubh+ZAAMLgLmfAz2XPZUHZamW4MsLr9cV7MDBALda+wznQNKdRkdrOO+Vuvit9fTggeyP
	d9Gx2YH821YxQGxyC2vAn2EFiytAv44ObzguLkKXmYgvfHzrQaREVL3uO4cQfwFn0UgaA8
	xjHJdv6/FLuPn3p7ZIJVNqOITDakXthKIftpQna2XFb9gGgG1WsNGSGxubZCJ7R279YnIs
	7JS68Nsp+QDB6vEa6MT//XOpdDrc0xbmAW958Fx95tymrLhetCCIhNTuGy4qrGZ2WLeUv5
	kmljjZbXmRUjpNN7uLUKyOEwS8O57/eLcGDtxpUUgU7Tnv3EV/cdWHi37q1xGA==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=relay-from-ptx.office.stw.pengutronix.de smtp.mailfrom=mfe@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796997761; a=rsa-sha256;
	cv=none;
	b=Kns0wCwPJK+sVyKyq5NT7oRgM1wrCNZE+YBVBmhfSAjIZ2Wdg4NoQExM6MajxDjQC0BunV
	LxaM9gVKF+cDiK1bTOta8bWSP1ZjHdU1/+p1mVpCM658xvmxqP94VAl2Sydg5xvaguo3qI
	66SFefDzrC63J6ifJkV5ZH+mCkVpsYtgXMITJrRnlZB1HtfibsPmpR8IvBbGw1cuq/rHr8
	3zAbgYX05c05BSlpVwgItP//o6CkrgXRzqQfZkpa99Uk0WP4DvFYIGHVPuKP1dM67IJpCK
	diDyA+KpFDNMCdqP2q1ydVq/rQvdrk5dToMfrY1r5u2/Yk8wSwEzvXDGdBO8rQ==
Received: by ptx.office.stw.pengutronix.de (Postfix, from userid 1064)
	id D1A281BF659; Fri, 11 Dec 2026 15:02:41 +0100 (CET)
Date: Fri, 11 Dec 2026 15:02:41 +0100
From: Marco Felsch <m.felsch@pengutronix.de>
To: Alexander Kanavin <alex.kanavin@gmail.com>
Cc: openembedded-core@lists.openembedded.org, peter.kjellerstedt@axis.com, 
	paul@pbarker.dev, antoine.lubineau@tld-robotics.com, yocto@pengutronix.de
Subject: Re: [OE-core] [PATCH v5 2/4] classes/cargo-update-recipe-crates:
 support v1 Cargo.lock format
Message-ID: <vzffoje5jelkdlhu7ybgybfsrocf4y7d3lbi25gth5mdovt4k3@epqxf3h7s623>
References: <20261201-mfe-multi-cargo-lock-files-v5-0-6c4eae24ec27@pengutronix.de>
 <20261201-mfe-multi-cargo-lock-files-v5-2-6c4eae24ec27@pengutronix.de>
 <CANNYZj8v_+2kD44JgULOCWX9yHcyME+=qMRxFV=RZMO=ct_OfQ@mail.gmail.com>
 <mttnh5heo7umbsbryljyyojom6r5ckpeeudzgeozrzf26mjw6l@ytviq4wovxpg>
 <CANNYZj9=pAeEqnOf6PatezPo9qrJx0iiN8hjyUeWCL_hkNFNPQ@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CANNYZj9=pAeEqnOf6PatezPo9qrJx0iiN8hjyUeWCL_hkNFNPQ@mail.gmail.com>
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 11 Dec 2026 14:02:55 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252631

On 26-12-11 14:42, Alexander Kanavin wrote:
> On Fri, 11 Dec 2026 at 13:57, Marco Felsch <m.felsch@pengutronix.de> wrote:
> 
> > The cfg-if crate still uses the old syntax. The crate depends on
> > rustc-std-workspace-core 1.0.1. With other crates already pulled this
> > dependency, it becomes 'seen'. Once 'seen', the checksum has to match.
> > With the old syntax of cfg-if it doesn't match, because the class can't
> > determine the checksum.
> >
> 
> I'm afraid I still don't understand the problem. What recipe are you
> running the update_crates task on, where cfg-if's lockfile in an obsolete
> format becomes a problem? Why is it  a problem for that task, if the task
> operates on the lock file of that recipe, which is presumably in the
> supported, recent format, and recursively lists everything needed?

In our particular case, we rebuild the rust stdlib with size optimized
options and generate a static linked binary. In this particular case the
Cargo.lock files of the whole rust stdlib are checked.

I think the below example will show the issue:

 - crate-a
   cargo.lock file version 2+
   deps:
     - rustc-std-workspace-core 1.0.1
     - ...

is parsed first. The rustc-std-workspace-core+version dep incl. the
checksum is added to the crates.inc file and from now on it's enforced
that all other crates with the same deps
rustc-std-workspace-core+version need to match the checksum.

Since we rebuild the rust stblib with, cfg-if gets checked too:

 - cfg-if crate
   cargo.lock file version 1
   deps:
     - rustc-std-workspace-core 1.0.1

Since we can't parse the checksum for this crate version, the checksum
check (explained above) isn't meet.

I hope this helped explaining the issue.

Regards,
  Marco
