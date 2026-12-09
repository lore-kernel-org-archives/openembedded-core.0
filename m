Subject: Re: [wrynose][PATCH 1/1] rsync: upgrade 3.4.1 -> 3.5.1
To: openembedded-core@lists.openembedded.org
From: "Devansh Patel" <devanshp@cisco.com>
X-Originating-Location: Mumbai, Maharashtra, IN (151.186.177.83)
X-Originating-Platform: Windows Edge 158
User-Agent: GROUPS.IO Web Poster
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 00:47:02 -0800
References: <20261030042054.1345082-1-dkelaiya@cisco.com> <20261030042054.1345082-2-dkelaiya@cisco.com> <DMUHJWSRQ76T.6J7L5GYY9LLU@smile.fr>
In-Reply-To: <DMUHJWSRQ76T.6J7L5GYY9LLU@smile.fr>
Message-ID: <193387.1796806022831584703@lists.openembedded.org>
Content-Type: multipart/alternative; boundary="Jrosr5iS7hFOvo2vkwsF"
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 09 Dec 2026 08:47:11 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252345

--Jrosr5iS7hFOvo2vkwsF
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Nov 14, 2026 at 05:22 AM, Yoann Congal wrote:

>=20
> On Fri Oct 30, 2026 at 5:20 AM CET, Darsh Kelaiya -X (dkelaiya - E
> INFOCHIPS PRIVATE LIMITED at Cisco) via openembedded-core wrote:
>=20
>> From: Darsh Kelaiya <dkelaiya@cisco.com>
>>=20
>> Consolidate four OE-Core master upgrades into one Wrynose backport
>> using the published rsync 3.5.1 release tarball.
>>=20
>> The TSC approved this exception to the stable branch policy for rsync
>> on Scarthgap and Wrynose [1]. The upgrade avoids carrying the large
>> security backport series and includes the regression fixes following
>> 3.5.0. It also aligns the version with master and Blacksail.
>>=20
>> The release includes the earlier security fixes from 3.4.x and the
>> 33 security fixes in 3.5.0. The affected version ranges differ between
>> those CVEs. Version 3.5.1 fixes path handling, standard-stream access
>> and other regressions introduced in 3.5.0 [2].
>>=20
>> Backport Changes:
>> - Upgrade directly from Wrynose's 3.4.1 recipe to 3.5.1, folding the
>> intermediate version updates and source patch refreshes together.
>> - Remove CVE-2025-10158.patch because its fix is included in the
>> release sources.
>> - Refresh the three retained source patches and add the optional idn
>> PACKAGECONFIG from master, disabled by default.
>>=20
>> Upstream 3.5.0 security fixes:
>> CVE-2026-53802 CVE-2026-53803 CVE-2026-53785 CVE-2026-53784
>> CVE-2026-53793 CVE-2026-53795 CVE-2026-53796 CVE-2026-53797
>> CVE-2026-53799 CVE-2026-53800 CVE-2026-53801 CVE-2026-53783
>> CVE-2026-53786 CVE-2026-53798 CVE-2026-53788 CVE-2026-53789
>> CVE-2026-53791 CVE-2026-53790 CVE-2026-53792 CVE-2026-53794
>> CVE-2026-70461 CVE-2026-70458 CVE-2026-70456 CVE-2026-70457
>> CVE-2026-70459 CVE-2026-70464 CVE-2026-70455 CVE-2026-70453
>> CVE-2026-70452 CVE-2026-70463 CVE-2026-70460 CVE-2026-70462
>> CVE-2026-70454
>>=20
>> The original upgrade authors are credited as follows:
>> - Richard Purdie: 3.4.1 -> 3.4.2 and 3.4.2 -> 3.4.4.
>> - Jaipaul Cheernam: 3.4.4 -> 3.5.0 and 3.5.0 -> 3.5.1.
>>=20
>> [1] https://lists.openembedded.org/g/openembedded-core/message/248203
>> [2] https://download.samba.org/pub/rsync/NEWS
>>=20
>> Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
>> Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
>> (cherry picked from commit 7ae818a6c3635bff7701c339174b6d281a507462)
>> (cherry picked from commit 3f583855eece3b022dec3703e6622eedac0159e9)
>> (cherry picked from commit 5a5de1c212718d3918dfbe9b6ab770dd76316d6f)
>> (cherry picked from commit 6367a867b6a6079bf83eeffcc8bca5f5ec22b7ab)
>> Signed-off-by: Darsh Kelaiya <dkelaiya@cisco.com>
>> ---
>> ...-prototypes-to-function-declarations.patch | 78 ++++---------------
>> .../rsync/files/CVE-2025-10158.patch | 36 ---------
>> .../rsync/files/determism.patch | 6 +-
>> .../rsync/files/makefile-no-rebuild.patch | 6 +-
>> .../rsync/{rsync_3.4.1.bb =3D> rsync_3.5.1.bb} | 4 +-
>> 5 files changed, 23 insertions(+), 107 deletions(-)
>> delete mode 100644 meta/recipes-devtools/rsync/files/CVE-2025-10158.patc=
h
>> rename meta/recipes-devtools/rsync/{rsync_3.4.1.bb =3D> rsync_3.5.1.bb}
>> (95%)
>=20
> Hello,
>=20
> I prefer we do not squash commits when cherry-picking from master:
> * It is easier to compare with master and,
> * if a bug triggers in a user system with the update (which might be the
> case here), bisecting through intermediate versions might help.
>=20
> Given the near upcoming 6.0.5, I'll cherry-pick from master myself.
>=20
> Thanks! (and sorry that did not worked out)
> --
> Yoann Congal
> Smile ECS

Hi Yoann,

Thanks for the update. Could you share the status of the rsync upgrade for =
Scarthgap? Were you planning to take it up in the next review cycle post yo=
cto-v5.0.22 tag?

I understood previously that you had planned to include the rsync upgrades =
for both Wrynose and Scarthgap in the upcoming release i.e v6.0.5 and 5.0.2=
2. Please let me know what is the status.

Thanks,
Devansh

--Jrosr5iS7hFOvo2vkwsF
Content-Type: text/html; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

<div>On Sat, Nov 14, 2026 at 05:22 AM, Yoann Congal wrote:</div>
<div>
<blockquote>On Fri Oct 30, 2026 at 5:20 AM CET, Darsh Kelaiya -X (dkelaiya =
- E INFOCHIPS PRIVATE LIMITED at Cisco) via openembedded-core wrote:<br />
<blockquote>From: Darsh Kelaiya &lt;dkelaiya@cisco.com&gt;<br /><br />Conso=
lidate four OE-Core master upgrades into one Wrynose backport<br />using th=
e published rsync 3.5.1 release tarball.<br /><br />The TSC approved this e=
xception to the stable branch policy for rsync<br />on Scarthgap and Wrynos=
e [1]. The upgrade avoids carrying the large<br />security backport series =
and includes the regression fixes following<br />3.5.0. It also aligns the =
version with master and Blacksail.<br /><br />The release includes the earl=
ier security fixes from 3.4.x and the<br />33 security fixes in 3.5.0. The =
affected version ranges differ between<br />those CVEs. Version 3.5.1 fixes=
 path handling, standard-stream access<br />and other regressions introduce=
d in 3.5.0 [2].<br /><br />Backport Changes:<br />- Upgrade directly from W=
rynose's 3.4.1 recipe to 3.5.1, folding the<br />intermediate version updat=
es and source patch refreshes together.<br />- Remove CVE-2025-10158.patch =
because its fix is included in the<br />release sources.<br />- Refresh the=
 three retained source patches and add the optional idn<br />PACKAGECONFIG =
from master, disabled by default.<br /><br />Upstream 3.5.0 security fixes:=
<br />CVE-2026-53802 CVE-2026-53803 CVE-2026-53785 CVE-2026-53784<br />CVE-=
2026-53793 CVE-2026-53795 CVE-2026-53796 CVE-2026-53797<br />CVE-2026-53799=
 CVE-2026-53800 CVE-2026-53801 CVE-2026-53783<br />CVE-2026-53786 CVE-2026-=
53798 CVE-2026-53788 CVE-2026-53789<br />CVE-2026-53791 CVE-2026-53790 CVE-=
2026-53792 CVE-2026-53794<br />CVE-2026-70461 CVE-2026-70458 CVE-2026-70456=
 CVE-2026-70457<br />CVE-2026-70459 CVE-2026-70464 CVE-2026-70455 CVE-2026-=
70453<br />CVE-2026-70452 CVE-2026-70463 CVE-2026-70460 CVE-2026-70462<br /=
>CVE-2026-70454<br /><br />The original upgrade authors are credited as fol=
lows:<br />- Richard Purdie: 3.4.1 -&gt; 3.4.2 and 3.4.2 -&gt; 3.4.4.<br />=
- Jaipaul Cheernam: 3.4.4 -&gt; 3.5.0 and 3.5.0 -&gt; 3.5.1.<br /><br />[1]=
 <a href=3D"https://lists.openembedded.org/g/openembedded-core/message/2482=
03" target=3D"_blank" rel=3D"noopener">https://lists.openembedded.org/g/ope=
nembedded-core/message/248203</a><br />[2] <a href=3D"https://download.samb=
a.org/pub/rsync/NEWS" target=3D"_blank" rel=3D"noopener">https://download.s=
amba.org/pub/rsync/NEWS</a><br /><br />Signed-off-by: Richard Purdie &lt;ri=
chard.purdie@linuxfoundation.org&gt;<br />Signed-off-by: Jaipaul Cheernam &=
lt;jaipaul.cheernam@est.tech&gt;<br />(cherry picked from commit 7ae818a6c3=
635bff7701c339174b6d281a507462)<br />(cherry picked from commit 3f583855eec=
e3b022dec3703e6622eedac0159e9)<br />(cherry picked from commit 5a5de1c21271=
8d3918dfbe9b6ab770dd76316d6f)<br />(cherry picked from commit 6367a867b6a60=
79bf83eeffcc8bca5f5ec22b7ab)<br />Signed-off-by: Darsh Kelaiya &lt;dkelaiya=
@cisco.com&gt;<br />---<br />...-prototypes-to-function-declarations.patch =
| 78 ++++---------------<br />.../rsync/files/CVE-2025-10158.patch | 36 ---=
------<br />.../rsync/files/determism.patch | 6 +-<br />.../rsync/files/mak=
efile-no-rebuild.patch | 6 +-<br />.../rsync/{rsync_3.4.1.bb =3D&gt; rsync_=
3.5.1.bb} | 4 +-<br />5 files changed, 23 insertions(+), 107 deletions(-)<b=
r />delete mode 100644 meta/recipes-devtools/rsync/files/CVE-2025-10158.pat=
ch<br />rename meta/recipes-devtools/rsync/{rsync_3.4.1.bb =3D&gt; rsync_3.=
5.1.bb} (95%)</blockquote>
Hello,<br /><br />I prefer we do not squash commits when cherry-picking fro=
m master:<br />* It is easier to compare with master and,<br />* if a bug t=
riggers in a user system with the update (which might be the<br />case here=
), bisecting through intermediate versions might help.<br /><br />Given the=
 near upcoming 6.0.5, I'll cherry-pick from master myself.<br /><br />Thank=
s! (and sorry that did not worked out)<br />-- <br />Yoann Congal<br />Smil=
e ECS</blockquote>
</div>
<div>Hi Yoann,<br /><br />Thanks for the update. Could you share the status=
 of the rsync upgrade for Scarthgap? Were you planning to take it up in the=
 next review cycle post yocto-v5.0.22 tag?<br /><br />I understood previous=
ly that you had planned to include the rsync upgrades for both Wrynose and =
Scarthgap in the upcoming release i.e v6.0.5 and 5.0.22. Please let me know=
 what is the status.<br /><br />Thanks,<br />Devansh</div>

--Jrosr5iS7hFOvo2vkwsF--
