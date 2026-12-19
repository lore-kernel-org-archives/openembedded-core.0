Received: from mout-p-103.mailbox.org (mout-p-103.mailbox.org [80.241.56.161])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.14556.1797684688323168957
 for <openembedded-core@lists.openembedded.org>;
 Sat, 19 Dec 2026 04:51:28 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@mailbox.org header.s=mail20150812 header.b=SgQKUdNT;
 spf=pass (domain: mailbox.org, ip: 80.241.56.161, mailfrom: marek.vasut@mailbox.org)
Received: from smtp2.mailbox.org (smtp2.mailbox.org [IPv6:2001:67c:2050:b231:465::2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-103.mailbox.org (Postfix) with ESMTPS id 4js4CK1xMHzKmcP;
	Sat, 19 Dec 2026 13:51:25 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1797684685;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=R/v9oVvCHIN9NsdK9Ba4cb+c2dAdY+1yC2uNPLahRww=;
	b=SgQKUdNTOIGtCbDZ2ZiaS3SF1Bh7lGepT9nXGO+UicIe53MfYXlP4BYM3o8w+m7jQ2Qf8v
	S0fyr9uhhbGrKpFVjmCm5qT8+lJzC6ddbYFZ3TEdA6sCtFJLgxjFElkexjOPJowNV4/s5w
	gVnxv1HxGXe0toegffvOkKhEjPmShhtEpO+GRCOjtVwaeGyqrmxIJT4jm/5tqwqplu3bOf
	UaUaej8pt2TF2hZmsdW2koXr3ADWBUDXK+hylCep6Duum0KnKjeY6f+5h72GhEoiL7tyzX
	lgHTO88hVBW5oEeOfxAA+8AzWVumbL5uDwUry8I0bG8WHjAr1yJ9MmtJx8RgQw==
Message-ID: <b2d3df82-95c8-47b4-839f-c3f1f01b2cc0@mailbox.org>
Date: Sat, 19 Dec 2026 13:51:24 +0100
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [wrynose][PATCH] Revert "image-buildinfo.bbclass: add missing
 vardeps to buildinfo_target function"
To: Richard Purdie <richard.purdie@linuxfoundation.org>,
 openembedded-core@lists.openembedded.org
Cc: yoann.congal@smile.fr, adrian.freihofer@siemens.com,
 Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>,
 Rasmus Villemoes <ravi@prevas.dk>
References: <20261219104728.7727-1-marek.vasut@mailbox.org>
 <7dae1b8ff9115584d0bc1b89cf5a68455ab85f65.camel@linuxfoundation.org>
Content-Language: en-US
From: Marek Vasut <marek.vasut@mailbox.org>
In-Reply-To: <7dae1b8ff9115584d0bc1b89cf5a68455ab85f65.camel@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-MBO-RS-ID: 03e4eca7b70cdcc25fe
X-MBO-RS-META: d1qny8kyqn9smb797dwz9kx5f8gpoo5b
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sat, 19 Dec 2026 12:51:36 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253376

On 12/19/26 12:18 PM, Richard Purdie wrote:
> On Sat, 2026-12-19 at 11:46 +0100, Marek Vasut wrote:
>> This reverts commit 9988059d601fe88b2b3c824882dc786447d7bb7a.
>>
>> This breaks qemuarm nodistro OE wrynose build of core-image-base
>> with the following addition to local.conf
>> "
>> INHERIT += " image-buildinfo "
>> IMAGE_BUILDINFO_VARS:append = " NATIVELSBSTRING "
>> "
>>
>> The report is as follows:
>> "
>> $ bitbake core-image-base
>> ...
>> ERROR: When reparsing /oe-core/meta/recipes-core/images/core-image-
>> base.bb:do_rootfs, the basehash value changed from
>> d1613bc940983112b7f778e733b3105b83fcfda0cc55c8df1a4f48f75e1c1ecf to
>> d95f1ea53f68f04d710c3ec9ee9a4f320e27a00b2c5bbe5da5364c8cd1cd3634. The
>> metadata is not deterministic and this needs to be fixed.
>> ERROR: The following commands may help:
>> ERROR: $ bitbake core-image-base -cdo_rootfs -Snone
>> ERROR: Then:
>> ERROR: $ bitbake core-image-base -cdo_rootfs -Sprintdiff
>> "
> 
> I suspect this highlights an underlying issue since NATIVELSBSTRING
> gets set late and it is probably switching between "universal" from
> uninative and the underlying distro.

The /etc/buildinfo used to contain the host distro in my case 
(debian-13) before this breakage.

> There are already other open bugzilla issues around NATIVELSBSTRING if
> I remember correctly so I'm not sure the revert is correct.
What would be the better option here , which retains NATIVELSBSTRING (or 
the host distro really) in /etc/buildinfo ?
