Subject: Re: [PATCH] linux-firmware: upgrade 20261124 -> 20261224
To: openembedded-core@lists.openembedded.org
From: "Vivek Puar" <vpuar@qti.qualcomm.com>
X-Originating-Location: Hyderabad, Telangana, IN (163.116.219.120)
X-Originating-Platform: Windows Chrome 159
User-Agent: GROUPS.IO Web Poster
MIME-Version: 1.0
Date: Tue, 29 Dec 2026 09:59:56 -0800
References: <20261229060838.1038203-1-vpuar@qti.qualcomm.com> <kwlk5t2rlzmbylvljlub4n5uiyaw4pq34e7ximydv4m7o5t6cq@cv5434fjzrvv>
In-Reply-To: <kwlk5t2rlzmbylvljlub4n5uiyaw4pq34e7ximydv4m7o5t6cq@cv5434fjzrvv>
Message-ID: <1006466.1798567196847954490@lists.openembedded.org>
Content-Type: multipart/alternative; boundary="foaUIUVdOI4NnPpQLZNW"
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 29 Dec 2026 17:59:59 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253801

--foaUIUVdOI4NnPpQLZNW
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 29, 2026 at 08:40 PM, Dmitry Baryshkov wrote:

>=20
>=20
>> +LICENSE:${PN}-qca-qca6390 =3D "LicenseRef-Firmware-qcom"
>=20
> I stumbled upon this change (sorry). It is a separate fix fixing the
> issue in the recipe, which was wrong beforehand (there might be more, I
> didn't check). Could you please separate those into a separate commit
> since that commit should be backproted to the LTS branches.

Sure will update in a separate commit and send v2.

Regards,
Vivek

--foaUIUVdOI4NnPpQLZNW
Content-Type: text/html; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

<div>On Tue, Dec 29, 2026 at 08:40 PM, Dmitry Baryshkov wrote:</div>
<div>
<blockquote>
<blockquote>+LICENSE:${PN}-qca-qca6390 =3D "LicenseRef-Firmware-qcom"</bloc=
kquote>
I stumbled upon this change (sorry). It is a separate fix fixing the<br />i=
ssue in the recipe, which was wrong beforehand (there might be more, I<br /=
>didn't check). Could you please separate those into a separate commit<br /=
>since that commit should be backproted to the LTS branches.</blockquote>
Sure will update in a separate commit and send v2.</div>
<div>&nbsp;</div>
<div>Regards,</div>
<div>Vivek</div>

--foaUIUVdOI4NnPpQLZNW--
