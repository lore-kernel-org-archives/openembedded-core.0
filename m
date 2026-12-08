Subject: Re: [wrynose][PATCH v2 2/5] curl: fix CVE-2026-11564
To: openembedded-core@lists.openembedded.org
From: "Darsh Kelaiya -X (dkelaiya - E INFOCHIPS PRIVATE LIMITED at Cisco)" <dkelaiya@cisco.com>
X-Originating-Location: Mumbai, Maharashtra, IN (151.186.177.83)
X-Originating-Platform: Windows Edge 158
User-Agent: GROUPS.IO Web Poster
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 01:38:33 -0800
References: <20261023093331.1886272-1-dkelaiya@cisco.com> <20261023093331.1886272-3-dkelaiya@cisco.com> <DMWR7AJXCNJ1.105TD3KM0QL29@smile.fr> <DMXE5AL1MFRL.SJ70FR1E8XH2@pbarker.dev>
In-Reply-To: <DMXE5AL1MFRL.SJ70FR1E8XH2@pbarker.dev>
Message-ID: <156113.1796722713137713507@lists.openembedded.org>
Content-Type: multipart/alternative; boundary="iKmiMVLx1ukKpTpQxaQt"
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 08 Dec 2026 09:38:34 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252252

--iKmiMVLx1ukKpTpQxaQt
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

Hi Paul, Yoann,

You are right that the absence of Curl_peer_equal() in 8.19.0
did not justify dropping the initial-origin restriction.

V3 [1] backports that restriction using an owned snapshot of the
original URL's scheme, host, effective port and IPv6 zone/scope.
Client certificates, keys, SRP credentials, pinned keys and
automatic client-certificate selection are now gated on that
origin. It also includes the upstream zone-comparison and
HTTP/2 pushed-handle corrections.

The native CA choice is recalculated for each transfer from
the saved options, so a later custom CA choice does not retain
the earlier native-store setting. I ran curl ptest with v3 and
confirmed that unit3303 passed. I have not run an end-to-end
Native CA handshake on Windows or macOS.

Backporting the origin restriction does not make the CVE fix
apply verbatim: this 8.19.0 adaptation retains vtls.c instead
of the newer vtls_config.c layout. Both changes therefore
need the documented backport adjustments.

[1] https://lists.openembedded.org/g/openembedded-core/message/252250

Regards,
Darsh

On Tue, Nov 17, 2026 at 03:20 PM, Paul Barker wrote:

>=20
> Hi Darsh,
>=20
> I'm following up on what Yoann has already said and adding some comments
> of my own here.
>=20
> On Mon Nov 16, 2026 at 3:51 PM GMT, Yoann Congal wrote:
>=20
>> On Fri Oct 23, 2026 at 11:33 AM CEST, Darsh Kelaiya -X (dkelaiya - E
>> INFOCHIPS PRIVATE LIMITED at Cisco) wrote:
>>=20
>>> From: Darsh Kelaiya <dkelaiya@cisco.com>
>>>=20
>>> This patch applies the upstream fix as referenced in [2],
>>> using the commit shown in [1].
>>>=20
>>> Retain the curl 8.19.0 option-completion API and existing opt-in
>>> automatic client certificate behavior. Reset native CA options per
>>> transfer without adding the newer initial-origin restriction.
>>>=20
>>> [1] https://github.com/curl/curl/commit/d69bfad3fa3daf5e72331f687066760=
7828d5891
>>>=20
>>> [2] https://curl.se/docs/CVE-2026-11564.html
>>>=20
>>> Signed-off-by: Darsh Kelaiya <dkelaiya@cisco.com>
>>> ---
>>> Changes in v2:
>>> - Clarify that Schannel selection remains opt-in and disabled by
>>> default, preserving the existing CURLSSLOPT_AUTO_CLIENT_CERT flag.
>>> - Document the per-transfer native-CA reset and omitted newer
>>> initial-origin restriction. Schannel redirect behavior has not been
>>> runtime tested.
>>> ---
>>> .../curl/curl/CVE-2026-11564.patch | 139 ++++++++++++++++++
>>> meta/recipes-support/curl/curl_8.19.0.bb | 1 +
>>> 2 files changed, 140 insertions(+)
>>> create mode 100644 meta/recipes-support/curl/curl/CVE-2026-11564.patch
>>>=20
>>> diff --git a/meta/recipes-support/curl/curl/CVE-2026-11564.patch
>>> b/meta/recipes-support/curl/curl/CVE-2026-11564.patch
>>> new file mode 100644
>>> index 0000000000..86f0181630
>>> --- /dev/null
>>> +++ b/meta/recipes-support/curl/curl/CVE-2026-11564.patch
>>> @@ -0,0 +1,139 @@
>>> +From d69bfad3fa3daf5e72331f6870667607828d5891 Mon Sep 17 00:00:00 2001
>>> +From: Stefan Eissing <stefan@eissing.org>
>>> +Date: Mon, 8 Jun 2026 10:11:30 +0200
>>> +Subject: [PATCH] ssl native_ca_store: always reinit
>>> +
>>> +Add bit `native_ca_store_opt` to keep the setting of
>>> +CURLOPT_(PROXY_)SSL_OPTIONS and use that to calculate every easy
>>> +transfer if a native CA store shall be used or not.
>>> +
>>> +This avoids `native_ca_store` getting stuck on TRUE after being set
>>> +once.
>>> +
>>> +Closes #21902
>>> +
>>> +CVE: CVE-2026-11564
>>> +Upstream-Status: Backport [ https://github.com/curl/curl/commit/d69bfa=
d3fa3daf5e72331f6870667607828d5891
>>> ]
>>> +
>>> +Backport Changes:
>>> +- Applied the option-completion helper to lib/vtls/vtls.c because curl
>>> + 8.19.0 does not have lib/vtls/vtls_config.c.
>>=20
>>=20
>=20
> The vtls_config.c file was added by the commit you link to below. It's
> commit message is:
>=20
> When a transfer goes against another origin than the initial one, do not
> add the following to the ssl configuration: client cert, client key, srp
> user/pass, pinned key.
>=20
> That seems like a fix worth having. The diff is large, but hopefully
> most of it is moving code around rather than fully re-writing it.
>=20
> If that commit is backported as well, does the upstream patch for this
> CVE apply cleanly?
>=20
>=20
>>=20
>>> +- Kept auto_client_cert derived from CURLSSLOPT_AUTO_CLIENT_CERT, as
>>> + in the old set_ssl_options(). This preserves the existing Schannel
>>> + opt-in behavior; automatic selection remains disabled by default.
>>> +- Omitted the initial-origin restriction from the newer origin-aware
>>> + configuration, introduced by [1].
>>> + Curl 8.19.0 has no equivalent origin state. This backport resets
>>> + native CA options per transfer without adding that restriction.
>>=20
>>=20
>=20
> How has this been tested? Have you confirmed that this still resolves
> the vulnerability?
>=20
> Some judgement needs to be exercised when making changes to upstream
> security patches as part of the backporting process. You need to explain
> and justify the decisions, not just rely on the stable maintainer to
> figure it out.
>=20
> A simple change doesn't need much explanation, but one that may affect
> the security properties does. "Simple" in this case doesn't mean small.
>=20
>=20
>>=20
>>> +
>>> +[1] https://github.com/curl/curl/commit/d3391229b0a0eb04f1ffe85f1483a8=
90c5e00009
>>>=20
>>> +
>>> +(cherry picked from commit d69bfad3fa3daf5e72331f6870667607828d5891)
>>> +Signed-off-by: Darsh Kelaiya <dkelaiya@cisco.com>
>>> +---
>>> + lib/doh.c | 3 ++-
>>> + lib/setopt.c | 20 ++------------------
>>> + lib/vtls/vtls.c | 21 +++++++++++++++++++++
>>> + 3 files changed, 25 insertions(+), 19 deletions(-)
>>> +
>>> +diff --git a/lib/vtls/vtls.c b/lib/vtls/vtls.c
>>> +index 6dcc67d..35cb4f0 100644
>>> +--- a/lib/vtls/vtls.c
>>> ++++ b/lib/vtls/vtls.c
>>> +@@ -306,6 +306,22 @@ static void free_primary_ssl_config(struct
>>> ssl_primary_config *sslc)
>>> + #endif
>>> + }
>>> +
>>> ++static void ssl_easy_config_compl_options(struct ssl_config_data *ssl=
c)
>>> ++{
>>> ++ uint8_t options =3D sslc->primary.ssl_options;
>>> ++ /* If set via CURLOPT_(PROXY_)SSL_OPTIONS, we definitely use it.
>>> ++ * If not, we switch it on for supported backends if no custom
>>> ++ * ca settings exist. */
>>> ++ sslc->native_ca_store =3D !!(options & CURLSSLOPT_NATIVE_CA);
>>> ++ sslc->enable_beast =3D !!(options & CURLSSLOPT_ALLOW_BEAST);
>>> ++ sslc->no_partialchain =3D !!(options & CURLSSLOPT_NO_PARTIALCHAIN);
>>> ++ sslc->no_revoke =3D !!(options & CURLSSLOPT_NO_REVOKE);
>>> ++ sslc->revoke_best_effort =3D !!(options & CURLSSLOPT_REVOKE_BEST_EFF=
ORT);
>>>=20
>>> ++ sslc->earlydata =3D !!(options & CURLSSLOPT_EARLYDATA);
>>> ++
>>> ++ sslc->auto_client_cert =3D !!(options & CURLSSLOPT_AUTO_CLIENT_CERT)=
;
>>=20
>> I'm sorry, I'm still not conviced that this change from upstream patch
>> is safe:
>> -+ sslc->auto_client_cert =3D Curl_peer_equal(origin, initial_origin) &&
>> -+ !!(options & CURLSSLOPT_AUTO_CLIENT_CERT);
>> ++ sslc->auto_client_cert =3D !!(options & CURLSSLOPT_AUTO_CLIENT_CERT);
>>=20
>> The fact that the function is not available is not reason enough to just
>> omit the call. If the function is simple, maybe inline it?
>>=20
>>=20
>>> ++}
>>> ++
>>> + CURLcode Curl_ssl_easy_config_complete(struct Curl_easy *data)
>>> + {
>>> + struct ssl_config_data *sslc =3D &data->set.ssl;
>>=20
>>=20
>=20
> Best regards,
>=20
> --
> Paul Barker

--iKmiMVLx1ukKpTpQxaQt
Content-Type: text/html; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

<div>Hi Paul, Yoann,<br /><br />You are right that the absence of Curl_peer=
_equal() in 8.19.0<br />did not justify dropping the initial-origin restric=
tion.<br /><br />V3 [1] backports that restriction using an owned snapshot =
of the<br />original URL's scheme, host, effective port and IPv6 zone/scope=
.<br />Client certificates, keys, SRP credentials, pinned keys and<br />aut=
omatic client-certificate selection are now gated on that<br />origin. It a=
lso includes the upstream zone-comparison and<br />HTTP/2 pushed-handle cor=
rections.<br /><br />The native CA choice is recalculated for each transfer=
 from<br />the saved options, so a later custom CA choice does not retain<b=
r />the earlier native-store setting. I ran curl ptest with v3 and<br />con=
firmed that unit3303 passed. I have not run an end-to-end<br />Native CA ha=
ndshake on Windows or macOS.<br /><br />Backporting the origin restriction =
does not make the CVE fix<br />apply verbatim: this 8.19.0 adaptation retai=
ns vtls.c instead<br />of the newer vtls_config.c layout. Both changes ther=
efore<br />need the documented backport adjustments.</div>
<div>&nbsp;</div>
<div>[1] <a href=3D"https://lists.openembedded.org/g/openembedded-core/mess=
age/252250" target=3D"_blank" rel=3D"noopener">https://lists.openembedded.o=
rg/g/openembedded-core/message/252250</a>&nbsp;<br /><br />Regards,<br />Da=
rsh</div>
<div>&nbsp;</div>
<div>On Tue, Nov 17, 2026 at 03:20 PM, Paul Barker wrote:</div>
<div>
<blockquote>Hi Darsh,<br /><br />I'm following up on what Yoann has already=
 said and adding some comments<br />of my own here.<br /><br />On Mon Nov 1=
6, 2026 at 3:51 PM GMT, Yoann Congal wrote:<br />
<blockquote>On Fri Oct 23, 2026 at 11:33 AM CEST, Darsh Kelaiya -X (dkelaiy=
a - E INFOCHIPS PRIVATE LIMITED at Cisco) wrote:<br />
<blockquote>From: Darsh Kelaiya &lt;dkelaiya@cisco.com&gt;<br /><br />This =
patch applies the upstream fix as referenced in [2],<br />using the commit =
shown in [1].<br /><br />Retain the curl 8.19.0 option-completion API and e=
xisting opt-in<br />automatic client certificate behavior. Reset native CA =
options per<br />transfer without adding the newer initial-origin restricti=
on.<br /><br />[1] <a href=3D"https://github.com/curl/curl/commit/d69bfad3f=
a3daf5e72331f6870667607828d5891" target=3D"_blank" rel=3D"noopener">https:/=
/github.com/curl/curl/commit/d69bfad3fa3daf5e72331f6870667607828d5891</a><b=
r />[2] <a href=3D"https://curl.se/docs/CVE-2026-11564.html" target=3D"_bla=
nk" rel=3D"noopener">https://curl.se/docs/CVE-2026-11564.html</a><br /><br =
/>Signed-off-by: Darsh Kelaiya &lt;dkelaiya@cisco.com&gt;<br />---<br />Cha=
nges in v2:<br />- Clarify that Schannel selection remains opt-in and disab=
led by<br />default, preserving the existing CURLSSLOPT_AUTO_CLIENT_CERT fl=
ag.<br />- Document the per-transfer native-CA reset and omitted newer<br /=
>initial-origin restriction. Schannel redirect behavior has not been<br />r=
untime tested.<br />---<br />.../curl/curl/CVE-2026-11564.patch | 139 +++++=
+++++++++++++<br />meta/recipes-support/curl/curl_8.19.0.bb | 1 +<br />2 fi=
les changed, 140 insertions(+)<br />create mode 100644 meta/recipes-support=
/curl/curl/CVE-2026-11564.patch<br /><br />diff --git a/meta/recipes-suppor=
t/curl/curl/CVE-2026-11564.patch b/meta/recipes-support/curl/curl/CVE-2026-=
11564.patch<br />new file mode 100644<br />index 0000000000..86f0181630<br =
/>--- /dev/null<br />+++ b/meta/recipes-support/curl/curl/CVE-2026-11564.pa=
tch<br />@@ -0,0 +1,139 @@<br />+From d69bfad3fa3daf5e72331f6870667607828d5=
891 Mon Sep 17 00:00:00 2001<br />+From: Stefan Eissing &lt;stefan@eissing.=
org&gt;<br />+Date: Mon, 8 Jun 2026 10:11:30 +0200<br />+Subject: [PATCH] s=
sl native_ca_store: always reinit<br />+<br />+Add bit `native_ca_store_opt=
` to keep the setting of<br />+CURLOPT_(PROXY_)SSL_OPTIONS and use that to =
calculate every easy<br />+transfer if a native CA store shall be used or n=
ot.<br />+<br />+This avoids `native_ca_store` getting stuck on TRUE after =
being set<br />+once.<br />+<br />+Closes #21902<br />+<br />+CVE: CVE-2026=
-11564<br />+Upstream-Status: Backport [<a href=3D"https://github.com/curl/=
curl/commit/d69bfad3fa3daf5e72331f6870667607828d5891" target=3D"_blank" rel=
=3D"noopener">https://github.com/curl/curl/commit/d69bfad3fa3daf5e72331f687=
0667607828d5891</a>]<br />+<br />+Backport Changes:<br />+- Applied the opt=
ion-completion helper to lib/vtls/vtls.c because curl<br />+ 8.19.0 does no=
t have lib/vtls/vtls_config.c.</blockquote>
</blockquote>
The vtls_config.c file was added by the commit you link to below. It's<br /=
>commit message is:<br /><br />When a transfer goes against another origin =
than the initial one, do not<br />add the following to the ssl configuratio=
n: client cert, client key, srp<br />user/pass, pinned key.<br /><br />That=
 seems like a fix worth having. The diff is large, but hopefully<br />most =
of it is moving code around rather than fully re-writing it.<br /><br />If =
that commit is backported as well, does the upstream patch for this<br />CV=
E apply cleanly?<br /><br />
<blockquote>
<blockquote>+- Kept auto_client_cert derived from CURLSSLOPT_AUTO_CLIENT_CE=
RT, as<br />+ in the old set_ssl_options(). This preserves the existing Sch=
annel<br />+ opt-in behavior; automatic selection remains disabled by defau=
lt.<br />+- Omitted the initial-origin restriction from the newer origin-aw=
are<br />+ configuration, introduced by [1].<br />+ Curl 8.19.0 has no equi=
valent origin state. This backport resets<br />+ native CA options per tran=
sfer without adding that restriction.</blockquote>
</blockquote>
How has this been tested? Have you confirmed that this still resolves<br />=
the vulnerability?<br /><br />Some judgement needs to be exercised when mak=
ing changes to upstream<br />security patches as part of the backporting pr=
ocess. You need to explain<br />and justify the decisions, not just rely on=
 the stable maintainer to<br />figure it out.<br /><br />A simple change do=
esn't need much explanation, but one that may affect<br />the security prop=
erties does. "Simple" in this case doesn't mean small.<br /><br />
<blockquote>
<blockquote>+<br />+[1] <a href=3D"https://github.com/curl/curl/commit/d339=
1229b0a0eb04f1ffe85f1483a890c5e00009" target=3D"_blank" rel=3D"noopener">ht=
tps://github.com/curl/curl/commit/d3391229b0a0eb04f1ffe85f1483a890c5e00009<=
/a><br />+<br />+(cherry picked from commit d69bfad3fa3daf5e72331f687066760=
7828d5891)<br />+Signed-off-by: Darsh Kelaiya &lt;dkelaiya@cisco.com&gt;<br=
 />+---<br />+ lib/doh.c | 3 ++-<br />+ lib/setopt.c | 20 ++---------------=
---<br />+ lib/vtls/vtls.c | 21 +++++++++++++++++++++<br />+ 3 files change=
d, 25 insertions(+), 19 deletions(-)<br />+<br />+diff --git a/lib/vtls/vtl=
s.c b/lib/vtls/vtls.c<br />+index 6dcc67d..35cb4f0 100644<br />+--- a/lib/v=
tls/vtls.c<br />++++ b/lib/vtls/vtls.c<br />+@@ -306,6 +306,22 @@ static vo=
id free_primary_ssl_config(struct ssl_primary_config *sslc)<br />+ #endif<b=
r />+ }<br />+ <br />++static void ssl_easy_config_compl_options(struct ssl=
_config_data *sslc)<br />++{<br />++ uint8_t options =3D sslc-&gt;primary.s=
sl_options;<br />++ /* If set via CURLOPT_(PROXY_)SSL_OPTIONS, we definitel=
y use it.<br />++ * If not, we switch it on for supported backends if no cu=
stom<br />++ * ca settings exist. */<br />++ sslc-&gt;native_ca_store =3D !=
!(options &amp; CURLSSLOPT_NATIVE_CA);<br />++ sslc-&gt;enable_beast =3D !!=
(options &amp; CURLSSLOPT_ALLOW_BEAST);<br />++ sslc-&gt;no_partialchain =
=3D !!(options &amp; CURLSSLOPT_NO_PARTIALCHAIN);<br />++ sslc-&gt;no_revok=
e =3D !!(options &amp; CURLSSLOPT_NO_REVOKE);<br />++ sslc-&gt;revoke_best_=
effort =3D !!(options &amp; CURLSSLOPT_REVOKE_BEST_EFFORT);<br />++ sslc-&g=
t;earlydata =3D !!(options &amp; CURLSSLOPT_EARLYDATA);<br />++<br />++ ssl=
c-&gt;auto_client_cert =3D !!(options &amp; CURLSSLOPT_AUTO_CLIENT_CERT);</=
blockquote>
I'm sorry, I'm still not conviced that this change from upstream patch<br /=
>is safe:<br />-+ sslc-&gt;auto_client_cert =3D Curl_peer_equal(origin, ini=
tial_origin) &amp;&amp;<br />-+ !!(options &amp; CURLSSLOPT_AUTO_CLIENT_CER=
T);<br />++ sslc-&gt;auto_client_cert =3D !!(options &amp; CURLSSLOPT_AUTO_=
CLIENT_CERT);<br /><br />The fact that the function is not available is not=
 reason enough to just<br />omit the call. If the function is simple, maybe=
 inline it?<br /><br />
<blockquote>++}<br />++<br />+ CURLcode Curl_ssl_easy_config_complete(struc=
t Curl_easy *data)<br />+ {<br />+ struct ssl_config_data *sslc =3D &amp;da=
ta-&gt;set.ssl;</blockquote>
</blockquote>
Best regards,<br /><br />-- <br />Paul Barker</blockquote>
</div>

--iKmiMVLx1ukKpTpQxaQt--
