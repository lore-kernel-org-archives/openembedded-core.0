Received: from mail-qt1-f171.google.com (mail-qt1-f171.google.com [209.85.160.171])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.18685.1796901505157570036
 for <openembedded-core@lists.openembedded.org>;
 Thu, 10 Dec 2026 03:18:25 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=ochX0DBe;
 spf=pass (domain: gmail.com, ip: 209.85.160.171, mailfrom: alex.kanavin@gmail.com)
Received: by mail-qt1-f171.google.com with SMTP id d75a77b69052e-5569551d19dso9309831cf.0
        for <openembedded-core@lists.openembedded.org>; Thu, 10 Dec 2026 03:18:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796901504; cv=none;
        d=google.com; s=arc-20260327;
        b=U7KdlDc0g/bv2fo98b3xnK90Q0OirYzwFPwxibzaoo0CMCzVJXSlU2p518t9lImrRz
         Kgxzs7F4BUxHoCw7qrSibzRUfmewJsMb1RC5TYBk804tx8jxxSIO58aPJvcsl/sTJLq8
         +1dfvXQBnsaXSIfFrG/wmhmmkzBkED0AuBZd/poDjbla+zLo5kw76FbVkf2RUR1XIray
         vOkbTZFKcR5E46SPOgnpBb0MIVEn7ifmieOMsWZgVq0GZrfsN9vprq5ZnqiFV3dFQjgs
         TlZQTLIG6zab2p+bWk8IqZcGicBklVOCrDeHkh47hpUkKnwX6tYGSem1591L3zbvmmw6
         du/Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=bPkxO9en0DgTWg7kWSjiTkBrxgcbcZDDy6wDUwQrhLU=;
        fh=tkmBYPk+f2dQF6QxGVFnNK2GYneAfESWzhqzI0cbFpI=;
        b=hwbaQWr+WoLkA745OPXP/iQbzQsWDjNi2v+O2yFHhQhRUaijU28JDLNYc6H8TtpBTC
         vQsxD6J4+z0X1XVicIlgRDODj76/V/4YzBFalkIZCr6mnuBIF3vUWlU0ErZ1hTqTuYzR
         ImA/dLZVHSh2otOH6vkhLrHwIo4aIl0MdVbFvysj3jMvxBj9jzGpZE3woNeJGZcae3Kb
         q2TGETr0nMDNEWauDvWvE5Ku5rtPNIzCM1xcf5f70Ji46qMOxUmp+Ea7qkcXrwEYSrFV
         KqaXN+qeiXiX8z/KDdQhTklAN1zPGsIkQzp7pv9ZF6ClFc20EERj9E2LAPWJaqVyVmJo
         OBsg==;
        darn=lists.openembedded.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796901504; x=1797506304; darn=lists.openembedded.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bPkxO9en0DgTWg7kWSjiTkBrxgcbcZDDy6wDUwQrhLU=;
        b=ochX0DBeDbSBrxpZb3LX+MKCnOi5/Uog93rHm7Gsj6fpSy201uppU8L/R4CPcBjmQD
         n6UysiN9lNVNX4UroOxnAW5/JYWpHMgiSm4zn6d/VEI9JA13LqT4Zt+Qz850XXZVEuEc
         a+WRawvqAwvPmrxGKidjvrA+NXzZLuJQpVE5WO4aW6PAT7RpIkv2uf6dpdM6rUI7/LAI
         V4NBF7itJe+YjRnmSrQxIJXAwAUKt0WHURhRFEMUUdYvz4/sCNfWu2irLGIKcdY80IfP
         PX2qA1E1JNrAXk4GDyVJDLKr6ALpRsygPF9ulzisKPfPoUX7wu3qC3BlmOwiaKbg9ova
         NRJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796901504; x=1797506304;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=bPkxO9en0DgTWg7kWSjiTkBrxgcbcZDDy6wDUwQrhLU=;
        b=1LDm4Svr1cTYzL37sPqrTsG0uReBqXBgSZS+GAZTZXn3kx/f/OW/eGSkYlnEs9qW14
         sQHp1GUJ0hgWO3a2xdnyST30PllB7G7h64v/80O1sw8UhhLm2r4H+6XVS0/Wk3t2CYgo
         OBnhNQreEealD/VLKm0X17ZkehEy00WXR8pOJ4hzB+eHvW0lQcytkbX1vivFmsLThHOa
         xqrw4ddkcSpt/bOyjsDG1n6UWoR3XsK5pWIqH7Hw7HUDOMfZYXbMs/DL6tUoj60Lw5DC
         WCsR7lViw1ZsuHp9IRLCOUU+MUtVHWhhPHt4FgruBeqbcrMA1R3NoZzGArRUeJz8Ufm1
         dJrw==
X-Gm-Message-State: APuU4Z/7+wCP68tBuG9NlhRKaJJYFgMQB9uWnewQWZtEJHzpna9OY9ya
	XYciIbFnGbIexsu0apUBces8hizOiBfT3QHRTRYjq+U9kzZa7buXhNdal4rsOZavl3AsA3fONx9
	lur5Kff0Mc2KYzA8vDFUsmydtp9gZeI0=
X-Gm-Gg: AZFdTZcek5CfIm7bE6VdFxsJLZg5ABefh4H2ecvQ+hTxg5/s9SrTBW6GcLenroSGSRT
	cg4uJd+UnU2v1LtDFpGfbmwbV87w/bh6SQ7EwyHqPMsa+TyrAAoU4MUV4mXnrvN3Dxvy7AgefbU
	wQkN24Shk/sYOlFNrYxfjHRyGz1uyCmEDENd2VZmqv51mNB7Y29KujULUKsnvip4J0NGHm3wzJO
	Zit2SVztev6qFm1eKgZOQ7A71E9LcRnc9kNVMlzUKb91kq/535s5EWP9Z7OL73KuUw2rR8Z9TTU
	4/wE6eK4aHhBS28wk7JpdstHvQLzFdPlTg6d0Oxzu9XM7LolMzR5cULpUa3lRTdmSl5tk2Jp4hw
	jhTUXQ7Kav1eON+969Ud9s5SmACd9coArGsitTgq9Bk71NT3X/T6oMpz4eskpfHlikz9Yvakr
X-Received: by 2002:a05:622a:5908:b0:55d:3367:edcd with SMTP id
 d75a77b69052e-55e8aa2922dmr34831971cf.20.1796901504032; Thu, 10 Dec 2026
 03:18:24 -0800 (PST)
MIME-Version: 1.0
References: <20261201-mfe-multi-cargo-lock-files-v5-0-6c4eae24ec27@pengutronix.de>
 <20261201-mfe-multi-cargo-lock-files-v5-2-6c4eae24ec27@pengutronix.de>
In-Reply-To: <20261201-mfe-multi-cargo-lock-files-v5-2-6c4eae24ec27@pengutronix.de>
From: Alexander Kanavin <alex.kanavin@gmail.com>
Date: Thu, 10 Dec 2026 12:18:11 +0100
X-Gm-Features: Aa3M54rsBRqcDeMtNkSfQAatB7lG_cUTSHEEtptGKiTakqc8LtER-eXFO1xvDOo
Message-ID: <CANNYZj8v_+2kD44JgULOCWX9yHcyME+=qMRxFV=RZMO=ct_OfQ@mail.gmail.com>
Subject: Re: [OE-core] [PATCH v5 2/4] classes/cargo-update-recipe-crates:
 support v1 Cargo.lock format
To: m.felsch@pengutronix.de
Cc: openembedded-core@lists.openembedded.org, peter.kjellerstedt@axis.com, 
	paul@pbarker.dev, antoine.lubineau@tld-robotics.com, yocto@pengutronix.de
Content-Type: multipart/alternative; boundary="000000000000d83254066245bb27"
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Thu, 10 Dec 2026 11:18:34 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/252502

--000000000000d83254066245bb27
Content-Type: text/plain; charset="UTF-8"

On Tue, 1 Dec 2026 at 17:21, Marco Felsch via openembedded-core <m.felsch=
pengutronix.de@lists.openembedded.org> wrote:

> Cargo.lock files in the old v1 format don't store a checksum per
> [[package]] but collect them in the [metadata] table as
> "checksum <name> <version> (<source>)" = "<sha256>". do_update_crates
> only read the per-package field, so it emitted crate:// entries without
> SRC_URI[...sha256sum] for such lockfiles. Fall back to the [metadata]
> checksums and skip "<none>" entries used for e.g. git sources.


v2 format was introduced (and made default) almost 7 years ago:
https://blog.rust-lang.org/2020/01/30/Rust-1.41.0/#less-conflict-prone-cargo-lock-format

Is there some archaic software you have to maintain? Is it built with some
equally old yocto release? In other words, what prompted writing this patch?

Alex

--000000000000d83254066245bb27
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div class=3D"gmail_quote gmail_quote_container"><div dir=
=3D"ltr" class=3D"gmail_attr">On Tue, 1 Dec 2026 at 17:21, Marco Felsch via=
 openembedded-core &lt;m.felsch=3D<a href=3D"mailto:pengutronix.de@lists.op=
enembedded.org">pengutronix.de@lists.openembedded.org</a>&gt; wrote:<br></d=
iv><blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;bord=
er-left:1px solid rgb(204,204,204);padding-left:1ex">Cargo.lock files in th=
e old v1 format don&#39;t store a checksum per<br>
[[package]] but collect them in the [metadata] table as<br>
&quot;checksum &lt;name&gt; &lt;version&gt; (&lt;source&gt;)&quot; =3D &quo=
t;&lt;sha256&gt;&quot;. do_update_crates<br>
only read the per-package field, so it emitted crate:// entries without<br>
SRC_URI[...sha256sum] for such lockfiles. Fall back to the [metadata]<br>
checksums and skip &quot;&lt;none&gt;&quot; entries used for e.g. git sourc=
es.</blockquote><div><br></div><div>v2 format was introduced (and made defa=
ult) almost 7 years ago:</div><div><a href=3D"https://blog.rust-lang.org/20=
20/01/30/Rust-1.41.0/#less-conflict-prone-cargo-lock-format">https://blog.r=
ust-lang.org/2020/01/30/Rust-1.41.0/#less-conflict-prone-cargo-lock-format<=
/a></div><div><br></div><div>Is there some archaic software you have to mai=
ntain? Is it built with some equally old yocto release? In other words, wha=
t prompted writing this patch?</div><div><br></div><div>Alex</div><div><br>=
</div><div>=C2=A0</div></div></div>

--000000000000d83254066245bb27--
