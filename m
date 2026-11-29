Received: from mout-p-202.mailbox.org (mout-p-202.mailbox.org [80.241.56.172])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.5906.1795911631872613588
 for <openembedded-core@lists.openembedded.org>;
 Sat, 28 Nov 2026 16:20:32 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@mailbox.org header.s=mail20150812 header.b=Dvw88+M6;
 spf=pass (domain: mailbox.org, ip: 80.241.56.172, mailfrom: marek.vasut@mailbox.org)
Received: from smtp2.mailbox.org (smtp2.mailbox.org [IPv6:2001:67c:2050:b231:465::2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-202.mailbox.org (Postfix) with ESMTPS id 4jcSV36Y9ZzMlvp;
	Sun, 29 Nov 2026 01:20:27 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1795911627;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=PCBXERTm+uUSIyJI3Bzrliz3RBpIQV1WNsC5CJisJlA=;
	b=Dvw88+M6bgl411BXpgsPefDmLdzbTAKyZiYtdO3y6qsxAyWtlYu/TtKKPEqQtwKukb1svx
	Stgv9s2sqZAtdIpBiVyoMCOjTv0eZqs7b0X3KZkqpbbvrqLOfd5viPFPOxNuiaya5Hjq8U
	0BLRziOgcTcFMrDQ2G5uG5y79hPZSI0Uf7EHwVq3x1J88lLH75S9FIgjH9FFn/N/yXkeQA
	m4f8IM7pjFon/LqYe217x404tTmaXaQCUZAz2l99v0n94KLwZrYP8EyfqLOgkvqciDEvBg
	bdzQfCe+Qd/AYlMjO2zqsHmR50SO13wdwxpfRdNeXC/ijDh2obr2DPZf0Ykk2g==
Message-ID: <63a45c32-411b-495b-8a01-54f8dfa18ffd@mailbox.org>
Date: Sun, 29 Nov 2026 01:09:04 +0100
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [OE-core] [PATCH] u-boot: Add U-Boot ELF SREC install and deploy
To: Ross Burton <Ross.Burton@arm.com>
Cc: "openembedded-core@lists.openembedded.org"
 <openembedded-core@lists.openembedded.org>,
 Fabio Estevam <festevam@gmail.com>
References: <20261116011833.2775540-1-marek.vasut@mailbox.org>
 <0281650D-6E7B-4184-94A4-BBC754225C68@arm.com>
Content-Language: en-US
From: Marek Vasut <marek.vasut@mailbox.org>
In-Reply-To: <0281650D-6E7B-4184-94A4-BBC754225C68@arm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-MBO-RS-META: bs48r5xffigwd1385k3ungzrwe78zj5r
X-MBO-RS-ID: 3b70aafae7f55a30295
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sun, 29 Nov 2026 00:20:37 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251512

On 11/23/26 2:19 PM, Ross Burton wrote:
> On 16 Nov 2026, at 01:17, Marek Vasut via openembedded-core <marek.vasut=mailbox.org@lists.openembedded.org> wrote:
>>
>> Add support for U-Boot recipes to install and deploy the generated ELF
>> converted into SREC files for each config. The U-Boot ELF converted to
>> SREC are useful for SCIF loader booting.
>>
>> This additional feature is disabled by default, machines/etc that want
>> to use it need to set UBOOT_ELF_SREC to the corresponding ELF SREC file
>> (generally u-boot-elf.srec).
> 
> As this is disabled by default, can you add a test case to oe-selftest to verify that the right files are generated?

Done, posted as patches [1] and [2].

[1] https://lists.openembedded.org/g/openembedded-core/message/251510
[2] https://lists.openembedded.org/g/openembedded-core/message/251511

-- 
Best regards,
Marek Vasut
