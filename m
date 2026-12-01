Subject: Re: [wrynose 05/17] rsync: upgrade 3.5.0 -> 3.5.1
To: openembedded-core@lists.openembedded.org
From: "Darsh Kelaiya -X (dkelaiya - E INFOCHIPS PRIVATE LIMITED at Cisco)" <dkelaiya@cisco.com>
X-Originating-Location: Mumbai, Maharashtra, IN (151.186.177.21)
X-Originating-Platform: Windows Edge 158
User-Agent: GROUPS.IO Web Poster
MIME-Version: 1.0
Date: Mon, 30 Nov 2026 22:53:14 -0800
References: <cover.1794939400.git.yoann.congal@smile.fr> <99bf44ba0293c59b609db5bfb5fb3329536e644e.1794939400.git.yoann.congal@smile.fr>
In-Reply-To: <99bf44ba0293c59b609db5bfb5fb3329536e644e.1794939400.git.yoann.congal@smile.fr>
Message-ID: <1457096.1796107994491466466@lists.openembedded.org>
Content-Type: multipart/alternative; boundary="lcgJTqMvw3iZWh4Bs61U"
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 01 Dec 2026 06:53:19 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251691

--lcgJTqMvw3iZWh4Bs61U
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

Hi Yoann,

Following the upgrade to rsync 3.5.1 on wrynose, do maintainers anticipate =
a further version update, or should we plan to backport (CVE-2026-119741) s=
ubsequent security fixes to 3.5.1?

Thanks,
Darsh

On Tue, Nov 17, 2026 at 11:50 PM, Yoann Congal wrote:

>=20
> From: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
>=20
> NEWS: https://download.samba.org/pub/rsync/NEWS#3.5.1
>=20
> Compare log: https://github.com/RsyncProject/rsync/compare/v3.5.0...v3.5.=
1
>=20
>=20
> - Refresh existing patches
> - ldn support added [1] and add packageconfig to support
>=20
> [1] https://github.com/RsyncProject/rsync/commit/f0177d82a8fcbbebaac2bdf5=
56f983160ae03988
>=20
>=20
> Signed-off-by: Jaipaul Cheernam <jaipaul.cheernam@est.tech>
> Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
> (cherry picked from commit 6367a867b6a6079bf83eeffcc8bca5f5ec22b7ab)
> Suggested-by: Darsh Kelaiya <dkelaiya@cisco.com>
> Signed-off-by: Yoann Congal <yoann.congal@smile.fr>
> [YC: The Yocto Project TSC granted an exemption to the stable release
> policy for this rsync version upgrade, see:
> https://lists.openembedded.org/g/openembedded-core/message/248203 ]
> ---
> ...01-Add-missing-prototypes-to-function-declarations.patch | 4 ++--
> meta/recipes-devtools/rsync/files/determism.patch | 6 +++---
> meta/recipes-devtools/rsync/files/makefile-no-rebuild.patch | 6 +++---
> .../rsync/{rsync_3.5.0.bb =3D> rsync_3.5.1.bb} | 3 ++-
> 4 files changed, 10 insertions(+), 9 deletions(-)
> rename meta/recipes-devtools/rsync/{rsync_3.5.0.bb =3D> rsync_3.5.1.bb}
> (95%)
>=20
> diff --git
> a/meta/recipes-devtools/rsync/files/0001-Add-missing-prototypes-to-functi=
on-declarations.patch
> b/meta/recipes-devtools/rsync/files/0001-Add-missing-prototypes-to-functi=
on-declarations.patch
>=20
> index 5aed93e458d..1f1fc3f3b3e 100644
> ---
> a/meta/recipes-devtools/rsync/files/0001-Add-missing-prototypes-to-functi=
on-declarations.patch
>=20
> +++
> b/meta/recipes-devtools/rsync/files/0001-Add-missing-prototypes-to-functi=
on-declarations.patch
>=20
> @@ -1,4 +1,4 @@
> -From 64e62c659649593239ed39ed40a3ae689bf2d593 Mon Sep 17 00:00:00 2001
> +From 56a785a7d964f797a786b2d5b75d9cee51b530b1 Mon Sep 17 00:00:00 2001
> From: Khem Raj <raj.khem@gmail.com>
> Date: Mon, 29 Aug 2022 19:53:28 -0700
> Subject: [PATCH] Add missing prototypes to function declarations
> @@ -63,7 +63,7 @@ index 889b57b..19e5e98 100644
> int options =3D LOG_PID;
>=20
> diff --git a/main.c b/main.c
> -index 6050d0e..45722c4 100644
> +index ed6e554..b5f9448 100644
> --- a/main.c
> +++ b/main.c
> @@ -250,7 +250,7 @@ void read_del_stats(int f)
> diff --git a/meta/recipes-devtools/rsync/files/determism.patch
> b/meta/recipes-devtools/rsync/files/determism.patch
> index 2eea267bb2d..890275f6d7c 100644
> --- a/meta/recipes-devtools/rsync/files/determism.patch
> +++ b/meta/recipes-devtools/rsync/files/determism.patch
> @@ -1,4 +1,4 @@
> -From c4c9b52a864c3b9ff67771b9d881a78276448100 Mon Sep 17 00:00:00 2001
> +From e784131e4ccbaf8ad7107d1f7a7f13da8c675827 Mon Sep 17 00:00:00 2001
> From: Richard Purdie <richard.purdie@linuxfoundation.org>
> Date: Sun, 21 Feb 2021 09:45:48 +0000
> Subject: [PATCH] rsync: Fix a file sorting determinism issue
> @@ -25,10 +25,10 @@ https://github.com/WayneD/rsync/commit/d3085f7add38a5=
cf833a0b31cb0637ff46c80f8d
>=20
> 1 file changed, 5 insertions(+)
>=20
> diff --git a/Makefile.in b/Makefile.in
> -index 91807d6..c18b4be 100644
> +index de24949..bb9bb27 100644
> --- a/Makefile.in
> +++ b/Makefile.in
> -@@ -27,6 +27,11 @@ MKDIR_P=3D@MKDIR_P@
> +@@ -28,6 +28,11 @@ MKDIR_P=3D@MKDIR_P@
> VPATH=3D$(srcdir)
> SHELL=3D/bin/sh
>=20
> diff --git a/meta/recipes-devtools/rsync/files/makefile-no-rebuild.patch
> b/meta/recipes-devtools/rsync/files/makefile-no-rebuild.patch
> index 4ff070ea3c6..59255d15e72 100644
> --- a/meta/recipes-devtools/rsync/files/makefile-no-rebuild.patch
> +++ b/meta/recipes-devtools/rsync/files/makefile-no-rebuild.patch
> @@ -1,4 +1,4 @@
> -From bab7abb3c7c1c1db8ef6c3084c1ffb5152f5bf1e Mon Sep 17 00:00:00 2001
> +From 0e1f2aec0dbfc150013860b42b41645cebe236b7 Mon Sep 17 00:00:00 2001
> From: Ross Burton <ross.burton@intel.com>
> Date: Tue, 12 Apr 2016 15:51:54 +0100
> Subject: [PATCH] rsync: remove upstream's rebuild logic
> @@ -13,10 +13,10 @@ Signed-off-by: Ross Burton <ross.burton@intel.com>
> 1 file changed, 54 deletions(-)
>=20
> diff --git a/Makefile.in b/Makefile.in
> -index 801e864..91807d6 100644
> +index 716171d..de24949 100644
> --- a/Makefile.in
> +++ b/Makefile.in
> -@@ -265,60 +265,6 @@ conf: configure.sh config.h.in
> +@@ -267,60 +267,6 @@ conf: configure.sh config.h.in
> .PHONY: gen
> gen: conf proto.h man git-version.h
>=20
> diff --git a/meta/recipes-devtools/rsync/rsync_3.5.0.bb
> b/meta/recipes-devtools/rsync/rsync_3.5.1.bb
> similarity index 95%
> rename from meta/recipes-devtools/rsync/rsync_3.5.0.bb
> rename to meta/recipes-devtools/rsync/rsync_3.5.1.bb
> index d9a4884d96e..6b121ab1a87 100644
> --- a/meta/recipes-devtools/rsync/rsync_3.5.0.bb
> +++ b/meta/recipes-devtools/rsync/rsync_3.5.1.bb
> @@ -16,7 +16,7 @@ SRC_URI =3D " https://download.samba.org/pub/ ${BPN}/sr=
c/${BP}.tar.gz
> \
> file://determism.patch \
> file://0001-Add-missing-prototypes-to-function-declarations.patch \
> "
> -SRC_URI[sha256sum] =3D
> "c7ffd1ef653e99540f661e47cb00b7f9cad1ee6b972399b16f93d672656e0d33"
> +SRC_URI[sha256sum] =3D
> "c55f9c9dc10fb8bec397b399a0fdded53cc9a2d8e30891bb0d63724d25c37bef"
>=20
> # Out-of-tree builds don't install the documentation currently
> # https://github.com/RsyncProject/rsync/issues/846
> @@ -28,6 +28,7 @@ PACKAGECONFIG ??=3D "acl attr \
>=20
> PACKAGECONFIG[acl] =3D "--enable-acl-support,--disable-acl-support,acl,"
> PACKAGECONFIG[attr] =3D
> "--enable-xattr-support,--disable-xattr-support,attr,"
> +PACKAGECONFIG[idn] =3D "--enable-idn,--disable-idn,libidn2"
> PACKAGECONFIG[ipv6] =3D "--enable-ipv6,--disable-ipv6,"
> PACKAGECONFIG[lz4] =3D "--enable-lz4,--disable-lz4,lz4"
> PACKAGECONFIG[openssl] =3D "--enable-openssl,--disable-openssl,openssl"

--lcgJTqMvw3iZWh4Bs61U
Content-Type: text/html; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

<div>Hi Yoann,<br /><br />Following the upgrade to rsync 3.5.1 on wrynose, =
do maintainers anticipate a further version update, or should we plan to ba=
ckport (CVE-2026-119741) subsequent security fixes to 3.5.1?<br /><br />Tha=
nks,<br />Darsh</div>
<div>&nbsp;</div>
<div>On Tue, Nov 17, 2026 at 11:50 PM, Yoann Congal wrote:</div>
<div>
<blockquote>From: Jaipaul Cheernam &lt;jaipaul.cheernam@est.tech&gt;<br /><=
br />NEWS: <a href=3D"https://download.samba.org/pub/rsync/NEWS#3.5.1" targ=
et=3D"_blank" rel=3D"noopener">https://download.samba.org/pub/rsync/NEWS#3.=
5.1</a><br /><br />Compare log: <a href=3D"https://github.com/RsyncProject/=
rsync/compare/v3.5.0...v3.5.1" target=3D"_blank" rel=3D"noopener">https://g=
ithub.com/RsyncProject/rsync/compare/v3.5.0...v3.5.1</a><br /><br />- Refre=
sh existing patches<br />- ldn support added [1] and add packageconfig to s=
upport<br /><br />[1] <a href=3D"https://github.com/RsyncProject/rsync/comm=
it/f0177d82a8fcbbebaac2bdf556f983160ae03988" target=3D"_blank" rel=3D"noope=
ner">https://github.com/RsyncProject/rsync/commit/f0177d82a8fcbbebaac2bdf55=
6f983160ae03988</a><br /><br />Signed-off-by: Jaipaul Cheernam &lt;jaipaul.=
cheernam@est.tech&gt;<br />Signed-off-by: Richard Purdie &lt;richard.purdie=
@linuxfoundation.org&gt;<br />(cherry picked from commit 6367a867b6a6079bf8=
3eeffcc8bca5f5ec22b7ab)<br />Suggested-by: Darsh Kelaiya &lt;dkelaiya@cisco=
.com&gt;<br />Signed-off-by: Yoann Congal &lt;yoann.congal@smile.fr&gt;<br =
/>[YC: The Yocto Project TSC granted an exemption to the stable release<br =
/>policy for this rsync version upgrade, see:<br /><a href=3D"https://lists=
.openembedded.org/g/openembedded-core/message/248203" target=3D"_blank" rel=
=3D"noopener">https://lists.openembedded.org/g/openembedded-core/message/24=
8203</a>]<br />---<br />...01-Add-missing-prototypes-to-function-declaratio=
ns.patch | 4 ++--<br />meta/recipes-devtools/rsync/files/determism.patch | =
6 +++---<br />meta/recipes-devtools/rsync/files/makefile-no-rebuild.patch |=
 6 +++---<br />.../rsync/{rsync_3.5.0.bb =3D&gt; rsync_3.5.1.bb} | 3 ++-<br=
 />4 files changed, 10 insertions(+), 9 deletions(-)<br />rename meta/recip=
es-devtools/rsync/{rsync_3.5.0.bb =3D&gt; rsync_3.5.1.bb} (95%)<br /><br />=
diff --git a/meta/recipes-devtools/rsync/files/0001-Add-missing-prototypes-=
to-function-declarations.patch b/meta/recipes-devtools/rsync/files/0001-Add=
-missing-prototypes-to-function-declarations.patch<br />index 5aed93e458d..=
1f1fc3f3b3e 100644<br />--- a/meta/recipes-devtools/rsync/files/0001-Add-mi=
ssing-prototypes-to-function-declarations.patch<br />+++ b/meta/recipes-dev=
tools/rsync/files/0001-Add-missing-prototypes-to-function-declarations.patc=
h<br />@@ -1,4 +1,4 @@<br />-From 64e62c659649593239ed39ed40a3ae689bf2d593 =
Mon Sep 17 00:00:00 2001<br />+From 56a785a7d964f797a786b2d5b75d9cee51b530b=
1 Mon Sep 17 00:00:00 2001<br />From: Khem Raj &lt;raj.khem@gmail.com&gt;<b=
r />Date: Mon, 29 Aug 2022 19:53:28 -0700<br />Subject: [PATCH] Add missing=
 prototypes to function declarations<br />@@ -63,7 +63,7 @@ index 889b57b..=
19e5e98 100644<br />int options =3D LOG_PID;<br /><br />diff --git a/main.c=
 b/main.c<br />-index 6050d0e..45722c4 100644<br />+index ed6e554..b5f9448 =
100644<br />--- a/main.c<br />+++ b/main.c<br />@@ -250,7 +250,7 @@ void re=
ad_del_stats(int f)<br />diff --git a/meta/recipes-devtools/rsync/files/det=
ermism.patch b/meta/recipes-devtools/rsync/files/determism.patch<br />index=
 2eea267bb2d..890275f6d7c 100644<br />--- a/meta/recipes-devtools/rsync/fil=
es/determism.patch<br />+++ b/meta/recipes-devtools/rsync/files/determism.p=
atch<br />@@ -1,4 +1,4 @@<br />-From c4c9b52a864c3b9ff67771b9d881a782764481=
00 Mon Sep 17 00:00:00 2001<br />+From e784131e4ccbaf8ad7107d1f7a7f13da8c67=
5827 Mon Sep 17 00:00:00 2001<br />From: Richard Purdie &lt;richard.purdie@=
linuxfoundation.org&gt;<br />Date: Sun, 21 Feb 2021 09:45:48 +0000<br />Sub=
ject: [PATCH] rsync: Fix a file sorting determinism issue<br />@@ -25,10 +2=
5,10 @@ <a href=3D"https://github.com/WayneD/rsync/commit/d3085f7add38a5cf8=
33a0b31cb0637ff46c80f8d" target=3D"_blank" rel=3D"noopener">https://github.=
com/WayneD/rsync/commit/d3085f7add38a5cf833a0b31cb0637ff46c80f8d</a><br />1=
 file changed, 5 insertions(+)<br /><br />diff --git a/Makefile.in b/Makefi=
le.in<br />-index 91807d6..c18b4be 100644<br />+index de24949..bb9bb27 1006=
44<br />--- a/Makefile.in<br />+++ b/Makefile.in<br />-@@ -27,6 +27,11 @@ M=
KDIR_P=3D@MKDIR_P@<br />+@@ -28,6 +28,11 @@ MKDIR_P=3D@MKDIR_P@<br />VPATH=
=3D$(srcdir)<br />SHELL=3D/bin/sh<br /><br />diff --git a/meta/recipes-devt=
ools/rsync/files/makefile-no-rebuild.patch b/meta/recipes-devtools/rsync/fi=
les/makefile-no-rebuild.patch<br />index 4ff070ea3c6..59255d15e72 100644<br=
 />--- a/meta/recipes-devtools/rsync/files/makefile-no-rebuild.patch<br />+=
++ b/meta/recipes-devtools/rsync/files/makefile-no-rebuild.patch<br />@@ -1=
,4 +1,4 @@<br />-From bab7abb3c7c1c1db8ef6c3084c1ffb5152f5bf1e Mon Sep 17 0=
0:00:00 2001<br />+From 0e1f2aec0dbfc150013860b42b41645cebe236b7 Mon Sep 17=
 00:00:00 2001<br />From: Ross Burton &lt;ross.burton@intel.com&gt;<br />Da=
te: Tue, 12 Apr 2016 15:51:54 +0100<br />Subject: [PATCH] rsync: remove ups=
tream's rebuild logic<br />@@ -13,10 +13,10 @@ Signed-off-by: Ross Burton &=
lt;ross.burton@intel.com&gt;<br />1 file changed, 54 deletions(-)<br /><br =
/>diff --git a/Makefile.in b/Makefile.in<br />-index 801e864..91807d6 10064=
4<br />+index 716171d..de24949 100644<br />--- a/Makefile.in<br />+++ b/Mak=
efile.in<br />-@@ -265,60 +265,6 @@ conf: configure.sh config.h.in<br />+@@=
 -267,60 +267,6 @@ conf: configure.sh config.h.in<br />.PHONY: gen<br />gen=
: conf proto.h man git-version.h<br /><br />diff --git a/meta/recipes-devto=
ols/rsync/rsync_3.5.0.bb b/meta/recipes-devtools/rsync/rsync_3.5.1.bb<br />=
similarity index 95%<br />rename from meta/recipes-devtools/rsync/rsync_3.5=
.0.bb<br />rename to meta/recipes-devtools/rsync/rsync_3.5.1.bb<br />index =
d9a4884d96e..6b121ab1a87 100644<br />--- a/meta/recipes-devtools/rsync/rsyn=
c_3.5.0.bb<br />+++ b/meta/recipes-devtools/rsync/rsync_3.5.1.bb<br />@@ -1=
6,7 +16,7 @@ SRC_URI =3D "<a href=3D"https://download.samba.org/pub/" targe=
t=3D"_blank" rel=3D"noopener">https://download.samba.org/pub/</a>${BPN}/src=
/${BP}.tar.gz \<br />file://determism.patch \<br />file://0001-Add-missing-=
prototypes-to-function-declarations.patch \<br />"<br />-SRC_URI[sha256sum]=
 =3D "c7ffd1ef653e99540f661e47cb00b7f9cad1ee6b972399b16f93d672656e0d33"<br =
/>+SRC_URI[sha256sum] =3D "c55f9c9dc10fb8bec397b399a0fdded53cc9a2d8e30891bb=
0d63724d25c37bef"<br /><br /># Out-of-tree builds don't install the documen=
tation currently<br /># <a href=3D"https://github.com/RsyncProject/rsync/is=
sues/846" target=3D"_blank" rel=3D"noopener">https://github.com/RsyncProjec=
t/rsync/issues/846</a><br />@@ -28,6 +28,7 @@ PACKAGECONFIG ??=3D "acl attr=
 \<br /><br />PACKAGECONFIG[acl] =3D "--enable-acl-support,--disable-acl-su=
pport,acl,"<br />PACKAGECONFIG[attr] =3D "--enable-xattr-support,--disable-=
xattr-support,attr,"<br />+PACKAGECONFIG[idn] =3D "--enable-idn,--disable-i=
dn,libidn2"<br />PACKAGECONFIG[ipv6] =3D "--enable-ipv6,--disable-ipv6,"<br=
 />PACKAGECONFIG[lz4] =3D "--enable-lz4,--disable-lz4,lz4"<br />PACKAGECONF=
IG[openssl] =3D "--enable-openssl,--disable-openssl,openssl"</blockquote>
</div>

--lcgJTqMvw3iZWh4Bs61U--
