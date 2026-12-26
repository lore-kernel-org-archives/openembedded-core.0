Received: from out-149.mta0.migadu.com (out-149.mta0.migadu.com [91.218.175.149])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.41197.1798286342696013333
 for <openembedded-core@lists.openembedded.org>;
 Sat, 26 Dec 2026 03:59:03 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@sc.or.at header.s=key1 header.b=fpZpKiaH;
 spf=pass (domain: sc.or.at, ip: 91.218.175.149, mailfrom: cs@sc.or.at)
X-Envelope-To: openembedded-core@lists.openembedded.org
DKIM-Signature: a=rsa-sha256; bh=vfQEj4YhFhY8UnBeTdyhBB4OOBiLPBUh6dsv07ngVCc=;
 c=simple/simple; d=sc.or.at;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798286340; v=1; x=1798891140;
 b=fpZpKiaH6OHxHaiOwvUvNAFMjKdeNv0kf2iv/JM2UoN/Jde5PwO75x401XmkTgwdNEFGPPz2
 mMl//jTOR3gjXea05FgXmY0W3QtQuzK1uagiN1Vxpk2STCnm/aJK3kW5BOjL8Uh7bY9/I8Md1Af
 L4pnd3r9xvtHtUQOWQLTxuuZKrxAty+TxbAe58/Lcgqdc0k4E/tJRJTXLaWp6y8Q4UEXFL97LaP
 mv5XXz9znS1IdygBiKGzHN3pNQ2Ums7kMb6ouhMwbl1tx6X1dfbzsYal3ak4no8rURlEIJelOXS
 YIr+lhpOpkpvZ748bwgl6k6Ln4IMfVvCZ2udDKe3miqBw==
X-Envelope-To: openembedded-core@lists.openembedded.org
Received: by smtp.migadu.com with ESMTPS id eef6c33e4a13df65;
	Sat, 26 Dec 2026 11:59:00 +0000
X-Mizu-Trace-ID: eef6c33e4a13df65
X-Migadu-Flow: FLOW_OUT
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Sat, 26 Dec 2026 12:58:58 +0100
Message-Id: <DNUNAZ7MMOJ6.GFZRBBDFCJ2X@sc.or.at>
Subject: Re: [OE-core] [PATCH] uki.bbclass: support automatic device tree
 selection
From: "Christian Schaefer" <cs@sc.or.at>
To: "Mathieu Dubois-Briand" <mathieu.dubois-briand@bootlin.com>,
 <cs@sc.or.at>, <openembedded-core@lists.openembedded.org>
X-Mailer: aerc 0.21.0
References: <20261207094758.4135748-1-cs@sc.or.at>
 <DNMWPZWFNDFY.173K2C5CO3SBR@bootlin.com>
In-Reply-To: <DNMWPZWFNDFY.173K2C5CO3SBR@bootlin.com>
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sat, 26 Dec 2026 11:59:09 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253682

Hi Mathieu,=20

sorry for the late reply - anyways I checked my changes against the
latest master branch, it appears the functionality has already be
implemented by Ricardo with the commits:

- fd2329b5b2
- 937d59eed9

My patch is therefore obsolete.

BR, Christian

On Thu Dec 17, 2026 at 10:40 AM CET, Mathieu Dubois-Briand wrote:
> On Mon Dec 7, 2026 at 10:47 AM CET, Christian Schaefer via openembedded-c=
ore wrote:
>> Boards that share a kernel may still need different device trees.
>> Add UKI_DEVICETREE_AUTO so a single UKI can carry trees for multiple
>> boards and systemd-stub can select the matching one at boot.
>>
>> Check that ukify supports --devicetree-auto only when the new setting
>> is used. Add a qemuarm64 selftest that checks the contents and order
>> of the two .dtbauto sections and verifies that no fixed .dtb is present.
>>
>> AI-Generated: Uses GitHub Copilot
>> Signed-off-by: Christian Schaefer <cs@sc.or.at>
>> ---
>
> Hi Christian,
>
> Sorry, I thought I replied earlier, but forgot to do so.
>
> This patch is conflicting with other recent changes in the uki class.
> Do you mind rebasing on master and sending a new version?
>
> Thanks,
> Mathieu

