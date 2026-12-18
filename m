Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
 by mx.groups.io with SMTP id smtpd.msgproc01-g2.4951.1797572444480422761
 for <openembedded-core@lists.openembedded.org>;
 Thu, 17 Dec 2026 21:40:44 -0800
Authentication-Results: mx.groups.io;
 dkim=pass header.i=@gmail.com header.s=20260707 header.b=pJo/doIB;
 spf=pass (domain: gmail.com, ip: 209.85.218.46, mailfrom: alistair23@gmail.com)
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c566eb60272so268705666b.1
        for <openembedded-core@lists.openembedded.org>; Thu, 17 Dec 2026 21:40:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797572443; cv=none;
        d=google.com; s=arc-20260327;
        b=cGUtjzkm9qaKcukT9PpBfRlj8/iA82d6Jh29n5OCVein6IUekiXkUMCCHYhH59vWeR
         iYlGj5tAxquT16SzrNDtEzbsaIRLWRFSvi1AaclIxPAeWJJxHBIG8VucjSPjyPR/1PX3
         yehLCPjnNg0HZXy6dhJ9DDx+bxtrVYNbY5gA0yeFMw7/iXs+RYWFICutIUe1oD2oIeqk
         5RZH2Zf+ycDjznhsYuS0EnLes2eR7T7Xsq3ZCBPY5nEMMkYUEMxnWVYAqWhhZDJ4yOSO
         4+TmF01EKlNeJsITnZnVGPwEuSz8C9pxoK18KVvLL75uE4Mqt74odLSfhArgq5IEyLFe
         gJvg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=6gRlm2ZilDwdsiNwPgoXx+bHBsxQuAw9WV1C4TauZ2Q=;
        fh=NzK/SL0y5AhsavZPBztRZF0fDXceLGiFH0tn97apWrI=;
        b=AtL+eXwaZ8+RXnOAqtqan/NGDYsOT+70j37kkOKc/vuVnaPf33W8p+xbcgdYlY9hCd
         fSEZK7ZpmgxgboXc2M8ROFNbARIKQdA5FPzf2YgHqMDSbcKmUOPQyoUi/ORHO3k5elgF
         6q0Ao0nw9dL368L2/nNdmHqfnhbhaojfI8eKWihthnlGw4UfsChUM9gf1usO4N0QXJyQ
         73JXf5OFwG4sS8c9MMJF1u6mTyRw9FmoQ3Z/XZ+GKNiroxwF3VV3DQvCQvu1/wDDQjCU
         UQwhbKQzs3nU9i6gDSD1tU4zwzeqDh3+f//UYWzGpvnOFji+VZquRtE5hznPAO07LOz3
         eZMA==;
        darn=lists.openembedded.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797572443; x=1798177243; darn=lists.openembedded.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6gRlm2ZilDwdsiNwPgoXx+bHBsxQuAw9WV1C4TauZ2Q=;
        b=pJo/doIBjdUb5WAla0gRrD+nI0Kbw0lKF+/fvbMhg8B4sQhZwRuV8RoIFOCIRyXG4j
         wS7/jUkcCFe2QoySLWKcH3ZRU3jfH5WtkrDARYM44oJ/qDd9nQT3s9uLaq6wL7nt+NZM
         YeagLYSPxMdi/M5kyXafeibYXUQNSdkzBlFRSB+RAa2d0nxVc8nok7n5Ls8OSixkSxrc
         Qp4FUCtAmWjBNs9x4snPpEU9+rb3/PH5wdul6bRedrCpQO0xsQHyw5Dv0FyDeKubn/h8
         LZOavdzSUgt/ft+d25o/5TiCVKCS+EqltFpIlmuo0GP7kVuKmhsYBDQ+XL8xOvXgRTfI
         KOpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797572443; x=1798177243;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6gRlm2ZilDwdsiNwPgoXx+bHBsxQuAw9WV1C4TauZ2Q=;
        b=S2mDBzLQn6XQvkT0PdWtzpNkikkDkr34tapXR5ycBMsb0v6NR0cO6Ke9UYzuP8SzyC
         zAvgX2vPOLhb9YZfuxqQKB4rMa8PqjZa304pm8ftbGSAc0MujcEUDHriZuc34dUGewdD
         PlKn58m0gn4c7ZizIsSpheTojeA48Ujp7pl9r3UOXbyhAVuAJ7WIw8A7oShuaFZ4BNxr
         MKg4lC4vFKrleRIRv7luz3djiKd2rpyvzB11Mvp04k4GXj+c3B/jlggvXajOMnn4/oHM
         w3U4EVQRwU7V2D3yJMWq6iHpdy/E03uCllbttk+7LhqmyasQCVB3r8QIi0C++w5ki1ma
         bWyA==
X-Gm-Message-State: AB4q+uE6OoiWNZYe8fnmvgnT7DUGGicViJzOAktEYfPgN4Sxy6v15vcs
	BB3V7N5N0usxUfefYl0bbpCRgU6D8zexEUMEwnebWcJsu/dNVYDhOgb2obxQ1NolhI35KAOX5cf
	nY1J0UOZ/MClTo7XTqB9SReY8w8s5AhBtVIyG
X-Gm-Gg: AZFdTZdP8cborkqxy5H238Ts38U95myzGEmqxe1ZK9+5Z4OLmmy2jEbKgi7mC3JNfYx
	GmS3AGYKMNJv/pvomkDywecqGobOHXlC3U1HZwp1588+OvxGNUzLsGoRpcPt/AmOocD7Issx4FG
	vWewfbPlUAru8l0KqBCHbdO9xsl7Pvt5v1JVUV7+/WxY8g5J+wyRtqApmqIU0xOf/1cWw6bVzbZ
	HFrbq5TU1BXE4NPszlEfS4xQYEl7jTyjQyGOHzDuW5oH+CTIsq+nBXXmY6duYMPcRO8nIQYt7jW
	lojbvKCb4Hd3Vm+trTI22Cqoo4yeno6a4oe8/W/uw+Al8E++CWOlTh7RU5euvt4zsSU7YpHGqqf
	uCXLzVTWeIKL5jsjiyoyYDr5VvPxxtnvdPl78jh/IAEfEfk3R5d+dIhlS6yw=
X-Received: by 2002:a17:907:944a:b0:c55:a1b5:7782 with SMTP id
 a640c23a62f3a-c56a35bb0e3mr315573366b.19.1797572442679; Thu, 17 Dec 2026
 21:40:42 -0800 (PST)
MIME-Version: 1.0
References: <20261217-opensbi-virtual-sbi-v1-0-f032fb6d8551@processmission.com>
 <20261217-opensbi-virtual-sbi-v1-2-f032fb6d8551@processmission.com>
In-Reply-To: <20261217-opensbi-virtual-sbi-v1-2-f032fb6d8551@processmission.com>
From: Alistair Francis <alistair23@gmail.com>
Date: Fri, 18 Dec 2026 15:40:15 +1000
X-Gm-Features: Aa3M54q0AG6qhaH35MTcTclVjN-e4Oo9MCXQHM293g4xfS4EPtCHe2-Ubzm8qc0
Message-ID: <CAKmqyKPHs5q3oDT4h9WYkwjC-M2daZ_W6okNYb3TYtpNzFeqeA@mail.gmail.com>
Subject: Re: [OE-core] [PATCH 2/2] qemuriscv: set default PREFERRED_PROVIDER_virtual/sbi
To: kai.liu@processmission.com
Cc: openembedded-core@lists.openembedded.org, 
	Alistair Francis <alistair.francis@wdc.com>, Thomas Perrot <thomas.perrot@bootlin.com>, 
	Khem Raj <raj.khem@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
List-Id: <openembedded-core.lists.openembedded.org>
X-Webhook-Received: from 45-33-107-173.ip.linodeusercontent.com [45.33.107.173] by lin-tor-korg-lkml-alma10-1 with HTTPS for <openembedded-core@lists.openembedded.org>; Fri, 18 Dec 2026 05:40:47 -0000
X-Groupsio-URL: https://lists.openembedded.org/g/openembedded-core/message/253248

On Thu, Dec 17, 2026 at 11:45=E2=80=AFPM Kai Liu via openembedded-core
<kai.liu=3Dprocessmission.com@lists.openembedded.org> wrote:
>
> Set PREFERRED_PROVIDER_virtual/sbi ?=3D "opensbi" in qemuriscv.inc so
> qemuriscv machines have an explicit default provider when layers with
> alternative SBI recipes (such as RustSBI) are enabled.
>
> Signed-off-by: Kai Liu <kai.liu@processmission.com>
> ---
>  meta/conf/machine/include/riscv/qemuriscv.inc | 1 +
>  1 file changed, 1 insertion(+)
>
> diff --git a/meta/conf/machine/include/riscv/qemuriscv.inc b/meta/conf/ma=
chine/include/riscv/qemuriscv.inc
> index 5b9ec6b026..279cb78c42 100644
> --- a/meta/conf/machine/include/riscv/qemuriscv.inc
> +++ b/meta/conf/machine/include/riscv/qemuriscv.inc
> @@ -1,4 +1,5 @@
>  PREFERRED_PROVIDER_virtual/bootloader ?=3D "u-boot"
> +PREFERRED_PROVIDER_virtual/sbi ?=3D "opensbi"

Isn't there a DEPENDS +=3D "opensbi" (or something like that) that
should be updated as well?

Alistair

>
>  require conf/machine/include/qemu.inc
>  require conf/machine/include/riscv/tune-riscv.inc
>
> --
> 2.56.1
>
>
> -=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-
> Links: You receive all messages sent to this group.
> View/Reply Online (#253203): https://lists.openembedded.org/g/openembedde=
d-core/message/253203
> Mute This Topic: https://lists.openembedded.org/mt/122808134/3619028
> Group Owner: openembedded-core+owner@lists.openembedded.org
> Unsubscribe: https://lists.openembedded.org/g/openembedded-core/unsub [al=
istair23@gmail.com]
> -=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-=3D-
>
