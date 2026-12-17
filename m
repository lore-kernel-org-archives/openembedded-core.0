Subject: Re: [PATCH v2 3/3] cargo-c: keep host-kind dependency metadata out of target -C metadata
To: openembedded-core@lists.openembedded.org
From: "Dora, Sunil Kumar" <SunilKumar.Dora@windriver.com>
X-Originating-Location: Bengaluru, Karnataka, IN (106.51.219.69)
X-Originating-Platform: Windows Chrome 159
User-Agent: GROUPS.IO Web Poster
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 09:57:20 -0800
References: <20261210160420.2815602-1-sunilkumar.dora@windriver.com> <20261210160420.2815602-4-sunilkumar.dora@windriver.com> <DNKC5BSNSMLR.2N2VZZL5JS0W2@bootlin.com>
In-Reply-To: <DNKC5BSNSMLR.2N2VZZL5JS0W2@bootlin.com>
Message-ID: <582601.1797530240922685852@lists.openembedded.org>
Content-Type: multipart/alternative; boundary="uGvWbQ4DaeFdmxXFRgq7"
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 17 Dec 2026 17:57:25 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253229

--uGvWbQ4DaeFdmxXFRgq7
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 02:37 PM, Mathieu Dubois-Briand wrote:

>=20
> Can you have a look at the issue?

Hi Mathieu,

I went through #5567 and a few other master-next runs.

I could see the differences only in cargo's unit_id hashes in the OUT_DIR p=
ath and test binary names.
This series doesn't change the unit_id. It only changes the -C metadata has=
h used for symbol names.
Also, rpm-sequoia uses rust's own cargo and hence 3/3 doesn't come into the=
 picture here.

In #5567, the A build picked up librpm-sequoia from the shared sstate, whic=
h was built on an
aarch64 worker(it seems), whereas the B build was built on x86.

Since cargo's unit_id differs across these two host architectures, we see t=
his difference.
From what I could see, this happens only when an aarch64 worker populates t=
he sstate for a
given hash before an x86 worker does.

This is the same librpm-sequoia issue I mentioned in the cover letter.
I could see the same behaviour in reproducible-cross #15 on plain master as=
 well.

https://autobuilder.yoctoproject.org/valkyrie/#/builders/120/builds/15
https://valkyrie.yocto.io/pub/repro-fail/oe-reproducible-20261017-5aokhmt6/=
packages/diff-html/

So, I don't think this is caused by the current series.
I will take up the unit_id host dependency issue separately.

Thanks,
Sunil

--uGvWbQ4DaeFdmxXFRgq7
Content-Type: text/html; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

<div>On Mon, Dec 14, 2026 at 02:37 PM, Mathieu Dubois-Briand wrote:</div>
<div>
<blockquote>Can you have a look at the issue?</blockquote>
<br />Hi Mathieu,<br /><br />I went through #5567 and a few other master-ne=
xt runs.<br /><br />I could see the differences only in cargo's unit_id has=
hes in the OUT_DIR path and test binary names.&nbsp;<br />This series doesn=
't change the unit_id. It only changes the -C metadata hash used for symbol=
 names.&nbsp;<br />Also, rpm-sequoia uses rust's own cargo and hence 3/3 do=
esn't come into the picture here.<br /><br />In #5567, the A build picked u=
p librpm-sequoia from the shared sstate, which was built on an&nbsp;<br />a=
arch64 worker(it seems), whereas the B build was built on x86.&nbsp;<br /><=
br />Since cargo's unit_id differs across these two host architectures, we =
see this difference.<br />From what I could see, this happens only when an =
aarch64 worker populates the sstate for a&nbsp;<br />given hash before an x=
86 worker does.<br /><br />This is the same librpm-sequoia issue I mentione=
d in the cover letter.&nbsp;<br />I could see the same behaviour in reprodu=
cible-cross #15 on plain master as well.<br /><br />https://autobuilder.yoc=
toproject.org/valkyrie/#/builders/120/builds/15<br />https://valkyrie.yocto=
.io/pub/repro-fail/oe-reproducible-20261017-5aokhmt6/packages/diff-html/<br=
 /><br />So, I don't think this is caused by the current series.&nbsp;<br /=
>I will take up the unit_id host dependency issue separately.<br /><br /><b=
r />Thanks,<br />Sunil</div>

--uGvWbQ4DaeFdmxXFRgq7--
