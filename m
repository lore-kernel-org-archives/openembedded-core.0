Subject: Re: [blacksail][PATCH v2] rsync: fix CVE-2026-119741
To: openembedded-core@lists.openembedded.org
From: "Darsh Kelaiya -X (dkelaiya - E INFOCHIPS PRIVATE LIMITED at Cisco)" <dkelaiya@cisco.com>
X-Originating-Location: Mumbai, Maharashtra, IN (151.186.177.83)
X-Originating-Platform: Windows Edge 158
User-Agent: GROUPS.IO Web Poster
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 00:48:38 -0800
References: <20261210112510.3810716-1-dkelaiya@cisco.com> <DNH68TH2E6BE.1AU91U328AQ9V@smile.fr>
In-Reply-To: <DNH68TH2E6BE.1AU91U328AQ9V@smile.fr>
Message-ID: <258170.1796978918582648504@lists.openembedded.org>
Content-Type: multipart/alternative; boundary="g9jqIdy0jeh7rcOFSk7c"
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 11 Dec 2026 08:48:46 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252607

--g9jqIdy0jeh7rcOFSk7c
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

Hi Yoann,

The v2 instructions used a standalone host configuration. I have now run th=
e two tests against the patched Blacksail rsync-native build.

From an initialized build, the steps are:

bitbake -c compile rsync-native
bitbake -c devshell rsync-native

The devshell opens in ${S} , which is also the build directory for this rec=
ipe. Inside it, run:

make -j4 check-progs
python3.11 runtests.py hashsearch-dup-chain hashsearch-collision-skip

The recipe=E2=80=99s configure log uses recipe-sysroot-native, and both CVE=
 patches were applied. The two tests passed (2/2, exit status 0). Python ru=
ns the test harness, the executable under test is the recipe-built rsync-na=
tive.

Regards,
Darsh

On Thu, Dec 10, 2026 at 09:22 PM, Yoann Congal wrote:

>=20
> On Thu Dec 10, 2026 at 12:25 PM CET, Darsh Kelaiya -X (dkelaiya - E
> INFOCHIPS PRIVATE LIMITED at Cisco) via openembedded-core wrote:
>=20
>> From: Darsh Kelaiya <dkelaiya@cisco.com>
>>=20
>> Backport the upstream hash_search() collision-work fix [1] to
>> rsync 3.5.1.
>>=20
>> A malicious receiver can exhaust sender CPU by supplying weak checksum
>> collisions with non-matching strong checksums [2].
>>=20
>> Bound consecutive failed rolling-offset checks and remove redundant
>> entries from collision chains while preserving --inplace protections.
>> Include both upstream hash-search regression tests and their locale
>> correction [3] so comma- or period-separated statistics are parsed
>> correctly. Limit the follow-up to those two tests.
>>=20
>> The recipe does not enable ptest. Run the retained source-tree tests
>> from a native build of the patched rsync 3.5.1 source. On a host
>> without the optional OpenSSL and xxhash development headers, use:
>>=20
>> ./configure --disable-openssl --disable-xxhash
>=20
> How did you end up in the source dir? I can probably guess but in this
> case, shouldn't have to. This trick must be fully documented in detail.
>=20
>=20
>> make -j4 check-progs
>> python3.11 runtests.py hashsearch-dup-chain \
>> hashsearch-collision-skip
>=20
> Wouldn't that configure for the host and not for our -native sysroot?
>=20
> Could you set this up closer to our environment: something with
> "bitbake -c devshell rsync-native" maybe?
>=20
>=20
>> The tests construct blocks with the same weak checksum but different
>> strong checksums. They check duplicate chains beyond MAX_CHAIN_LEN,
>> --inplace matching, bounded collision work, and correct matches at
>> skip boundaries. Both source tests passed (2/2) on the native build.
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
>> Changes in v2:
>> - Document the native commands for the retained regression tests.
>=20
>=20
> --
> Yoann Congal
> Smile ECS

--g9jqIdy0jeh7rcOFSk7c
Content-Type: text/html; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

<div>
<p><span>Hi Yoann,</span></p>
<p><span>The v2 instructions used a standalone host configuration. I have n=
ow run the two tests against the patched Blacksail rsync-native </span><spa=
n>build.</span></p>
<p><span>From an initialized build, the steps are:<br /></span><span></span=
></p>
</div>
<div>bitbake -c compile rsync-native<br />bitbake -c devshell rsync-native<=
/div>
<div>&nbsp;</div>
<div><span>The devshell opens in ${S}</span><span>, which is also the build=
 directory for this recipe. Inside it, run:</span></div>
<div>&nbsp;</div>
<div><span>make -j4 check-progs<br />python3.11 runtests.py hashsearch-dup-=
chain hashsearch-collision-skip</span></div>
<div>&nbsp;</div>
<div><span>The recipe&rsquo;s configure log uses recipe-sysroot-native, and=
 both CVE patches were applied. The two tests passed (2/2, exit status 0). =
Python runs the test harness, the executable under test is the recipe-built=
 rsync-native.<br /><br />Regards,<br />Darsh</span></div>
<div>&nbsp;</div>
<div>On Thu, Dec 10, 2026 at 09:22 PM, Yoann Congal wrote:</div>
<div>
<blockquote>On Thu Dec 10, 2026 at 12:25 PM CET, Darsh Kelaiya -X (dkelaiya=
 - E INFOCHIPS PRIVATE LIMITED at Cisco) via openembedded-core wrote:<br />
<blockquote>From: Darsh Kelaiya &lt;dkelaiya@cisco.com&gt;<br /><br />Backp=
ort the upstream hash_search() collision-work fix [1] to<br />rsync 3.5.1.<=
br /><br />A malicious receiver can exhaust sender CPU by supplying weak ch=
ecksum<br />collisions with non-matching strong checksums [2].<br /><br />B=
ound consecutive failed rolling-offset checks and remove redundant<br />ent=
ries from collision chains while preserving --inplace protections.<br />Inc=
lude both upstream hash-search regression tests and their locale<br />corre=
ction [3] so comma- or period-separated statistics are parsed<br />correctl=
y. Limit the follow-up to those two tests.<br /><br />The recipe does not e=
nable ptest. Run the retained source-tree tests<br />from a native build of=
 the patched rsync 3.5.1 source. On a host<br />without the optional OpenSS=
L and xxhash development headers, use:<br /><br />./configure --disable-ope=
nssl --disable-xxhash</blockquote>
How did you end up in the source dir? I can probably guess but in this<br /=
>case, shouldn't have to. This trick must be fully documented in detail.<br=
 /><br />
<blockquote>make -j4 check-progs<br />python3.11 runtests.py hashsearch-dup=
-chain \<br />hashsearch-collision-skip</blockquote>
Wouldn't that configure for the host and not for our -native sysroot?<br />=
<br />Could you set this up closer to our environment: something with <br /=
>"bitbake -c devshell rsync-native" maybe?<br /><br />
<blockquote>The tests construct blocks with the same weak checksum but diff=
erent<br />strong checksums. They check duplicate chains beyond MAX_CHAIN_L=
EN,<br />--inplace matching, bounded collision work, and correct matches at=
<br />skip boundaries. Both source tests passed (2/2) on the native build.<=
br /><br />[1] <a href=3D"https://github.com/RsyncProject/rsync/commit/a740=
4a9a633cff28ee1602f328b9c3fa69cdbd04" target=3D"_blank" rel=3D"noopener">ht=
tps://github.com/RsyncProject/rsync/commit/a7404a9a633cff28ee1602f328b9c3fa=
69cdbd04</a><br />[2] <a href=3D"https://nvd.nist.gov/vuln/detail/CVE-2026-=
119741" target=3D"_blank" rel=3D"noopener">https://nvd.nist.gov/vuln/detail=
/CVE-2026-119741</a><br />[3] <a href=3D"https://github.com/RsyncProject/rs=
ync/commit/8718cd28c542985129aa6f5375d970f3b9c86bb1" target=3D"_blank" rel=
=3D"noopener">https://github.com/RsyncProject/rsync/commit/8718cd28c5429851=
29aa6f5375d970f3b9c86bb1</a><br /><br />Signed-off-by: Darsh Kelaiya &lt;dk=
elaiya@cisco.com&gt;<br />---<br />Changes in v2:<br />- Document the nativ=
e commands for the retained regression tests.</blockquote>
<br />-- <br />Yoann Congal<br />Smile ECS</blockquote>
</div>

--g9jqIdy0jeh7rcOFSk7c--
