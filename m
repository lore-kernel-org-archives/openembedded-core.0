Received: from mout-p-101.mailbox.org (mout-p-101.mailbox.org [80.241.56.151])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.1333.1798063985522873591
 for <openembedded-core@lists.openembedded.org>;
 Wed, 23 Dec 2026 14:13:05 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@mailbox.org header.s=mail20150812 header.b=kdiEaPwV;
 spf=pass (domain: mailbox.org, ip: 80.241.56.151, mailfrom: marek.vasut@mailbox.org)
Received: from smtp102.mailbox.org (smtp102.mailbox.org [IPv6:2001:67c:2050:b231:465::102])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-101.mailbox.org (Postfix) with ESMTPS id 4jvmTV2sPtz8vq3;
	Wed, 23 Dec 2026 23:13:02 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1798063982;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=cZlH9o9t9bonyAFB+s4HWBF1xwrDQwj1ekAfHOLw6fQ=;
	b=kdiEaPwV6jhy3YDEKrv+Vb6yzuOZuIa9ULt0fMkes2gMMa0kDffGclB13CnYAmVfX10U+r
	rprS37tuDziTpZ9MtfXfgqX8UjShXrhO0mzzunB/gIara7qARQmv+Ne3+4D4jzcXdA/WHD
	hBOLCZPykdzHqoRRVuVncwuUCImlT1gTvAIoJ0lWV58ZDfTs7IwPpdRRD7Ih9bcBZKimo3
	oAgUlF51wgL89PJI+XmArHGW2PmAxeqjlIKxlhQ3qcpUGWHjj/tbFG2nLESWUgnUKFqVnx
	VWP2YzFvlsHIQWDXtLRqqoGiBEHHs3VG3NwuYLrMZc3am911UZn6GHruyxBKVQ==
Message-ID: <dbd2169c-b89b-46e6-a26f-77bc2ae4c67c@mailbox.org>
Date: Wed, 23 Dec 2026 23:13:01 +0100
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [OE-core] [PATCH] lib/oe/patch: Restore Upstream-Status regex
 into qa.py
To: Alexander Kanavin <alex.kanavin@gmail.com>,
 Daniel Turull <daniel.turull@ericsson.com>
Cc: "openembedded-core@lists.openembedded.org"
 <openembedded-core@lists.openembedded.org>,
 "richard.purdie@linuxfoundation.org" <richard.purdie@linuxfoundation.org>,
 "mathieu.dubois-briand@bootlin.com" <mathieu.dubois-briand@bootlin.com>
References: <20261218224423.554153-1-marek.vasut@mailbox.org>
 <CANNYZj-=tEvdafzOZFm7HnEvNco5Sp-3EzXruXX=EB3YtOdknQ@mail.gmail.com>
 <463ba487-9060-4040-9706-798d05d26fe8@mailbox.org>
 <b9e8bf2072ea60c89bfb29e25a80abbba4b7f28c.camel@ericsson.com>
 <CANNYZj8Zg6m0cAEsYuOsfM4uONiM9iHV=N_4n_nkCOir4aWtwg@mail.gmail.com>
 <422b136a717d8e3635f4517987e892804b918c88.camel@ericsson.com>
 <CANNYZj-pRUdtUddzt7Fjbu9ssUF15YCgEMuzLtjHV0+VAnHo5Q@mail.gmail.com>
Content-Language: en-US
From: Marek Vasut <marek.vasut@mailbox.org>
In-Reply-To: <CANNYZj-pRUdtUddzt7Fjbu9ssUF15YCgEMuzLtjHV0+VAnHo5Q@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-MBO-RS-ID: 8189922a26f1b9ef9ac
X-MBO-RS-META: cr986sagsuds19d1e41q5hi59ae6ph8b
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 23 Dec 2026 22:13:15 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253636

On 12/23/26 1:23 PM, Alexander Kanavin wrote:
> On Wed, 23 Dec 2026 at 13:18, Daniel Turull <daniel.turull@ericsson.com>
> wrote:
> 
>> I actually tried that approach and it still imports bb even if you import
>> only a
>> variable.
>>
>> openembedded-core/meta/lib$ python3 -c "import UPSTREAM_STATUS_RE from
>> oe.patch"
>>    File "<string>", line 1
>>      import UPSTREAM_STATUS_RE from oe.patch
>>      ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
>> SyntaxError: Did you mean to use 'from ... import ...' instead?
>>
>>
>>
>> openembedded-core/meta/lib$ python3 -c "from oe.patch import
>> UPSTREAM_STATUS_RE"
>> Traceback (most recent call last):
>>    File "<string>", line 1, in <module>
>>    File
>> "/home/daniel/dev/yocto-master/openembedded-core/meta/lib/oe/patch.py",
>> line 12, in <module>
>>      import oe.path
>>    File
>> "/home/daniel/dev/yocto-master/openembedded-core/meta/lib/oe/path.py",
>> line 14, in <module>
>>      import bb.parse
>> ModuleNotFoundError: No module named 'bb'
>>
> 
> Right, then it should be moved where it doesn't cause issues and imported
> specifically, but don't create new micro-modules please.
I tried to move the get_upstream_status() into qa.py , this is done in V2.

Daniel, can you please confirm that the selftest is not broken?

Thank you for your help !
