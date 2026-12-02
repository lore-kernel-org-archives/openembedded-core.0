Received: from www50.your-server.de (www50.your-server.de [213.133.104.50])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.31569.1796199804243454341
 for <openembedded-core@lists.openembedded.org>;
 Wed, 02 Dec 2026 00:23:24 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@triplebit-solutions.de header.s=default2507 header.b=g87+g6qY;
 spf=pass (domain: triplebit-solutions.de, ip: 213.133.104.50, mailfrom: kmeinecke@triplebit-solutions.de)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=triplebit-solutions.de; s=default2507; h=Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:To:Subject:MIME-Version:Date:
	Message-ID:Sender:Reply-To:Cc:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID;
	bh=ilVJ2BieMzOBEJQ3SrnEjaeXbzVRQDIKIwBzSsYxCcc=; b=g87+g6qYEBhG6CdNPm4AQXSSdO
	zDjksZAISvhK0zm5HN1LMe/8w78Fl9RYlhh8Dv9M8HjFwd92MCPtBE1o3wGphCs0qhQvBS+G4EV2h
	cvPZiqbYQphm7XmTdJiNOjmAnhy9cx3IJylv3PbeUF8lQKIGU/K5ghvfBxn0p9VQppDjnR2u2q6T6
	HxhYa65g8gGNgsFBDREVkq2Yn2W6ZmBKuMJuvtC3R3QHi72DfaZbnu5IXykiQ9Bm8Kr/9lQPU36gj
	TmETasbG6MSdPo0UqqTEPuzIqVbMOVr0s8rg0YvbKeXkRTFakskxe/RbvaRXQn295roVubmM9epRC
	bCmBtPrQ==;
Received: from sslproxy02.your-server.de ([78.47.166.47])
	by www50.your-server.de with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.96.2)
	(envelope-from <kmeinecke@triplebit-solutions.de>)
	id 1xYfcY-000Jrp-1S;
	Wed, 02 Dec 2026 09:23:22 +0100
Received: from localhost ([127.0.0.1])
	by sslproxy02.your-server.de with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <kmeinecke@triplebit-solutions.de>)
	id 1xYfcY-000Oam-0i;
	Wed, 02 Dec 2026 09:23:22 +0100
Message-ID: <5fdc46ef-3758-4fda-bcee-57b2ff3d9ada@triplebit-solutions.de>
Date: Wed, 2 Dec 2026 09:23:21 +0100
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [OE-core][scarthgap][PATCH] insane: fix unimplemented-ptest error handling
To: Yoann Congal <yoann.congal@smile.fr>,
 openembedded-core@lists.openembedded.org
References: <20261127095135.420733-1-kmeinecke@triplebit-solutions.de>
 <DN9K60UO13BZ.WNP24SX7K26S@smile.fr>
From: Karsten Meinecke <kmeinecke@triplebit-solutions.de>
In-Reply-To: <DN9K60UO13BZ.WNP24SX7K26S@smile.fr>
X-Virus-Scanned: Clear (ClamAV 1.4.6/28199/Wed Dec  2 07:27:10 2026)
Content-Language: en-US
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 02 Dec 2026 11:28:31 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251816

Hi,
yes sure. I was out of office yesterday already sorry for the delay.

Regards,

On 12/1/26 18:05, Yoann Congal wrote:
> On Fri Nov 27, 2026 at 10:51 AM CET, Karsten Meinecke wrote:
>> From: Maxin John <maxin.john@gehealthcare.com>
>>
>> Avoid TypeError when the unimplemented-ptest check encounters
>> a FileNotFoundError.
>>
>> Signed-off-by: Maxin John <maxin.john@gehealthcare.com>
>> Signed-off-by: Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
>> Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
>> (cherry picked from commit b62d5e681741394ad90501a83a1c66b0e3ab7ce3)
>> Signed-off-by: Karsten Meinecke <kmeinecke@triplebit-solutions.de>
>> ---
>>   meta/classes-global/insane.bbclass | 2 +-
>>   1 file changed, 1 insertion(+), 1 deletion(-)
>>
>> diff --git a/meta/classes-global/insane.bbclass b/meta/classes-global/insane.bbclass
>> index 9004a9dce2..7631d3c730 100644
>> --- a/meta/classes-global/insane.bbclass
>> +++ b/meta/classes-global/insane.bbclass
>> @@ -1357,7 +1357,7 @@ python do_qa_patch() {
>>           except FileNotFoundError:
>>               # pathlib.Path.glob() might throw this when file/directory
>>               # disappear while scanning.
>> -            bb.note("unimplemented-ptest: FileNotFoundError exception while scanning (disappearing file while scanning?). Check was ignored." % d.getVar('PN'))
>> +            bb.note("Recipe %s QA: unimplemented-ptest: FileNotFoundError exception while scanning (disappearing file while scanning?). Check was ignored." % d.getVar('PN'))
>>               pass
>>           return False
>>   
> Hello,
>
> Can you send the same for wrynose?
>
> Thanks!

-- 
Karsten Meinecke
--

TripleBit Solutions GmbH

https://triplebit-solutions.de/impressum/

