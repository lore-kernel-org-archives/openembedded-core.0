Received: from mail-ua1-f51.google.com (mail-ua1-f51.google.com [209.85.222.51])
 by mx.groups.io with SMTP id smtpd.msgproc02-g2.2751.1797560399193931836
 for <openembedded-core@lists.openembedded.org>;
 Thu, 17 Dec 2026 18:19:59 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@sifive.com header.s=google header.b=AFHmSKxy;
 spf=pass (domain: sifive.com, ip: 209.85.222.51, mailfrom: nylon.chen@sifive.com)
Received: by mail-ua1-f51.google.com with SMTP id a1e0cc1a2514c-99e156fe905so87282241.1
        for <openembedded-core@lists.openembedded.org>; Thu, 17 Dec 2026 18:19:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797560398; cv=none;
        d=google.com; s=arc-20260327;
        b=H6jA4peYkL6QhECNZAZNqhPtHpAgMCqAovOdufJXRrZBYK/QuIAVGyE/VqwHYFTgtu
         +aM+8gQbwCR48EYzf4cVuzzciWyBLE/ZqpvQMjDMFyCY2JCebZZyjwDiuXRUf12LSDqz
         mPa4TJbGq0a5YiNKhDcXeVo05SiATSwV//DBYfVj9Ux7/XYdvekYGkYcw65szuGntgnq
         XItzBpe1gAt8ipQsl0yT82AN4IZTBmI0/kSSqqVOCIhrJKe3ej4izweWZpC7eU35iqgE
         eDIxnBVilgBB4RY6KPFZbNGosyjlIrJpX3tSjmKaEODNK30spB4gW7afrO8Y3FKqCLo/
         eZIQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=5UCWvJJc+NGckZSLNOkmtuahxXMR0BI71tQLczxy3Gg=;
        fh=ooflrtM5Y87SNTQ/qx3uPee82J07ULViwpNrligl+Wg=;
        b=bwKBhzLnI93oRIJYHZk6zuqaerwqXegKsL9/QdEnsuTXGnfmDnY5wb7FKRMNYMChHg
         AkDnPTyHTU9YhRxTKQD+XLfE7XN8LCPqT3xmL8xmCe91LHrDCln6c/MtlHyOrxXyerId
         PnvtdNcHMj5GW0iPMGkJI9d24X8z91m5wcM1jNgvWRizSmAGDSxKXYo7EIzi9G+qRDT1
         pHWb+wmj4v/wBlDqT2Qaw7c5SmQtDtexpf3xuGawMDhI4huQLwR1EVjNOJ0VI235VfcF
         b93RMdQ7fyEYO1kLcuJ5g1vQKVq2nh1N9URQKLHpN+IeZ5RlmGe/UnIwHvWacwtdj2H/
         SBQw==;
        darn=lists.openembedded.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sifive.com; s=google; t=1797560398; x=1798165198; darn=lists.openembedded.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5UCWvJJc+NGckZSLNOkmtuahxXMR0BI71tQLczxy3Gg=;
        b=AFHmSKxyBqMNHJxEAtYIoeF0zjUFGuWyGA1yyKSeCG/AcCPhz2Qzhx5Z/1tN0Yqx46
         pJc5C7V1BXiCE9HNa2bHCwMVGJ3ziehiNpHIqUd4cR3Cy504sOmO/NBo/HA2RAEQp02Q
         qHE605ThoFNMVB7CYpJxR2xipYBcK3KYBMaq59dE7r3Th7WbJmEwuLdFqMFihk0GPn/3
         rF5+5Rtg9No1dd/buLmPKlPIyaMkKs8uBYXhWawKMp04LHc2D7TZ+KZQM2JjYUIlBmEl
         hZo20HrTMo/1gWt0Du0eQ+hyZvkD5v0TbblI0Z5bW96b4LBozly8/bpbYLfbgBmAm8sa
         ykvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797560398; x=1798165198;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5UCWvJJc+NGckZSLNOkmtuahxXMR0BI71tQLczxy3Gg=;
        b=GYv2szcXNJx+7dRxx3wYAeC8eQrxfkH4Ujw4lUErqPKSGfgLqCQPFoZ0Vlpn/O/qqo
         r8zMEe4iewmZJtKIbl2BkzGlx9bgjFP+r8ewj7GGOyWgaBTmMirR0Ks9nzWVvhx7y/6s
         mcGi2NcrZp1ZbGChETHxp4WW2f1zNTzZEmtdlPERk2oxNyg10wU4l72l2r79SFn+W9A4
         DCVTMbnfUyF/L3Ygpy33QRpwFTOfXR2meG0qgjzV0/k7vSlezRPqJAkahqBFaaiACGhi
         fIKCsV3AvhrNSJvOvijgC7cf+NgQP1hJgm1SqTu4BgdiEK0lHHAJTjNE7+SOxTyV364Q
         jVZw==
X-Gm-Message-State: AB4q+uEsOqfoR6H4m3HUTh/+M1Pfw6Y/wCQPM1ROhJMzmbbgN+E6CWv1
	vBGAPIoNqlnYomyGeE9fEI6XhtM67yImUx10SY1js3zIPID3g5pQbkehGJbIALmt+OYgfcAJhBR
	fxraWxBq5Xo9PnzowLd+v24hFhpI92YB+Y6fcEtwyqQ==
X-Gm-Gg: AZFdTZdFR1kmuXouE9UeWw9mL/Z1ZcueZ1CpFIsj1CNiEwA3R49JHlbRqVsY7NGJQ7F
	lIliCT6maF2Mjyi+f0FGCKe4QQEOWT0OrM00XkeF3EkW14UcqZWnC1gNr9W5JnropYXigsM6j7w
	2lhSxUq8lhG32Fax6H8YVd8Mx8iwZQt+G5KBA50FmseLFUIap01AHI4yiY5f/wV3gz462FYn8fZ
	scDG6Xc23LdAKeR47gQ8Kl7GflzAOQ8YLrGjkumOmhfX27zrbREh8NQymJ+4f7z/Nom4QcoEopH
	bYl6wVgjP+rqLp5s/ZpZquoyYeCGST4tGy8NLuKFWI8ibJHKLttFpkt8BucgK1b8Rsk7cD8FVFS
	1Dbk0/VHZeLd6OlsZj+qaez4vWUVF8IcBI0onHDQOowwZJBHL7xWzPoWsZIHZ
X-Received: by 2002:a05:6102:5785:b0:7d2:7c63:5a12 with SMTP id
 ada2fe7eead31-7dd5fd2f7e1mr1799545137.41.1797560398153; Thu, 17 Dec 2026
 18:19:58 -0800 (PST)
MIME-Version: 1.0
References: <20261217095511.909837-1-nylon.chen@sifive.com> <ayPS_8ssrqPQLAio@nuoska>
In-Reply-To: <ayPS_8ssrqPQLAio@nuoska>
From: "Nylon Chen" <nylon.chen@sifive.com>
Date: Fri, 18 Dec 2026 10:19:47 +0800
X-Gm-Features: Aa3M54px5XW-IfIHtkAoW-64ykBqDZpL-WBssPfrS5GzggTI5fMAri13c-Vknmc
Message-ID: <CAHh=Yk-WSCvbBz0eu0Oczk0ZaSSpZTGqymtjbXwdWvNXuxTEXQ@mail.gmail.com>
Subject: Re: [OE-core] [RFC PATCH 0/4] Move generic OP-TEE recipes from meta-arm to oe-core
To: Mikko Rapeli <mikko.rapeli@linaro.org>
Cc: openembedded-core@lists.openembedded.org, thomas.perrot@bootlin.com, 
	ross.burton@arm.com, raj.khem@gmail.com, quaresma.jose@gmail.com, 
	meta-arm@lists.yoctoproject.org, peter.lin@sifive.com, zong.li@sifive.com, 
	greentime.hu@sifive.com, michelangelo.desimone@sifive.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 18 Dec 2026 07:29:00 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253260

Hi Mikko,
Thanks for the detailed suggestions. I agree these are valuable, and I
would like to keep them out of the current series so that v2 review
can stay focused on the restructuring Jose asked for.
My proposal is to handle them as follow-up series after v2 lands:

- Series A: porting the oeqa runtime wrapper for optee-test, plus a
selftest that builds the same configuration as qemuarm64-secureboot
and runs optee-test via oeqa on qemuarm64 (with other architectures
able to follow the same pattern).

- Series B: the optee-ftpm recipe and its matching oeqa runtime test.
Would this work for you? I would also appreciate the meta-arm
maintainers' view on the maintenance burden of this build and test
setup, as it will help shape Series A and B.

Nylon Chen

Mikko Rapeli <mikko.rapeli@linaro.org> =E6=96=BC 2026=E5=B9=B412=E6=9C=8817=
=E6=97=A5=E9=80=B1=E5=9B=9B =E4=B8=8B=E5=8D=888:18=E5=AF=AB=E9=81=93=EF=BC=
=9A
>
> Hi,
>
> Could you also port the oeqa runtime test wrapper for running
> optee-test?
>
> And I would also like to see the firmware TPM trusted application
> optee-ftpm since that is maintained upstream by OP-TEE now.
> And the matching oeqa runtime test which, granted, does not do a lot.
>
> Then all of these are bundled and tests in meta-arm by
> qemuarm64-secureboot machine. It would make sense to have
> at least a selftest which builds the same config and runs
> the optee-test via oeqa runtime tests on qemuarm64. Other
> supported architectures could do the same.
>
> Maybe meta-arm maintainers could chime in if the build config
> and tests have been hard/easy/ok to maintain?
>
> Cheers,
>
> -Mikko
