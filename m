Subject: Re: [blacksail][PATCH] epiphany: Fix for CVE-2026-115683
To: openembedded-core@lists.openembedded.org
From: "Parth Kansara" <parth.kansara@einfochips.com>
X-Originating-Location: Ghaziabad, Uttar Pradesh, IN (182.76.141.106)
X-Originating-Platform: Linux Firefox 161
User-Agent: GROUPS.IO Web Poster
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 05:55:47 -0800
References: <20261221104002.1353905-1-parth.kansara@einfochips.com> <DNQKP1BWOJKG.3LNXVHPRR50MJ@smile.fr>
In-Reply-To: <DNQKP1BWOJKG.3LNXVHPRR50MJ@smile.fr>
Message-ID: <627753.1797947747216594915@lists.openembedded.org>
Content-Type: multipart/alternative; boundary="zdH7lpZk0LZUwvfCnb8K"
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 22 Dec 2026 13:55:50 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253565

--zdH7lpZk0LZUwvfCnb8K
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 21, 2026 at 10:35 PM, Yoann Congal wrote:

>=20
> On Mon Dec 21, 2026 at 11:40 AM CET, Parth Kansara via openembedded-core
> wrote:
>=20
>> Pick the patch from [1], also referenced in the NVD report [2].
>>=20
>> [1] https://gitlab.gnome.org/GNOME/epiphany/-/merge_requests/2245
>> [2] https://nvd.nist.gov/vuln/detail/CVE-2026-115683
>>=20
>> Signed-off-by: Parth Kansara <parth.kansara@einfochips.com>
>> ---
>> meta/recipes-gnome/epiphany/epiphany_50.6.bb | 2 +
>> .../epiphany/files/CVE-2026-115683_p1.patch | 260 ++++++++++++++++++
>> .../epiphany/files/CVE-2026-115683_p2.patch | 113 ++++++++
>> 3 files changed, 375 insertions(+)
>> create mode 100644
>> meta/recipes-gnome/epiphany/files/CVE-2026-115683_p1.patch
>> create mode 100644
>> meta/recipes-gnome/epiphany/files/CVE-2026-115683_p2.patch
>>=20
>> SRC_URI[archive.sha256sum] =3D
>> "458222a8694cfc914e7a2d6de9879067001a8d65e00a907d96112059c67ad446"
>> diff --git a/meta/recipes-gnome/epiphany/files/CVE-2026-115683_p2.patch
>> b/meta/recipes-gnome/epiphany/files/CVE-2026-115683_p2.patch
>> new file mode 100644
>> index 0000000000..7945fb60d0
>> --- /dev/null
>> +++ b/meta/recipes-gnome/epiphany/files/CVE-2026-115683_p2.patch
>> @@ -0,0 +1,113 @@
>> +From c10edb63c124e242798751fc8f15555ab34b0797 Mon Sep 17 00:00:00 2001
>> +From: Michael Catanzaro <mcatanzaro@gnome.org>
>> +Date: Thu, 22 Oct 2026 15:07:35 -0500
>> +Subject: [PATCH 2/2] web-view: remove unnecessary user_data parameter
>> +
>> +ephy_web_view_load_error_page() is not an async function. It does
>> +nothing with its user data parameter. There is nothing *to* be done wit=
h
>> +it. Accordingly, none of the callers pass anything. It's just a
>> +completely unused NULL pointer parameter, for no reason.
>> +
>> +CVE: CVE-2026-115683
>> +Upstream-Status: Backport [ https://github.com/GNOME/epiphany/commit/3a=
6b9216b75d913c496f5a81809382744cf46633
>> ]
>> +
>> +Part-of: < https://gitlab.gnome.org/GNOME/epiphany/-/merge_requests/224=
5 >
>>=20
>> +(cherry picked from commit 3a6b9216b75d913c496f5a81809382744cf46633)
>> +Signed-off-by: Parth Kansara <parth.kansara@einfochips.com>
>> +---
>> + embed/ephy-web-view.c | 14 ++++++--------
>> + embed/ephy-web-view.h | 3 +--
>> + src/ephy-session.c | 2 +-
>> + 3 files changed, 8 insertions(+), 11 deletions(-)
>=20
> Hello,
>=20
> _p2 is a cleanup, are you sure we need it to fix the CVE?
> FYI, as a rule, we don't do cleanups on stable.
>=20
> If we don't need _p2, can you send a v2 with this removed?
>=20
> Also, you sent multiple patches for epiphany in a row. Next time, please
> send these as a series (1/4, 2/4, ...) instead of individual patches,
> this is easier to manage.
>=20
> I'll hold this one for now and review the others.
>=20
> Thanks!
>=20
>=20
> --
> Yoann Congal
> Smile ECS

Hi Yoann,

I have sent a v2 patch with the cleanup patch (_p2) removed, as suggested. =
Please find it here: [1].

I'll make sure to send related patches as a series in the future.

Thanks for your feedback.

Best regards,
Parth Kansara

[1] https://lists.openembedded.org/g/openembedded-core/message/253564

--zdH7lpZk0LZUwvfCnb8K
Content-Type: text/html; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

<div>On Mon, Dec 21, 2026 at 10:35 PM, Yoann Congal wrote:</div>
<div>
<blockquote>On Mon Dec 21, 2026 at 11:40 AM CET, Parth Kansara via openembe=
dded-core wrote:<br />
<blockquote>Pick the patch from [1], also referenced in the NVD report [2].=
<br /><br />[1] <a href=3D"https://gitlab.gnome.org/GNOME/epiphany/-/merge_=
requests/2245" target=3D"_blank" rel=3D"noopener">https://gitlab.gnome.org/=
GNOME/epiphany/-/merge_requests/2245</a><br />[2] <a href=3D"https://nvd.ni=
st.gov/vuln/detail/CVE-2026-115683" target=3D"_blank" rel=3D"noopener">http=
s://nvd.nist.gov/vuln/detail/CVE-2026-115683</a><br /><br />Signed-off-by: =
Parth Kansara &lt;parth.kansara@einfochips.com&gt;<br />---<br />meta/recip=
es-gnome/epiphany/epiphany_50.6.bb | 2 +<br />.../epiphany/files/CVE-2026-1=
15683_p1.patch | 260 ++++++++++++++++++<br />.../epiphany/files/CVE-2026-11=
5683_p2.patch | 113 ++++++++<br />3 files changed, 375 insertions(+)<br />c=
reate mode 100644 meta/recipes-gnome/epiphany/files/CVE-2026-115683_p1.patc=
h<br />create mode 100644 meta/recipes-gnome/epiphany/files/CVE-2026-115683=
_p2.patch<br /><br />SRC_URI[archive.sha256sum] =3D "458222a8694cfc914e7a2d=
6de9879067001a8d65e00a907d96112059c67ad446"<br />diff --git a/meta/recipes-=
gnome/epiphany/files/CVE-2026-115683_p2.patch b/meta/recipes-gnome/epiphany=
/files/CVE-2026-115683_p2.patch<br />new file mode 100644<br />index 000000=
0000..7945fb60d0<br />--- /dev/null<br />+++ b/meta/recipes-gnome/epiphany/=
files/CVE-2026-115683_p2.patch<br />@@ -0,0 +1,113 @@<br />+From c10edb63c1=
24e242798751fc8f15555ab34b0797 Mon Sep 17 00:00:00 2001<br />+From: Michael=
 Catanzaro &lt;mcatanzaro@gnome.org&gt;<br />+Date: Thu, 22 Oct 2026 15:07:=
35 -0500<br />+Subject: [PATCH 2/2] web-view: remove unnecessary user_data =
parameter<br />+<br />+ephy_web_view_load_error_page() is not an async func=
tion. It does<br />+nothing with its user data parameter. There is nothing =
*to* be done with<br />+it. Accordingly, none of the callers pass anything.=
 It's just a<br />+completely unused NULL pointer parameter, for no reason.=
<br />+<br />+CVE: CVE-2026-115683<br />+Upstream-Status: Backport [<a href=
=3D"https://github.com/GNOME/epiphany/commit/3a6b9216b75d913c496f5a81809382=
744cf46633" target=3D"_blank" rel=3D"noopener">https://github.com/GNOME/epi=
phany/commit/3a6b9216b75d913c496f5a81809382744cf46633</a>]<br />+<br />+Par=
t-of: &lt;<a href=3D"https://gitlab.gnome.org/GNOME/epiphany/-/merge_reques=
ts/2245" target=3D"_blank" rel=3D"noopener">https://gitlab.gnome.org/GNOME/=
epiphany/-/merge_requests/2245</a>&gt;<br />+(cherry picked from commit 3a6=
b9216b75d913c496f5a81809382744cf46633)<br />+Signed-off-by: Parth Kansara &=
lt;parth.kansara@einfochips.com&gt;<br />+---<br />+ embed/ephy-web-view.c =
| 14 ++++++--------<br />+ embed/ephy-web-view.h | 3 +--<br />+ src/ephy-se=
ssion.c | 2 +-<br />+ 3 files changed, 8 insertions(+), 11 deletions(-)</bl=
ockquote>
Hello,<br /><br />_p2 is a cleanup, are you sure we need it to fix the CVE?=
<br />FYI, as a rule, we don't do cleanups on stable.<br /><br />If we don'=
t need _p2, can you send a v2 with this removed?<br /><br />Also, you sent =
multiple patches for epiphany in a row. Next time, please<br />send these a=
s a series (1/4, 2/4, ...) instead of individual patches,<br />this is easi=
er to manage.<br /><br />I'll hold this one for now and review the others.<=
br /><br />Thanks!<br /><br /><br />-- <br />Yoann Congal<br />Smile ECS</b=
lockquote>
</div>
<div>&nbsp;</div>
<div>Hi Yoann,<br /><br />I have sent a v2 patch with the cleanup patch (_p=
2) removed, as suggested. Please find it here: [1].<br /><br />I'll make su=
re to send related patches as a series in the future.<br /><br />Thanks for=
 your feedback.<br /><br />Best regards,<br />Parth Kansara<br /><br />[1] =
https://lists.openembedded.org/g/openembedded-core/message/253564</div>

--zdH7lpZk0LZUwvfCnb8K--
