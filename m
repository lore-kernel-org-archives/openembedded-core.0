Received: from mail-qk1-f170.google.com (mail-qk1-f170.google.com [209.85.222.170])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.78309.1797263628208891135
 for <openembedded-core@lists.openembedded.org>;
 Mon, 14 Dec 2026 07:53:48 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=u0a8ZPz4;
 spf=pass (domain: gmail.com, ip: 209.85.222.170, mailfrom: bruce.ashfield@gmail.com)
Received: by mail-qk1-f170.google.com with SMTP id af79cd13be357-94c9138f7edso125805385a.1
        for <openembedded-core@lists.openembedded.org>; Mon, 14 Dec 2026 07:53:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797263627; x=1797868427; darn=lists.openembedded.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:subject:cc:to:from:date:message-id:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=n8ZIBVsCsYdoifCCVfNCTwwyDma0U82c/gvS4+yxS1I=;
        b=u0a8ZPz4zJK74q8AxHkBpXMMAqvNXtesSu6I0vGv6OGKETUfGv8R5WrIpzKno8aEYV
         Dnqkyy5IHPSKzN8ThK4tMyI1lAD1JWw5yHOaxJYJVrYs/0Idk21q2F0Xja4hzX68YEZw
         potZ+gvuaFO5sCOUYQwq2KgnPxeoG+/P0WWAxdHW35O2/cizvCKK2bUxSSw/L6cWxyxn
         0s3fSTirL0JhRyISWmv1924Y3v9eluWxuvJyNlrkFfzwHIGYr2juP4X9xcGdnkH498mq
         eNAuJNCnjMLcKBaf/Q0B+rQn1dhGmJoKIQKp8D75wBk7vsgKlMBZceGN9riLWf2I7FY3
         W8Iw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797263627; x=1797868427;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:subject:cc:to:from:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=n8ZIBVsCsYdoifCCVfNCTwwyDma0U82c/gvS4+yxS1I=;
        b=togxu3DNWXwMPdrznTknlaKI6es3SL3aoyOklQVs9/2YCoF/LH5P08nRTnGoZhknim
         F/cmIbjFYDxmDFpbVoysKx6ng0sWm8zgIdqKxBJz6mPOX/aFtBjqtEtQLPPCYmkKY4Lh
         Cz1HuTNFhGI6wUxv1cDic2zlEO4FYHm/3GT8A3VyOfsGmMs/putJHpQ0HIkd8h2kFup1
         thMXxUCwYd7kk2qKDiWIXBWqHFMJ3rLv0exE4R0J4JPJO3lnhWAWo8XWqBL24hIkwAxO
         AMPKPZ8ifyRyC0zcOmWmy3p8BM531NPBJXIMKWivoKNzJTFS3fd1DulvukbejyV6Nodn
         0vFA==
X-Gm-Message-State: APuU4Z9wAyEyxpVnlQaHJGcCD0/upR46Kr/9DsCsNC4Kc742I7JHL3SF
	0KdiBhfRkziriIbDQd98CziLw8tc6whQqCGVxpcFLYvwl+Lan9BIU8tE
X-Gm-Gg: AZFdTZfRsMNX8cj60bDkfh1cbe4TkpjlOeIFflzxKCAVkK06phSctVhJF6lhbcbIETY
	Q0KKghLxBkODT5YPruPPVWfnYppBMs7ff6RiTwVboQIOZgre5b3ZYmGOGP8+Dn3dx81TeosRMKG
	vVCxmarWZyc9LbyDfzRweuSm+kCGJDlhwxOmfSEhGyQXZ1cIojw9fd8IH6fGIUD3/yILurQczgg
	S9KNzIP4guh5zwaSKFDTf/PIrnSo69ejlq58yBP2ylmNpQBp1bTZQHRShEe8NNhVsiks03VJPRi
	gEc1Y5s7b2b9YHl/wA65C8l3a1Rhi6VZDVMLdBYwEGXrvl7NV4vzNBpCHygx8yeSjZ1ymYLnmqp
	Rxf+xXpiDC549fWBw8R0aqi2SVvrEvVLLS4h0PcIGRz6z38DQzf/NWAF2VQx9YYLXQtVOS6NNg3
	oxgyaidWsU4tz66eOJl8ad5X0q2qk6XAAi/9jU7PA6ipyn+jSAEDH0GexekfBzKlt+wOScF01og
	13VscGxSlGazNiMpNEIZIthcZYiHEA++tLj6hOr4othExRwEFgWR4Ag2lhNoCq8jYQNufbbqzzU
	naxi0xKgTQi506GZwgZWqfX7FhixSmnOe7hfTRi2s9UeFWcrdTgxlL03K9L56byKW8GOGJ2pZgj
	1ksF0W0jfl5udkft7xqpuNYL/UFT0O18gpJrLmXcOb08iF6MNaQJ+wcZyJbNx1KEN5JFuKKs=
X-Received: by 2002:a05:620a:29d3:b0:949:5fee:afc6 with SMTP id af79cd13be357-94b00398102mr1286217085a.63.1797263626975;
        Mon, 14 Dec 2026 07:53:46 -0800 (PST)
Return-Path: <bruce.ashfield@gmail.com>
Received: from [127.0.1.1] (pool-174-112-34-35.cpe.net.cable.rogers.com. [174.112.34.35])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94c229b3a4fsm426384585a.5.2026.12.14.07.53.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:53:46 -0800 (PST)
Message-ID: <6b20110a.f0b011bb.1ebcc4.960e@mx.google.com>
Date: Mon, 14 Dec 2026 07:53:46 -0800 (PST)
From: Bruce Ashfield <bruce.ashfield@gmail.com>
To: alexander.sverdlin@siemens.com
Cc: openembedded-core@lists.openembedded.org
Subject: Re: [PATCH] make-mod-scripts: also run modules_prepare
In-Reply-To: <20261214150334.4057153-1-alexander.sverdlin@siemens.com>
References: <20261214150334.4057153-1-alexander.sverdlin@siemens.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
MIME-Version: 1.0
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Mon, 14 Dec 2026 15:53:56 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252848

Thanks for digging into this.

I was a bit confused by the commit message at first, since we build
lttng-modules (and other out of tree modules) on every nightly and
they are passing.

The reason is that 1b9279a567d0 is only in linux-next (it is queued in
kbuild for the v7.5 merge window). On every released kernel, including
the v7.4-rc that linux-yocto-dev tracks, prepare0 still builds
scripts/mod, so 'make prepare' still produces modpost.

So the issue is real, but it is coming rather than here, and the
commit message should say that instead of "all out-of-tree kernel
modules fail".

We also need to avoid check for specific config options, they are
avoided whenever possible. In this case I don't think it buys us
anything:

 - make-mod-scripts is only pulled in via module-base.bbclass, i.e.
   by external module recipes, and those can't build against a
   kernel without CONFIG_MODULES anyway.

 - On v6.1+ (which covers all the kernels on master), modules_prepare
   is in PHONY outside of the CONFIG_MODULES block, so with modules
   disabled it is a no-op ("Nothing to be done"), not an error.

So just adding modules_prepare to the existing list of targets
should be enough.

At the risk of repeating what you know already, let me summarize why
we haven't been using modules_prepare for the archive, since it has
been the documented target for years.

Until now, modules_prepare and 'scripts prepare' did the same work:
modules_prepare depends on prepare, prepare pulls in scripts via
archprepare and prepare0 built modpost.

The only difference (since v5.10) was scripts/module.lds, and when
that showed up we copied it out of the kernel build into
kernel-build-artifacts and kernel-devsrc rather than changing the
target. 'make scripts prepare' was what kernel-devsrc documented and
what the oeqa kernelmodule and stap tests (and plenty of users'
instructions) run on target, so copying one file was the lower-risk
change.

It has always been "something we'll switch to"...  and with this
kbuild change, copying stops being enough, since modpost has to be
built .. now is the time.

That also means make-mod-scripts isn't the only thing that breaks:
'make scripts prepare' on target, against kernel-devsrc, will stop
building modpost too, and the runtime module tests will fail on v7.5.
I'm handling that side now, ahead of it being required: kernel-devsrc
already ships everything modules_prepare needs, so it is a
documentation change there, plus switching the kernelmodule and stap
tests to 'make modules_prepare'. I'll send those shortly.

My ask: if you could send a v2 with the commit message reworded
(linux-next / v7.5) and the grep dropped, then I have no objections
and I'll follow up with my patches since they are safe
individually.

Bruce
