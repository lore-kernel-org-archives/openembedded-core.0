Subject: Re: [blacksail][PATCH] rsync: fix CVE-2026-119741
To: openembedded-core@lists.openembedded.org
From: "Darsh Kelaiya -X (dkelaiya - E INFOCHIPS PRIVATE LIMITED at Cisco)" <dkelaiya@cisco.com>
X-Originating-Location: Mumbai, Maharashtra, IN (151.186.177.21)
X-Originating-Platform: Windows Edge 158
User-Agent: GROUPS.IO Web Poster
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 00:58:17 -0800
References: <20261206181925.3321541-1-dkelaiya@cisco.com> <DNG1KE2W4RB9.3FBWHJJXEZ38Y@smile.fr>
In-Reply-To: <DNG1KE2W4RB9.3FBWHJJXEZ38Y@smile.fr>
Message-ID: <218985.1796893097095847899@lists.openembedded.org>
Content-Type: multipart/alternative; boundary="Q5BLtfmeppc8dpm9liCp"
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 10 Dec 2026 08:58:19 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252495

--Q5BLtfmeppc8dpm9liCp
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

Hi Yoann,

The rsync recipe does not enable ptest. These are upstream source-tree regr=
ession tests, so the successful BitBake build did not run them. I built the=
 patched 3.5.1 source natively and ran:

python3.11 runtests.py hashsearch-dup-chain hashsearch-collision-skip

Both tests passed.

The tests deliberately create blocks with matching weak checksums but diffe=
rent strong checksums. They check that long duplicate chains and --inplace =
entries still find valid matches, and that collision runs do not cause exce=
ssive hash-search work or skip valid blocks. The second patch only adjusts =
the tests to parse locale-formatted statistics.

I prefer to retain the tests with the fix. They are part of the upstream re=
gression coverage.

Regards,
Darsh

On Wed, Dec 9, 2026 at 01:29 PM, Yoann Congal wrote:

>=20
> On Sun Dec 6, 2026 at 7:19 PM CET, Darsh Kelaiya -X (dkelaiya - E
> INFOCHIPS PRIVATE LIMITED at Cisco) via openembedded-core wrote:
>=20
>> From: Darsh Kelaiya <dkelaiya@cisco.com>
>>=20
>> Backport the upstream hash_search() collision-work fix [1] to rsync
>> 3.5.1. A malicious receiver can exhaust sender CPU by supplying weak
>> checksum collisions with non-matching strong checksums [2].
>>=20
>> Bound consecutive failed rolling-offset checks and remove redundant
>> entries from collision chains while preserving --inplace protections.
>> Include both upstream regression tests and their locale correction
>> [3] so period-separated statistics are parsed correctly. Limit the
>> follow-up to those two tests.
>>=20
>> [1] https://github.com/RsyncProject/rsync/commit/a7404a9a633cff28ee1602f=
328b9c3fa69cdbd04
>>=20
>> [2] https://nvd.nist.gov/vuln/detail/CVE-2026-119741
>> [3] https://github.com/RsyncProject/rsync/commit/8718cd28c542985129aa6f5=
375d970f3b9c86bb1
>>=20
>>=20
>> Signed-off-by: Darsh Kelaiya <dkelaiya@cisco.com>
>> ---
>> .../rsync/files/CVE-2026-119741_p1.patch | 659 +++++++++++++++++++++
>> .../rsync/files/CVE-2026-119741_p2.patch | 72 +++
>> meta/recipes-devtools/rsync/rsync_3.5.1.bb | 2 +
>> 3 files changed, 733 insertions(+)
>> create mode 100644
>> meta/recipes-devtools/rsync/files/CVE-2026-119741_p1.patch
>> create mode 100644
>> meta/recipes-devtools/rsync/files/CVE-2026-119741_p2.patch
>>=20
>> diff --git a/meta/recipes-devtools/rsync/files/CVE-2026-119741_p1.patch
>> b/meta/recipes-devtools/rsync/files/CVE-2026-119741_p1.patch
>> new file mode 100644
>> index 0000000000..81f19a8d6a
>> --- /dev/null
>> +++ b/meta/recipes-devtools/rsync/files/CVE-2026-119741_p1.patch
>> @@ -0,0 +1,659 @@
>> +From a7404a9a633cff28ee1602f328b9c3fa69cdbd04 Mon Sep 17 00:00:00 2001
>> +From: Omar Elsayed <omarelsayed161@gmail.com>
>> +Date: Tue, 20 Oct 2026 10:28:03 +0300
>> +Subject: [PATCH] match: bound hash_search collision work (#1132)
>> +
>> +* Fix hash_search() duplicate-chain regression (#1115) and collision
>> flood
>> +
>> +When a hash chain contains > MAX_CHAIN_LEN identical colliding blocks
>> +(such as 0x00 sparse regions colliding with 0xFF blocks at 64K/128K
>> +block sizes), walking every duplicate entry exhausts MAX_CHAIN_LEN befo=
re
>>=20
>> +reaching valid matching blocks further down the chain (#1115).
>> +
>> +Track the strong checksum of the last failed chain entry
>> (last_false_sum2)
>> +and unlink subsequent duplicate entries sharing the same strong checksu=
m
>> +(unless protected by SUMFLG_SAME_OFFSET in --inplace mode) so duplicate=
s
>> +are neither re-walked nor counted repeatedly against MAX_CHAIN_LEN.
>> +
>> +Additionally, if 4 consecutive 1-byte rolling offsets experience a
>> +weak-checksum collision where the entire chain fails to match, advance
>> +offset by a full block rather than computing a full strong checksum on
>> +every single byte.
>> +
>> +* Split hash_search() collision tests and add boundary/--inplace covera=
ge
>>=20
>> +
>> +Split testsuite/collision_test.py into two dedicated regression suites:
>> +
>> +1. testsuite/hashsearch-dup-chain_test.py:
>> + - Verifies forward chains (> MAX_CHAIN_LEN duplicates),
>> + multi-group interleaved duplicate chains, and --inplace
>> + SUMFLG_SAME_OFFSET preservation when mutating the chain after a
>> + subsequent duplicate is overwritten on disk.
>> +
>> +2. testsuite/hashsearch-collision-skip_test.py:
>> +- Asserts explicit O(N/B) hash_hits CPU bounds and exact literal/matche=
d
>> + bandwidth bounds across skip boundaries (3, BLOCK, BLOCK+3, BLOCK+4,
>> + 2*BLOCK+3, 2*BLOCK+6, and 10*BLOCK+137) in both standard and
>> + --inplace modes, and documents the bunched-perturbation hazard case.
>> +
>> +* Unlink redundant SUMFLG_SAME_OFFSET duplicates in hash_search()
>> +
>> +In --inplace mode, when > MAX_CHAIN_LEN identical basis blocks match
>> +at their aligned offsets (such as 0x00 sparse runs), every matching
>> +entry acquires SUMFLG_SAME_OFFSET. Skipping deduplication for all
>> +SUMFLG_SAME_OFFSET entries left all pinned duplicates in the chain,
>> +exhausting MAX_CHAIN_LEN, inflating false_alarms, and hiding valid
>> +basis blocks behind them.
>> +
>> +Track the flags of the entry that set last_false_sum2 (last_false_flags=
).
>>=20
>> +Once a SUMFLG_SAME_OFFSET entry has been retained as last_false_sum2,
>> +unlink subsequent duplicate entries carrying SUMFLG_SAME_OFFSET as well=
,
>> +while still preventing unpinned entries from unlinking a pinned entry.
>> +
>> +Add Case 4 to testsuite/hashsearch-dup-chain_test.py to verify that
>> +> MAX_CHAIN_LEN pinned duplicate blocks are unlinked and trailing valid
>> +blocks behind them are matched with 0 extra literal bytes.
>> +
>> +CVE: CVE-2026-119741
>> +Upstream-Status: Backport [ https://github.com/RsyncProject/rsync/commi=
t/a7404a9a633cff28ee1602f328b9c3fa69cdbd04
>> ]
>> +
>> +Signed-off-by: Darsh Kelaiya <dkelaiya@cisco.com>
>> +---
>> + match.c | 54 ++++-
>> + testsuite/hashsearch-collision-skip_test.py | 234 ++++++++++++++++++++
>> + testsuite/hashsearch-dup-chain_test.py | 225 +++++++++++++++++++
>> + 3 files changed, 504 insertions(+), 9 deletions(-)
>> + create mode 100644 testsuite/hashsearch-collision-skip_test.py
>> + create mode 100644 testsuite/hashsearch-dup-chain_test.py
>> +
>> +diff --git a/match.c b/match.c
>=20
> Hello,
>=20
> The 50 lines hunks on match.c is the gist of the fix. The remainder of
> your patch
> (~500 lines of p1 and whole p2) are only testsuite patches, but the
> current recipe does not inherit ptest:
> * Did you test those? Outside of the expected ptest/oe-selftest, the
> test tricks should be explained IMHO.
> * How would you feel about downsizing the patch to only the fix parts
> (excluding tests)?
>=20
> Regards,
> --
> Yoann Congal
> Smile ECS

--Q5BLtfmeppc8dpm9liCp
Content-Type: text/html; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

<div>Hi Yoann,<br /><br />The rsync recipe does not enable ptest. These are=
 upstream source-tree regression tests, so the successful BitBake build did=
 not run them. I built the patched 3.5.1 source natively and ran:<br /><br =
/>python3.11 runtests.py hashsearch-dup-chain hashsearch-collision-skip<br =
/><br />Both tests passed.<br /><br />The tests deliberately create blocks =
with matching weak checksums but different strong checksums. They check tha=
t long duplicate chains and --inplace entries still find valid matches, and=
 that collision runs do not cause excessive hash-search work or skip valid =
blocks. The second patch only adjusts the tests to parse locale-formatted s=
tatistics.<br /><br />I prefer to retain the tests with the fix. They are p=
art of the upstream regression coverage.<br /><br />Regards,<br />Darsh</di=
v>
<div>&nbsp;</div>
<div>On Wed, Dec 9, 2026 at 01:29 PM, Yoann Congal wrote:</div>
<div>
<blockquote>On Sun Dec 6, 2026 at 7:19 PM CET, Darsh Kelaiya -X (dkelaiya -=
 E INFOCHIPS PRIVATE LIMITED at Cisco) via openembedded-core wrote:<br />
<blockquote>From: Darsh Kelaiya &lt;dkelaiya@cisco.com&gt;<br /><br />Backp=
ort the upstream hash_search() collision-work fix [1] to rsync<br />3.5.1. =
A malicious receiver can exhaust sender CPU by supplying weak<br />checksum=
 collisions with non-matching strong checksums [2].<br /><br />Bound consec=
utive failed rolling-offset checks and remove redundant<br />entries from c=
ollision chains while preserving --inplace protections.<br />Include both u=
pstream regression tests and their locale correction<br />[3] so period-sep=
arated statistics are parsed correctly. Limit the<br />follow-up to those t=
wo tests.<br /><br />[1] <a href=3D"https://github.com/RsyncProject/rsync/c=
ommit/a7404a9a633cff28ee1602f328b9c3fa69cdbd04" target=3D"_blank" rel=3D"no=
opener">https://github.com/RsyncProject/rsync/commit/a7404a9a633cff28ee1602=
f328b9c3fa69cdbd04</a><br />[2] <a href=3D"https://nvd.nist.gov/vuln/detail=
/CVE-2026-119741" target=3D"_blank" rel=3D"noopener">https://nvd.nist.gov/v=
uln/detail/CVE-2026-119741</a><br />[3] <a href=3D"https://github.com/Rsync=
Project/rsync/commit/8718cd28c542985129aa6f5375d970f3b9c86bb1" target=3D"_b=
lank" rel=3D"noopener">https://github.com/RsyncProject/rsync/commit/8718cd2=
8c542985129aa6f5375d970f3b9c86bb1</a><br /><br />Signed-off-by: Darsh Kelai=
ya &lt;dkelaiya@cisco.com&gt;<br />---<br />.../rsync/files/CVE-2026-119741=
_p1.patch | 659 +++++++++++++++++++++<br />.../rsync/files/CVE-2026-119741_=
p2.patch | 72 +++<br />meta/recipes-devtools/rsync/rsync_3.5.1.bb | 2 +<br =
/>3 files changed, 733 insertions(+)<br />create mode 100644 meta/recipes-d=
evtools/rsync/files/CVE-2026-119741_p1.patch<br />create mode 100644 meta/r=
ecipes-devtools/rsync/files/CVE-2026-119741_p2.patch<br /><br />diff --git =
a/meta/recipes-devtools/rsync/files/CVE-2026-119741_p1.patch b/meta/recipes=
-devtools/rsync/files/CVE-2026-119741_p1.patch<br />new file mode 100644<br=
 />index 0000000000..81f19a8d6a<br />--- /dev/null<br />+++ b/meta/recipes-=
devtools/rsync/files/CVE-2026-119741_p1.patch<br />@@ -0,0 +1,659 @@<br />+=
From a7404a9a633cff28ee1602f328b9c3fa69cdbd04 Mon Sep 17 00:00:00 2001<br /=
>+From: Omar Elsayed &lt;omarelsayed161@gmail.com&gt;<br />+Date: Tue, 20 O=
ct 2026 10:28:03 +0300<br />+Subject: [PATCH] match: bound hash_search coll=
ision work (#1132)<br />+<br />+* Fix hash_search() duplicate-chain regress=
ion (#1115) and collision flood<br />+<br />+When a hash chain contains &gt=
; MAX_CHAIN_LEN identical colliding blocks<br />+(such as 0x00 sparse regio=
ns colliding with 0xFF blocks at 64K/128K<br />+block sizes), walking every=
 duplicate entry exhausts MAX_CHAIN_LEN before<br />+reaching valid matchin=
g blocks further down the chain (#1115).<br />+<br />+Track the strong chec=
ksum of the last failed chain entry (last_false_sum2)<br />+and unlink subs=
equent duplicate entries sharing the same strong checksum<br />+(unless pro=
tected by SUMFLG_SAME_OFFSET in --inplace mode) so duplicates<br />+are nei=
ther re-walked nor counted repeatedly against MAX_CHAIN_LEN.<br />+<br />+A=
dditionally, if 4 consecutive 1-byte rolling offsets experience a<br />+wea=
k-checksum collision where the entire chain fails to match, advance<br />+o=
ffset by a full block rather than computing a full strong checksum on<br />=
+every single byte.<br />+<br />+* Split hash_search() collision tests and =
add boundary/--inplace coverage<br />+<br />+Split testsuite/collision_test=
.py into two dedicated regression suites:<br />+<br />+1. testsuite/hashsea=
rch-dup-chain_test.py:<br />+ - Verifies forward chains (&gt; MAX_CHAIN_LEN=
 duplicates),<br />+ multi-group interleaved duplicate chains, and --inplac=
e<br />+ SUMFLG_SAME_OFFSET preservation when mutating the chain after a<br=
 />+ subsequent duplicate is overwritten on disk.<br />+<br />+2. testsuite=
/hashsearch-collision-skip_test.py:<br />+- Asserts explicit O(N/B) hash_hi=
ts CPU bounds and exact literal/matched<br />+ bandwidth bounds across skip=
 boundaries (3, BLOCK, BLOCK+3, BLOCK+4,<br />+ 2*BLOCK+3, 2*BLOCK+6, and 1=
0*BLOCK+137) in both standard and<br />+ --inplace modes, and documents the=
 bunched-perturbation hazard case.<br />+<br />+* Unlink redundant SUMFLG_S=
AME_OFFSET duplicates in hash_search()<br />+<br />+In --inplace mode, when=
 &gt; MAX_CHAIN_LEN identical basis blocks match<br />+at their aligned off=
sets (such as 0x00 sparse runs), every matching<br />+entry acquires SUMFLG=
_SAME_OFFSET. Skipping deduplication for all<br />+SUMFLG_SAME_OFFSET entri=
es left all pinned duplicates in the chain,<br />+exhausting MAX_CHAIN_LEN,=
 inflating false_alarms, and hiding valid<br />+basis blocks behind them.<b=
r />+<br />+Track the flags of the entry that set last_false_sum2 (last_fal=
se_flags).<br />+Once a SUMFLG_SAME_OFFSET entry has been retained as last_=
false_sum2,<br />+unlink subsequent duplicate entries carrying SUMFLG_SAME_=
OFFSET as well,<br />+while still preventing unpinned entries from unlinkin=
g a pinned entry.<br />+<br />+Add Case 4 to testsuite/hashsearch-dup-chain=
_test.py to verify that<br />+&gt; MAX_CHAIN_LEN pinned duplicate blocks ar=
e unlinked and trailing valid<br />+blocks behind them are matched with 0 e=
xtra literal bytes.<br />+<br />+CVE: CVE-2026-119741<br />+Upstream-Status=
: Backport [<a href=3D"https://github.com/RsyncProject/rsync/commit/a7404a9=
a633cff28ee1602f328b9c3fa69cdbd04" target=3D"_blank" rel=3D"noopener">https=
://github.com/RsyncProject/rsync/commit/a7404a9a633cff28ee1602f328b9c3fa69c=
dbd04</a>]<br />+<br />+Signed-off-by: Darsh Kelaiya &lt;dkelaiya@cisco.com=
&gt;<br />+---<br />+ match.c | 54 ++++-<br />+ testsuite/hashsearch-collis=
ion-skip_test.py | 234 ++++++++++++++++++++<br />+ testsuite/hashsearch-dup=
-chain_test.py | 225 +++++++++++++++++++<br />+ 3 files changed, 504 insert=
ions(+), 9 deletions(-)<br />+ create mode 100644 testsuite/hashsearch-coll=
ision-skip_test.py<br />+ create mode 100644 testsuite/hashsearch-dup-chain=
_test.py<br />+<br />+diff --git a/match.c b/match.c</blockquote>
Hello,<br /><br />The 50 lines hunks on match.c is the gist of the fix. The=
 remainder of your patch<br />(~500 lines of p1 and whole p2) are only test=
suite patches, but the<br />current recipe does not inherit ptest:<br />* D=
id you test those? Outside of the expected ptest/oe-selftest, the<br />test=
 tricks should be explained IMHO.<br />* How would you feel about downsizin=
g the patch to only the fix parts<br />(excluding tests)?<br /><br />Regard=
s,<br />-- <br />Yoann Congal<br />Smile ECS</blockquote>
</div>

--Q5BLtfmeppc8dpm9liCp--
