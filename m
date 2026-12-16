Subject: Re: [PATCH v2] opkg-arch-config: provide LIC_FILES_CHECKSUM
To: openembedded-core@lists.openembedded.org
From: "Weisser, Pascal.ext" <Pascal.Weisser.ext@karlstorz.com>
X-Originating-Location: Munich, Bavaria, DE (147.161.168.105)
X-Originating-Platform: Linux Firefox 160
User-Agent: GROUPS.IO Web Poster
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 04:44:52 -0800
References: <20261215160425.210684-1-pascal.weisser.ext@karlstorz.com>
In-Reply-To: <20261215160425.210684-1-pascal.weisser.ext@karlstorz.com>
Message-ID: <529439.1797425092735308921@lists.openembedded.org>
Content-Type: multipart/alternative; boundary="pkmqDYDeI76ccfju7Dlc"
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 16 Dec 2026 12:44:58 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253098

--pkmqDYDeI76ccfju7Dlc
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

Thanks for the review. I didn't see that it was removed.

I added it because there are several places in the documentation that expli=
citly say that this variable is mandatory unless LICENSE is set to "CLOSED"=
:
https://docs.yoctoproject.org/dev-manual/licenses.html#specifying-the-lic-f=
iles-chksum-variable ( https://urldefense.com/v3/__https://docs.yoctoprojec=
t.org/dev-manual/licenses.html*specifying-the-lic-files-chksum-variable__;I=
w!!Lw1uGqvHvtJ_psGG2Et-1voSwbo!eko2SRPfvP-K63bSy-sa7jiLhCUACZv0NNN0svS3fJEV=
c8duAp8n0kMevmpCDBTukN9H_X6K3KrETcvuudLX-0ckAozdvWjKg7QUjxfm69nqZjg$ )
https://docs.yoctoproject.org/ref-manual/variables.html#term-LIC_FILES_CHKS=
UM ( https://urldefense.com/v3/__https://docs.yoctoproject.org/ref-manual/v=
ariables.html*term-LIC_FILES_CHKSUM__;Iw!!Lw1uGqvHvtJ_psGG2Et-1voSwbo!eko2S=
RPfvP-K63bSy-sa7jiLhCUACZv0NNN0svS3fJEVc8duAp8n0kMevmpCDBTukN9H_X6K3KrETcvu=
udLX-0ckAozdvWjKg7QUjxfmtGZftyY$ )

Furthermore, there are other recipes like systemd-bootconf_1.00.bb ( https:=
//urldefense.com/v3/__http://systemd-bootconf_1.00.bb__;!!Lw1uGqvHvtJ_psGG2=
Et-1voSwbo!eko2SRPfvP-K63bSy-sa7jiLhCUACZv0NNN0svS3fJEVc8duAp8n0kMevmpCDBTu=
kN9H_X6K3KrETcvuudLX-0ckAozdvWjKg7QUjxfmurx3b5c$ ) that set LIC_FILES_CHECK=
SUM to the same file but do not set SRC_URI.

Best regards
Pascal

--pkmqDYDeI76ccfju7Dlc
Content-Type: text/html; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

<div>
<div>Thanks for the review. I didn't see that it was removed.</div>
<div aria-hidden=3D"true">&nbsp;</div>
<div>I added it because there are several places in the documentation that =
explicitly say that this variable is mandatory unless LICENSE is set to "CL=
OSED":<br /><a title=3D"https://urldefense.com/v3/__https://docs.yoctoproje=
ct.org/dev-manual/licenses.html*specifying-the-lic-files-chksum-variable__;=
Iw!!Lw1uGqvHvtJ_psGG2Et-1voSwbo!eko2SRPfvP-K63bSy-sa7jiLhCUACZv0NNN0svS3fJE=
Vc8duAp8n0kMevmpCDBTukN9H_X6K3KrETcvuudLX-0ckAozdvWjKg7QUjxfm69nqZjg$" href=
=3D"https://urldefense.com/v3/__https://docs.yoctoproject.org/dev-manual/li=
censes.html*specifying-the-lic-files-chksum-variable__;Iw!!Lw1uGqvHvtJ_psGG=
2Et-1voSwbo!eko2SRPfvP-K63bSy-sa7jiLhCUACZv0NNN0svS3fJEVc8duAp8n0kMevmpCDBT=
ukN9H_X6K3KrETcvuudLX-0ckAozdvWjKg7QUjxfm69nqZjg$" target=3D"_blank" rel=3D=
"noopener noreferrer" data-auth=3D"NotApplicable" data-linkindex=3D"1">http=
s://docs.yoctoproject.org/dev-manual/licenses.html#specifying-the-lic-files=
-chksum-variable</a></div>
<div><a title=3D"https://urldefense.com/v3/__https://docs.yoctoproject.org/=
ref-manual/variables.html*term-LIC_FILES_CHKSUM__;Iw!!Lw1uGqvHvtJ_psGG2Et-1=
voSwbo!eko2SRPfvP-K63bSy-sa7jiLhCUACZv0NNN0svS3fJEVc8duAp8n0kMevmpCDBTukN9H=
_X6K3KrETcvuudLX-0ckAozdvWjKg7QUjxfmtGZftyY$" href=3D"https://urldefense.co=
m/v3/__https://docs.yoctoproject.org/ref-manual/variables.html*term-LIC_FIL=
ES_CHKSUM__;Iw!!Lw1uGqvHvtJ_psGG2Et-1voSwbo!eko2SRPfvP-K63bSy-sa7jiLhCUACZv=
0NNN0svS3fJEVc8duAp8n0kMevmpCDBTukN9H_X6K3KrETcvuudLX-0ckAozdvWjKg7QUjxfmtG=
ZftyY$" target=3D"_blank" rel=3D"noopener noreferrer" data-auth=3D"NotAppli=
cable" data-linkindex=3D"2">https://docs.yoctoproject.org/ref-manual/variab=
les.html#term-LIC_FILES_CHKSUM</a><br /><br /></div>
<div>Furthermore, there are other recipes like <a title=3D"https://urldefen=
se.com/v3/__http://systemd-bootconf_1.00.bb__;!!Lw1uGqvHvtJ_psGG2Et-1voSwbo=
!eko2SRPfvP-K63bSy-sa7jiLhCUACZv0NNN0svS3fJEVc8duAp8n0kMevmpCDBTukN9H_X6K3K=
rETcvuudLX-0ckAozdvWjKg7QUjxfmurx3b5c$" href=3D"https://urldefense.com/v3/_=
_http://systemd-bootconf_1.00.bb__;!!Lw1uGqvHvtJ_psGG2Et-1voSwbo!eko2SRPfvP=
-K63bSy-sa7jiLhCUACZv0NNN0svS3fJEVc8duAp8n0kMevmpCDBTukN9H_X6K3KrETcvuudLX-=
0ckAozdvWjKg7QUjxfmurx3b5c$" target=3D"_blank" rel=3D"noopener noreferrer" =
data-auth=3D"NotApplicable" data-linkindex=3D"3">systemd-bootconf_1.00.bb</=
a> that set LIC_FILES_CHECKSUM to the same file but do not set SRC_URI.</di=
v>
<div aria-hidden=3D"true">&nbsp;</div>
<div>Best regards</div>
<div>Pascal</div>
</div>

--pkmqDYDeI76ccfju7Dlc--
