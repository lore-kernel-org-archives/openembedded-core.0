Received: from fhigh-b5-smtp.messagingengine.com (fhigh-b5-smtp.messagingengine.com [202.12.124.156])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.70970.1797237285952133732
 for <openembedded-core@lists.openembedded.org>;
 Mon, 14 Dec 2026 00:34:46 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@pbarker.dev header.s=fm2 header.b=N5KddplY;
 dkim=pass header.i=@messagingengine.com header.s=fm1 header.b=laU9t/6K;
 spf=pass (domain: pbarker.dev, ip: 202.12.124.156, mailfrom: paul@pbarker.dev)
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 2F8017A00A3
	for <openembedded-core@lists.openembedded.org>; Mon, 14 Dec 2026 03:34:45 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-01.internal (MEProxy); Mon, 14 Dec 2026 03:34:45 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pbarker.dev; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm2; t=1797237284;
	 x=1797323684; bh=9B/0s/J7rRqJlMIPsc74LNAq27DerLEbNTS7TyVTHzU=; b=
	N5KddplYEzoiMHnNqA/CZiQ4dvteisK0EpXfREZUflQClwcl2iGyW0r/TOFF/Bb+
	dy7IB6fy9+6UKHpHCjG/EBEcNqTv6+wBTPq/WdKzeyVVzREWqDS84McaXJthL4cC
	DNJUvikZMSsYxAyIi+6cw4y8etafGul/CDXFy319WD0ktnrtV7y8skREUN8gJ/ns
	nR6CN2NaQfAb/DH5ybnOtQeiObSHsqdz5NKanHtQBuMRQIQ7XYwPHmlF3XAGyItF
	7/NexCsB9atZE96BNMkLnIcBpTAoUJx9oig7wVO41UFHpbMIbH71M6csbYnd6RTq
	7deveWI9iqBDSUCGTaJWoQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797237284; x=
	1797323684; bh=9B/0s/J7rRqJlMIPsc74LNAq27DerLEbNTS7TyVTHzU=; b=l
	aU9t/6KqKWK0u9OlHdbvGPRhi6mIbrHbWi9mhFevu7rLStj4chJwVFyJp3bXnMn8
	b+q/SePbh0N4H5szJ60Bqe/kKOviPyWjh3Vwi4kQgig1AOn2t/RH5yFjYQ97RsIa
	FgbHnUSaZNzvmO7LKTuMK3HDnCkjRXk3TCibWJWbw0cIsMgtvGOzj+mavAn6dgrr
	JZF9qz7F57SXl6esc0WARAy7lRVxgpokjiDebwFAVq4ERpjcqKzKEUmtCUziuRJI
	HRChRXYBN+Dmd7dy9hy87On+fs2VbIT+fB0kmPSmieobOwNEjktP9rfK9tX2Q3Vi
	JVDaAW5hsxpGm0yHJodLA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pbarker.dev a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797237284; d=pbarker.dev;
	mf=PHBhdWxAcGJhcmtlci5kZXY+;
	rt=PG9wZW5lbWJlZGRlZC1jb3JlQGxpc3RzLm9wZW5lbWJlZGRlZC5vcmc+;
	s=fm2:rsa-sha256:bDHaBcC+3m169/fZRWDJfcM2HPw5lPE7g5xZJWvQDqQfnJR
	3rsNQQOTe0a3Ltd1czG8COvwY27Hofvt6MtOZ8ZJM75TeNrHhIormuo7z25/AzSR
	rgUrQABvQLtO6CJ0cfsswcCtbDMuaS1SkvUX1xZcDoMe3LDOUxJLf87kVHEe3rrw
	7JUPb9HI1Jx7xJZPS5EaFNWeVFCGCpNsMsH3mkjbIzjJ/Ppal4FpvUwzAslXw0Jp
	BOSAU2aVV28R8x490lQxAagIYKE61w4c6uYfcmkyCF49RbzoQvBZnnBu7/zSMdeR
	Kyky2OUbb4g3PhAiIgrEpDIkfEVLGp+c4r7t57g==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:pczS4m8WDNzBWur8eENadau5VrC8QE4weENgmUYttWs=:N8MBMrOGV+ElWhg+TiY5Uv4uWObHm59lN5JOFjK4cbU=;
X-ME-Sender: <xms:JKofa5mAsfVVFtTp4jklStYz9xk90gyRnxzR9PLL3CKP9FZZ7oJgig>
    <xme:JKofa4h4mkhDRr1WLeIWnWJZWAVy1t_r6ki3numg1_E8gggRRkjMtlyaWVH0TN22x
    VhPP85m_yP0iEnR5lIr1rUQv1kkEL9G3BF6IQjbOK9dqex4xDk5Zw>
X-ME-Received: <xmr:JKofa5fcMggYACm0D5JbFssyP0r7jgF4nSoVQF5l03Dqva13Ra-UzJZgsyevH4rBixRUaZWKSQ0_ivzuHwsa5G6CjCiR>
X-ME-Proxy-Cause: dmFkZTGgWl3Xzr1U12g+eXJLB92nBdapkXiFvAJGM7848yxUjNLyaxgZWC3wEwXYvd7pNU
    NF/nO7de4BZ2JQXaVSBZNNnxCOg0zUMuq07uu8G/WUCEX4CniintwKGy3KtkmFBjLOwGh4
    Hm9gRr+p/tQFy8k2tpbhMi/hDOzzqbP5AFl10ZH9hl1sJQ6RMe+kJqWnK2iKTm67Bw0PNV
    KlXj4L2URDoWSu60V3Z/QNxC4QYUamSx8B8vf105vicVuGg/m6JV7P9TZ8KpnxJu1X8Y4S
    s4NTV8AUHsai7rBK7Yl3Oau+N15Y5CUgWMyXd1i3O3xzky/TZdQDIp7OaratqFSOhkHCiK
    UJIStC9NjcSBrLAFmShhjVA259e+F/+18fs4tSh2tXb7bsoQpkCLUrZNynRK1tRYZXUm8I
    7/mDbMeB9YPmQC/iVCeFsGmF2NwrxwiPAS+8/NT+FMDXoj0AVwQdSBgQFsx6vc+7Q/ouLO
    +5+1DE1lSVm5+/5NcqU6Z6iRfotIk0fClxOHC+IX94WnXZyOld7v6r8CgiQNbOv4a1g3V2
    13Ct9fNCQzCKYCq4qXPB3TUCROvmBtf+6prpYjvNe0T/0Yga2O3wg8I49Muf1nBEQEwb5u
    A6nznT2BVpfogXTGaGdFgzjTS2JeQQ/yLbaDV9ux9590a1mNnllqxSsJRRwQ
X-ME-Proxy: <xmx:JKofawgG-WCk78wTcL1o4wQdvXLq3ZHY3nYtQw0ZW0Ih7FSRngJ6iw>
    <xmx:JKofa5yQSOsoe9JnnwUGrUjmblLsH52LCvFP7yRYA4exzyI5_eiWtg>
    <xmx:JKofa0PZ0YbH9_ru7hOlrMq_Q5A9wHuD27lFWpuM-4XV3q6Bi-fQJw>
    <xmx:JKofayUqWGLQAeZ61gDb4ToSczA1lyw3MB-L74zNcHTOps6Tp6nu6g>
    <xmx:JKofawJZgKjsn_GGnuUU2BO3Cl4C7L81jBFa3X98U88UBxz2wz6Q593_>
Feedback-ID: i51494658:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 14 Dec 2026 03:34:43 -0500 (EST)
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 14 Dec 2026 08:34:41 +0000
Message-Id: <DNKBG1210Y2C.1WV8ASNVGJG2M@pbarker.dev>
Cc: <openembedded-core@lists.openembedded.org>,
 <peter.kjellerstedt@axis.com>, <antoine.lubineau@tld-robotics.com>,
 <yocto@pengutronix.de>
Subject: Re: [OE-core] [PATCH v5 2/4] classes/cargo-update-recipe-crates:
 support v1 Cargo.lock format
From: "Paul Barker" <paul@pbarker.dev>
To: "Marco Felsch" <m.felsch@pengutronix.de>, "Alexander Kanavin"
 <alex.kanavin@gmail.com>
X-Mailer: aerc 0.22.0
References: <20261201-mfe-multi-cargo-lock-files-v5-0-6c4eae24ec27@pengutronix.de> <20261201-mfe-multi-cargo-lock-files-v5-2-6c4eae24ec27@pengutronix.de> <CANNYZj8v_+2kD44JgULOCWX9yHcyME+=qMRxFV=RZMO=ct_OfQ@mail.gmail.com> <mttnh5heo7umbsbryljyyojom6r5ckpeeudzgeozrzf26mjw6l@ytviq4wovxpg> <CANNYZj9=pAeEqnOf6PatezPo9qrJx0iiN8hjyUeWCL_hkNFNPQ@mail.gmail.com> <vzffoje5jelkdlhu7ybgybfsrocf4y7d3lbi25gth5mdovt4k3@epqxf3h7s623>
In-Reply-To: <vzffoje5jelkdlhu7ybgybfsrocf4y7d3lbi25gth5mdovt4k3@epqxf3h7s623>
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 14 Dec 2026 08:34:52 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252747

On Fri Dec 11, 2026 at 2:02 PM GMT, Marco Felsch wrote:
> On 26-12-11 14:42, Alexander Kanavin wrote:
>> On Fri, 11 Dec 2026 at 13:57, Marco Felsch <m.felsch@pengutronix.de> wro=
te:
>>=20
>> > The cfg-if crate still uses the old syntax. The crate depends on
>> > rustc-std-workspace-core 1.0.1. With other crates already pulled this
>> > dependency, it becomes 'seen'. Once 'seen', the checksum has to match.
>> > With the old syntax of cfg-if it doesn't match, because the class can'=
t
>> > determine the checksum.
>> >
>>=20
>> I'm afraid I still don't understand the problem. What recipe are you
>> running the update_crates task on, where cfg-if's lockfile in an obsolet=
e
>> format becomes a problem? Why is it  a problem for that task, if the tas=
k
>> operates on the lock file of that recipe, which is presumably in the
>> supported, recent format, and recursively lists everything needed?
>
> In our particular case, we rebuild the rust stdlib with size optimized
> options and generate a static linked binary. In this particular case the
> Cargo.lock files of the whole rust stdlib are checked.
>
> I think the below example will show the issue:
>
>  - crate-a
>    cargo.lock file version 2+
>    deps:
>      - rustc-std-workspace-core 1.0.1
>      - ...
>
> is parsed first. The rustc-std-workspace-core+version dep incl. the
> checksum is added to the crates.inc file and from now on it's enforced
> that all other crates with the same deps
> rustc-std-workspace-core+version need to match the checksum.
>
> Since we rebuild the rust stblib with, cfg-if gets checked too:
>
>  - cfg-if crate
>    cargo.lock file version 1
>    deps:
>      - rustc-std-workspace-core 1.0.1
>
> Since we can't parse the checksum for this crate version, the checksum
> check (explained above) isn't meet.
>
> I hope this helped explaining the issue.
>
> Regards,
>   Marco

Hi Marco,

Rust library crates typically don't ship with Cargo.lock files, this is
usually restricted to application crates, i.e. where a final executable
is built.

Where does the version 1 Cargo.lock file come from? If this is in a
public library then a link to this would be really helpful.

Best regards,

--=20
Paul Barker

