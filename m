Received: from gate.crashing.org (gate.crashing.org [63.228.1.57])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.21731.1795993157356140151
 for <openembedded-core@lists.openembedded.org>;
 Sun, 29 Nov 2026 14:59:17 -0800
Authentication-Results: mx.groups.io;
 dkim=none (message not signed); spf=pass (domain: kernel.crashing.org, ip: 63.228.1.57, mailfrom: mark.hatle@kernel.crashing.org)
Received: from kernel.crashing.org (70-99-78-136.nuveramail.net [70.99.78.136] (may be forged))
	by gate.crashing.org (8.18.1/8.18.1/Debian-2) with ESMTP id 6ATMx0mR1873762;
	Sun, 29 Nov 2026 16:59:00 -0600
Received: from [192.168.2.97] ([192.168.2.97])
	by kernel.crashing.org (8.14.7/8.14.7) with ESMTP id 6ATMwxMV002300;
	Sun, 29 Nov 2026 16:58:59 -0600
Message-ID: <5f780189-2b01-4519-8aab-4050f67a1a4f@kernel.crashing.org>
Date: Sun, 29 Nov 2026 16:58:59 -0600
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [OE-core] [PATCH v3] pseudo: Update to 1.99.2 version
To: mathieu.dubois-briand@bootlin.com, mark.hatle@amd.com,
        =?UTF-8?Q?David_Nystr=C3=B6m?= <david.nystrom@est.tech>
Cc: openembedded-core@lists.openembedded.org
References: <20261126021504.2712290-1-mark.hatle@amd.com>
 <DN5SYWCJICB9.I7N9C1C4DHZI@bootlin.com>
 <8e691720-8af7-37ce-efb7-bfd1fbbbdba2@est.tech>
 <b88fee85-9692-4641-ba5a-db63b5bf5fa0@amd.com>
 <18EC379618CDAB37.2026940@lists.openembedded.org>
 <DN742O06SVED.HYJBF91PHJG6@bootlin.com>
Content-Language: en-US
From: Mark Hatle <mark.hatle@kernel.crashing.org>
In-Reply-To: <DN742O06SVED.HYJBF91PHJG6@bootlin.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sun, 29 Nov 2026 22:59:20 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251560



On 11/28/26 2:03 PM, Mathieu Dubois-Briand via openembedded-core wrote:
> On Sat Nov 28, 2026 at 2:11 PM CET, Mathieu Dubois-Briand via openembedded-core wrote:
>> On Fri Nov 27, 2026 at 4:28 PM CET, Mark Hatle via openembedded-core wrote:
>>> Ya, I had no idea about strtol.  I've updated master-next with this version, but I don't have a way to run it across the build system.
>>>
>>> @Mathieu Dubois-Briand is this something you can run as a test?
>>>
>>> The branch is 'master-next', commit is '3a6fc1521198fd2cbbb63e607e379a653872ca6b'
>>
>> Thanks, I just launched a build with the master-next branch.
> 
> Yes, it does look better!
> 
> https://autobuilder.yoctoproject.org/valkyrie/#/builders/29/builds/5214

I see the reported issue poky qa for meta-arm / sbsa-ref.  However I don't 
(directly) see anything that says it is pseudo.  There is the reference to ssh 
failing, with a timeout, and connection reset.  However, I don't think we're 
doing in pseudo that should be related to this.

If it's believed this is pseudo, we will need to back out changes or try to come 
up with an external reproducer.

> https://git.yoctoproject.org/poky-ci-archive/commit/?h=oecore/autobuilder.yoctoproject.org/valkyrie/a-full-5214&id=be162acb12c5043373ba80e04983664627c3bf1b

I verified, your change looks like what I expected.

--Mark

> 
> Thanks,
> Mathieu
> 
> 
> 
> -=-=-=-=-=-=-=-=-=-=-=-
> Links: You receive all messages sent to this group.
> View/Reply Online (#251509): https://lists.openembedded.org/g/openembedded-core/message/251509
> Mute This Topic: https://lists.openembedded.org/mt/122456464/3616948
> Group Owner: openembedded-core+owner@lists.openembedded.org
> Unsubscribe: https://lists.openembedded.org/g/openembedded-core/unsub [mark.hatle@kernel.crashing.org]
> -=-=-=-=-=-=-=-=-=-=-=-
> 
