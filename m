Received: from fhigh-b1-smtp.messagingengine.com (fhigh-b1-smtp.messagingengine.com [202.12.124.152])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.99467.1797340394090496802
 for <openembedded-core@lists.openembedded.org>;
 Tue, 15 Dec 2026 05:13:14 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@pbarker.dev header.s=fm2 header.b=grB1W9BV;
 dkim=pass header.i=@messagingengine.com header.s=fm1 header.b=BiXT7q9z;
 spf=pass (domain: pbarker.dev, ip: 202.12.124.152, mailfrom: paul@pbarker.dev)
Received: from ams-compute-01.internal (ams-compute-01.internal [10.64.2.61])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 1C8657A00A2
	for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 08:13:13 -0500 (EST)
Received: from ams-imap-01 ([10.64.2.21])
  by ams-compute-01.internal (MEProxy); Tue, 15 Dec 2026 08:13:13 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pbarker.dev; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm2; t=1797340390;
	 x=1797426790; bh=ox5+iirju3DstENNSC7rUKV538wXNYweiVBrf/5p/5Y=; b=
	grB1W9BVMQ1BZ7AcdlYCM3vAt77D2kHR/frRXJ9V3Kpm67PglmfPkwJKhngJy8dU
	jse4v5ewdYn6Y2lRK+6+h8L8u5nC/btbTPr4xsFLiqZ9UroNdS2ZdLxJV76QgWa4
	V0UeFyYx80eWJdLPbukqRTEfnXUl6ubawpCI739+vCjWTzubfKYwye5kqpWOtxBu
	AP6VGUV+MvKVA3xWFTkJlbUUA5jc/CQphUgq6alqGqizNnYbBzClDXecFzaz7Q2O
	pkpTmk5QP2Qj5tb3Ish+SP3baYvpdNWSAeHYKjm3+GYvgM7S4z/tsGwkhypGPJDo
	yxt4RgmxlwGo4NKxcvYmPg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797340390; x=
	1797426790; bh=ox5+iirju3DstENNSC7rUKV538wXNYweiVBrf/5p/5Y=; b=B
	iXT7q9z++DoD6sY7bbTxbCJGAj57n4t03vEX3uLOylnQEBuvJMZb30AwpkrE/hpq
	LGoCFlnPk0MM1KvPO6FsjGLl8vjBOaiSgvaSDMl4cud0b34JfT/SmehoyKYVp+U4
	oOI622NoLqwWloKGyJGexgs26i3zr4Uxj53uXNieLQ2NJ0fonC0UDKHyW9ynXC1J
	83q6cEgOVxI2OUP8lsiMbGbz/PcqF3xR3CbmD8DdahSGIAvFDcLIhaMZX5nmizcE
	n4pA6l3yUSzq/gNbDvGnhKDpxFhcKTdwEUQxIF38BYp6eISa2tRNtddYNiU8wmmG
	UiqQz0hmLk90L9Jdd39fQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pbarker.dev a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797340390; d=pbarker.dev;
	mf=PHBhdWxAcGJhcmtlci5kZXY+;
	rt=PG9wZW5lbWJlZGRlZC1jb3JlQGxpc3RzLm9wZW5lbWJlZGRlZC5vcmc+;
	s=fm2:rsa-sha256:M0i2KBSXJyPolsJrqt1LlEtUvmZXZieyHxJU3Ohe7QOJmjk
	pdHbV5d61cWSjWckT+p5w5iOhFkfRUiKg86SXTXWU3WGMUy9tczlS6RZZRFu3e89
	gbpmmHDWZCHrJ6BMODDcCIRjlINTpX0nyeLa/XY+gVJmoI+8pVLPiiDqlNSg1Jrt
	VZleJOwUCimLhUwIqmG4wxInoANHCYWDArF6sh0bmbug6waAsSB6jQQW0Mwg+yym
	ZudWDQbvc6y3b3BLLGMw8pK1rcF3hpiOVXom28+L3DIAP1q22yuVBTuyujVNvphY
	gqcYqMC1yJXlO2V+doQpSLRYEdVfj3HveYj6akg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:djAZq3nCcTnYcuOKG6gt8ZQxnrfeGsl+oEtbCkwQvPA=:jqiHjvrK3xG06PI4SuNp26M/Pu7xziA34bBTLCjXvMw=;
X-ME-Sender: <xms:4zwha2HYznpl3ENE9HZAeCPPqOJox4ToZDuAwMfeD3lkiVJEeNHhWQ>
    <xme:4zwhayIbdJNc2RbqVruVuje3NhwkD1c8jrZIGcrNlKZCOHqgDQjdNzqq3zl_0NfCR
    i2CuknvEoJNM3U-Bt6atu7Ucn7tU3nD7B2JpSZNbt3DbIe4gw9lsa4A>
X-ME-Proxy-Cause: dmFkZTFMhVqgNq1CEmeZskhlCNH0O4LM21el9DM+WlYWWTXFI9sW8XhwzWwX4U43JJg88y
    UUJ+wAz9S5Cjc4+NsdVAFceAPQE4i7rnZ3q9jacYPEdvM2NsyECbSTIoLO4aAhPiWL3z6X
    0Uj/UTeE/4ihICYsoPbdn3o7hx260jaSTre7Eel4B5qk67xB0BGV16NwvrNajP/XudQzUC
    6M3S7LargE53VmMb8EN4btcMSzXdAfTAmEbgj0DWEnh5iuuefF5zz2AuZ/leKAwazawDAz
    a1rWZ6G95KafVvaayiOLw4mmwuA1KaQIHs7Ulruie5CdHMCFHUBeHWrE4IHkByN01D5dA2
    XCXxOG0EHQLO9C9pIsybP/4oT453HxAB0B5CT2gOaJfH6fiMUhfBv1AJkWVuFu5VMUA5uR
    nwqeNY7qv27WyYCQMttkX+r72bnSKnYKGkG4zIg/fSLT70k36d4R0MJ19PVftkaMNaIOZv
    txwXkgIOrWVw57JxqirXgejf52vpDRz8GdxafcZEtPF+aPlsvXrL+vdpnafqGcntCcYB0s
    mu7mexrUDRX0A7gj4SRZ8BuujhLOJw6A7B4lM9dGfn6xTAbdSyXwt0R8hWrfnwsKizX7yQ
    Dmem2442C2DT2c1fe5c50h9jzki1BhKZoyOt4zHcSrHZydAMEvzfDGCC3MBw
X-ME-Proxy: <xmx:5Dwha7yc8zL31gL9YZVoaITsTdtlCuKjqYLp-H-t6ehYpps-EqLn2A>
    <xmx:5Dwha8kTyPlFnvPijZqyOvke1TLYYgW1nY5ctwePcS4ySR2JWZah5w>
    <xmx:5Dwha8nRuA3DtiXNH2T0-0ftODO-81y_VwMAjtG7aQ7tjGgEijCSaQ>
    <xmx:5Dwha2wHqCaTHAvU5QAsYsD9CWGMcG5NBom6-2OK9j2u1lm9xrDr7Q>
    <xmx:5jwhaxIPGJ8p8CZ6NI9BOUT58gWLl6DiADRmEoWf7utDzQrIjLJz-2BP>
Feedback-ID: i51494658:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id 5C3AFFA0090; Tue, 15 Dec 2026 08:13:07 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 15 Dec 2026 13:13:06 +0000
Message-Id: <DNLBZQZPLW8Q.SAKBYFE5FO20@pbarker.dev>
Cc: "Alexander Kanavin" <alex.kanavin@gmail.com>, <yocto@pengutronix.de>,
 <antoine.lubineau@tld-robotics.com>, <peter.kjellerstedt@axis.com>,
 <openembedded-core@lists.openembedded.org>
Subject: Re: [yocto] [OE-core] [PATCH v5 2/4]
 classes/cargo-update-recipe-crates: support v1 Cargo.lock format
From: "Paul Barker" <paul@pbarker.dev>
To: "Marco Felsch" <m.felsch@pengutronix.de>
X-Mailer: aerc 0.22.0
References: <20261201-mfe-multi-cargo-lock-files-v5-0-6c4eae24ec27@pengutronix.de> <20261201-mfe-multi-cargo-lock-files-v5-2-6c4eae24ec27@pengutronix.de> <CANNYZj8v_+2kD44JgULOCWX9yHcyME+=qMRxFV=RZMO=ct_OfQ@mail.gmail.com> <mttnh5heo7umbsbryljyyojom6r5ckpeeudzgeozrzf26mjw6l@ytviq4wovxpg> <CANNYZj9=pAeEqnOf6PatezPo9qrJx0iiN8hjyUeWCL_hkNFNPQ@mail.gmail.com> <vzffoje5jelkdlhu7ybgybfsrocf4y7d3lbi25gth5mdovt4k3@epqxf3h7s623> <DNKBG1210Y2C.1WV8ASNVGJG2M@pbarker.dev> <emtozfp37q7mdsdpl5a6wobj4joe76xjkq7y5gmxmilm3r3agm@mspfe3ksjzbz>
In-Reply-To: <emtozfp37q7mdsdpl5a6wobj4joe76xjkq7y5gmxmilm3r3agm@mspfe3ksjzbz>
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 15 Dec 2026 13:13:19 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252899

On Tue Dec 15, 2026 at 11:55 AM GMT, Marco Felsch wrote:
> On 26-12-14 08:34, Paul Barker wrote:
>> On Fri Dec 11, 2026 at 2:02 PM GMT, Marco Felsch wrote:
>> > On 26-12-11 14:42, Alexander Kanavin wrote:
>> >> On Fri, 11 Dec 2026 at 13:57, Marco Felsch <m.felsch@pengutronix.de> =
wrote:
>> >>=20
>> >> > The cfg-if crate still uses the old syntax. The crate depends on
>> >> > rustc-std-workspace-core 1.0.1. With other crates already pulled th=
is
>> >> > dependency, it becomes 'seen'. Once 'seen', the checksum has to mat=
ch.
>> >> > With the old syntax of cfg-if it doesn't match, because the class c=
an't
>> >> > determine the checksum.
>> >> >
>> >>=20
>> >> I'm afraid I still don't understand the problem. What recipe are you
>> >> running the update_crates task on, where cfg-if's lockfile in an obso=
lete
>> >> format becomes a problem? Why is it  a problem for that task, if the =
task
>> >> operates on the lock file of that recipe, which is presumably in the
>> >> supported, recent format, and recursively lists everything needed?
>> >
>> > In our particular case, we rebuild the rust stdlib with size optimized
>> > options and generate a static linked binary. In this particular case t=
he
>> > Cargo.lock files of the whole rust stdlib are checked.
>> >
>> > I think the below example will show the issue:
>> >
>> >  - crate-a
>> >    cargo.lock file version 2+
>> >    deps:
>> >      - rustc-std-workspace-core 1.0.1
>> >      - ...
>> >
>> > is parsed first. The rustc-std-workspace-core+version dep incl. the
>> > checksum is added to the crates.inc file and from now on it's enforced
>> > that all other crates with the same deps
>> > rustc-std-workspace-core+version need to match the checksum.
>> >
>> > Since we rebuild the rust stblib with, cfg-if gets checked too:
>> >
>> >  - cfg-if crate
>> >    cargo.lock file version 1
>> >    deps:
>> >      - rustc-std-workspace-core 1.0.1
>> >
>> > Since we can't parse the checksum for this crate version, the checksum
>> > check (explained above) isn't meet.
>> >
>> > I hope this helped explaining the issue.
>> >
>> > Regards,
>> >   Marco
>>=20
>> Hi Marco,
>>=20
>> Rust library crates typically don't ship with Cargo.lock files, this is
>> usually restricted to application crates, i.e. where a final executable
>> is built.
>>=20
>> Where does the version 1 Cargo.lock file come from? If this is in a
>> public library then a link to this would be really helpful.
>
> The Rust stdlib ships cfg-if, as described above. cfg-if used the old
> format to be compatible with old Rust versions till it was deprecated,
> we need to be able to parse it too.
>
> We pull in and rebuild the stdlib(/crate) with size optimized options
> for our static built binary.

Thanks for the extra info.

The tarball rustc-1.100.1-src.tar.xz contains vendored versions of
cfg-if with Cargo.lock files, both of which are in the obsolete v1
format. These are:

    vendor/cfg-if-1.0.1/Cargo.lock
    vendor/cfg-if-1.0.4/Cargo.lock

Looking at cfg-if-1.0.4.crate as downloaded from crates.io, this also
includes the v1 format Cargo.lock file.

This Cargo.lock file is not present in the cfg-if source repository [1],
so it must have been added during the crate release process. Since
cfg-if is now obsolete and will not be updated, we're stuck with this
until all dependencies on cfg-if are removed across the Rust ecosystem.

Given that, I think we do have to add support for the obsolete v1
format, even though it's annoying to have to support a format that went
obsolete years ago.

[1]: https://github.com/rust-lang/cfg-if

Best regards,

--=20
Paul Barker

