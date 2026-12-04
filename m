Received: from mail-106105.protonmail.ch (mail-106105.protonmail.ch [79.135.106.105])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.8366.1796392158717750134
 for <openembedded-core@lists.openembedded.org>;
 Fri, 04 Dec 2026 05:49:19 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@geanix.com header.s=protonmail header.b=PapUpop9;
 spf=pass (domain: geanix.com, ip: 79.135.106.105, mailfrom: sean@geanix.com)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=geanix.com;
	s=protonmail; t=1796392156; x=1796651356;
	bh=Hh6B8F9TfbgB4Z8+A9ndjw0UKi4vtFKzTBm90xhNKMw=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=PapUpop9uy9aBNCuIPmgaHx8LdkwbM6AX0opiY5Fm3q5ipXaHCrAq3m3hsX1vG/wL
	 b4PaCyabO1pR6KBmuA+PJLZyCXpUqLEjlc4+OwhJrVqPYX9eUZRxfNyK/KpTcbj1ta
	 2NXj1M9O1by/O+uttEaq8u1n2Xe+k1PvknaPkkmwfywZsLNvW4HINV1o1uIZXZXDa8
	 +tnbqaX+7V59zmqzTqf9/Jr7gI2QfBNHac2uP8rPvrXT/EbGDc7uPhq7amLG2t86bN
	 S0idLSip8llJcf4oTFmnJc5AAe6sQfDAUWPQgCEQ19bd01jBHYCoeaqNkqhCiExD6d
	 CNFER+bHBDz5g==
Date: Fri, 04 Dec 2026 13:49:11 +0000
To: Paul Barker <paul@pbarker.dev>
From: Sean Nyekjaer <sean@geanix.com>
Cc: openembedded-core@lists.openembedded.org
Subject: Re: [PATCH 0/2] rm_work: remove work directories for do_populate_sdk
Message-ID: <A3BF5445-F0EC-482D-9A6E-78DC63D2FC58@geanix.com>
In-Reply-To: <DNBZKJXOGF60.CX6AUK6Y1PFK@pbarker.dev>
References: <20261127124657.769093-1-sean@geanix.com> <DNBZKJXOGF60.CX6AUK6Y1PFK@pbarker.dev>
Feedback-ID: 134068486:user:proton
X-Pm-Message-ID: 7183d39f7de98f277d03b3f98b18f3d75cbbf9ba
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 04 Dec 2026 13:49:23 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251987



> On 4 Dec 2026, at 14.35, Paul Barker <paul@pbarker.dev> wrote:
>=20
> On Fri Nov 27, 2026 at 12:46 PM GMT, Sean Nyekjaer wrote:
>> With rm_work enabled, "bitbake <image> -c populate_sdk" leaves the work
>> directories of all recipes the SDK depends on behind, as do_rm_work_all
>> only runs before do_build. Patch 1 fixes this, patch 2 documents the new
>> task.
>>=20
>> Before this series:
>> % du -csh sstate-cache tmp
>> 16G     sstate-cache
>> 129G    tmp
>> 144G    total
>>=20
>> After this series:
>> % du -csh sstate-cache tmp
>> 16G     sstate-cache
>> 31G     tmp
>> 47G     total
>>=20
>> [YOCTO #15824]
>>=20
>> Sean Nyekjaer (2):
>>  rm_work: also remove work directories for do_populate_sdk
>>  documentation.conf: add do_rm_work_populate_sdk doc
>>=20
>> meta/classes-global/staging.bbclass |  3 +++
>> meta/classes/rm_work.bbclass        | 14 ++++++++++++++
>> meta/conf/documentation.conf        |  1 +
>> meta/lib/oe/sstatesig.py            |  5 +++++
>> 4 files changed, 23 insertions(+)
>=20
> Hi Sean,
>=20
> We discussed these patches during the patch review call yesterday. We
> don't want to add more special cases for do_populate_sdk, and even if we
> do so there would be other tasks which need this handling - including
> some defined outside OE-Core which we can't fix in this way.
>=20
> Instead we plan to re-implement the way rm_work is triggered to fix this
> and other edge cases. This has been planned for a while, we wanted to
> get the layer changes completed and merged first. We'd prefer to leave
> things as-is for now until those changes are made.
>=20
> Hope that makes sense.

Hi Paul,

That makes perfect sense.
We just wanted to get rid of all our workarounds for rm_work.

Maybe we should also discuss whether rm_work should be enabled
by default and made opt-out instead. Any reason not to have it?

This morning I sent another patch to fix rm_work when building both
an image and populating an SDK in the same run:
https://lore.kernel.org/openembedded-core/20261204083254.1215409-1-sean@gea=
nix.com/T/#u
I guess that will also fall under the re-implementation.

/Sean



