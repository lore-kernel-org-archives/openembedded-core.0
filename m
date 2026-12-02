Subject: Re: [wrynose][PATCH] acl: upgrade 2.3.2 -> 2.4.0
To: openembedded-core@lists.openembedded.org
From: "Darsh Kelaiya -X (dkelaiya - E INFOCHIPS PRIVATE LIMITED at Cisco)" <dkelaiya@cisco.com>
X-Originating-Location: Mumbai, Maharashtra, IN (151.186.177.21)
X-Originating-Platform: Windows Edge 158
User-Agent: GROUPS.IO Web Poster
MIME-Version: 1.0
Date: Tue, 01 Dec 2026 22:56:35 -0800
References: <20261124073557.219159-1-dkelaiya@cisco.com> <DN3ANW1PYB7F.3UQIXBSJZ4JOK@smile.fr>
In-Reply-To: <DN3ANW1PYB7F.3UQIXBSJZ4JOK@smile.fr>
Message-ID: <1457096.1796194595899983426@lists.openembedded.org>
Content-Type: multipart/alternative; boundary="ZloYsYuGlRQtqvEUypQr"
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 02 Dec 2026 06:56:40 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251784

--ZloYsYuGlRQtqvEUypQr
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

Hi Yoann,

I've sent the acl upgrade and ptest correction along with the cover letter:

https://lists.openembedded.org/g/openembedded-core/message/251782

I'll send the ptest patch for Blacksail as soon as possible.

Thanks,
Darsh

On Tue, Nov 24, 2026 at 01:52 PM, Yoann Congal wrote:

>=20
> On Tue Nov 24, 2026 at 8:35 AM CET, Darsh Kelaiya -X (dkelaiya - E
> INFOCHIPS PRIVATE LIMITED at Cisco) via openembedded-core wrote:
>=20
>> From: Alexander Kanavin <alex@linutronix.de>
>>=20
>> Backport a patch to tar to avoid name clashes.
>>=20
>> Signed-off-by: Alexander Kanavin <alex@linutronix.de>
>> Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
>> (cherry picked from commit 2830d1319eec866947f4fa4a1ac16e2ea6584be5)
>> Signed-off-by: Darsh Kelaiya <dkelaiya@cisco.com>
>> ---
>> ...0001-Avoid-acl_-prefix-for-functions.patch | 90 +++++++++++++++++++
>> meta/recipes-extended/tar/tar_1.35.bb | 22 ++---
>> ...t_uid-fix-memory-wasting-loop-if-use.patch | 49 ----------
>> ...isc.test-Don-t-mix-stdout-and-stderr.patch | 35 --------
>> .../attr/{acl_2.3.2.bb =3D> acl_2.4.0.bb} | 4 +-
>> 5 files changed, 102 insertions(+), 98 deletions(-)
>> create mode 100644
>> meta/recipes-extended/tar/tar/0001-Avoid-acl_-prefix-for-functions.patch
>> delete mode 100644
>> meta/recipes-support/attr/acl/0001-libmisc-__acl_get_uid-fix-memory-wast=
ing-loop-if-use.patch
>>=20
>> delete mode 100644
>> meta/recipes-support/attr/acl/0001-test-misc.test-Don-t-mix-stdout-and-s=
tderr.patch
>>=20
>> rename meta/recipes-support/attr/{acl_2.3.2.bb =3D> acl_2.4.0.bb} (90%)
>=20
> Hello,
>=20
> This upgrade would be an exception to the usual rule to simplify CVE
> patching. It needs more justification that a simple cherry-pick from
> master. I expect to see:
> - An analysis of the changelog highlighting changes outside of our usual
> policy and their consequences to our user's code.
> - A link to the CVE backport attempt that lead to this upgrade
> suggestion.
>=20
> This is a bit of work but we need those info to defend the exception to
> the rule.
>=20
> Regards,
> --
> Yoann Congal
> Smile ECS

--ZloYsYuGlRQtqvEUypQr
Content-Type: text/html; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

<div>Hi Yoann,<br /><br />I've sent the acl upgrade and ptest correction al=
ong with the cover letter:<br /><br /><a href=3D"https://lists.openembedded=
.org/g/openembedded-core/message/251782" target=3D"_blank" rel=3D"noopener"=
>https://lists.openembedded.org/g/openembedded-core/message/251782</a>&nbsp=
;<br /><br />I'll send the ptest patch for Blacksail as soon as possible.<b=
r /><br />Thanks,<br />Darsh&nbsp;</div>
<div>&nbsp;</div>
<div>On Tue, Nov 24, 2026 at 01:52 PM, Yoann Congal wrote:</div>
<div>
<blockquote>On Tue Nov 24, 2026 at 8:35 AM CET, Darsh Kelaiya -X (dkelaiya =
- E INFOCHIPS PRIVATE LIMITED at Cisco) via openembedded-core wrote:<br />
<blockquote>From: Alexander Kanavin &lt;alex@linutronix.de&gt;<br /><br />B=
ackport a patch to tar to avoid name clashes.<br /><br />Signed-off-by: Ale=
xander Kanavin &lt;alex@linutronix.de&gt;<br />Signed-off-by: Richard Purdi=
e &lt;richard.purdie@linuxfoundation.org&gt;<br />(cherry picked from commi=
t 2830d1319eec866947f4fa4a1ac16e2ea6584be5)<br />Signed-off-by: Darsh Kelai=
ya &lt;dkelaiya@cisco.com&gt;<br />---<br />...0001-Avoid-acl_-prefix-for-f=
unctions.patch | 90 +++++++++++++++++++<br />meta/recipes-extended/tar/tar_=
1.35.bb | 22 ++---<br />...t_uid-fix-memory-wasting-loop-if-use.patch | 49 =
----------<br />...isc.test-Don-t-mix-stdout-and-stderr.patch | 35 --------=
<br />.../attr/{acl_2.3.2.bb =3D&gt; acl_2.4.0.bb} | 4 +-<br />5 files chan=
ged, 102 insertions(+), 98 deletions(-)<br />create mode 100644 meta/recipe=
s-extended/tar/tar/0001-Avoid-acl_-prefix-for-functions.patch<br />delete m=
ode 100644 meta/recipes-support/attr/acl/0001-libmisc-__acl_get_uid-fix-mem=
ory-wasting-loop-if-use.patch<br />delete mode 100644 meta/recipes-support/=
attr/acl/0001-test-misc.test-Don-t-mix-stdout-and-stderr.patch<br />rename =
meta/recipes-support/attr/{acl_2.3.2.bb =3D&gt; acl_2.4.0.bb} (90%)</blockq=
uote>
Hello,<br /><br />This upgrade would be an exception to the usual rule to s=
implify CVE<br />patching. It needs more justification that a simple cherry=
-pick from<br />master. I expect to see:<br />- An analysis of the changelo=
g highlighting changes outside of our usual<br />policy and their consequen=
ces to our user's code.<br />- A link to the CVE backport attempt that lead=
 to this upgrade<br />suggestion.<br /><br />This is a bit of work but we n=
eed those info to defend the exception to<br />the rule.<br /><br />Regards=
,<br />-- <br />Yoann Congal<br />Smile ECS</blockquote>
</div>

--ZloYsYuGlRQtqvEUypQr--
