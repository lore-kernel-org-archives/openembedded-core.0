Received: from mout-p-202.mailbox.org (mout-p-202.mailbox.org [80.241.56.172])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.13174.1797676348746389506
 for <openembedded-core@lists.openembedded.org>;
 Sat, 19 Dec 2026 02:32:29 -0800
Authentication-Results: mx.groups.io;
 dkim=fail reason="dkim: body hash did not verify" header.i=@mailbox.org header.s=mail20150812 header.b=HlRqpxjU;
 spf=pass (domain: mailbox.org, ip: 80.241.56.172, mailfrom: marek.vasut@mailbox.org)
Received: from smtp2.mailbox.org (smtp2.mailbox.org [IPv6:2001:67c:2050:b231:465::2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-202.mailbox.org (Postfix) with ESMTPS id 4js16x1djRzMlnb;
	Sat, 19 Dec 2026 11:32:25 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mailbox.org; s=mail20150812;
	t=1797676345;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=R6OEw/kSBcc36YZtAVCtIDlR9+7ahCf3IAwc7WlDLks=;
	b=HlRqpxjU7/cf+2UE5A0kN7RhsGiQXXKr1gyqHOr521I1o1IQmy+H+zQSRGCVE0M+QggL2T
	S9aZfhWxVxefdSY3IhGvkzC7D2Tlkcre1ZR21AStSaCpak/LFIsQ80jFUSbJS24oiXndy7
	VYEQ7mD1JkYOOIwuOhOPh17BYhPBq8H8dhxiUSnntK6zHLOZ8hYuLu+qOnVbqOZPtrOHsM
	wE3XdLcFy96IdGBTXCYwLAEfwNYPqzlftNrySSAaEgPq0K1h5pCOB5XHTGgEz+1GR7xJRt
	CfuSIb0YRvddplRbhMpcQDtotMQc6Yfx5SM97vX8owulpRrVukNpeNHvAajq0g==
Message-ID: <02ece4dd-4dc2-4a96-b190-e87c6adec091@mailbox.org>
Date: Sat, 19 Dec 2026 11:32:23 +0100
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] lib/oe/patch: Restore Upstream-Status regex into qa.py
To: Richard Purdie <richard.purdie@linuxfoundation.org>,
 openembedded-core@lists.openembedded.org
Cc: Daniel Turull <daniel.turull@ericsson.com>,
 Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
References: <20261218224423.554153-1-marek.vasut@mailbox.org>
 <94c50b2178643ad1fd58ffe4979f47a3afe6c668.camel@linuxfoundation.org>
Content-Language: en-US
From: Marek Vasut <marek.vasut@mailbox.org>
In-Reply-To: <94c50b2178643ad1fd58ffe4979f47a3afe6c668.camel@linuxfoundation.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
X-MBO-RS-ID: c518e555ea648b4789d
X-MBO-RS-META: otkudk1rskkz4onzfrz4m38o9p3r9ceg
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Sat, 19 Dec 2026 10:32:36 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253364

On 12/19/26 1:19 AM, Richard Purdie wrote:
> On Fri, 2026-12-18 at 23:44 +0100, Marek Vasut wrote:
>> Since oe-core 279710f9c137 ("lib/oe/patch: add get_upstream_status()")=
,
>> patchreview.py depends on bitbake, which for such a trivial tool is a
>> large new dependency. This dependency is unnecessary, simply do not pu=
ll
>> in the oe.patch in qa.py. Now patchreview.py works as pure oe-core too=
l
>> again.
>>
>> Fixes: 279710f9c137 ("lib/oe/patch: add get_upstream_status()")
>> Signed-off-by: Marek Vasut <marek.vasut@mailbox.org>
>> ---
>> Cc: Daniel Turull <daniel.turull@ericsson.com>
>> Cc: Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>
>> Cc: Richard Purdie <richard.purdie@linuxfoundation.org>
>> ---
>>  =C2=A0meta/lib/oe/qa.py | 3 +--
>>  =C2=A01 file changed, 1 insertion(+), 2 deletions(-)
>>
>> diff --git a/meta/lib/oe/qa.py b/meta/lib/oe/qa.py
>> index f8760357070..cd36cb5070d 100644
>> --- a/meta/lib/oe/qa.py
>> +++ b/meta/lib/oe/qa.py
>> @@ -225,9 +225,8 @@ def exit_if_errors(d):
>>  =20
>>  =C2=A0def check_upstream_status(fullpath):
>>  =C2=A0=C2=A0=C2=A0=C2=A0 import re
>> -=C2=A0=C2=A0=C2=A0 import oe.patch
>>  =C2=A0=C2=A0=C2=A0=C2=A0 kinda_status_re =3D re.compile(r"^.*upstream=
.*status.*$", re.IGNORECASE | re.MULTILINE)
>> -=C2=A0=C2=A0=C2=A0 strict_status_re =3D oe.patch.UPSTREAM_STATUS_RE
>> +=C2=A0=C2=A0=C2=A0 strict_status_re =3D re.compile(r"^Upstream-Status=
: (Pending|Submitted|Denied|Inappropriate|Backport|Inactive-Upstream)( .+=
)?$", re.MULTILINE)
>>  =C2=A0=C2=A0=C2=A0=C2=A0 guidelines =3D "https://docs.yoctoproject.or=
g/contributor-guide/recipe-style-guide.html#patch-upstream-status"
>>  =20
>>  =C2=A0=C2=A0=C2=A0=C2=A0 with open(fullpath, encoding=3D'utf-8', erro=
rs=3D'ignore') as f:
>=20
> oe.patch lives in the same directory as qa.py, it doesn't involve bitba=
ke?
As of oe-core master commit 2351ed5c6d4c ("local.conf.sample.extended:=20
Update for boolean value changes") checkout in /tmp/wt worktree, the=20
failure triggers this way, with a backtrace:

/tmp/wt$ ./scripts/contrib/patchreview.py .
Found layers meta meta-skeleton meta-selftest
Traceback (most recent call last):
   File "/tmp/wt/./scripts/contrib/patchreview.py", line 251, in <module>
     results =3D patchreview(patches)
   File "/tmp/wt/./scripts/contrib/patchreview.py", line 88, in patchrevi=
ew
     value =3D oe.qa.check_upstream_status(patch)
   File "/tmp/wt/scripts/contrib/../../meta/lib/oe/qa.py", line 228, in=20
check_upstream_status
     import oe.patch
   File "/tmp/wt/scripts/contrib/../../meta/lib/oe/patch.py", line 12,=20
in <module>
     import oe.path
   File "/tmp/wt/scripts/contrib/../../meta/lib/oe/path.py", line 14, in=20
<module>
     import bb.parse
ModuleNotFoundError: No module named 'bb'

It is patchreview.py which now pulls in patch.py (in oe-core) -> which=20
pulls in path.py (still in oe-core) which pulls in bb.parse (not in=20
oe-core) .

Removing the "import oe.patch" removes this dependency and makes=20
patchreview.py a self-standing tool which only depends on oe-core again.
