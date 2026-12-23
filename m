Subject: Re: [blacksail][PATCH] epiphany: Fix for CVE-2026-18487
To: openembedded-core@lists.openembedded.org
From: "Parth Kansara" <parth.kansara@einfochips.com>
X-Originating-Location: Ghaziabad, Uttar Pradesh, IN (182.76.141.106)
X-Originating-Platform: Linux Firefox 161
User-Agent: GROUPS.IO Web Poster
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 23:38:20 -0800
References: <20261221104357.1356881-1-parth.kansara@einfochips.com> <DNQLEPZJV9XA.3TUHEW6LDC5ZG@smile.fr> <627753.1797946912724607881@lists.openembedded.org> <DNRELLGYRR2U.3F2W8W4DB0AAS@smile.fr>
In-Reply-To: <DNRELLGYRR2U.3F2W8W4DB0AAS@smile.fr>
Message-ID: <769878.1798011500576431237@lists.openembedded.org>
Content-Type: multipart/alternative; boundary="j3uNly8ECT3KA0AEQISU"
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 23 Dec 2026 07:38:22 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253584

--j3uNly8ECT3KA0AEQISU
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 22, 2026 at 10:01 PM, Yoann Congal wrote:

>=20
> On Tue Dec 22, 2026 at 2:41 PM CET, Parth Kansara via openembedded-core
> wrote:

>=20
> Hi Yoann,
>=20
> OE-Core master picked up the fix for CVE-2026-18487 with the Epiphany
> 51.0 upgrade ( c3390cf400 ) and now ships 51.3. The master CVE report
> still flags it, and the affected range published in NVD has no upper
> bound. OE-Core upgrade (
> https://git.openembedded.org/openembedded-core/commit/?id=3Dc3390cf4009b8=
d202184de68f0b2f25728ae16a8
>=20
> ) =C2=B7 GNOME 51.0 release notes. (
> https://download.gnome.org/sources/epiphany/51/epiphany-51.0.news ) i
> have already sent a NVD and CNA version range update request.

>=20
> Right, that looks correct, thanks for following up with NVD!
>=20
>=20
>> Blacksail still ships Epiphany 50.6 and needs the backport.
>> Yoann, could you review this patch for Blacksail based on the fix
>> already present in master ?
>=20
> I'd like to see this CVE marked as fixed on master first.
> Either you wait for NVD to update (prefered) and ping me when it
> happens, or, send a CVE_STATUS fix for master (but we'll have to wait
> for it merge first).
> On my side, I plan to reevaluate this patch in a few weeks on my next
> blacksail series (NVD might have updated by then).
>=20
> Regards,
> --
> Yoann Congal
> Smile

Hi Yoann,

i have sent the CVE status for the master as mention [1].

[1] https://lists.openembedded.org/g/openembedded-core/topic/122908119

Regards
Parth Kansara

--j3uNly8ECT3KA0AEQISU
Content-Type: text/html; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

<div>On Tue, Dec 22, 2026 at 10:01 PM, Yoann Congal wrote:</div>
<div>
<blockquote>On Tue Dec 22, 2026 at 2:41 PM CET, Parth Kansara via openembed=
ded-core wrote:</blockquote>
<blockquote>Hi Yoann,<br /><br />OE-Core master picked up the fix for CVE-2=
026-18487 with the Epiphany<br />51.0 upgrade ( c3390cf400 ) and now ships =
51.3. The master CVE report<br />still flags it, and the affected range pub=
lished in NVD has no upper<br />bound. OE-Core upgrade (<br /><a href=3D"ht=
tps://git.openembedded.org/openembedded-core/commit/?id=3Dc3390cf4009b8d202=
184de68f0b2f25728ae16a8" target=3D"_blank" rel=3D"noopener">https://git.ope=
nembedded.org/openembedded-core/commit/?id=3Dc3390cf4009b8d202184de68f0b2f2=
5728ae16a8</a><br />) &middot; GNOME 51.0 release notes. (<br /><a href=3D"=
https://download.gnome.org/sources/epiphany/51/epiphany-51.0.news" target=
=3D"_blank" rel=3D"noopener">https://download.gnome.org/sources/epiphany/51=
/epiphany-51.0.news</a> ) i<br />have already sent a NVD and CNA version ra=
nge update request.</blockquote>
<blockquote>Right, that looks correct, thanks for following up with NVD!<br=
 /><br />
<blockquote>Blacksail still ships Epiphany 50.6 and needs the backport. <br=
 />Yoann, could you review this patch for Blacksail based on the fix<br />a=
lready present in master ?</blockquote>
I'd like to see this CVE marked as fixed on master first.<br />Either you w=
ait for NVD to update (prefered) and ping me when it<br />happens, or, send=
 a CVE_STATUS fix for master (but we'll have to wait<br />for it merge firs=
t).<br />On my side, I plan to reevaluate this patch in a few weeks on my n=
ext<br />blacksail series (NVD might have updated by then).<br /><br />Rega=
rds,<br />-- <br />Yoann Congal<br />Smile</blockquote>
Hi Yoann,<br /><br /></div>
<div>i have sent the CVE status for the master as mention [1].</div>
<div>&nbsp;</div>
<div>[1] <a href=3D"https://lists.openembedded.org/g/openembedded-core/topi=
c/122908119" target=3D"_blank" rel=3D"noopener">https://lists.openembedded.=
org/g/openembedded-core/topic/122908119</a></div>
<div>&nbsp;</div>
<div>Regards</div>
<div>Parth Kansara</div>

--j3uNly8ECT3KA0AEQISU--
