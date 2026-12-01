Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.15925.1796144899887250967
 for <openembedded-core@lists.openembedded.org>;
 Tue, 01 Dec 2026 09:08:20 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@linuxfoundation.org header.s=google header.b=IC54Zqp7;
 spf=pass (domain: linuxfoundation.org, ip: 209.85.221.44, mailfrom: richard.purdie@linuxfoundation.org)
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-492fcbfaa88so8140302f8f.3
        for <openembedded-core@lists.openembedded.org>; Tue, 01 Dec 2026 09:08:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linuxfoundation.org; s=google; t=1796144898; x=1796749698; darn=lists.openembedded.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=5Ik9lIeQI54FF5bVCIKmvKA5+7N5Jz3/8CFOqfm+vPU=;
        b=IC54Zqp7eGkSL/IlEkCkdLbRvPe1hgITg36gAhSkcmVEYbUM8LKHuTBpGJUflM7KuF
         i2LHct1wnj3HEHgbTHKi+Lihs4ZlJAN61KuMxD0Ce+ogJkD4ySouL5wpbMDBQN2i2bLC
         VtwceFtBxItYLfK0Cl2KNeLVoloTTqsggntgA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796144898; x=1796749698;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5Ik9lIeQI54FF5bVCIKmvKA5+7N5Jz3/8CFOqfm+vPU=;
        b=O/WjTAuD/hWAAqt+Y0p92VlDlV0zYts/2f+D1LQTrw6RmLhJzG62MT5T7/yKwm8udx
         W3rTX4DLHSsK1VRukSKQrxsL4BcygbeYKh3rDa4Fi3tW9UeP7Cok2uQ/Jgcot5MyPweW
         wQhDX2ge+VyvTQOnU1qZevgyyclWWdh886Aa935Twr5bC71PQAGrOFeUv1v5geBbnruc
         KTcCRm2tfYTm7PoE4i9JCElsurMmyiida8fQGZ2sDLN172Iw7FnT7slXcujBogh714xH
         enFL0vS1Ow/SzROeEaJgoCeG946pocl1jvYnBgQxl4VW8yXCXTljLHfursDpQ2fT64sm
         QLCg==
X-Gm-Message-State: APuU4Z/CUCpJtOQTkRwyctBlvLBRpW/DFcxDcvVZiFGt/Zud3F6f3H99
	bCl1qpIjmoEIutkSliFN8+UlocC+QMgmZze5qQckfaDy7jsVdI162/VzUaA3Umkyk+Z5kuWasRO
	gNxn8dv4=
X-Gm-Gg: AZFdTZfK2kq6mt3zlbzTYAgUGoUQlsmDBG/+mWWHNN5mTAn8prbEruQFR6Bh0WyDvGs
	9xKkT2bGwx9xXu30lQaRp0tb+ksm8Vd+OYifDFlNg0sCQ4My1zmg8ACw4LY37g7hgI3I165Jo9M
	5DMb+PuAUUyfU+pqjHSQm1dO5L0lZjEDXbtZFKsqtxhhtTX8EdRY2df/hUHpKp4XUiISxA0DbkJ
	4NCVpAllBp7dwpiqdStdW9g3qx/kbO15gPowGNGQbPR18JXNgqqL+Qs2SfzKMJq4rrfdnWDYlVv
	yJ3H3ssP7lnNX5H4OCB+X6ogOZ/MNfZ3mroxHgGBZUr82nO8fK7D9ytbVc2VL3UdCrT87jz2c5N
	LyGFtbpl9aBcuRaRrz0JCkYgK5LGrfNiImrKv/C+S+abjBDPck2+IbXMfyvr3L9Bji9PX+r4BuS
	9tc7hByWyYuKFQmkYS+9f+0oXynDSCZG956DDPU8qc1p/CXx3wRxlPLb89iLL9fFvwxyxlXQ0TM
	8/kUoOBfEXjF7Pge8VXruF+epLCvL/CSMdbNIkYFCGggIFtnaa4O6v6wr5T61zC1AEWytvgxBB1
	IGNLgHEe4l8i9Qb/1v1RrJRY8SsjhaV2gbaRcSKNTPTyvAKibLTZscVkAD3n1ikgnqKdfZhJyGU
	HwnvsXMiEh6xI4z/tYhA=
X-Received: by 2002:a05:6000:613:b0:498:88f:14c8 with SMTP id ffacd0b85a97d-4abb0f3bc7emr81247983f8f.9.1796144897914;
        Tue, 01 Dec 2026 09:08:17 -0800 (PST)
Return-Path: <richard.purdie@linuxfoundation.org>
Received: from ?IPv6:2001:8b0:aba:5f3c:e574:34e4:fd6e:86f3? ([2001:8b0:aba:5f3c:e574:34e4:fd6e:86f3])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab658e2d1bsm74279884f8f.8.2026.12.01.09.08.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 09:08:17 -0800 (PST)
Message-ID: <3b335d1229c242094d84dba9bb955c0f3a37608c.camel@linuxfoundation.org>
Subject: Re: [OE-core] [PATCH] bitbake.conf: Allow fragments after the
 distro is included
From: Richard Purdie <richard.purdie@linuxfoundation.org>
To: openembedded-core@lists.openembedded.org
Cc: Peter Kjellerstedt <peter.kjellerstedt@axis.com>, Paul Barker
	 <paul@pbarker.dev>, Mark Hatle <mark.hatle@kernel.crashing.org>
Date: Tue, 01 Dec 2026 17:08:16 +0000
In-Reply-To: <18ED3010F6D991D4.2226965@lists.openembedded.org>
References: <18ED3010F6D991D4.2226965@lists.openembedded.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-10build1 
MIME-Version: 1.0
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Tue, 01 Dec 2026 17:08:24 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/251765

On Tue, 2026-12-01 at 17:04 +0000, Richard Purdie via openembedded-core wro=
te:
> Allowing the distro to add config fragments is useful. Bitbake now allows
> a second addfragments call so do this.
>=20
> Previously this was hard as the distro can also be set by a fragment.
>=20
> Signed-off-by: Richard Purdie <richard.purdie@linuxfoundation.org>
> ---
> =C2=A0meta/conf/bitbake.conf | 1 +
> =C2=A01 file changed, 1 insertion(+)
>=20
> diff --git a/meta/conf/bitbake.conf b/meta/conf/bitbake.conf
> index 4a28b619c12..24a0c74c4bb 100644
> --- a/meta/conf/bitbake.conf
> +++ b/meta/conf/bitbake.conf
> @@ -812,6 +812,7 @@ include conf/machine/${MACHINE}.conf
> =C2=A0include conf/machine-sdk/${SDKMACHINE}.conf
> =C2=A0require conf/cve-check-map.conf
> =C2=A0include conf/distro/${DISTRO}.conf
> +addfragments ${OE_FRAGMENTS_PREFIX} OE_FRAGMENTS OE_FRAGMENTS_METADATA_V=
ARS OE_FRAGMENTS_BUILTIN
> =C2=A0include conf/distro/defaultsetup.conf
> =C2=A0include conf/documentation.conf
> =C2=A0include conf/licenses.conf

I'm torn on this change.

I've sent updated patches to bitbake so that for the purposes of the
layer fragment recommendation check, it doesn't matter if you "require
<some-fragment>.conf" or set it to use a fragment.

This means if a distro wants to select a fragment, it can just
"include" or "require" that conf file.

Is that enough that we should now just skip this patch?

Cheers,

Richard
