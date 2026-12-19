Received: from mout-p-202.mailbox.org (mout-p-202.mailbox.org [80.241.56.172])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.14400.1797684572416551149
 for <openembedded-core@lists.openembedded.org>;
 Sat, 19 Dec 2026 04:49:33 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@mailbox.org header.s=mail20150812 header.b=BqCnapjC;
 spf=pass (domain: mailbox.org, ip: 80.241.56.172, mailfrom: marek.vasut@mailbox.org)
Received: from smtp2.mailbox.org (smtp2.mailbox.org [IPv6:2001:67c:2050:b231:465::2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-202.mailbox.org (Postfix) with ESMTPS id 4js4952hn9zMlqy;
	Sat, 19 Dec 2026 13:49:29 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1797684569;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=zf0isuOgqmb8GIeHZG70Q03pZvTYh7FvEMFqoM1ToRU=;
	b=BqCnapjCyGzPIudiLZCuPfNoe65ZMzjSPEMrzRLbYo0x16Z+GyGjuyViPGz9ts2nvnmP1A
	oOdGS94WbN/m5sTYOiGYkmvt66oE+TRx2b+hhFcYBQ38eVb/tT0ygaEH+0MtSpcOgT6WTa
	HBHkmZqInhlu8UNEpeNGXf8KbAaOY9Ddb1MVW2j0pIbqvYRsERjj026N283J2kz1JEBBsx
	Rxzqh7RE+S57ZCpLdRQtjEoKaKswrm8tzOfgCOzzn4ebeweybfSC5Ye28ypq5emfcXUpGk
	A3ORGii11y+oELoSy6aUmmqHZSBr6wpBkOXgCMB9sLokF2k+9f/sbFqkDKG1NA==
Message-ID: <463ba487-9060-4040-9706-798d05d26fe8@mailbox.org>
Date: Sat, 19 Dec 2026 13:49:28 +0100
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [OE-core] [PATCH] lib/oe/patch: Restore Upstream-Status regex
 into qa.py
To: Alexander Kanavin <alex.kanavin@gmail.com>
Cc: openembedded-core@lists.openembedded.org,
 Daniel Turull <daniel.turull@ericsson.com>,
 Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>,
 Richard Purdie <richard.purdie@linuxfoundation.org>
References: <20261218224423.554153-1-marek.vasut@mailbox.org>
 <CANNYZj-=tEvdafzOZFm7HnEvNco5Sp-3EzXruXX=EB3YtOdknQ@mail.gmail.com>
Content-Language: en-US
From: Marek Vasut <marek.vasut@mailbox.org>
In-Reply-To: <CANNYZj-=tEvdafzOZFm7HnEvNco5Sp-3EzXruXX=EB3YtOdknQ@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-MBO-RS-ID: e845977271699805212
X-MBO-RS-META: kq86qzp1m4z9ud4gt1nqdwqig9y6yd91
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sat, 19 Dec 2026 12:49:36 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253375

On 12/19/26 12:46 PM, Alexander Kanavin wrote:
> On Fri, 18 Dec 2026 at 23:44, Marek Vasut via openembedded-core
> <marek.vasut=mailbox.org@lists.openembedded.org> wrote:
> 
>>   def check_upstream_status(fullpath):
>>       import re
>> -    import oe.patch
>>       kinda_status_re = re.compile(r"^.*upstream.*status.*$", re.IGNORECASE
>> | re.MULTILINE)
>> -    strict_status_re = oe.patch.UPSTREAM_STATUS_RE
>> +    strict_status_re = re.compile(r"^Upstream-Status:
>> (Pending|Submitted|Denied|Inappropriate|Backport|Inactive-Upstream)(
>> .+)?$", re.MULTILINE)
>>
> 
> This duplicates the regex expression in two different places. Can it be
> rather moved somewhere so it remains as a single, common definition?
I can introduce a separate something.py , or have patch.py import qa.py 
(is that an option?) ?
