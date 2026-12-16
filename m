Subject: Re: [wrynose][PATCH v2 3/3] gcc: Fix for CVE-2026-115455
To: openembedded-core@lists.openembedded.org
From: "Sadineni, Harish" <Harish.Sadineni@windriver.com>
X-Originating-Location: Bengaluru, Karnataka, IN (49.204.85.206)
X-Originating-Platform: Windows Chrome 158
User-Agent: GROUPS.IO Web Poster
MIME-Version: 1.0
Date: Wed, 16 Dec 2026 03:35:47 -0800
References: <20261209110634.1403047-1-Harish.Sadineni@windriver.com> <20261209110634.1403047-3-Harish.Sadineni@windriver.com> <DNKEW1CPTEIB.34VV0ZZ7HIXHM@smile.fr>
In-Reply-To: <DNKEW1CPTEIB.34VV0ZZ7HIXHM@smile.fr>
Message-ID: <521868.1797420947982792242@lists.openembedded.org>
Content-Type: multipart/alternative; boundary="mi669ld0j2CuQR6lgyaI"
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 16 Dec 2026 11:35:56 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253085

--mi669ld0j2CuQR6lgyaI
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

Hi Yoann,

Thanks for the review. The patch is a direct backport of the gcc-15 branch =
commit (the one in Upstream-Status). The differences in the interdiff are a=
gainst the master commit, which I mistakenly listed in the References secti=
on of the commit message.

I've sent a v3 that points References at the gcc-15 commit with rebased on =
top stable/wrynose-review branch.
https://lists.openembedded.org/g/openembedded-core/message/253083

Thanks,
Harish

--mi669ld0j2CuQR6lgyaI
Content-Type: text/html; charset="utf-8"
Content-Transfer-Encoding: quoted-printable

<div>Hi Yoann,<br /><br />Thanks for the review. The patch is a direct back=
port of the gcc-15 branch commit (the one in Upstream-Status). The differen=
ces in the interdiff are against the master commit, which I mistakenly list=
ed in the References section of the commit message.<br /><br />I've sent a =
v3 that points References at the gcc-15 commit with rebased on top stable/w=
rynose-review branch.<br />https://lists.openembedded.org/g/openembedded-co=
re/message/253083<br /><br />Thanks,<br />Harish</div>

--mi669ld0j2CuQR6lgyaI--
