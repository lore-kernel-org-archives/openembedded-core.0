Received: from mail-qv1-f48.google.com (mail-qv1-f48.google.com [209.85.219.48])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.10476.1798033192099893077
 for <openembedded-core@lists.openembedded.org>;
 Wed, 23 Dec 2026 05:39:52 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=xiLXB7bV;
 spf=pass (domain: gmail.com, ip: 209.85.219.48, mailfrom: alex.kanavin@gmail.com)
Received: by mail-qv1-f48.google.com with SMTP id 6a1803df08f44-9243be03094so15090976d6.1
        for <openembedded-core@lists.openembedded.org>; Wed, 23 Dec 2026 05:39:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798033191; cv=none;
        d=google.com; s=arc-20260327;
        b=s4iyOCrxQ8PXCarQnjy6Mvir40myRemHeT9mF1oiQ5fhlgDYm2TvoIBPGXNdb4ASqw
         X2RCDOaMtAflvgPGMd7oGcKNsKJwicZQqvLpXIpWcNwpHq2SaKtYZUdFOzXOUynqnXGN
         GToFgZ44zXAxG0ASIvA9VPICLD6sa/iYtpv3OhrNnPnpeT3QyBS15/NK2WOv+bteO0Su
         OqjbipX/GTn7lG3Dmop4YhjTervUte8oHx/8mhc2OrFPVcTFZoP/kQM1dO+ooJ2oNoqj
         WuggwKyAPX1fdgJyUeQrtBTRXw1R7pC8EEa6SE+/Bo9TPi0YNEEFg4BI4DcTic466BsZ
         +mBQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=Z6FA/Y6KgKFM6stUkgHLDazwq/k6sXC+jWwNBtirupo=;
        fh=2W2NoJVnzTxYC3TD3oGrfc/YfDBizprbwLXTn/8VcDU=;
        b=X1pp/YAuFiWWf/QwrOXpLt/O79nDuoseh2MW4vr2gN4IjJiBY9AyPb3i20pR966hgn
         1IKcAW35mxYxnKRpILZRhwvIeLrGjVm3LmDGgY07SEXvDq+grH0uigWinSCk4Wqbt49V
         ODPNxGCkuVp+xTfyLP4cXprUhxxao15GXVR7RSQoW3yJVkQGmbLm5vkq0i7MPql5tg3E
         qi9Gs5MxCmxMjuo4yYZBKnPFT7RQYGClFsPCXSVy1ta71qIFhAWHfRFk+AymZtqEXY/H
         fj1ayvHm28K6dFX5VjJBcqs7IfmCXsnQnqho1N7FpQp3a3Qf77xUCMoDPsGLbAqaSctx
         okVQ==;
        darn=lists.openembedded.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798033191; x=1798637991; darn=lists.openembedded.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Z6FA/Y6KgKFM6stUkgHLDazwq/k6sXC+jWwNBtirupo=;
        b=xiLXB7bVPokDba0xcjlvyJygtGkbbSKIsxoj480wCPiUgSdkrbqORaQD+qi4Gq8iJ7
         pcORet4g5NswUaQsAzgUAO9JC8NU83RgOB6OJHpcha8goK7vlUkvhnrXgTPAhcR/Lyww
         uYFRtimes8+posl0bC7bjVk46PwCoTZYucrw1eBvrGrp5xJmcSoKtQcwdRFIu6TiLS7O
         GHehonGcCBe5RsuRdALRUSlb/gzCHsSXPKzgeWns7PpUD1YGjLrj/urErkp8ogX0h96z
         gg3KTyz5faXVTMU7v6XGfpFo2l8aNRywFwL10P69yXwgOtlaiofJNtw2Ih+s2xhUGfaa
         smgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798033191; x=1798637991;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Z6FA/Y6KgKFM6stUkgHLDazwq/k6sXC+jWwNBtirupo=;
        b=T4a9KXthPUY/jXcJ20TE6GHEvg733+JRMa7rfykl+S5UCBtdnyu1FgEaz59tbbsWAE
         dXEnzR1Wa2ns4k7ecq2ILIuV/xxNSGqtXbioDOEfgATQ26iuuIvVIvFAEF1yUADMagUG
         cedMRfv3mQ97c1r5Eqx8GdLU8Lk/oImOp2B9smuik+xW2THTe5WDzQSPU8D3fCMESbgJ
         xkLxS1Yf2s3frNsmSNFusggapxP6NwlFgqOpSww+u/BeZ2A/ddOrrSh1KvVQJyWKhqU2
         YOeD/N6I+TR1YaUyrf+/kuZd33Eh+6Gm7947NzmfHGbUSZlil4MJQbjcaz/2P6+NC9kp
         JGvA==
X-Gm-Message-State: AB4q+uEBtkmZHDY9rWnQm1iPbk86dA98f/h6qNNAu0BtltcRnKLVsjey
	syEr/SZQo0s6qU6ZFOWCRhuszCXqQKawqKi+4VzVed4bCyCfTxxNSOmhoMyqPPsU7KKwWOgjJ19
	qgy54PwLKOVDjSy/mO6S8Ht70YHYDcxs=
X-Gm-Gg: AZFdTZdx74I2xqmxey6p7H8Jb+yqdz5BO1FZKhpU6pAlxfeIn1XK4vo8KbBnY2BPLkK
	1W/gc/OUK2d7xUCGLND/ptTn/X6RCid2nCxhTibsmmTVk2rLPdq8Pf5PBQmRFAyZxS3gf4xTlTE
	444pOekwOB/cC3B6j2bwHUqdkqEQ0avCTyl0TE7AVn6PolEBHgIRk6T7kVcUQz2jDchApBz0xOx
	nw0QHwk7znW33WupmHO5jw/MERJ8R69j0ukSQ9HTL+M+xlfoBCjSO6huychCIMnPoyNODf8XpHz
	YWDr8ecOwMQinhuZww02mVquCB/6X87XkyluwLYi5ZIRI54Yd6KJ7xXfhFwvXIgqF1G+RROTVv7
	F2+waqAHGMacE6DnmHJVwHh4jsBuTD09XF3eqE62bfFviF/5OAAVI9Pa07TKOS00YIVqRLVYlYc
	2tJAkNRK1ORxE6FZQ=
X-Received: by 2002:a05:6214:20e4:b0:926:4e82:36a with SMTP id
 6a1803df08f44-9264e820557mr60496186d6.21.1798033191108; Wed, 23 Dec 2026
 05:39:51 -0800 (PST)
MIME-Version: 1.0
References: <20261223132946.1179778-1-stondo@gmail.com>
In-Reply-To: <20261223132946.1179778-1-stondo@gmail.com>
From: Alexander Kanavin <alex.kanavin@gmail.com>
Date: Wed, 23 Dec 2026 14:39:39 +0100
X-Gm-Features: Aa3M54qgxPS7nDvBlJDv3yVlDVcaTocKADnoNEOLXXzoTXPlpq7CULFEFG7MlJc
Message-ID: <CANNYZj_bsA=saoPevwm6yCvqtPOxzDbc00eWF64zHpzcDETRzg@mail.gmail.com>
Subject: Re: [PATCH 0/2] base.bbclass: drop nodejs-native from npm:// do_fetch
To: Stefano Tondo <stondo@gmail.com>
Cc: openembedded-core@lists.openembedded.org, 
	Richard Purdie <richard.purdie@linuxfoundation.org>, 
	Thomas Perrot <thomas.perrot@bootlin.com>, 
	Stefan Herbrechtsmeier <stefan.herbrechtsmeier@weidmueller.com>, 
	Peter Marko <peter.marko@siemens.com>, stefano.tondo.ext@siemens.com
Content-Type: multipart/alternative; boundary="000000000000a6860b06634d3987"
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Wed, 23 Dec 2026 13:40:00 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253603

--000000000000a6860b06634d3987
Content-Type: text/plain; charset="UTF-8"

Thanks, the patchset lgtm.

Alex

On Wed, 23 Dec 2026 at 14:29, Stefano Tondo <stondo@gmail.com> wrote:

> From: Stefano Tondo <stefano.tondo.ext@siemens.com>
>
> Companion OE-Core series for BitBake [PATCH v2] "fetch/npm: Build the
> tarball URL without the npm executable" [1].
>
> Once BitBake builds npm tarball URLs directly from SRC_URI parameters,
> do_fetch for npm:// URLs no longer needs nodejs-native:
>
> 1. Drop nodejs-native:do_populate_sysroot from do_fetch[depends] in
>    meta/classes-global/base.bbclass.
> 2. Add plain-OE-Core selftests in meta/lib/oeqa/selftest/cases/fetch.py
>    verifying both do_fetch[depends] and a real do_fetch/do_unpack of an
>    npm:// recipe without meta-oe.
>
> test_recipetool_create_npm and test_devtool_add_npm keep their meta-oe
> guard because scripts/lib/recipetool/create_npm.py still calls
> _ensure_npm() to run "npm install" and "npm shrinkwrap".
>
> Verified with:
>   oe-selftest -j 1 -r fetch.Dependencies.test_dependencies
> fetch.Fetch.test_npm_fetch
> (2/2 passed in plain OE-Core without meta-oe, using BitBake [1]).
>
> [1] https://patchwork.yoctoproject.org/project/bitbake/list/?series=55230
>
> Stefano Tondo (2):
>   base.bbclass: drop nodejs-native from do_fetch depends for npm://
>   oeqa/selftest: fetch: test npm:// fetch without nodejs-native
>
>  .../npm-fetch-test/npm-fetch-test_1.0.0.bb    |  8 ++++++
>  meta/classes-global/base.bbclass              |  3 --
>  meta/lib/oeqa/selftest/cases/fetch.py         | 28 ++++++++++++++++++-
>  3 files changed, 35 insertions(+), 4 deletions(-)
>  create mode 100644 meta-selftest/recipes-test/npm-fetch-test/
> npm-fetch-test_1.0.0.bb
>
>

--000000000000a6860b06634d3987
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div>Thanks, the patchset lgtm.</div><div><br></div><div>A=
lex</div></div><br><div class=3D"gmail_quote gmail_quote_container"><div di=
r=3D"ltr" class=3D"gmail_attr">On Wed, 23 Dec 2026 at 14:29, Stefano Tondo =
&lt;<a href=3D"mailto:stondo@gmail.com">stondo@gmail.com</a>&gt; wrote:<br>=
</div><blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;b=
order-left:1px solid rgb(204,204,204);padding-left:1ex">From: Stefano Tondo=
 &lt;<a href=3D"mailto:stefano.tondo.ext@siemens.com" target=3D"_blank">ste=
fano.tondo.ext@siemens.com</a>&gt;<br>
<br>
Companion OE-Core series for BitBake [PATCH v2] &quot;fetch/npm: Build the<=
br>
tarball URL without the npm executable&quot; [1].<br>
<br>
Once BitBake builds npm tarball URLs directly from SRC_URI parameters,<br>
do_fetch for npm:// URLs no longer needs nodejs-native:<br>
<br>
1. Drop nodejs-native:do_populate_sysroot from do_fetch[depends] in<br>
=C2=A0 =C2=A0meta/classes-global/base.bbclass.<br>
2. Add plain-OE-Core selftests in meta/lib/oeqa/selftest/cases/fetch.py<br>
=C2=A0 =C2=A0verifying both do_fetch[depends] and a real do_fetch/do_unpack=
 of an<br>
=C2=A0 =C2=A0npm:// recipe without meta-oe.<br>
<br>
test_recipetool_create_npm and test_devtool_add_npm keep their meta-oe<br>
guard because scripts/lib/recipetool/create_npm.py still calls<br>
_ensure_npm() to run &quot;npm install&quot; and &quot;npm shrinkwrap&quot;=
.<br>
<br>
Verified with:<br>
=C2=A0 oe-selftest -j 1 -r fetch.Dependencies.test_dependencies fetch.Fetch=
.test_npm_fetch<br>
(2/2 passed in plain OE-Core without meta-oe, using BitBake [1]).<br>
<br>
[1] <a href=3D"https://patchwork.yoctoproject.org/project/bitbake/list/?ser=
ies=3D55230" rel=3D"noreferrer" target=3D"_blank">https://patchwork.yoctopr=
oject.org/project/bitbake/list/?series=3D55230</a><br>
<br>
Stefano Tondo (2):<br>
=C2=A0 base.bbclass: drop nodejs-native from do_fetch depends for npm://<br=
>
=C2=A0 oeqa/selftest: fetch: test npm:// fetch without nodejs-native<br>
<br>
=C2=A0.../npm-fetch-test/<a href=3D"http://npm-fetch-test_1.0.0.bb" rel=3D"=
noreferrer" target=3D"_blank">npm-fetch-test_1.0.0.bb</a>=C2=A0 =C2=A0 |=C2=
=A0 8 ++++++<br>
=C2=A0meta/classes-global/base.bbclass=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 |=C2=A0 3 --<br>
=C2=A0meta/lib/oeqa/selftest/cases/fetch.py=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0| 28 ++++++++++++++++++-<br>
=C2=A03 files changed, 35 insertions(+), 4 deletions(-)<br>
=C2=A0create mode 100644 meta-selftest/recipes-test/npm-fetch-test/<a href=
=3D"http://npm-fetch-test_1.0.0.bb" rel=3D"noreferrer" target=3D"_blank">np=
m-fetch-test_1.0.0.bb</a><br>
<br>
</blockquote></div>

--000000000000a6860b06634d3987--
