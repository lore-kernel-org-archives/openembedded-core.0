Subject: Re: [blacksail][PATCH] rsync: fix CVE-2026-119741
To: openembedded-core@lists.openembedded.org
From: "Darsh Kelaiya -X (dkelaiya - E INFOCHIPS PRIVATE LIMITED at Cisco)" <dkelaiya@cisco.com>
X-Originating-Location: Mumbai, Maharashtra, IN (151.186.177.83)
X-Originating-Platform: Windows Edge 158
User-Agent: GROUPS.IO Web Poster
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 03:30:18 -0800
References: <20261206181925.3321541-1-dkelaiya@cisco.com> <DNG1KE2W4RB9.3FBWHJJXEZ38Y@smile.fr> <218985.1796893097095847899@lists.openembedded.org> <DNGYOWHDHEBJ.296ZTKEBHZPM@smile.fr>
In-Reply-To: <DNGYOWHDHEBJ.296ZTKEBHZPM@smile.fr>
Message-ID: <218985.1796902218651399362@lists.openembedded.org>
Content-Type: multipart/alternative; boundary="6lJlIdEVU9ImaOWCAXCb"
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 10 Dec 2026 11:30:24 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252504

--6lJlIdEVU9ImaOWCAXCb
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 03:27 PM, Yoann Congal wrote:

>=20
> On Thu Dec 10, 2026 at 9:58 AM CET, Darsh Kelaiya -X (dkelaiya - E
> INFOCHIPS PRIVATE LIMITED at Cisco) via openembedded-core wrote:
>=20
>> Hi Yoann,
>>=20
>> The rsync recipe does not enable ptest. These are upstream source-tree
>> regression tests, so the successful BitBake build did not run them. I
>> built the patched 3.5.1 source natively and ran:
>>=20
>> python3.11 runtests.py hashsearch-dup-chain hashsearch-collision-skip
>>=20
>> Both tests passed.
>>=20
>> The tests deliberately create blocks with matching weak checksums but
>> different strong checksums. They check that long duplicate chains and
>> --inplace entries still find valid matches, and that collision runs do
>> not cause excessive hash-search work or skip valid blocks. The second
>> patch only adjusts the tests to parse locale-formatted statistics.
>>=20
>> I prefer to retain the tests with the fix. They are part of the
>> upstream regression coverage.
>=20
> Ok, but as I said: Outside of the expected ptest/oe-selftest, the
> test "tricks" like this one should be explained: please send a new
> version with how to run those tests in the commit message.
>=20
> Thanks!
>=20
> --
> Yoann Congal
> Smile ECS

Hi Yoann,

Thanks for the feedback. Please find the v2 as requested:
https://lists.openembedded.org/g/openembedded-core/message/252503

Regards,
Darsh

--6lJlIdEVU9ImaOWCAXCb
Content-Type: text/html; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

<div>On Thu, Dec 10, 2026 at 03:27 PM, Yoann Congal wrote:</div>
<div>
<blockquote>On Thu Dec 10, 2026 at 9:58 AM CET, Darsh Kelaiya -X (dkelaiya =
- E INFOCHIPS PRIVATE LIMITED at Cisco) via openembedded-core wrote:<br />
<blockquote>Hi Yoann,<br /><br />The rsync recipe does not enable ptest. Th=
ese are upstream source-tree<br />regression tests, so the successful BitBa=
ke build did not run them. I<br />built the patched 3.5.1 source natively a=
nd ran:<br /><br />python3.11 runtests.py hashsearch-dup-chain hashsearch-c=
ollision-skip<br /><br />Both tests passed.<br /><br />The tests deliberate=
ly create blocks with matching weak checksums but<br />different strong che=
cksums. They check that long duplicate chains and<br />--inplace entries st=
ill find valid matches, and that collision runs do<br />not cause excessive=
 hash-search work or skip valid blocks. The second<br />patch only adjusts =
the tests to parse locale-formatted statistics.<br /><br />I prefer to reta=
in the tests with the fix. They are part of the<br />upstream regression co=
verage.</blockquote>
Ok, but as I said: Outside of the expected ptest/oe-selftest, the<br />test=
 "tricks" like this one should be explained: please send a new<br />version=
 with how to run those tests in the commit message.<br /><br />Thanks!<br /=
><br />-- <br />Yoann Congal<br />Smile ECS</blockquote>
<br />Hi Yoann,<br /><br />Thanks for the feedback. Please find the v2 as r=
equested:<br /><a href=3D"https://lists.openembedded.org/g/openembedded-cor=
e/message/252503" target=3D"_blank" rel=3D"noopener">https://lists.openembe=
dded.org/g/openembedded-core/message/252503</a>&nbsp;<br /><br />Regards,<b=
r />Darsh</div>

--6lJlIdEVU9ImaOWCAXCb--
