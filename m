Subject: Re: [wrynose][PATCH v2 1/5] curl: fix CVE-2026-8926
To: openembedded-core@lists.openembedded.org
From: "Darsh Kelaiya -X (dkelaiya - E INFOCHIPS PRIVATE LIMITED at Cisco)" <dkelaiya@cisco.com>
X-Originating-Location: Mumbai, Maharashtra, IN (151.186.177.83)
X-Originating-Platform: Windows Edge 158
User-Agent: GROUPS.IO Web Poster
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 01:35:33 -0800
References: <20261023093331.1886272-1-dkelaiya@cisco.com> <20261023093331.1886272-2-dkelaiya@cisco.com> <DMWPLL6BJVI3.1WWR7CLO0LHRF@smile.fr>
In-Reply-To: <DMWPLL6BJVI3.1WWR7CLO0LHRF@smile.fr>
Message-ID: <158651.1796722533481474825@lists.openembedded.org>
Content-Type: multipart/alternative; boundary="A0xN7yG1m4Txv00jslUk"
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 08 Dec 2026 09:35:34 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252251

--A0xN7yG1m4Txv00jslUk
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

Hi Yoann,

You are right. The v2 autobuilder result did not exercise
unit1304: it was marked IGNORED because curl-ptest lacked
tests/unit/units.

V3 [1] builds and installs the unit runner. I ran curl ptest with
v3 on Wrynose and confirmed that test 1304 executed and passed.
I did not retain the local log, but the next autobuilder run
can verify this independently.

[1] https://lists.openembedded.org/g/openembedded-core/message/252248

Regards,
Darsh

On Mon, Nov 16, 2026 at 08:06 PM, Yoann Congal wrote:

>=20
> Hello,
>=20
> On Fri Oct 23, 2026 at 11:33 AM CEST, Darsh Kelaiya -X (dkelaiya - E
> INFOCHIPS PRIVATE LIMITED at Cisco) wrote:
>=20
>> From: Darsh Kelaiya <dkelaiya@cisco.com>
>>=20
>> Backport the upstream fix [1] for [2] to curl 8.19.0.
>>=20
>> Include entry-selection changes and extended test 685 from [4].
>> Keep password-only entries valid for a user supplied in the URL,
>> while rejecting passwords tied to a different login. Reset login
>> matching state when changing entries.
>>=20
>> Include upstream follow-up [3] to cover URL users absent from the
>> netrc file, with regression test 1646.
>>=20
>> Select the final login and password at the end of each machine entry.
>> Extend tests/data/test1304 and tests/unit/unit1304.c for both
>> credential orders, replaced logins, account values and macros.
>> Document the retained parser API and test harness separately from
>> upstream's lexer/scanner rewrite. Preserve generic password-only
>> entries and the old blank-password API.
>>=20
>> [1] https://github.com/curl/curl/commit/4ae1d7cc2643e4773a136395f12bc02f=
c6867854
>>=20
>> [2] https://curl.se/docs/CVE-2026-8926.html
>> [3] https://github.com/curl/curl/commit/7ca5f939c8403db7ede21e2ccb805a65=
d3329ef8
>>=20
>> [4] https://github.com/curl/curl/commit/a327a5bdedfad6b486bca4e0a1a4fdac=
9ab298ca
>>=20
>>=20
>> Signed-off-by: Darsh Kelaiya <dkelaiya@cisco.com>
>> ---
>> Changes in v2:
>> - Select the final login/password at entry boundaries to handle both
>> credential orderings and reject a mismatched final login.
>> - Extend tests/data/test1304 and tests/unit/unit1304.c for both orders,
>> replaced logins, account values and macro bodies.
>> - Document the retained parser API, test harness, password-only
>> entries and blank-password behavior.
>> ---
>> .../curl/curl/CVE-2026-8926-dependent.patch | 140 ++++++++++
>> .../curl/curl/CVE-2026-8926_p1.patch | 258 ++++++++++++++++++
>> .../curl/curl/CVE-2026-8926_p2.patch | 84 ++++++
>> meta/recipes-support/curl/curl_8.19.0.bb | 3 +
>> 4 files changed, 485 insertions(+)
>> create mode 100644
>> meta/recipes-support/curl/curl/CVE-2026-8926-dependent.patch
>> create mode 100644 meta/recipes-support/curl/curl/CVE-2026-8926_p1.patch
>> create mode 100644 meta/recipes-support/curl/curl/CVE-2026-8926_p2.patch
>>=20
>> diff --git a/meta/recipes-support/curl/curl/CVE-2026-8926_p1.patch
>> b/meta/recipes-support/curl/curl/CVE-2026-8926_p1.patch
>> new file mode 100644
>> index 0000000000..71d44a2bd5
>> --- /dev/null
>> +++ b/meta/recipes-support/curl/curl/CVE-2026-8926_p1.patch
>> @@ -0,0 +1,258 @@
>> +From 4ae1d7cc2643e4773a136395f12bc02fc6867854 Mon Sep 17 00:00:00 2001
>> +From: Stefan Eissing <stefan@eissing.org>
>> +Date: Fri, 15 May 2026 11:45:49 +0200
>> +Subject: [PATCH] netrc: scanner refactor
>> +
>> +Refactor the netrc scanner. Add test case for checking that the last
>> +matched machine with unmatched login does not return the password as
>> +success (unit1304).
>> +
>> +Closes #21624
>> +
>> +CVE: CVE-2026-8926
>> +Upstream-Status: Backport [ https://github.com/curl/curl/commit/4ae1d7c=
c2643e4773a136395f12bc02fc6867854
>> ]
>> +
>> +Backport Changes:
>> +- Kept curl 8.19.0's parsenetrc() state machine and tokenizer;
>> + applied the selection rules from upstream netrc_scan_end_entry()
>> + without importing the lexer/scanner replacement.
>> +- Kept Curl_parsenetrc() and its char **loginp / char **passwordp
>> + interface. Omitted the netrc.h and url.c API/credential plumbing
>> + changes for Curl_netrc_scan() and Curl_creds.
>> +- Kept the existing file-loading helpers; omitted upstream's grammar
>> + documentation, debug tracing and helper reordering.
>> +- In the old parser, replaced the early login/password return with
>> + selection at machine, default, macdef and EOF boundaries. Reject
>> + an explicitly mismatched final login; keep password-only entries.
>> +- Retained the old API's blank-password result for a matching login
>> + without a password, rather than importing Curl_creds handling.
>> +- Consume account values and skip macro-body lines in the retained
>> + tokenizer instead of using upstream's literal-token/macro helpers.
>> +- Adapted tests/unit/unit1304.c to the old API. Kept
>> + UNITTEST_BEGIN_SIMPLE and string cleanup instead of upstream's
>> + easy-handle setup. Retained the old assertion style and substring/
>> + superstring inputs. Updated the three unmatched-login results and
>> + ported the final host/unmatched-login regression.
>> +- Extended the existing tests/data/test1304 fixture, which upstream
>> + does not modify, and added unit1304 assertions for both credential
>> + orders, replaced logins, account values and macro bodies.
>> +
>> +(cherry picked from commit 4ae1d7cc2643e4773a136395f12bc02fc6867854)
>> +Signed-off-by: Darsh Kelaiya <dkelaiya@cisco.com>
>> +---
>> + lib/netrc.c | 53 +++++++++++++++++++++++++--------------------------
>> + tests/data/test1304 | 8 ++++++++
>> + tests/unit/unit1304.c | 52
>> +++++++++++++++++++++++++++++++++++++++++++++++---
>> + 3 files changed, 83 insertions(+), 30 deletions(-)
>=20
> Thanks for the v2.
>=20
> I think there is a problem with the tests: curl-ptest never runs
> unit1304, so the added unit1304 code is not tested on the
> autobuilder.
>=20
> This patch was in this autobuilder build:
> https://autobuilder.yoctoproject.org/valkyrie/#/builders/29/builds/5130
>=20
> The curl ptest logs of qemux86-64-ptest and qemuarm64-ptest both have:
> 1304: IGNORED: The tool set in the test case for this: 'units' does not
> exist
> TESTDONE: 1008 tests out of 1008 reported OK: 100%
> https://valkyrie.yocto.io/pub/non-release/20261116-6/testresults/qemux86-=
64-ptest/curl.log
>=20
> https://valkyrie.yocto.io/pub/non-release/20261116-6/testresults/qemuarm6=
4-ptest/curl.log
>=20
>=20
> Since this is mostly new code, I'd like to get the test right (meaning
> running on the AB).
>=20
> How did you run this unit1304 test?
>=20
> Regards,
> --
> Yoann Congal
> Smile ECS

--A0xN7yG1m4Txv00jslUk
Content-Type: text/html; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

<div>Hi Yoann,<br /><br />You are right. The v2 autobuilder result did not =
exercise<br />unit1304: it was marked IGNORED because curl-ptest lacked<br =
/>tests/unit/units.<br /><br />V3 [1] builds and installs the unit runner. =
I ran curl ptest with<br />v3 on Wrynose and confirmed that test 1304 execu=
ted and passed.<br />I did not retain the local log, but the next autobuild=
er run<br />can verify this independently.</div>
<div>&nbsp;</div>
<div>[1] <a href=3D"https://lists.openembedded.org/g/openembedded-core/mess=
age/252248" target=3D"_blank" rel=3D"noopener">https://lists.openembedded.o=
rg/g/openembedded-core/message/252248</a>&nbsp;</div>
<div><br />Regards,<br />Darsh</div>
<div>&nbsp;</div>
<div>On Mon, Nov 16, 2026 at 08:06 PM, Yoann Congal wrote:</div>
<div>
<blockquote>Hello,<br /><br />On Fri Oct 23, 2026 at 11:33 AM CEST, Darsh K=
elaiya -X (dkelaiya - E INFOCHIPS PRIVATE LIMITED at Cisco) wrote:<br />
<blockquote>From: Darsh Kelaiya &lt;dkelaiya@cisco.com&gt;<br /><br />Backp=
ort the upstream fix [1] for [2] to curl 8.19.0.<br /><br />Include entry-s=
election changes and extended test 685 from [4].<br />Keep password-only en=
tries valid for a user supplied in the URL,<br />while rejecting passwords =
tied to a different login. Reset login<br />matching state when changing en=
tries.<br /><br />Include upstream follow-up [3] to cover URL users absent =
from the<br />netrc file, with regression test 1646.<br /><br />Select the =
final login and password at the end of each machine entry.<br />Extend test=
s/data/test1304 and tests/unit/unit1304.c for both<br />credential orders, =
replaced logins, account values and macros.<br />Document the retained pars=
er API and test harness separately from<br />upstream's lexer/scanner rewri=
te. Preserve generic password-only<br />entries and the old blank-password =
API.<br /><br />[1] <a href=3D"https://github.com/curl/curl/commit/4ae1d7cc=
2643e4773a136395f12bc02fc6867854" target=3D"_blank" rel=3D"noopener">https:=
//github.com/curl/curl/commit/4ae1d7cc2643e4773a136395f12bc02fc6867854</a><=
br />[2] <a href=3D"https://curl.se/docs/CVE-2026-8926.html" target=3D"_bla=
nk" rel=3D"noopener">https://curl.se/docs/CVE-2026-8926.html</a><br />[3] <=
a href=3D"https://github.com/curl/curl/commit/7ca5f939c8403db7ede21e2ccb805=
a65d3329ef8" target=3D"_blank" rel=3D"noopener">https://github.com/curl/cur=
l/commit/7ca5f939c8403db7ede21e2ccb805a65d3329ef8</a><br />[4] <a href=3D"h=
ttps://github.com/curl/curl/commit/a327a5bdedfad6b486bca4e0a1a4fdac9ab298ca=
" target=3D"_blank" rel=3D"noopener">https://github.com/curl/curl/commit/a3=
27a5bdedfad6b486bca4e0a1a4fdac9ab298ca</a><br /><br />Signed-off-by: Darsh =
Kelaiya &lt;dkelaiya@cisco.com&gt;<br />---<br />Changes in v2:<br />- Sele=
ct the final login/password at entry boundaries to handle both<br />credent=
ial orderings and reject a mismatched final login.<br />- Extend tests/data=
/test1304 and tests/unit/unit1304.c for both orders,<br />replaced logins, =
account values and macro bodies.<br />- Document the retained parser API, t=
est harness, password-only<br />entries and blank-password behavior.<br />-=
--<br />.../curl/curl/CVE-2026-8926-dependent.patch | 140 ++++++++++<br />.=
../curl/curl/CVE-2026-8926_p1.patch | 258 ++++++++++++++++++<br />.../curl/=
curl/CVE-2026-8926_p2.patch | 84 ++++++<br />meta/recipes-support/curl/curl=
_8.19.0.bb | 3 +<br />4 files changed, 485 insertions(+)<br />create mode 1=
00644 meta/recipes-support/curl/curl/CVE-2026-8926-dependent.patch<br />cre=
ate mode 100644 meta/recipes-support/curl/curl/CVE-2026-8926_p1.patch<br />=
create mode 100644 meta/recipes-support/curl/curl/CVE-2026-8926_p2.patch<br=
 /><br />diff --git a/meta/recipes-support/curl/curl/CVE-2026-8926_p1.patch=
 b/meta/recipes-support/curl/curl/CVE-2026-8926_p1.patch<br />new file mode=
 100644<br />index 0000000000..71d44a2bd5<br />--- /dev/null<br />+++ b/met=
a/recipes-support/curl/curl/CVE-2026-8926_p1.patch<br />@@ -0,0 +1,258 @@<b=
r />+From 4ae1d7cc2643e4773a136395f12bc02fc6867854 Mon Sep 17 00:00:00 2001=
<br />+From: Stefan Eissing &lt;stefan@eissing.org&gt;<br />+Date: Fri, 15 =
May 2026 11:45:49 +0200<br />+Subject: [PATCH] netrc: scanner refactor<br /=
>+<br />+Refactor the netrc scanner. Add test case for checking that the la=
st<br />+matched machine with unmatched login does not return the password =
as<br />+success (unit1304).<br />+<br />+Closes #21624<br />+<br />+CVE: C=
VE-2026-8926<br />+Upstream-Status: Backport [<a href=3D"https://github.com=
/curl/curl/commit/4ae1d7cc2643e4773a136395f12bc02fc6867854" target=3D"_blan=
k" rel=3D"noopener">https://github.com/curl/curl/commit/4ae1d7cc2643e4773a1=
36395f12bc02fc6867854</a>]<br />+<br />+Backport Changes:<br />+- Kept curl=
 8.19.0's parsenetrc() state machine and tokenizer;<br />+ applied the sele=
ction rules from upstream netrc_scan_end_entry()<br />+ without importing t=
he lexer/scanner replacement.<br />+- Kept Curl_parsenetrc() and its char *=
*loginp / char **passwordp<br />+ interface. Omitted the netrc.h and url.c =
API/credential plumbing<br />+ changes for Curl_netrc_scan() and Curl_creds=
.<br />+- Kept the existing file-loading helpers; omitted upstream's gramma=
r<br />+ documentation, debug tracing and helper reordering.<br />+- In the=
 old parser, replaced the early login/password return with<br />+ selection=
 at machine, default, macdef and EOF boundaries. Reject<br />+ an explicitl=
y mismatched final login; keep password-only entries.<br />+- Retained the =
old API's blank-password result for a matching login<br />+ without a passw=
ord, rather than importing Curl_creds handling.<br />+- Consume account val=
ues and skip macro-body lines in the retained<br />+ tokenizer instead of u=
sing upstream's literal-token/macro helpers.<br />+- Adapted tests/unit/uni=
t1304.c to the old API. Kept<br />+ UNITTEST_BEGIN_SIMPLE and string cleanu=
p instead of upstream's<br />+ easy-handle setup. Retained the old assertio=
n style and substring/<br />+ superstring inputs. Updated the three unmatch=
ed-login results and<br />+ ported the final host/unmatched-login regressio=
n.<br />+- Extended the existing tests/data/test1304 fixture, which upstrea=
m<br />+ does not modify, and added unit1304 assertions for both credential=
<br />+ orders, replaced logins, account values and macro bodies.<br />+<br=
 />+(cherry picked from commit 4ae1d7cc2643e4773a136395f12bc02fc6867854)<br=
 />+Signed-off-by: Darsh Kelaiya &lt;dkelaiya@cisco.com&gt;<br />+---<br />=
+ lib/netrc.c | 53 +++++++++++++++++++++++++--------------------------<br /=
>+ tests/data/test1304 | 8 ++++++++<br />+ tests/unit/unit1304.c | 52 +++++=
++++++++++++++++++++++++++++++++++++++++++---<br />+ 3 files changed, 83 in=
sertions(+), 30 deletions(-)</blockquote>
Thanks for the v2.<br /><br />I think there is a problem with the tests: cu=
rl-ptest never runs<br />unit1304, so the added unit1304 code is not tested=
 on the<br />autobuilder. <br /><br />This patch was in this autobuilder bu=
ild:<br /><a href=3D"https://autobuilder.yoctoproject.org/valkyrie/#/builde=
rs/29/builds/5130" target=3D"_blank" rel=3D"noopener">https://autobuilder.y=
octoproject.org/valkyrie/#/builders/29/builds/5130</a><br /><br />The curl =
ptest logs of qemux86-64-ptest and qemuarm64-ptest both have:<br />1304: IG=
NORED: The tool set in the test case for this: 'units' does not exist<br />=
TESTDONE: 1008 tests out of 1008 reported OK: 100%<br /><a href=3D"https://=
valkyrie.yocto.io/pub/non-release/20261116-6/testresults/qemux86-64-ptest/c=
url.log" target=3D"_blank" rel=3D"noopener">https://valkyrie.yocto.io/pub/n=
on-release/20261116-6/testresults/qemux86-64-ptest/curl.log</a><br /><a hre=
f=3D"https://valkyrie.yocto.io/pub/non-release/20261116-6/testresults/qemua=
rm64-ptest/curl.log" target=3D"_blank" rel=3D"noopener">https://valkyrie.yo=
cto.io/pub/non-release/20261116-6/testresults/qemuarm64-ptest/curl.log</a><=
br /><br />Since this is mostly new code, I'd like to get the test right (m=
eaning<br />running on the AB).<br /><br />How did you run this unit1304 te=
st?<br /><br />Regards,<br />-- <br />Yoann Congal<br />Smile ECS</blockquo=
te>
</div>

--A0xN7yG1m4Txv00jslUk--
