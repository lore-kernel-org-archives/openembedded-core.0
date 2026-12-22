Subject: Re: [blacksail][PATCH] epiphany: Fix for CVE-2026-18487
To: openembedded-core@lists.openembedded.org
From: "Parth Kansara" <parth.kansara@einfochips.com>
X-Originating-Location: Ghaziabad, Uttar Pradesh, IN (182.76.141.106)
X-Originating-Platform: Linux Firefox 161
User-Agent: GROUPS.IO Web Poster
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 05:41:52 -0800
References: <20261221104357.1356881-1-parth.kansara@einfochips.com> <DNQLEPZJV9XA.3TUHEW6LDC5ZG@smile.fr>
In-Reply-To: <DNQLEPZJV9XA.3TUHEW6LDC5ZG@smile.fr>
Message-ID: <627753.1797946912724607881@lists.openembedded.org>
Content-Type: multipart/alternative; boundary="0YPVF4VLHYQWAuolPLdn"
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 22 Dec 2026 13:41:59 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253563

--0YPVF4VLHYQWAuolPLdn
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 21, 2026 at 11:09 PM, Yoann Congal wrote:

>=20
> On Mon Dec 21, 2026 at 11:43 AM CET, Parth Kansara via openembedded-core
> wrote:
>=20
>> Pick the patch from [1], also referenced in the NVD report [2].
>>=20
>> [1] https://gitlab.gnome.org/GNOME/epiphany/-/work_items/2897
>> [2] https://nvd.nist.gov/vuln/detail/CVE-2026-18487
>>=20
>> Signed-off-by: Parth Kansara <parth.kansara@einfochips.com>
>> ---
>> meta/recipes-gnome/epiphany/epiphany_50.6.bb | 1 +
>> .../epiphany/files/CVE-2026-18487.patch | 88 +++++++++++++++++++
>> 2 files changed, 89 insertions(+)
>> create mode 100644 meta/recipes-gnome/epiphany/files/CVE-2026-18487.patc=
h
>=20
> Hello,
>=20
> I think this CVE also apply to master, can you send it there do I can
> review this here?
>=20
> Regards,
> --
> Yoann Congal
> Smile ECS

Hi Yoann,

OE-Core master picked up the fix for CVE-2026-18487 with the Epiphany 51.0 =
upgrade ( c3390cf400 ) and now ships 51.3. The master CVE report still flag=
s it, and the affected range published in NVD has no upper bound. OE-Core u=
pgrade ( https://git.openembedded.org/openembedded-core/commit/?id=3Dc3390c=
f4009b8d202184de68f0b2f25728ae16a8 ) =C2=B7 GNOME 51.0 release notes. ( htt=
ps://download.gnome.org/sources/epiphany/51/epiphany-51.0.news ) i have alr=
eady sent a NVD and CNA version range update request.

Blacksail still ships Epiphany 50.6 and needs the backport. Yoann, could yo=
u review this patch for Blacksail based on the fix already present in maste=
r ?

Regards,

Parth Kansara

--0YPVF4VLHYQWAuolPLdn
Content-Type: text/html; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

<div>On Mon, Dec 21, 2026 at 11:09 PM, Yoann Congal wrote:</div>
<div>
<blockquote>On Mon Dec 21, 2026 at 11:43 AM CET, Parth Kansara via openembe=
dded-core wrote:<br />
<blockquote>Pick the patch from [1], also referenced in the NVD report [2].=
<br /><br />[1] <a href=3D"https://gitlab.gnome.org/GNOME/epiphany/-/work_i=
tems/2897" target=3D"_blank" rel=3D"noopener">https://gitlab.gnome.org/GNOM=
E/epiphany/-/work_items/2897</a><br />[2] <a href=3D"https://nvd.nist.gov/v=
uln/detail/CVE-2026-18487" target=3D"_blank" rel=3D"noopener">https://nvd.n=
ist.gov/vuln/detail/CVE-2026-18487</a><br /><br />Signed-off-by: Parth Kans=
ara &lt;parth.kansara@einfochips.com&gt;<br />---<br />meta/recipes-gnome/e=
piphany/epiphany_50.6.bb | 1 +<br />.../epiphany/files/CVE-2026-18487.patch=
 | 88 +++++++++++++++++++<br />2 files changed, 89 insertions(+)<br />creat=
e mode 100644 meta/recipes-gnome/epiphany/files/CVE-2026-18487.patch</block=
quote>
Hello,<br /><br />I think this CVE also apply to master, can you send it th=
ere do I can<br />review this here?<br /><br />Regards,<br />-- <br />Yoann=
 Congal<br />Smile ECS</blockquote>
</div>
<div>
<p>Hi Yoann,</p>
<p>OE-Core <code>master</code> picked up the fix for CVE-2026-18487 with th=
e Epiphany 51.0 upgrade (<code>c3390cf400</code>) and now ships 51.3. The m=
aster CVE report still flags it, and the affected range published in NVD ha=
s no upper bound. <a id=3D"menurdu" class=3D"fui-Link ___1q1shib f2hkw1w f3=
rmtva f1ewtqcl fyind8e f1k6fduh f1w7gpdv fk6fouc fjoy568 figsok6 f1s184ao f=
1mk8lai fnbmjn9 f1o700av f13mvf36 f1cmlufx f9n3di6 f1ids18y f1tx3yz7 f1deo8=
6v f1eh06m1 f1iescvh fhgqx19 f1olyrje f1p93eir f1nev41a f1h8hb77 f1lqvz6u f=
10aw75t fsle3fq f17ae5zn" title=3D"https://git.openembedded.org/openembedde=
d-core/commit/?id=3Dc3390cf4009b8d202184de68f0b2f25728ae16a8" href=3D"https=
://git.openembedded.org/openembedded-core/commit/?id=3Dc3390cf4009b8d202184=
de68f0b2f25728ae16a8" target=3D"_blank" rel=3D"noreferrer noopener" aria-la=
bel=3D"Link OE-Core upgrade">OE-Core upgrade</a> &middot; <a id=3D"menure1"=
 class=3D"fui-Link ___1q1shib f2hkw1w f3rmtva f1ewtqcl fyind8e f1k6fduh f1w=
7gpdv fk6fouc fjoy568 figsok6 f1s184ao f1mk8lai fnbmjn9 f1o700av f13mvf36 f=
1cmlufx f9n3di6 f1ids18y f1tx3yz7 f1deo86v f1eh06m1 f1iescvh fhgqx19 f1olyr=
je f1p93eir f1nev41a f1h8hb77 f1lqvz6u f10aw75t fsle3fq f17ae5zn" title=3D"=
https://download.gnome.org/sources/epiphany/51/epiphany-51.0.news" href=3D"=
https://download.gnome.org/sources/epiphany/51/epiphany-51.0.news" target=
=3D"_blank" rel=3D"noreferrer noopener" aria-label=3D"Link GNOME 51.0 relea=
se notes">GNOME 51.0 release notes. </a>i have already sent a NVD and CNA v=
ersion range update request.</p>
<p>Blacksail still ships Epiphany 50.6 and needs the backport. Yoann, could=
 you review this patch for Blacksail based on the fix already present in <c=
ode>master</code>?</p>
<p>&nbsp;</p>
<p>Regards,</p>
<p>Parth Kansara</p>
</div>

--0YPVF4VLHYQWAuolPLdn--
